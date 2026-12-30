# Firmware for LED-Controller Mini V2.8.7

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The pin assignment is the same as in V2.8.6. The images are the files of V2.8.6 with a new name; their content is unchanged. The firmware limits the measured current to 6 A, and the current limit of WLED is preset to 6 A.

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision. The pin assignment is the same as in V2.8.0, including the brightness control of the status LEDs (GPIO 16). New: the build switch for the Wi-Fi transmit power (see "Functions") and the RESET button SW3 is no longer fitted (see "Download mode").

**Status:** this revision has the status design. For this reason these settings have not been tested on it.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature and LED_Controller_board) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. |
| `patches/led_controller_board_usermod.patch` | Board functions: the patch adds the usermod `LED_Controller_board` to WLED (section "Functions"). |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows the diagnostic line "Temp diagnosis". |
| `patches/tx_power_default.patch` | Wi-Fi transmit power: the default value can be set at build time with `-D WLED_TX_POWER=<value>`. Without the build flag the default stays at 19.5 dBm. |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. Not contained in the ready-made images. |
| `SHA256SUMS` | Checksums of the two images |

## Functions

- **LED outputs:** two outputs through the level shifter U13 and the output stages (GPIO 4 and 5). U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO.
- **Sensors and inputs:** push button SW2, infrared receiver at the socket J4, microphone INMP441 (usermod AudioReactive), motion sensor at the pin header J11, temperature sensor U17 and current measurement with the INA226.
- **Current and temperature limit:** the firmware measures the total current with the INA226 and limits it to at most 6 A by reducing the brightness. The brightness rises again slowly when the current allows it. Above 75 °C at the temperature sensor U17 the brightness is reduced step by step, down to 30 % at 90 °C. If the current cannot be measured, the brightness is limited to one half. The stored brightness is not changed. If the current does not fall although the brightness is reduced, the message "OVERLOAD" appears; the supply is then switched off and the wiring is checked. The limit works only with LEDs that follow the data signal.
  - Display: information page of WLED ("Current limit", "Brightness limit"), `/json/info` (object `LED-Controller`) and MQTT (`<device topic>/current_limit`, `brightness_limit`, `overload`).
  - Settings under "Usermods", group "LED-Controller": the current limit (can only be lowered), the temperature limit (50 to 85 °C) and `HA-discovery` (messages for the automatic discovery in Home Assistant, off by default).
  - The values 75 °C and 30 % are design values. **The function has been tested with a model on a computer, not on hardware.** It does not replace the fuses.
