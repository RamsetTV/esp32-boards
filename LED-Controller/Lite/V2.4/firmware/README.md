# Firmware – LED-Controller Lite V2.4

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

**Status:** This revision has not been built. For this reason these settings have not been tested on it. The pin assignment is identical to the built V2.0.

## Ready-made firmware images

| File | Use |
|---|---|
| `LED-Controller-Lite_V2.4_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. |
| `LED-Controller-Lite_V2.4_WLED-16.0.1_update.bin` | Update of a board on which WLED is already running. The file is installed through the WLED web interface (manual OTA update). |

The images were built from the files in this folder with WLED 16.0.1. The optional patch is not included. The images contain no WiFi data, no MQTT data and no personal configuration.

**This revision has not been built. The images have not been installed on a board.**

First installation with esptool: `esptool --chip esp32 write-flash 0x0 LED-Controller-Lite_V2.4_WLED-16.0.1_full.bin`

## Files

| File | Purpose |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in German. |

The settings contain no WiFi data, no MQTT data and no personal configuration. WLED asks for the WiFi data at the first start.

## How to build the firmware

The files were built and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`).

1. Download the WLED source code in this version.
2. Apply the patches in the WLED folder, for example with `git apply patches/ina226_shunt_microohm.patch` or with `patch -p1`.
3. Copy `platformio_override.ini` into the WLED folder.
4. Build the firmware with PlatformIO: `pio run -e led_controller_lite`
5. Install the firmware the first time through USB. Later updates are possible through the WLED web interface (manual OTA update).

## Pin assignment (identical for V2.0 to V2.5)

| Function | GPIO |
|---|---|
| LED output 1 / 2 / 3 / 4 | 23 / 27 / 4 / 13 |
| Push button | 34 |
| Infrared receiver | 35 |
| I2C SDA / SCL (INA226 at address 0x40, pin header J11) | 21 / 22 |
| Microphone INMP441: SD / WS / SCK | 33 / 25 / 26 |
| Motion sensor (pin header J11) | 15 |
| Temperature sensor | 14 |
| Fan: PWM / speed signal | 32 / 39 |

## Settings after the first start

- **LED Preferences:** set the type, the length and the colour order of your LED strips. Outputs 3 and 4 can be added there as additional outputs.
- **Brightness limiter:** it has the default value of WLED. Set it to a value that matches your power supply.
- **Current measurement:** from V2.1 the INA226 has separate measuring lines to the measuring resistor. The default value is the nominal value of 1.0 mΩ. To check it, compare the current that WLED displays with a multimeter.
