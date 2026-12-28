/*
 * SPDX-FileCopyrightText: 2022 Espressif Systems (Shanghai) CO LTD
 * SPDX-FileContributor: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - application entry
 *
 * Based on examples/basic_thread_border_router/main/esp_ot_br.c of the ESP Thread Border Router SDK.
 * Changes: board functions (LEDs, settings, console command "tbr", network update server, restart guard),
 * mDNS host name with the MAC address, the HTTPS download command "ot ota" is not used.
 */
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

#include "sdkconfig.h"

#include "esp_check.h"
#include "esp_err.h"
#include "esp_event.h"
#include "esp_log.h"
#include "esp_mac.h"
#include "esp_netif.h"
#include "esp_openthread.h"
#include "esp_openthread_border_router.h"
#include "esp_openthread_netif_glue.h"
#include "esp_openthread_types.h"
#include "esp_ot_config.h"
#include "esp_rcp_update.h"
#include "esp_spiffs.h"
#include "esp_vfs_eventfd.h"
#include "mdns.h"
#include "driver/uart.h"
#include "freertos/FreeRTOS.h"

#include "border_router_launch.h"
#include "esp_br_web.h"
#include "tbr_board.h"

#define TAG "tbr_main"

#if CONFIG_EXAMPLE_CONNECT_ETHERNET && CONFIG_EXAMPLE_CONNECT_WIFI
#error "Select one backbone: Ethernet (sdkconfig.defaults.eth) or Wi-Fi (sdkconfig.defaults.wifi)"
#endif
#if CONFIG_EXAMPLE_CONNECT_ETHERNET && CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE
#error "External coexistence belongs to the Wi-Fi build; the Ethernet build keeps Wi-Fi off"
#endif

static esp_err_t init_spiffs(bool format_rcp)
{
#if CONFIG_AUTO_UPDATE_RCP
    esp_vfs_spiffs_conf_t rcp_fw_conf = {.base_path = "/" CONFIG_RCP_PARTITION_NAME,
                                         .partition_label = CONFIG_RCP_PARTITION_NAME,
                                         .max_files = 10,
                                         .format_if_mount_failed = format_rcp};
    ESP_RETURN_ON_ERROR(esp_vfs_spiffs_register(&rcp_fw_conf), TAG, "Failed to mount rcp firmware storage");
#endif
#if CONFIG_OPENTHREAD_BR_START_WEB
    esp_vfs_spiffs_conf_t web_server_conf = {
        .base_path = "/spiffs", .partition_label = "web_storage", .max_files = 10, .format_if_mount_failed = false};
    ESP_RETURN_ON_ERROR(esp_vfs_spiffs_register(&web_server_conf), TAG, "Failed to mount web storage");
#endif
    return ESP_OK;
}

void app_main(void)
{
    const bool service_mode = tbr_guard_init();

    // Used eventfds:
    // * netif
    // * task queue
    // * border router
    size_t max_eventfd = 3;

#if CONFIG_OPENTHREAD_RADIO_SPINEL_SPI
    // * SpiSpinelInterface (The Spi Spinel Interface needs an eventfd.)
    max_eventfd++;
#endif
#if CONFIG_OPENTHREAD_RADIO_TREL
    // * TREL reception (The Thread Radio Encapsulation Link needs an eventfd for reception.)
    max_eventfd++;
#endif
    esp_vfs_eventfd_config_t eventfd_config = {
        .max_fds = max_eventfd,
    };

    esp_openthread_config_t openthread_config = {
        .netif_config = ESP_NETIF_DEFAULT_OPENTHREAD(),
        .platform_config =
            {
                .radio_config = ESP_OPENTHREAD_DEFAULT_RADIO_CONFIG(),
                .host_config = ESP_OPENTHREAD_DEFAULT_HOST_CONFIG(),
                .port_config = ESP_OPENTHREAD_DEFAULT_PORT_CONFIG(),
            },
    };
    esp_rcp_update_config_t rcp_update_config = ESP_OPENTHREAD_RCP_UPDATE_CONFIG();
    ESP_ERROR_CHECK(esp_vfs_eventfd_register(&eventfd_config));

    // A damaged storage is erased and created again. In service mode an error must not end in another crash
    const esp_err_t storage = tbr_storage_init();
    if (service_mode) {
        ESP_ERROR_CHECK_WITHOUT_ABORT(storage);
    } else {
        ESP_ERROR_CHECK(storage);
    }
    ESP_ERROR_CHECK(esp_event_loop_create_default());
    tbr_settings_init();
    tbr_rollback_init();
    ESP_ERROR_CHECK(tbr_led_init());
    if (service_mode) {
        // A damaged storage must not end the service mode. The RCP storage is formatted if needed; the update fills it again
        ESP_ERROR_CHECK_WITHOUT_ABORT(init_spiffs(true));
    } else {
        ESP_ERROR_CHECK(init_spiffs(false));
    }
    ESP_ERROR_CHECK(esp_netif_init());

#if !CONFIG_OPENTHREAD_BR_AUTO_START && CONFIG_EXAMPLE_CONNECT_ETHERNET
#error Currently we do not support a manual way to connect ETH, if you want to use ETH, please enable OPENTHREAD_BR_AUTO_START.
#endif

    uint8_t mac[6] = {0};
    char hostname[32];
    esp_read_mac(mac, ESP_MAC_BASE);
    snprintf(hostname, sizeof(hostname), "%s-%02x%02x", CONFIG_TBR_HOSTNAME_PREFIX, mac[4], mac[5]);
    ESP_ERROR_CHECK(mdns_init());
    ESP_ERROR_CHECK(mdns_hostname_set(hostname));
    ESP_LOGI(TAG, "mDNS host name %s.local", hostname);

    if (service_mode) {
        // The update server needs the storage slot of the ESP32-H2 firmware
        ESP_ERROR_CHECK_WITHOUT_ABORT(esp_rcp_update_init(&rcp_update_config));
        ESP_ERROR_CHECK(tbr_ota_start());
        launch_backbone_only();
        tbr_guard_service_wait(); // does not return
    }

#if CONFIG_OPENTHREAD_BR_START_WEB
    esp_br_web_start("/spiffs");
#endif

    launch_openthread_border_router(&openthread_config, &rcp_update_config);

    tbr_cmd_register();
    ESP_ERROR_CHECK(tbr_ota_start());
    tbr_rollback_watch_start();
}
