#pragma once

#include <cstdint>

namespace esphome::ir_tx_limit {

/// Splits a code with its repeats into enable pulses of limited length. A pulse holds whole repeats only, so a
/// code is never cut. All times in microseconds. No ESPHome dependency (can be tested on a PC).
struct PulsePlan {
  static constexpr uint32_t LEAD_US = 8000;    // limiter on (at most 3 ms) and capacitors charged (at most 4 ms) before the code starts
  static constexpr uint32_t TAIL_US = 20000;   // reserve for the start of the transmitter
  static constexpr uint32_t MAX_US = 1000000;  // longest enable pulse
  static constexpr uint32_t MIN_CARRIER_HZ = 30000;  // lowest carrier the current limiter is designed for
  static constexpr uint32_t MAX_FRAME_US = MAX_US - LEAD_US - TAIL_US;

  /// repeats of the next pulse, 0 if a single repeat is too long
  static uint32_t repeats(uint64_t frame_us, uint32_t wait_us, uint32_t left) {
    if (frame_us == 0 || frame_us > MAX_FRAME_US || left == 0)
      return 0;
    const uint64_t n = 1 + (MAX_FRAME_US - frame_us) / (frame_us + wait_us);
    return n < left ? static_cast<uint32_t>(n) : left;
  }

  /// length of the pulse that holds n repeats
  static uint32_t length(uint64_t frame_us, uint32_t wait_us, uint32_t n) {
    return static_cast<uint32_t>(LEAD_US + frame_us * n + static_cast<uint64_t>(wait_us) * (n - 1) + TAIL_US);
  }

  /// time from the start of a pulse to the start of the next one; the pause between the repeats is kept if it is
  /// longer than the time that the limiter needs to switch off and on again
  static uint32_t period(uint64_t frame_us, uint32_t wait_us, uint32_t n) {
    const uint32_t len = length(frame_us, wait_us, n);
    return wait_us > TAIL_US + LEAD_US ? len + (wait_us - TAIL_US - LEAD_US) : len;
  }

  /// sum of all enable pulses of a code
  static uint64_t total(uint64_t frame_us, uint32_t wait_us, uint32_t times) {
    uint64_t sum = 0;
    while (times > 0) {
      const uint32_t n = repeats(frame_us, wait_us, times);
      if (n == 0)
        return 0;
      if (n < times) {  // all full pulses have the same length
        const uint32_t full = times / n;
        sum += static_cast<uint64_t>(full) * length(frame_us, wait_us, n);
        times -= full * n;
      } else {
        sum += length(frame_us, wait_us, n);
        times = 0;
      }
    }
    return sum;
  }
};

/// Current limiter that has switched off: the first codes after it are allowed again after a pause, at most
/// three times in a row; then the output stays off until the next restart.
class FaultGuard {
 public:
  static constexpr uint8_t MAX_RETRIES = 3;
  static constexpr uint32_t PAUSE_MS = 30000;

  void fault(uint64_t now_ms) {
    this->at_ = now_ms;
    if (this->count_ <= MAX_RETRIES)
      this->count_++;
  }
  /// a pulse ended without a fault
  void good() {
    if (!this->locked())
      this->count_ = 0;
  }
  bool locked() const { return this->count_ > MAX_RETRIES; }
  bool active() const { return this->count_ != 0; }
  bool allowed(uint64_t now_ms) const { return !this->locked() && (this->count_ == 0 || now_ms - this->at_ >= PAUSE_MS); }
  uint8_t count() const { return this->count_; }

 protected:
  uint64_t at_{0};
  uint8_t count_{0};
};

}  // namespace esphome::ir_tx_limit
