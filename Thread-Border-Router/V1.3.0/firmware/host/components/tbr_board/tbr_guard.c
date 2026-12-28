/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - restart guard
 *
 * The task watchdog of ESP-IDF restarts the ESP32-S3 when one core is occupied for longer than
 * CONFIG_ESP_TASK_WDT_TIMEOUT_S. If the cause is permanent (for example a damaged setting), the board
 * would restart again and again and could not be updated over the network any more. The guard counts
 * restarts caused by a watchdog or a crash. After CONFIG_TBR_GUARD_LIMIT of them, each within
 * CONFIG_TBR_GUARD_STABLE_S seconds after the start, the next start runs in service mode: only the
 * backbone and the update server are started, Thread and the web GUI stay off. After
 * CONFIG_TBR_GUARD_SERVICE_MIN minutes without an update the board restarts and tries a normal start.
 *
 * The counter lies in RTC memory: it survives a restart and is cleared when the supply is switched off.
 */
#include <inttypes.h>

#include "sdkconfig.h"
#include "esp_attr.h"
#include "esp_log.h"
#include "esp_system.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

#include "tbr_board.h"

#define TAG "tbr_guard"
#define GUARD_MAGIC 0x54425232u /* "TBR2" */

static RTC_NOINIT_ATTR uint32_t s_magic;
static RTC_NOINIT_ATTR uint32_t s_count;
static bool s_service;

static void stable_cb(void *arg)
{
    (void)arg;
    s_count = 0;
}

bool tbr_guard_init(void)
{
    const esp_reset_reason_t reason = esp_reset_reason();
    const bool crash = reason == ESP_RST_PANIC || reason == ESP_RST_INT_WDT || reason == ESP_RST_TASK_WDT ||
                       reason == ESP_RST_WDT;

    if (s_magic != GUARD_MAGIC || !crash) {
        s_magic = GUARD_MAGIC;
        s_count = 0;
    } else {
        s_count++;
    }
    s_service = s_count >= CONFIG_TBR_GUARD_LIMIT;
    if (crash) {
        ESP_LOGW(TAG, "Restart after a crash or watchdog (reason %d), number %" PRIu32 " in a row", (int)reason, s_count);
    }
    if (!s_service) {
        /* Without this timer the counter is only cleared by the next planned restart, which is harmless. */
        const esp_timer_create_args_t args = {.callback = stable_cb, .name = "tbr_guard"};
        esp_timer_handle_t t;
        if (esp_timer_create(&args, &t) == ESP_OK) {
            esp_timer_start_once(t, (uint64_t)CONFIG_TBR_GUARD_STABLE_S * 1000000ULL);
        }
    }
    return s_service;
}

bool tbr_guard_service_mode(void)
{
    return s_service;
}

void tbr_guard_service_wait(void)
{
    ESP_LOGW(TAG, "Service mode: Thread is off, update over the network possible, normal start in %d min",
             CONFIG_TBR_GUARD_SERVICE_MIN);
    vTaskDelay(pdMS_TO_TICKS(CONFIG_TBR_GUARD_SERVICE_MIN * 60 * 1000));
    while (tbr_ota_busy()) {
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
    esp_restart(); /* planned restart: the counter starts at 0 again */
}