- **Status LEDs:** the usermod `LED_Controller_board` sets the brightness with a PWM signal on GPIO 16 (0 to 255, default value 32). Without firmware the status LEDs are off (pull-down resistor R26). In the position OFF the switch SW1 switches them off in any case. The Mini has no fan supply and no voltage divider; these functions of the usermod stay switched off (pin -1).
- **Wi-Fi transmit power:** the default is 19.5 dBm, the default of WLED. The value can be lowered in the WLED web interface under "WiFi Setup" (field "Max. TX power"). The patch `tx_power_default.patch` also allows setting the default at build time: the line `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini` (present there as a comment). A lower value reduces the current peaks and the near field on the board; it is suitable only if the signal at the installation location is strong enough. Without the line nothing changes.

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32s3dev_8MB_qspi` of WLED, module ESP32-S3-WROOM-1-N8R2 (8 MB flash, 2 MB PSRAM)). The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `83bee19999af3a52e460126126b99223f7fff44cde3e073e158c700afa7c9360` |
| `LED-Controller-Mini_V2.8.7_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Mini`) | `2b69ef8fe148ec2779ed04ea4ebf96c9bd918006825d7bd9ddb3c86d12dbb385` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port J3.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The supply of the board is switched off (USB cable unplugged and the input voltage off).
2. The BOOT button SW2 is held while the USB cable is plugged in. The ESP32-S3 then starts in download mode.
3. The BOOT button SW2 is released.

This revision has no RESET button. A restart is made by switching the supply off and on.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page.
- **Infrared receiver:** GPIO 11 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote".
- **Status LEDs:** the brightness is set under "Usermods", group "LED-Controller", field "Status LED Brightness".
- **Current limit of WLED:** the value "Maximum PSU Current" under "LED & Hardware" is preset to 6000 mA, the continuous current of the board for all outputs together. A lower value is entered if the power supply delivers less. WLED estimates the current from the configured number of LEDs, the colour values and the value "mA/LED"; it does not measure it. The limit therefore holds only if these values match the strip. It works in addition to the measured current limit (section "Functions").
- **Current per LED:** under "LED & Hardware", the field "mA/LED" is set to the current that one address of the strip draws at full brightness with all colours. On strips for 12 V or 24 V one address usually controls several LEDs; the value is the power per metre divided by the voltage and by the number of addresses per metre (example: 14.4 W/m, 24 V and 20 addresses per metre give 30 mA). On strips with a white channel, four times the current of the strongest colour channel is entered, because WLED divides the value evenly among the four channels. For RGBW strips the value is therefore usually higher than the default of 55 mA.
- **After an update:** an update does not change values that are saved on the board. The value "Maximum PSU Current" is then checked and set to at most 6000 mA by hand.
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".

## Update

Later updates are installed through the WLED web interface (manual OTA update) with the file `LED-Controller-Mini_V2.8.7_WLED-16.0.1_update.bin`. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch`, `tx_power_default.patch` are applied there in this order, for example with `git apply patches/<name>.patch`. The patch `optional_ir_code_display.patch` is optional.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_mini`
5. The full image is made with esptool 5 or later (with esptool 4 the command is `merge_bin`) from the files in the folder `.pio/build/led_controller_mini` and the file `boot_app0.bin` of the PlatformIO package `framework-arduinoespressif32` (folder `tools/partitions`):
   `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

| Function | GPIO |
|---|---|
| LED output 1 / 2 | 4 / 5 |
| Push button (BOOT button SW2) | 0 |
| Infrared receiver (socket J4) | 11 |
| I2C SDA / SCL (INA226 at address 0x40, pin header J11) | 8 / 9 |
| Microphone INMP441 (socket strips J8 and J9): SD / WS / SCK | 12 / 13 / 14 |
| Motion sensor (pin header J11, pin 5) | 15 |
| Temperature sensor U17 | 10 |
| Status LEDs (PWM) | 16 |
| USB D− / D+ (onboard USB-C port J3) | 19 / 20 |

GPIO 0 is a strapping pin of the ESP32-S3 and is used as the BOOT button. GPIO 16 is not a strapping pin.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den LED-Controller Mini V2.8.7

Die Pin-Belegung ist dieselbe wie bei der V2.8.6. Die Images sind die Dateien der V2.8.6 mit neuem Namen, ihr Inhalt ist unverändert. Die Firmware begrenzt den gemessenen Strom auf 6 A, und die Stromgrenze von WLED ist auf 6 A voreingestellt.

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt. Die Pin-Belegung ist dieselbe wie bei V2.8.0, einschließlich der Helligkeitsregelung der Status-LEDs (GPIO 16). Neu: der Build-Schalter für die WLAN-Sendeleistung (siehe „Funktionen“); der RESET-Taster SW3 ist nicht mehr bestückt (siehe „Download-Modus“).

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature und LED_Controller_board) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. |
| `patches/led_controller_board_usermod.patch` | Platinenfunktionen: Der Patch fügt WLED den Usermod `LED_Controller_board` hinzu (Abschnitt „Funktionen“). |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite die Diagnosezeile „Temp diagnosis“. |
| `patches/tx_power_default.patch` | WLAN-Sendeleistung: Der Standardwert kann beim Bauen mit `-D WLED_TX_POWER=<Wert>` festgelegt werden. Ohne das Build-Flag bleibt der Standardwert bei 19,5 dBm. |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. In den fertigen Images nicht enthalten. |
| `SHA256SUMS` | Prüfsummen der beiden Images |

