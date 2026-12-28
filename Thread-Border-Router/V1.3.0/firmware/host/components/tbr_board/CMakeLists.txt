idf_component_register(SRCS "tbr_settings.c" "tbr_led.c" "tbr_ota.c" "tbr_cmd.c" "tbr_radio.c" "tbr_guard.c" "tbr_rollback.c" "tbr_dataset.c"
                       INCLUDE_DIRS "include"
                       REQUIRES esp_event esp_netif openthread
                       PRIV_REQUIRES nvs_flash esp_driver_ledc esp_timer esp_http_server app_update
                                     esp_rcp_update console mbedtls esp_eth esp_wifi esp_app_format
                                     esp_ot_cli_extension esp_partition esp_rom bootloader_support lwip)
