"""USB-C Guard: protection logic of the board (current, voltage, temperature), INA237 and driver pin.

Status: compiled, not tested on real hardware.
"""

import esphome.codegen as cg
from esphome.components import i2c, output, sensor, text_sensor
import esphome.config_validation as cv
from esphome.const import CONF_ID

DEPENDENCIES = ["i2c", "esp32"]
AUTO_LOAD = ["sensor", "text_sensor", "output"]

usbc_guard_ns = cg.esphome_ns.namespace("usbc_guard")
UsbcGuard = usbc_guard_ns.class_("UsbcGuard", cg.Component, i2c.I2CDevice)
core_ns = cg.global_ns.namespace("guard")
Config = core_ns.struct("Config")
Line = core_ns.struct("Line")
ChipMode = core_ns.enum("ChipMode")
CHIP_MODES = {
    "off": ChipMode.CHIP_OFF,
    "fallback": ChipMode.CHIP_FALLBACK,
    "always": ChipMode.CHIP_ALWAYS,
}


def _number(low, high):
    return cv.All(cv.float_, cv.Range(min=low, max=high))


LINE_SCHEMA = cv.Schema(
    {
        cv.Required("k0"): _number(-20, 40),
        cv.Required("k1"): _number(0, 5),
    }
)

# Order = order of the fields in guard::Config (guard_core.h)
LIMITS = {
    "divider": _number(10, 40),
    "v_present": _number(2, 4),
    "v_dead": _number(0.3, 0.8),
    "v_on_max": _number(5, 22),
    "v_over_adc": _number(20, 56),
    "shunt_ohm": _number(0.001, 0.01),
    "i_limit": _number(0.5, 5.5),
    "i_trip": _number(1, 10),
    "v_trip": _number(20, 53),
    "t_chip_trip": _number(50, 90),
    "t_hw": _number(75, 90),
    "t_warn": _number(40, 70),
    "t_off": _number(40, 70),
    "t_back": _number(30, 69),
    "t_self": _number(0.6, 2),
    "i_factor": _number(1, 1.1),
    "ntc_vref": _number(3.1, 3.5),
    "ntc_error": _number(0, 10),
    "ntc_line1": LINE_SCHEMA,
    "ntc_line2": LINE_SCHEMA,
    "chip_mode": cv.enum(CHIP_MODES, lower=True),
    "chip_error": _number(0, 10),
    "chip_line": LINE_SCHEMA,
    "cold_line": LINE_SCHEMA,
    # 1052 us per value with an average of 4, or 4120 us shunt / 280 us bus / 150 us temperature
    "adc_config": cv.All(cv.hex_uint16_t, cv.one_of(0xFB69, 0xF7D0)),
    "on_check": cv.int_range(100, 1000),
    "drop_ohm": _number(0, 0.1),
}


def _check(config):
    lim = config["limits"]
    if not lim["t_back"] < lim["t_warn"] < lim["t_off"]:
        raise cv.Invalid("t_back < t_warn < t_off is required")
    if not lim["t_hw"] >= lim["t_off"] + 10:
        raise cv.Invalid("t_hw must be at least 10 above t_off")
    if not lim["i_limit"] < lim["i_trip"]:
        raise cv.Invalid("i_limit must be below i_trip")
    if lim["i_trip"] * lim["shunt_ohm"] > 0.0368:
        raise cv.Invalid("i_trip is above 90 % of the measuring range (40.96 mV)")
    if not lim["v_on_max"] < lim["v_trip"] <= lim["v_over_adc"]:
        raise cv.Invalid("v_on_max < v_trip <= v_over_adc is required")
    return config


CONFIG_SCHEMA = cv.All(
    cv.Schema(
        {
            cv.GenerateID(): cv.declare_id(UsbcGuard),
            cv.Required("driver_pin"): cv.int_range(0, 21),
            cv.Required("trip_pin"): cv.int_range(0, 21),
            cv.Required("adc_a"): cv.use_id(sensor.Sensor),
            cv.Required("adc_b"): cv.use_id(sensor.Sensor),
            cv.Required("adc_ntc"): cv.use_id(sensor.Sensor),
            cv.Required("led"): cv.use_id(output.FloatOutput),
            cv.Required("text_state"): cv.use_id(text_sensor.TextSensor),
            cv.Required("text_message"): cv.use_id(text_sensor.TextSensor),
            cv.Required("text_direction"): cv.use_id(text_sensor.TextSensor),
            cv.Required("limits"): cv.Schema({cv.Required(k): v for k, v in LIMITS.items()}),
        }
    )
    .extend(cv.COMPONENT_SCHEMA)
    .extend(i2c.i2c_device_schema(0x40)),
    _check,
)


async def to_code(config):
    var = cg.new_Pvariable(config[CONF_ID])
    await cg.register_component(var, config)
    await i2c.register_i2c_device(var, config)
    cg.add(var.set_pins(config["driver_pin"], config["trip_pin"]))
    cg.add(var.set_adc(*[await cg.get_variable(config[k]) for k in ("adc_a", "adc_b", "adc_ntc")]))
    cg.add(var.set_led(await cg.get_variable(config["led"])))
    cg.add(
        var.set_texts(
            *[await cg.get_variable(config[k]) for k in ("text_state", "text_message", "text_direction")]
        )
    )
    fields = []
    for key, value in config["limits"].items():
        if key.endswith(("line", "line1", "line2")):
            value = cg.StructInitializer(Line, ("k0", value["k0"]), ("k1", value["k1"]))
        fields.append((key, value))
    fields.sort(key=lambda f: list(LIMITS).index(f[0]))
    cg.add(var.set_config(cg.StructInitializer(Config, *fields)))
