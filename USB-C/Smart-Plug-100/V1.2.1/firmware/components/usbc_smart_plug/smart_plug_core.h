#pragma once
// =====================================================================
//  USB-C Smart Plug - protection logic, independent of ESPHome and ESP-IDF.
//  The same file is compiled into the firmware and into the simulation on the computer.
//  All hardware access goes through the interface "Hal".
//
//  Principle: the output is off as long as this logic does not switch it on. After plugging in, after a reset by the watchdog
//  and without the 3.3 V supply the driver pin has no drive, and the pull-down R8 on the board keeps the switch open. A crash
//  only restarts the processor, and the pin keeps its level until the restarted program sets it low at the very beginning,
//  after about half a second (estimate). Until then the limits in hardware apply.
//
//  Status: compiled and simulated, not tested on real hardware.
// =====================================================================
#include <cmath>
#include <cstddef>
#include <cstdint>

namespace smart_plug {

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
  // Boards with two digital sensors (TMP112) at the connectors and a fan. false: NTC and measuring chip as above
  bool two_sensors = false;
  float tmp_error = 0;          // K
  Line tmp_line{0, 0};
  float i_limit_no_fan = 0;     // A, replaces i_limit while no turning fan is known; 0 = board without a fan, i_limit applies
  // Boards for more than 20 V: limits that replace v_trip and v_over_adc while the setting "more than 20 V" is off; 0 = no such setting
  float v_trip_20 = 0;          // V
  float v_over_adc_20 = 0;      // V
};

// ---- Fixed times and limits, the same on all boards ----
static const uint32_t T_TICK = 100;                      // ms, measuring and checking interval
static const uint32_t T_OVERCURRENT = 1000;              // ms above i_limit
static const uint8_t N_OVERVOLTAGE = 3;                  // consecutive ADC values (300 ms)
static const uint32_t T_MIN_OFF = 1000;                  // ms, the soft start capacitor has to discharge
static const float V_ON_5V = 6.0f;                       // V, setting "only at 5 V": value of the Smart Plug 60 ECO, a 9 V source is never read below it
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
// Limits in hardware on boards with two TMP112 (ALERT of both sensors on TRIP#, and the INA237). They always count with the
// worst case for the heating of the contacts, also if contact_heating is lowered after a measurement.
static const float HW_SELF = 1.25f;                      // K/A^2
static const float TMP_ERROR_HOT = 1.0f;                 // K, TMP112 above 65 degree C
static const float TMP_HIGH_MAX = 72.0f, TMP_HIGH_MIN = 40.0f, TMP_HYST = 5.0f;  // degree C
static const float HW_AHEAD = 1.5f;                      // K, the firmware switches off before the hardware does
static const float FAN_I_LOW = 2.0f, FAN_I_FULL = 4.0f;  // A, fan starts / runs at full speed
static const float FAN_T_REST = 40.0f;                   // degree C, the fan may rest below; from FAN_T_LOW it runs in any case
static const float FAN_T_LOW = 45.0f, FAN_T_FULL = 58.0f; // degree C, the same for the estimated connector temperature
static const float FAN_MIN = 0.85f;                      // voltage for the search and for the first 0.5 s of a new try, as a part of 5 V
// Lowest voltage in normal operation: 4.78 V, at least 4.5 V with all tolerances. Many small fans are specified from 4.5 V.
static const float FAN_RUN = 0.955f;
// Duty for FAN_MIN: 4.23 V, at least 4.0 V with all tolerances.
static const float FAN_DUTY = 0.38f;
static const uint32_t FAN_TEST = 10000, FAN_RAMP = 6000; // ms, run after the start / time until the speed is judged
static const uint32_t FAN_LAST_TRY = 10000, FAN_PAUSE = 600000;  // ms, last try at full voltage / pause before the next one
inline bool fan_bad(float rpm) { return rpm < 500.0f || rpm > 15000.0f; }
static const float I_LEAK = 0.05f;                       // A, current while the output is off
static const uint32_t T_LEAK = 1000;                     // ms
// Repeated switch-off by the temperature rule: a load that is too high for the cooling would otherwise be switched on again after
// every cooling down, without an end. After the last of these switch-offs the output stays off until the user switches it on.
static const uint8_t MAX_HOT = 3;
static const uint32_t T_HOT_CLEAR = 7200000;             // ms without such a switch-off: counter back to zero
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
  CAUSE_SENSOR_HOT = 11,
  CAUSE_NO_FAN = 12,      // current above the limit that applies without a turning fan
  CAUSE_TOO_WARM = 13,    // repeated switch-off by the temperature rule
  CAUSE_ABOVE_20V = 14,   // more than 20 V without permission; stays stored until confirm_20v(), also without supply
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
  // TMP112 k: write the limits (degree C, ALERT is active from hi to lo) and read them back / only compare them.
  // 1 = correct, 0 = different, -1 = no answer
  virtual int tmp_limits(int k, float hi, float lo, bool write) = 0;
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
  float t1 = NAN, t2 = NAN;  // degree C, sensors at the receptacle J1 and at the plug J2
};

