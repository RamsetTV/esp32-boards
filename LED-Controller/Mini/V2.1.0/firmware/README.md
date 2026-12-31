<a name="firmware-for-led-controller-mini-v21" id="firmware-for-led-controller-mini-v21"></a>

# Firmware for LED-Controller Mini V2.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The files in this folder are used to build [WLED](https://github.com/wled/WLED) for this board revision.

**Status:** this revision has the status design. For this reason these settings have not been tested on it. The pin assignment is identical for V2.1.0 to V2.6.0.

**Licence:** these files are derived from WLED. They are licensed under the **EUPL 1.2** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder. The ready-made firmware images (stored in the `firmware` folder of revision V2.6.0) also contain libraries and parts of the platform for the ESP32. At least one of these components states the GNU General Public License version 3 (GPLv3) as its licence. The images as a whole are therefore distributed under the GPLv3 (compatibility clause in Article 5 of the EUPL). The file [`THIRD_PARTY_NOTICES.md`](../../V2.6.0/firmware/THIRD_PARTY_NOTICES.md) in that folder lists all components, their licences and the source code.

## Files

| File | Use |
|---|---|
| `platformio_override.ini` | Build settings: the pins of this board, the WLED extensions (usermods AudioReactive, PIR_sensor_switch, INA226_v2 and Temperature) and the default LED strip type SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Current measurement: the value of the measuring resistor is stored in micro-ohm. The default value is set with `INA226_SHUNT_UOHM`. The settings page then accepts values in milliohm with decimal places. Unmodified WLED accepts only whole milliohm. |
| `patches/temperature_sensor_clone.patch` | Temperature sensor: the firmware also accepts DS18B20-compatible sensors whose serial number has an invalid checksum. If no sensor answers at the start, the firmware searches again every 15 seconds. In the case of an error, the information page shows a diagnostic line. The label of the diagnostic line is in German (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: the information page shows the last infrared code that was received. This is useful for assigning the buttons of any remote control. The added texts are in English. |

The patches are the same files as in the `firmware` folders of the LED-Controller Lite Dev.

## Ready-made firmware images

The images were compiled from the files in this folder with WLED 16.0.1 (build environment `esp32s3dev_8MB_qspi` of WLED, 8 MB flash and 2 MB PSRAM as on the module ESP32-S3-WROOM-1-N8R2). The optional patch is not included. The images are the same for V2.1.0 to V2.6.0 and are stored once, in the `firmware` folder of revision [V2.6.0](../../V2.6.0/firmware/README.md).

| File | Use | SHA256 |
|---|---|---|
| [`LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin`](../../V2.6.0/firmware/LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin) | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `3f3f02e63b8ef6e6d2e5e7fe0b7874241310946b43c5c2c10503a7c70834247a` |
| [`LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin`](../../V2.6.0/firmware/LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin) | Update of a board on which this firmware is already running (release name `LED-Controller_Mini`) | `a2c8444de24ade6c9adf6a1eda5b74284323e7ee11017075d6014c7c5fb63bd6` |

**This revision has the status design. The images have not been installed on a board.**

## First installation

The firmware is installed through the onboard USB-C port.

**V2.1.0:** the part U12 does not block reverse current (see [Known issues](../README.md#known-issues)). During the installation through USB, no LED strip should be connected to the board.

1. The board is connected to the computer with a USB cable.
2. The file `LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin` is installed with esptool 5 or later: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin`. With esptool 4 the command is `write_flash` instead of `write-flash`.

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

Later updates are installed through the WLED web interface (manual OTA update). The file `LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin` is installed in this way. WLED 16 rejects a file with a different release name unless the option "Ignore firmware validation" is selected.

## Compiling the firmware

The files were compiled and checked with WLED 16.0.1 (commit `29b389df1c1aaec6ff53aea742d17063b985906c`). The ready-made images are a modified version of WLED 16.0.1. The changes are the patches and the build settings in the folder of revision V2.6.0; the date of each change is in the header of the patch. The file [`THIRD_PARTY_NOTICES.md`](../../V2.6.0/firmware/THIRD_PARTY_NOTICES.md) lists the complete source code of the images.

1. The WLED source code is downloaded in this version.
2. The folder `patches` is copied into the WLED folder. The patches `ina226_shunt_microohm.patch` and `temperature_sensor_clone.patch` are applied there, for example with `git apply patches/ina226_shunt_microohm.patch` or with `patch -p1 < patches/ina226_shunt_microohm.patch`. The patch `optional_ir_code_display.patch` is optional and is not contained in the ready-made images.
3. The file `platformio_override.ini` is copied into the WLED folder.
4. The firmware is built with PlatformIO: `pio run -e led_controller_mini`
5. The firmware is installed, the first time through USB and later through the WLED web interface (manual OTA update).

The full image is made from the build results with esptool 5 or later (with esptool 4 the command is `merge_bin`). The files `bootloader.bin`, `partitions.bin` and `firmware.bin` are in the folder `.pio/build/led_controller_mini` of the WLED folder. The file `boot_app0.bin` is in the folder `tools/partitions` of the PlatformIO package `framework-arduinoespressif32`. Command: `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-assignment-identical-for-v21-to-v26" id="pin-assignment-identical-for-v21-to-v26"></a><a name="pin-assignment-identical-for-v210-to-v260" id="pin-assignment-identical-for-v210-to-v260"></a>

<details>
<summary><b>Pin assignment (identical for V2.1.0 to V2.6.0)</b></summary>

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

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-led-controller-mini-v21" id="firmware-für-den-led-controller-mini-v21"></a>

# Firmware für den LED-Controller Mini V2.1.0

Mit den Dateien in diesem Ordner wird [WLED](https://github.com/wled/WLED) für diese Fassung der Platine übersetzt.

**Status:** Diese Fassung hat den Status Entwurf. Deshalb wurden diese Einstellungen auf dieser Fassung nicht getestet. Die Pin-Belegung ist für V2.1.0 bis V2.6.0 gleich.

**Lizenz:** Diese Dateien sind von WLED abgeleitet. Sie stehen unter der **EUPL 1.2** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht. Die fertigen Firmware-Images (im Ordner `firmware` der Fassung V2.6.0) enthalten außerdem Bibliotheken und Teile der Plattform für den ESP32. Mindestens eine dieser Komponenten gibt die GNU General Public License Version 3 (GPLv3) als Lizenz an. Die Images als Ganzes werden deshalb unter der GPLv3 weitergegeben (Kompatibilitätsklausel in Artikel 5 der EUPL). Die Datei [`THIRD_PARTY_NOTICES.md`](../../V2.6.0/firmware/THIRD_PARTY_NOTICES.md#deutsch) in diesem Ordner nennt alle Komponenten, ihre Lizenzen und den Quellcode.

## Dateien

| Datei | Verwendung |
|---|---|
| `platformio_override.ini` | Build-Einstellungen: die Pins dieser Platine, die WLED-Erweiterungen (Usermods AudioReactive, PIR_sensor_switch, INA226_v2 und Temperature) und der voreingestellte LED-Streifentyp SK6812 RGBW. |
| `patches/ina226_shunt_microohm.patch` | Strommessung: Der Wert des Messwiderstands wird in Mikroohm gespeichert. Der Standardwert wird mit `INA226_SHUNT_UOHM` eingestellt. Die Einstellungsseite nimmt dann Werte in Milliohm mit Nachkommastellen an. Unverändertes WLED nimmt nur ganze Milliohm an. |
| `patches/temperature_sensor_clone.patch` | Temperatursensor: Die Firmware akzeptiert auch DS18B20-kompatible Sensoren, deren Seriennummer eine ungültige Prüfsumme hat. Antwortet beim Start kein Sensor, sucht die Firmware alle 15 Sekunden erneut. Bei einem Fehler zeigt die Informationsseite eine Diagnosezeile. Die Bezeichnung der Diagnosezeile ist auf Deutsch (Temp-Diagnose). |
| `patches/optional_ir_code_display.patch` | Optional: Die Informationsseite zeigt den zuletzt empfangenen Infrarot-Code. Das hilft beim Zuordnen der Tasten einer beliebigen Fernbedienung. Die hinzugefügten Texte sind auf Englisch. |

Die Patches sind dieselben Dateien wie in den Ordnern `firmware` des LED-Controllers Lite Dev.

## Fertige Firmware-Images

Die Images wurden aus den Dateien in diesem Ordner mit WLED 16.0.1 übersetzt (Build-Umgebung `esp32s3dev_8MB_qspi` von WLED, 8 MB Flash und 2 MB PSRAM wie auf dem Modul ESP32-S3-WROOM-1-N8R2). Der optionale Patch ist nicht enthalten. Die Images sind für V2.1.0 bis V2.6.0 gleich und liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.6.0](../../V2.6.0/firmware/README.md#deutsch).

| Datei | Verwendung | SHA256 |
|---|---|---|
| [`LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin`](../../V2.6.0/firmware/LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin) | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `3f3f02e63b8ef6e6d2e5e7fe0b7874241310946b43c5c2c10503a7c70834247a` |
| [`LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin`](../../V2.6.0/firmware/LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin) | Update einer Platine, auf der diese Firmware bereits läuft (Release-Name `LED-Controller_Mini`) | `a2c8444de24ade6c9adf6a1eda5b74284323e7ee11017075d6014c7c5fb63bd6` |

**Diese Fassung hat den Status Entwurf. Die Images sind auf keiner Platine installiert worden.**

## Erste Installation

Die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt.

**V2.1.0:** Das Bauteil U12 sperrt keinen Rückstrom (siehe [Bekannte Fehler](../README.md#bekannte-fehler)). Während der Installation über USB sollte kein LED-Streifen an der Platine angeschlossen sein.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin` wird mit esptool 5 oder neuer aufgespielt: `esptool --chip esp32s3 write-flash 0x0 LED-Controller-Mini_V2.6.0_WLED-16.0.1_full.bin`. Mit esptool 4 heißt der Befehl `write_flash` statt `write-flash`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der BOOT-Taster SW2 wird gedrückt gehalten.
2. Der RESET-Taster SW3 wird gedrückt und losgelassen. Der ESP32-S3 startet dann im Download-Modus.
3. Der BOOT-Taster SW2 wird losgelassen.

## Einrichtung nach dem ersten Start

WLED fragt beim ersten Start nach den WLAN-Daten. Danach werden in WLED die folgenden Einstellungen vorgenommen:

- **LED & Hardware:** Auf dieser Einstellungsseite werden der Typ, die Länge und die Farbreihenfolge der angeschlossenen LED-Streifen eingestellt.
- **Helligkeitsbegrenzung:** Der Wert „Maximum PSU Current“ unter „LED & Hardware“ hat den Standardwert von WLED. Er wird auf einen Wert eingestellt, der zum Netzteil passt.
- **Infrarot-Empfänger:** GPIO 11 ist voreingestellt. Der Typ der Fernbedienung wird unter „LED & Hardware“, Abschnitt „IR Remote“, ausgewählt. Beim ersten Start steht er auf „Remote disabled“.
- **Usermods:** Das Mikrofon (AudioReactive) und die Strommessung (INA226) sind beim ersten Start ausgeschaltet. Sie werden unter „Usermods“ eingeschaltet.
- **Strommessung:** Der INA226 hat eigene Messleitungen zum Messwiderstand. Der Standardwert ist der Nennwert von 1,0 mΩ. Er wird geprüft, indem der von WLED angezeigte Strom mit dem Strom verglichen wird, der mit einem Multimeter gemessen wird.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über die WLED-Oberfläche aufgespielt (manuelles OTA-Update). Auf diesem Weg wird die Datei `LED-Controller-Mini_V2.6.0_WLED-16.0.1_update.bin` aufgespielt. WLED 16 weist eine Datei mit einem anderen Release-Namen zurück, wenn die Option „Ignore firmware validation“ nicht ausgewählt ist.

## Firmware übersetzen

Die Dateien wurden mit WLED 16.0.1 übersetzt und geprüft (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`). Die fertigen Images sind eine geänderte Fassung von WLED 16.0.1. Die Änderungen sind die Patches und die Build-Einstellungen im Ordner der Fassung V2.6.0; das Datum jeder Änderung steht im Kopf des Patches. Die Datei [`THIRD_PARTY_NOTICES.md`](../../V2.6.0/firmware/THIRD_PARTY_NOTICES.md#deutsch) nennt den vollständigen Quellcode der Images.

1. Der Quellcode von WLED wird in dieser Version heruntergeladen.
2. Der Ordner `patches` wird in den WLED-Ordner kopiert. Dort werden die Patches `ina226_shunt_microohm.patch` und `temperature_sensor_clone.patch` angewendet, zum Beispiel mit `git apply patches/ina226_shunt_microohm.patch` oder mit `patch -p1 < patches/ina226_shunt_microohm.patch`. Der Patch `optional_ir_code_display.patch` ist optional und in den fertigen Images nicht enthalten.
3. Die Datei `platformio_override.ini` wird in den WLED-Ordner kopiert.
4. Die Firmware wird mit PlatformIO übersetzt: `pio run -e led_controller_mini`
5. Die Firmware wird aufgespielt, beim ersten Mal über USB und später über die WLED-Oberfläche (manuelles OTA-Update).

Das vollständige Image wird mit esptool 5 oder neuer aus den Ergebnissen des Übersetzens erstellt (mit esptool 4 heißt der Befehl `merge_bin`). Die Dateien `bootloader.bin`, `partitions.bin` und `firmware.bin` liegen im Ordner `.pio/build/led_controller_mini` des WLED-Ordners. Die Datei `boot_app0.bin` liegt im Ordner `tools/partitions` des PlatformIO-Pakets `framework-arduinoespressif32`. Befehl: `esptool --chip esp32s3 merge-bin -o full.bin 0x0 bootloader.bin 0x8000 partitions.bin 0xe000 boot_app0.bin 0x10000 firmware.bin`

<a name="pin-belegung-gleich-für-v21-bis-v26" id="pin-belegung-gleich-für-v21-bis-v26"></a><a name="pin-belegung-gleich-für-v210-bis-v260" id="pin-belegung-gleich-für-v210-bis-v260"></a>

<details>
<summary><b>Pin-Belegung (gleich für V2.1.0 bis V2.6.0)</b></summary>

| Funktion | GPIO |
|---|---|
| LED-Ausgang 1 / 2 | 4 / 5 |
| Taster (BOOT-Taster SW2) | 0 |
| Infrarot-Empfänger (Buchsenleiste J4) | 11 |
| I2C SDA / SCL (INA226 an Adresse 0x40, Stiftleiste J11) | 8 / 9 |
| Mikrofon INMP441: SD / WS / SCK | 12 / 13 / 14 |
| Bewegungsmelder (Stiftleiste J11, Pin 5) | 15 |
| Temperatursensor U17 | 10 |
| USB D− / D+ (Onboard-USB-C-Anschluss) | 19 / 20 |

</details>

</details>
