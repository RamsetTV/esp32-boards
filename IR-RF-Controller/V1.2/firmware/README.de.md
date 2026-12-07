# Firmware für den IR-RF-Controller V1.2

*English version: [README.md](README.md)*

Dieser Ordner enthält eine Kopie der Firmware der Fassung [V1.1](../../V1.1/firmware/README.de.md): die ESPHome-Konfiguration. Die fertigen Firmware-Images liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.0](../../V2.0/firmware/README.de.md). Die Fassungen V1.1, V1.2, V1.3 und V2.0 haben dieselbe Pin-Belegung des ESP32 (Vergleich der Netzlisten in den Fertigungsdaten). Die Konfiguration und die Images sind deshalb für diese Fassungen gleich. Die Dateinamen und die Projektversion, die Home Assistant anzeigt, beziehen sich auf die V1.1.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration ist von der Konfiguration der Fassung [V2.6](../../V2.6/firmware/README.de.md) abgeleitet und an die Pin-Belegung dieser Fassungen angepasst. Die Firmware lässt sich mit ESPHome 2026.11.1 übersetzen. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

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

Die Images wurden aus `ir-rf-controller_v1.1_neutral.yaml` mit ESPHome 2026.11.1 übersetzt. Sie sind für die Fassungen V1.1, V1.2, V1.3 und V2.0 gleich und liegen nur einmal vor, im Ordner `firmware` der Fassung [V2.0](../../V2.0/firmware/README.de.md).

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
- **DMX-Baustein ISO3082 (V1.1 bis V1.3):** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s (siehe die bekannten Fehler der V1.1 auf der [Seite des IR-RF-Controllers](../../README.de.md#bekannte-fehler-der-v11)). Die V2.0 verwendet den ISO3088.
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
