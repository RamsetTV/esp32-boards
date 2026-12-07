# Firmware for IR-RF-Controller V1.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains a copy of the firmware of revision [V1.1](../../V1.1/firmware/README.md): the ESPHome configuration. The ready-made firmware images are stored once, in the `firmware` folder of revision [V2.0](../../V2.0/firmware/README.md). The revisions V1.1, V1.2, V1.3 and V2.0 have the same pin assignment of the ESP32 (comparison of the netlists in the manufacturing data). The configuration and the images are therefore the same for these revisions. The file names and the project version that Home Assistant shows refer to V1.1.

**Status:** this revision has the status design. The configuration is derived from the configuration of revision [V2.6](../../V2.6/firmware/README.md) and adapted to the pin assignment of these revisions. The firmware compiles with ESPHome 2026.11.1. It has not been run on this board revision.

**Licence:** the firmware images contain the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `ir-rf-controller_v1.1.yaml` | ESPHome configuration for the revisions V1.1, V1.2, V1.3 and V2.0 |
| `ir-rf-controller_v1.1_neutral.yaml` | Configuration of the ready-made images. It takes over `ir-rf-controller_v1.1.yaml` and removes the network data, the encryption key and the example buttons with fixed infrared codes. |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |

DMX uses the component [esphome-dmx512](https://github.com/andyboeh/esphome-dmx512). ESPHome downloads it during the compilation, fixed to one commit (entry `external_components` in the YAML file).

## Functions

- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board.
- DMX: 13 channels for a fog machine, with warm-up lock, fog burst and automatic switch-off after a maximum time. The channel assignment is set in the section `substitutions` at the top of the YAML file. The connectors DMX IN (J9) and DMX OUT (J10) are connected in parallel to one transceiver (U7). The firmware only sends.
- Relay, push button (short press: fog burst; press of 1 to 5 seconds: relay) and two status LEDs. Both status LEDs can be dimmed. The power LED is connected to the supply and cannot be switched by the firmware.
- Bluetooth proxy for Home Assistant.

## Differences from the configuration of V2.6

- GPIO assignment of these revisions (table "Pin assignment" below).
- No DMX IN: these revisions have one DMX transceiver for both connectors. The component `dmx512_rx` and the DMX IN sensors are removed.
- No measurement of the 5 V supply. These revisions have no voltage divider for it.
- The logger uses UART0: the log is output on the USB port of the DevKitC (115200 baud) and through the network. GPIO1 and GPIO3 are not connected on these boards.
- No entity for the power LED, because LED1 cannot be switched on these revisions.
- The option for a temperature sensor DS18B20 uses J4 pin 3 (GPIO22).

## Ready-made firmware images

The images were compiled from `ir-rf-controller_v1.1_neutral.yaml` with ESPHome 2026.11.1. They are the same for the revisions V1.1, V1.2, V1.3 and V2.0 and are stored once, in the `firmware` folder of revision [V2.0](../../V2.0/firmware/README.md).

| File | Use | SHA256 |
|---|---|---|
| [`IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin`](../../V2.0/firmware/IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin) | First installation through USB. The file contains the bootloader, the partition table and the firmware. It is written from address 0x0. The file is stored in the `firmware` folder of revision V2.0. | `e62d8b734d0bf8c7fcd17c089836f88315551d877d7233ce72c5c82ee367d9bd` |
| [`IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin`](../../V2.0/firmware/IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin) | Update of a board on which ESPHome already runs (OTA update). The file is stored in the `firmware` folder of revision V2.0. | `f4aa5b0c8a82006c8c5f5dffd63d7d7c5aed19ed4fe9bdd6e5c2d8254ee6c49c` |

**The images are intended only for the first setup.** As long as one of these images is installed, the following applies:

- The setup access point "IR-RF-Controller Setup" has no password. Its setup page also accepts a firmware file. The access point is active at the first start and later each time the board has had no Wi-Fi connection for 90 seconds.
- The firmware accepts OTA updates without a key. Every device in the local network can install a different firmware.

Right after the board has been added to Home Assistant, the image must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC. While the DevKit is plugged into the board, the relay K1 stands directly in front of this port, and a USB plug cannot be inserted. For the first installation the DevKit is therefore taken out of its socket strips and plugged in again afterwards.

1. The DevKit is taken out of its socket strips and connected to the computer with a USB cable.
2. The file `IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin` is installed in one of the following ways:
   - With esptool: `esptool --chip esp32 write-flash 0x0 IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin`
   - With [ESPHome Web](https://web.esphome.io) in a browser with Web Serial (for example Chrome or Edge): after the buttons "Connect" and "Install", the file `IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin` is selected.
3. The DevKit is plugged into the board again.

## Setup after the first start

1. The board opens the access point "IR-RF-Controller Setup". After a connection to this access point the setup page opens. On this page the Wi-Fi network is selected and its password is entered.
2. The board stores these data and connects to the Wi-Fi network.
3. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
4. The image is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over Wi-Fi (OTA update or setup page of the access point). The file `IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin` is not suitable for the first installation. It is used only for an update of a board on which ESPHome already runs:

- With the ESPHome command line: `esphome upload --file IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin --device <IP address>`
- Through the setup page of the access point.

## Compiling the firmware

The files were compiled with ESPHome 2026.11.1.

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. Every value in this file is replaced: name and password of the Wi-Fi network, password of the setup access point (at least 8 characters) and encryption key of the API. The file `secrets.yaml` is not published.
3. The file `ir-rf-controller_v1.1.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX transmitter:** after every start (switching on, restart, crash, after an OTA update) the DMX driver is off, and nothing reaches the DMX line at J9 and J10. The switch "DMX OUT Sender" switches it on. When the switch is turned off, the firmware switches the fog off, sets all DMX channels to 0, sends these values for 0.2 seconds and then switches the driver off.
- **Connectors J9 and J10:** both XLR connectors are connected in parallel to the same transceiver. "DMX OUT Sender" may be switched on only when no other device sends on this DMX line, because both drivers would then work against each other. Jumper JP1 connects the termination resistor R18 (120 Ω) between DMX A and DMX B. It is set only when the board is at the end of the DMX line.
- **Fog over DMX:** with the selector "Nebel Modus" in position DMX, the switch "Nebel" is blocked while "DMX OUT Sender" is off, and the log shows a warning. An automation that starts fog over DMX therefore has to switch "DMX OUT Sender" on first, again after every restart of the board.
- **OTA update:** at the start of an OTA update through ESPHome or Home Assistant the firmware switches the fog off and sends one more DMX frame with the fog switched off. During the transfer no DMX frames are sent. A firmware upload through the setup page of the access point does not include this step.
- **Log:** the log is output through the network (ESPHome, Home Assistant) and on the USB port of the DevKitC (115200 baud). The USB port can be used only while the DevKit is not plugged into the board, because the relay K1 stands in front of it.
- **Temperature sensor at J4 (option):** the YAML file contains a commented-out option for a temperature sensor DS18B20 at J4 pin 3 (GPIO22). A resistor of 4.7 kΩ between J4 pin 3 and J4 pin 1 (3.3 V) is needed, or a sensor module with this resistor. The option is not active in the images.
- **DMX transceiver ISO3082 (V1.1 to V1.3):** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s (see the known issues of V1.1 on the [page of the IR-RF-Controller](../../README.md#known-issues-of-v11)). V2.0 uses the ISO3088.
- **Socket J7 on V1.1 to V1.3:** the configuration drives the infrared transmitter with a duty cycle of 50 %. With an external transmitter at J7, R7 is loaded beyond its rating of 0.1 W while the board transmits: about 0.30 W on V1.1 (22 Ω) and about 0.12 W on V1.2 and V1.3 (56 Ω). On V1.2 and V1.3, `carrier_duty_percent` of `ir_tx` is set to 25 % in the YAML file when an external transmitter is plugged into J7 (about 0.06 W). On V1.1, 25 % is not sufficient (about 0.15 W). There, J7 is used only for short transmissions, or R7 is replaced with a resistor of 56 Ω, size 0603, rated 0.25 W (for example Panasonic ERJ-PA3F56R0V, as from V2.0). The comment in the YAML file describes this.
- **Radio remote control of the fog machine:** the configuration contains a fallback path to the fog machine through its radio remote control on 315 MHz. Radio transmission on 315 MHz is not permitted in every country. The local regulations must be checked before this function is used.
- The names of the entities are in German.

## Pin assignment

Taken from the netlists in the manufacturing data of the revisions V1.1, V1.2, V1.3 and V2.0.

| GPIO | Function | Note |
|---|---|---|
| 34 | Push button SW1, pressed = low | input only; pull-up R13 (10 kΩ) and C13 (100 nF) on the board |
| 35 | Infrared receiver U5 (TSOP4838) | input only |
| 13 | Infrared transmitter (transistor Q1) | |
| 32 | 433 MHz module, GDO0 (transmit data) | |
| 33 | 433 MHz module, GDO2 (receive data) | |
| 25 | 868 MHz module, GDO0 (transmit data) | |
| 26 | 868 MHz module, GDO2 (receive data) | |
| 18, 19, 23 | SPI clock, MISO and MOSI of both radio modules | |
| 5 | Chip select of the 433 MHz module | strapping pin |
| 21 | Chip select of the 868 MHz module | |
| 27 | Relay K1 (transistor Q2) | |
| 14 | Status LED S1 | |
| 15 | Status LED S2 | strapping pin (MTDO) |
| 17 | DMX transmit data (U7, pin D) | |
| 16 | DMX receive data (U7, pin R) | pull-up R17 (10 kΩ); not used by the configuration |
| 4 | DMX driver enable (U7, pins DE and /RE) | pull-down R16 (10 kΩ) |
| 22 | Expansion header J4 pin 3 | free; option for a temperature sensor DS18B20 |
| 36 | Expansion header J4 pin 4 | input only; free |
| 39 | Expansion header J4 pin 5 | input only; free |
| 1, 3 | UART0 of the DevKitC (USB-serial converter) | not connected on the board; log output |
| 0, 12 | not connected on the board | strapping pins |
| 2 | not connected on the board | strapping pin |

Expansion header J4: pin 1 = 3.3 V, pin 2 = GND, pin 3 = GPIO22, pin 4 = GPIO36, pin 5 = GPIO39.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den IR-RF-Controller V1.3

Dieser Ordner enthält eine Kopie der Firmware der Fassung [V1.1](../../V1.1/firmware/README.md#deutsch): die ESPHome-Konfiguration. Die fertigen Firmware-Images liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.0](../../V2.0/firmware/README.md#deutsch). Die Fassungen V1.1, V1.2, V1.3 und V2.0 haben dieselbe Pin-Belegung des ESP32 (Vergleich der Netzlisten in den Fertigungsdaten). Die Konfiguration und die Images sind deshalb für diese Fassungen gleich. Die Dateinamen und die Projektversion, die Home Assistant anzeigt, beziehen sich auf die V1.1.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration ist von der Konfiguration der Fassung [V2.6](../../V2.6/firmware/README.md#deutsch) abgeleitet und an die Pin-Belegung dieser Fassungen angepasst. Die Firmware lässt sich mit ESPHome 2026.11.1 übersetzen. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

**Lizenz:** Die Firmware-Images enthalten die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller_v1.1.yaml` | ESPHome-Konfiguration für die Fassungen V1.1, V1.2, V1.3 und V2.0 |
| `ir-rf-controller_v1.1_neutral.yaml` | Konfiguration der fertigen Images. Sie übernimmt `ir-rf-controller_v1.1.yaml` und entfernt die Netzwerkdaten, den Schlüssel für die Verschlüsselung und die Beispieltasten mit festen Infrarot-Codes. |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |

DMX verwendet die Komponente [esphome-dmx512](https://github.com/andyboeh/esphome-dmx512). ESPHome lädt sie beim Übersetzen herunter, fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden.
- DMX: 13 Kanäle für eine Nebelmaschine, mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung steht im Abschnitt `substitutions` am Anfang der YAML-Datei. Die Anschlüsse DMX IN (J9) und DMX OUT (J10) liegen parallel an einem Baustein (U7). Die Firmware sendet nur.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais) und zwei Status-LEDs. Beide Status-LEDs lassen sich dimmen. Die Betriebs-LED hängt an der Versorgung und lässt sich von der Firmware nicht schalten.
- Bluetooth-Proxy für Home Assistant.

## Unterschiede zur Konfiguration der V2.6

- GPIO-Belegung dieser Fassungen (Tabelle „Pin-Belegung“ unten).
- Kein DMX IN: Diese Fassungen haben einen DMX-Baustein für beide Anschlüsse. Die Komponente `dmx512_rx` und die Sensoren von DMX IN sind entfernt.
- Keine Messung der 5-V-Versorgung. Diese Fassungen haben dafür keinen Spannungsteiler.
- Der Logger verwendet die UART0: Das Protokoll wird am USB-Anschluss des DevKitC (115200 Baud) und über das Netzwerk ausgegeben. GPIO1 und GPIO3 sind auf diesen Platinen nicht angeschlossen.
- Keine Entität für die Betriebs-LED, weil sich LED1 auf diesen Fassungen nicht schalten lässt.
- Die Option für einen Temperatursensor DS18B20 verwendet J4 Stift 3 (GPIO22).

## Fertige Firmware-Images

Die Images wurden aus `ir-rf-controller_v1.1_neutral.yaml` mit ESPHome 2026.11.1 übersetzt. Sie sind für die Fassungen V1.1, V1.2, V1.3 und V2.0 gleich und liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.0](../../V2.0/firmware/README.md#deutsch).

| Datei | Verwendung | SHA256 |
|---|---|---|
| [`IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin`](../../V2.0/firmware/IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin) | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. Die Datei liegt im Ordner `firmware` der Fassung V2.0. | `e62d8b734d0bf8c7fcd17c089836f88315551d877d7233ce72c5c82ee367d9bd` |
| [`IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin`](../../V2.0/firmware/IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin) | Update einer Platine, auf der ESPHome bereits läuft (OTA-Update). Die Datei liegt im Ordner `firmware` der Fassung V2.0. | `f4aa5b0c8a82006c8c5f5dffd63d7d7c5aed19ed4fe9bdd6e5c2d8254ee6c49c` |

**Die Images sind nur für die erste Einrichtung gedacht.** Solange eines dieser Images installiert ist, gilt:

- Der Einrichtungs-Zugangspunkt „IR-RF-Controller Setup“ hat kein Passwort. Seine Einrichtungsseite nimmt auch eine Firmware-Datei an. Der Zugangspunkt ist beim ersten Start aktiv und später jedes Mal, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte.
- Die Firmware nimmt OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen.

Gleich nachdem die Platine in Home Assistant eingebunden ist, muss das Image durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt. Solange das DevKit auf der Platine steckt, steht das Relais K1 direkt vor diesem Anschluss, und ein USB-Stecker lässt sich nicht einstecken. Für die erste Installation wird das DevKit deshalb aus den Buchsenleisten gezogen und danach wieder gesteckt.

1. Das DevKit wird aus den Buchsenleisten gezogen und über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin` wird auf einem der folgenden Wege aufgespielt:
   - Mit esptool: `esptool --chip esp32 write-flash 0x0 IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin`
   - Mit [ESPHome Web](https://web.esphome.io) in einem Browser mit Web Serial (zum Beispiel Chrome oder Edge): Nach den Schaltflächen „Connect“ und „Install“ wird die Datei `IR-RF-Controller_V1.1_ESPHome-2026.11.1_factory.bin` ausgewählt.
3. Das DevKit wird wieder auf die Platine gesteckt.

## Einrichtung nach dem ersten Start

1. Die Platine öffnet den Zugangspunkt „IR-RF-Controller Setup“. Nach dem Verbinden mit diesem Zugangspunkt öffnet sich die Einrichtungsseite. Dort werden das WLAN ausgewählt und sein Passwort eingegeben.
2. Die Platine speichert diese Daten und verbindet sich mit dem WLAN.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Das Image wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

## Update

Spätere Updates werden über WLAN aufgespielt (OTA-Update oder Einrichtungsseite des Zugangspunkts). Die Datei `IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin` eignet sich nicht für die erste Installation. Sie dient nur dem Update einer Platine, auf der ESPHome bereits läuft:

- Mit der ESPHome-Befehlszeile: `esphome upload --file IR-RF-Controller_V1.1_ESPHome-2026.11.1_ota.bin --device <IP-Adresse>`
- Über die Einrichtungsseite des Zugangspunkts.

## Firmware übersetzen

Die Dateien wurden mit ESPHome 2026.11.1 übersetzt.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei wird jeder Wert ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller_v1.1.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **DMX-Sender:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) ist der DMX-Treiber aus, und nichts gelangt auf die DMX-Leitung an J9 und J10. Der Schalter „DMX OUT Sender“ schaltet ihn ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle DMX-Kanäle auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Treiber aus.
- **Anschlüsse J9 und J10:** Beide XLR-Anschlüsse liegen parallel am selben Baustein. „DMX OUT Sender“ darf nur eingeschaltet werden, wenn kein anderes Gerät auf dieser DMX-Leitung sendet, weil sonst beide Treiber gegeneinander arbeiten. Der Jumper JP1 schaltet den Abschlusswiderstand R18 (120 Ω) zwischen DMX A und DMX B. Er wird nur gesetzt, wenn die Platine am Ende der DMX-Leitung liegt.
- **Nebel über DMX:** Steht die Auswahl „Nebel Modus“ auf DMX, ist der Schalter „Nebel“ gesperrt, solange „DMX OUT Sender“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT Sender“ einschalten, nach jedem Neustart der Platine erneut.
- **OTA-Update:** Zu Beginn eines OTA-Updates über ESPHome oder Home Assistant schaltet die Firmware den Nebel aus und sendet noch einen DMX-Rahmen mit ausgeschaltetem Nebel. Während der Übertragung werden keine DMX-Rahmen gesendet. Ein Firmware-Upload über die Einrichtungsseite des Zugangspunkts enthält diesen Schritt nicht.
- **Protokoll:** Das Protokoll wird über das Netzwerk (ESPHome, Home Assistant) und am USB-Anschluss des DevKitC (115200 Baud) ausgegeben. Der USB-Anschluss ist nur nutzbar, solange das DevKit nicht auf der Platine steckt, weil das Relais K1 davor steht.
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3 (GPIO22). Dafür wird ein Widerstand mit 4,7 kΩ zwischen J4 Stift 3 und J4 Stift 1 (3,3 V) benötigt oder ein Sensormodul mit diesem Widerstand. In den Images ist die Option nicht aktiv.
- **DMX-Baustein ISO3082 (V1.1 bis V1.3):** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s (siehe die bekannten Fehler der V1.1 auf der [Seite des IR-RF-Controllers](../../README.md#bekannte-fehler-der-v11)). Die V2.0 verwendet den ISO3088.
- **Buchse J7 auf der V1.1 bis V1.3:** Die Konfiguration betreibt den Infrarot-Sender mit einem Tastverhältnis von 50 %. Mit einem externen Sender an J7 wird R7 beim Senden über seine Belastbarkeit von 0,1 W hinaus belastet: etwa 0,30 W auf der V1.1 (22 Ω) und etwa 0,12 W auf der V1.2 und V1.3 (56 Ω). Auf der V1.2 und V1.3 wird `carrier_duty_percent` von `ir_tx` in der YAML-Datei auf 25 % gestellt, wenn an J7 ein externer Sender steckt (etwa 0,06 W). Auf der V1.1 reichen 25 % nicht (etwa 0,15 W). Dort wird J7 nur für kurze Sendungen verwendet, oder R7 wird durch einen Widerstand mit 56 Ω, Bauform 0603, 0,25 W ersetzt (zum Beispiel Panasonic ERJ-PA3F56R0V wie ab V2.0). Der Kommentar in der YAML-Datei beschreibt das.
- **Funkfernbedienung der Nebelmaschine:** Die Konfiguration enthält einen Ersatzweg zur Nebelmaschine über deren Funkfernbedienung auf 315 MHz. Senden auf 315 MHz ist nicht in jedem Land erlaubt. Vor der Verwendung dieser Funktion sind die örtlichen Vorschriften zu prüfen.
- Die Namen der Entitäten sind deutsch.

## Pin-Belegung

Aus den Netzlisten in den Fertigungsdaten der Fassungen V1.1, V1.2, V1.3 und V2.0 übernommen.

| GPIO | Funktion | Hinweis |
|---|---|---|
| 34 | Taster SW1, gedrückt = low | nur Eingang; Pull-up R13 (10 kΩ) und C13 (100 nF) auf der Platine |
| 35 | Infrarot-Empfänger U5 (TSOP4838) | nur Eingang |
| 13 | Infrarot-Sender (Transistor Q1) | |
| 32 | Funkmodul 433 MHz, GDO0 (Sendedaten) | |
| 33 | Funkmodul 433 MHz, GDO2 (Empfangsdaten) | |
| 25 | Funkmodul 868 MHz, GDO0 (Sendedaten) | |
| 26 | Funkmodul 868 MHz, GDO2 (Empfangsdaten) | |
| 18, 19, 23 | SPI-Takt, MISO und MOSI beider Funkmodule | |
| 5 | Chip-Select des Funkmoduls 433 MHz | Strapping-Pin |
| 21 | Chip-Select des Funkmoduls 868 MHz | |
| 27 | Relais K1 (Transistor Q2) | |
| 14 | Status-LED S1 | |
| 15 | Status-LED S2 | Strapping-Pin (MTDO) |
| 17 | DMX-Sendedaten (U7, Pin D) | |
| 16 | DMX-Empfangsdaten (U7, Pin R) | Pull-up R17 (10 kΩ); von der Konfiguration nicht verwendet |
| 4 | DMX-Treiberfreigabe (U7, Pins DE und /RE) | Pull-down R16 (10 kΩ) |
| 22 | Erweiterungsanschluss J4 Stift 3 | frei; Option für einen Temperatursensor DS18B20 |
| 36 | Erweiterungsanschluss J4 Stift 4 | nur Eingang; frei |
| 39 | Erweiterungsanschluss J4 Stift 5 | nur Eingang; frei |
| 1, 3 | UART0 des DevKitC (USB-Seriell-Wandler) | auf der Platine nicht angeschlossen; Ausgabe des Protokolls |
| 0, 12 | auf der Platine nicht angeschlossen | Strapping-Pins |
| 2 | auf der Platine nicht angeschlossen | Strapping-Pin |

Erweiterungsanschluss J4: Stift 1 = 3,3 V, Stift 2 = GND, Stift 3 = GPIO22, Stift 4 = GPIO36, Stift 5 = GPIO39.

</details>
