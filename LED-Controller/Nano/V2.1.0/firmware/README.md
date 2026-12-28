<a name="firmware-for-led-controller-nano-v21" id="firmware-for-led-controller-nano-v21"></a>

# Firmware for LED-Controller Nano V2.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it. The pin assignment is identical for V2.1.0 to V2.5.0.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images (stored in the `firmware` folder of revision V2.5.0) also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](../../V2.5.0/firmware/THIRD_PARTY_NOTICES.md) in that folder lists all components, their licences and the source code.

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board and the default LED strip type SK6812 RGBW. The Nano uses no WLED extensions (usermods) and no patches. |

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32c3dev` of WLED, 4 MB flash as on the module ESP32-C3-MINI-1-N4). The images are the same for V2.1.0 to V2.5.0 and are stored once, in the `firmware` folder of revision [V2.5.0](../../V2.5.0/firmware/README.md).

| File | Use | SHA256 |
|---|---|---|
| [`LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin`](../../V2.5.0/firmware/LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin) | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `1bae1d032a2aad2047043149ac8f53a678ffa279e647905d9c674df4dc20fe79` |
| [`LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin`](../../V2.5.0/firmware/LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin) | Update of a board on which this firmware is already running (release name `LED-Controller_Nano`) | `5eb5364958b8e14f160305682941cc9d33fa15baf813925d024362cefe6821b5` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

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

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are built from unmodified WLED 16.0.1 with the build settings in the folder of revision V2.5.0. The file [`THIRD_PARTY_NOTICES.md`](../../V2.5.0/firmware/THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The file `platformio_override.ini` is copied into the WLED folder.
3. The firmware is built with PlatformIO: `pio run -e led_controller_nano`
4. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

The full image is made from the build results with esptool 5 or later (with esptool 4 the command is `merge_bin`). The files `bootloader.bin`, `partitions.bin` and `firmware.bin` are in the folder `.pio/build/led_controller_nano` of the WLED folder. The file `boot_app0.bin` is in the folder `tools/partitions` of the PlatformIO package `framework-arduinoespressif32`. Command: `esptool --chip esp32c3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment-identical-for-v21-to-v25" id="pin-assignment-identical-for-v21-to-v25"></a><a name="pin-assignment-identical-for-v210-to-v250" id="pin-assignment-identical-for-v210-to-v250"></a>

<details>
<summary><b>Pin assignment (identical for V2.1.0 to V2.5.0)</b></summary>

| Function | GPIO |
|---|---|
| LED output | 4 |
| Push button (BOOT button SW1) | 9 |
| USB D− / D+ (onboard USB-C port) | 18 / 19 |

GPIO 2 and GPIO 8 have pull-up resistors (R9, R10) and are not used otherwise.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-led-controller-nano-v21" id="firmware-für-den-led-controller-nano-v21"></a>

# Firmware für den LED-Controller Nano V2.1.0

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt.

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet. Die Pin-Belegung ist für V2.1.0 bis V2.5.0 gleich.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images (im Ordner `firmware` der Fassung V2.5.0) enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](../../V2.5.0/firmware/THIRD_PARTY_NOTICES.md#deutsch) in diesem Ordner nennt alle Komponenten, ihre Lizenzen und den Quellcode.

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine und der voreingestellte LED-Streifentyp SK6812 RGBW. Der Nano verwendet keine WLED-Erweiterungen (Usermods) und keine Patches. |

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32c3dev` von WLED, 4 MB Flash wie auf dem Modul ESP32-C3-MINI-1-N4). Die Images sind für V2.1.0 bis V2.5.0 gleich und liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.5.0](../../V2.5.0/firmware/README.md#deutsch).

| Datei | Verwendung | SHA256 |
|---|---|---|
| [`LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin`](../../V2.5.0/firmware/LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin) | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `1bae1d032a2aad2047043149ac8f53a678ffa279e647905d9c674df4dc20fe79` |
| [`LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin`](../../V2.5.0/firmware/LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin) | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Nano`) | `5eb5364958b8e14f160305682941cc9d33fa15baf813925d024362cefe6821b5` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.5.0_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-C3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Der Nano hat keinen Reset-Taster. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Das USB-Kabel und die Versorgung werden getrennt.
2. Der BOOT-Taster SW1 wird gedrückt gehalten, während das USB-Kabel angeschlossen wird. Der ESP32-C3 startet dann im Download-Modus.
3. Der BOOT-Taster SW1 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge des angeschlossenen LED-Streifens eingestellt.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche aufgespielt (manuelles OTA-Update). Auf diesem Weg wird die Datei `LED-Controller-Nano_V2.5.0_WLED-16.0.1_update.bin` aufgespielt. WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images werden aus unverändertem WLED 16.0.1 mit den Build-Einstellungen im Ordner der Fassung V2.5.0 gebaut. Die Datei [`THIRD_PARTY_NOTICES.md`](../../V2.5.0/firmware/THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
3. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_nano`
4. Die Firmware wird aufgespielt, beim ersten Mal über USB und später über die WLED-Oberfläche (manuelles OTA-Update).

Das vollständige Image wird mit esptool 5 oder neuer aus den Ergebnissen des Übersetzens erstellt (mit esptool 4 heißt der Befehl `merge_bin`). Die Dateien `bootloader.bin`, `partitions.bin` und `firmware.bin` liegen im Ordner `.pio/build/led_controller_nano` des WLED-Ordners. Die Datei `boot_app0.bin` liegt im Ordner `tools/partitions` des PlatformIO-Pakets `framework-arduinoespressif32`. Befehl: `esptool --chip esp32c3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung-gleich-für-v21-bis-v25" id="pin-belegung-gleich-für-v21-bis-v25"></a><a name="pin-belegung-gleich-für-v210-bis-v250" id="pin-belegung-gleich-für-v210-bis-v250"></a>

<details>
<summary><b>Pin-Belegung (gleich für V2.1.0 bis V2.5.0)</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang | 4 |
| Taster (BOOT-Taster SW1) | 9 |
| USB D− / D+ (Onboard-USB-C-Anschluss) | 18 / 19 |

GPIO 2 und GPIO 8 haben Pull-up-Widerstände (R9, R10) und werden sonst nicht verwendet.

</details>

</details>
