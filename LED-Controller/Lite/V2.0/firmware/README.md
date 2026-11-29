# Firmware – LED-Controller Lite V2.0

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

**Status:** A firmware with these pins, extensions and patches is in use on the built V2.0 (WLED 16.0.1). For the publication the settings file was changed to neutral default values (SK6812 RGBW, 30 LEDs per output, the default brightness limiter of WLED). With these neutral values the firmware has been built (see the images below). It has not been installed on a board yet.

## Ready-made firmware images

| File | Use |
|---|---|
| `LED-Controller-Lite_V2.0_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. |
| `LED-Controller-Lite_V2.0_WLED-16.0.1_update.bin` | Update of a board on which WLED is already running. The file is installed through the WLED web interface (manual OTA update). |

The images were built from the files in this folder with WLED 16.0.1. The optional patch is not included. The images contain no WiFi data, no MQTT data and no personal configuration.

**The images have not been installed on a board yet.**

First installation with esptool: `esptool --chip esp32 write-flash 0x0 LED-Controller-Lite_V2.0_WLED-16.0.1_full.bin`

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
- **Current measurement:** without a correction, V2.0 displays values that are too high. The default value of 1.66 mΩ was determined on one board. Calibration of your own board: resistor value = 1.0 mΩ × current displayed by WLED / current measured with a multimeter. Enter the value in WLED under Usermods → INA226 → ShuntResistor (in mΩ; with the patch, decimal places are possible).
