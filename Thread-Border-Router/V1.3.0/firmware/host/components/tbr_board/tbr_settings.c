/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - persistent settings (NVS namespace "tbr")
 *
 * The settings lie in their own partition "tbr_nvs". The default partition "nvs" belongs to ESP-IDF and
 * OpenThread. If it is damaged, it has to be erased; the password of the network update and the copy of the
 * Wi-Fi credentials then stay available, so that the board can still be updated over the network.
 * The same applies to the copy of the Thread dataset (tbr_dataset.c).
 * A board that was installed with V1.1 and updated over the network has no partition "tbr_nvs"; the settings
 * then stay in the default partition.
 */
#include <string.h>

#include "sdkconfig.h"
#include "esp_log.h"
#include "nvs.h"
#include "nvs_flash.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

#include "tbr_board.h"

#define TAG "tbr_settings"
#define TBR_NVS_NAMESPACE "tbr"
#define TBR_KEY_OTA_PW "ota_pw"
#define TBR_KEY_WIFI_SSID "wifi_ssid"
#define TBR_KEY_WIFI_PW "wifi_pw"
#define TBR_KEY_RECOVERY "restore" /* 1 = default partition erased, copies not put back yet */
#define TBR_PARTITION "tbr_nvs"

static const char *s_partition; /* set by tbr_storage_init() */

static esp_err_t open_storage(nvs_open_mode_t mode, nvs_handle_t *h)
{
    return nvs_open_from_partition(s_partition, TBR_NVS_NAMESPACE, mode, h);
}

static esp_err_t init_partition(const char *name)
{
    esp_err_t err = nvs_flash_init_partition(name);
    if (err == ESP_OK || err == ESP_ERR_NOT_FOUND || err == ESP_ERR_NO_MEM) {
        return err; /* erasing would not help */
    }
    if (err != ESP_ERR_NVS_NO_FREE_PAGES && err != ESP_ERR_NVS_NEW_VERSION_FOUND) {
        vTaskDelay(pdMS_TO_TICKS(100)); /* unexpected error: second attempt before anything is deleted */
        err = nvs_flash_init_partition(name);
        if (err == ESP_OK) {
            return ESP_OK;
        }
    }
    if (strcmp(name, NVS_DEFAULT_PART_NAME) == 0 && s_partition != NULL) {
        tbr_settings_set_u8(TBR_KEY_RECOVERY, 1);
    }
    ESP_LOGE(TAG, "Storage %s is damaged (%s), it is erased and created again", name, esp_err_to_name(err));
    err = nvs_flash_erase_partition(name);
    if (err == ESP_OK) {
        err = nvs_flash_init_partition(name);
    }
    return err;
}

esp_err_t tbr_storage_init(void)
{
    /* Own partition first: it has to be open when the default partition turns out to be damaged. */
    if (init_partition(TBR_PARTITION) == ESP_OK) {
        s_partition = TBR_PARTITION;
    } else {
        ESP_LOGW(TAG, "No partition %s, settings in the default partition", TBR_PARTITION);
    }
    const esp_err_t err = init_partition(NVS_DEFAULT_PART_NAME);
    if (s_partition == NULL) {
        s_partition = NVS_DEFAULT_PART_NAME;
    }
    return err;
}

bool tbr_storage_recovered(void)
{
    return tbr_settings_get_u8(TBR_KEY_RECOVERY, 0) != 0;
}

void tbr_storage_recovery_done(void)
{
    if (tbr_storage_recovered()) {
        tbr_settings_set_u8(TBR_KEY_RECOVERY, 0);
    }
}

esp_err_t tbr_storage_factory_reset(void)
{
    nvs_flash_deinit_partition(TBR_PARTITION);
    nvs_flash_deinit_partition(NVS_DEFAULT_PART_NAME);
    const esp_err_t own = nvs_flash_erase_partition(TBR_PARTITION);
    const esp_err_t err = nvs_flash_erase_partition(NVS_DEFAULT_PART_NAME);
    return own == ESP_OK || own == ESP_ERR_NOT_FOUND ? err : own;
}

