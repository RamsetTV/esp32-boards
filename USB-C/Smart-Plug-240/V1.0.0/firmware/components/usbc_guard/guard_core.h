#pragma once
// =====================================================================
//  USB-C Guard - protection logic, independent of ESPHome and ESP-IDF.
//  The same file is compiled into the firmware and into the simulation on the computer.
//  All hardware access goes through the interface "Hal".
//
//  Principle: the output is off as long as this logic does not switch it on. A reset, a crash or a missing 3.3 V supply
//  leave the driver pin without drive, and the pull-down R8 on the board keeps the switch open.
//
//  Status: compiled and simulated, not tested on real hardware.
// =====================================================================
#include <cmath>
#include <cstddef>
#include <cstdint>

namespace guard {

// ---- Registers of the INA237 (data sheet, register maps) ----
enum : uint8_t {
  REG_CONFIG = 0x00,
  REG_ADC_CONFIG = 0x01,
  REG_VSHUNT = 0x04,
  REG_VBUS = 0x05,
  REG_DIETEMP = 0x06,
  REG_DIAG_ALRT = 0x0B,
  REG_SOVL = 0x0C,
  REG_SUVL = 0x0D,
  REG_BOVL = 0x0E,
  REG_TEMP_LIMIT = 0x10,
  REG_MANUFACTURER_ID = 0x3E,
};
static const uint16_t MANUFACTURER_TI = 0x5449;
static const uint16_t CONFIG_VALUE = 0x0010;      // ADCRANGE = 1: +-40.96 mV, 1.25 uV per bit
static const uint16_t ADC_CONFIG_CHECK = 0xAAE8;  // continuous shunt only, 280 us, no averaging (switch-on check)
static const uint16_t DIAG_VALUE = 0x8000;        // ALATCH = 1 (alarm is stored), SLOWALERT = 0, APOL = 0
static const uint16_t DIAG_MASK = 0xB000;         // ALATCH, SLOWALERT, APOL; the lower bits are flags
static const uint16_t DIAG_TMPOL = 0x0080, DIAG_SHNTOL = 0x0040, DIAG_SHNTUL = 0x0020, DIAG_BUSOL = 0x0010;

// ---- Values that differ between the boards (set in the board file) ----
struct Line {  // connector temperature = sensor + k0 + (t_self + k1) * (i_factor * I)^2 + sensor error
  float k0, k1;
};
enum ChipMode : uint8_t {
  CHIP_OFF = 0,       // chip temperature is only displayed; NTC fault = output off
  CHIP_FALLBACK = 1,  // chip temperature replaces the NTC when the NTC is faulty
  CHIP_ALWAYS = 2,    // chip temperature watches the second connector all the time; one missing sensor = output off
};
struct Config {
  float divider;                // voltage divider of ADC_A / ADC_B
  float v_present;              // V, a side above this value carries voltage
  float v_dead;                 // V, a side below this value is without voltage
  float v_on_max;               // V, no switching on above this value
  float v_over_adc;             // V, slow overvoltage switch-off by the ADC
  float shunt_ohm;              // ohm, RS1
  float i_limit;                // A, switch-off after 1 s
  float i_trip;                 // A, switch-off in hardware (INA237 SOVL / SUVL)
  float v_trip;                 // V, switch-off in hardware (INA237 BOVL)
  float t_chip_trip;            // degree C, highest value of the switch-off in hardware (INA237 TEMP_LIMIT)
  float t_hw;                   // degree C, connector temperature behind the limit of the measuring chip
  float t_warn, t_off, t_back;  // degree C, estimated connector temperature
  float t_self;                 // K/A^2, self-heating of the plug contact above the pads
  float i_factor;               // covers the error of the current measurement
  float ntc_vref;               // V, supply of the NTC divider
  float ntc_error;              // K
  Line ntc_line1, ntc_line2;
  ChipMode chip_mode;
  float chip_error;             // K
  Line chip_line;               // also used for the limit of the measuring chip
  Line cold_line;               // plug from the chip temperature while the NTC is below its measuring range
  uint16_t adc_config;          // INA237 ADC_CONFIG in operation
  uint16_t on_check;            // ms, switch-on check with fast shunt conversion
  float drop_ohm;               // ohm between the two voltage dividers; 0 = no supervision of the voltage drop
};

// ---- Fixed times and limits, the same on all boards ----
static const uint32_t T_TICK = 100;                      // ms, measuring and checking interval
static const uint32_t T_OVERCURRENT = 1000;              // ms above i_limit
static const uint8_t N_OVERVOLTAGE = 3;                  // consecutive ADC values (300 ms)
static const uint32_t T_MIN_OFF = 1000;                  // ms, the soft start capacitor has to discharge
static const uint8_t N_ON_OK = 3;                        // consecutive checks before switching on
static const uint32_t T_ATTEMPT = 500;                   // ms on; an earlier loss of the supply counts as failed attempt
static const uint8_t N_INA_FAIL = 5;                     // consecutive failed readings (500 ms)
static const uint32_t T_VERIFY = 1000;                   // ms, reading back the limit registers
static const uint8_t N_NTC_BAD = 3;                      // consecutive readings outside the valid range
static const uint8_t N_NTC_GOOD = 100;                   // consecutive valid readings after a fault (10 s)
static const float NTC_OPEN = 2.45f, NTC_SHORT = 0.05f;  // V at the pin
static const float T_COLD = 15.0f, T_COLD_HYST = 2.0f;   // degree C chip: below, a high NTC voltage means "cold"
static const float T_CHIP_LOW = 40.0f;                   // degree C, lowest value of the limit of the measuring chip
static const float TAU_I2 = 2.0f;                        // s, averaging of I^2 for the temperature estimate
static const float I_LEAK = 0.05f;                       // A, current while the output is off
static const uint32_t T_LEAK = 1000;                     // ms
static const int32_t MAX_EVENTS = 3;                     // loop protection: more events lock the output
static const uint32_t T_EVENT_CLEAR = 60000;             // ms without event: counter back to zero
static const uint32_t T_LOCK = 600000;                   // ms without event: lock is released
static const uint32_t T_HINT = 5000;                     // ms, then the message asks for unplugging

enum class State : uint8_t { OFF = 0, ON = 1, WAITING = 2, FAULT = 3 };

enum Cause : uint8_t {  // stored in flash, do not renumber
  CAUSE_NONE = 0,
  CAUSE_OVERCURRENT = 1,
  CAUSE_SHORT_AB = 2,
  CAUSE_SHORT_BA = 3,
  CAUSE_OVERVOLTAGE_INA = 4,
  CAUSE_OVERVOLTAGE_HW = 5,
  CAUSE_OVERVOLTAGE_ADC = 6,
  CAUSE_CHIP_HOT = 7,
  CAUSE_UNKNOWN = 8,
  CAUSE_NO_OUTPUT = 9,
  CAUSE_VOLTAGE_DROP = 10,
};

struct Persist {       // stored in flash
  uint8_t wish = 0;    // the user wants the output on
  uint8_t cause = 0;   // stored fault, survives a restart without power loss
  uint8_t lock = 0;    // loop protection
  uint8_t attempt = 0; // set while the output is being switched on; still set after a start = the supply broke down
  int32_t events = 0;  // restarts + protection events
};

struct DropTable {  // ratio of the two dividers per 1 V step (5 ... 22 V), 0 = not calibrated
  float q[18] = {};
};

class Hal {
 public:
  virtual bool ina_read(uint8_t reg, uint16_t &value) = 0;
  virtual bool ina_write(uint8_t reg, uint16_t value) = 0;
  virtual void driver(bool on) = 0;   // DRV pin; switching on must have no effect if a trip was seen in between
  virtual bool trip_ready() = 0;      // interrupt on TRIP# is installed
  virtual bool trip_free() = 0;       // TRIP# is high
  virtual bool trip_flag() = 0;       // the interrupt has seen a falling edge
  virtual void trip_clear() = 0;
  virtual void wait_ms(uint32_t ms) = 0;
  virtual void save(const Persist &p) = 0;  // returns after the data are in flash
  virtual void save_drop(const DropTable &t) = 0;

