/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - console command "tbr" (USB console, same prompt as the "ot" commands)
 *
 *   tbr                          show settings
 *   tbr led stat <0-100>         brightness of the status LED in percent
 *   tbr led lan <5-100>          brightness of the RJ45 LEDs in percent (never below 5)
 *   tbr txpower thread <dBm>     transmit power of the ESP32-H2, -24 to 20
 *   tbr txpower wifi <dBm>       maximum transmit power of the ESP32-S3 Wi-Fi, 2 to 20 (Wi-Fi build only)
 *   tbr channel <11-26>          channel for a new Thread network formed by this board
 *   tbr ota-password <text>      password for the network update, 8 to 64 characters
 *   tbr ota-password --clear     delete the password (network update disabled)
 *   tbr wifi <ssid> [<password>] store the Wi-Fi credentials (Wi-Fi build only), used at the next start
 *   tbr factory-reset            delete everything that is stored (Thread network, copies, passwords) and restart
 *   tbr wifi --clear             delete the stored Wi-Fi credentials (Wi-Fi build only)
 *
 * All values are stored in NVS and survive a restart and a firmware update.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "sdkconfig.h"
#include "esp_app_desc.h"
#include "esp_console.h"
#include "esp_log.h"

#include "esp_system.h"
#include "tbr_board.h"
#include "tbr_dataset.h"

#if CONFIG_EXAMPLE_CONNECT_WIFI
#include "esp_ot_wifi_cmd.h"
#endif

static bool parse_int(const char *s, long min, long max, long *out)
{
    char *end = NULL;
    long v = strtol(s, &end, 10);
    if (s[0] == '\0' || end == NULL || *end != '\0' || v < min || v > max) {
        return false;
    }
    *out = v;
    return true;
}

static void print_status(void)
{
    const esp_app_desc_t *app = esp_app_get_description();
    char pw[66];
    bool has_pw = tbr_settings_ota_password(pw, sizeof(pw));
    memset(pw, 0, sizeof(pw));

    printf("firmware          %s %s (ESP-IDF %s)\n", app->project_name, app->version, app->idf_ver);
#if CONFIG_EXAMPLE_CONNECT_ETHERNET
    printf("backbone          Ethernet (W5500), Wi-Fi off\n");
#else
#if CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE
    printf("backbone          Wi-Fi, external coexistence on (4 wires)\n");
#else
    printf("backbone          Wi-Fi, external coexistence off\n");
#endif
    printf("wifi tx power     %d dBm\n", tbr_settings_wifi_tx_power());
#endif
    printf("thread tx power   %d dBm\n", tbr_settings_thread_tx_power());
    printf("new network chan  %u\n", tbr_settings_channel());
    uint64_t timestamp;
    if (tbr_dataset_copy_timestamp(&timestamp)) {
        printf("network copy      stored, active timestamp %lu\n", (unsigned long)timestamp);
    } else {
        printf("network copy      none\n");
    }
    printf("led stat          %u %%\n", tbr_settings_led_stat());
    printf("led lan           %u %%\n", tbr_settings_led_lan());
#if CONFIG_TBR_OTA_ENABLE
    printf("network update    port %d, %s\n", CONFIG_TBR_OTA_PORT, has_pw ? "password set" : "disabled (no password)");
#else
    printf("network update    not built in\n");
#endif
}

static int usage(void)
{
    printf("usage: tbr | tbr led stat <0-100> | tbr led lan <5-100> | tbr txpower thread <-24..20>\n"
           "       tbr channel <11-26> | tbr ota-password <text> | tbr ota-password --clear\n"
           "       tbr factory-reset\n");
#if CONFIG_EXAMPLE_CONNECT_WIFI
    printf("       tbr txpower wifi <2..20> | tbr wifi <ssid> [<password>] | tbr wifi --clear\n");
#endif
    return 1;
}

