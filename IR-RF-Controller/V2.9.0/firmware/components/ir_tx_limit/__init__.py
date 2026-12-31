"""Send-time limit for an infrared transmitter (ESPHome external component).

Sits between everything that sends infrared codes and a remote_transmitter: it counts the send
time and refuses a code that would exceed one of the two limits. It is used in place of the
remote_transmitter (transmitter_id of actions, remote_transmitter_id of ir_rf_proxy), so codes
sent by Home Assistant are counted as well.

With enable_pin, a current limiter in front of the LEDs is switched on only while a code is sent. The enable
signal is a pulse of the RMT peripheral with a fixed length of at most 1 s; it ends without the processor. It needs one
RMT transmit channel. Codes without a carrier or with a carrier below 30 kHz are refused, because the LEDs would be on
longer than the current limiter allows. fault_pin is the open-drain fault output of the limiter (low = switched off by a fault).
"""
from esphome import pins
import esphome.codegen as cg
from esphome.components import remote_base, remote_transmitter
from esphome.components.remote_transmitter import CONF_NON_BLOCKING
import esphome.config_validation as cv
from esphome.const import (
    CONF_CARRIER_DUTY_PERCENT,
    CONF_ENABLE_PIN,
    CONF_ID,
    CONF_INVERTED,
)
import esphome.final_validate as fv

CODEOWNERS = []
DEPENDENCIES = ["esp32", "remote_transmitter"]

CONF_TRANSMITTER_ID = "transmitter_id"
CONF_MAX_PER_MINUTE = "max_per_minute"
CONF_MAX_PER_10_MINUTES = "max_per_10_minutes"
CONF_FAULT_PIN = "fault_pin"

# The series resistor and the capacitors behind the current limiter are designed for this duty cycle: the peak current
# through the limiter stays below its lowest limit. From about 22 % on the limiter could switch off.
MAX_DUTY_PERCENT = 19

ir_tx_limit_ns = cg.esphome_ns.namespace("ir_tx_limit")
IrTxLimit = ir_tx_limit_ns.class_(
    "IrTxLimit", remote_base.RemoteTransmitterBase, cg.Component
)


def _not_inverted(value):
    if value.get(CONF_INVERTED):
        raise cv.Invalid("inverted is not supported here")
    return value


def _fault_needs_enable(config):
    if CONF_FAULT_PIN in config and CONF_ENABLE_PIN not in config:
        raise cv.Invalid("fault_pin needs enable_pin")
    return config


CONFIG_SCHEMA = cv.All(
    cv.Schema(
    {
        cv.GenerateID(): cv.declare_id(IrTxLimit),
        cv.Required(CONF_TRANSMITTER_ID): cv.use_id(
            remote_transmitter.RemoteTransmitterComponent
        ),
        cv.Optional(CONF_MAX_PER_MINUTE, default="30s"): cv.All(
            cv.positive_time_period_milliseconds,
            cv.Range(max=cv.TimePeriod(seconds=60)),
        ),
        cv.Optional(CONF_MAX_PER_10_MINUTES, default="60s"): cv.All(
            cv.positive_time_period_milliseconds,
            cv.Range(max=cv.TimePeriod(seconds=600)),
        ),
        cv.Optional(CONF_ENABLE_PIN): cv.All(
            pins.internal_gpio_output_pin_schema, _not_inverted
        ),
        # the output of the limiter is an open drain and the board has no pull-up: use the internal one
        cv.Optional(CONF_FAULT_PIN): cv.All(
            pins.internal_gpio_input_pullup_pin_schema, _not_inverted
        ),
    }
    ).extend(cv.COMPONENT_SCHEMA),
    _fault_needs_enable,
)


def _final_validate(config) -> None:
    transmitter = fv.get_declaring_config(config[CONF_TRANSMITTER_ID])
    if transmitter.get(CONF_CARRIER_DUTY_PERCENT) in (0, 100):
        raise cv.Invalid("ir_tx_limit needs an infrared transmitter (carrier 1..99 %)")
    if not transmitter.get(CONF_NON_BLOCKING):
        raise cv.Invalid("ir_tx_limit needs a transmitter with non_blocking: true")
    if CONF_ENABLE_PIN in config and transmitter[CONF_CARRIER_DUTY_PERCENT] > MAX_DUTY_PERCENT:
        raise cv.Invalid(
            f"with enable_pin the carrier duty cycle must not exceed {MAX_DUTY_PERCENT} %"
        )


FINAL_VALIDATE_SCHEMA = _final_validate


async def to_code(config) -> None:
    transmitter = await cg.get_variable(config[CONF_TRANSMITTER_ID])
    var = cg.new_Pvariable(config[CONF_ID], transmitter)
    await cg.register_component(var, config)
    cg.add(var.set_max_per_minute(config[CONF_MAX_PER_MINUTE]))
    cg.add(var.set_max_per_10_minutes(config[CONF_MAX_PER_10_MINUTES]))
    if CONF_ENABLE_PIN in config:
        cg.add(var.set_enable_pin(await cg.gpio_pin_expression(config[CONF_ENABLE_PIN])))
    if CONF_FAULT_PIN in config:
        cg.add(var.set_fault_pin(await cg.gpio_pin_expression(config[CONF_FAULT_PIN])))
