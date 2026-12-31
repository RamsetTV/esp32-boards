<a name="firmware-for-led-controller-max-eco-dev-v21" id="firmware-for-led-controller-max-eco-dev-v21"></a>

# Firmware for LED-Controller Max Eco Dev V2.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision. The pin assignment is the same as in V2.1.0 to V2.6.0 and agrees with the GPIO table printed on the board. The build settings are those of V2.6.0; only the version in the header has changed. The assignment is the same as on the Max Dev.

**Status:** this revision has the status design. For this reason these settings have not been tested on it.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan and LED_Controller_board) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. |
| `patches/led_controller_board_usermod.patch` | Board functions: the patch adds the usermod `LED_Controller_board` to WLED (section "Functions"). This is the extended version with the LEDs of the RJ45 jack and the second INA226. It replaces the version of the same name in the folders of the Lite and the Mini. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows the diagnostic line "Temp diagnosis". |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. Not contained in the ready-made images. |

## Functions

- **LED outputs:** eight outputs through the level shifter U13. Outputs 1 to 4 carry the input voltage (GPIO 23, 27, 4 and 13), outputs 5 to 8 carry 5 V (GPIO 16, 17, 18 and 19). All eight outputs are active by default.
- **Sensors and inputs:** push button SW2, infrared receiver U16, microphone INMP441 (usermod AudioReactive), motion sensor at the pin header J11, temperature sensor U17.
- **Current measurement:** the INA226 U5 (address 0x40, usermod INA226_v2) measures outputs 1 to 4, the INA226 U9 (address 0x41, usermod `LED_Controller_board`) measures the 5 V outputs 5 to 8. The information page shows group B separately.
- **Fan:** the usermod PWM_fan sets the speed of the fan at J10 according to the temperature of U17 and evaluates the speed signal.
- **5 V converter (relay function of WLED):** with the jumper JP2 in position 2-3, a high level on GPIO 5 switches off the 5 V converter U6. WLED switches the converter off when the LEDs are switched off and on again before they are switched on. With JP2 in position 1-2 the converter always runs.
- **Input voltage:** GPIO 36 measures the input voltage through the voltage divider R8 and R9 (factor 11.0). The information page shows it as "Input voltage".
- **Status LEDs:** on this board they are switched only by the switch SW1. The firmware does not dim them.

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32dev` of WLED, module ESP32 DevKitC, 38 pins, with an ESP32-WROOM module (4 MB flash)). The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `e495243d1f71fd21feaa9b3e142b7e77832c02df02078b7d5dd9820f6b9490aa` |
| `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Max_Eco_Dev`) | `eceffcccdc3f7bbab071e541dd1bdce70e76d5e1ea559447bc5791d1695b3952` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC.

**V2.1.0:** the part U12 does not block reverse current (see [Known issues](../README.md#known-issues)). USB must be disconnected before the 12 to 24 V supply is switched off.

1. The ESP32 DevKitC is connected to the computer with a USB cable.
2. The file `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32 write-flash 0x0 LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page.
- **Infrared receiver:** GPIO 35 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote".
- **Relay:** GPIO 5 is preset as the relay pin. The option "Invert" is switched off: the pin is low while the LEDs are on and high (converter off) while they are off.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply, and to at most 6000 mA, the continuous current of the board for all outputs together.
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".

## Update

