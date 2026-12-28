#pragma once
// =====================================================================
//  Smart Hub - control and protection logic, independent of ESPHome and ESP-IDF.
//  The same file is compiled into the firmware and into the simulation on the computer.
//  All hardware access goes through the interface "Hal".
//
//  Principle: a port only gets power while supply, converters, temperature, fan and measurement are known to be in order.
//  The two port expanders keep the state of the ports during a restart of the ESP32. The pin VIN_OFF is a second way to
//  switch everything off that does not need the I2C bus.
//
//  Status: compiled and simulated, not tested on real hardware.
// =====================================================================
#include <cmath>
#include <cstddef>
#include <cstdint>

namespace hub {

static const int PORTS = 4;
static const int SENSORS = 5;   // converter A, converter B, data hub, converter C, converter D

// ---- I2C addresses ----
enum : uint8_t { XL_A = 0x20, XL_B = 0x21, CH224_1 = 0x22, CH224_2 = 0x23, INA_A = 0x40, INA_B = 0x41, INA_IN = 0x44 };
// ---- Registers ----
enum : uint8_t { XL_INPUT = 0x00, XL_OUTPUT = 0x02, XL_POLARITY = 0x04, XL_CONFIG = 0x06 };
enum : uint8_t { CH224_STATUS = 0x09, CH224_CURRENT = 0x50 };
static const uint16_t INA226_CONFIG = 0x4527;   // continuous shunt + bus, 1.1 ms each, average of 16 (35 ms)
static const uint16_t INA3221_CONFIG = 0x7327;  // three channels, continuous, 1.1 ms each, average of 4 (26 ms)

// ---- Values from the board file ----
struct Config {
  float shunt_in, shunt_port;      // ohm
  float i_port_max;                // A, mean of 10 s per port with fan
  float i_port_nofan;              // A, per port without fan; four times this value is the limit for the sum of all ports
  float p_ports_max;               // W, all ports together
  float efficiency, p_own;         // share and W: conversion of the supply power into power at the ports
  float vin_min;                   // V, converters stay off below this value
  float v_rail_min, v_rail_max;    // V, permitted range of the 5 V rails
  float ntc_pullup, ntc_vref;      // ohm, V
  float t1[SENSORS], t2[SENSORS], t3[SENSORS];  // degree C, levels for the sensors in the order of SENSORS
  float t_hyst;                    // K
  float fan_rpm_min;               // rpm, below this value the fan is regarded as failed
  float t_fan_on;                  // degree C, the fan starts at this sensor value
  float i_fan_on;                  // A, the fan starts at this port current
  bool data;                       // assembly variant with USB data hub
};

// ---- Fixed times and limits ----
static const uint32_t T_TICK = 100;              // ms
static const int MEAN = 100;                     // ticks: mean of 10 s
static const uint8_t N_BUS_FAIL = 5;             // failed readings in a row (500 ms)
static const uint32_t T_FAN_FAIL = 2000;         // ms below the minimum speed
static const uint32_t T_FAN_START = 5000;        // ms, spin-up
static const uint32_t T_FAN_GOOD = 30000;        // ms in order, then the emergency operation ends
static const uint32_t T_FAN_PROOF = 1000;        // ms in order, then the fan test after the start is passed
static const uint32_t T_FAN_RUN_ON = 120000;     // ms
static const uint32_t T_FOLLOW = 3000;           // ms, a device has to follow the lower current announcement
static const uint32_t T_RAISE = 30000;           // ms after a reduction
static const uint32_t T_WINDOW = 200;            // ms after switching, FAULT# is expected
static const uint32_t T_RETRY = 5000;            // ms, port after a fault
static const uint32_t T_FAULT_MEMORY = 60000;    // ms
static const uint8_t N_PORT_FAULTS = 3;          // faults within T_FAULT_MEMORY lock the port
static const uint32_t T_PAIR_START = 500;        // ms, start of a converter pair
static const uint32_t T_PAIR_RETRY = 30000;      // ms, converter pair after a fault
static const uint32_t T_PAIR_GOOD = 600000;      // ms without fault: the counter of the pair is cleared
static const uint32_t T_STEP = 200;              // ms between two ports that are switched on
static const uint32_t T_LEVEL_BACK = 10000;      // ms below the threshold before the temperature level falls
static const uint32_t T_BOOT_LOW = 30000;        // ms with low announcement after an unexpected restart
static const float I_DEFAULT = 0.9f;             // A, highest USB default current
// Self-test of the input switches. The input capacitors of a converter are still charged when its input switch is off. On a healthy board
// this charge lifts the unloaded rail to 2.5 to 4.5 V (calculated); with a defective switch the rail is regulated to at least 5.05 V.
static const float V_TEST_EMPTY = 1.0f;          // V, a rail above this is still charged from before and is not tested
static const float V_TEST_DEFECT = 4.8f;         // V
static const float V_PORT_LOW = 4.5f, V_PORT_HIGH = 5.6f, V_FOREIGN = 4.0f;
static const float NTC_OPEN = 3.05f, NTC_SHORT = 0.25f;   // V at the pin (about -15 and +135 degree C)

enum Stage : uint8_t { OFF = 0, DEFAULT_USB = 1, A1_5 = 2, A3 = 3 };
static const float PROMISE[4] = {0.0f, 4.6f, 7.7f, 15.3f};  // W that a stage has to be able to deliver

enum class State : uint8_t { WAIT_SUPPLY, SETTLE, TEST_A, TEST_B, TEST_END, START, RUN, TOO_HOT, LOCKED, UPDATE };

enum Cause : uint8_t {  // stored in flash, do not renumber
  CAUSE_NONE = 0,
  CAUSE_RAIL_HIGH = 1,
  CAUSE_INPUT_SWITCH = 2,
};

enum class PortState : uint8_t {
  OFF, READY, ON_3A, ON_1A5, ON_DEFAULT, REDUCED, NO_BUDGET, OVERCURRENT, LOCKED, NO_FAN, FOREIGN, CONVERTER, WAITING
};

struct Persist {
  uint8_t wish = 0;       // bit n = port n + 1
  uint8_t cause = 0;
  uint8_t fan_seen = 0;   // 1 = a running fan was found once; it stays stored until forget_fan()
  uint8_t reserved = 0;
};

class Hal {
 public:
  virtual bool read(uint8_t addr, uint8_t reg, uint8_t *data, size_t n) = 0;
  virtual bool write(uint8_t addr, uint8_t reg, const uint8_t *data, size_t n) = 0;
  virtual void vin_off(bool off) = 0;    // input switches of all four converters
  virtual void fan(bool on) = 0;
  virtual void hub_reset(bool reset) = 0;
  virtual void wait_ms(uint32_t ms) = 0;
  virtual void save(const Persist &p) = 0;

