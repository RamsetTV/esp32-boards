/*
 * SPDX-FileCopyrightText: 2021-2026 Espressif Systems (Shanghai) CO LTD
 *
 * SPDX-License-Identifier: CC0-1.0
 *
 * Taken from examples/common/thread_border_router of the ESP Thread Border Router SDK (CC0-1.0).
 * Changed for the Thread Border Router V1.2 board (changes are also CC0-1.0):
 *  - a new network uses the channel from "tbr channel" / CONFIG_TBR_THREAD_CHANNEL instead of a random one,
 *  - network name TBR-<last two MAC bytes>,
 *  - the Thread transmit power is set after the start (and after an RCP update),
 *  - the Wi-Fi transmit power is set at every Wi-Fi start (Wi-Fi build only),
 *  - without SoftAP setup and without SSID in Kconfig the start waits for the Wi-Fi credentials
 *    from the console command "tbr wifi" instead of restarting at once; a failed connection
 *    restarts after 10 s (time to enter new credentials),
 *  - launch_backbone_only() for the service mode (tbr_guard.c).
 */

#include "border_router_launch.h"

#include <assert.h>
#include <stdio.h>
#include <string.h>

#include "esp_check.h"
#include "esp_log.h"
#include "esp_mac.h"
#include "esp_netif.h"
#include "esp_openthread.h"
#include "esp_openthread_border_router.h"
#include "esp_openthread_lock.h"
#include "esp_openthread_netif_glue.h"
#include "esp_openthread_types.h"
#include "esp_ot_cli_extension.h"
#include "esp_ot_rcp_update.h"
#include "esp_rcp_update.h"
#include "esp_vfs_eventfd.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#if CONFIG_OPENTHREAD_BR_SOFTAP_SETUP
#include "esp_br_wifi_config.h"
#endif
#include "openthread/backbone_router_ftd.h"
#include "openthread/border_router.h"
#include "openthread/cli.h"
#include "openthread/dataset_ftd.h"
#include "openthread/error.h"
#include "openthread/instance.h"
#include "openthread/ip6.h"
#include "openthread/logging.h"
#include "openthread/platform/radio.h"
#include "openthread/tasklet.h"
#include "openthread/thread_ftd.h"

#if CONFIG_OPENTHREAD_CLI_WIFI
#include "esp_ot_wifi_cmd.h"
#endif

#if CONFIG_OPENTHREAD_BR_AUTO_START
#include "esp_wifi.h"
#include "example_common_private.h"
#include "protocol_examples_common.h"
#endif
#include "ot_examples_common.h"
#include "tbr_board.h"
#include "tbr_dataset.h"

#if !CONFIG_EXAMPLE_CONNECT_WIFI && !CONFIG_EXAMPLE_CONNECT_ETHERNET
#error No backbone netif!
#endif

#define TAG "esp_ot_br"

#if CONFIG_EXAMPLE_CONNECT_WIFI && CONFIG_OPENTHREAD_BR_AUTO_START
/**
 * @brief Save Wi-Fi configuration to NVS and connect
 *
 * @param ssid Wi-Fi SSID
 * @param password Wi-Fi password (can be NULL for open network)
 * @return true if connection successful, false otherwise
 */
static bool wifi_config_save_and_connect(const char *ssid, const char *password)
{
    if (esp_ot_wifi_connect(ssid, password) == ESP_OK) {
        ESP_LOGI(TAG, "Connected to Wi-Fi: %s", ssid);

        // Save to NVS
        if (esp_ot_wifi_config_set_ssid(ssid) != ESP_OK) {
            ESP_LOGE(TAG, "Failed to save Wi-Fi SSID to NVS");
            return false;
        }

        if (password && strlen(password) > 0) {
            if (esp_ot_wifi_config_set_password(password) != ESP_OK) {
                ESP_LOGE(TAG, "Failed to save Wi-Fi password to NVS");
                return false;
            }
        } else {
            // Clear password for open network
            if (esp_ot_wifi_config_set_password("") != ESP_OK) {
                ESP_LOGE(TAG, "Failed to clear Wi-Fi password in NVS");
                return false;
            }
        }
        return true;
    }
    return false;
}
#endif

