#include "hub_core.h"

namespace hub {

// Expander pins. Port 1 is the leftmost port. U9 (0x20) serves ports 4 and 3, U10 (0x21) serves ports 2 and 1.
struct Pins {
  uint8_t chip, shift;  // shift 0 = P00 ..., 8 = P10 ...
};
static const Pins PIN[PORTS] = {{1, 8}, {1, 0}, {0, 8}, {0, 0}};
static const uint16_t B_EN = 1, B_CHG = 2, B_CHG_HI = 4, B_FAULT = 8, B_UFP = 16;
static const uint16_t EN_PAIR = 0x8000;   // P17: U9 = converters A + D, U10 = B + C
static const uint16_t XL_DIR = 0x78F8;    // 1 = input: P03 ... P07 and P13 ... P16
static const uint16_t U10_PD_PG = 0x0040;
// Measuring channel of each port: INA3221 address and shunt register (the bus register follows)
static const uint8_t CHANNEL[PORTS][2] = {{INA_B, 3}, {INA_B, 1}, {INA_A, 3}, {INA_A, 1}};

static bool since(uint32_t now, uint32_t t, uint32_t d) { return now - t >= d; }

float Hub::ntc_celsius(float pin, float pullup, float vref) {
  const float r = pullup * pin / (vref - pin);
  return 1.0f / (std::log(r / 10000.0f) / 3434.0f + 1.0f / 298.15f) - 273.15f;
}

bool Hub::rd16_(uint8_t addr, uint8_t reg, uint16_t &v, bool little) {
  uint8_t d[2];
  if (!this->hal_->read(addr, reg, d, 2))
    return false;
  v = little ? (uint16_t) (d[1] << 8 | d[0]) : (uint16_t) (d[0] << 8 | d[1]);
  return true;
}

bool Hub::wr16_(uint8_t addr, uint8_t reg, uint16_t v, bool little) {
  const uint8_t lo = v & 0xFF, hi = v >> 8;
  const uint8_t d[2] = {little ? lo : hi, little ? hi : lo};
  return this->hal_->write(addr, reg, d, 2);
}

// ---------------------------------------------------------------------
//  Start
// ---------------------------------------------------------------------
void Hub::boot(uint32_t now, bool cold, bool planned, const Persist &p) {
  this->p_ = p;
  if (cold && this->p_.cause != CAUSE_NONE) {   // the supply was unplugged: the lock ends
    this->p_.cause = CAUSE_NONE;
    this->hal_->save(this->p_);
  }
  this->t_boot_ = this->t_state_ = this->t_fan_need_ = this->t_level_ = now;
  // After a restart of the ESP32 alone the converters may still run: the fan stays on until the first test. Without firmware
  // the pull-up at the gate of the fan transistor keeps it on.
  this->hal_->fan(!cold);
  if (this->p_.cause != CAUSE_NONE) {
    this->input_(true);
    this->hal_->hub_reset(true);
    this->go_(now, State::LOCKED, "locked after a converter fault: reset the faults or unplug the supply");
    this->outputs_();
    return;
  }
  this->input_(false);
  // Take over the running ports after a restart of the ESP32 alone
  uint16_t dir[2], out[2];
  bool ok = true;
  for (int k = 0; k < 2; k++)
    ok = ok && this->rd16_((uint8_t) (XL_A + k), XL_CONFIG, dir[k], true) && this->rd16_((uint8_t) (XL_A + k), XL_OUTPUT, out[k], true);
  if (!cold && ok && dir[0] == XL_DIR && dir[1] == XL_DIR && (out[0] & EN_PAIR) && (out[1] & EN_PAIR)) {
    for (int n = 0; n < PORTS; n++) {
      const uint16_t b = out[PIN[n].chip] >> PIN[n].shift;
      Port &q = this->port_[n];
      if ((b & B_EN) && this->wish(n)) {
        q.on = true;
        q.stage = !(b & B_CHG) ? DEFAULT_USB : (b & B_CHG_HI) ? A3 : A1_5;
        if (!planned)
          q.stage = DEFAULT_USB;   // crash: written before the first loop, also if the next crash comes before it
        q.t_switch = q.t_lower = now;
      }
    }
    this->en_[0] = this->en_[1] = true;
    this->boot_low_ = !planned;   // crash: low announcement first, in case it happens again
    this->t_pair_ok_[0] = this->t_pair_ok_[1] = now - T_PAIR_START;
    this->host_ = this->hub_run_ = this->c_.data;
    this->hal_->hub_reset(!this->c_.data);
    this->go_(now, State::RUN, "running");
  } else {
    this->hal_->hub_reset(true);
    this->go_(now, State::WAIT_SUPPLY, "waiting for the power supply");
  }
  this->outputs_();
}

// Writes the outputs first and the direction afterwards: no output is driven with an old value.
bool Hub::outputs_() {
  uint16_t o[2] = {0, 0};
  for (int n = 0; n < PORTS; n++) {
    const Port &q = this->port_[n];
    if (q.on && q.stage != OFF)
      o[PIN[n].chip] |= (uint16_t) ((B_EN | (q.stage >= A1_5 ? B_CHG : 0) | (q.stage == A3 ? B_CHG_HI : 0)) << PIN[n].shift);
  }
  if (this->en_[0])
    o[0] |= EN_PAIR;
  if (this->en_[1])
    o[1] |= EN_PAIR;
  bool ok = true;
  for (int k = 0; k < 2; k++) {
    ok = this->wr16_((uint8_t) (XL_A + k), XL_OUTPUT, o[k], true) && ok;
    ok = this->wr16_((uint8_t) (XL_A + k), XL_POLARITY, 0, true) && ok;
    ok = this->wr16_((uint8_t) (XL_A + k), XL_CONFIG, XL_DIR, true) && ok;
    this->out_[k] = o[k];
  }
  return ok;
}

void Hub::kill_(uint32_t now, State s, const char *why) {
  for (auto &q : this->port_)
    this->port_off_(q, now);
  this->en_[0] = this->en_[1] = false;
  this->hub_run_ = false;
  this->hal_->hub_reset(true);
  if (!this->outputs_())       // the expanders do not answer: switch off through the converter inputs
    this->input_(true);
  this->go_(now, s, why);
}

// ---------------------------------------------------------------------
//  Measurement
// ---------------------------------------------------------------------
bool Hub::measure_(uint32_t now) {
  bool ok = true;
  uint16_t s, u, cfg;
  for (int k = 0; k < 2; k++) {
    uint16_t v, d, o;
    if (this->rd16_((uint8_t) (XL_A + k), XL_INPUT, v, true) && this->rd16_((uint8_t) (XL_A + k), XL_CONFIG, d, true) &&
        this->rd16_((uint8_t) (XL_A + k), XL_OUTPUT, o, true)) {
      this->in_[k] = v;
      if (d != XL_DIR || o != this->out_[k]) {   // the expander lost its settings
        this->outputs_();
        ok = false;
      }
    } else {
      ok = false;
    }
  }
  if (!this->rd16_(INA_IN, 0x00, cfg, false)) {
    ok = false;
  } else if (cfg != INA226_CONFIG) {             // first pass, or the device was reset
    this->wr16_(INA_IN, 0x00, INA226_CONFIG, false);
    ok = false;
  } else if (this->rd16_(INA_IN, 0x01, s, false) && this->rd16_(INA_IN, 0x02, u, false)) {
    this->i_in_ = (int16_t) s * 2.5e-6f / this->c_.shunt_in;
    this->v_in_ = u * 1.25e-3f;
  } else {
    ok = false;
  }
  for (int k = 0; k < 2; k++) {
    const uint8_t addr = (uint8_t) (INA_A + k);
    if (!this->rd16_(addr, 0x00, cfg, false)) {
      ok = false;
    } else if (cfg != INA3221_CONFIG) {
      this->wr16_(addr, 0x00, INA3221_CONFIG, false);
      ok = false;
    } else if (this->rd16_(addr, 0x06, u, false)) {   // channel 3: 0x40 = rail 5V_D, 0x41 = rail 5V_B
      this->rail_[k] = (int16_t) u * 1e-3f;
    } else {
      ok = false;
    }
  }
  for (int n = 0; n < PORTS && ok; n++) {
    if (this->rd16_(CHANNEL[n][0], CHANNEL[n][1], s, false) && this->rd16_(CHANNEL[n][0], (uint8_t) (CHANNEL[n][1] + 1), u, false)) {
      this->port_[n].i = (int16_t) s * 5e-6f / this->c_.shunt_port;
      this->port_[n].v = (int16_t) u * 1e-3f;
    } else {
      ok = false;
    }
  }
  if (!ok) {
    if (this->n_bus_ < 255)
      this->n_bus_++;
    return false;
  }
  this->n_bus_ = 0;
  for (int n = 0; n < PORTS; n++) {
    Port &q = this->port_[n];
    const uint16_t b = this->in_[PIN[n].chip] >> PIN[n].shift;
    const bool was = q.attached;
    q.fault = q.on && !(b & B_FAULT);
    q.attached = q.on && !(b & B_UFP);
    if (q.attached && !was)
      q.t_switch = now;                       // the port switches its voltage on now
    if (was && !q.attached)
      q.limited = false;                      // the device was unplugged
    q.ring[this->ring_pos_] = q.i;
    float s10 = 0, s1 = 0;
    for (float x : q.ring)
      s10 += x;
    for (int k = 0; k < 10; k++)
      s1 += q.ring[(this->ring_pos_ + MEAN - k) % MEAN];
    q.mean10 = s10 / MEAN;
    q.mean1 = s1 / 10;
  }
  this->ring_pos_ = (uint8_t) ((this->ring_pos_ + 1) % MEAN);
  return true;
}

float Hub::p_ports() const {
  float p = 0;
  for (const auto &q : this->port_)
    if (q.on)
      p += q.i * q.v;
  return p;
}

void Hub::temperatures_(uint32_t now, const Inputs &in) {
  bool bad = false, known = true;
  int up = 0, down = 0;
  for (int k = 0; k < SENSORS; k++) {
    const float v = in.ntc[k];
    if (!(v > NTC_SHORT && v < NTC_OPEN)) {
      if (this->n_ntc_[k] < 255)
        this->n_ntc_[k]++;
      if (this->n_ntc_[k] >= 5)
        bad = true;
    } else {
      this->n_ntc_[k] = 0;
      const float t = ntc_celsius(v, this->c_.ntc_pullup, this->c_.ntc_vref);
      this->t_[k] = std::isnan(this->t_[k]) ? t : this->t_[k] + 0.3f * (t - this->t_[k]);
    }
    const float x = this->t_[k], h = this->c_.t_hyst;
    if (std::isnan(x)) {
      known = false;
      continue;
    }
    const int l = x >= this->c_.t3[k] ? 3 : x >= this->c_.t2[k] ? 2 : x >= this->c_.t1[k] ? 1 : 0;
    const int m = x >= this->c_.t3[k] - h ? 3 : x >= this->c_.t2[k] - h ? 2 : x >= this->c_.t1[k] - h ? 1 : 0;
    up = l > up ? l : up;
    down = m > down ? m : down;
  }
  this->ntc_bad_ = bad;
  this->ntc_known_ = known;
  if (bad)
    up = down = 3;
  if (up > this->level_) {
    if (++this->n_level_ >= 3) {       // 300 ms
      this->level_ = up;
      this->n_level_ = 0;
      this->t_level_ = now;
    }
    return;
  }
  this->n_level_ = 0;
  if (down >= this->level_) {
    this->t_level_ = now;
  } else if (since(now, this->t_level_, T_LEVEL_BACK)) {
    this->level_ = down;
    this->t_level_ = now;
  }
}

// The fan is supplied by converter C and only runs while the converters run. After every start it is switched on for a test.
// Until its speed was seen, all ports announce the lowest current (targets_). A fan that already stands still when the
// board is switched on is therefore found before any port gets more than the current that is permitted without fan.
void Hub::fan_control_(uint32_t now) {
  if (this->state_ != State::RUN) {
    if (this->fan_)
      this->hal_->fan(false);
    this->fan_ = false;
    return;
  }
  bool need = this->level_ > 0 || this->fan_bad_ || !this->fan_proven_;
  for (const auto &q : this->port_)
    need = need || (q.on && q.i > this->c_.i_fan_on);
  for (float t : this->t_)
    need = need || t > this->c_.t_fan_on;
  if (need)
    this->t_fan_need_ = now;
  const bool on = need || (this->fan_ && !since(now, this->t_fan_need_, T_FAN_RUN_ON));
  if (on != this->fan_) {
    this->hal_->fan(on);
    this->fan_ = on;
    this->t_fan_on_ = now;
    this->fan_low_ = this->fan_good_run_ = false;
  }
  if (!on)
    return;
  if (!(this->rpm_ >= this->c_.fan_rpm_min)) {
    this->fan_good_run_ = false;
    if (!this->fan_low_) {
      this->fan_low_ = true;
      this->t_fan_low_ = now;
    }
    if (since(now, this->t_fan_low_, T_FAN_FAIL) && since(now, this->t_fan_on_, T_FAN_START))
      this->fan_bad_ = true;
    return;
  }
  this->fan_low_ = false;
  if (!this->fan_good_run_) {
    this->fan_good_run_ = true;
    this->t_fan_good_ = now;
  }
  if (!this->fan_proven_ && since(now, this->t_fan_good_, T_FAN_PROOF)) {
    this->fan_proven_ = true;
    if (!this->p_.fan_seen) {      // stored once
      this->p_.fan_seen = 1;
      this->hal_->save(this->p_);
    }
  }
  if (this->fan_bad_ && since(now, this->t_fan_good_, T_FAN_GOOD))
    this->fan_bad_ = false;
}

// Contract with the power supply, every second. The registers are only read, never written.
void Hub::supply_() {
  if (++this->n_tick_ < 10 && this->ch224_ != 0)
    return;
  this->n_tick_ = 0;
  uint8_t st = 0, cur = 0;
  if (this->ch224_ == 0) {
    if (this->hal_->read(CH224_1, CH224_STATUS, &st, 1))
      this->ch224_ = CH224_1;
    else if (this->hal_->read(CH224_2, CH224_STATUS, &st, 1))
      this->ch224_ = CH224_2;
  }
  if (this->ch224_ != 0 && this->hal_->read(this->ch224_, CH224_STATUS, &st, 1) &&
      this->hal_->read(this->ch224_, CH224_CURRENT, &cur, 1)) {
    this->n_sup_ = 0;
    this->pd_known_ = true;
    this->pd_ = st & 0x08;
    this->i_max_ = std::fmin(cur * 0.05f, 5.0f);
  } else if (++this->n_sup_ >= 3) {   // no answer: contract unknown
    this->n_sup_ = 3;
    this->pd_known_ = true;
    this->pd_ = false;
    this->i_max_ = 0;
    this->ch224_ = 0;
  }
}

// ---------------------------------------------------------------------
//  Faults
// ---------------------------------------------------------------------
void Hub::port_faults_(uint32_t now) {
  for (auto &q : this->port_) {
    if (q.n_faults > 0 && !q.locked && since(now, q.t_fault0, T_FAULT_MEMORY))
      q.n_faults = 0;
    if (!q.on)
      continue;
    const bool window = !since(now, q.t_switch, T_WINDOW);
    q.n_fault = q.fault && !window ? q.n_fault + 1 : 0;
    q.n_low = q.attached && q.v < V_PORT_LOW && !window ? q.n_low + 1 : 0;   // without a device the port has no voltage
    if (q.n_fault >= 2 || q.n_low >= 10) {
      this->port_off_(q, now);
      q.t_retry = now;
      q.waiting = true;
      if (q.n_faults == 0)
        q.t_fault0 = now;
      if (++q.n_faults >= N_PORT_FAULTS)
        q.locked = true;
      if (this->emergency_())
        q.blocked_fan = true;                 // no new attempt while the board has to cool down
      continue;
    }
    // Mean current above the released value: lower announcement until the device is unplugged or the port is switched
    if (q.stage == A3 && q.mean10 > this->c_.i_port_max)
      q.limited = true;
    // Operation without fan or at temperature level 2: the device has to follow within T_FOLLOW
    if (this->emergency_() && q.stage == DEFAULT_USB && q.mean1 > I_DEFAULT * 1.1f) {
      if (!q.over) {
        q.over = true;
        q.t_over = now;
      } else if (since(now, q.t_over, T_FOLLOW)) {
        this->port_off_(q, now);
        q.blocked_fan = true;
      }
    } else {
      q.over = false;
    }
  }
}

// Without fan the board stands the sum of 4 x i_port_nofan. Above it the port with the last rank stays off until the fan
// runs again, the board has cooled down or the user switches the port off and on.
void Hub::sum_without_fan_() {
  if (!this->emergency_())
    return;
  float sum = 0;
  int worst = -1;
  for (int n = 0; n < PORTS; n++) {
    const Port &q = this->port_[n];
    if (!q.on)
      continue;
    if (q.stage != DEFAULT_USB)     // the reduction has not been announced yet
      return;
    sum += q.mean1;
    if (q.i > 0.3f && (worst < 0 || q.rank > this->port_[worst].rank))
      worst = n;
  }
  this->n_sum_ = sum > PORTS * this->c_.i_port_nofan ? this->n_sum_ + 1 : 0;
  if (this->n_sum_ < 50 || worst < 0)   // 5 s
    return;
  this->n_sum_ = 0;
  this->port_[worst].blocked_fan = true;     // targets_ switches it off
}

void Hub::pairs_(uint32_t now, const Inputs &in) {
  const bool pg[2] = {in.pg_a, in.pg_b};
  for (int k = 0; k < 2; k++) {
    if (!this->en_[k]) {
      if (this->pair_bad_[k] && !this->pair_locked_[k] && since(now, this->t_pair_[k], T_PAIR_RETRY)) {
        this->pair_bad_[k] = false;
        this->en_[k] = true;
        this->t_pair_ok_[k] = now;
        this->n_pg_[k] = this->n_rail_[k] = 0;
      }
      continue;
    }
    if (!since(now, this->t_pair_ok_[k], T_PAIR_START))
      continue;
    const float v = this->rail_[k];
    this->n_pg_[k] = !pg[k] ? this->n_pg_[k] + 1 : 0;
    this->n_rail_[k] = v < this->c_.v_rail_min ? this->n_rail_[k] + 1 : 0;
    if (this->n_pg_[k] >= 2 || this->n_rail_[k] >= 10 || v < 4.0f) {
      this->en_[k] = false;
      this->pair_bad_[k] = true;
      this->t_pair_[k] = now;
      if (++this->n_pair_[k] >= 2)
        this->pair_locked_[k] = true;    // second failure: only the user releases it
      for (int n = 0; n < PORTS; n++)
        if (pair_(n) == k)
          this->port_off_(this->port_[n], now);
    } else if (this->n_pair_[k] && since(now, this->t_pair_ok_[k], T_PAIR_GOOD)) {
      this->n_pair_[k] = 0;
    }
  }
}

// ---------------------------------------------------------------------
//  Control
// ---------------------------------------------------------------------
void Hub::targets_(uint32_t now) {
  const float supply = this->v_in_ * this->i_max_ * this->c_.efficiency - this->c_.p_own;
  this->budget_ = std::fmax(0.0f, std::fmin(std::fmin(supply, this->c_.p_ports_max), this->p_user_));
  Stage lim[PORTS];
  for (int n = 0; n < PORTS; n++) {
    Port &q = this->port_[n];
    if (!this->emergency_())
      q.blocked_fan = false;
    if (q.waiting && since(now, q.t_retry, T_RETRY))
      q.waiting = false;
    if (!q.on && q.v > V_FOREIGN && since(now, q.t_switch, 5000))
      q.n_foreign = q.n_foreign < 20 ? q.n_foreign + 1 : 20;
    else
      q.n_foreign = 0;
    Stage m = q.user_max;
    if ((q.limited || this->level_ >= 1) && m > A1_5)
      m = A1_5;
    if ((this->emergency_() || this->boot_low_ || !this->fan_proven_) && m > DEFAULT_USB)
      m = DEFAULT_USB;
    if (q.cap != A3 && since(now, q.t_lower, T_RAISE))
      q.cap = A3;
    if (m > q.cap)
      m = q.cap;
    const int k = pair_(n);
    if (!this->wish(n) || q.locked || q.waiting || q.blocked_fan || q.n_foreign >= 10 || !this->en_[k] ||
        !since(now, this->t_pair_ok_[k], T_PAIR_START))
      m = OFF;
    lim[n] = m;
  }
  // A stage is only announced if the supply can deliver it. Attached devices come first, by rank; an empty port gets the
  // stage that would be possible for a device that is plugged in there next.
  float rest = this->budget_;
  bool done[PORTS] = {};
  auto fit = [&rest](Stage s) {
    while (s > OFF && PROMISE[s] > rest)
      s = (Stage) (s - 1);
    return s;
  };
  for (;;) {
    int best = -1;
    for (int n = 0; n < PORTS; n++)
      if (!done[n] && this->port_[n].attached && (best < 0 || this->port_[n].rank < this->port_[best].rank))
        best = n;
    if (best < 0)
      break;
    done[best] = true;
    this->port_[best].target = fit(lim[best]);
    rest -= PROMISE[this->port_[best].target];
  }
  for (int n = 0; n < PORTS; n++)
    if (!done[n])
      this->port_[n].target = fit(lim[n]);
  // Measured overload of the supply: one step down for the port with the last rank
  const bool high = this->i_in_ > 0.97f * this->i_max_ || this->p_ports() > this->budget_ + 1.0f;
  this->n_input_ = high ? this->n_input_ + 1 : 0;
  if (this->n_input_ < 2 || !since(now, this->t_shed_, 1000))
    return;
  this->n_input_ = 0;
  int worst = -1;
  for (int n = 0; n < PORTS; n++) {
    const Port &q = this->port_[n];
    if (q.on && q.i > 0.3f && (worst < 0 || q.rank > this->port_[worst].rank ||
                              (q.rank == this->port_[worst].rank && q.i > this->port_[worst].i)))
      worst = n;
  }
  if (worst < 0)
    return;
  Port &q = this->port_[worst];
  q.cap = q.stage > OFF ? (Stage) (q.stage - 1) : OFF;
  q.t_lower = this->t_shed_ = now;
  if (q.target > q.cap)
    q.target = q.cap;
}

void Hub::apply_(uint32_t now) {
  for (auto &q : this->port_) {
    if (q.target == OFF) {
      if (q.on)
        this->port_off_(q, now);
    } else if (!q.on) {
      if (since(now, this->t_last_on_, T_STEP)) {   // one port after the other
        q.on = true;
        q.stage = q.target;
        q.t_switch = this->t_last_on_ = now;
        q.t_lower = now - T_RAISE;
      }
    } else if (q.target < q.stage) {
      q.stage = q.target;
      q.t_switch = q.t_lower = now;
    } else if (q.target > q.stage && since(now, q.t_lower, T_RAISE)) {
      q.stage = q.target;
      q.t_switch = now;
    }
  }
}

void Hub::host_control_(uint32_t now, const Inputs &in) {
  if (!this->c_.data)
    return;
  if (!std::isnan(in.host_vbus)) {
    const bool on = in.host_vbus > (this->host_ ? 3.5f : 4.0f);
    this->n_host_ = on != this->host_ ? this->n_host_ + 1 : 0;
    if (this->n_host_ >= 3) {
      this->host_ = on;
      this->n_host_ = 0;
    }
  }
  const bool run =
      this->host_ && this->state_ == State::RUN && this->en_[1] && since(now, this->t_pair_ok_[1], T_PAIR_START);
  if (run != this->hub_run_) {
    this->hub_run_ = run;
    this->hal_->hub_reset(!run);
  }
}

void Hub::tick(uint32_t now, const Inputs &in) {
  if (this->state_ == State::UPDATE)
    return;
  this->rpm_ = in.rpm;
  const bool ok = this->measure_(now);
  this->temperatures_(now, in);
  this->fan_control_(now);
  this->supply_();
  if (this->state_ == State::LOCKED) {
    this->show_();
    return;
  }
  if (this->n_bus_ >= N_BUS_FAIL && this->state_ != State::WAIT_SUPPLY) {
    this->input_(true);
    this->kill_(now, State::WAIT_SUPPLY, "measuring devices or port expanders do not answer");
  }
  if (!ok) {
    if (this->state_ == State::WAIT_SUPPLY)
      this->t_state_ = now;
    this->show_();
    return;
  }
  // Overvoltage: one reading is enough, the hardware has already acted at 5.4 ... 5.6 V
  bool high = this->rail_[0] > this->c_.v_rail_max || this->rail_[1] > this->c_.v_rail_max;
  for (const auto &q : this->port_)
    high = high || (q.on && q.v > V_PORT_HIGH);
  if (high) {
    this->input_(true);
    this->p_.cause = CAUSE_RAIL_HIGH;
    this->kill_(now, State::LOCKED, "overvoltage on a 5 V rail: converter defective");
    this->hal_->save(this->p_);
    this->show_();
    return;
  }
  const bool pg = !(this->in_[1] & U10_PD_PG);
  const bool low = this->v_in_ < this->c_.vin_min;
  const bool lost = !pg || low || (this->pd_known_ && !this->pd_);
  if (lost && this->state_ != State::WAIT_SUPPLY)
    this->kill_(now, State::WAIT_SUPPLY, "power supply missing or too weak");
  if (this->level_ >= 3 && this->state_ != State::WAIT_SUPPLY && this->state_ != State::TOO_HOT)
    this->kill_(now, State::TOO_HOT, this->ntc_bad_ ? "temperature sensor defective" : "too hot");

  switch (this->state_) {
    case State::WAIT_SUPPLY:
      if (lost || !this->pd_ || !this->ntc_known_ || this->level_ >= 3) {
        this->t_state_ = now;
        this->msg_ = !pg || !this->pd_ ? "waiting for a USB PD power supply"
                     : low             ? "voltage of the power supply too low"
                     : this->ntc_bad_  ? "temperature sensor defective"
                                       : "waiting for the temperature";
      } else if (since(now, this->t_state_, 500)) {
        // Self-test: while the input switches are off, a rail must not come up although its converter is enabled
        this->input_(true);
        this->go_(now, State::SETTLE, "self-test");
      }
      break;
    case State::SETTLE:
      if (since(now, this->t_state_, 100)) {
        this->v_test_ = this->rail_[0];
        this->en_[0] = true;
        this->go_(now, State::TEST_A, "self-test");
      }
      break;
    case State::TEST_A:
    case State::TEST_B: {
      if (!since(now, this->t_state_, 200))
        break;
      const int k = this->state_ == State::TEST_A ? 0 : 1;
      // A rail that is still charged from the operation before (its capacitors discharge slowly) cannot be tested: the charge
      // of the input capacitors is added to it, and a healthy board could reach the threshold.
      const bool defective = this->v_test_ < V_TEST_EMPTY && this->rail_[k] > V_TEST_DEFECT;
      this->en_[k] = false;
      if (defective) {
        this->p_.cause = CAUSE_INPUT_SWITCH;
        this->kill_(now, State::LOCKED, "input switch of a converter defective");
        this->hal_->save(this->p_);
      } else if (k == 0) {
        this->v_test_ = this->rail_[1];
        this->en_[1] = true;
        this->go_(now, State::TEST_B, "self-test");
      } else {
        this->input_(false);
        this->go_(now, State::TEST_END, "self-test");
      }
      break;
    }
    case State::TEST_END:
      if (since(now, this->t_state_, 200)) {     // soft start of the input switches: up to 27 ms
        for (int k = 0; k < 2; k++) {
          this->en_[k] = !this->pair_locked_[k];
          this->t_pair_ok_[k] = now;
        }
        this->go_(now, State::START, "starting the converters");
      }
      break;
    case State::START:
      if (since(now, this->t_state_, T_PAIR_START))
        this->go_(now, State::RUN, "running");
      break;
    case State::TOO_HOT:
      if (this->level_ < 3)
        this->go_(now, State::WAIT_SUPPLY, "starting again after cooling down");
      break;
    case State::RUN:
      if (this->boot_low_ && since(now, this->t_boot_, T_BOOT_LOW))
        this->boot_low_ = false;
      this->port_faults_(now);
      this->sum_without_fan_();
      this->pairs_(now, in);
      this->targets_(now);
      this->apply_(now);
      break;
    default:
      break;
  }
  this->host_control_(now, in);
  this->outputs_();        // a failure is seen by the next measurement
  this->show_();
}

// ---------------------------------------------------------------------
//  Operation
// ---------------------------------------------------------------------
void Hub::request(uint32_t now, int n, bool on) {
  if (n < 0 || n >= PORTS)
    return;
  Port &q = this->port_[n];
  if (on && !this->wish(n)) {      // switching off and on again releases the port
    q.locked = q.limited = q.waiting = q.blocked_fan = false;
    q.n_faults = 0;
    q.cap = A3;
  }
  if (!on && q.on) {               // off at once, not only with the next pass
    this->port_off_(q, now);
    this->outputs_();
  }
  if (on != this->wish(n)) {
    this->p_.wish ^= (uint8_t) (1 << n);
    this->hal_->save(this->p_);
  }
  this->show_();
}

void Hub::all_off(uint32_t now) {
  for (int n = 0; n < PORTS; n++)
    this->request(now, n, false);
}

void Hub::set_port(int n, Stage max, uint8_t rank) {
  if (n < 0 || n >= PORTS)
    return;
  this->port_[n].user_max = max < DEFAULT_USB ? DEFAULT_USB : max > A3 ? A3 : max;
  this->port_[n].rank = rank;
}

// Releases stored faults. If a converter was locked, everything starts again with the self-test.
void Hub::reset_faults(uint32_t now) {
  for (auto &q : this->port_) {
    q.locked = q.limited = q.waiting = false;
    q.n_faults = 0;
  }
  if (this->p_.cause == CAUSE_NONE && !this->pair_locked_[0] && !this->pair_locked_[1])
    return;
  if (this->p_.cause != CAUSE_NONE) {
    this->p_.cause = CAUSE_NONE;
    this->hal_->save(this->p_);
  }
  for (int k = 0; k < 2; k++) {
    this->pair_bad_[k] = this->pair_locked_[k] = false;
    this->n_pair_[k] = 0;
  }
  this->kill_(now, State::WAIT_SUPPLY, "starting again");
}

// The fan was removed on purpose: from now on the board reports "no fan found" instead of a failed fan. The limit is the same.
void Hub::forget_fan() {
  if (!this->p_.fan_seen)
    return;
  this->p_.fan_seen = 0;
  this->fan_proven_ = false;
  this->hal_->save(this->p_);
}

// The main loop stands still during an update. The ports only announce the lowest current, the fan runs, and a port whose
// device does not follow is switched off. With at most 0.9 A per port the board is calculated to stay cool enough even
// without fan.
void Hub::set_update(uint32_t now, bool running) {
  if (running) {
    if (this->state_ == State::LOCKED || this->state_ == State::UPDATE)
      return;
    if (this->state_ == State::RUN)
      this->shutdown();
    else
      this->kill_(now, State::WAIT_SUPPLY, "update");
    this->go_(now, State::UPDATE, "update");
    return;
  }
  if (this->state_ != State::UPDATE)
    return;
  this->n_bus_ = 0;
  this->t_fan_on_ = now;
  this->fan_low_ = false;
  this->go_(now, this->en_[0] || this->en_[1] ? State::RUN : State::WAIT_SUPPLY, "running");
}

void Hub::shutdown() {
  if (this->state_ != State::RUN)
    return;
  this->fan_ = true;
  this->hal_->fan(true);
  for (auto &q : this->port_)
    if (q.on)
      q.stage = DEFAULT_USB;
  this->outputs_();
  this->hal_->wait_ms(200);      // a device has to follow within 60 ms, the INA3221 needs 26 ms per pass
  for (int n = 0; n < PORTS; n++) {
    Port &q = this->port_[n];
    uint16_t s = 0;
    const bool ok = this->rd16_(CHANNEL[n][0], CHANNEL[n][1], s, false);
    if (q.on && (!ok || (int16_t) s * 5e-6f / this->c_.shunt_port > I_DEFAULT * 1.1f)) {
      q.on = q.attached = false;
      q.stage = OFF;
    }
  }
  if (!this->outputs_())
    this->input_(true);
}

// ---------------------------------------------------------------------
//  Display
// ---------------------------------------------------------------------
void Hub::show_() {
  for (int n = 0; n < PORTS; n++) {
    Port &q = this->port_[n];
    PortState s;
    if (!this->wish(n))
      s = PortState::OFF;
    else if (q.locked)
      s = PortState::LOCKED;
    else if (this->state_ != State::RUN)
      s = PortState::WAITING;
    else if (q.waiting)
      s = PortState::OVERCURRENT;
    else if (q.blocked_fan)
      s = PortState::NO_FAN;
    else if (this->pair_bad_[pair_(n)])
      s = PortState::CONVERTER;
    else if (q.n_foreign >= 10)
      s = PortState::FOREIGN;
    else if (!q.on)
      s = q.target == OFF ? PortState::NO_BUDGET : PortState::WAITING;
    else if (!q.attached)
      s = PortState::READY;
    else if (q.stage < q.user_max)
      s = PortState::REDUCED;
    else
      s = q.stage == A3 ? PortState::ON_3A : q.stage == A1_5 ? PortState::ON_1A5 : PortState::ON_DEFAULT;
    q.state = s;
  }
  if (this->state_ == State::RUN)
    this->msg_ = this->pair_bad_[0] || this->pair_bad_[1] ? "converter fault"
                 : this->fan_bad_ && this->p_.fan_seen    ? "ALARM fan failed: at most 0.9 A per port"
                 : this->fan_bad_                         ? "ALARM no fan found: at most 0.9 A per port"
                 : this->level_ == 2                      ? "very warm: at most 0.9 A per port"
                 : this->level_ == 1                      ? "warm: at most 1.5 A per port"
                 : !this->fan_proven_                     ? "testing the fan"
                                                          : "running";
}

uint32_t Hub::color(int n, uint32_t now, float b) const {
  float r = 0, g = 0, u = 0;
  const bool blink = now / 1000 % 2;
  if (this->state_ == State::LOCKED) {
    r = 1;
  } else if (this->state_ == State::TOO_HOT) {
    r = blink ? 1.0f : 0.0f;
  } else if (this->state_ != State::RUN) {
    u = blink ? 1.0f : 0.0f;
  } else {
    switch (this->port_[n].state) {
      case PortState::OFF:
        break;
      case PortState::READY:
        r = g = u = 0.25f;
        break;
      case PortState::ON_3A:
      case PortState::ON_1A5:
      case PortState::ON_DEFAULT:
        g = 1;
        break;
      case PortState::REDUCED:
      case PortState::NO_BUDGET:
      case PortState::WAITING:
        r = 1;
        g = 0.6f;
        break;
      default:
        r = 1;
    }
  }
  if (this->state_ == State::RUN && this->fan_bad_ && blink && this->port_[n].state != PortState::OFF) {   // fan alarm
    r = 1;
    g = u = 0;
  }
  b = b < 0 ? 0 : b > 0.30f ? 0.30f : b;     // limit for the supply of the LEDs, independent of the setting
  auto c = [b](float x) -> uint32_t { return x > 0 && b > 0 ? (uint32_t) std::fmax(1.0f, x * b * 255.0f + 0.5f) : 0; };
  return c(r) << 16 | c(g) << 8 | c(u);
}

}  // namespace hub