// Supply of the fan (enable pin of U9 and U6). The pull-up on the board switches it on as soon as the board gets its supply,
// before Wi-Fi starts. In normal operation it is never switched off: switching it on charges the output of U6 with up to
// 0.5 A from the 3.3 V converter, and together with a transmission of Wi-Fi this exceeds the limit of that converter.
// Only a fan that stands still at full voltage as well is switched off, so that a short circuit at J3 does not keep U6 in its
// thermal limit. The next try is made after a pause, only while the output is off, and it starts with the lowest voltage.
struct FanSupply {
  bool on{true}, full{false}, fault{false};
  uint32_t since{0}, limit{FAN_RAMP};
  void tick(uint32_t now, bool output_on, bool judged, bool bad) {
    if (this->on) {
      if (!judged)
        return;
      if (!bad) {
        this->fault = false;
        return;
      }
      if (now - this->since <= this->limit)
        return;
      this->since = now;
      if (!this->full) {  // some fans do not start at a reduced voltage: full voltage until the next start
        this->full = this->fault = true;
        this->limit = FAN_LAST_TRY;
      } else {
        this->fault = true;
        this->on = false;
      }
    } else if (!output_on && now - this->since >= FAN_PAUSE) {
      this->on = true;
      this->since = now;
      this->limit = FAN_RAMP;
    }
  }
  float level(uint32_t now, float wanted) const {  // 0 = off
    if (!this->on)
      return 0;
    if (this->since > 0 && this->limit == FAN_RAMP && now - this->since < 500)
      return FAN_MIN;
    return this->full || now < FAN_TEST ? 1.0f : wanted;
  }
};

enum FanMode : uint8_t { FAN_AUTO = 0, FAN_NONE = 1, FAN_FITTED = 2 };  // stored in flash, do not renumber
enum FanResult : uint8_t { FAN_UNKNOWN = 0, FAN_FOUND = 1, FAN_NOT_FOUND = 2 };  // stored in flash, do not renumber
enum class FanState : uint8_t { SEARCHING = 0, NONE = 1, RUNNING = 2, FAULT = 3, RESTING = 4 };

// Finds out whether a fan is fitted, and tells which current limit applies.
// Pulses alone are no proof: an open tachometer input can pick up mains hum, and 50 Hz look like 1500 rpm. A real fan gets slower
// when its voltage is lowered. The speed is therefore compared at full and at the lowest voltage, twice. Only then the fan is stored.
// While the output is on, the supply is never switched on (see FanSupply); a search then waits until the output is off.
// The result is stored. As long as there is no result, the output waits for the search (hold). Later starts do not wait: a known
// fan is used at once, and a board without a fan looks for a new one in the background.
// A known fan rests while it is not needed (output off, connectors cool), see SmartPlug::fan_needed. Before the output is switched on
// again it is started and its speed is measured; the output waits for that (wait). If it does not turn, the lower limit applies.
// After a start of the ESP32 the fan already runs, and the output does not wait: a power supply offers its voltages only for a
// few seconds.
class FanWatch {
 public:
  static constexpr uint32_t PHASE = 8000, SKIP = 3900;   // ms per voltage step / time in which the speed settles
  static constexpr uint32_t GRACE = 6000;                // ms, a fault has to last before the lower limit applies
  static constexpr uint32_t AFTER_RUN = 60000;           // ms, the fan runs on after it was needed the last time
  static constexpr uint32_t FULL_VALUE = 2100;           // ms, from here a speed value lies completely after the start of the fan
  static constexpr uint32_t BLIND_START = 3000;          // ms, start of a fan without a tachometer
  static constexpr uint8_t STEPS = 4, TRIES = 2;
  static constexpr float STEADY = 1.1f;                  // highest / lowest value within one step; random pulses are not steady
  static constexpr float SLOWER = 0.95f, SLOWEST = 0.5f; // expected ratio of the speeds: about 0.85 (assumed, not measured)