 protected:
  ~Hal() = default;
};

struct Inputs {  // voltages at the ADC pins, NAN = no valid value within the last second
  float pin_a, pin_b, pin_ntc;
};

class Guard {
 public:
  void init(const Config &cfg, Hal *hal) {
    this->c_ = cfg;
    this->hal_ = hal;
  }
  // One call after every start. cold = the supply was missing (plugged in again, or hard reset of the source).
  void boot(uint32_t now, bool cold, const Persist &p, const DropTable &t);
  void fast(uint32_t now);                    // every pass of the main loop
  void tick(uint32_t now, const Inputs &in);  // every 100 ms
  void request(uint32_t now, bool on);        // operation by the user
  void release_lock();
  void set_update(uint32_t now, bool running);
  void shutdown();

  bool is_on() const { return this->on_; }
  bool wish() const { return this->p_.wish != 0; }
  bool locked() const { return this->p_.lock != 0; }
  bool armed() const { return this->armed_; }
  bool warning() const { return this->warn_; }
  bool leaking() const { return this->leak_; }
  bool ntc_bad() const { return this->ntc_bad_; }
  bool ntc_cold() const { return this->cold_; }
  uint16_t chip_limit() const { return this->tlim_; }
  bool drop_calibrated() const { return this->q_exact_; }
  uint8_t cause() const { return this->p_.cause; }
  int32_t events() const { return this->p_.events; }
  State state() const { return this->state_; }
  const char *message() const { return this->msg_; }
  const char *direction() const;
  float current() const { return this->i_; }        // A, positive = from side A (receptacle) to side B (plug)
  float voltage_a() const { return this->u_ina_; }  // V, INA237
  float voltage_a_adc() const { return this->ua_; }
  float voltage_b() const { return this->ub_; }
  float power() const { return this->u_ina_ * std::fabs(this->i_); }
  float t_ntc() const { return this->ntc_bad_ || this->cold_ ? NAN : this->t_ntc_; }
  float t_chip() const { return this->t_chip_; }
  float t_connector() const { return this->t_est_; }
  float led(uint32_t now) const;  // 0 ... 1, pattern of the status LED