#if CONFIG_OPENTHREAD_BR_AUTO_START && CONFIG_EXAMPLE_CONNECT_WIFI
/* The default NVS partition had to be erased: take the credentials from the copy (tbr_settings.c) */
static void wifi_restore_copy(void)
{
    char ssid[32] = "";
    char password[64] = "";
    if (tbr_storage_recovered() && esp_ot_wifi_config_get_ssid(ssid) != ESP_OK &&
        tbr_settings_wifi_copy(ssid, sizeof(ssid), password, sizeof(password))) {
        ESP_LOGW(TAG, "Wi-Fi credentials restored from the copy");
        esp_ot_wifi_config_set_ssid(ssid);
        esp_ot_wifi_config_set_password(password);
    }
}

/* Waits and restarts to try again. New credentials entered in the meantime are used at once. Does not return. */
static void wifi_wait_and_restart(const char *ssid, const char *password)
{
    const uint32_t delay = tbr_rollback_retry_delay_s();
    ESP_LOGE(TAG, "Restart in %lu s to try again (new credentials: tbr wifi, delete: tbr wifi --clear)", (unsigned long)delay);
    for (uint32_t i = 0; i < delay; i++) {
        char new_ssid[32] = "";
        char new_password[64] = "";
        vTaskDelay(pdMS_TO_TICKS(1000));
        const bool stored = esp_ot_wifi_config_get_ssid(new_ssid) == ESP_OK;
        if (stored) {
            esp_ot_wifi_config_get_password(new_password);
        }
        const bool changed = stored && (strcmp(new_ssid, ssid) != 0 || strcmp(new_password, password) != 0);
        memset(new_password, 0, sizeof(new_password));
        if (changed) {
            vTaskDelay(pdMS_TO_TICKS(1000)); /* the command stores name and password one after the other */
            break;
        }
    }
    tbr_rollback_next_restart_not_counted();
    esp_restart();
}

static void wifi_keep_copy(const char *ssid, const char *password)
{
    char old_ssid[32] = "";
    char old_password[64] = "";
    if (!tbr_settings_wifi_copy(old_ssid, sizeof(old_ssid), old_password, sizeof(old_password)) ||
        strcmp(ssid, old_ssid) != 0 || strcmp(password, old_password) != 0) {
        tbr_settings_set_wifi_copy(ssid, password);
    }
}
#endif