  void begin(uint8_t result, uint8_t mode, bool tach) {
    this->learned_ = result == FAN_FOUND;
    this->searched_ = result == FAN_NOT_FOUND;
    this->mode_ = mode <= FAN_FITTED ? mode : (uint8_t) FAN_AUTO;
    this->tach_ = tach;
    this->restart_();
  }
  // "No fan" also forgets a learned fan, so that "Automatic" searches again afterwards
  void set_mode(uint8_t mode) {
    if (mode > FAN_FITTED || mode == this->mode_)
      return;
    this->mode_ = mode;
    if (mode == FAN_NONE)
      this->learned_ = this->searched_ = false;
    this->restart_();
  }
  // judged: a new speed value is there (every 2 s). Returns true when the result has changed and has to be stored.
  // needed: see SmartPlug::fan_needed
  bool tick(uint32_t now, bool output_on, bool judged, float rpm, bool needed = true) {
    const bool bad = !(rpm >= 500.0f && rpm <= 15000.0f);
    if (needed || output_on)
      this->t_needed_ = now;
    const bool quiet = now - this->t_needed_ >= AFTER_RUN;
    if (this->expected()) {
      if (this->rest_) {
        if (!needed && !output_on)
          return false;
        this->rest_ = this->good_ = false;
        this->starting_ = this->on_ = true;
        const bool full = this->supply_.full;  // this fan does not start at a reduced voltage
        this->supply_ = FanSupply{};
        this->supply_.full = full;
        this->supply_.since = now;
        return false;
      }
      if (this->fresh_) {
        this->fresh_ = false;
        this->supply_ = FanSupply{};
        this->supply_.since = now;
        if (!this->on_ && output_on) {  // wait with the start until the output is off
          this->supply_.on = false;
          this->supply_.fault = true;
          this->supply_.since = now - FAN_PAUSE;
        }
      }
      this->supply_.tick(now, output_on, judged, bad);
      this->on_ = this->supply_.on;
      if (judged && this->on_ && now - this->supply_.since >= FULL_VALUE)
        this->good_ = !bad;
      if (!this->supply_.fault) {
        this->faulty_ = this->late_ = false;
      } else if (!this->faulty_) {
        this->faulty_ = true;
        this->t_fault_ = now;
      } else if (now - this->t_fault_ >= GRACE) {
        this->late_ = true;
      }
      if (this->good_ || this->late_)
        this->starting_ = false;
      if (quiet && this->good_ && this->on_ && !this->supply_.fault) {
        this->rest_ = true;
        this->on_ = false;
      }
      return false;
    }
    if (this->mode_ == FAN_NONE || !this->tach_ || this->done_) {
      // A fan without a tachometer cannot be watched: it runs, but the lower limit applies
      const bool run = this->mode_ != FAN_NONE && !this->tach_;
      if (!run || quiet) {
        this->on_ = this->starting_ = false;
      } else if (!this->on_ && !output_on) {
        this->on_ = this->starting_ = true;
        this->t_start_ = now;
      } else if (now - this->t_start_ >= BLIND_START) {
        this->starting_ = false;
      }
      return false;
    }
    if (!this->run_) {
      if (!this->on_ && output_on)
        return false;
      this->run_ = this->on_ = true;
      this->step_ = 0;
      this->clear_(now);
    }
    if (judged && now - this->t_phase_ > SKIP) {
      if (bad)
        return this->next_try_(now);
      this->sum_ += rpm;
      this->n_++;
      this->min_ = std::fmin(this->min_, rpm);
      this->max_ = std::fmax(this->max_, rpm);
    }
    if (now - this->t_phase_ < PHASE)
      return false;
    if (this->n_ < 2 || this->max_ > STEADY * this->min_)
      return this->next_try_(now);
    const float v = this->sum_ / this->n_;
    if (this->step_ > 0) {
      const float full = this->step_ % 2 ? this->last_ : v, low = this->step_ % 2 ? v : this->last_;
      if (!(low < SLOWER * full && low > SLOWEST * full))
        return this->next_try_(now);
    }
    this->last_ = v;
    this->clear_(now);
    if (++this->step_ < STEPS)
      return false;
    this->run_ = false;
    this->learned_ = true;
    this->supply_ = FanSupply{};
    this->supply_.since = now;
    this->fresh_ = false;
    return true;
  }
  float level(uint32_t now, float wanted) const {  // 0 = supply off
    if (!this->on_)
      return 0;
    if (this->expected())
      return this->supply_.level(now, wanted);
    if (this->starting_ && now - this->t_start_ < 500)
      return FAN_MIN;
    return this->run_ && this->step_ % 2 ? FAN_MIN : 1.0f;
  }
  bool expected() const { return this->tach_ && (this->mode_ == FAN_FITTED || (this->mode_ == FAN_AUTO && this->learned_)); }
  bool learned() const { return this->learned_; }
  uint8_t result() const { return this->learned_ ? FAN_FOUND : (this->searched_ ? FAN_NOT_FOUND : FAN_UNKNOWN); }
  // First search: the output waits. It ends after two tries at the latest (64 s).
  bool hold() const { return this->state() == FanState::SEARCHING && !this->searched_; }
  uint8_t mode() const { return this->mode_; }
  bool fault() const { return this->expected() && this->supply_.fault; }
  bool full_limit() const { return this->expected() && !this->late_ && !this->fresh_ && (this->on_ || this->rest_); }
  // The fan rests or has not reached its speed yet: the output is not switched on
  bool wait() const {
    if (this->expected())
      return this->rest_ || this->starting_;
    return !this->tach_ && this->mode_ != FAN_NONE && (!this->on_ || this->starting_);
  }
  bool supply_on() const { return this->on_; }
  FanState state() const {
    if (this->expected())
      return this->supply_.fault ? FanState::FAULT : (this->rest_ ? FanState::RESTING : FanState::RUNNING);
    return this->mode_ == FAN_NONE || this->done_ || !this->tach_ ? FanState::NONE : FanState::SEARCHING;
  }

