#include "smart_hub.h"

#include "esphome/core/hal.h"
#include "esphome/core/log.h"

#include <cinttypes>
#include <cstdio>
#include <cstring>

#include <driver/gpio.h>
#include <esp_attr.h>
#include <esp_rom_sys.h>
#include <esp_system.h>
#include <esp_timer.h>

namespace esphome::smart_hub {

static const char *const TAG = "smart_hub";

// Pins of the board (netlist)
static const gpio_num_t PIN_FAN = GPIO_NUM_23;       // gate of Q4, high = fan on, pull-up R81: the fan runs without firmware
static const gpio_num_t PIN_TACH = GPIO_NUM_17;      // speed signal, pull-up R82, series resistor R83 47 kohm
static const gpio_num_t PIN_VIN_OFF = GPIO_NUM_14;   // high = input switches off, pull-down R48
static const gpio_num_t PIN_XL_INT = GPIO_NUM_15;    // interrupt of the expanders, not used: they are read every 100 ms
static const gpio_num_t PIN_PG_A = GPIO_NUM_20;      // converters A and D in order
static const gpio_num_t PIN_PG_B = GPIO_NUM_21;      // converters B and C in order
static const gpio_num_t PIN_HUB_RESET = GPIO_NUM_22; // open drain, low = reset

static volatile uint32_t tach_pulses = 0;
static uint32_t tach_last_us = 0;

static void IRAM_ATTR tach_isr(void *arg) {
  const uint32_t t = (uint32_t) esp_timer_get_time();
  if (t - tach_last_us < 2000)   // no fan is that fast: disturbance
    return;
  tach_last_us = t;
  tach_pulses = tach_pulses + 1;
}

void SmartHub::emergency_off() {
  gpio_set_level(PIN_VIN_OFF, 1);
  gpio_set_direction(PIN_VIN_OFF, GPIO_MODE_OUTPUT);
}

void SmartHub::setup() {
  // Levels first, then the direction: no pin gives a short wrong level.
  gpio_set_level(PIN_VIN_OFF, 0);
  gpio_set_direction(PIN_VIN_OFF, GPIO_MODE_OUTPUT);
  gpio_reset_pin(PIN_FAN);
  gpio_set_pull_mode(PIN_FAN, GPIO_FLOATING);
  gpio_set_level(PIN_FAN, 1);   // as in reset, boot() decides
  gpio_set_direction(PIN_FAN, GPIO_MODE_OUTPUT);
  if (this->config_.data) {
    gpio_set_level(PIN_HUB_RESET, 1);
    gpio_set_direction(PIN_HUB_RESET, GPIO_MODE_OUTPUT_OD);
  } else {                       // power-only variant: the pin is not connected
    gpio_set_level(PIN_HUB_RESET, 0);
    gpio_set_direction(PIN_HUB_RESET, GPIO_MODE_OUTPUT);
  }
  for (gpio_num_t p : {PIN_TACH, PIN_XL_INT, PIN_PG_A, PIN_PG_B}) {
    gpio_reset_pin(p);           // GPIO17 is the receive pin of UART0 after a reset
    gpio_set_direction(p, GPIO_MODE_INPUT);
    gpio_set_pull_mode(p, GPIO_FLOATING);
  }
  gpio_set_intr_type(PIN_TACH, GPIO_INTR_NEGEDGE);
  esp_err_t err = gpio_install_isr_service(0);
  if (err == ESP_ERR_INVALID_STATE)
    err = ESP_OK;                // installed by another component
  if (err == ESP_OK)
    err = gpio_isr_handler_add(PIN_TACH, tach_isr, nullptr);
  if (err == ESP_OK)
    err = gpio_intr_enable(PIN_TACH);
  if (err != ESP_OK)             // without speed signal the ports stay at the values without fan
    ESP_LOGE(TAG, "Fan speed input cannot be set up (%d)", err);

  for (int k = 0; k < ADCS; k++) {
    if (this->adc_[k] == nullptr)
      continue;
    this->adc_[k]->add_on_state_callback([this, k](float value) {
      this->adc_last_[k] = value;
      this->adc_time_[k] = millis();
    });
  }

  hub::Persist p{};
  this->pref_ = global_preferences->make_preference<hub::Persist>(0x53485531UL, true);
  if (!this->pref_.load(&p))
    p = hub::Persist{};          // first start: all ports off
  const esp_reset_reason_t reason = esp_reset_reason();
  this->core_.init(this->config_, this);
  this->core_.boot(millis(), reason == ESP_RST_POWERON, reason == ESP_RST_SW, p);
  ESP_LOGI(TAG, "Start: reset reason %d, wish %u, stored fault %u", (int) reason, p.wish, p.cause);
}

float SmartHub::adc_value_(int k, uint32_t now) const {
  if (this->adc_[k] == nullptr || now - this->adc_time_[k] > 1000)
    return NAN;
  return this->adc_last_[k];
}

// Speed from the pulses of the last second
float SmartHub::fan_rpm_(uint32_t now) {
  const uint32_t n = tach_pulses;
  const uint32_t dn = n - this->tach_count_[this->tach_pos_], dt = now - this->tach_time_[this->tach_pos_];
  this->tach_count_[this->tach_pos_] = n;
  this->tach_time_[this->tach_pos_] = now;
  this->tach_pos_ = (this->tach_pos_ + 1) % 10;
  const float rpm = dt == 0 ? 0.0f : dn * 60000.0f / (this->pulses_ * dt);
  return rpm > this->rpm_max_ ? NAN : rpm;   // faster than any fan: disturbance, counts as failed
}

void SmartHub::loop() {
  const uint32_t now = millis();
  if (now - this->last_tick_ < hub::T_TICK)
    return;
  // Fixed step; after a longer standstill of the main loop the missed steps are not made up.
  this->last_tick_ = now - this->last_tick_ < 2 * hub::T_TICK ? this->last_tick_ + hub::T_TICK : now;
  hub::Inputs in{{this->adc_value_(0, now), this->adc_value_(1, now), this->adc_value_(2, now), this->adc_value_(3, now),
                  this->adc_value_(4, now)},
                 this->adc_value_(HOST, now),
                 this->fan_rpm_(now),
                 gpio_get_level(PIN_PG_A) == 1,
                 gpio_get_level(PIN_PG_B) == 1};
  if (this->hub_restart_) {      // button: 500 ms reset
    if (now - this->t_hub_restart_ < 500) {
      in.host_vbus = NAN;
    } else {
      this->hub_restart_ = false;
      if (this->core_.hub_running())
        this->hub_reset(false);
    }
  }
  this->core_.tick(now, in);
  this->read_hub_(now);
  this->publish_();
}

// ---------------------------------------------------------------------
//  Data hub CH634X: connection state (display only)
// ---------------------------------------------------------------------
void SmartHub::read_hub_(uint32_t now) {
  if (this->bus_hub_ == nullptr || !this->core_.hub_running() || this->hub_restart_) {
    this->t_hub_run_ = now;
    this->hub_valid_ = false;
    return;
  }
  if (now - this->t_hub_run_ < 2000 || now - this->t_hub_ < (this->hub_fail_ >= 5 ? 60000 : 2000))
    return;
  this->t_hub_ = now;
  auto block = [this](uint8_t addr, uint8_t cmd, uint8_t &value) {   // SMBus block read: number of bytes, data
    uint8_t d[2] = {0, 0};
    if (this->bus_hub_->write_readv(addr, &cmd, 1, d, 2) != i2c::ERROR_OK || d[0] == 0 || d[0] > 32)
      return false;
    value = d[1];
    return true;
  };
  bool ok = false;
  // The manual gives "0x16" and does not say whether this is the 8-bit or the 7-bit form.
  for (uint8_t a : {(uint8_t) 0x0B, (uint8_t) 0x16}) {
    if (this->hub_addr_ != 0 && a != this->hub_addr_)
      continue;
    ok = block(a, 0xE4, this->hub_reg_[0]) && block(a, 0xE5, this->hub_reg_[1]) && block(a, 0xE6, this->hub_reg_[2]);
    if (ok) {
      this->hub_addr_ = a;
      break;
    }
  }
  this->hub_valid_ = ok;
  if (ok) {
    this->hub_fail_ = 0;
  } else {
    this->hub_addr_ = 0;
    if (this->hub_fail_ < 5)
      this->hub_fail_++;
  }
}

static const char *link_text(uint8_t bits) {   // bit 6 / 5-4: USB 3, bit 2 / 1-0: USB 2
  static const char *const USB2[] = {"USB 2 (1.5 Mbit/s)", "USB 2 (12 Mbit/s)", "USB 2 (480 Mbit/s)", "USB 2"};
  if (bits & 0x40)
    return "USB 3";
  if (bits & 0x04)
    return USB2[bits & 3];
  return "none";
}

static const char *link_text2(uint8_t bits) {  // downstream port: bits 1-0 = speed
  static const char *const SPEED[] = {"USB 2 (1.5 Mbit/s)", "USB 2 (12 Mbit/s)", "USB 2 (480 Mbit/s)", "USB 3"};
  return SPEED[bits & 3];
}

// ---------------------------------------------------------------------
//  Display
// ---------------------------------------------------------------------
void SmartHub::publish_() {
  static const char *const PORT[] = {"off",          "ready",   "on, 3 A announced",   "on, 1.5 A announced",
                                     "on, USB default current", "reduced", "supply too weak", "overcurrent, new attempt",
                                     "locked after overcurrent", "off, fan or temperature", "voltage from outside",
                                     "converter fault", "waiting"};
  // All texts are constants, so comparing the pointers is sufficient.
  const char *m = this->core_.message();
  if (m != this->last_message_) {
    this->last_message_ = m;
    ESP_LOGI(TAG, "%s", m);
    this->text_message_->publish_state(m);
  }
  const int supply = !this->core_.pd() ? 0 : (int) (this->core_.v_in() + 0.5f) * 1000 + (int) (this->core_.i_supply() * 100 + 0.5f);
  if (supply != this->last_supply_) {
    this->last_supply_ = supply;
    char s[40];
    if (supply == 0)
      snprintf(s, sizeof(s), "no USB PD");
    else
      snprintf(s, sizeof(s), "USB PD %d V, %.2f A", (int) (this->core_.v_in() + 0.5f), this->core_.i_supply());
    this->text_supply_->publish_state(s);
  }
  for (int n = 0; n < hub::PORTS; n++) {
    const char *s = PORT[(int) this->core_.port(n).state];
    if (s != this->last_port_[n]) {
      this->last_port_[n] = s;
      ESP_LOGI(TAG, "Port %d: %s", n + 1, s);
      this->text_port_[n]->publish_state(s);
    }
    if (this->text_data_[n] == nullptr)
      continue;
    const char *d = "unknown";
    if (this->hub_valid_) {
      // E5h: hub port 1 in bits 6-4, hub port 2 in bits 2-0; E6h: hub ports 3 and 4 in the same way.
      // The board connects port 1 (left) to hub port 4 and so on.
      const int c = hub::PORTS - 1 - n;
      const uint8_t r = this->hub_reg_[1 + c / 2];
      const uint8_t h = c % 2 == 0 ? r >> 4 : r;
      d = h & 0x04 ? link_text2(h) : "none";
    } else if (!this->core_.hub_running()) {
      d = "none";
    }
    if (d != this->last_data_[n]) {
      this->last_data_[n] = d;
      this->text_data_[n]->publish_state(d);
    }
  }
  if (this->text_host_ != nullptr) {
    const char *h = !this->core_.host() ? "no computer" : !this->hub_valid_ ? "computer connected" : link_text(this->hub_reg_[0]);
    if (h != this->last_host_) {
      this->last_host_ = h;
      this->text_host_->publish_state(h);
    }
  }
}

uint32_t SmartHub::led_color(int port) const {
  return this->led_on_ ? this->core_.color(port - 1, millis(), this->led_) : 0;
}

// ---------------------------------------------------------------------
//  Operation
// ---------------------------------------------------------------------
void SmartHub::request(int port, bool on) { this->core_.request(millis(), port - 1, on); }
void SmartHub::all_off() { this->core_.all_off(millis()); }
void SmartHub::set_port(int port, int stage_max, int rank) {
  this->core_.set_port(port - 1, (hub::Stage) stage_max, (uint8_t) rank);
}
void SmartHub::forget_fan() { this->core_.forget_fan(); }
void SmartHub::reset_faults() { this->core_.reset_faults(millis()); }
void SmartHub::set_update(bool running) { this->core_.set_update(millis(), running); }
void SmartHub::restart_hub() {
  if (!this->core_.hub_running())
    return;
  this->hub_restart_ = true;
  this->t_hub_restart_ = millis();
  this->hub_reset(true);
}

void SmartHub::dump_config() {
  const hub::Config &c = this->config_;
  ESP_LOGCONFIG(TAG,
                "Smart Hub:\n"
                "  Variant: %s\n"
                "  Released current per port: %.2f A with fan, %.2f A without fan\n"
                "  Ports together: %.0f W\n"
                "  Fan: failed below %.0f rpm\n"
                "  Temperature level 1 / 2 / 3: converter A %.1f / %.1f / %.1f, converter B %.1f / %.1f / %.1f, "
                "data hub %.1f / %.1f / %.1f, converter C %.1f / %.1f / %.1f, converter D %.1f / %.1f / %.1f degree C",
                c.data ? "data and power" : "power only", c.i_port_max, c.i_port_nofan, c.p_ports_max, c.fan_rpm_min,
                c.t1[0], c.t2[0], c.t3[0], c.t1[1], c.t2[1], c.t3[1], c.t1[2], c.t2[2], c.t3[2],
                c.t1[3], c.t2[3], c.t3[3], c.t1[4], c.t2[4], c.t3[4]);
}

// ---------------------------------------------------------------------
//  hub::Hal
// ---------------------------------------------------------------------
bool SmartHub::read(uint8_t addr, uint8_t reg, uint8_t *data, size_t n) {
  return this->bus_->write_readv(addr, &reg, 1, data, n) == i2c::ERROR_OK;
}

bool SmartHub::write(uint8_t addr, uint8_t reg, const uint8_t *data, size_t n) {
  uint8_t d[5];
  if (n > sizeof(d) - 1)
    return false;
  d[0] = reg;
  std::memcpy(d + 1, data, n);
  return this->bus_->write(addr, d, n + 1) == i2c::ERROR_OK;
}

void SmartHub::vin_off(bool off) { gpio_set_level(PIN_VIN_OFF, off ? 1 : 0); }
void SmartHub::fan(bool on) { gpio_set_level(PIN_FAN, on ? 1 : 0); }
void SmartHub::hub_reset(bool reset) {
  if (this->config_.data)
    gpio_set_level(PIN_HUB_RESET, reset ? 0 : 1);
}
void SmartHub::wait_ms(uint32_t ms) { esp_rom_delay_us(ms * 1000); }
void SmartHub::save(const hub::Persist &p) {
  this->pref_.save(&p);
  global_preferences->sync();
}

}  // namespace esphome::smart_hub