Later updates are installed through the WLED web interface (manual OTA update) with the file `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_update.bin`. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch` are applied there in this order, for example with `git apply patches/<name>.patch`. The patch `optional_ir_code_display.patch` is optional.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_max_eco_dev`
5. The full image is made with esptool 5 or later (with esptool 4 the command is `merge_bin`) from the files in the folder `.pio/build/led_controller_max_eco_dev` and the file `boot_app0.bin` of the PlatformIO package `framework-arduinoespressif32` (folder `tools/partitions`):
   `esptool --chip esp32 merge-bin -o full.bin 0x1000 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

| Function | GPIO |
|---|---|
| LED output 1 / 2 / 3 / 4 (input voltage) | 23 / 27 / 4 / 13 |
| LED output 5 / 6 / 7 / 8 (5 V) | 16 / 17 / 18 / 19 |
| Push button SW2 | 34 |
| Infrared receiver U16 | 35 |
| 5 V converter off (relay function, through JP2 position 2-3; high = off) | 5 |
| I2C SDA / SCL (INA226 at 0x40 and 0x41, pin header J11) | 21 / 22 |
| Microphone INMP441: SD / WS / SCK | 33 / 25 / 26 |
| Motion sensor (pin header J11, pin 5) | 15 |
| Temperature sensor U17 | 14 |
| Fan at J10: PWM / speed signal | 32 / 39 |
| Input voltage (voltage divider R8, R9) | 36 |

GPIO 5 and GPIO 15 are strapping pins of the ESP32. Their level at the start only sets the timing of the SDIO interface (GPIO 5) and the output of the boot messages (GPIO 15); both are not used. GPIO 16 and 17 are connected to the PSRAM on ESP32-WROVER modules. A DevKitC with a WROVER module therefore does not fit this board.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-led-controller-max-eco-dev-v21" id="firmware-für-den-led-controller-max-eco-dev-v21"></a>

# Firmware für den LED-Controller Max Eco Dev V2.1.0

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt. Die Pin-Belegung ist dieselbe wie in V2.1.0 bis V2.6.0 und stimmt mit der GPIO-Tabelle auf der Platine überein. Die Build-Einstellungen sind die der V2.6.0; nur die Fassung im Kopf ist geändert. Die Belegung ist dieselbe wie bei der Max Dev.

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan und LED_Controller_board) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. |
| `patches/led_controller_board_usermod.patch` | Platinenfunktionen: Der Patch fügt WLED den Usermod `LED_Controller_board` hinzu (Abschnitt „Funktionen“). Es ist die erweiterte Fassung mit den LEDs der RJ45-Buchse und dem zweiten INA226. Sie ersetzt die gleichnamige Fassung in den Ordnern der Lite und der Mini. |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite die Diagnosezeile „Temp diagnosis“. |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. In den fertigen Images nicht enthalten. |

## Funktionen

- **LED-Ausgänge:** acht Ausgänge über den Pegelwandler U13. Die Ausgänge 1 bis 4 führen die Eingangsspannung (GPIO 23, 27, 4 und 13), die Ausgänge 5 bis 8 führen 5 V (GPIO 16, 17, 18 und 19). Alle acht Ausgänge sind voreingestellt aktiv.
- **Sensoren und Eingänge:** Taster SW2, Infrarot-Empfänger U16, Mikrofon INMP441 (Usermod AudioReactive), Bewegungsmelder an der Stiftleiste J11, Temperatursensor U17.
- **Strommessung:** Der INA226 U5 (Adresse 0x40, Usermod INA226_v2) misst die Ausgänge 1 bis 4, der INA226 U9 (Adresse 0x41, Usermod `LED_Controller_board`) die 5-V-Ausgänge 5 bis 8. Die Informationsseite zeigt die Gruppe B getrennt an.
- **Lüfter:** Der Usermod PWM_fan stellt die Drehzahl des Lüfters an J10 nach der Temperatur von U17 ein und wertet das Drehzahlsignal aus.
- **5-V-Wandler (Relaisfunktion von WLED):** Mit dem Jumper JP2 in Stellung 2-3 schaltet ein High-Pegel an GPIO 5 den 5-V-Wandler U6 ab. WLED schaltet den Wandler ab, wenn die LEDs ausgeschaltet werden, und wieder ein, bevor sie eingeschaltet werden. Mit JP2 in Stellung 1-2 läuft der Wandler immer.
- **Eingangsspannung:** GPIO 36 misst die Eingangsspannung über den Spannungsteiler R8 und R9 (Faktor 11,0). Die Informationsseite zeigt sie als „Input voltage“.
- **Status-LEDs:** Auf dieser Platine schaltet sie nur der Schalter SW1. Die Firmware dimmt sie nicht.

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32dev` von WLED, Modul ESP32 DevKitC, 38 Pins, mit einem ESP32-WROOM-Modul (4 MB Flash)). Der optionale Patch ist nicht enthalten.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `e495243d1f71fd21feaa9b3e142b7e77832c02df02078b7d5dd9820f6b9490aa` |
| `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Max_Eco_Dev`) | `eceffcccdc3f7bbab071e541dd1bdce70e76d5e1ea559447bc5791d1695b3952` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt.

**V2.1.0:** Das Bauteil U12 sperrt keinen Rückstrom (siehe [Bekannte Fehler](../README.md#bekannte-fehler)). Vor dem Abschalten der Versorgung mit 12 bis 24 V muss USB getrennt werden.

1. Das ESP32 DevKitC wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32 write-flash 0x0 LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt.
- **Infrarot-Empfänger:** GPIO 35 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt.
- **Relais:** GPIO 5 ist als Relais-Pin voreingestellt. Die Option „Invert“ ist ausgeschaltet: Der Pin ist Low, solange die LEDs an sind, und High (Wandler aus), solange sie aus sind.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt, und auf höchstens 6000 mA, den Dauerstrom der Platine für alle Ausgänge zusammen.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche mit der Datei `LED-Controller-Max-Eco-Dev_V2.1.0_WLED-16.0.1_update.bin` aufgespielt (manuelles OTA-Update). WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch` in dieser Reihenfolge angewendet, zum Beispiel mit `git apply patches/<name>.patch`. Der Patch `optional_ir_code_display.patch` ist optional.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_max_eco_dev`
5. Das vollständige Image wird mit esptool 5 oder neuer (mit esptool 4 heißt der Befehl `merge_bin`) aus den Dateien im Ordner `.pio/build/led_controller_max_eco_dev` und der Datei `boot_app0.bin` des PlatformIO-Pakets `framework-arduinoespressif32` (Ordner `tools/partitions`) erstellt:
   `esptool --chip esp32 merge-bin -o full.bin 0x1000 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang 1 / 2 / 3 / 4 (Eingangsspannung) | 23 / 27 / 4 / 13 |
| LED-Ausgang 5 / 6 / 7 / 8 (5 V) | 16 / 17 / 18 / 19 |
| Taster SW2 | 34 |
| Infrarot-Empfänger U16 | 35 |
| 5-V-Wandler aus (Relaisfunktion, über JP2 Stellung 2-3; High = aus) | 5 |
| I2C SDA / SCL (INA226 an 0x40 und 0x41, Stiftleiste J11) | 21 / 22 |
| Mikrofon INMP441: SD / WS / SCK | 33 / 25 / 26 |
| Bewegungsmelder (Stiftleiste J11, Pin 5) | 15 |
| Temperatursensor U17 | 14 |
| Lüfter an J10: PWM / Drehzahlsignal | 32 / 39 |
| Eingangsspannung (Spannungsteiler R8, R9) | 36 |

GPIO 5 und GPIO 15 sind Strapping-Pins des ESP32. Ihr Pegel beim Start legt nur das Timing der SDIO-Schnittstelle (GPIO 5) und die Ausgabe der Startmeldungen (GPIO 15) fest; beides wird nicht benutzt. GPIO 16 und 17 sind bei ESP32-WROVER-Modulen mit dem PSRAM verbunden. Ein DevKitC mit WROVER-Modul passt deshalb nicht zu dieser Platine.

</details>

</details>