 protected:
  ~Hal() = default;
};

struct Inputs {
  float ntc[SENSORS]; // V at the pins, order as SENSORS; NAN = no valid value within the last second
  float host_vbus;    // V, supply of the USB cable to the computer; NAN = no valid value
  float rpm;          // fan
  bool pg_a, pg_b;    // converters A and D, B and C in order
};

struct Port {
  bool attached = false, fault = false, on = false;
  Stage stage = OFF, target = OFF, user_max = A3, cap = A3;
  uint8_t rank = 1, n_fault = 0, n_faults = 0, n_low = 0, n_foreign = 0;
  bool locked = false, limited = false, blocked_fan = false, waiting = false, over = false;
  float i = 0, v = 0, mean10 = 0, mean1 = 0;
  float ring[MEAN] = {};
  uint32_t t_switch = 0, t_lower = 0, t_retry = 0, t_fault0 = 0, t_over = 0;
  PortState state = PortState::OFF;
};

class Hub {
 public:
  void init(const Config &c, Hal *hal) {
    this->c_ = c;
    this->hal_ = hal;
  }
  // cold = the 3.3 V supply was missing. planned = restart by the user or after an update.
  void boot(uint32_t now, bool cold, bool planned, const Persist &p);
  void tick(uint32_t now, const Inputs &in);   // every 100 ms
  void request(uint32_t now, int port, bool on);
  void all_off(uint32_t now);
  void set_port(int port, Stage max, uint8_t rank);
  void set_power_limit(float w) { this->p_user_ = w; }
  void reset_faults(uint32_t now);
  void forget_fan();                           // the fan was removed on purpose
  void set_update(uint32_t now, bool running);
  void shutdown();

