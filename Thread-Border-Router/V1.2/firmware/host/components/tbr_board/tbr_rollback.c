/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - confirmation of a new firmware and return to the previous one
 *
 * With CONFIG_BOOTLOADER_APP_ROLLBACK_ENABLE the bootloader starts a new firmware once "on trial". It
 * counts as good only after tbr_rollback_watch_start() has confirmed it: CONFIG_TBR_GUARD_STABLE_S
 * seconds of operation, the backbone has an IP address and the update server answers. Every reset before
 * that (crash, watchdog, loss of supply) makes the bootloader start the previous firmware again.
 *
 * Planned restarts are different: the first start after an update installs the firmware of the ESP32-H2
 * and then restarts the board. A shutdown handler therefore gives the trial another start, at most
 * TBR_TRIAL_RESTARTS times, so that a firmware that only restarts itself cannot stay on trial for ever.
 * Restarts because the Wi-Fi network is missing are not counted: that is not a fault of the firmware. If the new
 * firmware itself cannot use the Wi-Fi, switching the supply off and on brings the previous one back.
 *
 * The update file also contains the firmware of the ESP32-H2. After a return the storage still points to
 * the new one; tbr_rollback_restore_rcp() switches back, and the normal version check installs it.
 *
 * A bootloader installed with V1.1 does not know the trial. It starts the new firmware normally, and
 * nothing here has an effect. The bootloader is only replaced by an installation over USB-C.
 */
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

#include "sdkconfig.h"
#include "esp_attr.h"
#include "esp_flash_partitions.h"
#include "esp_log.h"
#include "esp_netif.h"
#include "esp_ota_ops.h"
#include "esp_partition.h"
#include "esp_rcp_update.h"
#include "esp_rom_crc.h"
#include "esp_system.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

#include "tbr_board.h"

#define TAG "tbr_rollback"
#define TBR_TRIAL_RESTARTS 5
#define KEY_PENDING "ota_pend" /* 0 = none, otherwise 1 + storage slot of the previous ESP32-H2 firmware */
#define KEY_TRIES "ota_try"
#define KEY_SLOT "rcp_slot" /* 1 + storage slot in use, copy for the case that the default partition is erased */

static bool s_on_trial;
static bool s_returned;
static bool s_not_counted;

/* Failed connection attempts during the trial, kept in RTC memory: survives a restart, costs no flash write */
#define RETRY_MAGIC 0x54425257u
static RTC_NOINIT_ATTR uint32_t s_retry_magic;
static RTC_NOINIT_ATTR uint32_t s_retries;

#if CONFIG_SECURE_FLASH_ENC_ENABLED
#error "give_another_start() changes a state in otadata without erasing. This does not work with flash encryption."
#endif

static esp_ota_img_states_t running_state(void)
{
    esp_ota_img_states_t state = ESP_OTA_IMG_UNDEFINED;
    if (esp_ota_get_state_partition(esp_ota_get_running_partition(), &state) != ESP_OK) {
        state = ESP_OTA_IMG_UNDEFINED;
    }
    return state;
}

/* PENDING_VERIFY (1) back to NEW (0) in place: only bits are cleared, no erase, safe if the supply fails */
static esp_err_t give_another_start(void)
{
    const esp_partition_t *part = esp_partition_find_first(ESP_PARTITION_TYPE_DATA, ESP_PARTITION_SUBTYPE_DATA_OTA, NULL);
    if (part == NULL) {
        return ESP_ERR_NOT_FOUND;
    }
    for (int i = 0; i < 2; i++) {
        esp_ota_select_entry_t e;
        const size_t offset = (size_t)i * part->erase_size;
        if (esp_partition_read(part, offset, &e, sizeof(e)) != ESP_OK || e.ota_seq == UINT32_MAX ||
            e.crc != esp_rom_crc32_le(UINT32_MAX, (const uint8_t *)&e.ota_seq, sizeof(e.ota_seq)) ||
            e.ota_state != ESP_OTA_IMG_PENDING_VERIFY) {
            continue;
        }
        const uint32_t state = ESP_OTA_IMG_NEW;
        return esp_partition_write(part, offset + offsetof(esp_ota_select_entry_t, ota_state), &state, sizeof(state));
    }
    return ESP_ERR_NOT_FOUND;
}

static void planned_restart(void)
{
    if (!s_on_trial) {
        return;
    }
    if (s_not_counted) {
        give_another_start();
        return;
    }
    const uint8_t tries = tbr_settings_get_u8(KEY_TRIES, 0);
    if (tries >= TBR_TRIAL_RESTARTS) {
        ESP_LOGE(TAG, "New firmware not confirmed after %d planned restarts, returning to the previous one", tries);
        return;
    }
    if (tbr_settings_set_u8(KEY_TRIES, tries + 1) == ESP_OK) {
        give_another_start();
    }
}

void tbr_rollback_init(void)
{
    const esp_ota_img_states_t state = running_state();
    const uint8_t pending = tbr_settings_get_u8(KEY_PENDING, 0);

    s_on_trial = state == ESP_OTA_IMG_PENDING_VERIFY;
    s_returned = pending != 0 && !s_on_trial && state != ESP_OTA_IMG_NEW && esp_ota_get_last_invalid_partition() != NULL;
    if (s_on_trial) {
        ESP_LOGW(TAG, "New firmware on trial, confirmed after %d s of operation", CONFIG_TBR_GUARD_STABLE_S);
    } else if (s_returned) {
        ESP_LOGE(TAG, "The last update did not run stable, the previous firmware is active again");
    }
    ESP_ERROR_CHECK_WITHOUT_ABORT(esp_register_shutdown_handler(planned_restart));
}