#if CONFIG_OPENTHREAD_BR_AUTO_START
static void ot_br_init(void *ctx)
{
#if CONFIG_EXAMPLE_CONNECT_WIFI
    // Wi-Fi connection mode - two ways to get Wi-Fi parameters:
    // 1. CONFIG_OPENTHREAD_BR_SOFTAP_SETUP: via SoftAP Web interface
    // 2. CONFIG_EXAMPLE_WIFI_SSID: from Kconfig
    char wifi_ssid[32] = "";
    char wifi_password[64] = "";
    bool has_nvs_wifi_config = false;

    ESP_ERROR_CHECK(esp_ot_wifi_config_init());
    wifi_restore_copy();

    // Check if Wi-Fi configuration exists in NVS
    if (esp_ot_wifi_config_get_ssid(wifi_ssid) == ESP_OK) {
        esp_ot_wifi_config_get_password(wifi_password);
        has_nvs_wifi_config = true;
    }

    if (has_nvs_wifi_config && esp_ot_wifi_connect(wifi_ssid, wifi_password) == ESP_OK) {
        ESP_LOGI(TAG, "Connected to Wi-Fi: %s", wifi_ssid);
        wifi_keep_copy(wifi_ssid, wifi_password);
    } else {
#if CONFIG_OPENTHREAD_BR_SOFTAP_SETUP
        // SoftAP Wi-Fi configuration mode
        esp_br_wifi_config_start();

        // Wait for user to configure Wi-Fi via web interface (wait forever)
        esp_br_wifi_config_get_configured_wifi(wifi_ssid, sizeof(wifi_ssid), wifi_password, sizeof(wifi_password), 0);

        // Stop SoftAP mode
        esp_br_wifi_config_stop();
#else
        if (has_nvs_wifi_config) {
            // Stored credentials did not connect: keep them and try again after a restart
            ESP_LOGE(TAG, "Failed to connect to Wi-Fi: %s", wifi_ssid);
            wifi_wait_and_restart(wifi_ssid, wifi_password);
        } else if (strlen(CONFIG_EXAMPLE_WIFI_SSID) > 0) {
            // Standard Wi-Fi connection mode - get from Kconfig
            strncpy(wifi_ssid, CONFIG_EXAMPLE_WIFI_SSID, sizeof(wifi_ssid) - 1);
            wifi_ssid[sizeof(wifi_ssid) - 1] = '\0';
            strncpy(wifi_password, CONFIG_EXAMPLE_WIFI_PASSWORD, sizeof(wifi_password) - 1);
            wifi_password[sizeof(wifi_password) - 1] = '\0';
        } else {
            // Neutral image: wait until "tbr wifi <ssid> [<password>]" has stored the credentials
            ESP_LOGW(TAG, "No Wi-Fi credentials stored. Enter: tbr wifi <ssid> [<password>]");
            int waited = 0;
            while (esp_ot_wifi_config_get_ssid(wifi_ssid) != ESP_OK || wifi_ssid[0] == '\0') {
                vTaskDelay(pdMS_TO_TICKS(1000));
                if (++waited % 30 == 0) {
                    ESP_LOGW(TAG, "Still waiting for Wi-Fi credentials: tbr wifi <ssid> [<password>]");
                }
            }
            esp_ot_wifi_config_get_password(wifi_password);
        }
#endif

        // Connect to Wi-Fi and save to NVS
        if (!wifi_config_save_and_connect(wifi_ssid, wifi_password)) {
            // In auto-start mode, Wi-Fi must be configured and connected before initializing the OpenThread stack
            ESP_LOGE(TAG, "Failed to connect to Wi-Fi: %s", wifi_ssid);
            wifi_wait_and_restart(wifi_ssid, wifi_password);
        }
    }
#elif CONFIG_EXAMPLE_CONNECT_ETHERNET
    // Ethernet connection mode
    ESP_ERROR_CHECK(example_ethernet_connect());
#endif // CONFIG_EXAMPLE_CONNECT_WIFI || CONFIG_EXAMPLE_CONNECT_ETHERNET

    esp_openthread_lock_acquire(portMAX_DELAY);
    esp_openthread_set_backbone_netif(get_example_netif());
    ESP_ERROR_CHECK(esp_openthread_border_router_init());
#if CONFIG_EXAMPLE_CONNECT_WIFI
    esp_ot_wifi_border_router_init_flag_set(true);
#endif

    otOperationalDatasetTlvs dataset;
    otOperationalDatasetTlvs *dataset_ptr = &dataset;
    otError error = otDatasetGetActiveTlvs(esp_openthread_get_instance(), &dataset);
    if (error != OT_ERROR_NONE && !tbr_dataset_restore(&dataset)) {
#if CONFIG_OPENTHREAD_AUTO_START_DATASET_FIELDS || CONFIG_OPENTHREAD_AUTO_START_DATASET_TLVS
        // Individual Kconfig fields, or one hexadecimal TLV string.
        dataset_ptr = NULL;
#else
        // RANDOM mode, and IDF versions that do not have this dataset-mode choice.
        otOperationalDataset new_dataset;
        error = otDatasetCreateNewNetwork(esp_openthread_get_instance(), &new_dataset);
        assert(error == OT_ERROR_NONE);
        // Set network name to ESP-BR-<MAC address>
        uint8_t mac[6];
        if (esp_read_mac(mac, ESP_MAC_BASE) == ESP_OK) {
            char network_name[OT_NETWORK_NAME_MAX_SIZE + 1];
            snprintf(network_name, sizeof(network_name), "TBR-%02X%02X", mac[4], mac[5]);
            memcpy(new_dataset.mNetworkName.m8, network_name, strlen(network_name) + 1);
            new_dataset.mComponents.mIsNetworkNamePresent = true;
        }
        // Fixed channel instead of a random one, see CONFIG_TBR_THREAD_CHANNEL
        new_dataset.mChannel = tbr_settings_channel();
        new_dataset.mComponents.mIsChannelPresent = true;
        otDatasetConvertToTlvs(&new_dataset, &dataset);
        ESP_LOGI(TAG, "Created new Thread dataset with random keys on channel %u", new_dataset.mChannel);
#endif
    }
    ESP_ERROR_CHECK(esp_openthread_auto_start(dataset_ptr));
    tbr_dataset_watch(esp_openthread_get_instance());
    tbr_storage_recovery_done();
    memset(&dataset, 0, sizeof(dataset));
    esp_openthread_lock_release();

    vTaskDelete(NULL);
}
#endif // CONFIG_OPENTHREAD_BR_AUTO_START