static uint8_t get_u8(const char *key, uint8_t def, uint8_t min, uint8_t max)
{
    nvs_handle_t h;
    uint8_t v = def;
    if (open_storage(NVS_READONLY, &h) == ESP_OK) {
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
    if (open_storage(NVS_READONLY, &h) == ESP_OK) {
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
    esp_err_t err = open_storage(NVS_READWRITE, &h);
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

uint8_t tbr_settings_get_u8(const char *key, uint8_t def)
{
    return get_u8(key, def, 0, UINT8_MAX);
}

esp_err_t tbr_settings_set_u8(const char *key, uint8_t value)
{
    nvs_handle_t h;
    esp_err_t err = open_storage(NVS_READWRITE, &h);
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
    esp_err_t err = open_storage(NVS_READWRITE, &h);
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
    if (open_storage(NVS_READONLY, &h) == ESP_OK) {
        size_t len = out_len;
        ok = (nvs_get_str(h, TBR_KEY_OTA_PW, out, &len) == ESP_OK) && out[0] != '\0';
        nvs_close(h);
    }
    return ok;
}

esp_err_t tbr_settings_set_ota_password(const char *password)
{
    nvs_handle_t h;
    esp_err_t err = open_storage(NVS_READWRITE, &h);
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

static esp_err_t set_or_erase(nvs_handle_t h, const char *key, const char *value)
{
    if (value != NULL) {
        return nvs_set_str(h, key, value);
    }
    const esp_err_t err = nvs_erase_key(h, key);
    return err == ESP_ERR_NVS_NOT_FOUND ? ESP_OK : err;
}

esp_err_t tbr_settings_set_wifi_copy(const char *ssid, const char *password)
{
    nvs_handle_t h;
    esp_err_t err = open_storage(NVS_READWRITE, &h);
    if (err != ESP_OK) {
        return err;
    }
    err = set_or_erase(h, TBR_KEY_WIFI_SSID, ssid);
    if (err == ESP_OK) {
        err = set_or_erase(h, TBR_KEY_WIFI_PW, password);
    }
    if (err == ESP_OK) {
        err = nvs_commit(h);
    }
    nvs_close(h);
    return err;
}

bool tbr_settings_wifi_copy(char *ssid, size_t ssid_len, char *password, size_t password_len)
{
    nvs_handle_t h;
    bool ok = false;
    if (open_storage(NVS_READONLY, &h) == ESP_OK) {
        ok = nvs_get_str(h, TBR_KEY_WIFI_SSID, ssid, &ssid_len) == ESP_OK && ssid[0] != '\0' &&
             nvs_get_str(h, TBR_KEY_WIFI_PW, password, &password_len) == ESP_OK;
        nvs_close(h);
    }
    return ok;
}

esp_err_t tbr_settings_set_blob(const char *key, const void *data, size_t size)
{
    nvs_handle_t h;
    esp_err_t err = open_storage(NVS_READWRITE, &h);
    if (err != ESP_OK) {
        return err;
    }
    if (data != NULL) {
        err = nvs_set_blob(h, key, data, size);
    } else {
        err = nvs_erase_key(h, key);
        if (err == ESP_ERR_NVS_NOT_FOUND) {
            nvs_close(h);
            return ESP_OK; /* nothing stored, nothing written */
        }
    }
    if (err == ESP_OK) {
        err = nvs_commit(h);
    }
    nvs_close(h);
    return err;
}

bool tbr_settings_get_blob(const char *key, void *data, size_t size)
{
    nvs_handle_t h;
    bool ok = false;
    if (open_storage(NVS_READONLY, &h) == ESP_OK) {
        size_t stored = 0;
        if (nvs_get_blob(h, key, NULL, &stored) == ESP_OK && stored == size) {
            ok = nvs_get_blob(h, key, data, &stored) == ESP_OK;
        }
        nvs_close(h);
    }
    return ok;
}
