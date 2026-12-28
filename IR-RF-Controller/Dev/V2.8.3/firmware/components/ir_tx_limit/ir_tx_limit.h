#pragma once

#include "esphome/core/component.h"

#ifdef USE_ESP32

#include "esphome/components/remote_base/remote_base.h"
#include "send_budget.h"

namespace esphome::ir_tx_limit {

/// Takes the place of an infrared transmitter and passes a frame on only while its send time stays inside
/// both limits. The send time is the length of the whole frame with its pauses and repeats.
class IrTxLimit : public remote_base::RemoteTransmitterBase, public Component {
 public:
  explicit IrTxLimit(remote_base::RemoteTransmitterBase *target)
      : remote_base::RemoteTransmitterBase(nullptr), target_(target) {}
  void set_max_per_minute(uint32_t ms) { this->max_minute_ = ms; }
  void set_max_per_10_minutes(uint32_t ms) { this->max_10_minutes_ = ms; }

  void dump_config() override;
  float get_setup_priority() const override { return setup_priority::DATA - 1; }

  /// true for one minute after a code was refused
  bool refused_recently() const;
  /// send time in ms within the last minute / the last 10 minutes
  uint32_t get_used_minute() const;
  uint32_t get_used_10_minutes() const;

 protected:
  void send_internal(uint32_t send_times, uint32_t send_wait) override;
  void flush_pending_completion() override;

  remote_base::RemoteTransmitterBase *target_;
  SendBudget budget_;
  uint32_t max_minute_{30000};
  uint32_t max_10_minutes_{60000};
  uint64_t busy_until_{0};  // end of the frame that is on air
  uint64_t refused_at_{0};
  bool refused_{false};
};

}  // namespace esphome::ir_tx_limit

#endif  // USE_ESP32
