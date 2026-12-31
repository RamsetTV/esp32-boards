"""Air-time limit for a radio transmitter (ESPHome external component).

Sits between everything that sends radio codes and a remote_transmitter: it adds up the air time of the last
60 minutes and refuses a code that would exceed the limit of the band. It is used in place of the
remote_transmitter (transmitter_id of actions, remote_transmitter_id of ir_rf_proxy), so codes sent by Home
Assistant are counted as well. The counter is kept during a restart of the firmware and starts at 0 after a
power failure.

A single code with its pauses and repeats may take at most max_code (default and maximum 10 s).

Limits of the two bands: ETSI EN 300 220-2 V3.1.1 (2017-02), clause 4.3.3 (page 12), annex B table B.1:
band H 433.05 to 434.79 MHz 10 mW, 10 % (page 21); band M 868.0 to 868.6 MHz 25 mW e.r.p., 1 % (page 22).
The defaults stay below them: 330 s and 33 s per hour. For another frequency the band and the limit have to be
set explicitly (min_frequency, max_frequency, max_per_hour).
"""
import esphome.codegen as cg
from esphome.components import remote_base, remote_transmitter
from esphome.components.remote_transmitter import CONF_NON_BLOCKING
import esphome.config_validation as cv
from esphome.const import (
    CONF_CARRIER_DUTY_PERCENT,
    CONF_FREQUENCY,
    CONF_ID,
)
from esphome.core import CORE, TimePeriod
import esphome.final_validate as fv

CODEOWNERS = []
DEPENDENCIES = ["esp32", "remote_transmitter"]
MULTI_CONF = 2

CONF_TRANSMITTER_ID = "transmitter_id"
CONF_MAX_PER_HOUR = "max_per_hour"
CONF_MAX_CODE = "max_code"
CONF_MIN_FREQUENCY = "min_frequency"
CONF_MAX_FREQUENCY = "max_frequency"

# lowest and highest frequency in Hz, default of the limit in seconds per hour
BANDS = ((433050000, 434790000, 330), (868000000, 868600000, 33))

rf_tx_limit_ns = cg.esphome_ns.namespace("rf_tx_limit")
RfTxLimit = rf_tx_limit_ns.class_(
    "RfTxLimit", remote_base.RemoteTransmitterBase, cg.Component
)


def _set_band(config):
    own = [k in config for k in (CONF_MIN_FREQUENCY, CONF_MAX_FREQUENCY)]
    frequency = int(config[CONF_FREQUENCY])
    if any(own):
        if not all(own) or CONF_MAX_PER_HOUR not in config:
            raise cv.Invalid(
                "min_frequency, max_frequency and max_per_hour have to be set together"
            )
        if not int(config[CONF_MIN_FREQUENCY]) <= frequency <= int(config[CONF_MAX_FREQUENCY]):
            raise cv.Invalid("frequency is outside of min_frequency to max_frequency")
        return config
    for low, high, seconds in BANDS:
        if low <= frequency <= high:
            config = config.copy()
            config[CONF_MIN_FREQUENCY] = low
            config[CONF_MAX_FREQUENCY] = high
            config.setdefault(
                CONF_MAX_PER_HOUR, cv.positive_time_period_milliseconds(f"{seconds}s")
            )
            return config
    raise cv.Invalid(
        "no limit is known for this frequency: set min_frequency, max_frequency and max_per_hour"
    )


CONFIG_SCHEMA = cv.All(
    cv.Schema(
        {
            cv.GenerateID(): cv.declare_id(RfTxLimit),
            cv.Required(CONF_TRANSMITTER_ID): cv.use_id(
                remote_transmitter.RemoteTransmitterComponent
            ),
            cv.Required(CONF_FREQUENCY): cv.frequency,
            cv.Optional(CONF_MIN_FREQUENCY): cv.frequency,
            cv.Optional(CONF_MAX_FREQUENCY): cv.frequency,
            cv.Optional(CONF_MAX_PER_HOUR): cv.All(
                cv.positive_time_period_milliseconds,
                cv.Range(min=TimePeriod(seconds=1), max=TimePeriod(seconds=3600)),
            ),
            cv.Optional(CONF_MAX_CODE, default="10s"): cv.All(
                cv.positive_time_period_milliseconds,
                cv.Range(min=TimePeriod(milliseconds=100), max=TimePeriod(seconds=10)),
            ),
        }
    ).extend(cv.COMPONENT_SCHEMA),
    _set_band,
)


def _final_validate(config) -> None:
    transmitter = fv.get_declaring_config(config[CONF_TRANSMITTER_ID])
    if transmitter.get(CONF_CARRIER_DUTY_PERCENT) != 100:
        raise cv.Invalid("rf_tx_limit needs a transmitter with carrier_duty_percent: 100%")
    if not transmitter.get(CONF_NON_BLOCKING):
        raise cv.Invalid("rf_tx_limit needs a transmitter with non_blocking: true")


FINAL_VALIDATE_SCHEMA = _final_validate


async def to_code(config) -> None:
    index = CORE.data.get("rf_tx_limit_count", 0)
    CORE.data["rf_tx_limit_count"] = index + 1
    transmitter = await cg.get_variable(config[CONF_TRANSMITTER_ID])
    var = cg.new_Pvariable(config[CONF_ID], transmitter, index)
    await cg.register_component(var, config)
    cg.add(
        var.set_band(int(config[CONF_MIN_FREQUENCY]), int(config[CONF_MAX_FREQUENCY]))
    )
    cg.add(var.set_limit(config[CONF_MAX_PER_HOUR]))
    cg.add(var.set_max_code(config[CONF_MAX_CODE]))