 protected:
  void restart_() {
    this->run_ = this->done_ = this->faulty_ = this->late_ = false;
    this->rest_ = this->starting_ = this->good_ = false;
    this->fresh_ = true;
    this->tries_ = 0;
    this->supply_ = FanSupply{};
  }
  void clear_(uint32_t now) {
    this->t_phase_ = now;
    this->sum_ = 0;
    this->n_ = 0;
    this->min_ = 1e9f;
    this->max_ = 0;
  }
  bool next_try_(uint32_t now) {
    this->step_ = 0;
    this->clear_(now);
    if (++this->tries_ >= TRIES) {
      this->done_ = true;
      this->run_ = this->on_ = false;
      const bool first = !this->searched_;
      this->searched_ = true;
      return first;
    }
    return false;
  }
  FanSupply supply_;
  bool learned_{false}, searched_{false}, tach_{false}, run_{false}, done_{false}, fresh_{true}, faulty_{false}, late_{false};
  bool rest_{false}, starting_{false}, good_{false};  // good_: the last complete speed value was in order
  bool on_{true};  // the pull-up on the board switches the supply on before the firmware runs
  uint8_t mode_{FAN_AUTO}, step_{0}, tries_{0}, n_{0};
  float sum_{0}, last_{0}, min_{1e9f}, max_{0};
  uint32_t t_phase_{0}, t_fault_{0}, t_needed_{0}, t_start_{0};
};