  static uint16_t sovl(const Config &c);
  static uint16_t bovl(const Config &c);
  // Limit of the measuring chip for the squared current ir2 (including i_factor)
  static uint16_t temp_limit(const Config &c, float ir2);
  static float ntc_celsius(float pin, float vref);

 protected:
  void drive_off_(uint32_t now, bool store = true);  // store = false: the caller writes the flash
  void store_fault_(uint32_t now, uint8_t cause);
  void event_(uint32_t now);
  void trip_(uint32_t now);
  bool arm_();
  bool verify_(uint8_t reg, uint16_t expected, uint16_t mask, bool &read_error);
  void ina_lost_(uint32_t now, const char *why);
  void read_ina_(uint32_t now);
  void temperature_(uint32_t now, float pin);
  float estimate_(float ir2) const;
  void chip_limit_(uint32_t now);
  void attempt_over_();
  void drop_(uint32_t now);
  void check_on_state_(uint32_t now);
  void try_on_(uint32_t now);
  void set_(State s, const char *m) {
    this->state_ = s;
    this->msg_ = m;
  }
  void show_();

  Config c_{};
  Hal *hal_{nullptr};
  Persist p_{};
  DropTable table_{};

  State state_{State::OFF};
  const char *msg_{"starting"};
  const char *wait_{"waiting for the first measurements"};
  bool on_{false}, armed_{false}, first_arm_{true}, checking_{false}, update_{false};
  bool warn_{false}, hot_{false}, leak_{false}, ntc_bad_{false}, ntc_known_{false}, temp_ok_{false}, cold_{false};
  bool was_off_{false}, q_exact_{false}, q_pending_{true};
  bool over_{false}, leak_run_{false}, wait_run_{false}, arm_tried_{false}, drop_run_{false};
  uint8_t n_over_{0}, n_ok_{0}, n_ina_{0}, n_bad_{0}, n_adc_{0}, n_good_{0};
  float ua_{NAN}, ub_{NAN}, u_ina_{NAN}, i_{NAN}, t_chip_{NAN}, t_ntc_{NAN}, t_est_{NAN};
  float v_ntc_{NAN}, i2_{0}, i2_memo_{0}, chip_last_{NAN};
  uint16_t tlim_{0};
  float q_{1}, q_limit_{0.6f}, v_cal_{0}, v_stable_{0};
  uint32_t t_off_{0}, t_on_{0}, t_over_{0}, t_event_{0}, t_verify_{0}, t_arm_{0}, t_leak_{0}, t_wait_{0}, t_stable_{0},
      t_drop_{0};
};

}  // namespace guard
