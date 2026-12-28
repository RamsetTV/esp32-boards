/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.1 - persistent settings (NVS namespace "tbr")
 */
#include <string.h>

#include "sdkconfig.h"
#include "esp_log.h"
#include "nvs.h"
#include "nvs_flash.h"

#include "tbr_board.h"

#define TAG "tbr_settings"
#define TBR_NVS_NAMESPACE "tbr"
#define TBR_KEY_OTA_PW "ota_pw"

static uint8_t get_u8(const char *key, uint8_t def, uint8_t min, uint8_t max)
{
    nvs_handle_t h;
    uint8_t v = def;
    if (nvs_open(TBR_NVS_NAMESPACE, NVS_READONLY, &h) == ESP_OK) {
        if (nvs_get_u8(h, key, &v) != ESP_OK) {
            v = def;
        }
        nvs_close(h);
    }
    if (v < min || v > max) {
        v = def;
    }
    return v;
}

static int8_t get_i8(const char *key, int8_t def, int8_t min, int8_t max)
{
    nvs_handle_t h;
    int8_t v = def;
    if (nvs_open(TBR_NVS_NAMESPACE, NVS_READONLY, &h) == ESP_OK) {
        if (nvs_get_i8(h, key, &v) != ESP_OK) {
            v = def;
        }
        nvs_close(h);
    }
    if (v < min || v > max) {
        v = def;
    }
    return v;
}

esp_err_t tbr_settings_init(void)
{
    /* Creates the namespace on the first start, so that later read-only opens succeed. */
    nvs_handle_t h;
    esp_err_t err = nvs_open(TBR_NVS_NAMESPACE, NVS_READWRITE, &h);
    if (err == ESP_OK) {
        nvs_close(h);
    } else {
        ESP_LOGW(TAG, "NVS namespace not available: %s", esp_err_to_name(err));
    }
    return err;
}

uint8_t tbr_settings_led_stat(void)
{
    return get_u8(TBR_KEY_LED_STAT, CONFIG_TBR_LED_STAT_BRIGHTNESS, 0, 100);
}

uint8_t tbr_settings_led_lan(void)
{
    return get_u8(TBR_KEY_LED_LAN, CONFIG_TBR_LAN_LED_BRIGHTNESS, 5, 100);
}

uint8_t tbr_settings_channel(void)
{
    return get_u8(TBR_KEY_CHANNEL, CONFIG_TBR_THREAD_CHANNEL, 11, 26);
}

int8_t tbr_settings_thread_tx_power(void)
{
    return get_i8(TBR_KEY_TXP_THREAD, CONFIG_TBR_THREAD_TX_POWER_DBM, -24, 20);
}

int8_t tbr_settings_wifi_tx_power(void)
{
#if CONFIG_EXAMPLE_CONNECT_WIFI
    return get_i8(TBR_KEY_TXP_WIFI, CONFIG_TBR_WIFI_TX_POWER_DBM, 2, 20);
#else
    return 0;
#endif
}

esp_err_t tbr_settings_set_u8(const char *key, uint8_t value)
{
    nvs_handle_t h;
    esp_err_t err = nvs_open(TBR_NVS_NAMESPACE, NVS_READWRITE, &h);
    if (err != ESP_OK) {
        return err;
    }
    err = nvs_set_u8(h, key, value);
    if (err == ESP_OK) {
        err = nvs_commit(h);
    }
    nvs_close(h);
    return err;
}

esp_err_t tbr_settings_set_i8(const char *key, int8_t value)
{
    nvs_handle_t h;
    esp_err_t err = nvs_open(TBR_NVS_NAMESPACE, NVS_READWRITE, &h);
    if (err != ESP_OK) {
        return err;
    }
    err = nvs_set_i8(h, key, value);
    if (err == ESP_OK) {
        err = nvs_commit(h);
    }
    nvs_close(h);
    return err;
}

bool tbr_settings_ota_password(char *out, size_t out_len)
{
    nvs_handle_t h;
    bool ok = false;
    if (out_len == 0) {
        return false;
    }
    out[0] = '\0';
    if (nvs_open(TBR_NVS_NAMESPACE, NVS_READONLY, &h) == ESP_OK) {
        size_t len = out_len;
        ok = (nvs_get_str(h, TBR_KEY_OTA_PW, out, &len) == ESP_OK) && out[0] != '\0';
        nvs_close(h);
    }
    return ok;
}

esp_err_t tbr_settings_set_ota_password(const char *password)
{
    nvs_handle_t h;
    esp_err_t err = nvs_open(TBR_NVS_NAMESPACE, NVS_READWRITE, &h);
    if (err != ESP_OK) {
        return err;
    }
    if (password == NULL || password[0] == '\0') {
        err = nvs_erase_key(h, TBR_KEY_OTA_PW);
        if (err == ESP_ERR_NVS_NOT_FOUND) {
            err = ESP_OK;
        }
    } else {
        err = nvs_set_str(h, TBR_KEY_OTA_PW, password);
    }
    if (err == ESP_OK) {
        err = nvs_commit(h);
    }
    nvs_close(h);
    return err;
}