## Funktionen

- **LED-Ausgänge:** zwei Ausgänge über den Pegelwandler U13 und die Ausgangsstufen (GPIO 4 und 5). U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO.
- **Sensoren und Eingänge:** Taster SW2, Infrarot-Empfänger an der Buchse J4, Mikrofon INMP441 (Usermod AudioReactive), Bewegungsmelder an der Stiftleiste J11, Temperatursensor U17 und Strommessung mit dem INA226.
- **Strom- und Temperaturbegrenzung:** Die Firmware misst den Gesamtstrom mit dem INA226 und begrenzt ihn über die Helligkeit auf höchstens 6 A. Die Helligkeit steigt langsam wieder, wenn der Strom es zulässt. Über 75 °C am Temperatursensor U17 wird die Helligkeit schrittweise gesenkt, bis auf 30 % bei 90 °C. Lässt sich der Strom nicht messen, ist die Helligkeit auf die Hälfte begrenzt. Die gespeicherte Helligkeit wird nicht verändert. Sinkt der Strom trotz verringerter Helligkeit nicht, erscheint die Meldung „OVERLOAD“; dann wird die Versorgung abgeschaltet und die Verdrahtung geprüft. Die Begrenzung wirkt nur bei LEDs, die dem Datensignal folgen.
  - Anzeige: Informationsseite von WLED („Current limit“, „Brightness limit“), `/json/info` (Objekt `LED-Controller`) und MQTT (`<Geräte-Topic>/current_limit`, `brightness_limit`, `overload`).
  - Einstellungen unter „Usermods“, Gruppe „LED-Controller“: die Stromgrenze (nur nach unten änderbar), die Temperaturgrenze (50 bis 85 °C) und `HA-discovery` (Meldungen für die automatische Erkennung in Home Assistant, voreingestellt aus).
  - Die Werte 75 °C und 30 % sind Auslegungswerte. **Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware.** Sie ersetzt die Sicherungen nicht.