class SmartPlug {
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
  void set_fan_ok(bool ok) { this->fan_ok_ = ok; }  // a turning fan is known: i_limit applies, otherwise i_limit_no_fan
  void set_fan_wait(bool wait) { this->fan_wait_ = wait; }  // the fan rests or starts: the output is not switched on
  // The fan may rest while the output is off and is not about to be switched on, and while the connectors are cool.
  // Without a temperature value and with a defective switch it runs.
  bool fan_needed() const { return this->on_ || this->ask_fan_ || this->fan_warm_ || this->leak_ || this->leak_run_; }
  // Setting: switch on only while the source supplies 5 V. A higher limit than the one of the board is not possible.
  // On until the stored setting is known: without it a high voltage could be switched on right after a start.
  void set_only_5v(bool only) { this->only_5v_ = only; }
  float v_on_max() const { return this->only_5v_ ? std::fmin(this->c_.v_on_max, V_ON_5V) : this->c_.v_on_max; }
  // Setting: more than 20 V permitted. Off until the stored setting is known. Without effect on boards without this limit.
  void set_allow_high(uint32_t now, bool allow);
  bool limited_20v() const { return this->c_.v_trip_20 > 0 && !this->allow_high_; }
  float v_trip() const { return this->limited_20v() ? this->c_.v_trip_20 : this->c_.v_trip; }
  float v_over_adc() const { return this->limited_20v() ? this->c_.v_over_adc_20 : this->c_.v_over_adc; }
  // The only way to release a stored CAUSE_ABOVE_20V. The output stays off until it is switched on again.
  void confirm_20v();
  void set_hold(bool hold) { this->hold_ = hold; }  // first search for the fan: the output is not switched on
  bool low_limit() const { return this->c_.i_limit_no_fan > 0 && !this->fan_ok_; }
  float limit() const { return this->c_.i_limit_no_fan > 0 && !this->fan_ok_ ? this->c_.i_limit_no_fan : this->c_.i_limit; }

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
  float t_sensor(int k) const { return this->t_s_[k]; }
  float fan() const { return this->fan_; }  // FAN_RUN ... 1; without a temperature value 1
  float led(uint32_t now) const;  // 0 ... 1, pattern of the status LED

  static uint16_t sovl(const Config &c);
  static uint16_t bovl(float volt);
  // Limit of the measuring chip for the squared current ir2 (including i_factor)
  static uint16_t temp_limit(const Config &c, float ir2);
  static float tmp_high(const Config &c, float ir2);  // limit of the sensors at the connectors
  float tmp_limit() const { return this->tmp_high_; }
  static float ntc_celsius(float pin, float vref);

 protected:
  void drive_off_(uint32_t now, bool store = true);  // store = false: the caller writes the flash
  void store_fault_(uint32_t now, uint8_t cause);
  uint8_t cause_of_(uint16_t diag) const;
  void event_(uint32_t now);
  void trip_(uint32_t now);
  bool arm_();
  bool verify_(uint8_t reg, uint16_t expected, uint16_t mask, bool &read_error);
  void ina_lost_(uint32_t now, const char *why);
  void read_ina_(uint32_t now);
  void temperature_(uint32_t now, const Inputs &in);
  void ntc_(float pin);
  void two_sensors_(const Inputs &in);
  void fan_control_();
  float estimate_(float ir2) const;
  float rule_(float ir2) const;
  int set_tmp_(float hi, bool write);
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
  bool fan_ok_{false}, hold_{false}, fan_wait_{false}, ask_fan_{false}, fan_warm_{true}, only_5v_{true}, allow_high_{false};
  uint8_t n_hot_{0};
  uint32_t t_hot_{0};
  bool over_{false}, leak_run_{false}, wait_run_{false}, arm_tried_{false}, drop_run_{false};
  uint8_t n_over_{0}, n_ok_{0}, n_ina_{0}, n_bad_{0}, n_adc_{0}, n_good_{0};
  float ua_{NAN}, ub_{NAN}, u_ina_{NAN}, i_{NAN}, t_chip_{NAN}, t_ntc_{NAN}, t_est_{NAN};
  float v_ntc_{NAN}, i2_{0}, i2_memo_{0}, chip_last_{NAN};
  uint16_t tlim_{0};
  float t_s_[2]{NAN, NAN}, fan_{1}, t_raw_{NAN}, tmp_high_{0};
  uint8_t n_miss_[2]{0, 0};
  float q_{1}, q_limit_{0.6f}, v_cal_{0}, v_stable_{0};
  uint32_t t_off_{0}, t_on_{0}, t_over_{0}, t_event_{0}, t_verify_{0}, t_arm_{0}, t_leak_{0}, t_wait_{0}, t_stable_{0},
      t_drop_{0};
};

}  // namespace smart_plug
