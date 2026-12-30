#include "smart_plug_core.h"

namespace smart_plug {

// ---------------------------------------------------------------------
//  Register values and conversions
// ---------------------------------------------------------------------
uint16_t SmartPlug::sovl(const Config &c) { return (uint16_t) std::lround(c.i_trip * c.shunt_ohm / 1.25e-6f); }
uint16_t SmartPlug::bovl(float volt) { return (uint16_t) std::lround(volt / 3.125e-3f); }
// The connector must not get hotter than t_hw. The chip measures a colder place, and the difference grows with the square
// of the current, so the limit falls with the current. Rounded down to whole degrees.
uint16_t SmartPlug::temp_limit(const Config &c, float ir2) {
  const float self = c.two_sensors ? HW_SELF : c.t_self;
  float t = c.t_hw - c.chip_error - c.chip_line.k0 - (self + c.chip_line.k1) * ir2;
  t = std::floor(std::fmax(T_CHIP_LOW, std::fmin(c.t_chip_trip, t)));
  return (uint16_t) (std::lround(t / 0.125f) << 4);
}

// Limit of the two sensors at the connectors. ALERT pulls TRIP# low without the firmware.
float SmartPlug::tmp_high(const Config &c, float ir2) {
  const float t = c.t_hw - TMP_ERROR_HOT - c.tmp_line.k0 - (HW_SELF + c.tmp_line.k1) * ir2;
  return std::floor(std::fmax(TMP_HIGH_MIN, std::fmin(TMP_HIGH_MAX, t)));
}

int SmartPlug::set_tmp_(float hi, bool write) {
  const int a = this->hal_->tmp_limits(0, hi, hi - TMP_HYST, write);
  const int b = a == 1 ? this->hal_->tmp_limits(1, hi, hi - TMP_HYST, write) : a;
  return b;
}

// NTC NCP15XH103F03RC (10 kohm at 25 degree C, B 3380) to GND, 10 kohm to the 3.3 V supply
float SmartPlug::ntc_celsius(float pin, float vref) {
  if (!(pin > 0.0f) || pin >= vref)
    return NAN;
  return 1.0f / (1.0f / 298.15f + std::log(pin / (vref - pin)) / 3380.0f) - 273.15f;
}

// ---------------------------------------------------------------------
//  Start, operation, update
// ---------------------------------------------------------------------
void SmartPlug::boot(uint32_t now, bool cold, const Persist &p, const DropTable &t) {
  this->p_ = p;
  this->table_ = t;
  this->t_event_ = now;
  // Plugging in again releases a stored fault. A restart without power loss (watchdog, crash, update) does not.
  // CAUSE_ABOVE_20V is only released by confirm_20v(). It blocks the output, so plugging in again is no event for the loop protection.
  const bool above = p.cause == CAUSE_ABOVE_20V;
  const bool fault_before = p.cause != CAUSE_NONE && !(above && cold);
  if (cold && !above)
    this->p_.cause = CAUSE_NONE;
  this->hal_->driver(false);
  // Plugging in alone is no event. Counted are a restart without power loss, a start after a stored fault and a start after
  // an attempt that broke down the supply. The second case ends the loop of an EPR source (overvoltage, hard reset,
  // switching on at 5 V, overvoltage ...), the third one the loop of a short circuit at a source that limits its current
  // below the limit of the INA237: the ESP32 loses its supply before anything can be stored.
  const bool attempt = p.attempt != 0;
  this->p_.attempt = 0;
  if (!cold || fault_before || attempt) {
    this->event_(now);
    this->hal_->save(this->p_);
  }
  this->show_();
}

void SmartPlug::request(uint32_t now, bool on) {
  if (on) {
    // Store the wish before switching: if the switching causes a hard reset of the source, the wish is known afterwards.
    this->n_hot_ = 0;
    const bool above = this->p_.cause == CAUSE_ABOVE_20V;  // not released by switching on
    if (!above && (!this->p_.wish || this->p_.cause != CAUSE_NONE)) {
      this->p_.wish = 1;
      this->p_.cause = CAUSE_NONE;
      this->hal_->save(this->p_);
    }
  } else {
    this->drive_off_(now);  // always and at once
    this->i2_memo_ = 0;     // forget the current of the last temperature switch-off
    if (this->p_.wish) {
      this->p_.wish = 0;
      this->hal_->save(this->p_);
    }
  }
  this->n_ok_ = 0;
  this->show_();
}

void SmartPlug::release_lock() {
  this->p_.lock = 0;
  this->p_.events = 0;
  if (this->p_.cause != CAUSE_ABOVE_20V)
    this->p_.cause = CAUSE_NONE;
  this->hal_->save(this->p_);
  this->show_();
}

void SmartPlug::confirm_20v() {
  if (this->p_.cause != CAUSE_ABOVE_20V)
    return;
  this->p_.cause = CAUSE_NONE;
  this->p_.wish = 0;
  this->hal_->save(this->p_);
  this->show_();
}

// The limit in the INA237 is changed at once, also while the output is on. If this fails, the output is switched off.
void SmartPlug::set_allow_high(uint32_t now, bool allow) {
  if (allow == this->allow_high_)
    return;
  this->allow_high_ = allow;
  if (this->c_.v_trip_20 <= 0 || !this->armed_)
    return;  // the set-up writes the limit
  bool err = false;
  const uint16_t v = bovl(this->v_trip());
  if (!this->hal_->ina_write(REG_BOVL, v) || !this->verify_(REG_BOVL, v, 0xFFFF, err))
    this->ina_lost_(now, "INA237 cannot be set up");
}

// During an OTA update the main loop stands still for some time and the checks of this file do not run.
// The output is therefore off during the update.
void SmartPlug::set_update(uint32_t now, bool running) {
  if (running)
    this->drive_off_(now);
  this->update_ = running;
  this->n_ok_ = 0;
  this->show_();
}

void SmartPlug::shutdown() {
  this->hal_->driver(false);
  this->on_ = false;
  this->update_ = true;  // no switching on until the restart
}

// ---------------------------------------------------------------------
//  Switching off, faults, loop protection
// ---------------------------------------------------------------------
void SmartPlug::drive_off_(uint32_t now, bool store) {
  this->hal_->driver(false);
  if (this->on_) {
    this->t_off_ = now;
    this->was_off_ = true;
    if (this->checking_)
      this->armed_ = false;  // write the operating configuration again
  }
  this->on_ = false;
  this->checking_ = false;
  if (store)
    this->attempt_over_();
  this->over_ = false;
  this->drop_run_ = false;
  this->n_over_ = 0;
  this->n_adc_ = 0;
  this->n_ok_ = 0;
}

void SmartPlug::attempt_over_() {
  if (this->p_.attempt) {
    this->p_.attempt = 0;
    this->hal_->save(this->p_);
  }
}

void SmartPlug::event_(uint32_t now) {
  this->p_.events++;
  this->t_event_ = now;
  if (this->p_.events > MAX_EVENTS)
    this->p_.lock = 1;
}

void SmartPlug::store_fault_(uint32_t now, uint8_t cause) {
  this->drive_off_(now, false);
  this->p_.attempt = 0;
  this->p_.cause = cause;
  this->event_(now);
  this->hal_->save(this->p_);
  this->show_();
}

uint8_t SmartPlug::cause_of_(uint16_t diag) const {
  if (diag & DIAG_SHNTOL)
    return CAUSE_SHORT_AB;
  if (diag & DIAG_SHNTUL)
    return CAUSE_SHORT_BA;
  if (diag & DIAG_BUSOL)
    return this->limited_20v() ? CAUSE_ABOVE_20V : CAUSE_OVERVOLTAGE_INA;
  if (diag & DIAG_TMPOL)
    return CAUSE_CHIP_HOT;
  return CAUSE_NONE;
}

// TRIP# was low: the hardware has opened the switch. DRV goes low first, the alarm register is read afterwards, because
// reading it releases the stored alarm.
void SmartPlug::trip_(uint32_t now) {
  this->drive_off_(now, false);  // no flash write before the cause is known: the supply may be breaking down
  uint16_t d = 0;
  uint8_t cause = CAUSE_UNKNOWN;
  if (this->hal_->ina_read(REG_DIAG_ALRT, d)) {
    cause = this->cause_of_(d);
    if (cause == CAUSE_NONE)
      cause = this->c_.two_sensors && this->t_raw_ >= this->tmp_high_ - HW_AHEAD
                  ? CAUSE_SENSOR_HOT        // no flag in the INA237: a sensor at a connector has pulled the line
                  : CAUSE_OVERVOLTAGE_HW;  // or the comparator U5; both do not store the alarm
  }
  this->store_fault_(now, cause);
}

void SmartPlug::fast(uint32_t now) {
  if (this->on_ && (this->hal_->trip_flag() || !this->hal_->trip_free()))
    this->trip_(now);
}

// ---------------------------------------------------------------------
//  INA237
// ---------------------------------------------------------------------
bool SmartPlug::verify_(uint8_t reg, uint16_t expected, uint16_t mask, bool &read_error) {
  uint16_t v = 0;
  if (!this->hal_->ina_read(reg, v)) {
    read_error = true;
    return false;
  }
  return (v & mask) == (expected & mask);
}

// Only called while DRV is low: reading DIAG_ALRT releases the stored alarm.
bool SmartPlug::arm_() {
  Hal &h = *this->hal_;
  uint16_t d = 0;
  if (!h.ina_read(REG_DIAG_ALRT, d))
    return false;
  // First contact after a restart: if ALATCH is still set, the INA237 was not without supply, and a set flag belongs to
  // a switch-off before the restart that could not be stored any more.
  if (this->first_arm_ && (d & DIAG_VALUE) && this->p_.wish && this->p_.cause == CAUSE_NONE) {
    this->p_.cause = this->cause_of_(d);
    if (this->p_.cause != CAUSE_NONE)
      h.save(this->p_);
  }
  this->first_arm_ = false;
  this->tlim_ = temp_limit(this->c_, 0);
  const uint16_t so = sovl(this->c_), su = (uint16_t) (0 - so);
  const struct {
    uint8_t reg;
    uint16_t value;
  } set[] = {{REG_CONFIG, CONFIG_VALUE}, {REG_ADC_CONFIG, this->c_.adc_config},    {REG_SOVL, so},
             {REG_SUVL, su},             {REG_BOVL, bovl(this->v_trip())},         {REG_TEMP_LIMIT, this->tlim_},
             {REG_DIAG_ALRT, DIAG_VALUE}};
  for (const auto &s : set) {
    if (!h.ina_write(s.reg, s.value))
      return false;
  }
  if (this->c_.two_sensors) {
    this->tmp_high_ = tmp_high(this->c_, 0);
    if (this->set_tmp_(this->tmp_high_, true) != 1)
      return false;
  }
  bool err = false;
  if (!this->verify_(REG_MANUFACTURER_ID, MANUFACTURER_TI, 0xFFFF, err))
    return false;
  for (const auto &s : set) {
    if (!this->verify_(s.reg, s.value, s.reg == REG_DIAG_ALRT ? DIAG_MASK : (uint16_t) 0xFFFF, err))
      return false;
  }
  return true;
}

// The hardware switch-off is no longer proven: output off, set up again. Counts for the loop protection, but is no stored
// fault. After a successful set-up the wish of the user switches the output on again.
void SmartPlug::ina_lost_(uint32_t now, const char *why) {
  if (this->on_) {
    this->drive_off_(now);
    this->event_(now);
    this->hal_->save(this->p_);
  }
  this->armed_ = false;
  this->n_ina_ = 0;
  this->wait_ = why;
}

void SmartPlug::read_ina_(uint32_t now) {
  Hal &h = *this->hal_;
  if (!this->armed_ && !this->on_ && (!this->arm_tried_ || now - this->t_arm_ >= T_VERIFY)) {
    this->arm_tried_ = true;
    this->t_arm_ = now;
    this->t_verify_ = now;
    this->armed_ = this->arm_();
  }
  uint16_t s = 0, b = 0, t = 0;
  bool ok = h.ina_read(REG_VSHUNT, s);
  if (ok && !this->checking_)  // in the switch-on check the INA237 converts only the shunt voltage
    ok = h.ina_read(REG_VBUS, b) && h.ina_read(REG_DIETEMP, t);
  if (ok) {
    if (!this->checking_)
      this->chip_last_ = (float) ((int16_t) t >> 4) * 0.125f;
    this->i_ = (float) (int16_t) s * 1.25e-6f / this->c_.shunt_ohm;
    if (!this->checking_) {
      this->u_ina_ = (float) (int16_t) b * 3.125e-3f;
      this->t_chip_ = (float) ((int16_t) t >> 4) * 0.125f;
    }
  } else {
    this->i_ = NAN;
    this->u_ina_ = NAN;
    this->t_chip_ = NAN;
  }
  // Read back the limit registers every second. DIAG_ALRT is left out, because reading it releases the stored alarm.
  // A reset of the INA237 sets all registers back at the same time and is seen in the others.
  bool wrong = false;
  if (ok && this->armed_ && now - this->t_verify_ >= T_VERIFY) {
    this->t_verify_ = now;
    const uint16_t so = sovl(this->c_);
    bool err = false;
    const bool same =
        this->verify_(REG_CONFIG, CONFIG_VALUE, 0xFFFF, err) &&
        this->verify_(REG_ADC_CONFIG, this->checking_ ? ADC_CONFIG_CHECK : this->c_.adc_config, 0xFFFF, err) &&
        this->verify_(REG_SOVL, so, 0xFFFF, err) && this->verify_(REG_SUVL, (uint16_t) (0 - so), 0xFFFF, err) &&
        this->verify_(REG_BOVL, bovl(this->v_trip()), 0xFFFF, err) &&
        this->verify_(REG_TEMP_LIMIT, this->tlim_, 0xFFFF, err) &&
        (!this->c_.two_sensors || this->ntc_bad_ || [&] {
          const int r = this->set_tmp_(this->tmp_high_, false);
          err |= r < 0;
          return r == 1;
        }());
    if (err) {
      ok = false;
      this->t_verify_ = now - T_VERIFY;  // repeat with the next tick
    } else {
      wrong = !same;
    }
  }
  if (ok) {
    this->n_ina_ = 0;
  } else if (this->n_ina_ < 255) {
    this->n_ina_++;
  }
  if (wrong || (this->armed_ && this->n_ina_ >= N_INA_FAIL))
    this->ina_lost_(now, "measuring chip or sensor does not answer or has lost its settings, setting it up again");
}

// ---------------------------------------------------------------------
//  Temperature
// ---------------------------------------------------------------------
float SmartPlug::estimate_(float ir2) const {
  const Config &c = this->c_;
  float t = NAN;
  auto line = [&](float sensor, const Line &l, float error) {
    const float v = sensor + l.k0 + (c.t_self + l.k1) * ir2 + error;
    if (std::isnan(t) || v > t)
      t = v;
  };
  if (c.two_sensors) {
    // Both sensors are needed. A missing one gives no estimate; temp_ok_ switches off.
    if (!std::isnan(this->t_s_[0]) && !std::isnan(this->t_s_[1]))
      line(std::fmax(this->t_s_[0], this->t_s_[1]), c.tmp_line, c.tmp_error);
    return t;
  }
  if (this->cold_) {
    if (!std::isnan(this->t_chip_))
      line(this->t_chip_, c.cold_line, c.chip_error);
  } else if (!this->ntc_bad_) {
    line(this->t_ntc_, c.ntc_line1, c.ntc_error);
    line(this->t_ntc_, c.ntc_line2, c.ntc_error);
  }
  if (!std::isnan(this->t_chip_) &&
      (c.chip_mode == CHIP_ALWAYS || (c.chip_mode == CHIP_FALLBACK && this->ntc_bad_)))
    line(this->t_chip_, c.chip_line, c.chip_error);
  return t;
}

// Value for switching off: the estimate, and on boards with two sensors also the distance to the limit in hardware. The
// firmware switches off a little earlier than the hardware, because the output then returns by itself.
float SmartPlug::rule_(float ir2) const {
  const Config &c = this->c_;
  const float t = this->estimate_(ir2);
  if (!c.two_sensors || std::isnan(t))
    return t;
  const float s = std::fmax(this->t_s_[0], this->t_s_[1]) + c.tmp_line.k0 + (HW_SELF + c.tmp_line.k1) * ir2;
  return std::fmax(t, s - (c.t_hw - TMP_ERROR_HOT - HW_AHEAD) + c.t_off);
}

// Two digital sensors: three missing or impossible values in a row are a fault, it ends after 10 s with valid values.
void SmartPlug::two_sensors_(const Inputs &in) {
  const float v[2] = {in.t1, in.t2};
  bool good = true;
  this->t_raw_ = std::fmax(in.t1, in.t2);
  for (int k = 0; k < 2; k++) {
    if (std::isnan(v[k]) || v[k] < -40.0f || v[k] > 125.0f) {
      good = false;
      if (this->n_miss_[k] < N_NTC_BAD)
        this->n_miss_[k]++;
      if (this->n_miss_[k] >= N_NTC_BAD) {
        this->t_s_[k] = NAN;
        this->ntc_bad_ = true;
        this->ntc_known_ = true;
      }
    } else {
      this->n_miss_[k] = 0;
      this->t_s_[k] = std::isnan(this->t_s_[k]) ? v[k] : this->t_s_[k] + 0.1f * (v[k] - this->t_s_[k]);  // about 1 s
    }
  }
  if (!good) {
    this->n_good_ = 0;
    return;
  }
  this->t_ntc_ = this->t_s_[1];
  this->ntc_known_ = true;
  if (this->ntc_bad_ && ++this->n_good_ >= N_NTC_GOOD)
    this->ntc_bad_ = false;
}

// Speed of the fan from the current and from the estimated connector temperature, the higher value counts. The protection
// does not rely on the fan: if it stands still, the connectors get warmer and the temperature rule switches off.
void SmartPlug::fan_control_() {
  if (!(this->t_est_ < FAN_T_LOW))  // also without a value
    this->fan_warm_ = true;
  else if (this->t_est_ < FAN_T_REST)
    this->fan_warm_ = false;
  if (std::isnan(this->t_est_)) {
    this->fan_ = 1.0f;
    return;
  }
  const float ir = std::sqrt(this->i2_);
  float x = std::fmax((ir - FAN_I_LOW) / (FAN_I_FULL - FAN_I_LOW), (this->t_est_ - FAN_T_LOW) / (FAN_T_FULL - FAN_T_LOW));
  if (this->hot_)
    x = 1.0f;
  // The fan always runs at least at its lowest speed, see FanSupply.
  this->fan_ = FAN_RUN + (1.0f - FAN_RUN) * std::fmin(1.0f, std::fmax(0.0f, x));
}

void SmartPlug::ntc_(float pin) {
  const Config &c = this->c_;
  // NTC: a single bad value is skipped, three in a row are a fault. A fault ends after 10 s with valid values.
  // Below about 0 degree C the voltage of the NTC leaves the range of the ADC (2.44 V at 0, 2.70 V at -10 degree C) and
  // cannot be told from an open sensor. As long as the measuring chip is cold as well, its temperature takes over with the
  // least favourable line for the plug. This is safe in both cases. An open sensor is reported as soon as the chip is
  // warmer than T_COLD; the chip is at most 10.5 K warmer than the NTC (thermal model).
  this->cold_ = pin > NTC_OPEN && this->chip_last_ < T_COLD + (this->cold_ ? T_COLD_HYST : 0.0f);
  if (this->cold_) {
    this->n_bad_ = 0;
    this->v_ntc_ = NAN;
    this->ntc_known_ = true;
    if (this->ntc_bad_ && ++this->n_good_ >= N_NTC_GOOD)
      this->ntc_bad_ = false;
  } else if (std::isnan(pin) || pin > NTC_OPEN || pin < NTC_SHORT) {
    this->n_good_ = 0;
    if (this->n_bad_ < N_NTC_BAD)
      this->n_bad_++;
    if (this->n_bad_ >= N_NTC_BAD) {
      this->ntc_bad_ = true;
      this->ntc_known_ = true;
      this->v_ntc_ = NAN;
    }
  } else {
    this->n_bad_ = 0;
    this->v_ntc_ = std::isnan(this->v_ntc_) ? pin : this->v_ntc_ + 0.1f * (pin - this->v_ntc_);  // about 1 s
    this->t_ntc_ = ntc_celsius(this->v_ntc_, c.ntc_vref);
    if (this->ntc_bad_ && ++this->n_good_ >= N_NTC_GOOD)
      this->ntc_bad_ = false;
    this->ntc_known_ = true;
  }
}

void SmartPlug::temperature_(uint32_t now, const Inputs &in) {
  const Config &c = this->c_;
  if (c.two_sensors) {
    this->two_sensors_(in);
  } else {
    this->ntc_(in.pin_ntc);
  }
  // Square of the current, averaged over about 2 s. The plug contact heats up much more slowly. Without the average a
  // single inrush peak would look like an overtemperature. Without a current value the limit current is used.
  const float ilim = c.i_limit * c.i_factor;
  float ir = 0;
  if (this->on_)
    ir = std::isnan(this->i_) ? ilim : std::fabs(this->i_) * c.i_factor;
  this->i2_ += (ir * ir - this->i2_) * (T_TICK / 1000.0f / TAU_I2);

  const bool chip_needed = c.chip_mode == CHIP_ALWAYS || (c.chip_mode == CHIP_FALLBACK && this->ntc_bad_) || this->cold_;
  // A short gap of the INA237 (below 500 ms) is no sensor fault; a longer one is handled by ina_lost_().
  const bool chip_ok = !std::isnan(this->t_chip_) || this->armed_;
  this->temp_ok_ = this->ntc_known_ && (!this->ntc_bad_ || c.chip_mode == CHIP_FALLBACK) && (!chip_needed || chip_ok);

  this->t_est_ = this->ntc_known_ ? this->estimate_(this->i2_) : NAN;
  const float t = this->t_est_;
  if (std::isnan(t))
    return;  // no value: try_on_() does not switch on, check_on_state_() switches off by temp_ok_
  const float r = this->rule_(this->i2_);
  if (r >= c.t_off && !this->hot_) {
    this->hot_ = true;
    this->i2_memo_ = std::fmin(this->i2_, ilim * ilim);
    const bool was_on = this->on_;
    this->drive_off_(now);
    if (was_on) {  // a hot room without a load is no repeated switch-off
      this->n_hot_ = this->n_hot_ > 0 && now - this->t_hot_ < T_HOT_CLEAR ? this->n_hot_ + 1 : 1;
      this->t_hot_ = now;
      if (this->n_hot_ >= MAX_HOT) {
        this->n_hot_ = 0;
        this->p_.cause = CAUSE_TOO_WARM;
        this->hal_->save(this->p_);
      }
    }
  } else if (this->hot_ && r < c.t_back && this->rule_(this->i2_memo_) < c.t_back) {
    // Estimate with the current at the switch-off: without load the estimate alone would be low at once.
    this->hot_ = false;
    this->i2_memo_ = 0;
  }
  if (t >= c.t_warn) {
    this->warn_ = true;
  } else if (!this->hot_ && t < c.t_back) {
    this->warn_ = false;
  }
}

// Limit of the measuring chip in hardware (TEMP_LIMIT): second line if the rule above fails. It follows the averaged current
// and always stays above the temperature at which the rule switches off, so it does not trip first.
void SmartPlug::chip_limit_(uint32_t now) {
  if (!this->armed_)
    return;
  const uint16_t v = temp_limit(this->c_, this->on_ ? this->i2_ : 0.0f);
  // Lower at once, raise only by 2 K or more
  if (v < this->tlim_ || v >= this->tlim_ + (16 << 4)) {
    // After a failed write the next tick tries again; a lasting failure is found by the readings.
    if (this->hal_->ina_write(REG_TEMP_LIMIT, v))
      this->tlim_ = v;
    this->t_verify_ = now;
  }
  // The limits of the sensors at the connectors follow the current in the same way.
  if (this->c_.two_sensors && !this->ntc_bad_) {
    const float h = tmp_high(this->c_, this->on_ ? this->i2_ : 0.0f);
    if ((h < this->tmp_high_ || h >= this->tmp_high_ + 2.0f) && this->set_tmp_(h, true) == 1)
      this->tmp_high_ = h;
  }
}

// ---------------------------------------------------------------------
//  Voltage drop over the switch (ECO): detects MOSFETs that are only partly on
// ---------------------------------------------------------------------
void SmartPlug::drop_(uint32_t now) {
  const float r = this->c_.drop_ohm;
  if (r <= 0 || this->checking_ || std::isnan(this->i_) || std::isnan(this->ua_) || std::isnan(this->ub_) ||
      std::isnan(this->u_ina_))
    return;
  const float u = this->u_ina_;
  int k = (int) std::lround(u) - 5;
  k = k < 0 ? 0 : (k > 17 ? 17 : k);
  if (std::fabs(u - this->v_cal_) > 0.3f) {  // the voltage has changed: value of the table until the next calibration
    this->v_cal_ = u;
    this->q_pending_ = true;
    // The neighbouring steps count as well: if side B is the source, a voltage drop in the switch lowers the value of side A.
    const float *tab = this->table_.q;
    const float next = tab[k] > 0 ? tab[k] : (k < 17 && tab[k + 1] > 0) ? tab[k + 1] : (k > 0 ? tab[k - 1] : 0.0f);
    if (next > 0) {
      this->q_ = next;
      this->q_limit_ = 0.35f;
      this->q_exact_ = true;
    } else if (this->table_.q[0] > 0) {
      this->q_ = this->table_.q[0];
      this->q_limit_ = 0.6f;
      this->q_exact_ = false;
    } else {  // never calibrated: 4 % for the tolerance of the four resistors
      this->q_ = 1;
      this->q_limit_ = 0.6f + 0.04f * u;
      this->q_exact_ = false;
    }
  }
  if (std::fabs(u - this->v_stable_) > 0.1f) {
    this->v_stable_ = u;
    this->t_stable_ = now;
  }
  if (this->q_pending_ && now - this->t_stable_ >= 200 && std::fabs(this->i_) < 0.3f) {
    const float q = this->ub_ / (this->ua_ - this->i_ * r);
    if (q > 0.95f && q < 1.05f) {  // outside: more than the tolerance of the dividers, no calibration
      this->q_ = q;
      this->q_limit_ = 0.35f;
      this->q_exact_ = true;
      this->q_pending_ = false;
      if (std::fabs(q - this->table_.q[k]) > 0.002f) {
        this->table_.q[k] = q;
        this->hal_->save_drop(this->table_);
      }
    }
  }
  const float drop = std::fabs(this->ua_ - this->ub_ / this->q_ - this->i_ * r);  // both current directions
  if (drop > this->q_limit_) {
    if (!this->drop_run_) {
      this->drop_run_ = true;
      this->t_drop_ = now;
    } else if (now - this->t_drop_ > 1000) {
      this->store_fault_(now, CAUSE_VOLTAGE_DROP);
    }
  } else {
    this->drop_run_ = false;
  }
}

// ---------------------------------------------------------------------
//  100 ms
// ---------------------------------------------------------------------
void SmartPlug::check_on_state_(uint32_t now) {
  const Config &c = this->c_;
  if (!this->temp_ok_) {
    this->drive_off_(now);
    return;
  }
  // Overcurrent: longer than 1 s above the limit
  if (!std::isnan(this->i_)) {
    if (std::fabs(this->i_) <= this->limit()) {
      this->over_ = false;
    } else if (!this->over_) {
      this->over_ = true;
      this->t_over_ = now;
    } else if (now - this->t_over_ > T_OVERCURRENT) {
      this->store_fault_(now, std::fabs(this->i_) <= c.i_limit ? CAUSE_NO_FAN : CAUSE_OVERCURRENT);
      return;
    }
  }
  // Overvoltage, slow path. The fast paths are the comparator U5 and the limit BOVL of the INA237.
  if (this->ua_ > this->v_over_adc() || this->ub_ > this->v_over_adc()) {
    if (++this->n_over_ >= N_OVERVOLTAGE) {
      this->store_fault_(now, this->limited_20v() ? CAUSE_ABOVE_20V : CAUSE_OVERVOLTAGE_ADC);
      return;
    }
  } else {
    this->n_over_ = 0;
  }
  // The ESP32 is running, so one side carries voltage. If the ADC does not show it, the measurement has failed.
  if (std::isnan(this->ua_) || std::isnan(this->ub_) || (this->ua_ < c.v_present && this->ub_ < c.v_present)) {
    if (++this->n_adc_ >= 5) {
      this->drive_off_(now);
      this->wait_ = "voltage measurement failed";
      return;
    }
  } else {
    this->n_adc_ = 0;
  }
  if (now - this->t_on_ >= T_ATTEMPT)
    this->attempt_over_();
  // End of the switch-on check: both sides carry the same voltage, back to the operating configuration
  if (this->checking_ && now - this->t_on_ >= c.on_check) {
    const float hi = std::fmax(this->ua_, this->ub_), lo = std::fmin(this->ua_, this->ub_);
    if (!(lo > 0.85f * hi)) {
      this->store_fault_(now, CAUSE_NO_OUTPUT);
      return;
    }
    bool err = false;
    if (!this->hal_->ina_write(REG_ADC_CONFIG, c.adc_config) ||
        !this->verify_(REG_ADC_CONFIG, c.adc_config, 0xFFFF, err)) {
      this->ina_lost_(now, "INA237 cannot be set up");
      return;
    }
    this->checking_ = false;
  }
  this->drop_(now);
}

void SmartPlug::try_on_(uint32_t now) {
  const Config &c = this->c_;
  Hal &h = *this->hal_;
  auto wait = [this](const char *why) {
    this->wait_ = why;
    this->n_ok_ = 0;
  };
  const bool a = this->ua_ > c.v_present, b = this->ub_ > c.v_present;
  const float uq = a ? (std::isnan(this->u_ina_) ? this->ua_ : this->u_ina_) : this->ub_;  // side A: INA237 is more exact
  if (!h.trip_ready())
    return wait("protection not ready: interrupt of the trip line");
  if (!this->armed_)
    return wait("protection not ready: INA237 does not answer or has wrong settings");
  if (std::isnan(this->ua_) || std::isnan(this->ub_) || std::isnan(this->i_) || std::isnan(this->t_est_))
    return wait("waiting for the first measurements");
  if (this->was_off_ && now - this->t_off_ < T_MIN_OFF)
    return wait("minimum off time 1 s");
  if (a && b)
    return wait("voltage on both sides");
  if (!a && !b)
    return wait("no source detected");
  if (!((a ? this->ub_ : this->ua_) < c.v_dead))
    return wait("other side is not without voltage");
  // If side A is the source, the less exact ADC value must be plausible as well.
  if (uq > this->v_on_max() || (a && this->ua_ > this->v_on_max() + 1.0f)) {
    if (!this->wait_run_) {
      this->wait_run_ = true;
      this->t_wait_ = now;
    }
    return wait(now - this->t_wait_ > T_HINT
                    ? "source voltage too high for switching on: unplug and plug in again"
                    : "source voltage too high for switching on, waiting for the reset of the source");
  }
  this->wait_run_ = false;
  this->ask_fan_ = true;  // everything else is in order: the fan starts
  if (this->fan_wait_)
    return wait("the fan starts first, the output follows after a few seconds");
  this->wait_ = "checking";
  if (++this->n_ok_ < N_ON_OK)
    return;
  this->n_ok_ = 0;
  // Mark the attempt before switching. The mark is deleted when the output has been on for T_ATTEMPT or was switched off.
  this->p_.attempt = 1;
  h.save(this->p_);
  if (c.on_check) {
    bool err = false;
    if (!h.ina_write(REG_ADC_CONFIG, ADC_CONFIG_CHECK) ||
        !this->verify_(REG_ADC_CONFIG, ADC_CONFIG_CHECK, 0xFFFF, err)) {
      this->armed_ = false;
      this->attempt_over_();
      return wait("INA237 cannot be set up");
    }
  }
  // Release of the stored alarm: read DIAG_ALRT, then TRIP# must be high, then clear the flag of the interrupt, then DRV.
  uint16_t d = 0;
  const bool read = h.ina_read(REG_DIAG_ALRT, d);
  h.wait_ms(2);
  if (!read || !h.trip_free()) {
    if (c.on_check)
      this->armed_ = false;  // the operating configuration is written again
    this->attempt_over_();
    return wait(read ? "trip line is active (overvoltage, hot connector or defect)" : "INA237 does not answer");
  }
  h.trip_clear();
  this->on_ = true;
  this->checking_ = c.on_check > 0;
  this->t_on_ = now;
  this->over_ = false;
  this->n_over_ = 0;
  this->n_adc_ = 0;
  this->v_cal_ = 0;  // voltage drop: calibrate again
  this->q_pending_ = true;
  this->t_stable_ = now;
  h.driver(true);
}

void SmartPlug::tick(uint32_t now, const Inputs &in) {
  this->ua_ = in.pin_a * this->c_.divider;
  this->ub_ = in.pin_b * this->c_.divider;
  this->read_ina_(now);
  this->temperature_(now, in);
  this->ask_fan_ = false;
  if (this->c_.two_sensors)
    this->fan_control_();
  this->chip_limit_(now);

  if (this->on_) {
    this->leak_run_ = false;
    this->leak_ = false;
    this->check_on_state_(now);
  } else {
    // Current although the output is off: a MOSFET is defective, the board cannot disconnect any more
    if (!std::isnan(this->i_) && std::fabs(this->i_) > I_LEAK && !(this->was_off_ && now - this->t_off_ < T_MIN_OFF)) {
      if (!this->leak_run_) {
        this->leak_run_ = true;
        this->t_leak_ = now;
      } else if (now - this->t_leak_ > T_LEAK) {
        this->leak_ = true;
      }
    } else {
      this->leak_run_ = false;
      this->leak_ = false;
    }
    if (this->p_.wish && this->p_.cause == CAUSE_NONE && !this->p_.lock && !this->update_ && !this->hot_ && !this->hold_ &&
        (this->temp_ok_ || !this->armed_)) {
      this->try_on_(now);
    } else {
      this->n_ok_ = 0;
    }
  }

  // Loop protection: counter back to zero after 60 s, lock released after 10 min, both without a new event
  if (this->p_.lock) {
    if (now - this->t_event_ > T_LOCK) {
      this->p_.lock = 0;
      this->p_.events = 0;
      this->hal_->save(this->p_);
    }
  } else if (this->p_.events != 0 && now - this->t_event_ > T_EVENT_CLEAR) {
    this->p_.events = 0;
    this->hal_->save(this->p_);
  }
  this->show_();
}

// ---------------------------------------------------------------------
//  Display
// ---------------------------------------------------------------------
void SmartPlug::show_() {
  static const char *const CAUSES[] = {
      "",
      "overcurrent",
      "fast switch-off: current from A to B above the limit (short circuit or very large load)",
      "fast switch-off: current from B to A above the limit (short circuit or very large load)",
      "overvoltage (INA237, side A)",
      "overvoltage (hardware comparator)",
      "overvoltage (ADC)",
      "measuring chip too hot",
      "fast switch-off, cause not readable",
      "no voltage at the output after switching on",
      "voltage drop in the switch too high",
      "connector too hot, switched off by the sensor in hardware",
      "current too high without a running fan",
      "switched off three times because of the temperature: the load is too high",
      "off: more than 20 V, this is not permitted by the setting. Unplug the power supply, then press \"Confirm voltage fault\"",
  };
  if (this->on_)
    return this->set_(State::ON,
                      this->checking_ ? "on, switch-on check" : (this->warn_ ? "on, temperature warning" : (this->low_limit() ? "on, lower current limit: no running fan" : "on")));
  if (this->leak_)
    return this->set_(State::FAULT, "current flows although the output is off: switch defective, unplug the board");
  if (this->p_.cause == CAUSE_ABOVE_20V)  // shown until it is confirmed, also after "Output off"
    return this->set_(State::FAULT, CAUSES[CAUSE_ABOVE_20V]);
  if (!this->p_.wish)
    return this->set_(State::OFF, "off");
  if (this->update_)
    return this->set_(State::WAITING, "firmware update, output off");
  if (this->p_.lock)
    return this->set_(State::FAULT, "loop protection: output stays off for 10 min");
  if (this->p_.cause != CAUSE_NONE)
    return this->set_(State::FAULT, CAUSES[this->p_.cause <= CAUSE_ABOVE_20V ? this->p_.cause : (uint8_t) CAUSE_UNKNOWN]);
  if (this->hot_)
    return this->set_(State::FAULT, "too warm, waiting for cooling down");
  if (!this->temp_ok_ && this->ntc_known_ && this->armed_)
    return this->set_(State::FAULT, "temperature sensor defective");
  if (this->hold_)
    return this->set_(State::WAITING, "looking for a fan, only once: the output follows within about a minute");
  return this->set_(State::WAITING, this->wait_);
}

const char *SmartPlug::direction() const {
  if (this->on_ && std::fabs(this->i_) > 0.02f)
    return this->i_ > 0 ? "source at A (receptacle)" : "source at B (plug)";
  if (this->on_)
    return "no current";
  const bool a = this->ua_ > this->c_.v_present, b = this->ub_ > this->c_.v_present;
  return a && b ? "voltage on both sides" : (a ? "source at A (receptacle)" : (b ? "source at B (plug)" : "no source"));
}

float SmartPlug::led(uint32_t now) const {
  switch (this->state_) {
    case State::ON:
      return 1.0f;
    case State::WAITING: {  // slow pulsing, 1.2 s
      const float x = (float) (now % 1200) / 600.0f;
      return x < 1 ? x : 2 - x;
    }
    case State::FAULT:  // short flash every second
      return now % 1000 < 150 ? 1.0f : 0.0f;
    default:
      return 0.0f;
  }
}

}  // namespace smart_plug