- **Status-LEDs:** Der Usermod `LED_Controller_board` stellt die Helligkeit mit einem PWM-Signal an GPIO 16 ein (0 bis 255, Standardwert 32). Ohne Firmware sind die Status-LEDs aus (Pull-down-Widerstand R26). In der Stellung OFF schaltet der Schalter SW1 sie in jedem Fall aus. Die Mini hat keine Lüfterversorgung und keinen Spannungsteiler; diese Funktionen des Usermods bleiben ausgeschaltet (Pin -1).
- **WLAN-Sendeleistung:** Der Standardwert ist 19,5 dBm, der Standardwert von WLED. Der Wert kann in der WLED-Oberfläche unter „WiFi Setup“ (Feld „Max. TX power“) gesenkt werden. Der Patch `tx_power_default.patch` erlaubt außerdem, den Standardwert beim Bauen festzulegen: die Zeile `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini` (dort als Kommentar vorhanden). Ein niedrigerer Wert senkt die Stromspitzen und das Nahfeld auf der Platine; er ist nur geeignet, wenn das Signal am Einbauort stark genug ist. Ohne die Zeile ändert sich nichts.

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32s3dev_8MB_qspi` von WLED, Modul ESP32-S3-WROOM-1-N8R2 (8 MB Flash, 2 MB PSRAM)). Der optionale Patch ist nicht enthalten.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `83bee19999af3a52e460126126b99223f7fff44cde3e073e158c700afa7c9360` |
| `LED-Controller-Mini_V2.8.7_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Mini`) | `2b69ef8fe148ec2779ed04ea4ebf96c9bd918006825d7bd9ddb3c86d12dbb385` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss J3 aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Mini_V2.8.7_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Die Versorgung der Platine wird abgeschaltet (USB-Kabel abgezogen und Eingangsspannung aus).
2. Der BOOT-Taster SW2 wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Der ESP32-S3 startet dann im Download-Modus.
3. Der BOOT-Taster SW2 wird losgelassen.

Diese Fassung hat keinen RESET-Taster. Ein Neustart erfolgt durch Aus- und Einschalten der Versorgung.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt.
- **Infrarot-Empfänger:** GPIO 11 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt.
- **Status-LEDs:** Die Helligkeit wird unter „Usermods“, Gruppe „LED-Controller“, Feld „Status LED Brightness“ eingestellt.
- **Stromgrenze von WLED:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ ist auf 6000 mA voreingestellt, den Dauerstrom der Platine für alle Ausgänge zusammen. Liefert das Netzteil weniger, wird ein niedrigerer Wert eingetragen. WLED schätzt den Strom aus der eingestellten Zahl der LEDs, den Farbwerten und dem Wert „mA/LED“ und misst ihn nicht. Die Grenze wird deshalb nur eingehalten, wenn diese Werte zum Streifen passen. Sie wirkt zusätzlich zur gemessenen Strombegrenzung (Abschnitt „Funktionen“).
- **Strom je LED:** Unter „LED & Hardware“ wird im Feld „mA/LED“ der Strom eingetragen, den eine Adresse des Streifens bei voller Helligkeit mit allen Farben aufnimmt. Bei Streifen für 12 V oder 24 V steuert eine Adresse meist mehrere LEDs; der Wert ist die Leistung je Meter geteilt durch die Spannung und durch die Zahl der Adressen je Meter (Beispiel: 14,4 W/m, 24 V und 20 Adressen je Meter ergeben 30 mA). Bei Streifen mit Weißkanal wird das Vierfache des Stroms des stärksten Farbkanals eingetragen, weil WLED den Wert gleichmäßig auf die vier Kanäle verteilt. Für RGBW-Streifen ist der Wert deshalb meist höher als der Standardwert von 55 mA.
- **Nach einem Update:** Ein Update ändert keine Werte, die auf der Platine gespeichert sind. Der Wert „Maximum PSU Current“ wird dann geprüft und von Hand auf höchstens 6000 mA gestellt.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche mit der Datei `LED-Controller-Mini_V2.8.7_WLED-16.0.1_update.bin` aufgespielt (manuelles OTA-Update). WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch`, `temperature_sensor_clone.patch`, `tx_power_default.patch` in dieser Reihenfolge angewendet, zum Beispiel mit `git apply patches/<name>.patch`. Der Patch `optional_ir_code_display.patch` ist optional.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_mini`
5. Das vollständige Image wird mit esptool 5 oder neuer (mit esptool 4 heißt der Befehl `merge_bin`) aus den Dateien im Ordner `.pio/build/led_controller_mini` und der Datei `boot_app0.bin` des PlatformIO-Pakets `framework-arduinoespressif32` (Ordner `tools/partitions`) erstellt:
   `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang 1 / 2 | 4 / 5 |
| Taster (BOOT-Taster SW2) | 0 |
| Infrarot-Empfänger (Buchse J4) | 11 |
| I2C SDA / SCL (INA226 an Adresse 0x40, Stiftleiste J11) | 8 / 9 |
| Mikrofon INMP441 (Buchsenleisten J8 und J9): SD / WS / SCK | 12 / 13 / 14 |
| Bewegungsmelder (Stiftleiste J11, Pin 5) | 15 |
| Temperatursensor U17 | 10 |
| Status-LEDs (PWM) | 16 |
| USB D− / D+ (Onboard-USB-C-Anschluss J3) | 19 / 20 |

GPIO 0 ist ein Strapping-Pin des ESP32-S3 und dient als BOOT-Taster. GPIO 16 ist kein Strapping-Pin.

</details>

</details>
