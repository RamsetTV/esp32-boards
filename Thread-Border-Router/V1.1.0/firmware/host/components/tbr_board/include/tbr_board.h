/*
 * Thread Border Router V1.1 - board functions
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

/* Settings, stored in the NVS namespace "tbr". Every getter falls back to the Kconfig default. */
esp_err_t tbr_settings_init(void);
uint8_t tbr_settings_led_stat(void);
uint8_t tbr_settings_led_lan(void);
uint8_t tbr_settings_channel(void);
int8_t tbr_settings_thread_tx_power(void);
int8_t tbr_settings_wifi_tx_power(void);
esp_err_t tbr_settings_set_u8(const char *key, uint8_t value);
esp_err_t tbr_settings_set_i8(const char *key, int8_t value);
bool tbr_settings_ota_password(char *out, size_t out_len);
esp_err_t tbr_settings_set_ota_password(const char *password);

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

/* Console command "tbr" on the USB console. */
void tbr_cmd_register(void);

/* Radio settings applied by the border router launch code. */
void tbr_apply_thread_tx_power(void);
void tbr_apply_wifi_tx_power(void);
void tbr_radio_register_wifi_events(void);

#ifdef __cplusplus
}
#endif
