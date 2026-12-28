#include "usbc_guard.h"

#include "esphome/core/hal.h"
#include "esphome/core/log.h"

#include <cinttypes>

#include <driver/gpio.h>
#include <esp_attr.h>
#include <esp_rom_sys.h>
#include <esp_system.h>
#include <hal/gpio_ll.h>
#include <soc/gpio_struct.h>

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

void UsbcGuard::setup() {
  // DRV: low first, then output. Until here the pull-down R8 has kept the switch open.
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

  for (int k = 0; k < 3; k++) {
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

void UsbcGuard::loop() {
  const uint32_t now = millis();
  this->core_.fast(now);
  if (now - this->last_tick_ >= guard::T_TICK) {
    // Fixed step; after a longer standstill of the main loop the missed steps are not made up.
    this->last_tick_ = now - this->last_tick_ < 2 * guard::T_TICK ? this->last_tick_ + guard::T_TICK : now;
    this->core_.tick(now, {this->adc_value_(0, now), this->adc_value_(1, now), this->adc_value_(2, now)});
    this->core_.fast(now);
  }
  const float level = this->core_.led(now) * this->brightness_;
  if (std::fabs(level - this->led_level_) > 0.002f || (level == 0.0f && this->led_level_ != 0.0f)) {
    this->led_level_ = level;
    this->led_->set_level(level);
  }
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
  if (on && isr_flag)  // a trip between the release and this line: the interrupt was earlier than the pin
    gpio_set_level(drv, 0);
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
