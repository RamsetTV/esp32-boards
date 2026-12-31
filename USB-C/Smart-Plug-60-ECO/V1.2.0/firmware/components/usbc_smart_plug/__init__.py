"""USB-C Smart Plug: protection logic of the board (current, voltage, temperature), INA237 and driver pin.

Status: compiled, not tested on real hardware.
"""

import esphome.codegen as cg
from esphome.components import i2c, output, sensor, text_sensor
from esphome.components.esphome.ota import ESPHomeOTAComponent
import esphome.config_validation as cv
from esphome.const import CONF_ID

DEPENDENCIES = ["i2c", "esp32"]
AUTO_LOAD = ["sensor", "text_sensor", "output"]

usbc_smart_plug_ns = cg.esphome_ns.namespace("usbc_smart_plug")
UsbcSmartPlug = usbc_smart_plug_ns.class_("UsbcSmartPlug", cg.Component, i2c.I2CDevice)
core_ns = cg.global_ns.namespace("smart_plug")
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

# Order = order of the fields in smart_plug::Config (smart_plug_core.h)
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
    "adc_config": cv.All(cv.hex_uint16_t, cv.one_of(0xFB69, 0xF7D0, 0xF790)),
    "on_check": cv.int_range(100, 1000),
    "drop_ohm": _number(0, 0.1),
}
# Boards with two TMP112 at the connectors (Smart Plug 100 / 240 from V1.1). t_self: see the board file.
TWO_SENSORS = {
    "two_sensors": cv.boolean,
    "tmp_error": _number(0, 5),
    "tmp_line": LINE_SCHEMA,
    "i_limit_no_fan": _number(0.5, 5.15),
}
# Boards for more than 20 V (Smart Plug 240): limits while the setting "Allow more than 20 V" is off
UP_TO_20V = {
    "v_trip_20": _number(22.3, 23),
    "v_over_adc_20": _number(22.3, 25),
}


def _check(config):
    lim = config["limits"]
    if not lim["t_back"] < lim["t_warn"] < lim["t_off"]:
        raise cv.Invalid("t_back < t_warn < t_off is required")
    if not lim["t_hw"] >= lim["t_off"] + 10:
        raise cv.Invalid("t_hw must be at least 10 above t_off")
    if lim.get("two_sensors") and not {"tmp_error", "tmp_line"} <= set(lim):
        raise cv.Invalid("two_sensors needs tmp_error and tmp_line")
    if not lim.get("two_sensors") and "adc_ntc" not in config:
        raise cv.Invalid("adc_ntc is required without two_sensors")
    # Highest values of the boards with two sensors. A measurement never allows more than this.
    if lim.get("two_sensors") and (lim["t_off"] > 70 or lim["i_limit"] > 5.15 or lim["tmp_error"] < 0.5):
        raise cv.Invalid("two_sensors: at most t_off 70 and i_limit 5.15, at least tmp_error 0.5")
    if lim.get("two_sensors") and lim["t_self"] < 0.68:
        raise cv.Invalid("contact_heating must be at least 0.68")
    if "fan" in config and not 0 < lim.get("i_limit_no_fan", 0) < lim["i_limit"]:
        raise cv.Invalid("a board with a fan needs i_limit_no_fan below i_limit")
    if config.get("fan", {}).get("tachometer") and "tach_pin" not in config["fan"]:
        raise cv.Invalid("tachometer needs tach_pin")
    if not lim["i_limit"] < lim["i_trip"]:
        raise cv.Invalid("i_limit must be below i_trip")
    if lim["i_trip"] * lim["shunt_ohm"] > 0.0368:
        raise cv.Invalid("i_trip is above 90 % of the measuring range (40.96 mV)")
    if not lim["v_on_max"] < lim["v_trip"] <= lim["v_over_adc"]:
        raise cv.Invalid("v_on_max < v_trip <= v_over_adc is required")
    if lim["v_trip"] > 23 and not set(UP_TO_20V) <= set(lim):
        raise cv.Invalid("a board for more than 20 V needs v_trip_20 and v_over_adc_20")
    if "v_trip_20" in lim and not lim["v_on_max"] < lim["v_trip_20"] <= lim.get("v_over_adc_20", 0):
        raise cv.Invalid("v_on_max < v_trip_20 <= v_over_adc_20 is required")
    return config


CONFIG_SCHEMA = cv.All(
    cv.Schema(
        {
            cv.GenerateID(): cv.declare_id(UsbcSmartPlug),
            cv.Required("driver_pin"): cv.int_range(0, 21),
            cv.Required("trip_pin"): cv.int_range(0, 21),
            cv.Required("adc_a"): cv.use_id(sensor.Sensor),
            cv.Required("adc_b"): cv.use_id(sensor.Sensor),
            cv.Optional("adc_ntc"): cv.use_id(sensor.Sensor),
            cv.Optional("fan"): cv.Schema(
                {
                    cv.Required("enable_pin"): cv.int_range(0, 21),
                    cv.Required("voltage"): cv.use_id(output.FloatOutput),
                    cv.Optional("tach_pin"): cv.int_range(0, 21),
                    cv.Optional("tachometer", default=True): cv.boolean,
                }
            ),
            cv.Optional("ota"): cv.use_id(ESPHomeOTAComponent),
            cv.Required("led"): cv.use_id(output.FloatOutput),
            cv.Required("text_state"): cv.use_id(text_sensor.TextSensor),
            cv.Required("text_message"): cv.use_id(text_sensor.TextSensor),
            cv.Required("text_direction"): cv.use_id(text_sensor.TextSensor),
            cv.Required("limits"): cv.Schema(
                {cv.Required(k): v for k, v in LIMITS.items()} | {cv.Optional(k): v for k, v in (TWO_SENSORS | UP_TO_20V).items()}
            ),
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
    # Constant for the function that runs before the program is set up, see usbc_smart_plug.cpp
    cg.add_define("USBC_SMART_PLUG_DRIVER_PIN", config["driver_pin"])
    if "ota" in config:
        cg.add(var.set_ota(await cg.get_variable(config["ota"])))
    adc = [await cg.get_variable(config[k]) if k in config else cg.nullptr for k in ("adc_a", "adc_b", "adc_ntc")]
    cg.add(var.set_adc(*adc))
    if "fan" in config:
        fan = config["fan"]
        cg.add(var.set_fan(fan["enable_pin"], await cg.get_variable(fan["voltage"]), fan["tach_pin"] if fan["tachometer"] else -1))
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
    fields.sort(key=lambda f: (list(LIMITS) + list(TWO_SENSORS) + list(UP_TO_20V)).index(f[0]))
    cg.add(var.set_config(cg.StructInitializer(Config, *fields)))
