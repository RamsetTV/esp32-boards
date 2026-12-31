<a name="firmware-for-led-controller-lite-v27" id="firmware-for-led-controller-lite-v27"></a>

# Firmware for LED-Controller Lite V2.7.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan and LED_Controller_board) and the default LED strip type SK6812 RGBW. |
| `patches/led_controller_board_usermod.patch` | Board functions: the patch adds the usermod `LED_Controller_board` to WLED. The usermod sets the brightness of the status LEDs, switches the 12 V supply of the fan connector and measures the input voltage (section "Functions"). |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. The label of the diagnostic line is in German (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in English. |

The patches `ina226_shunt_microohm.patch`, `temperature_sensor_clone.patch` and `optional_ir_code_display.patch` are the same files as in the `firmware` folders of the LED-Controller Lite Dev.

## Functions

- **LED outputs:** four outputs through the level shifter U13 (GPIO 4, 5, 6 and 7). Outputs 1 and 2 are active by default.
- **Sensors and inputs:** push button SW2, infrared receiver U16, microphone INMP441 (usermod AudioReactive), motion sensor at the pin header J11, temperature sensor U17 and current measurement with the INA226.
- **Fan:** the usermod PWM_fan sets the speed of the fan at J10 according to the temperature of U17 and evaluates the speed signal.
- **Status LEDs:** the usermod `LED_Controller_board` sets the brightness of the status LEDs for the input voltage and the four outputs with a PWM signal on GPIO 16. The value range is 0 (off) to 255 (full brightness). The default value is 32. Without firmware the status LEDs are off. In the position OFF the switch SW1 switches them off in any case. The two reverse-polarity indicators LED1 and LED2 are not dimmed.
- **12 V fan supply:** a high level on GPIO 46 switches off the 12 V supply of the fan connector J10. The default setting is "on". Without firmware the supply is on.
- **Input voltage:** GPIO 1 measures the input voltage through the voltage divider R88, R8 and R9. The firmware multiplies the measured voltage by the factor (49.9 kΩ + 49.9 kΩ + 10 kΩ) / 10 kΩ = 10.98. The information page shows the result as "Input voltage".

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32s3dev_8MB_qspi` of WLED, 8 MB flash and 2 MB PSRAM as on the module ESP32-S3-WROOM-1-N8R2). The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `b6a0953b77ac8871d8b63400e282840ceaeab9467b1b9fb857bb693953ddafc7` |
| `LED-Controller-Lite_V2.7.0_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Lite`) | `41ae7dc91afbcb6677d6d86a878600448886937159d29f044435d3dbcadfadde` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port J3. The 12–24 V supply is disconnected first; USB supplies the board during the installation. While 12–24 V are connected, the USB data line raises the supply contact of the USB port through the protection component (calculated: up to about 2.8 V). A USB-C port that follows the standard then does not switch on its supply, and the computer does not detect the board.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW2 is held.
2. The RESET button SW3 is pressed and released. The ESP32-S3 then starts in download mode.
3. The BOOT button SW2 is released.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page. Outputs 3 and 4 (GPIO 6 and 7) can be added there as additional outputs.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply, and to at most 6000 mA, the continuous current of the board for all outputs together.
- **Infrared receiver:** GPIO 11 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote". At the first start it is set to "Remote disabled".
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".
- **Current measurement:** the INA226 has separate measuring lines to the measuring resistor. The default value is the nominal value of 1.0 mΩ. It is checked by comparing the current that WLED displays with the current measured with a multimeter.
- **Status LEDs:** the brightness is set under "Usermods", group "LED-Controller", field "Status LED Brightness".

## Update

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Lite_V2.7.0_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch` and `temperature_sensor_clone.patch` are applied there, for example with `git apply patches/led_controller_board_usermod.patch` or with `patch -p1 < patches/led_controller_board_usermod.patch`. The patch `optional_ir_code_display.patch` is optional and is not contained in the ready-made images.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_lite`
5. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

The full image is made from the build results with esptool 5 or later (with esptool 4 the command is `merge_bin`). The files `bootloader.bin`, `partitions.bin` and `firmware.bin` are in the folder `.pio/build/led_controller_lite` of the WLED folder. The file `boot_app0.bin` is in the folder `tools/partitions` of the PlatformIO package `framework-arduinoespressif32`. Command: `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

## Operation

- **Status LEDs:** after every start the value of the settings page applies. The JSON API changes the brightness until the next restart, for example `{"LED-Controller":{"status-LED-brightness":10}}` sent to `/json/state`. The information page shows the current value as "Status LEDs" in percent. If no PWM channel can be set up, the information page shows "PWM not available" instead, and the status LEDs stay off.
- **12 V fan supply:** the setting "Fan Supply On" in the group "LED-Controller" applies after every start. The JSON API switches the supply until the next restart, for example `{"LED-Controller":{"fan-supply-on":false}}`. If "Fan Supply On" is switched off, the supply stays off permanently, also after a restart. While the supply is off, the fan stands still, independent of the usermod PWM_fan. No temperature protection switches the supply on again. The information page shows the state as "Fan supply 12 V".
- **PWM timer:** two neighbouring PWM channels of the ESP32-S3 share one timer. The status LEDs and the usermod PWM_fan therefore use the same frequency and resolution (25 kHz, 8 bit). An LED output of a PWM type (for analog LED strips) with a different frequency on a neighbouring channel would conflict with them. PWM-type LED outputs are not intended on this board. The digital LED outputs are not affected.
- **Input voltage:** the value is measured every 2 seconds as the average of 16 readings. The field "VIN Divider Factor" (default value 10.98) can be corrected by comparing the displayed value with a multimeter. The INA226 measures the same voltage independently (usermod INA226_v2).
- **Fan with 3 pins (jumper JP3 in position 2-3):** the PWM signal switches the ground connection of the fan. According to the circuit, the speed signal is then reliable only at 100 % speed.
- **Standard WLED images:** an unmodified WLED image for the ESP32-S3 sends LED data on GPIO 16 until the LED outputs are set. On this board GPIO 16 controls the status LEDs, which flicker until then.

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

<a name="firmware-für-den-led-controller-lite-v27" id="firmware-für-den-led-controller-lite-v27"></a>

# Firmware für den LED-Controller Lite V2.7.0

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt.

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan und LED_Controller_board) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/led_controller_board_usermod.patch` | Platinenfunktionen: Der Patch fügt WLED den Usermod `LED_Controller_board` hinzu. Der Usermod stellt die Helligkeit der Status-LEDs ein, schaltet die 12-V-Versorgung des Lüfteranschlusses und misst die Eingangsspannung (Abschnitt „Funktionen“). |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. Unverändertes WLED nimmt nur ganze Milliohm an. |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite eine Diagnosezeile. Die Bezeichnung der Diagnosezeile ist auf Deutsch (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. Das hilft beim Zuordnen der Tasten einer beliebigen Fernbedienung. Die hinzugefügten Texte sind auf Englisch. |

Die Patches `ina226_shunt_microohm.patch`, `temperature_sensor_clone.patch` und `optional_ir_code_display.patch` sind dieselben Dateien wie in den Ordnern `firmware` des LED-Controllers Lite Dev.

## Funktionen

- **LED-Ausgänge:** vier Ausgänge über den Pegelwandler U13 (GPIO 4, 5, 6 und 7). Die Ausgänge 1 und 2 sind voreingestellt aktiv.
- **Sensoren und Eingänge:** Taster SW2, Infrarot-Empfänger U16, Mikrofon INMP441 (Usermod AudioReactive), Bewegungsmelder an der Stiftleiste J11, Temperatursensor U17 und Strommessung mit dem INA226.
- **Lüfter:** Der Usermod PWM_fan stellt die Drehzahl des Lüfters an J10 nach der Temperatur von U17 ein und wertet das Drehzahlsignal aus.
- **Status-LEDs:** Der Usermod `LED_Controller_board` stellt die Helligkeit der Status-LEDs für die Eingangsspannung und die vier Ausgänge mit einem PWM-Signal an GPIO 16 ein. Der Wertebereich ist 0 (aus) bis 255 (volle Helligkeit). Der Standardwert ist 32. Ohne Firmware sind die Status-LEDs aus. In der Stellung OFF schaltet der Schalter SW1 sie in jedem Fall aus. Die beiden Verpolungsanzeigen LED1 und LED2 werden nicht gedimmt.
- **12-V-Lüfterversorgung:** Ein High-Pegel an GPIO 46 schaltet die 12-V-Versorgung des Lüfteranschlusses J10 ab. Die Standardeinstellung ist „an“. Ohne Firmware ist die Versorgung an.
- **Eingangsspannung:** GPIO 1 misst die Eingangsspannung über den Spannungsteiler R88, R8 und R9. Die Firmware multipliziert die gemessene Spannung mit dem Faktor (49,9 kΩ + 49,9 kΩ + 10 kΩ) / 10 kΩ = 10,98. Die Informationsseite zeigt das Ergebnis als „Input voltage“.

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32s3dev_8MB_qspi` von WLED, 8 MB Flash und 2 MB PSRAM wie auf dem Modul ESP32-S3-WROOM-1-N8R2). Der optionale Patch ist nicht enthalten.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `b6a0953b77ac8871d8b63400e282840ceaeab9467b1b9fb857bb693953ddafc7` |
| `LED-Controller-Lite_V2.7.0_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Lite`) | `41ae7dc91afbcb6677d6d86a878600448886937159d29f044435d3dbcadfadde` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss J3 aufgespielt. Die 12–24-V-Versorgung wird vorher abgeklemmt; während des Aufspielens versorgt USB die Platine. Liegen 12–24 V an, hebt die USB-Datenleitung über den Schutzbaustein die Spannung am Versorgungskontakt des USB-Anschlusses an (gerechnet: bis zu etwa 2,8 V). Ein USB-C-Anschluss, der sich an die Norm hält, schaltet seine Versorgung dann nicht ein, und der Computer erkennt die Platine nicht.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Lite_V2.7.0_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der BOOT-Taster SW2 wird gedrückt gehalten.
2. Der RESET-Taster SW3 wird gedrückt und losgelassen. Der ESP32-S3 startet dann im Download-Modus.
3. Der BOOT-Taster SW2 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt. Die Ausgänge 3 und 4 (GPIO 6 und 7) lassen sich dort als zusätzliche Ausgänge hinzufügen.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt, und auf höchstens 6000 mA, den Dauerstrom der Platine für alle Ausgänge zusammen.
- **Infrarot-Empfänger:** GPIO 11 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt. Beim ersten Start steht er auf „Remote disabled“.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.
- **Strommessung:** Der INA226 hat eigene Messleitungen zum Messwiderstand. Der Standardwert ist der Nennwert von 1,0 mΩ. Er wird geprüft, indem der von WLED angezeigte Strom mit dem Strom verglichen wird, der mit einem Multimeter gemessen wird.
- **Status-LEDs:** Die Helligkeit wird unter „Usermods“, Gruppe „LED-Controller“, Feld „Status LED Brightness“ eingestellt.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche aufgespielt (manuelles OTA-Update). Auf diesem Weg wird die Datei `LED-Controller-Lite_V2.7.0_WLED-16.0.1_update.bin` aufgespielt. WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch`, `led_controller_board_usermod.patch` und `temperature_sensor_clone.patch` angewendet, zum Beispiel mit `git apply patches/led_controller_board_usermod.patch` oder mit `patch -p1 < patches/led_controller_board_usermod.patch`. Der Patch `optional_ir_code_display.patch` ist optional und in den fertigen Images nicht enthalten.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_lite`
5. Die Firmware wird aufgespielt, beim ersten Mal über USB und später über die WLED-Oberfläche (manuelles OTA-Update).

