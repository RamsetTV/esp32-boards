/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 * SPDX-FileContributor: The bundle handling follows esp_br_http_ota.c of the
 *                       ESP Thread Border Router SDK, 2022 Espressif Systems (Shanghai) CO LTD
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - firmware update over the network
 *
 * POST http://<host>:<CONFIG_TBR_OTA_PORT>/ota with the file "ota_with_rcp_image" as request body.
 * The file is the bundle built by esp_rcp_update (CONFIG_CREATE_OTA_IMAGE_WITH_RCP_FW): RCP image
 * for the ESP32-H2 followed by the application of the ESP32-S3. The RCP part goes into the rcp_fw
 * partition (the S3 flashes the H2 at the next start when the version differs), the application
 * goes into the next OTA partition.
 *
 * Access: HTTP basic authentication. The user name is not checked, the password is the one set
 * with "tbr ota-password" on the USB console. Without a password the update is refused.
 * The connection is not encrypted; the update server is meant for a trusted local network.
 */
#include <string.h>

#include "sdkconfig.h"
#include "esp_app_desc.h"
#include "esp_check.h"
#include "esp_http_server.h"
#include "esp_log.h"
#include "esp_ota_ops.h"
#include "esp_rcp_firmware.h"
#include "esp_rcp_ota.h"
#include "esp_rcp_update.h"
#include "esp_system.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "mbedtls/base64.h"

#include "tbr_board.h"

#define TAG "tbr_ota"
#define OTA_BUF_SIZE 2048
#define OTA_MAX_SIZE (4 * 1024 * 1024)
#define OTA_PW_MAX 65

#if CONFIG_TBR_OTA_ENABLE

static char s_buf[OTA_BUF_SIZE];
static volatile bool s_busy = false;

static bool constant_time_equal(const char *a, const char *b)
{
    size_t la = strlen(a);
    size_t lb = strlen(b);
    unsigned char diff = (unsigned char)(la != lb);
    size_t n = la < lb ? la : lb;
    for (size_t i = 0; i < n; i++) {
        diff |= (unsigned char)(a[i] ^ b[i]);
    }
    return diff == 0;
}

static bool check_auth(httpd_req_t *req, const char *password)
{
    char header[160];
    unsigned char decoded[128];
    size_t decoded_len = 0;

    if (httpd_req_get_hdr_value_str(req, "Authorization", header, sizeof(header)) != ESP_OK) {
        return false;
    }
    if (strncmp(header, "Basic ", 6) != 0) {
        return false;
    }
    if (mbedtls_base64_decode(decoded, sizeof(decoded) - 1, &decoded_len, (const unsigned char *)header + 6,
                              strlen(header + 6)) != 0) {
        return false;
    }
    decoded[decoded_len] = '\0';
    char *colon = strchr((char *)decoded, ':');
    if (colon == NULL) {
        return false;
    }
    bool ok = constant_time_equal(colon + 1, password);
    memset(decoded, 0, sizeof(decoded));
    memset(header, 0, sizeof(header));
    return ok;
}

static void restart_cb(void *arg)
{
    (void)arg;
    esp_restart();
}

static int recv_some(httpd_req_t *req, char *buf, size_t len)
{
    for (int retry = 0; retry < 5; retry++) {
        int r = httpd_req_recv(req, buf, len);
        if (r == HTTPD_SOCK_ERR_TIMEOUT) {
            continue;
        }
        return r;
    }
    return -1;
}

