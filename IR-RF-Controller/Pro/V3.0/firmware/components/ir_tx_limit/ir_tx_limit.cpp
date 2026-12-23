#include "ir_tx_limit.h"

#ifdef USE_ESP32

#include <algorithm>
#include <cinttypes>
#include <esp_timer.h>

#include "esphome/core/log.h"

namespace esphome::ir_tx_limit {

static const char *const TAG = "ir_tx_limit";
static constexpr uint32_t COMPLETE_TIMEOUT_ID = 0;
static constexpr uint32_t MINUTE_MS = 60000;
static constexpr uint32_t TEN_MINUTES_MS = 600000;

static uint64_t now_ms() { return esp_timer_get_time() / 1000; }

uint32_t IrTxLimit::get_used_minute() const { return this->budget_.used(now_ms(), MINUTE_MS); }
uint32_t IrTxLimit::get_used_10_minutes() const { return this->budget_.used(now_ms(), TEN_MINUTES_MS); }
bool IrTxLimit::refused_recently() const { return this->refused_ && now_ms() - this->refused_at_ < MINUTE_MS; }

void IrTxLimit::flush_pending_completion() {
  // the frame before this one is reported first; the transmitter itself waits for its end
  if (this->cancel_timeout(COMPLETE_TIMEOUT_ID))
    this->notify_complete_(true);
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
  const uint64_t total_us = frame_us * send_times + static_cast<uint64_t>(send_wait) * (send_times - 1);
  const uint64_t length = total_us / 1000 + 1;

  const uint64_t now = now_ms();
  const uint32_t minute = this->budget_.used(now, MINUTE_MS);
  const uint32_t ten = this->budget_.used(now, TEN_MINUTES_MS);
  if (minute + length > this->max_minute_ || ten + length > this->max_10_minutes_) {
    ESP_LOGW(TAG,
             "Code refused (%" PRIu32 " ms): sent %" PRIu32 " of %" PRIu32 " ms in the last minute, %" PRIu32
             " of %" PRIu32 " ms in the last 10 minutes",
             static_cast<uint32_t>(std::min<uint64_t>(length, UINT32_MAX)), minute, this->max_minute_, ten,
             this->max_10_minutes_);
    this->refused_ = true;
    this->refused_at_ = now;
    this->notify_complete_(false);
    return;
  }

  // a frame that is still on air is waited out by the transmitter, so this one ends after it
  const uint64_t end = std::max(now, this->busy_until_) + length;
  this->busy_until_ = end;
  this->budget_.add(end, static_cast<uint32_t>(length));

  auto call = this->target_->transmit();
  call.get_data()->set_carrier_frequency(this->temp_.get_carrier_frequency());
  call.get_data()->set_data(data);
  call.set_send_times(send_times);
  call.set_send_wait(send_wait);
  call.perform();
  this->set_timeout(COMPLETE_TIMEOUT_ID, static_cast<uint32_t>(length), [this]() { this->notify_complete_(true); });
}

void IrTxLimit::dump_config() {
  ESP_LOGCONFIG(TAG,
                "Infrared send-time limit:\n"
                "  Any minute: %" PRIu32 " ms\n"
                "  Any 10 minutes: %" PRIu32 " ms",
                this->max_minute_, this->max_10_minutes_);
}

}  // namespace esphome::ir_tx_limit

#endif  // USE_ESP32
