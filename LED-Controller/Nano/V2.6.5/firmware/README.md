# Firmware for LED-Controller Nano V2.6.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The pin assignment and the build settings are the same as in V2.6.4. The images have the same content as the images of V2.6.4, only the file names are different. The current limit of WLED is preset to 3 A. V2.6.5 uses the module ESP32-C3-MINI-1-H4X (chip revision v1.1). Whether the image starts on this chip revision is not yet tested; this must be clarified before an order.

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision. The pin assignment is the same as in V2.5.0.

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
| `LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `bd439d95bb8319f820359f5df181e495e56bb60601de40ee08c2524a927cd9d1` |
| `LED-Controller-Nano_V2.6.5_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Nano`) | `74096de0522427563b29c3b10b7729282b41ff928e67230181dd60656fb6dcb9` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port J3.

1. The 12–24 V supply is disconnected. The board is connected to the computer with a USB cable; USB supplies the control electronics.
2. The file `LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-C3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). The Nano has no reset button. This procedure is derived from the circuit and not yet tested on a board.

1. The USB cable and the supply are disconnected.
2. The BOOT button SW1 is held while the USB cable is connected. The ESP32-C3 then starts in download mode.
3. The BOOT button SW1 is released.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strip are set on this settings page.
- **Current limit of WLED:** the value "Maximum PSU Current" under "LED & Hardware" is preset to 3000 mA, the continuous current of the board for all outputs together. A lower value is entered if the power supply delivers less. WLED estimates the current from the configured number of LEDs, the colour values and the value "mA/LED"; it does not measure it. The limit therefore holds only if these values match the strip. The board has no current measurement: only this setting and the fuse F1 (4 A) protect it against a current that is too high.
- **Current per LED:** under "LED & Hardware", the field "mA/LED" is set to the current that one address of the strip draws at full brightness with all colours. On strips for 12 V or 24 V one address usually controls several LEDs; the value is the power per metre divided by the voltage and by the number of addresses per metre (example: 14.4 W/m, 24 V and 20 addresses per metre give 30 mA). On strips with a white channel, four times the current of the strongest colour channel is entered, because WLED divides the value evenly among the four channels. For RGBW strips the value is therefore usually higher than the default of 55 mA.
- **After an update:** an update does not change values that are saved on the board. The value "Maximum PSU Current" is then checked and set to at most 3000 mA by hand.

## Update

Later updates are installed through the WLED web interface (manual OTA update) with the file `LED-Controller-Nano_V2.6.5_WLED-16.0.1_update.bin`. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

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

# Firmware für den LED-Controller Nano V2.6.5

Pin-Belegung und Build-Einstellungen sind dieselben wie bei der V2.6.4. Die Images haben denselben Inhalt wie die der V2.6.4, nur die Dateinamen sind anders. Die Stromgrenze von WLED ist auf 3 A voreingestellt. Die V2.6.5 verwendet das Modul ESP32-C3-MINI-1-H4X (Chip-Revision v1.1). Ob das Image auf dieser Chip-Revision startet, ist noch nicht getestet; das muss vor einer Bestellung geklärt werden.

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt. Die Pin-Belegung ist dieselbe wie bei V2.5.0.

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
| `LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `bd439d95bb8319f820359f5df181e495e56bb60601de40ee08c2524a927cd9d1` |
| `LED-Controller-Nano_V2.6.5_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Nano`) | `74096de0522427563b29c3b10b7729282b41ff928e67230181dd60656fb6dcb9` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss J3 aufgespielt.

1. Die 12–24-V-Versorgung wird getrennt. Die Platine wird über ein USB-Kabel mit dem Computer verbunden; USB versorgt die Steuerelektronik.
2. Die Datei `LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32c3 write-flash 0x0 LED-Controller-Nano_V2.6.5_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-C3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Die Nano hat keinen RESET-Taster. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Das USB-Kabel und die Versorgung werden getrennt.
2. Der BOOT-Taster SW1 wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Der ESP32-C3 startet dann im Download-Modus.
3. Der BOOT-Taster SW1 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge des angeschlossenen LED-Streifens eingestellt.
- **Stromgrenze von WLED:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ ist auf 3000 mA voreingestellt, den Dauerstrom der Platine für alle Ausgänge zusammen. Liefert das Netzteil weniger, wird ein niedrigerer Wert eingetragen. WLED schätzt den Strom aus der eingestellten Zahl der LEDs, den Farbwerten und dem Wert „mA/LED“ und misst ihn nicht. Die Grenze wird deshalb nur eingehalten, wenn diese Werte zum Streifen passen. Die Platine hat keine Strommessung: Nur diese Einstellung und die Sicherung F1 (4 A) schützen sie vor einem zu hohen Strom.
- **Strom je LED:** Unter „LED & Hardware“ wird im Feld „mA/LED“ der Strom eingetragen, den eine Adresse des Streifens bei voller Helligkeit mit allen Farben aufnimmt. Bei Streifen für 12 V oder 24 V steuert eine Adresse meist mehrere LEDs; der Wert ist die Leistung je Meter geteilt durch die Spannung und durch die Zahl der Adressen je Meter (Beispiel: 14,4 W/m, 24 V und 20 Adressen je Meter ergeben 30 mA). Bei Streifen mit Weißkanal wird das Vierfache des Stroms des stärksten Farbkanals eingetragen, weil WLED den Wert gleichmäßig auf die vier Kanäle verteilt. Für RGBW-Streifen ist der Wert deshalb meist höher als der Standardwert von 55 mA.
- **Nach einem Update:** Ein Update ändert keine Werte, die auf der Platine gespeichert sind. Der Wert „Maximum PSU Current“ wird dann geprüft und von Hand auf höchstens 3000 mA gestellt.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche mit der Datei `LED-Controller-Nano_V2.6.5_WLED-16.0.1_update.bin` aufgespielt (manuelles OTA-Update). WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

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
