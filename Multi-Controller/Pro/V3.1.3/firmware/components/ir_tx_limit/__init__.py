"""Send-time limit for an infrared transmitter (ESPHome external component).

Sits between everything that sends infrared codes and a remote_transmitter: it counts the send
time and refuses a code that would exceed one of the two limits. It is used in place of the
remote_transmitter (transmitter_id of actions, remote_transmitter_id of ir_rf_proxy), so codes
sent by Home Assistant are counted as well.
"""
import esphome.codegen as cg
from esphome.components import remote_base, remote_transmitter
from esphome.components.remote_transmitter import CONF_NON_BLOCKING
import esphome.config_validation as cv
from esphome.const import CONF_CARRIER_DUTY_PERCENT, CONF_ID
import esphome.final_validate as fv

CODEOWNERS = []
DEPENDENCIES = ["esp32", "remote_transmitter"]

CONF_TRANSMITTER_ID = "transmitter_id"
CONF_MAX_PER_MINUTE = "max_per_minute"
CONF_MAX_PER_10_MINUTES = "max_per_10_minutes"

ir_tx_limit_ns = cg.esphome_ns.namespace("ir_tx_limit")
IrTxLimit = ir_tx_limit_ns.class_(
    "IrTxLimit", remote_base.RemoteTransmitterBase, cg.Component
)

CONFIG_SCHEMA = cv.Schema(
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
    }
).extend(cv.COMPONENT_SCHEMA)


def _final_validate(config) -> None:
    transmitter = fv.get_declaring_config(config[CONF_TRANSMITTER_ID])
    if transmitter.get(CONF_CARRIER_DUTY_PERCENT) in (0, 100):
        raise cv.Invalid("ir_tx_limit needs an infrared transmitter (carrier 1..99 %)")
    if not transmitter.get(CONF_NON_BLOCKING):
        raise cv.Invalid("ir_tx_limit needs a transmitter with non_blocking: true")


FINAL_VALIDATE_SCHEMA = _final_validate


async def to_code(config) -> None:
    transmitter = await cg.get_variable(config[CONF_TRANSMITTER_ID])
    var = cg.new_Pvariable(config[CONF_ID], transmitter)
    await cg.register_component(var, config)
    cg.add(var.set_max_per_minute(config[CONF_MAX_PER_MINUTE]))
    cg.add(var.set_max_per_10_minutes(config[CONF_MAX_PER_10_MINUTES]))