static int cmd_tbr(int argc, char **argv)
{
    long v;
    if (argc == 1) {
        print_status();
        return 0;
    }
    if (argc == 4 && strcmp(argv[1], "led") == 0) {
        if (strcmp(argv[2], "stat") == 0 && parse_int(argv[3], 0, 100, &v)) {
            tbr_led_set_stat_brightness((uint8_t)v);
            return tbr_settings_set_u8(TBR_KEY_LED_STAT, (uint8_t)v) == ESP_OK ? 0 : 1;
        }
        if (strcmp(argv[2], "lan") == 0 && parse_int(argv[3], 5, 100, &v)) {
            tbr_led_set_lan_brightness((uint8_t)v);
            return tbr_settings_set_u8(TBR_KEY_LED_LAN, (uint8_t)v) == ESP_OK ? 0 : 1;
        }
        return usage();
    }
    if (argc == 4 && strcmp(argv[1], "txpower") == 0) {
        if (strcmp(argv[2], "thread") == 0 && parse_int(argv[3], -24, 20, &v)) {
            if (tbr_settings_set_i8(TBR_KEY_TXP_THREAD, (int8_t)v) != ESP_OK) {
                return 1;
            }
            tbr_apply_thread_tx_power();
            return 0;
        }
#if CONFIG_EXAMPLE_CONNECT_WIFI
        if (strcmp(argv[2], "wifi") == 0 && parse_int(argv[3], 2, 20, &v)) {
            if (tbr_settings_set_i8(TBR_KEY_TXP_WIFI, (int8_t)v) != ESP_OK) {
                return 1;
            }
            tbr_apply_wifi_tx_power();
            return 0;
        }
#endif
        return usage();
    }
    if (argc == 3 && strcmp(argv[1], "channel") == 0 && parse_int(argv[2], 11, 26, &v)) {
        if (tbr_settings_set_u8(TBR_KEY_CHANNEL, (uint8_t)v) != ESP_OK) {
            return 1;
        }
        printf("Stored. Used only when the board forms a new Thread network (no stored dataset).\n");
        return 0;
    }
    if (argc == 2 && strcmp(argv[1], "factory-reset") == 0) {
        if (tbr_rollback_on_trial() || tbr_ota_busy()) {
            printf("Not possible during an update or while a new firmware is on trial (5 minutes after the start).\n");
            return 1;
        }
        printf("Everything that is stored is deleted, the board restarts.\n");
        if (tbr_storage_factory_reset() != ESP_OK) {
            printf("Erasing failed.\n");
        }
        esp_restart();
    }
    if (argc == 3 && strcmp(argv[1], "ota-password") == 0) {
        if (strcmp(argv[2], "--clear") == 0) {
            return tbr_settings_set_ota_password(NULL) == ESP_OK ? 0 : 1;
        }
        size_t len = strlen(argv[2]);
        if (len < 8 || len > 64) {
            printf("The password needs 8 to 64 characters.\n");
            return 1;
        }
        esp_err_t err = tbr_settings_set_ota_password(argv[2]);
        memset(argv[2], 0, len);
        return err == ESP_OK ? 0 : 1;
    }
#if CONFIG_EXAMPLE_CONNECT_WIFI
    if ((argc == 3 || argc == 4) && strcmp(argv[1], "wifi") == 0) {
        if (esp_ot_wifi_config_init() != ESP_OK) {
            return 1;
        }
        if (argc == 3 && strcmp(argv[2], "--clear") == 0) {
            if (esp_ot_wifi_config_clear() != ESP_OK) {
                return 1;
            }
            tbr_settings_set_wifi_copy(NULL, NULL);
            printf("Wi-Fi credentials deleted. They are asked for again after the next restart.\n");
            return 0;
        }
        const char *pw = argc == 4 ? argv[3] : "";
        if (strlen(argv[2]) == 0 || strlen(argv[2]) > 31 || strlen(pw) > 63 || (strlen(pw) > 0 && strlen(pw) < 8)) {
            printf("SSID 1 to 31 characters, password empty (open network) or 8 to 63 characters.\n");
            return 1;
        }
        esp_err_t err = esp_ot_wifi_config_set_ssid(argv[2]);
        if (err == ESP_OK) {
            err = esp_ot_wifi_config_set_password(pw);
        }
        if (err == ESP_OK) {
            err = tbr_settings_set_wifi_copy(argv[2], pw);
        }
        if (argc == 4) {
            memset(argv[3], 0, strlen(argv[3]));
        }
        if (err != ESP_OK) {
            return 1;
        }
        printf("Wi-Fi credentials stored. A waiting first start continues at once, otherwise they are used "
               "after the next restart.\n");
        return 0;
    }
#endif
    return usage();
}

void tbr_cmd_register(void)
{
    const esp_console_cmd_t cmd = {
        .command = "tbr",
        .help = "Board settings: LEDs, transmit power, channel of a new network, update password, Wi-Fi",
        .hint = NULL,
        .func = cmd_tbr,
    };
    ESP_ERROR_CHECK(esp_console_cmd_register(&cmd));
}
