#include "rf_tx_limit.h"

#ifdef USE_ESP32

#include <algorithm>
#include <cinttypes>
#include <esp_attr.h>
#include <esp_system.h>
#include <esp_timer.h>

#include "esphome/core/log.h"

namespace esphome::rf_tx_limit {

static const char *const TAG = "rf_tx_limit";
static constexpr uint32_t COMPLETE_TIMEOUT_ID = 0;
static constexpr uint32_t MINUTE_MS = 60000;

// Kept during a restart of the firmware, lost without supply voltage. One entry per transmitter.
static RTC_NOINIT_ATTR AirTime s_air[2];

static uint64_t uptime_ms() { return esp_timer_get_time() / 1000; }

void RfTxLimit::setup() {
  this->air_ = &s_air[this->index_];
  if (esp_reset_reason() == ESP_RST_POWERON || !this->air_->valid())
    this->air_->clear();
  this->last_ms_ = uptime_ms();
  this->busy_until_ = this->air_->now_ms;
}

void RfTxLimit::tick_() {
  const uint64_t now = uptime_ms();
  this->air_->now_ms += now - this->last_ms_;
  this->last_ms_ = now;
}

void RfTxLimit::loop() { this->tick_(); }

float RfTxLimit::get_used_percent() const {
  return this->air_ == nullptr ? 0.0f : 100.0f * this->air_->used() / this->limit_ms_;
}

bool RfTxLimit::refused_recently() const { return this->refused_ && uptime_ms() - this->refused_at_ < MINUTE_MS; }

void RfTxLimit::flush_pending_completion() {
  // the code before this one is reported first; the transmitter itself waits for its end
  if (this->cancel_timeout(COMPLETE_TIMEOUT_ID))
    this->notify_complete_(true);
}

void RfTxLimit::refuse_() {
  this->refused_ = true;
  this->refused_at_ = uptime_ms();
  this->notify_complete_(false);
}

void RfTxLimit::send_internal(uint32_t send_times, uint32_t send_wait) {
  const bool outside = this->outside_band_;
  this->outside_band_ = false;
  if (this->air_ == nullptr || outside) {
    ESP_LOGW(TAG, "Code refused: the frequency is outside of %.2f to %.2f MHz", this->min_hz_ / 1e6f,
             this->max_hz_ / 1e6f);
    this->refuse_();
    return;
  }
  const auto &data = this->temp_.get_data();
  uint64_t frame_us = 0;
  for (int32_t t : data)
    frame_us += t < 0 ? -static_cast<int64_t>(t) : t;
  if (send_times == 0 || frame_us == 0) {
    this->notify_complete_(false);
    return;
  }
  const uint64_t length = (frame_us * send_times + static_cast<uint64_t>(send_wait) * (send_times - 1)) / 1000 + 1;
  if (length > this->max_code_ms_) {
    ESP_LOGW(TAG, "Code refused: %" PRIu32 " ms are longer than the limit of %" PRIu32 " ms for one code",
             static_cast<uint32_t>(std::min<uint64_t>(length, UINT32_MAX)), this->max_code_ms_);
    this->refuse_();
    return;
  }
  this->tick_();
  const uint32_t used = this->air_->used();
  if (used + length > this->limit_ms_) {
    ESP_LOGW(TAG, "Code refused (%" PRIu32 " ms): sent %" PRIu32 " of %" PRIu32 " ms in the last hour",
             static_cast<uint32_t>(std::min<uint64_t>(length, UINT32_MAX)), used, this->limit_ms_);
    this->refuse_();
    return;
  }
  // a code that is still on air is waited out by the transmitter, so this one ends after it
  const uint64_t end = std::max(this->air_->now_ms, this->busy_until_) + length;
  this->busy_until_ = end;
  this->air_->add(end, static_cast<uint32_t>(length));

  auto call = this->target_->transmit();
  call.get_data()->set_carrier_frequency(this->temp_.get_carrier_frequency());
  call.get_data()->set_data(data);
  call.set_send_times(send_times);
  call.set_send_wait(send_wait);
  call.perform();
  this->set_timeout(COMPLETE_TIMEOUT_ID, static_cast<uint32_t>(length), [this]() { this->notify_complete_(true); });
}

void RfTxLimit::dump_config() {
  ESP_LOGCONFIG(TAG,
                "Radio air-time limit:\n"
                "  Band: %.2f to %.2f MHz\n"
                "  Any hour: %" PRIu32 " ms\n"
                "  One code: %" PRIu32 " ms",
                this->min_hz_ / 1e6f, this->max_hz_ / 1e6f, this->limit_ms_, this->max_code_ms_);
}

}  // namespace esphome::rf_tx_limit

#endif  // USE_ESP32