Das vollständige Image wird mit esptool 5 oder neuer aus den Ergebnissen des Übersetzens erstellt (mit esptool 4 heißt der Befehl `merge_bin`). Die Dateien `bootloader.bin`, `partitions.bin` und `firmware.bin` liegen im Ordner `.pio/build/led_controller_lite` des WLED-Ordners. Die Datei `boot_app0.bin` liegt im Ordner `tools/partitions` des PlatformIO-Pakets `framework-arduinoespressif32`. Befehl: `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

## Betrieb

- **Status-LEDs:** Nach jedem Start gilt der Wert der Einstellungsseite. Die JSON-API ändert die Helligkeit bis zum nächsten Neustart, zum Beispiel `{"LED-Controller":{"status-LED-brightness":10}}` an `/json/state`. Die Informationsseite zeigt den aktuellen Wert als „Status LEDs“ in Prozent. Lässt sich kein PWM-Kanal einrichten, zeigt die Informationsseite stattdessen „PWM not available“, und die Status-LEDs bleiben aus.
- **12-V-Lüfterversorgung:** Die Einstellung „Fan Supply On“ in der Gruppe „LED-Controller“ gilt nach jedem Start. Die JSON-API schaltet die Versorgung bis zum nächsten Neustart, zum Beispiel `{"LED-Controller":{"fan-supply-on":false}}`. Ist „Fan Supply On“ ausgeschaltet, bleibt die Versorgung dauerhaft aus, auch nach einem Neustart. Solange die Versorgung aus ist, steht der Lüfter still, unabhängig vom Usermod PWM_fan. Keine Temperaturregelung schaltet die Versorgung wieder ein. Die Informationsseite zeigt den Zustand als „Fan supply 12 V“.
- **PWM-Timer:** Zwei benachbarte PWM-Kanäle des ESP32-S3 teilen sich einen Timer. Die Status-LEDs und der Usermod PWM_fan verwenden deshalb dieselbe Frequenz und Auflösung (25 kHz, 8 bit). Ein LED-Ausgang eines PWM-Typs (für analoge LED-Streifen) mit einer anderen Frequenz auf einem benachbarten Kanal würde mit ihnen in Konflikt geraten. LED-Ausgänge eines PWM-Typs sind auf dieser Platine nicht vorgesehen. Die digitalen LED-Ausgänge sind davon nicht betroffen.
- **Eingangsspannung:** Der Wert wird alle 2 Sekunden als Mittelwert aus 16 Messungen erfasst. Das Feld „VIN Divider Factor“ (Standardwert 10,98) lässt sich korrigieren, indem der angezeigte Wert mit einem Multimeter verglichen wird. Der INA226 misst dieselbe Spannung unabhängig davon (Usermod INA226_v2).
- **Lüfter mit 3 Anschlüssen (Jumper JP3 in Stellung 2-3):** Das PWM-Signal schaltet die Masseverbindung des Lüfters. Nach der Schaltung ist das Drehzahlsignal dann nur bei 100 % Drehzahl verlässlich.
- **Unveränderte WLED-Images:** Ein unverändertes WLED-Image für den ESP32-S3 sendet LED-Daten an GPIO 16, bis die LED-Ausgänge eingestellt sind. Auf dieser Platine steuert GPIO 16 die Status-LEDs, die bis dahin flackern.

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
