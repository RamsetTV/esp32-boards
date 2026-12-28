/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - transmit power of both radios
 *
 * ESP32-H2 (Thread): the value is sent to the radio co-processor over Spinel. The host keeps it
 * and sends it again after every reset of the radio co-processor (OpenThread RadioSpinel).
 * ESP32-S3 (Wi-Fi, only in the Wi-Fi build): maximum transmit power after the Wi-Fi start.
 */
#include "sdkconfig.h"
#include "esp_log.h"
#include "esp_openthread.h"
#include "esp_openthread_lock.h"
#include "openthread/platform/radio.h"
#if CONFIG_EXAMPLE_CONNECT_WIFI
#include "esp_event.h"
#include "esp_wifi.h"
#endif

#include "tbr_board.h"

#define TAG "tbr_radio"

void tbr_apply_thread_tx_power(void)
{
    int8_t want = tbr_settings_thread_tx_power();
    int8_t now = 0;
    otError err;

    esp_openthread_lock_acquire(portMAX_DELAY);
    otInstance *instance = esp_openthread_get_instance();
    err = otPlatRadioSetTransmitPower(instance, want);
    if (err == OT_ERROR_NONE) {
        otPlatRadioGetTransmitPower(instance, &now);
    }
    esp_openthread_lock_release();

    if (err == OT_ERROR_NONE) {
        ESP_LOGI(TAG, "Thread transmit power set to %d dBm (radio reports %d dBm)", want, now);
    } else {
        ESP_LOGE(TAG, "Thread transmit power not set, error %d", (int)err);
    }
}

#if CONFIG_EXAMPLE_CONNECT_WIFI
void tbr_apply_wifi_tx_power(void)
{
    int8_t dbm = tbr_settings_wifi_tx_power();
    /* Unit of esp_wifi_set_max_tx_power: 0.25 dBm */
    esp_err_t err = esp_wifi_set_max_tx_power((int8_t)(dbm * 4));
    if (err == ESP_OK) {
        int8_t q = 0;
        esp_wifi_get_max_tx_power(&q);
        ESP_LOGI(TAG, "Wi-Fi maximum transmit power %d dBm (driver reports %d.%02d dBm)", dbm, q / 4, (q % 4) * 25);
    } else {
        ESP_LOGW(TAG, "Wi-Fi transmit power not set: %s", esp_err_to_name(err));
    }
}

static void on_wifi_start(void *arg, esp_event_base_t base, int32_t id, void *data)
{
    (void)arg;
    (void)base;
    (void)data;
    if (id == WIFI_EVENT_STA_START || id == WIFI_EVENT_AP_START) {
        tbr_apply_wifi_tx_power();
    }
}

void tbr_radio_register_wifi_events(void)
{
    ESP_ERROR_CHECK(esp_event_handler_register(WIFI_EVENT, ESP_EVENT_ANY_ID, on_wifi_start, NULL));
}
#else
void tbr_apply_wifi_tx_power(void)
{
}

void tbr_radio_register_wifi_events(void)
{
}
#endif
