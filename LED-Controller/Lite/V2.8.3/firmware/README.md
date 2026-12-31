# Firmware for LED-Controller Lite V2.8.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Copy of the firmware folder of [V2.8.1](../../V2.8.1/firmware/README.md).** The pin assignment and the circuit around the ESP32-S3 module needed by the firmware are the same in V2.8.1, V2.8.2 and V2.8.3. The build settings and the images of V2.8.1 therefore apply unchanged, and no new image was built. The image files keep the name of V2.8.1; the text below describes V2.8.1.

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision. The pins and the polarity of the LED outputs are the same as in V2.8.0. The build settings are those of V2.8.0; new is the build switch for the Wi-Fi transmit power (see "Functions").

**Status:** this revision has the status design. For this reason these settings have not been tested on it.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan and LED_Controller_board) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. |
| `patches/led_controller_board_usermod.patch` | Board functions: the patch adds the usermod `LED_Controller_board` to WLED (section "Functions"). |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows the diagnostic line "Temp diagnosis". |
| `patches/tx_power_default.patch` | Wi-Fi transmit power: the default value can be set at build time with `-D WLED_TX_POWER=<value>`. Without the build flag the default stays at 19.5 dBm. |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. Not contained in the ready-made images. |
| `SHA256SUMS` | Checksums of the two images |

## Functions

- **LED outputs:** four outputs through the level shifter U13 and the output stages (GPIO 4, 5, 6 and 7). U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO. Outputs 1 and 2 are active by default.
- **Sensors and inputs:** push button SW2, infrared receiver U16, microphone INMP441 (usermod AudioReactive), motion sensor at the pin header J11, temperature sensor U17 and current measurement with the INA226.
- **Fan:** the usermod PWM_fan sets the speed of the fan at J10 according to the temperature of U17 and evaluates the speed signal.
- **Status LEDs:** the usermod `LED_Controller_board` sets the brightness with a PWM signal on GPIO 16 (0 to 255, default value 32). Without firmware the status LEDs are off. In the position OFF the switch SW1 switches them off in any case.
- **12 V fan supply:** a high level on GPIO 46 switches off the 12 V supply of the fan connector J10. The default setting is "on".
- **Input voltage:** GPIO 1 measures the input voltage through the voltage divider R88, R8 and R9 (factor 10.98).
- **Wi-Fi transmit power:** the default is 19.5 dBm, the default of WLED. The value can be lowered in the WLED web interface under "WiFi Setup" (field "Max. TX power"). The patch `tx_power_default.patch` also allows setting the default at build time: the line `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini` (present there as a comment). A lower value reduces the current peaks and the near field on the board; it is suitable only if the signal at the installation location is strong enough. Without the line nothing changes.

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32s3dev_8MB_qspi` of WLED, module ESP32-S3-WROOM-1-N8R2 (8 MB flash, 2 MB PSRAM)). The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `f79d006d90dc47530ff1f71b7d643c2d584a221f8def558d8b1673d1c7cb35db` |
| `LED-Controller-Lite_V2.8.1_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Lite`) | `4d9837cb68823609b4a5ee506870a3bc2a67cc13b5c68daa8dd8d0958ababa4c` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port J3. The 12–24 V supply is disconnected first; USB supplies the board during the installation. While 12–24 V are connected, the USB data line raises the supply contact of the USB port through the protection component (calculated: about 1.0 to 1.4 V). A USB-C port that follows the standard then does not switch on its supply, and the computer does not detect the board.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW2 is held.
2. The RESET button SW3 is pressed and released. The ESP32-S3 then starts in download mode.
3. The BOOT button SW2 is released.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page. Outputs 3 and 4 (GPIO 6 and 7) can be added there as additional outputs.
- **Infrared receiver:** GPIO 11 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote".
- **Status LEDs:** the brightness is set under "Usermods", group "LED-Controller", field "Status LED Brightness".
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply, and to at most 8000 mA, the continuous current of the board for all outputs together.
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".

## Update

Later updates are installed through the WLED web interface (manual OTA update) with the file `LED-Controller-Lite_V2.8.1_WLED-16.0.1_update.bin`. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch`, `tx_power_default.patch` are applied there in this order, for example with `git apply patches/<name>.patch`. The patch `optional_ir_code_display.patch` is optional.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_lite`
5. The full image is made with esptool 5 or later (with esptool 4 the command is `merge_bin`) from the files in the folder `.pio/build/led_controller_lite` and the file `boot_app0.bin` of the PlatformIO package `framework-arduinoespressif32` (folder `tools/partitions`):
   `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