#if CONFIG_OPENTHREAD_BR_AUTO_START
static void backbone_task(void *ctx)
{
    (void)ctx;
#if CONFIG_EXAMPLE_CONNECT_WIFI
    char wifi_ssid[32] = "";
    char wifi_password[64] = "";
    if (esp_ot_wifi_config_init() == ESP_OK) {
        wifi_restore_copy();
    }
    if (esp_ot_wifi_config_get_ssid(wifi_ssid) == ESP_OK) {
        esp_ot_wifi_config_get_password(wifi_password);
        if (esp_ot_wifi_connect(wifi_ssid, wifi_password) != ESP_OK) {
            ESP_LOGE(TAG, "Service mode: no connection to Wi-Fi %s", wifi_ssid);
        }
    } else {
        ESP_LOGW(TAG, "Service mode: no Wi-Fi credentials stored");
    }
#else
    // Waits for an address; errors are only logged so that the service mode does not end in another crash
    esp_err_t err = example_ethernet_connect();
    if (err != ESP_OK) {
        ESP_LOGE(TAG, "Service mode: Ethernet not connected: %s", esp_err_to_name(err));
    }
#endif
    vTaskDelete(NULL);
}
#endif

void launch_backbone_only(void)
{
#if CONFIG_OPENTHREAD_BR_AUTO_START
    tbr_radio_register_wifi_events();
    xTaskCreate(backbone_task, "backbone", 6144, NULL, 4, NULL);
#endif
}

void launch_openthread_border_router(const esp_openthread_config_t *config,
                                     const esp_rcp_update_config_t *update_config)
{
#if CONFIG_OPENTHREAD_CLI
    ot_console_start();
#endif

#if CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE
    ot_external_coexist_init();
#endif

    tbr_radio_register_wifi_events();

#if CONFIG_AUTO_UPDATE_RCP
    ESP_ERROR_CHECK(esp_rcp_update_init(update_config));
    tbr_rollback_restore_rcp();
    esp_ot_register_rcp_handler();
#else
    OT_UNUSED_VARIABLE(update_config);
#endif

    ESP_ERROR_CHECK(esp_openthread_start(config));
#if CONFIG_AUTO_UPDATE_RCP
    esp_ot_update_rcp_if_different();
#endif
    tbr_apply_thread_tx_power();
#if CONFIG_OPENTHREAD_CLI_ESP_EXTENSION
    esp_cli_custom_command_init();
#endif
    ot_register_external_commands();
#if CONFIG_OPENTHREAD_BR_AUTO_START
    xTaskCreate(ot_br_init, "ot_br_init", 8192, NULL, 4, NULL);
#endif
}