static esp_err_t write_bundle(httpd_req_t *req)
{
    esp_err_t ret = ESP_OK;
    esp_rcp_ota_handle_t rcp_handle = 0;
    const int8_t previous_rcp_slot = esp_rcp_get_update_seq();
    esp_ota_handle_t host_handle = 0;
    size_t remaining = req->content_len;
    uint32_t host_size = 0;
    uint32_t host_written = 0;
    char *first_ptr = NULL;
    size_t first_len = 0;

    ESP_RETURN_ON_ERROR(esp_rcp_ota_begin(&rcp_handle), TAG, "RCP OTA begin");

    /* 1. RCP part of the bundle */
    while (remaining > 0) {
        int len = recv_some(req, s_buf, remaining < OTA_BUF_SIZE ? remaining : OTA_BUF_SIZE);
        ESP_GOTO_ON_FALSE(len > 0, ESP_FAIL, exit, TAG, "receive failed");
        remaining -= (size_t)len;
        size_t rcp_used = 0;
        ESP_GOTO_ON_ERROR(esp_rcp_ota_receive(rcp_handle, s_buf, (size_t)len, &rcp_used), exit, TAG,
                          "RCP data rejected (no valid bundle?)");
        if (esp_rcp_ota_get_state(rcp_handle) == ESP_RCP_OTA_STATE_FINISHED) {
            host_size = esp_rcp_ota_get_subfile_size(rcp_handle, FILETAG_HOST_FIRMWARE);
            first_ptr = &s_buf[rcp_used];
            first_len = (size_t)len - rcp_used;
            break;
        }
    }
    ESP_GOTO_ON_FALSE(host_size > 0, ESP_ERR_INVALID_SIZE, exit, TAG, "bundle contains no host firmware");

    /* 2. Application of the ESP32-S3 */
    const esp_partition_t *part = esp_ota_get_next_update_partition(NULL);
    ESP_GOTO_ON_FALSE(part != NULL, ESP_ERR_NOT_FOUND, exit, TAG, "no OTA partition");
    ESP_GOTO_ON_ERROR(esp_ota_begin(part, OTA_WITH_SEQUENTIAL_WRITES, &host_handle), exit, TAG, "OTA begin");
    if (first_len > 0) {
        ESP_GOTO_ON_ERROR(esp_ota_write(host_handle, first_ptr, first_len), exit, TAG, "OTA write");
        host_written += first_len;
    }
    while (remaining > 0 && host_written < host_size) {
        int len = recv_some(req, s_buf, remaining < OTA_BUF_SIZE ? remaining : OTA_BUF_SIZE);
        ESP_GOTO_ON_FALSE(len > 0, ESP_FAIL, exit, TAG, "receive failed");
        remaining -= (size_t)len;
        ESP_GOTO_ON_ERROR(esp_ota_write(host_handle, s_buf, (size_t)len), exit, TAG, "OTA write");
        host_written += (uint32_t)len;
    }
    ESP_GOTO_ON_FALSE(host_written >= host_size, ESP_ERR_INVALID_SIZE, exit, TAG, "host firmware incomplete");
    ret = esp_ota_end(host_handle);
    host_handle = 0;
    ESP_GOTO_ON_ERROR(ret, exit, TAG, "OTA end (image check failed)");
    ESP_GOTO_ON_ERROR(esp_ota_set_boot_partition(part), exit, TAG, "set boot partition");

    ret = esp_rcp_ota_end(rcp_handle);
    rcp_handle = 0;
    if (ret != ESP_OK) {
        /* Same as Espressif's HTTP OTA: keep the running application when the RCP part fails. */
        const esp_partition_t *running = esp_ota_get_running_partition();
        if (running != NULL) {
            esp_ota_set_boot_partition(running);
        }
        ESP_LOGE(TAG, "RCP part could not be finished, update discarded");
    } else {
        tbr_rollback_note_update(previous_rcp_slot);
    }

exit:
    if (ret != ESP_OK && host_handle) {
        esp_ota_abort(host_handle);
    }
    if (ret != ESP_OK && rcp_handle) {
        esp_rcp_ota_abort(rcp_handle);
    }
    return ret;
}

