"""Early reset of CC1101 radio modules (ESPHome external component).

A CC1101 keeps its state when the ESP32 restarts: a module that was transmitting stays in transmit mode. Its data
input GDO0 is then no longer guaranteed to be driven, so the module can send a carrier until it is reset. The
component "cc1101" resets the modules in its setup, but this setup is not reached in the safe mode of ESPHome.

This component resets the modules at the very beginning of the generated setup(), before the check for the safe mode
and before Wi-Fi, Ethernet and Bluetooth. It uses plain GPIO functions; afterwards the components "spi", "cc1101" and
"remote_transmitter" configure the same pins as usual. The pins are therefore not reserved here; they are compared with
the configuration of these components instead.
"""
import re

import esphome.codegen as cg
import esphome.config_validation as cv
from esphome.const import (
    CONF_CLK_PIN,
    CONF_CS_PIN,
    CONF_MISO_PIN,
    CONF_MOSI_PIN,
    CONF_NUMBER,
    CONF_PIN,
)
from esphome.core import CoroPriority, coroutine_with_priority
import esphome.final_validate as fv

CODEOWNERS = []
DEPENDENCIES = ["esp32", "spi", "cc1101", "remote_transmitter"]

CONF_GDO0_PIN = "gdo0_pin"
CONF_MODULES = "modules"

early_reset_ns = cg.esphome_ns.namespace("cc1101_early_reset")
Module = early_reset_ns.struct("Module")


def _pin(value):
    match = re.fullmatch(r"GPIO(\d{1,2})", str(value))
    if match is None or int(match[1]) > 48:
        raise cv.Invalid("a pin in the form GPIO5 is required")
    return int(match[1])


CONFIG_SCHEMA = cv.Schema(
    {
        cv.Required(CONF_CLK_PIN): _pin,
        cv.Required(CONF_MISO_PIN): _pin,
        cv.Required(CONF_MOSI_PIN): _pin,
        cv.Required(CONF_MODULES): cv.All(
            cv.ensure_list(
                cv.Schema(
                    {
                        cv.Required(CONF_CS_PIN): _pin,
                        cv.Required(CONF_GDO0_PIN): _pin,
                    }
                )
            ),
            cv.Length(min=1, max=4),
        ),
    }
)


def _final_validate(config):
    full = fv.full_config.get()
    buses = {
        tuple(
            bus.get(key, {}).get(CONF_NUMBER)
            for key in (CONF_CLK_PIN, CONF_MISO_PIN, CONF_MOSI_PIN)
        )
        for bus in full["spi"]
    }
    if (config[CONF_CLK_PIN], config[CONF_MISO_PIN], config[CONF_MOSI_PIN]) not in buses:
        raise cv.Invalid("clk_pin, miso_pin and mosi_pin differ from the component spi")
    selects = sorted(module[CONF_CS_PIN][CONF_NUMBER] for module in full["cc1101"])
    if sorted(module[CONF_CS_PIN] for module in config[CONF_MODULES]) != selects:
        raise cv.Invalid("the cs_pin entries differ from the component cc1101")
    senders = {
        entry[CONF_PIN][CONF_NUMBER] for entry in full.get("remote_transmitter", [])
    }
    if not {module[CONF_GDO0_PIN] for module in config[CONF_MODULES]} <= senders:
        raise cv.Invalid("a gdo0_pin is not the pin of a remote_transmitter")
    return config


FINAL_VALIDATE_SCHEMA = _final_validate


# Priority PLATFORM: the call is placed in front of all components and of the early return of "safe_mode".
@coroutine_with_priority(CoroPriority.PLATFORM)
async def to_code(config):
    modules = [
        cg.StructInitializer(
            Module, ("cs", module[CONF_CS_PIN]), ("gdo0", module[CONF_GDO0_PIN])
        )
        for module in config[CONF_MODULES]
    ]
    cg.add(
        early_reset_ns.reset_modules(
            config[CONF_CLK_PIN],
            config[CONF_MISO_PIN],
            config[CONF_MOSI_PIN],
            cg.ArrayInitializer(*modules),
        )
    )
