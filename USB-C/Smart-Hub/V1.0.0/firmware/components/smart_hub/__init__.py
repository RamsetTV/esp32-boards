"""Smart Hub: control and protection logic of the board (four USB-C ports, converters, fan, power supply).

Status: compiled, not tested on real hardware.
"""

import esphome.codegen as cg
from esphome.components import i2c, sensor, text_sensor
import esphome.config_validation as cv
from esphome.const import CONF_ID

DEPENDENCIES = ["i2c", "esp32"]
AUTO_LOAD = ["sensor", "text_sensor"]

smart_hub_ns = cg.esphome_ns.namespace("smart_hub")
SmartHub = smart_hub_ns.class_("SmartHub", cg.Component)
Config = cg.global_ns.namespace("hub").struct("Config")


def _number(low, high):
    return cv.All(cv.float_, cv.Range(min=low, max=high))


SENSORS = ("adc_ntc_a", "adc_ntc_b", "adc_ntc_hub", "adc_ntc_c", "adc_ntc_d")  # order as hub::SENSORS


def _five(low, high):
    return cv.All(cv.ensure_list(_number(low, high)), cv.Length(min=5, max=5))


RELEASED = 2.3  # A per port, calculated for the board without heatsinks

# Order = order of the fields in hub::Config (hub_core.h)
LIMITS = {
    "shunt_in": _number(0.001, 0.02),
    "shunt_port": _number(0.001, 0.05),
    "i_port_max": _number(0.5, 3.0),  # the current limiter of the ports starts at 3.16 A
    "i_port_nofan": _number(0.3, 0.9),
    "p_ports_max": _number(5, 62),
    "efficiency": _number(0.7, 0.95),
    "p_own": _number(0.5, 5),
    "vin_min": _number(8.5, 19),
    "v_rail_min": _number(4.5, 5.0),
    "v_rail_max": _number(5.2, 5.4),
    "ntc_pullup": _number(1000, 20000),
    "ntc_vref": _number(3.1, 3.5),
    "t1": _five(40, 80),
    "t2": _five(40, 85),
    "t3": _five(40, 90),
    "t_hyst": _number(2, 15),
    "fan_rpm_min": _number(300, 5000),
    "t_fan_on": _number(30, 60),
    "i_fan_on": _number(0.1, 0.9),
}


def _check(config):
    lim = config["limits"]
    for k in range(5):
        if not lim["t1"][k] < lim["t2"][k] < lim["t3"][k]:
            raise cv.Invalid("t1 < t2 < t3 is required for every sensor")
    if lim["i_port_max"] > RELEASED and not config["temperatures_measured"]:
        raise cv.Invalid(f"more than {RELEASED} A per port needs a temperature measurement on the built board (temperatures_measured)")
    if config["fan_rpm_max"] <= lim["fan_rpm_min"]:
        raise cv.Invalid("fan_rpm_max must be above fan_rpm_min")
    if config["data"] and ("i2c_hub_id" not in config or "adc_host" not in config):
        raise cv.Invalid("the variant with USB data needs i2c_hub_id and adc_host")
    return config


TEXT = cv.use_id(text_sensor.TextSensor)
CONFIG_SCHEMA = cv.All(
    cv.Schema(
        {
            cv.GenerateID(): cv.declare_id(SmartHub),
            cv.Required("data"): cv.boolean,
            cv.Required("i2c_id"): cv.use_id(i2c.I2CBus),
            cv.Optional("i2c_hub_id"): cv.use_id(i2c.I2CBus),
            **{cv.Required(k): cv.use_id(sensor.Sensor) for k in SENSORS},
            cv.Optional("adc_host"): cv.use_id(sensor.Sensor),
            cv.Optional("temperatures_measured", default=False): cv.boolean,
            cv.Required("fan_pulses"): cv.int_range(1, 4),
            cv.Required("fan_rpm_max"): _number(1000, 14000),
            cv.Required("text_message"): TEXT,
            cv.Required("text_supply"): TEXT,
            cv.Optional("text_host"): TEXT,
            cv.Required("text_ports"): cv.All(cv.ensure_list(TEXT), cv.Length(min=4, max=4)),
            cv.Optional("text_data"): cv.All(cv.ensure_list(TEXT), cv.Length(min=4, max=4)),
            cv.Required("limits"): cv.Schema({cv.Required(k): v for k, v in LIMITS.items()}),
        }
    ).extend(cv.COMPONENT_SCHEMA),
    _check,
)


async def to_code(config):
    var = cg.new_Pvariable(config[CONF_ID])
    await cg.register_component(var, config)
    data = config["data"]
    bus_hub = await cg.get_variable(config["i2c_hub_id"]) if data else cg.nullptr
    cg.add(var.set_buses(await cg.get_variable(config["i2c_id"]), bus_hub))
    for n, k in enumerate(SENSORS):
        cg.add(var.set_adc(n, await cg.get_variable(config[k])))
    if data:
        cg.add(var.set_adc(len(SENSORS), await cg.get_variable(config["adc_host"])))
    cg.add(var.set_fan_data(config["fan_pulses"], config["fan_rpm_max"]))
    cg.add(var.set_text_message(await cg.get_variable(config["text_message"])))
    cg.add(var.set_text_supply(await cg.get_variable(config["text_supply"])))
    if data and "text_host" in config:
        cg.add(var.set_text_host(await cg.get_variable(config["text_host"])))
    for n in range(4):
        text_data = await cg.get_variable(config["text_data"][n]) if data and "text_data" in config else cg.nullptr
        cg.add(var.set_port_texts(n, await cg.get_variable(config["text_ports"][n]), text_data))
    lim = config["limits"]
    fields = [(k, cg.ArrayInitializer(*lim[k]) if isinstance(lim[k], list) else lim[k]) for k in LIMITS]
    cg.add(var.set_config(cg.StructInitializer(Config, *fields, ("data", data))))
