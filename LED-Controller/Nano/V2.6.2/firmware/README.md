# Firmware for LED-Controller Nano V2.6.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Copy of the firmware folder of [V2.6.0](../../V2.6.0/firmware/README.md).** The pins of V2.6.2 are the same as in V2.6.0, so the build settings and the images of V2.6.0 apply. The image files carry the name of V2.6.2; their content is identical to the images of V2.6.0, which contain no revision number. The text below describes V2.6.0. V2.6.2 uses the module ESP32-C3-MINI-1-H4X (chip revision v1.1). Whether the image starts on this chip revision is not yet tested; this must be clarified before an order.<br>
*Kopie des Firmware-Ordners der V2.6.0. Die Pins der V2.6.2 sind dieselben wie in der V2.6.0; die Build-Einstellungen und die Images der V2.6.0 gelten. Die Image-Dateien tragen den Namen der V2.6.2; ihr Inhalt ist gleich mit den Images der V2.6.0, die keine Fassungsnummer enthalten. Der folgende Text beschreibt die V2.6.0. Die V2.6.2 verwendet das Modul ESP32-C3-MINI-1-H4X (Chip-Revision v1.1). Ob das Image auf dieser Chip-Revision startet, ist noch nicht getestet; das muss vor einer Bestellung geklärt werden.*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision. The pin assignment is the same as in V2.5.0. The images were built again so that the name and the version match this revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the default LED strip type SK6812 RGBW. |
| `SHA256SUMS` | Checksums of the two images |

## Functions

- **LED output:** one output through the level shifter U4 (GPIO 4).

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32c3dev` of WLED, module ESP32-C3-MINI-1-N4 (4 MB flash)).

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `4e9885aae7e7bbb023374653201403dd096c841362f47f1e31fdbc8db82034f7` |
| `LED-Controller-Nano_V2.6.2_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Nano`) | `8694990fb76407e4d9ced68d6e341efb1e9cedb8171f0a7d2ed066333d108260` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port J3.

1. The 12–24 V supply is disconnected. The board is connected to the computer with a USB cable; USB supplies the control electronics.
2. The file `LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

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

Later updates are installed through the WLED web interface (manual OTA update) with the file `LED-Controller-Nano_V2.6.2_WLED-16.0.1_update.bin`. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. No patch is needed. The WLED source code stays unchanged.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_nano`
5. The full image is made with esptool 5 or later (with esptool 4 the command is `merge_bin`) from the files in the folder `.pio/build/led_controller_nano` and the file `boot_app0.bin` of the PlatformIO package `framework-arduinoespressif32` (folder `tools/partitions`):
   `esptool --chip esp32c3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

| Function | GPIO |
|---|---|
| LED output | 4 |
| Push button (BOOT button SW1) | 9 |
| USB D− / D+ (onboard USB-C port J3) | 18 / 19 |

GPIO 9 is a strapping pin of the ESP32-C3 and is used here as the BOOT button. GPIO 2 and GPIO 8 are strapping pins as well; the resistors R9 and R10 keep them high, they have no other function.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den LED-Controller Nano V2.6.2

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt. Die Pin-Belegung ist dieselbe wie bei V2.5.0. Die Images wurden neu übersetzt, damit Name und Version zu dieser Fassung passen.

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `SHA256SUMS` | Prüfsummen der beiden Images |

## Funktionen

- **LED-Ausgang:** ein Ausgang über den Pegelwandler U4 (GPIO 4).

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32c3dev` von WLED, Modul ESP32-C3-MINI-1-N4 (4 MB Flash)).

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `4e9885aae7e7bbb023374653201403dd096c841362f47f1e31fdbc8db82034f7` |
| `LED-Controller-Nano_V2.6.2_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Nano`) | `8694990fb76407e4d9ced68d6e341efb1e9cedb8171f0a7d2ed066333d108260` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss J3 aufgespielt.

1. Die 12–24-V-Versorgung wird getrennt. Die Platine wird über ein USB-Kabel mit dem Computer verbunden; USB versorgt die Steuerelektronik.
2. Die Datei `LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.6.2_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-C3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Die Nano hat keinen RESET-Taster. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Das USB-Kabel und die Versorgung werden getrennt.
2. Der BOOT-Taster SW1 wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Der ESP32-C3 startet dann im Download-Modus.
3. Der BOOT-Taster SW1 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge des angeschlossenen LED-Streifens eingestellt.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche mit der Datei `LED-Controller-Nano_V2.6.2_WLED-16.0.1_update.bin` aufgespielt (manuelles OTA-Update). WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Es ist kein Patch nötig. Der Quellcode von WLED bleibt unverändert.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_nano`
5. Das vollständige Image wird mit esptool 5 oder neuer (mit esptool 4 heißt der Befehl `merge_bin`) aus den Dateien im Ordner `.pio/build/led_controller_nano` und der Datei `boot_app0.bin` des PlatformIO-Pakets `framework-arduinoespressif32` (Ordner `tools/partitions`) erstellt:
   `esptool --chip esp32c3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang | 4 |
| Taster (BOOT-Taster SW1) | 9 |
| USB D− / D+ (Onboard-USB-C-Anschluss J3) | 18 / 19 |

GPIO 9 ist ein Strapping-Pin des ESP32-C3 und dient hier als BOOT-Taster. GPIO 2 und GPIO 8 sind ebenfalls Strapping-Pins; die Widerstände R9 und R10 halten sie auf High, eine andere Funktion haben sie nicht.

</details>

</details>