  const Port &port(int n) const { return this->port_[n]; }
  bool wish(int n) const { return this->p_.wish >> n & 1; }
  State state() const { return this->state_; }
  uint8_t cause() const { return this->p_.cause; }
  const char *message() const { return this->msg_; }
  float v_in() const { return this->v_in_; }
  float i_in() const { return this->i_in_; }
  float i_supply() const { return this->i_max_; }    // A, contract with the power supply
  bool pd() const { return this->pd_; }
  float budget() const { return this->state_ == State::RUN ? this->budget_ : 0.0f; }
  float p_ports() const;
  float temperature(int n) const { return this->n_ntc_[n] ? NAN : this->t_[n]; }
  float rail(int n) const { return this->rail_[n]; }  // 0 = 5V_D, 1 = 5V_B
  int level() const { return this->level_; }
  bool fan_on() const { return this->fan_; }
  bool fan_failed() const { return this->fan_bad_; }
  bool fan_tested() const { return this->fan_proven_; }   // speed seen since the last start
  bool fan_seen() const { return this->p_.fan_seen; }
  float rpm() const { return this->rpm_; }
  bool host() const { return this->host_; }
  bool hub_running() const { return this->hub_run_; }
  bool pair_fault(int n) const { return this->pair_bad_[n]; }
  uint32_t color(int n, uint32_t now, float brightness) const;  // 0xRRGGBB of the LED at port n

  static float ntc_celsius(float pin, float pullup, float vref);

 protected:
  bool rd16_(uint8_t addr, uint8_t reg, uint16_t &v, bool little);
  bool wr16_(uint8_t addr, uint8_t reg, uint16_t v, bool little);
  bool measure_(uint32_t now);
  bool outputs_();                                      // writes both expanders from the wanted state
  void kill_(uint32_t now, State s, const char *why);   // all ports and converters off
  void input_(bool off) {
    this->vin_off_ = off;
    this->hal_->vin_off(off);
  }
  void port_off_(Port &q, uint32_t now) {
    if (q.on)
      q.t_switch = now;
    q.on = q.attached = q.over = false;
    q.stage = OFF;
    q.n_fault = q.n_low = 0;
  }
  void temperatures_(uint32_t now, const Inputs &in);
  void fan_control_(uint32_t now);
  void supply_();
  void port_faults_(uint32_t now);
  void pairs_(uint32_t now, const Inputs &in);
  void targets_(uint32_t now);
  void sum_without_fan_();
  void apply_(uint32_t now);
  void host_control_(uint32_t now, const Inputs &in);
  void show_();
  bool emergency_() const { return this->fan_bad_ || this->level_ >= 2; }
  void go_(uint32_t now, State s, const char *m) {
    this->state_ = s;
    this->t_state_ = now;
    this->msg_ = m;
  }
  static int pair_(int port) { return port < 2 ? 1 : 0; }   // ports 1, 2: converters C, B (EN_B); 3, 4: A, D (EN_A)

  Config c_{};
  Hal *hal_{nullptr};
  Persist p_{};
  State state_{State::WAIT_SUPPLY};
  const char *msg_{"starting"};
  Port port_[PORTS];
  bool en_[2]{false, false};             // converter pairs: 0 = A + D, 1 = B + C
  bool pair_bad_[2]{false, false}, pair_locked_[2]{false, false};
  uint8_t n_pair_[2]{0, 0}, n_pg_[2]{0, 0}, n_rail_[2]{0, 0};
  uint32_t t_pair_[2]{0, 0}, t_pair_ok_[2]{0, 0};
  bool vin_off_{false};
  uint16_t in_[2]{0xFFFF, 0xFFFF}, out_[2]{0, 0};
  uint8_t n_bus_{0}, n_sup_{0}, n_tick_{0}, ring_pos_{0}, ch224_{0};
  float v_in_{0}, i_in_{0}, i_max_{0}, budget_{0}, p_user_{100}, rail_[2]{0, 0}, v_test_{0}, t_[SENSORS]{NAN, NAN, NAN, NAN, NAN}, rpm_{0};
  bool pd_{false}, pd_known_{false}, ntc_known_{false}, ntc_bad_{false}, host_{false}, hub_run_{false};
  uint8_t n_ntc_[SENSORS]{}, n_level_{0}, n_input_{0}, n_host_{0}, n_sum_{0};
  int level_{0};
  bool fan_{false}, fan_bad_{false}, fan_low_{false}, fan_good_run_{false}, fan_proven_{false}, boot_low_{false};
  uint32_t t_fan_on_{0}, t_fan_low_{0}, t_fan_need_{0}, t_fan_good_{0}, t_level_{0}, t_state_{0}, t_last_on_{0}, t_shed_{0},
      t_boot_{0};
};

}  // namespace hub
