#pragma once

#include <cstdint>

namespace esphome::rf_tx_limit {

/// Air time of the last 60 minutes in steps of 30 s. The oldest step counts in full until it has left the hour
/// completely, so the sum is never too small. Plain data that can stay in the RTC memory during a restart.
/// No ESPHome dependency (can be tested on a PC).
struct AirTime {
  static constexpr uint32_t STEP_MS = 30000;
  static constexpr uint32_t WINDOW_MS = 3600000;
  static constexpr uint32_t STEPS = 256;  // the hour plus the longest frame ahead
  static constexpr uint32_t MAGIC = 0x52465441;

  uint32_t magic;
  uint32_t magic_inverted;
  uint64_t now_ms;  // own time line: stands still while the firmware does not run
  uint32_t step[STEPS];
  uint32_t ms[STEPS];

  void clear() {
    this->now_ms = 0;
    for (uint32_t i = 0; i < STEPS; i++) {
      this->step[i] = 0;
      this->ms[i] = 0;
    }
    this->magic = MAGIC;
    this->magic_inverted = ~MAGIC;
  }

  /// false after a power failure (random content)
  bool valid() const {
    if (this->magic != MAGIC || this->magic_inverted != ~MAGIC)
      return false;
    const uint64_t newest = this->now_ms / STEP_MS + STEPS;
    for (uint32_t i = 0; i < STEPS; i++) {
      if (this->ms[i] > WINDOW_MS || this->step[i] > newest || (this->ms[i] != 0 && this->step[i] % STEPS != i))
        return false;
    }
    return true;
  }

  /// air time in ms within the last hour, frames that are already queued included
  uint32_t used() const {
    const uint64_t from = this->now_ms > WINDOW_MS ? this->now_ms - WINDOW_MS : 0;
    uint64_t sum = 0;
    for (uint32_t i = 0; i < STEPS; i++) {
      if (this->ms[i] != 0 && (static_cast<uint64_t>(this->step[i]) + 1) * STEP_MS > from)
        sum += this->ms[i];
    }
    return sum > UINT32_MAX ? UINT32_MAX : static_cast<uint32_t>(sum);
  }

  /// books a frame of length_ms that ends at end_ms
  void add(uint64_t end_ms, uint32_t length_ms) {
    const uint32_t s = static_cast<uint32_t>(end_ms / STEP_MS);
    const uint32_t i = s % STEPS;
    if (this->step[i] != s) {
      this->ms[i] = 0;
      this->step[i] = s;
    }
    this->ms[i] += length_ms;
  }
};

}  // namespace esphome::rf_tx_limit
