#include "usbc_guard.h"

#include "esphome/core/defines.h"
#include "esphome/core/hal.h"
#include "esphome/core/log.h"

#include <cinttypes>

#include <driver/gpio.h>
#include <esp_attr.h>
#include <esp_private/startup_internal.h>
#include <esp_rom_sys.h>
#include <esp_system.h>
#include <esp_timer.h>
#include <hal/gpio_ll.h>
#include <hal/wdt_hal.h>
#include <soc/gpio_struct.h>
#include <soc/rtc.h>

// ---------------------------------------------------------------------
//  Runs in the first step of the start, long before setup() and also in safe mode. A crash only restarts the processor; the
//  driver pin is still an output and keeps its level. This line switches the output off. After plugging in the pin is an
//  input, and the line has no effect.
// ---------------------------------------------------------------------
ESP_SYSTEM_INIT_FN(usbc_guard_driver_low, CORE, BIT(0), 2) {
  gpio_ll_set_level(&GPIO, USBC_GUARD_DRIVER_PIN, 0);
  return ESP_OK;
}

namespace esphome::usbc_guard {

static const char *const TAG = "usbc_guard";

// ---------------------------------------------------------------------
//  Interrupt on the falling edge of TRIP#: DRV goes low at once. The comparator U5 does not store its alarm; without this
//  interrupt the driver would load the gate again as soon as the voltage has fallen. The routine writes one register and
//  one variable, both available while the flash is being written.
// ---------------------------------------------------------------------
static gpio_num_t isr_driver = GPIO_NUM_NC;
static volatile bool isr_flag = true;  // after the start: check first, then release
static bool isr_ready = false;

static void IRAM_ATTR trip_isr(void *arg) {
  gpio_ll_set_level(&GPIO, isr_driver, 0);
  isr_flag = true;
}

// ---------------------------------------------------------------------
//  Watchdog of the RTC, only while the output is on. It is a counter in hardware with its own clock. If the main loop stands
//  still for 3 s, for whatever reason, it resets the ESP32; the driver pin loses its drive and R8 opens the switch. The limits
//  in the INA237 and in the two sensors follow the current; without this watchdog they would keep the value for a small
//  current if the firmware stood still.
// ---------------------------------------------------------------------
static const uint32_t WATCHDOG_MS = 3000;
static wdt_hal_context_t rwdt = RWDT_HAL_CONTEXT_DEFAULT();

void UsbcGuard::watchdog_(bool on) {
  if (!on && !this->wdt_on_)
    return;
  wdt_hal_write_protect_disable(&rwdt);
  if (!on) {
    wdt_hal_disable(&rwdt);
  } else if (!this->wdt_on_) {
    wdt_hal_config_stage(&rwdt, WDT_STAGE0, (uint32_t) ((uint64_t) WATCHDOG_MS * rtc_clk_slow_freq_get_hz() / 1000),
                         WDT_STAGE_ACTION_RESET_RTC);
    wdt_hal_feed(&rwdt);
    wdt_hal_enable(&rwdt);
  } else {
    wdt_hal_feed(&rwdt);
  }
  wdt_hal_write_protect_enable(&rwdt);
  this->wdt_on_ = on;
}

static volatile uint32_t tach_count = 0;
static volatile int64_t tach_edge = 0;
// Edges less than 1 ms after the last one are interference: 7000 rpm are 4.3 ms per pulse.
static void IRAM_ATTR tach_isr(void *arg) {
  const int64_t t = esp_timer_get_time();
  if (t - tach_edge > 1000)
    tach_count = tach_count + 1;
  tach_edge = t;
}

void UsbcGuard::setup() {
  // DRV: low first, then output. Until here the pull-down R8 or, after a crash, usbc_guard_driver_low has kept the switch open.
  const gpio_num_t drv = (gpio_num_t) this->pin_driver_, trip = (gpio_num_t) this->pin_trip_;
  gpio_set_level(drv, 0);
  gpio_set_direction(drv, GPIO_MODE_OUTPUT);
  gpio_set_drive_capability(drv, GPIO_DRIVE_CAP_3);  // 40 mA, the resistor in the LED path is calculated for it

  // TRIP# has its pull-up on the board
  isr_driver = drv;
  gpio_set_direction(trip, GPIO_MODE_INPUT);
  gpio_set_pull_mode(trip, GPIO_FLOATING);
  gpio_set_intr_type(trip, GPIO_INTR_NEGEDGE);
  esp_err_t err = gpio_install_isr_service(ESP_INTR_FLAG_IRAM);
  if (err == ESP_ERR_INVALID_STATE) {
    ESP_LOGW(TAG, "Interrupt service was already installed: the trip interrupt may wait while the flash is being written");
    err = ESP_OK;
  }
  if (err == ESP_OK)
    err = gpio_isr_handler_add(trip, trip_isr, nullptr);
  if (err == ESP_OK)
    err = gpio_intr_enable(trip);
  isr_ready = err == ESP_OK;  // otherwise the output is never switched on
  if (!isr_ready)
    ESP_LOGE(TAG, "Interrupt of the trip line cannot be installed (%d), output stays off", err);

  if (this->config_.two_sensors) {
    for (int k = 0; k < 2; k++) {
      this->tmp_[k].set_i2c_bus(this->bus_);
      this->tmp_[k].set_i2c_address(0x48 + k);
    }
  }
  if (this->pin_fan_ >= 0) {  // the pull-up on the board has kept the fan running until here
    const gpio_num_t fan = (gpio_num_t) this->pin_fan_;
    gpio_set_level(fan, 1);
    gpio_set_direction(fan, GPIO_MODE_OUTPUT);
  }
  if (this->pin_tach_ >= 0 && isr_ready) {  // open collector of the fan behind R33
    const gpio_num_t tach = (gpio_num_t) this->pin_tach_;
    gpio_set_direction(tach, GPIO_MODE_INPUT);
    gpio_set_pull_mode(tach, GPIO_PULLUP_ONLY);
    gpio_set_intr_type(tach, GPIO_INTR_NEGEDGE);
    if (gpio_isr_handler_add(tach, tach_isr, nullptr) == ESP_OK)
      gpio_intr_enable(tach);
  }

  for (int k = 0; k < 3; k++) {
    if (this->adc_[k] == nullptr)
      continue;
    this->adc_[k]->add_on_state_callback([this, k](float value) {
      this->adc_last_[k] = value;
      this->adc_time_[k] = millis();
    });
  }

  guard::Persist p{};
  guard::DropTable t{};
  this->pref_ = global_preferences->make_preference<guard::Persist>(0x55434731UL, true);
  this->pref_drop_ = global_preferences->make_preference<guard::DropTable>(0x55434732UL, true);
  if (!this->pref_.load(&p))
    p = guard::Persist{};  // first start: output off
  if (!this->pref_drop_.load(&t))
    t = guard::DropTable{};
  // ESP_RST_POWERON: the supply was missing. A hard reset of the source looks the same as plugging in again.
  const esp_reset_reason_t reason = esp_reset_reason();
  this->core_.init(this->config_, this);
  this->core_.boot(millis(), reason == ESP_RST_POWERON, p, t);
  ESP_LOGI(TAG, "Start: reset reason %d, wish %u, stored fault %u, events %" PRId32 ", lock %u", (int) reason, p.wish,
           p.cause, p.events, p.lock);
}

float UsbcGuard::adc_value_(int k, uint32_t now) const {
  if (now - this->adc_time_[k] > 1000)
    return NAN;  // no new value for 1 s
  return this->adc_last_[k];
}

float UsbcGuard::read_tmp_(int k) {
  uint8_t d[2] = {0, 0};
  if (this->tmp_[k].read_register(0x00, d, 2) != i2c::ERROR_OK)
    return NAN;
  return (float) ((int16_t) ((d[0] << 8) | d[1]) >> 4) * 0.0625f;  // 12 bit
}

void UsbcGuard::fan_loop_(uint32_t now) {
  bool judged = false, bad = false;
  if (this->pin_tach_ >= 0 && now - this->tach_time_ >= 2000) {
    const uint32_t n = tach_count;
    this->rpm_ = (float) (n - this->tach_last_) * 30000.0f / (float) (now - this->tach_time_);  // two pulses per turn
    this->tach_last_ = n;
    this->tach_time_ = now;
    judged = true;
    bad = guard::fan_bad(this->rpm_);  // no pulses (or impossibly many): standstill, broken wire or no fan
  }
  const bool on = this->supply_.on, fault = this->supply_.fault;
  this->supply_.tick(now, this->core_.is_on(), judged, bad);
  if (fault != this->supply_.fault)
    ESP_LOGW(TAG, "Fan: %s (%.0f rpm)", fault ? "running again" : "standing still or not connected", this->rpm_);
  if (on != this->supply_.on)
    ESP_LOGW(TAG, "Supply of the fan %s", on ? "off, next try in 10 min while the output is off" : "on again");
  const float level = this->supply_.level(now, this->core_.fan());
  if (std::fabs(level - this->fan_level_) > 0.01f || (level == 0.0f && this->fan_level_ != 0.0f)) {
    this->fan_level_ = level;
    // 5.0 V at 0 %, 4.23 V at 38 % duty (R29 680 k, R30 100 k, R31 + R32 1.1 M).
    // While the supply is off the duty for the lowest voltage stays, so that the next try starts with it.
    if (this->fan_out_ != nullptr)
      this->fan_out_->set_level(level > 0 ? guard::FAN_DUTY * (1.0f - level) / (1.0f - guard::FAN_MIN) : guard::FAN_DUTY);
    gpio_set_level((gpio_num_t) this->pin_fan_, level > 0 ? 1 : 0);
  }
}

// During an update by ESPHome the main loop stands still, already while the size of the image is awaited. While the output is
// on, the component for updates is therefore not run; a sender waits and gives up. It runs again as soon as the output is off.
void UsbcGuard::ota_gate_() {
  if (this->ota_ == nullptr)
    return;
  const bool on = this->core_.is_on();
  if (on && this->ota_->is_in_loop_state()) {  // not before its setup
    if (this->ota_closed_)
      ESP_LOGW(TAG, "Update refused: the output has to be switched off first");
    this->ota_->disable_loop();
  } else if (!on && this->ota_closed_) {
    this->ota_->enable_loop();
  }
  this->ota_closed_ = on;
}

void UsbcGuard::loop() {
  const uint32_t now = millis();
  this->core_.fast(now);
  if (now - this->last_tick_ >= guard::T_TICK) {
    // Fixed step; after a longer standstill of the main loop the missed steps are not made up.
    this->last_tick_ = now - this->last_tick_ < 2 * guard::T_TICK ? this->last_tick_ + guard::T_TICK : now;
    guard::Inputs in{this->adc_value_(0, now), this->adc_value_(1, now), this->adc_value_(2, now)};
    if (this->config_.two_sensors) {
      in.t1 = this->read_tmp_(0);
      in.t2 = this->read_tmp_(1);
    }
    this->core_.tick(now, in);
    this->watchdog_(this->core_.is_on());
    if (this->pin_fan_ >= 0)
      this->fan_loop_(now);
    this->core_.fast(now);
  }
  const float level = this->core_.led(now) * this->brightness_;
  if (std::fabs(level - this->led_level_) > 0.002f || (level == 0.0f && this->led_level_ != 0.0f)) {
    this->led_level_ = level;
    this->led_->set_level(level);
  }
  this->ota_gate_();
  this->publish_();
}

void UsbcGuard::publish_() {
  static const char *const STATES[] = {"off", "on", "waiting", "fault"};
  // All texts are constants, so comparing the pointers is sufficient.
  const char *s = STATES[(int) this->core_.state()], *m = this->core_.message(), *d = this->core_.direction();
  if (s != this->last_state_) {
    this->last_state_ = s;
    this->text_state_->publish_state(s);
  }
  if (m != this->last_message_) {
    this->last_message_ = m;
    ESP_LOGI(TAG, "%s: %s", s, m);
    this->text_message_->publish_state(m);
  }
  if (d != this->last_direction_) {
    this->last_direction_ = d;
    this->text_direction_->publish_state(d);
  }
}

void UsbcGuard::request(bool on) { this->core_.request(millis(), on); }

void UsbcGuard::set_update(bool running) { this->core_.set_update(millis(), running); }

void UsbcGuard::dump_config() {
  ESP_LOGCONFIG(TAG,
                "USB-C Guard:\n"
                "  Shunt: %.4f ohm\n"
                "  Current: %.2f A for 1 s, %.2f A in hardware (SOVL %04Xh)\n"
                "  Voltage: switching on up to %.1f V, off above %.1f V (BOVL %04Xh), ADC %.1f V\n"
                "  Connector temperature: warning %.0f, off %.0f, on again below %.0f degree C\n"
                "  Interrupt of the trip line: %s",
                this->config_.shunt_ohm, this->config_.i_limit, this->config_.i_trip, guard::Guard::sovl(this->config_),
                this->config_.v_on_max, this->config_.v_trip, guard::Guard::bovl(this->config_),
                this->config_.v_over_adc, this->config_.t_warn, this->config_.t_off, this->config_.t_back,
                isr_ready ? "ready" : "FAILED");
  LOG_I2C_DEVICE(this);
}

// ---------------------------------------------------------------------
//  guard::Hal
// ---------------------------------------------------------------------
bool UsbcGuard::ina_read(uint8_t reg, uint16_t &value) {
  uint8_t d[2] = {0, 0};
  if (this->read_register(reg, d, 2) != i2c::ERROR_OK)
    return false;
  value = (uint16_t) ((d[0] << 8) | d[1]);
  return true;
}

bool UsbcGuard::ina_write(uint8_t reg, uint16_t value) {
  const uint8_t d[2] = {(uint8_t) (value >> 8), (uint8_t) (value & 0xFF)};
  return this->write_register(reg, d, 2) == i2c::ERROR_OK;
}

void UsbcGuard::driver(bool on) {
  const gpio_num_t drv = (gpio_num_t) this->pin_driver_;
  gpio_set_level(drv, on ? 1 : 0);
  this->watchdog_(on);
  if (on && isr_flag)  // a trip between the release and this line: the interrupt was earlier than the pin
    gpio_set_level(drv, 0);
}

// TMP112: comparator mode, ALERT active low, two conversions above the limit, 4 conversions per second. 12 bit, 1/16 K.
int UsbcGuard::tmp_limits(int k, float hi, float lo, bool write) {
  const uint16_t v[3] = {0x68A0, (uint16_t) ((int16_t) std::lround(lo * 16.0f) << 4), (uint16_t) ((int16_t) std::lround(hi * 16.0f) << 4)};
  const uint16_t mask[3] = {0x1FD0, 0xFFF0, 0xFFF0};  // OS, R1, R0 and the state of the alarm are not compared
  for (uint8_t r = 0; r < 3; r++) {
    const uint8_t w[2] = {(uint8_t) (v[r] >> 8), (uint8_t) (v[r] & 0xFF)};
    uint8_t d[2] = {0, 0};
    if (write && this->tmp_[k].write_register(r + 1, w, 2) != i2c::ERROR_OK)
      return -1;
    if (this->tmp_[k].read_register(r + 1, d, 2) != i2c::ERROR_OK)
      return -1;
    if ((((d[0] << 8) | d[1]) & mask[r]) != (v[r] & mask[r]))
      return 0;
  }
  return 1;
}

bool UsbcGuard::trip_ready() { return isr_ready; }
bool UsbcGuard::trip_free() { return gpio_get_level((gpio_num_t) this->pin_trip_) == 1; }
bool UsbcGuard::trip_flag() { return isr_flag; }
void UsbcGuard::trip_clear() { isr_flag = false; }
void UsbcGuard::wait_ms(uint32_t ms) { esp_rom_delay_us(ms * 1000); }

void UsbcGuard::save(const guard::Persist &p) {
  this->pref_.save(&p);
  global_preferences->sync();
}

void UsbcGuard::save_drop(const guard::DropTable &t) { this->pref_drop_.save(&t); }  // written with the next flash cycle

}  // namespace esphome::usbc_guard
