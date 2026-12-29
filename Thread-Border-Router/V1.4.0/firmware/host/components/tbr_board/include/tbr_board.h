/*
 * Thread Border Router V1.2 - board functions
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#pragma once

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#include "esp_err.h"

#ifdef __cplusplus
extern "C" {
#endif

/* Storage: opens the NVS partitions. A partition that cannot be opened is erased and created again.
 * Returns the result for the default partition "nvs" (Thread dataset, Wi-Fi credentials, slot of the ESP32-H2 firmware). */
esp_err_t tbr_storage_init(void);
/* true when the default partition had to be erased and the copies have not been put back yet. The mark is stored before
 * the partition is erased, so that a loss of supply in between does no harm. */
bool tbr_storage_recovered(void);
void tbr_storage_recovery_done(void);
/* Erases both partitions. The caller has to restart the board. */
esp_err_t tbr_storage_factory_reset(void);

/* Settings, stored in the NVS namespace "tbr" of the partition "tbr_nvs". Every getter falls back to the Kconfig default. */
esp_err_t tbr_settings_init(void);
uint8_t tbr_settings_get_u8(const char *key, uint8_t def);
uint8_t tbr_settings_led_stat(void);
uint8_t tbr_settings_led_lan(void);
uint8_t tbr_settings_channel(void);
int8_t tbr_settings_thread_tx_power(void);
int8_t tbr_settings_wifi_tx_power(void);
esp_err_t tbr_settings_set_u8(const char *key, uint8_t value);
esp_err_t tbr_settings_set_i8(const char *key, int8_t value);
bool tbr_settings_ota_password(char *out, size_t out_len);
esp_err_t tbr_settings_set_ota_password(const char *password);
/* Fixed-size data; NULL deletes it. The getter returns true only when the stored size matches. */
esp_err_t tbr_settings_set_blob(const char *key, const void *data, size_t size);
bool tbr_settings_get_blob(const char *key, void *data, size_t size);
/* Copy of the Wi-Fi credentials, used only when the default partition had to be erased. NULL deletes it. */
esp_err_t tbr_settings_set_wifi_copy(const char *ssid, const char *password);
bool tbr_settings_wifi_copy(char *ssid, size_t ssid_len, char *password, size_t password_len);

#define TBR_KEY_LED_STAT "led_stat"
#define TBR_KEY_LED_LAN "led_lan"
#define TBR_KEY_CHANNEL "channel"
#define TBR_KEY_TXP_THREAD "txp_thread"
#define TBR_KEY_TXP_WIFI "txp_wifi"

/* LEDs: LED_STAT (IO48) and LAN_LED (IO47), both dimmed with LEDC. */
esp_err_t tbr_led_init(void);
void tbr_led_set_stat_brightness(uint8_t percent);
void tbr_led_set_lan_brightness(uint8_t percent);
void tbr_led_set_ota_active(bool active);

/* Network update over HTTP (POST /ota, HTTP basic authentication). */
esp_err_t tbr_ota_start(void);

/* true while an update is being received */
bool tbr_ota_busy(void);

/* Restart guard: call first in app_main. true = service mode after repeated crashes (tbr_guard.c). */
bool tbr_guard_init(void);
bool tbr_guard_service_mode(void);
void tbr_guard_service_wait(void);

/* New firmware on trial until it has run stable, otherwise return to the previous one (tbr_rollback.c). */
void tbr_rollback_init(void);
bool tbr_rollback_on_trial(void);
uint32_t tbr_rollback_retry_delay_s(void); /* waiting time before a restart because the network is missing; grows on trial */
void tbr_rollback_next_restart_not_counted(void); /* the restart that follows has an external cause */
void tbr_rollback_note_update(int8_t previous_rcp_slot);
void tbr_rollback_restore_rcp(void); /* after esp_rcp_update_init() */
void tbr_rollback_watch_start(void); /* after tbr_ota_start() */

/* Console command "tbr" on the USB console. */
void tbr_cmd_register(void);

/* Radio settings applied by the border router launch code. */
void tbr_apply_thread_tx_power(void);
void tbr_apply_wifi_tx_power(void);
void tbr_radio_register_wifi_events(void);

/* Backbone without Thread, used in service mode. */
void launch_backbone_only(void);

#ifdef __cplusplus
}
#endif
