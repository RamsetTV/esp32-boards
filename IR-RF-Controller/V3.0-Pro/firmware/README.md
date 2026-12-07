# Firmware for IR-RF-Controller Pro V3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision Pro V3.0 and ready-made firmware images.

**Status:** this revision has the status design. The firmware compiles with ESPHome 2026.11.1. It has not been run on this board revision.

**Licence:** the firmware images contain the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `ir-rf-controller-pro_v3.0.yaml` | ESPHome configuration of this revision |
| `ir-rf-controller-pro_v3.0_neutral.yaml` | Configuration of the ready-made images. It takes over `ir-rf-controller-pro_v3.0.yaml` and removes the encryption key and the example buttons with fixed infrared codes. |
| `components/dmx512_rx/` | Own ESPHome component for DMX IN (receive only) |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |

DMX OUT uses the component [esphome-dmx512](https://github.com/andyboeh/esphome-dmx512). ESPHome downloads it during the compilation, fixed to one commit (entry `external_components` in the YAML file).

## Functions

- Network connection through LAN (W5500). This configuration does not use Wi-Fi.
- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board.
- DMX OUT: 13 channels for a fog machine, with warm-up lock, fog burst and automatic switch-off after a maximum time. The channel assignment is set in the section `substitutions` at the top of the YAML file.
- DMX IN: receive only.
- Relay, push button (short press: fog burst; press of 1 to 5 seconds: relay), power LED and two status LEDs. All three LEDs can be dimmed.
- Bluetooth proxy for Home Assistant.

## Ready-made firmware images

The images were compiled from `ir-rf-controller-pro_v3.0_neutral.yaml` with ESPHome 2026.11.1. They contain no encryption key.

| File | Use | SHA256 |
|---|---|---|
| `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin` | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. | `f9650e2701a5eb3171569a717cc7b318bd25cc0deb10d11f5ae3b7598cce63fe` |
| `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_ota.bin` | Update of a board on which ESPHome already runs (OTA update) | `4bdf7d4421508977be3192528705b6304f34f3d62cf861c65a8adc37ef6581d2` |

**The images are intended only for the first setup.** As long as one of these images is installed, the firmware accepts OTA updates without a key. Every device in the local network can install a different firmware. Right after the board has been added to Home Assistant, the image must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB-C port of the board.

1. The board is connected to the computer with a USB cable.
2. The file `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin` is installed with esptool: `esptool --chip esp32s3 write-flash 0x0 IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin`

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode.
2. The BOOT button SW2 is released.

## Setup after the first start

1. The board connects to the LAN through the RJ45 socket and gets its address by DHCP.
2. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
3. The image is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over the network (OTA update).

## Compiling the firmware

The files were compiled with ESPHome 2026.11.1.

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. The encryption key of the API in this file is replaced. This configuration does not use the entries for the Wi-Fi network and the access point. The file `secrets.yaml` is not published.
3. The file `ir-rf-controller-pro_v3.0.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX OUT transmitter:** after every start (switching on, restart, crash, after an OTA update) the transmitter of DMX OUT is off, and nothing reaches the DMX line at J10. The switch "DMX OUT Sender" switches it on. When the switch is turned off, the firmware switches the fog off, sets all DMX OUT channels to 0, sends these values for 0.2 seconds and then switches the transmitter off.
- **Switch SW3 in position THRU:** there is no hardware lock, and the firmware cannot read the position of the switch. "DMX OUT Sender" may be switched on only when SW3 is in position TERM. In position THRU the transmitter must stay off, because both transceivers are then connected to the same line.
- **Fog over DMX:** with the selector "Nebel Modus" in position DMX, the switch "Nebel" is blocked while "DMX OUT Sender" is off, and the log shows a warning. An automation that starts fog over DMX therefore has to switch "DMX OUT Sender" on first, again after every restart of the board.
- **OTA update:** at the start of an OTA update the firmware switches the fog off and sends one more DMX frame with the fog switched off. During the transfer no DMX frames are sent.
- **Log:** the log is output through the USB-C port and through the network (ESPHome, Home Assistant). J4 pin 3 is connected to GPIO43 (TXD0). At every start the boot ROM writes its messages there (115200 baud). A device on J4 pin 3 must ignore these characters.
- **UART at J4:** the configuration sets up UART0 at J4 (TX GPIO43, RX GPIO44, 115200 baud) as the entry `j4_uart` for extensions. This entry must stay the first entry of the list `uart`, otherwise DMX OUT is assigned to UART0 (comment in the YAML file).
- **Temperature sensor at J4 (option):** the YAML file contains a commented-out option for a temperature sensor DS18B20 at J4 pin 3. It is not active in the images.
- **DMX IN:** the received values are only reported as sensors ("DMX IN Signal", "DMX IN Kanal 1", frames per second, number of channels). They are not passed on to DMX OUT and do not switch any output. On the ESP32-S3 the component checks the start of a frame only by the level of the receive line. A frame that is not delimited correctly can therefore show wrong values in the sensors.
- **Radio remote control of the fog machine:** the configuration contains a fallback path to the fog machine through its radio remote control on 315 MHz. Radio transmission on 315 MHz is not permitted in every country. The local regulations must be checked before this function is used.
- The names of the entities are in German.

## Pin assignment and notes

The pin assignment is in the table [Pin assignment](../README.md#pin-assignment-esp32-s3) on the page of the revision. The notes in the section [Notes for the firmware](../README.md#notes-for-the-firmware) apply to this configuration.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den IR-RF-Controller Pro V3.0

Dieser Ordner enthält die ESPHome-Konfiguration der Fassung Pro V3.0 und fertige Firmware-Images.

**Status:** Diese Fassung hat den Status Entwurf. Die Firmware lässt sich mit ESPHome 2026.11.1 übersetzen. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

**Lizenz:** Die Firmware-Images enthalten die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller-pro_v3.0.yaml` | ESPHome-Konfiguration dieser Fassung |
| `ir-rf-controller-pro_v3.0_neutral.yaml` | Konfiguration der fertigen Images. Sie übernimmt `ir-rf-controller-pro_v3.0.yaml` und entfernt den Schlüssel für die Verschlüsselung und die Beispieltasten mit festen Infrarot-Codes. |
| `components/dmx512_rx/` | Eigene ESPHome-Komponente für DMX IN (nur Empfang) |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |

DMX OUT verwendet die Komponente [esphome-dmx512](https://github.com/andyboeh/esphome-dmx512). ESPHome lädt sie beim Übersetzen herunter, fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Netzwerkverbindung über LAN (W5500). Diese Konfiguration verwendet kein WLAN.
- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden.
- DMX OUT: 13 Kanäle für eine Nebelmaschine, mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung steht im Abschnitt `substitutions` am Anfang der YAML-Datei.
- DMX IN: nur Empfang.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais), Betriebs-LED und zwei Status-LEDs. Alle drei LEDs lassen sich dimmen.
- Bluetooth-Proxy für Home Assistant.

## Fertige Firmware-Images

Die Images wurden aus `ir-rf-controller-pro_v3.0_neutral.yaml` mit ESPHome 2026.11.1 übersetzt. Sie enthalten keinen Schlüssel.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `f9650e2701a5eb3171569a717cc7b318bd25cc0deb10d11f5ae3b7598cce63fe` |
| `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_ota.bin` | Update einer Platine, auf der ESPHome bereits läuft (OTA-Update) | `4bdf7d4421508977be3192528705b6304f34f3d62cf861c65a8adc37ef6581d2` |

**Die Images sind nur für die erste Einrichtung gedacht.** Solange eines dieser Images installiert ist, nimmt die Firmware OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen. Gleich nachdem die Platine in Home Assistant eingebunden ist, muss das Image durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-C-Anschluss der Platine aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin` wird mit esptool aufgespielt: `esptool --chip esp32s3 write-flash 0x0 IR-RF-Controller-Pro_V3.0_ESPHome-2026.11.1_factory.bin`

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus.
2. Der Taster BOOT (SW2) wird losgelassen.

## Einrichtung nach dem ersten Start

1. Die Platine verbindet sich über die RJ45-Buchse mit dem LAN und bezieht ihre Adresse über DHCP.
2. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
3. Das Image wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

## Update

Spätere Updates werden über das Netzwerk aufgespielt (OTA-Update).

## Firmware übersetzen

Die Dateien wurden mit ESPHome 2026.11.1 übersetzt.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei wird der Schlüssel für die Verschlüsselung der API ersetzt. Die Einträge für das WLAN und den Zugangspunkt verwendet diese Konfiguration nicht. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller-pro_v3.0.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **Sender von DMX OUT:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) ist der Sender von DMX OUT aus, und nichts gelangt auf die DMX-Leitung an J10. Der Schalter „DMX OUT Sender“ schaltet ihn ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle Kanäle von DMX OUT auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Sender aus.
- **Schalter SW3 in Stellung THRU:** Eine Sperre in der Hardware gibt es nicht, und die Firmware kann die Stellung des Schalters nicht lesen. „DMX OUT Sender“ darf nur eingeschaltet werden, wenn SW3 in Stellung TERM steht. In Stellung THRU muss der Sender aus bleiben, weil dann beide Bausteine an derselben Leitung liegen.
- **Nebel über DMX:** Steht die Auswahl „Nebel Modus“ auf DMX, ist der Schalter „Nebel“ gesperrt, solange „DMX OUT Sender“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT Sender“ einschalten, nach jedem Neustart der Platine erneut.
- **OTA-Update:** Zu Beginn eines OTA-Updates schaltet die Firmware den Nebel aus und sendet noch einen DMX-Rahmen mit ausgeschaltetem Nebel. Während der Übertragung werden keine DMX-Rahmen gesendet.
- **Protokoll:** Das Protokoll wird über den USB-C-Anschluss und über das Netzwerk ausgegeben (ESPHome, Home Assistant). J4 Stift 3 ist mit GPIO43 (TXD0) verbunden. Bei jedem Start schreibt der ROM-Lader dort seine Meldungen (115200 Baud). Ein Gerät an J4 Stift 3 muss diese Zeichen übergehen.
- **UART an J4:** Die Konfiguration richtet UART0 an J4 (TX GPIO43, RX GPIO44, 115200 Baud) als Eintrag `j4_uart` für Erweiterungen ein. Dieser Eintrag muss der erste Eintrag der Liste `uart` bleiben, sonst wird DMX OUT der UART0 zugeteilt (Kommentar in der YAML-Datei).
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3. In den Images ist sie nicht aktiv.
- **DMX IN:** Die empfangenen Werte werden nur als Sensoren gemeldet („DMX IN Signal“, „DMX IN Kanal 1“, Rahmen pro Sekunde, Kanalzahl). Sie werden nicht an DMX OUT weitergegeben und schalten keinen Ausgang. Auf dem ESP32-S3 prüft die Komponente den Beginn eines Rahmens nur am Pegel der Empfangsleitung. Ein nicht sauber abgegrenzter Rahmen kann deshalb falsche Werte in den Sensoren zeigen.
- **Funkfernbedienung der Nebelmaschine:** Die Konfiguration enthält einen Ersatzweg zur Nebelmaschine über deren Funkfernbedienung auf 315 MHz. Senden auf 315 MHz ist nicht in jedem Land erlaubt. Vor der Verwendung dieser Funktion sind die örtlichen Vorschriften zu prüfen.
- Die Namen der Entitäten sind deutsch.

## Pin-Belegung und Hinweise

Die Pin-Belegung steht in der Tabelle [Pin-Belegung](../README.md#pin-belegung-esp32-s3) auf der Seite der Fassung. Die Hinweise im Abschnitt [Hinweise für die Firmware](../README.md#hinweise-für-die-firmware) gelten für diese Konfiguration.

</details>
