# Firmware for LED-Controller Lite V2.0

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** a firmware with these pins, extensions and patches has been operated on V2.0 (WLED 16.0.1). The settings file here uses default values: SK6812 RGBW, 30 LEDs per output and the default brightness limiter of WLED. With these default values the firmware has been compiled (see the images below). It has not been installed on a board yet.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature and PWM_fan) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. The label of the diagnostic line is in German (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in German. |

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1. The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Lite_V2.0_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `11d52290a7100dd986de268087ec62e2685ef3546413de23b641cd21cc7096a8` |
| `LED-Controller-Lite_V2.0_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Lite`) | `a851bfe3348f83d07807bb8a401ec03ab56200357e6862670ca77d370020c993` |

**The images have not been installed on a board yet.**

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC.

**V2.0:** the part U12 does not block reverse current (see [Known issues of V2.0](../../README.md#known-issues-of-v20)). USB is disconnected before the 12 to 24 V supply is switched off.

1. The ESP32 DevKitC is connected to the computer with a USB cable.
2. The file `LED-Controller-Lite_V2.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32 write-flash 0x0 LED-Controller-Lite_V2.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page. Outputs 3 and 4 can be added there as additional outputs.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply.
- **Infrared receiver:** GPIO 35 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote". At the first start it is set to "Remote disabled".
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".
- **Current measurement:** without a correction, V2.0 displays values that are too high. The default value of 1.66 mΩ was determined on one board. Calibration of each board: new resistor value = resistor value set in WLED (default 1.66 mΩ) × current displayed by WLED / current measured with a multimeter. The value is entered in WLED under Usermods → INA226 → ShuntResistor (in mΩ; with the patch, decimal places are possible).

## Update

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Lite_V2.0_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`).

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch` and `temperature_sensor_clone.patch` are applied there, for example with `git apply patches/ina226_shunt_microohm.patch` or with `patch -p1 < patches/ina226_shunt_microohm.patch`. The patch `optional_ir_code_display.patch` is optional and is not contained in the ready-made images.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_lite`
5. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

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
