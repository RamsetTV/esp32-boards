/*
 * Thread Border Router V1.2 - copy of the active Thread dataset
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#pragma once

#include <stdbool.h>

#include "openthread/dataset.h"
#include "openthread/instance.h"

#ifdef __cplusplus
extern "C" {
#endif

/* No active dataset is stored: fills in the copy if the default storage had to be erased, otherwise deletes the copy.
 * Returns true when the copy is to be used. */
bool tbr_dataset_restore(otOperationalDatasetTlvs *dataset);

/* Call with the OpenThread lock held after the active dataset has been set: keeps the copy up to date from now on. */
void tbr_dataset_watch(otInstance *instance);

/* Active timestamp of the copy. Returns false when there is no valid copy. */
bool tbr_dataset_copy_timestamp(uint64_t *seconds);

#ifdef __cplusplus
}
#endif
