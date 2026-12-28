/*
 * SPDX-FileCopyrightText: 2026 RamsetTV
 *
 * SPDX-License-Identifier: Apache-2.0
 *
 * Thread Border Router V1.2 - copy of the active Thread dataset
 *
 * OpenThread keeps the dataset in the default NVS partition. If that partition is damaged and has to be erased,
 * the Thread network would be lost and every device would have to be added again. The copy lies in the partition
 * "tbr_nvs" (tbr_settings.c).
 *
 * - It is written only when the dataset differs from the copy.
 * - It carries a check value and the active timestamp of the dataset, the version time that Thread itself uses.
 * - It is used only when the default partition was erased by the repair and no active dataset is stored. An existing
 *   dataset is never replaced. Without a dataset and without a repair the network was deleted on purpose
 *   ("ot factoryreset", installation of the factory image); the copy is then deleted as well.
 * - The content (network key) never appears in a log message or on the console.
 */
#include <stddef.h>
#include <string.h>

#include "esp_log.h"
#include "esp_rom_crc.h"
#include "mbedtls/platform_util.h"
#include "openthread/dataset.h"
#include "openthread/instance.h"

#include "tbr_board.h"
#include "tbr_dataset.h"

#define TAG "tbr_dataset"
#define KEY_COPY "dataset"
#define COPY_VERSION 1

typedef struct {
    uint32_t version;
    uint32_t length;
    uint64_t timestamp_s;
    uint8_t tlvs[OT_OPERATIONAL_DATASET_MAX_LENGTH];
    uint8_t reserved[2];
    uint32_t crc;
} dataset_copy_t;

static uint32_t copy_crc(const dataset_copy_t *c)
{
    return esp_rom_crc32_le(0, (const uint8_t *)c, offsetof(dataset_copy_t, crc));
}

static bool load_copy(dataset_copy_t *c)
{
    return tbr_settings_get_blob(KEY_COPY, c, sizeof(*c)) && c->version == COPY_VERSION && c->length > 0 &&
           c->length <= OT_OPERATIONAL_DATASET_MAX_LENGTH && c->crc == copy_crc(c);
}

static void sync_copy(otInstance *instance)
{
    otOperationalDatasetTlvs active;
    otOperationalDataset info;
    dataset_copy_t old;
    dataset_copy_t new;

    memset(&new, 0, sizeof(new));
    if (otDatasetGetActiveTlvs(instance, &active) != OT_ERROR_NONE) {
        tbr_settings_set_blob(KEY_COPY, NULL, 0);
        return;
    }
    new.version = COPY_VERSION;
    new.length = active.mLength;
    memcpy(new.tlvs, active.mTlvs, active.mLength);
    if (otDatasetParseTlvs(&active, &info) == OT_ERROR_NONE && info.mComponents.mIsActiveTimestampPresent) {
        new.timestamp_s = info.mActiveTimestamp.mSeconds;
    }
    new.crc = copy_crc(&new);
    if (!load_copy(&old) || memcmp(&old, &new, sizeof(new)) != 0) {
        const esp_err_t err = tbr_settings_set_blob(KEY_COPY, &new, sizeof(new));
        ESP_LOGI(TAG, "Copy of the Thread dataset written (active timestamp %lu): %s",
                 (unsigned long)new.timestamp_s, esp_err_to_name(err));
    }
    mbedtls_platform_zeroize(&active, sizeof(active));
    mbedtls_platform_zeroize(&info, sizeof(info));
    mbedtls_platform_zeroize(&old, sizeof(old));
    mbedtls_platform_zeroize(&new, sizeof(new));
}

static void on_state_changed(otChangedFlags flags, void *context)
{
    if (flags & OT_CHANGED_ACTIVE_DATASET) {
        sync_copy((otInstance *)context);
    }
}

bool tbr_dataset_restore(otOperationalDatasetTlvs *dataset)
{
    dataset_copy_t c;
    bool ok = false;

    if (!tbr_storage_recovered()) {
        tbr_settings_set_blob(KEY_COPY, NULL, 0);
        return false;
    }
    if (load_copy(&c)) {
        memset(dataset, 0, sizeof(*dataset));
        memcpy(dataset->mTlvs, c.tlvs, c.length);
        dataset->mLength = (uint8_t)c.length;
        ESP_LOGW(TAG, "Thread dataset restored from the copy (active timestamp %lu)", (unsigned long)c.timestamp_s);
        ok = true;
    } else {
        ESP_LOGE(TAG, "The stored Thread dataset is lost and there is no valid copy");
    }
    mbedtls_platform_zeroize(&c, sizeof(c));
    return ok;
}

void tbr_dataset_watch(otInstance *instance)
{
    sync_copy(instance);
    const otError err = otSetStateChangedCallback(instance, on_state_changed, instance);
    if (err != OT_ERROR_NONE) {
        ESP_LOGE(TAG, "The copy of the Thread dataset is not kept up to date: error %d", (int)err);
    }
}

bool tbr_dataset_copy_timestamp(uint64_t *seconds)
{
    dataset_copy_t c;
    const bool ok = load_copy(&c);
    *seconds = ok ? c.timestamp_s : 0;
    mbedtls_platform_zeroize(&c, sizeof(c));
    return ok;
}
