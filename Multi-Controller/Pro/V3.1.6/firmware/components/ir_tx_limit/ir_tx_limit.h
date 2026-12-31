#pragma once

#include "esphome/core/component.h"

#ifdef USE_ESP32

#include <vector>

#include <driver/rmt_tx.h>

#include "esphome/components/remote_base/remote_base.h"
#include "esphome/core/hal.h"
#include "pulse_plan.h"
#include "send_budget.h"

namespace esphome::ir_tx_limit {

/// Takes the place of an infrared transmitter and passes a code on only while its send time stays inside
/// both limits. The send time is the length of the whole code with its pauses and repeats.
///
/// With an enable pin, the current limiter in front of the LEDs is switched on by a single pulse of the RMT
/// peripheral for each part of the code. The length of the pulse is fixed before it starts and is at most 1 s,
/// so the LEDs lose their supply even if the firmware stops in the meantime.
class IrTxLimit : public remote_base::RemoteTransmitterBase, public Component {
 public:
  explicit IrTxLimit(remote_base::RemoteTransmitterBase *target)
      : remote_base::RemoteTransmitterBase(nullptr), target_(target) {}
  void set_max_per_minute(uint32_t ms) { this->max_minute_ = ms; }
  void set_max_per_10_minutes(uint32_t ms) { this->max_10_minutes_ = ms; }
  void set_enable_pin(InternalGPIOPin *pin) { this->enable_pin_ = pin; }
  void set_fault_pin(InternalGPIOPin *pin) { this->fault_pin_ = pin; }

  void setup() override;
  void loop() override;
  void dump_config() override;
  // before the transmitters, so that the enable output is low before anything can be sent
  float get_setup_priority() const override { return setup_priority::DATA + 1; }

  /// true for one minute after a code was refused
  bool refused_recently() const;
  /// true from the moment the current limiter has switched off until a code was sent without a fault
  bool has_fault() const { return this->guard_.active(); }
  /// true if the infrared output stays off until the next restart
  bool is_locked() const { return this->guard_.locked(); }
  /// send time in ms within the last minute / the last 10 minutes
  uint32_t get_used_minute() const;
  uint32_t get_used_10_minutes() const;

 protected:
  static void fault_isr(IrTxLimit *self);
  void send_internal(uint32_t send_times, uint32_t send_wait) override;
  void flush_pending_completion() override;
  void refuse_();
  void send_direct_(uint32_t send_times, uint32_t send_wait, uint32_t length_ms);
  void start_pulse_();
  void service_();
  void finish_(bool sent);
  bool enable_for_(uint32_t length_us);

  remote_base::RemoteTransmitterBase *target_;
  InternalGPIOPin *enable_pin_{nullptr};
  InternalGPIOPin *fault_pin_{nullptr};
  SendBudget budget_;
  FaultGuard guard_;
  uint32_t max_minute_{30000};
  uint32_t max_10_minutes_{60000};
  uint64_t busy_until_{0};  // end of the code that is on air
  uint64_t refused_at_{0};
  bool refused_{false};

  // enable pulse
  rmt_channel_handle_t channel_{nullptr};
  rmt_encoder_handle_t encoder_{nullptr};
  rmt_symbol_word_t symbols_[17]{};  // has to stay valid until the pulse has ended
  volatile bool fault_seen_{false};

  // code that is being sent in one or more pulses
  std::vector<int32_t> data_;
  uint32_t carrier_{0};
  uint32_t frame_us_{0};
  uint32_t wait_us_{0};
  uint32_t left_{0};
  int64_t next_us_{0};  // the next pulse may start; 0 = no code is being sent
};

}  // namespace esphome::ir_tx_limit

#endif  // USE_ESP32
