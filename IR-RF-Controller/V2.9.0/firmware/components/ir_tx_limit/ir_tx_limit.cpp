#include "ir_tx_limit.h"

#ifdef USE_ESP32

#include <algorithm>
#include <cinttypes>
#include <esp_timer.h>
#include <iterator>

#include "esphome/core/application.h"
#include "esphome/core/log.h"

namespace esphome::ir_tx_limit {

static const char *const TAG = "ir_tx_limit";
static constexpr uint32_t COMPLETE_TIMEOUT_ID = 0;
static constexpr uint32_t MINUTE_MS = 60000;
static constexpr uint32_t TEN_MINUTES_MS = 600000;
static constexpr uint32_t RMT_HZ = 1000000;       // 1 us per step
static constexpr uint32_t RMT_STEP_MAX = 32767;   // longest duration of one half symbol

static uint64_t now_ms() { return esp_timer_get_time() / 1000; }

uint32_t IrTxLimit::get_used_minute() const { return this->budget_.used(now_ms(), MINUTE_MS); }
uint32_t IrTxLimit::get_used_10_minutes() const { return this->budget_.used(now_ms(), TEN_MINUTES_MS); }
bool IrTxLimit::refused_recently() const { return this->refused_ && now_ms() - this->refused_at_ < MINUTE_MS; }

void IRAM_ATTR IrTxLimit::fault_isr(IrTxLimit *self) { self->fault_seen_ = true; }

void IrTxLimit::setup() {
  if (this->enable_pin_ == nullptr)
    return;
  if (this->fault_pin_ != nullptr)
    this->fault_pin_->setup();

  rmt_tx_channel_config_t channel{};
  channel.clk_src = RMT_CLK_SRC_DEFAULT;
  channel.resolution_hz = RMT_HZ;
  channel.gpio_num = static_cast<gpio_num_t>(this->enable_pin_->get_pin());
  channel.mem_block_symbols = 48;
  channel.trans_queue_depth = 1;
  rmt_copy_encoder_config_t encoder{};
  esp_err_t error = rmt_new_tx_channel(&channel, &this->channel_);
  if (error == ESP_OK)
    error = rmt_new_copy_encoder(&encoder, &this->encoder_);
  if (error == ESP_OK)
    error = rmt_enable(this->channel_);
  if (error != ESP_OK) {
    ESP_LOGE(TAG, "Enable output: %s", esp_err_to_name(error));
    this->mark_failed();
    return;
  }
  if (this->fault_pin_ != nullptr)
    this->fault_pin_->attach_interrupt(&IrTxLimit::fault_isr, this, gpio::INTERRUPT_FALLING_EDGE);
  // How long the LEDs were on before the restart is not known: start with the minute used up.
  this->budget_.add(now_ms(), this->max_minute_);
}

void IrTxLimit::loop() {
  if (this->next_us_ == 0) {
    this->disable_loop();
    return;
  }
  this->service_();
}

void IrTxLimit::flush_pending_completion() {
  if (this->enable_pin_ == nullptr) {
    // the code before this one is reported first; the transmitter itself waits for its end
    if (this->cancel_timeout(COMPLETE_TIMEOUT_ID))
      this->notify_complete_(true);
    return;
  }
  // the code before this one is sent to its end first
  while (this->next_us_ != 0) {
    this->service_();
    App.feed_wdt();
    delay(1);
  }
}

void IrTxLimit::refuse_() {
  this->refused_ = true;
  this->refused_at_ = now_ms();
  this->notify_complete_(false);
}

void IrTxLimit::send_internal(uint32_t send_times, uint32_t send_wait) {
  const auto &data = this->temp_.get_data();
  uint64_t frame_us = 0;
  for (int32_t t : data)
    frame_us += t < 0 ? -static_cast<int64_t>(t) : t;
  if (send_times == 0 || frame_us == 0) {
    this->notify_complete_(false);
    return;
  }
  const bool pulsed = this->enable_pin_ != nullptr;
  const uint64_t now = now_ms();
  if (pulsed) {
    if (this->is_failed()) {
      this->refuse_();
      return;
    }
    if (!this->guard_.allowed(now)) {
      ESP_LOGW(TAG, "Code refused: the current limiter of the infrared LEDs has switched off, %s",
               this->guard_.locked() ? "output off until the next restart" : "pause of 30 s");
      this->refuse_();
      return;
    }
    if (this->temp_.get_carrier_frequency() < PulsePlan::MIN_CARRIER_HZ) {
      ESP_LOGW(TAG, "Code refused: carrier %" PRIu32 " Hz, at least %" PRIu32 " Hz are needed (current limiter of the LEDs)",
               this->temp_.get_carrier_frequency(), PulsePlan::MIN_CARRIER_HZ);
      this->refuse_();
      return;
    }
    if (frame_us > PulsePlan::MAX_FRAME_US) {
      ESP_LOGW(TAG, "Code refused: %" PRIu32 " ms without repeats, at most %" PRIu32 " ms are possible",
               static_cast<uint32_t>(std::min<uint64_t>(frame_us / 1000, UINT32_MAX)), PulsePlan::MAX_FRAME_US / 1000);
      this->refuse_();
      return;
    }
  }
  const uint64_t total_us = pulsed ? PulsePlan::total(frame_us, send_wait, send_times)
                                   : frame_us * send_times + static_cast<uint64_t>(send_wait) * (send_times - 1);
  const uint64_t length = total_us / 1000 + 1;

  const uint32_t minute = this->budget_.used(now, MINUTE_MS);
  const uint32_t ten = this->budget_.used(now, TEN_MINUTES_MS);
  if (minute + length > this->max_minute_ || ten + length > this->max_10_minutes_) {
    ESP_LOGW(TAG,
             "Code refused (%" PRIu32 " ms): sent %" PRIu32 " of %" PRIu32 " ms in the last minute, %" PRIu32
             " of %" PRIu32 " ms in the last 10 minutes",
             static_cast<uint32_t>(std::min<uint64_t>(length, UINT32_MAX)), minute, this->max_minute_, ten,
             this->max_10_minutes_);
    this->refuse_();
    return;
  }

  // a code that is still on air is waited out by the transmitter, so this one ends after it
  const uint64_t end = std::max(now, this->busy_until_) + length;
  this->busy_until_ = end;
  this->budget_.add(end, static_cast<uint32_t>(length));

  if (!pulsed) {
    this->send_direct_(send_times, send_wait, static_cast<uint32_t>(length));
    return;
  }
  this->data_.assign(data.begin(), data.end());
  this->carrier_ = this->temp_.get_carrier_frequency();
  this->frame_us_ = static_cast<uint32_t>(frame_us);
  this->wait_us_ = send_wait;
  this->left_ = send_times;
  this->start_pulse_();
  this->enable_loop();
}

void IrTxLimit::send_direct_(uint32_t send_times, uint32_t send_wait, uint32_t length_ms) {
  auto call = this->target_->transmit();
  call.get_data()->set_carrier_frequency(this->temp_.get_carrier_frequency());
  call.get_data()->set_data(this->temp_.get_data());
  call.set_send_times(send_times);
  call.set_send_wait(send_wait);
  call.perform();
  this->set_timeout(COMPLETE_TIMEOUT_ID, length_ms, [this]() { this->notify_complete_(true); });
}

bool IrTxLimit::enable_for_(uint32_t length_us) {
  // the pulse before this one has ended by now; its end is confirmed, not assumed
  esp_err_t error = rmt_tx_wait_all_done(this->channel_, 50);
  if (error != ESP_OK) {
    ESP_LOGE(TAG, "Enable pulse before this one has not ended: %s", esp_err_to_name(error));
    return false;
  }
  size_t n = 0;
  uint32_t half = 0;
  std::fill(std::begin(this->symbols_), std::end(this->symbols_), rmt_symbol_word_t{});
  while (length_us > 0) {
    const uint32_t step = std::min(length_us, RMT_STEP_MAX);
    length_us -= step;
    if (half == 0) {
      this->symbols_[n].duration0 = step;
      this->symbols_[n].level0 = 1;
    } else {
      this->symbols_[n].duration1 = step;
      this->symbols_[n].level1 = 1;
      n++;
    }
    half ^= 1;
  }
  // an odd number of steps ends with the empty second half, which is the end mark
  rmt_transmit_config_t config{};
  config.flags.eot_level = 0;
  error = rmt_transmit(this->channel_, this->encoder_, this->symbols_, (n + half) * sizeof(rmt_symbol_word_t), &config);
  if (error != ESP_OK) {
    ESP_LOGE(TAG, "Enable pulse not started: %s", esp_err_to_name(error));
    return false;
  }
  return true;
}

void IrTxLimit::start_pulse_() {
  const uint32_t n = PulsePlan::repeats(this->frame_us_, this->wait_us_, this->left_);
  // the fault output is open while the limiter is off; low before the pulse means that it is defective or shorted
  this->fault_seen_ = this->fault_pin_ != nullptr && !this->fault_pin_->digital_read();
  if (this->fault_seen_) {
    this->next_us_ = esp_timer_get_time();  // reported by service_()
    return;
  }
  const int64_t start = esp_timer_get_time();
  if (n == 0 || !this->enable_for_(PulsePlan::length(this->frame_us_, this->wait_us_, n))) {
    this->finish_(false);
    return;
  }
  this->left_ -= n;
  this->next_us_ = start + PulsePlan::period(this->frame_us_, this->wait_us_, n) + 1000;
  delayMicroseconds(PulsePlan::LEAD_US);

  auto call = this->target_->transmit();
  call.get_data()->set_carrier_frequency(this->carrier_);
  call.get_data()->set_data(this->data_);
  call.set_send_times(n);
  call.set_send_wait(this->wait_us_);
  call.perform();
}

void IrTxLimit::service_() {
  if (this->fault_seen_) {
    this->guard_.fault(now_ms());
    if (this->guard_.locked()) {
      ESP_LOGE(TAG, "The current limiter of the infrared LEDs has switched off again. The infrared output stays off "
                    "until the next restart");
    } else {
      ESP_LOGE(TAG, "The current limiter of the infrared LEDs has switched off (%d of %d). Next code after 30 s",
               static_cast<int>(this->guard_.count()), static_cast<int>(FaultGuard::MAX_RETRIES) + 1);
    }
    this->finish_(false);
    return;
  }
  if (esp_timer_get_time() < this->next_us_)
    return;
  if (this->left_ != 0) {
    this->start_pulse_();
    return;
  }
  this->guard_.good();
  this->finish_(true);
}

void IrTxLimit::finish_(bool sent) {
  this->left_ = 0;
  this->next_us_ = 0;
  this->notify_complete_(sent);
}

void IrTxLimit::dump_config() {
  ESP_LOGCONFIG(TAG,
                "Infrared send-time limit:\n"
                "  Any minute: %" PRIu32 " ms\n"
                "  Any 10 minutes: %" PRIu32 " ms",
                this->max_minute_, this->max_10_minutes_);
  if (this->enable_pin_ != nullptr) {
    ESP_LOGCONFIG(TAG, "  Longest enable pulse: %" PRIu32 " ms", PulsePlan::MAX_US / 1000);
    LOG_PIN("  Enable pin: ", this->enable_pin_);
    LOG_PIN("  Fault pin: ", this->fault_pin_);
  }
}

}  // namespace esphome::ir_tx_limit

#endif  // USE_ESP32