void tbr_rollback_next_restart_not_counted(void)
{
    s_not_counted = true;
}

uint32_t tbr_rollback_retry_delay_s(void)
{
    if (!s_on_trial) {
        return 10;
    }
    /* On trial every start makes the bootloader rewrite a sector of otadata: 10, 20, 40 ... 640 s, then every 15 min */
    if (s_retry_magic != RETRY_MAGIC) {
        s_retry_magic = RETRY_MAGIC;
        s_retries = 0;
    }
    const uint32_t delay = s_retries < 7 ? 10u << s_retries : 900u;
    s_retries++;
    return delay;
}

bool tbr_rollback_on_trial(void)
{
    return s_on_trial;
}

void tbr_rollback_note_update(int8_t previous_rcp_slot)
{
    s_retry_magic = 0;
    tbr_settings_set_u8(KEY_TRIES, 0);
    tbr_settings_set_u8(KEY_PENDING, (uint8_t)(1 + previous_rcp_slot));
}

void tbr_rollback_restore_rcp(void)
{
    if (!s_returned) {
        const uint8_t copy = tbr_settings_get_u8(KEY_SLOT, 0);
        if (tbr_storage_recovered() && copy != 0 && esp_rcp_get_update_seq() != (int8_t)(copy - 1)) {
            esp_rcp_mark_image_verified(false);
        }
        if (copy != (uint8_t)(1 + esp_rcp_get_update_seq())) {
            tbr_settings_set_u8(KEY_SLOT, (uint8_t)(1 + esp_rcp_get_update_seq()));
        }
        return;
    }
    const int8_t previous = (int8_t)(tbr_settings_get_u8(KEY_PENDING, 1) - 1);
    if (esp_rcp_get_update_seq() != previous) {
        /* "not verified" makes the component use the other of its two storage slots */
        ESP_LOGW(TAG, "Previous firmware of the ESP32-H2 selected");
        esp_rcp_mark_image_verified(false);
    }
    tbr_settings_set_u8(KEY_PENDING, 0);
    tbr_settings_set_u8(KEY_SLOT, (uint8_t)(1 + previous));
    s_returned = false;
}

static bool backbone_has_address(void)
{
    esp_netif_t *netif = NULL;
    while ((netif = esp_netif_next_unsafe(netif)) != NULL) {
        esp_netif_ip_info_t ip;
        if (esp_netif_is_netif_up(netif) && esp_netif_get_ip_info(netif, &ip) == ESP_OK && ip.ip.addr != 0) {
            return true;
        }
    }
    return false;
}

static bool update_server_answers(void)
{
#if CONFIG_TBR_OTA_ENABLE
    static const char request[] = "GET /ota HTTP/1.0\r\n\r\n";
    const struct timeval timeout = {.tv_sec = 5};
    struct sockaddr_in addr = {
        .sin_family = AF_INET, .sin_port = htons(CONFIG_TBR_OTA_PORT), .sin_addr.s_addr = htonl(INADDR_LOOPBACK)};
    char answer[16] = "";
    int s = socket(AF_INET, SOCK_STREAM, 0);
    if (s < 0) {
        return false;
    }
    setsockopt(s, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof(timeout));
    setsockopt(s, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof(timeout));
    if (connect(s, (struct sockaddr *)&addr, sizeof(addr)) == 0 && send(s, request, sizeof(request) - 1, 0) > 0) {
        size_t n = 0;
        while (n < 12) {
            const int r = recv(s, answer + n, 12 - n, 0);
            if (r <= 0) {
                break;
            }
            n += (size_t)r;
        }
    }
    close(s);
    return strncmp(answer, "HTTP/1.", 7) == 0 && strncmp(answer + 8, " 200", 4) == 0;
#else
    return true;
#endif
}

static void watch_task(void *arg)
{
    (void)arg;
    while (true) {
        vTaskDelay(pdMS_TO_TICKS(10000));
        if (esp_timer_get_time() < (int64_t)CONFIG_TBR_GUARD_STABLE_S * 1000000LL) {
            continue;
        }
        if (backbone_has_address() && update_server_answers()) {
            break;
        }
    }
    s_retry_magic = 0;
    if (esp_ota_mark_app_valid_cancel_rollback() == ESP_OK) {
        s_on_trial = false;
        tbr_settings_set_u8(KEY_PENDING, 0);
        tbr_settings_set_u8(KEY_TRIES, 0);
        ESP_LOGI(TAG, "New firmware confirmed");
    } else {
        ESP_LOGE(TAG, "New firmware could not be confirmed");
    }
    vTaskDelete(NULL);
}

void tbr_rollback_watch_start(void)
{
    /* NEW is left over when the bootloader does not know the trial (installed with V1.1) */
    if (s_on_trial || running_state() == ESP_OTA_IMG_NEW) {
        xTaskCreate(watch_task, "tbr_confirm", 4096, NULL, 2, NULL);
    }
}
