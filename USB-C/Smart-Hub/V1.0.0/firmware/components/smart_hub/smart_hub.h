#pragma once
// ESPHome part of the Smart Hub: pins, I2C, fan speed, flash, display. The protection logic is in hub_core.
// Status: compiled, not tested on real hardware.
#include "esphome/components/i2c/i2c_bus.h"
#include "esphome/components/sensor/sensor.h"
#include "esphome/components/text_sensor/text_sensor.h"
#include "esphome/core/component.h"
#include "esphome/core/preferences.h"
#include "hub_core.h"

namespace esphome::smart_hub {

class SmartHub : public Component, public hub::Hal {
 public:
  void set_config(const hub::Config &config) { this->config_ = config; }
  void set_fan_data(float pulses, float rpm_max) {
    this->pulses_ = pulses;
    this->rpm_max_ = rpm_max;
  }
  void set_buses(i2c::I2CBus *main, i2c::I2CBus *data) {
    this->bus_ = main;
    this->bus_hub_ = data;
  }
  void set_adc(int k, sensor::Sensor *s) { this->adc_[k] = s; }   // 0 ... 4 = hub::SENSORS, 5 = HOST
  void set_text_message(text_sensor::TextSensor *t) { this->text_message_ = t; }
  void set_text_supply(text_sensor::TextSensor *t) { this->text_supply_ = t; }
  void set_text_host(text_sensor::TextSensor *t) { this->text_host_ = t; }
  void set_port_texts(int n, text_sensor::TextSensor *state, text_sensor::TextSensor *data) {
    this->text_port_[n] = state;
    this->text_data_[n] = data;
  }

  // Operation from the YAML file (port 1 ... 4, 1 = leftmost)
  void request(int port, bool on);
  void all_off();
  void set_port(int port, int stage_max, int rank);
  void set_power_limit(float watt) { this->core_.set_power_limit(watt); }
  void set_led(bool on, float percent) {
    this->led_on_ = on;
    this->led_ = percent / 100.0f;
  }
  uint32_t led_color(int port) const;
  void reset_faults();
  void forget_fan();
  void restart_hub();
  void set_update(bool running);
  static void emergency_off();   // safe mode: opens the input switches without this component being set up
  const hub::Hub &core() const { return this->core_; }

  void setup() override;
  void loop() override;
  void dump_config() override;
  void on_shutdown() override { this->core_.shutdown(); }
  // After the I2C bus and before Wi-Fi: the protection does not depend on the network.
  float get_setup_priority() const override { return setup_priority::DATA; }

  // hub::Hal
  bool read(uint8_t addr, uint8_t reg, uint8_t *data, size_t n) override;
  bool write(uint8_t addr, uint8_t reg, const uint8_t *data, size_t n) override;
  void vin_off(bool off) override;
  void fan(bool on) override;
  void hub_reset(bool reset) override;
  void wait_ms(uint32_t ms) override;
  void save(const hub::Persist &p) override;

 protected:
  static const int HOST = hub::SENSORS, ADCS = hub::SENSORS + 1;
  float adc_value_(int k, uint32_t now) const;
  float fan_rpm_(uint32_t now);
  void read_hub_(uint32_t now);
  void publish_();

  hub::Config config_{};
  hub::Hub core_;
  float pulses_{2}, rpm_max_{6000};
  i2c::I2CBus *bus_{nullptr}, *bus_hub_{nullptr};
  sensor::Sensor *adc_[ADCS]{};
  uint32_t adc_time_[ADCS]{};
  float adc_last_[ADCS]{NAN, NAN, NAN, NAN, NAN, NAN};
  bool led_on_{true};
  float led_{0.03f};
  uint32_t tach_count_[10]{}, tach_time_[10]{};
  int tach_pos_{0};
  uint8_t hub_addr_{0}, hub_reg_[3]{}, hub_fail_{0};
  bool hub_valid_{false};
  uint32_t t_hub_{0}, t_hub_run_{0}, t_hub_restart_{0}, last_tick_{0};
  bool hub_restart_{false};
  text_sensor::TextSensor *text_message_{nullptr}, *text_supply_{nullptr}, *text_host_{nullptr};
  text_sensor::TextSensor *text_port_[hub::PORTS]{}, *text_data_[hub::PORTS]{};
  const char *last_message_{nullptr}, *last_port_[hub::PORTS]{}, *last_data_[hub::PORTS]{}, *last_host_{nullptr};
  int last_supply_{-1};
  ESPPreferenceObject pref_;
};

}  // namespace esphome::smart_hub
