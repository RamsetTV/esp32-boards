#pragma once

#include "esphome/core/component.h"

#ifdef USE_ESP32

#include "air_time.h"
#include "esphome/components/remote_base/remote_base.h"

namespace esphome::rf_tx_limit {

/// Takes the place of a radio transmitter and passes a code on only while the air time of the last hour stays
/// below the limit of the band. The air time is the length of the whole code with its pauses and repeats.
/// A single code that is longer than max_code is refused as well.
class RfTxLimit : public remote_base::RemoteTransmitterBase, public Component {
 public:
  RfTxLimit(remote_base::RemoteTransmitterBase *target, uint8_t index)
      : remote_base::RemoteTransmitterBase(nullptr), target_(target), index_(index) {}
  void set_limit(uint32_t ms) { this->limit_ms_ = ms; }
  void set_max_code(uint32_t ms) { this->max_code_ms_ = ms; }
  void set_band(uint32_t min_hz, uint32_t max_hz) {
    this->min_hz_ = min_hz;
    this->max_hz_ = max_hz;
  }

  void setup() override;
  void loop() override;
  void dump_config() override;
  float get_setup_priority() const override { return setup_priority::DATA + 1; }

  /// true if the limit applies to this carrier frequency; codes for another frequency have to be refused
  bool is_in_band(uint32_t hz) const { return hz >= this->min_hz_ && hz <= this->max_hz_; }
  /// the next code is for this frequency; outside the band it is refused
  void set_next_frequency(uint32_t hz) { this->outside_band_ = !this->is_in_band(hz); }
  /// air time of the last hour in percent of the limit
  float get_used_percent() const;
  /// true for one minute after a code was refused
  bool refused_recently() const;

 protected:
  void send_internal(uint32_t send_times, uint32_t send_wait) override;
  void flush_pending_completion() override;
  void refuse_();
  void tick_();

  remote_base::RemoteTransmitterBase *target_;
  AirTime *air_{nullptr};
  uint32_t limit_ms_{0};
  uint32_t max_code_ms_{0};
  uint32_t min_hz_{0};
  uint32_t max_hz_{0};
  uint64_t last_ms_{0};     // time since the start at the last call of tick_()
  uint64_t busy_until_{0};  // end of the code that is on air (time line of air_)
  uint64_t refused_at_{0};
  uint8_t index_;
  bool refused_{false};
  bool outside_band_{false};
};

}  // namespace esphome::rf_tx_limit

#endif  // USE_ESP32