| Function | GPIO |
|---|---|
| LED output 1 / 2 / 3 / 4 | 4 / 5 / 6 / 7 |
| Push button (BOOT button SW2) | 0 |
| Infrared receiver U16 | 11 |
| I2C SDA / SCL (INA226 at address 0x40, pin header J11) | 8 / 9 |
| Microphone INMP441 (socket strips J8 and J9): SD / WS / SCK | 12 / 13 / 14 |
| Motion sensor (pin header J11, pin 5) | 15 |
| Temperature sensor U17 | 10 |
| Fan at J10: PWM / speed signal | 18 / 17 |
| Status LEDs (PWM) | 16 |
| 12 V fan supply (high = off) | 46 |
| Input voltage (voltage divider R88, R8, R9) | 1 |
| USB D− / D+ (onboard USB-C port J3) | 19 / 20 |

GPIO 0 and GPIO 46 are strapping pins of the ESP32-S3. The resistor R80 keeps GPIO 46 low during the start. The download mode with the BOOT button SW2 therefore works.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den LED-Controller Lite V2.8.3

**Kopie des Firmware-Ordners der [V2.8.1](../../V2.8.1/firmware/README.md#deutsch).** Die Pinbelegung und die für die Firmware nötige Beschaltung des ESP32-S3-Moduls sind bei V2.8.1, V2.8.2 und V2.8.3 gleich. Die Build-Einstellungen und die Images der V2.8.1 gelten deshalb unverändert, und es wurde kein neues Image gebaut. Die Image-Dateien behalten den Namen der V2.8.1; der folgende Text beschreibt die V2.8.1.

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt. Die Pins und die Polarität der LED-Ausgänge sind dieselben wie bei V2.8.0. Die Build-Einstellungen sind die der V2.8.0; neu ist der Build-Schalter für die WLAN-Sendeleistung (siehe „Funktionen“).

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan und LED_Controller_board) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. |
| `patches/led_controller_board_usermod.patch` | Platinenfunktionen: Der Patch fügt WLED den Usermod `LED_Controller_board` hinzu (Abschnitt „Funktionen“). |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite die Diagnosezeile „Temp diagnosis“. |
| `patches/tx_power_default.patch` | WLAN-Sendeleistung: Der Standardwert kann beim Bauen mit `-D WLED_TX_POWER=<Wert>` festgelegt werden. Ohne das Build-Flag bleibt der Standardwert bei 19,5 dBm. |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. In den fertigen Images nicht enthalten. |
| `SHA256SUMS` | Prüfsummen der beiden Images |

## Funktionen

