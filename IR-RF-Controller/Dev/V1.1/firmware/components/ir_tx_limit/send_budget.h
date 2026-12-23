#pragma once

#include <cstdint>

namespace esphome::ir_tx_limit {

/// Send time of the last 10 minutes in steps of 5 s. The oldest step counts in full until it has left the
/// window completely, so the sums are never too small. No ESPHome dependency (can be tested on a PC).
class SendBudget {
 public:
  static constexpr uint32_t STEP_MS = 5000;
  static constexpr uint32_t STEPS = 256;  // 10 min plus the longest frame ahead

  /// send time in ms in the window of window_ms that ends at now_ms, frames already queued included
  uint32_t used(uint64_t now_ms, uint32_t window_ms) const {
    const uint64_t from = now_ms > window_ms ? now_ms - window_ms : 0;
    uint32_t sum = 0;
    for (uint32_t i = 0; i < STEPS; i++) {
      if (this->ms_[i] != 0 && (this->step_[i] + 1) * STEP_MS > from)
        sum += this->ms_[i];
    }
    return sum;
  }

  /// books a frame of length_ms that ends at end_ms
  void add(uint64_t end_ms, uint32_t length_ms) {
    const uint64_t step = end_ms / STEP_MS;
    const uint32_t i = step % STEPS;
    if (this->step_[i] != step) {
      this->step_[i] = step;
      this->ms_[i] = 0;
    }
    this->ms_[i] += length_ms;
  }

 protected:
  uint64_t step_[STEPS]{};
  uint32_t ms_[STEPS]{};
};

}  // namespace esphome::ir_tx_limit
