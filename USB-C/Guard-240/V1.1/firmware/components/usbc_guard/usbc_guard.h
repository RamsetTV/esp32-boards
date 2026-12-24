#pragma once
// ESPHome part of the USB-C Guard: pins, interrupt, I2C, flash, display. The protection logic is in guard_core.
// Status: compiled, not tested on real hardware.
#include "esphome/components/i2c/i2c.h"
#include "esphome/components/output/float_output.h"
#include "esphome/components/sensor/sensor.h"
#include "esphome/components/text_sensor/text_sensor.h"
#include "esphome/core/component.h"
#include "esphome/core/preferences.h"
#include "guard_core.h"

namespace esphome::usbc_guard {

class UsbcGuard : public Component, public i2c::I2CDevice, public guard::Hal {
 public:
  void set_config(const guard::Config &config) { this->config_ = config; }
  void set_pins(int driver, int trip) {
    this->pin_driver_ = driver;
    this->pin_trip_ = trip;
  }
  void set_adc(sensor::Sensor *a, sensor::Sensor *b, sensor::Sensor *ntc) {
    this->adc_[0] = a;
    this->adc_[1] = b;
    this->adc_[2] = ntc;
  }
  // Fan: enable pin of the 5 V converter, output for its voltage (more duty = lower voltage), tachometer pin (-1 = fan with two
  // wires: a standstill is then only noticed by the temperature)
  void set_fan(int enable, output::FloatOutput *voltage, int tach) {
    this->pin_fan_ = enable;
    this->fan_out_ = voltage;
    this->pin_tach_ = tach;
  }
  // Updates by ESPHome are only accepted while the output is off
  void set_ota(Component *ota) { this->ota_ = ota; }
  float fan_level() const { return std::fmax(0.0f, this->fan_level_); }  // 0 = supply off
  float fan_rpm() const { return this->rpm_; }
  bool fan_fault() const { return this->supply_.fault; }
  void set_led(output::FloatOutput *led) { this->led_ = led; }
  void set_texts(text_sensor::TextSensor *state, text_sensor::TextSensor *message, text_sensor::TextSensor *direction) {
    this->text_state_ = state;
    this->text_message_ = message;
    this->text_direction_ = direction;
  }

  // Operation from the YAML file
  void request(bool on);
  void release_lock() { this->core_.release_lock(); }
  void set_update(bool running);
  void set_led_brightness(float percent) { this->brightness_ = std::pow(percent / 100.0f, 2.8f); }
  const guard::Guard &core() const { return this->core_; }

  void setup() override;
  void loop() override;
  void dump_config() override;
  void on_shutdown() override { this->core_.shutdown(); }
  // After the I2C bus and before Wi-Fi: the protection does not depend on the network.
  float get_setup_priority() const override { return setup_priority::DATA; }

  // guard::Hal
  bool ina_read(uint8_t reg, uint16_t &value) override;
  bool ina_write(uint8_t reg, uint16_t value) override;
  void driver(bool on) override;
  int tmp_limits(int k, float hi, float lo, bool write) override;
  bool trip_ready() override;
  bool trip_free() override;
  bool trip_flag() override;
  void trip_clear() override;
  void wait_ms(uint32_t ms) override;
  void save(const guard::Persist &p) override;
  void save_drop(const guard::DropTable &t) override;

 protected:
  float adc_value_(int k, uint32_t now) const;
  void publish_();
  float read_tmp_(int k);
  void fan_loop_(uint32_t now);
  void watchdog_(bool on);
  void ota_gate_();

  guard::Config config_{};
  guard::Guard core_;
  int pin_driver_{-1}, pin_trip_{-1};
  sensor::Sensor *adc_[3]{};
  uint32_t adc_time_[3]{};
  float adc_last_[3]{NAN, NAN, NAN};
  output::FloatOutput *led_{nullptr};
  float brightness_{1.0f}, led_level_{-1.0f};
  text_sensor::TextSensor *text_state_{nullptr}, *text_message_{nullptr}, *text_direction_{nullptr};
  const char *last_state_{nullptr}, *last_message_{nullptr}, *last_direction_{nullptr};
  ESPPreferenceObject pref_, pref_drop_;
  uint32_t last_tick_{0};
  i2c::I2CDevice tmp_[2];              // TMP112 at 0x48 (receptacle J1) and 0x49 (plug J2)
  int pin_fan_{-1}, pin_tach_{-1};
  output::FloatOutput *fan_out_{nullptr};
  float fan_level_{-1.0f}, rpm_{NAN};
  guard::FanSupply supply_;
  bool wdt_on_{false};
  Component *ota_{nullptr};
  bool ota_closed_{false};
  uint32_t tach_time_{0}, tach_last_{0};
};

}  // namespace esphome::usbc_guard
