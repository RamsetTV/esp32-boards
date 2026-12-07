# Firmware for LED-Controller Mini V2.1

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it. The pin assignment is identical for V2.1 to V2.6.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2 and Temperature) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. The label of the diagnostic line is in German (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in German. |

The patches are the same files as in the `firmware` folders of the LED-Controller Lite.

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32s3dev_8MB_qspi` of WLED, 8 MB flash and 2 MB PSRAM as on the module ESP32-S3-WROOM-1-N8R2). The optional patch is not included. The images are the same for V2.1 to V2.6 and are stored once, in the `firmware` folder of revision [V2.6](../../V2.6/firmware/README.md).

| File | Use | SHA256 |
|---|---|---|
| [`LED-Controller-Mini_V2.6_WLED-16.0.1_full.bin`](../../V2.6/firmware/LED-Controller-Mini_V2.6_WLED-16.0.1_full.bin) | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `3f3f02e63b8ef6e6d2e5e7fe0b7874241310946b43c5c2c10503a7c70834247a` |
| [`LED-Controller-Mini_V2.6_WLED-16.0.1_update.bin`](../../V2.6/firmware/LED-Controller-Mini_V2.6_WLED-16.0.1_update.bin) | Update of a board on which this firmware is already running (release name `LED-Controller_Mini`) | `a2c8444de24ade6c9adf6a1eda5b74284323e7ee11017075d6014c7c5fb63bd6` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port.

**V2.1:** the part U12 does not block reverse current (see [Known issues](../../README.md#known-issues)). During the installation through USB, no LED strip should be connected to the board.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Mini_V2.6_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Mini_V2.6_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW2 is held.
2. The RESET button SW3 is pressed and released. The ESP32-S3 then starts in download mode.
3. The BOOT button SW2 is released.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply.
- **Infrared receiver:** GPIO 11 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote". At the first start it is set to "Remote disabled".
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".
- **Current measurement:** the INA226 has separate measuring lines to the measuring resistor. The default value is the nominal value of 1.0 mΩ. It is checked by comparing the current that WLED displays with the current measured with a multimeter.

## Update

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Mini_V2.6_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`).

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch` and `temperature_sensor_clone.patch` are applied there, for example with `git apply patches/ina226_shunt_microohm.patch` or with `patch -p1 < patches/ina226_shunt_microohm.patch`. The patch `optional_ir_code_display.patch` is optional and is not contained in the ready-made images.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_mini`
5. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

The full image is made from the build results with esptool 5 or later (with esptool 4 the command is `merge_bin`). The files `bootloader.bin`, `partitions.bin` and `firmware.bin` are in the folder `.pio/build/led_controller_mini` of the WLED folder. The file `boot_app0.bin` is in the folder `tools/partitions` of the PlatformIO package `framework-arduinoespressif32`. Command: `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

## Pin assignment (identical for V2.1 to V2.6)

| Function | GPIO |
|---|---|
| LED output 1 / 2 | 4 / 5 |
| Push button (BOOT button SW2) | 0 |
| Infrared receiver (socket J4) | 11 |
| I2C SDA / SCL (INA226 at address 0x40, pin header J11) | 8 / 9 |
| Microphone INMP441: SD / WS / SCK | 12 / 13 / 14 |
| Motion sensor (pin header J11, pin 5) | 15 |
| Temperature sensor U17 | 10 |
| USB D− / D+ (onboard USB-C port) | 19 / 20 |