- **LED-Ausgänge:** vier Ausgänge über den Pegelwandler U13 und die Ausgangsstufen (GPIO 4, 5, 6 und 7). U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO. Die Ausgänge 1 und 2 sind voreingestellt aktiv.
- **Sensoren und Eingänge:** Taster SW2, Infrarot-Empfänger U16, Mikrofon INMP441 (Usermod AudioReactive), Bewegungsmelder an der Stiftleiste J11, Temperatursensor U17 und Strommessung mit dem INA226.
- **Lüfter:** Der Usermod PWM_fan stellt die Drehzahl des Lüfters an J10 nach der Temperatur von U17 ein und wertet das Drehzahlsignal aus.
- **Status-LEDs:** Der Usermod `LED_Controller_board` stellt die Helligkeit mit einem PWM-Signal an GPIO 16 ein (0 bis 255, Standardwert 32). Ohne Firmware sind die Status-LEDs aus. In der Stellung OFF schaltet der Schalter SW1 sie in jedem Fall aus.
- **12-V-Lüfterversorgung:** Ein High-Pegel an GPIO 46 schaltet die 12-V-Versorgung des Lüfteranschlusses J10 ab. Die Standardeinstellung ist „an“.
- **Eingangsspannung:** GPIO 1 misst die Eingangsspannung über den Spannungsteiler R88, R8 und R9 (Faktor 10,98).
- **WLAN-Sendeleistung:** Der Standardwert ist 19,5 dBm, der Standardwert von WLED. Der Wert kann in der WLED-Oberfläche unter „WiFi Setup“ (Feld „Max. TX power“) gesenkt werden. Der Patch `tx_power_default.patch` erlaubt außerdem, den Standardwert beim Bauen festzulegen: die Zeile `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini` (dort als Kommentar vorhanden). Ein niedrigerer Wert senkt die Stromspitzen und das Nahfeld auf der Platine; er ist nur geeignet, wenn das Signal am Einbauort stark genug ist. Ohne die Zeile ändert sich nichts.

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32s3dev_8MB_qspi` von WLED, Modul ESP32-S3-WROOM-1-N8R2 (8 MB Flash, 2 MB PSRAM)). Der optionale Patch ist nicht enthalten.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `f79d006d90dc47530ff1f71b7d643c2d584a221f8def558d8b1673d1c7cb35db` |
| `LED-Controller-Lite_V2.8.1_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Lite`) | `4d9837cb68823609b4a5ee506870a3bc2a67cc13b5c68daa8dd8d0958ababa4c` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss J3 aufgespielt. Die 12–24-V-Versorgung wird vorher abgeklemmt; während des Aufspielens versorgt USB die Platine. Liegen 12–24 V an, hebt die USB-Datenleitung über den Schutzbaustein die Spannung am Versorgungskontakt des USB-Anschlusses an (gerechnet: etwa 1,0 bis 1,4 V). Ein USB-C-Anschluss, der sich an die Norm hält, schaltet seine Versorgung dann nicht ein, und der Computer erkennt die Platine nicht.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Lite_V2.8.1_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der BOOT-Taster SW2 wird gedrückt gehalten.
2. Der RESET-Taster SW3 wird gedrückt und losgelassen. Der ESP32-S3 startet dann im Download-Modus.
3. Der BOOT-Taster SW2 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt. Die Ausgänge 3 und 4 (GPIO 6 und 7) lassen sich dort als zusätzliche Ausgänge hinzufügen.
- **Infrarot-Empfänger:** GPIO 11 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt.
- **Status-LEDs:** Die Helligkeit wird unter „Usermods“, Gruppe „LED-Controller“, Feld „Status LED Brightness“ eingestellt.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt, und auf höchstens 8000 mA, den Dauerstrom der Platine für alle Ausgänge zusammen.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche mit der Datei `LED-Controller-Lite_V2.8.1_WLED-16.0.1_update.bin` aufgespielt (manuelles OTA-Update). WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch`, `tx_power_default.patch` in dieser Reihenfolge angewendet, zum Beispiel mit `git apply patches/<name>.patch`. Der Patch `optional_ir_code_display.patch` ist optional.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_lite`
5. Das vollständige Image wird mit esptool 5 oder neuer (mit esptool 4 heißt der Befehl `merge_bin`) aus den Dateien im Ordner `.pio/build/led_controller_lite` und der Datei `boot_app0.bin` des PlatformIO-Pakets `framework-arduinoespressif32` (Ordner `tools/partitions`) erstellt:
   `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang 1 / 2 / 3 / 4 | 4 / 5 / 6 / 7 |
| Taster (BOOT-Taster SW2) | 0 |
| Infrarot-Empfänger U16 | 11 |
| I2C SDA / SCL (INA226 an Adresse 0x40, Stiftleiste J11) | 8 / 9 |
| Mikrofon INMP441 (Buchsenleisten J8 und J9): SD / WS / SCK | 12 / 13 / 14 |
| Bewegungsmelder (Stiftleiste J11, Pin 5) | 15 |
| Temperatursensor U17 | 10 |
| Lüfter an J10: PWM / Drehzahlsignal | 18 / 17 |
| Status-LEDs (PWM) | 16 |
| 12-V-Lüfterversorgung (High = aus) | 46 |
| Eingangsspannung (Spannungsteiler R88, R8, R9) | 1 |
| USB D− / D+ (Onboard-USB-C-Anschluss J3) | 19 / 20 |

GPIO 0 und GPIO 46 sind Strapping-Pins des ESP32-S3. Der Widerstand R80 hält GPIO 46 während des Starts auf Low. Dadurch funktioniert der Download-Modus mit dem BOOT-Taster SW2.

</details>

</details>