static esp_err_t ota_post_handler(httpd_req_t *req)
{
    char password[OTA_PW_MAX];

    if (!tbr_settings_ota_password(password, sizeof(password))) {
        httpd_resp_set_status(req, "403 Forbidden");
        return httpd_resp_sendstr(req, "Update disabled: set a password with 'tbr ota-password' on the USB console.\n");
    }
    bool ok = check_auth(req, password);
    memset(password, 0, sizeof(password));
    if (!ok) {
        vTaskDelay(pdMS_TO_TICKS(1000)); /* slows down password guessing */
        httpd_resp_set_status(req, "401 Unauthorized");
        httpd_resp_set_hdr(req, "WWW-Authenticate", "Basic realm=\"thread-br-ota\"");
        return httpd_resp_sendstr(req, "Unauthorized\n");
    }
    if (req->content_len == 0 || req->content_len > OTA_MAX_SIZE) {
        httpd_resp_set_status(req, "400 Bad Request");
        return httpd_resp_sendstr(req, "Body must be the file ota_with_rcp_image.\n");
    }
    if (s_busy) {
        httpd_resp_set_status(req, "409 Conflict");
        return httpd_resp_sendstr(req, "Update already running.\n");
    }

    if (tbr_rollback_on_trial()) {
        /* The other slot still holds the previous firmware and must not be overwritten before this one is confirmed. */
        httpd_resp_set_status(req, "409 Conflict");
        return httpd_resp_sendstr(req, "The running firmware is not confirmed yet. Try again 5 minutes after the start.\n");
    }

    s_busy = true;
    tbr_led_set_ota_active(true);
    ESP_LOGI(TAG, "Update started, %u bytes", (unsigned)req->content_len);
    esp_err_t err = write_bundle(req);
    tbr_led_set_ota_active(false);
    s_busy = false;

    if (err != ESP_OK) {
        ESP_LOGE(TAG, "Update failed: %s", esp_err_to_name(err));
        httpd_resp_set_status(req, "500 Internal Server Error");
        return httpd_resp_sendstr(req, "Update failed, the running firmware stays active.\n");
    }

    ESP_LOGI(TAG, "Update written, restarting");
    httpd_resp_sendstr(req, "Update written. The board restarts now; the ESP32-H2 is updated during the start if needed.\n");
    const esp_timer_create_args_t args = {.callback = restart_cb, .name = "tbr_restart"};
    esp_timer_handle_t t;
    if (esp_timer_create(&args, &t) == ESP_OK) {
        esp_timer_start_once(t, 1500 * 1000);
    }
    return ESP_OK;
}

static esp_err_t ota_get_handler(httpd_req_t *req)
{
    const esp_app_desc_t *app = esp_app_get_description();
    char text[200];
    snprintf(text, sizeof(text), "%s %s%s\nPOST the file ota_with_rcp_image to /ota (HTTP basic authentication).\n",
             app->project_name, app->version, tbr_rollback_on_trial() ? " (on trial, not confirmed yet)" : "");
    httpd_resp_set_type(req, "text/plain");
    return httpd_resp_sendstr(req, text);
}

bool tbr_ota_busy(void)
{
    return s_busy;
}

esp_err_t tbr_ota_start(void)
{
    httpd_config_t config = HTTPD_DEFAULT_CONFIG();
    config.server_port = CONFIG_TBR_OTA_PORT;
    config.ctrl_port = 32769; /* the web GUI uses the default control port 32768 */
    config.max_uri_handlers = 2;
    config.max_open_sockets = 2;
    config.stack_size = 8192;
    config.recv_wait_timeout = 10;
    httpd_handle_t server = NULL;
    ESP_RETURN_ON_ERROR(httpd_start(&server, &config), TAG, "update server");

    const httpd_uri_t post = {.uri = "/ota", .method = HTTP_POST, .handler = ota_post_handler};
    const httpd_uri_t get = {.uri = "/ota", .method = HTTP_GET, .handler = ota_get_handler};
    ESP_RETURN_ON_ERROR(httpd_register_uri_handler(server, &post), TAG, "register POST");
    ESP_RETURN_ON_ERROR(httpd_register_uri_handler(server, &get), TAG, "register GET");
    ESP_LOGI(TAG, "Update server on port %d (POST /ota)", CONFIG_TBR_OTA_PORT);
    return ESP_OK;
}

#else

bool tbr_ota_busy(void)
{
    return false;
}

esp_err_t tbr_ota_start(void)
{
    return ESP_OK;
}

#endif /* CONFIG_TBR_OTA_ENABLE */
