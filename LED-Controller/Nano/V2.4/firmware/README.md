# Firmware for LED-Controller Nano V2.4

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it. The pin assignment is identical for V2.1 to V2.5.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board and the default LED strip type SK6812 RGBW. The Nano uses no WLED extensions (usermods) and no patches. |

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32c3dev` of WLED, 4 MB flash as on the module ESP32-C3-MINI-1-N4). The images are the same for V2.1 to V2.5 and are stored once, in the `firmware` folder of revision [V2.5](../../V2.5/firmware/README.md).

| File | Use | SHA256 |
|---|---|---|
| [`LED-Controller-Nano_V2.5_WLED-16.0.1_full.bin`](../../V2.5/firmware/LED-Controller-Nano_V2.5_WLED-16.0.1_full.bin) | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `1bae1d032a2aad2047043149ac8f53a678ffa279e647905d9c674df4dc20fe79` |
| [`LED-Controller-Nano_V2.5_WLED-16.0.1_update.bin`](../../V2.5/firmware/LED-Controller-Nano_V2.5_WLED-16.0.1_update.bin) | Update of a board on which this firmware is already running (release name `LED-Controller_Nano`) | `5eb5364958b8e14f160305682941cc9d33fa15baf813925d024362cefe6821b5` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Nano_V2.5_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.5_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-C3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). The Nano has no reset button. This procedure is derived from the circuit and not yet tested on a board.

1. The USB cable and the supply are disconnected.
2. The BOOT button SW1 is held while the USB cable is connected. The ESP32-C3 then starts in download mode.
3. The BOOT button SW1 is released.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strip are set on this settings page.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply.

## Update

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Nano_V2.5_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`).

1. The WLED source code is downloaded in this version.
2. The file `platformio_override.ini` is copied into the WLED folder.
3. The firmware is built with PlatformIO: `pio run -e led_controller_nano`
4. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

The full image is made from the build results with esptool 5 or later (with esptool 4 the command is `merge_bin`). The files `bootloader.bin`, `partitions.bin` and `firmware.bin` are in the folder `.pio/build/led_controller_nano` of the WLED folder. The file `boot_app0.bin` is in the folder `tools/partitions` of the PlatformIO package `framework-arduinoespressif32`. Command: `esptool --chip esp32c3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

## Pin assignment (identical for V2.1 to V2.5)

| Function | GPIO |
|---|---|
| LED output | 4 |
| Push button (BOOT button SW1) | 9 |
| USB D− / D+ (onboard USB-C port) | 18 / 19 |

GPIO 2 and GPIO 8 have pull-up resistors (R9, R10) and are not used otherwise.
