<a name="firmware-for-led-controller-lite-dev-v20" id="firmware-for-led-controller-lite-dev-v20"></a>

# Firmware for LED-Controller Lite Dev V2.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** a firmware with these pins, extensions and patches has been operated on V2.0.0 (WLED 16.0.1). The settings file here uses default values: SK6812 RGBW, 30 LEDs per output and the default brightness limiter of WLED. With these default values the firmware has been compiled (see the images below). It has not been installed on a board yet.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images in this folder also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists all components, their licences and the source code. The licence texts are in the folder [`licenses`](licenses/).

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature and PWM_fan) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. The label of the diagnostic line is in German (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in English. |

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1. The optional patch is not included.

| File | Use | SHA256 |
|---|---|---|
| `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `ecdd0613935dfc5d08bc6db7039ff8597c0ec1759700a3faa8dfce276bae30a2` |
| `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_update.bin` | Update of a board on which this firmware is already running (release name `LED-Controller_Lite_Dev`) | `11e021e0047818f5699f2c41cae6a7276f083801bf2f2b6154a57e853a45937f` |

**The images have not been installed on a board yet.**

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC.

**V2.0.0:** the part U12 does not block reverse current (see [Known issues of V2.0.0](../../README.md#known-issues)). USB must be disconnected before the 12 to 24 V supply is switched off.

1. The ESP32 DevKitC is connected to the computer with a USB cable.
2. The file `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32 write-flash 0x0 LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

## Setup after the first start

WLED asks for the Wi-Fi data at the first start. After that, the following settings are made in WLED:

- **LED & Hardware:** the type, the length and the colour order of the connected LED strips are set on this settings page. Outputs 3 and 4 can be added there as additional outputs.
- **Brightness limiter:** the value "Maximum PSU Current" under "LED & Hardware" has the default value of WLED. It is set to a value that matches the power supply.
- **Infrared receiver:** GPIO 35 is preset. The type of the remote control is selected under "LED & Hardware", section "IR Remote". At the first start it is set to "Remote disabled".
- **Usermods:** the microphone (AudioReactive) and the current measurement (INA226) are switched off at the first start. They are switched on under "Usermods".
- **Current measurement:** without a correction, V2.0.0 displays values that are too high. The default value of 1.66 mΩ was determined on one board. Calibration of each board: new resistor value = resistor value set in WLED (default 1.66 mΩ) × current displayed by WLED / current measured with a multimeter. The value is entered in WLED under Usermods → INA226 → ShuntResistor (in mΩ; with the patch, decimal places are possible).

## Update

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected. Images of the Lite Dev from before 2026-12-10 carry the release name `LED-Controller_Lite`; to update a board that runs such an image, this option is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in this folder; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch` and `temperature_sensor_clone.patch` are applied there, for example with `git apply patches/ina226_shunt_microohm.patch` or with `patch -p1 < patches/ina226_shunt_microohm.patch`. The patch `optional_ir_code_display.patch` is optional and is not contained in the ready-made images.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_lite_dev`
5. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

<a name="pin-assignment-identical-for-v20-to-v25" id="pin-assignment-identical-for-v20-to-v25"></a><a name="pin-assignment-identical-for-v200-to-v250" id="pin-assignment-identical-for-v200-to-v250"></a>

<details>
<summary><b>Pin assignment (identical for V2.0.0 to V2.5.0)</b></summary>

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

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-led-controller-lite-dev-v20" id="firmware-für-den-led-controller-lite-dev-v20"></a>

# Firmware für den LED-Controller Lite Dev V2.0.0

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt.

**Status:** Eine Firmware mit diesen Pins, Erweiterungen und Patches wurde auf der V2.0.0 betrieben (WLED 16.0.1). Die Einstellungsdatei hier verwendet Standardwerte: SK6812 RGBW, 30 LEDs je Ausgang und die Standard-Helligkeitsbegrenzung von WLED. Mit diesen Standardwerten wurde die Firmware übersetzt (siehe die Images unten). Auf einer Platine wurde sie noch nicht installiert.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images in diesem Ordner enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt alle Komponenten, ihre Lizenzen und den Quellcode. Die Lizenztexte liegen im Ordner [`licenses`](licenses/).

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2, Temperature und PWM_fan) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. Unverändertes WLED nimmt nur ganze Milliohm an. |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite eine Diagnosezeile. Die Bezeichnung der Diagnosezeile ist auf Deutsch (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. Das hilft beim Zuordnen der Tasten einer beliebigen Fernbedienung. Die hinzugefügten Texte sind auf Englisch. |

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt. Der optionale Patch ist nicht enthalten.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `ecdd0613935dfc5d08bc6db7039ff8597c0ec1759700a3faa8dfce276bae30a2` |
| `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_update.bin` | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Lite_Dev`) | `11e021e0047818f5699f2c41cae6a7276f083801bf2f2b6154a57e853a45937f` |

**Die Images sind noch auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt.

**V2.0.0:** Das Bauteil U12 sperrt keinen Rückstrom (siehe [Bekannte Fehler der V2.0.0](../../README.md#deutsch)). Vor dem Abschalten der Versorgung mit 12 bis 24 V muss USB getrennt werden.

1. Das ESP32 DevKitC wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32 write-flash 0x0 LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt. Die Ausgänge 3 und 4 lassen sich dort als zusätzliche Ausgänge hinzufügen.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt.
- **Infrarot-Empfänger:** GPIO 35 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt. Beim ersten Start steht er auf „Remote disabled“.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.
- **Strommessung:** Ohne Korrektur zeigt die V2.0.0 zu hohe Werte an. Der Standardwert von 1,66 mΩ wurde an einer Platine ermittelt. Kalibrierung jeder Platine: neuer Widerstandswert = in WLED eingestellter Widerstandswert (Standard 1,66 mΩ) × von WLED angezeigter Strom / mit einem Multimeter gemessener Strom. Der Wert wird in WLED unter Usermods → INA226 → ShuntResistor eingetragen (in mΩ; mit dem Patch sind Nachkommastellen möglich).

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche aufgespielt (manuelles OTA-Update). Auf diesem Weg wird die Datei `LED-Controller-Lite-Dev_V2.0.0_WLED-16.0.1_update.bin` aufgespielt. WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist. Images der Lite Dev von vor dem 10.12.2026 tragen den Release-Namen `LED-Controller_Lite`; um eine Platine zu aktualisieren, auf der ein solches Image läuft, wird diese Option ausgewählt.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen in diesem Ordner; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch` und `temperature_sensor_clone.patch` angewendet, zum Beispiel mit `git apply patches/ina226_shunt_microohm.patch` oder mit `patch -p1 < patches/ina226_shunt_microohm.patch`. Der Patch `optional_ir_code_display.patch` ist optional und in den fertigen Images nicht enthalten.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_lite_dev`
5. Die Firmware wird aufgespielt, beim ersten Mal über USB und später über die WLED-Oberfläche (manuelles OTA-Update).

<a name="pin-belegung-gleich-für-v20-bis-v25" id="pin-belegung-gleich-für-v20-bis-v25"></a><a name="pin-belegung-gleich-für-v200-bis-v250" id="pin-belegung-gleich-für-v200-bis-v250"></a>

<details>
<summary><b>Pin-Belegung (gleich für V2.0.0 bis V2.5.0)</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang 1 / 2 / 3 / 4 | 23 / 27 / 4 / 13 |
| Taster | 34 |
| Infrarot-Empfänger | 35 |
| I2C SDA / SCL (INA226 an Adresse 0x40, Stiftleiste J11) | 21 / 22 |
| Mikrofon INMP441: SD / WS / SCK | 33 / 25 / 26 |
| Bewegungsmelder (Stiftleiste J11) | 15 |
| Temperatursensor | 14 |
| Lüfter: PWM / Drehzahlsignal | 32 / 39 |

</details>

</details>
