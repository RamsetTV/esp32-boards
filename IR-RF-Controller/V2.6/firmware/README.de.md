# Firmware für den IR-RF-Controller V2.6

*English version: [README.md](README.md)*

Dieser Ordner enthält die ESPHome-Konfiguration der Fassung V2.6 und fertige Firmware-Images.

**Status:** Diese Fassung hat den Status Entwurf. Die Firmware lässt sich mit ESPHome 2026.11.1 übersetzen. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

**Lizenz:** Die Firmware-Images enthalten die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller_v2.6.yaml` | ESPHome-Konfiguration dieser Fassung |
| `ir-rf-controller_v2.6_neutral.yaml` | Konfiguration der fertigen Images. Sie übernimmt `ir-rf-controller_v2.6.yaml` und entfernt die Netzwerkdaten, den Schlüssel für die Verschlüsselung und die Beispieltasten mit festen Infrarot-Codes. |
| `components/dmx512_rx/` | Eigene ESPHome-Komponente für DMX IN (nur Empfang) |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |

DMX OUT verwendet die Komponente [esphome-dmx512](https://github.com/andyboeh/esphome-dmx512). ESPHome lädt sie beim Übersetzen herunter, fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden.
- DMX OUT: 13 Kanäle für eine Nebelmaschine, mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung steht im Abschnitt `substitutions` am Anfang der YAML-Datei.
- DMX IN: nur Empfang.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais), Betriebs-LED und zwei Status-LEDs. Alle drei LEDs lassen sich dimmen.
- Messung der 5-V-Versorgung (Jumper JP1 in Stellung 5V).
- Bluetooth-Proxy für Home Assistant.

## Fertige Firmware-Images

Die Images wurden aus `ir-rf-controller_v2.6_neutral.yaml` mit ESPHome 2026.11.1 übersetzt. Sie enthalten keine Netzwerkdaten und keinen Schlüssel.

| Datei | Verwendung | SHA256 |
|---|---|---|
| `IR-RF-Controller_V2.6_ESPHome-2026.11.1_factory.bin` | Erste Installation über USB. Die Datei enthält den Bootloader, die Partitionstabelle und die Firmware. Sie wird ab Adresse 0x0 geschrieben. | `0388f65cb4efc285cfd2e5f5972b3ecd16d34bad380c7acbe31bef679e7478a0` |
| `IR-RF-Controller_V2.6_ESPHome-2026.11.1_ota.bin` | Update einer Platine, auf der ESPHome bereits läuft (OTA-Update) | `924b5e75bbc49c81de59e9b7dbe281c8164a9e0bc374762290e0739596c5de1f` |

**Die Images sind nur für die erste Einrichtung gedacht.** Solange eines dieser Images installiert ist, gilt:

- Der Einrichtungs-Zugangspunkt „IR-RF-Controller Setup“ hat kein Passwort. Seine Einrichtungsseite nimmt auch eine Firmware-Datei an. Der Zugangspunkt ist beim ersten Start aktiv und später jedes Mal, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte.
- Die Firmware nimmt OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen.

Gleich nachdem die Platine in Home Assistant eingebunden ist, muss das Image durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt. Solange das DevKit auf der Platine steckt, steht das Relais K1 direkt vor diesem Anschluss, und ein USB-Stecker lässt sich nicht einstecken. Für die erste Installation wird das DevKit deshalb aus den Buchsenleisten gezogen und danach wieder gesteckt.

1. Das DevKit wird aus den Buchsenleisten gezogen und über ein USB-Kabel mit dem Computer verbunden.
2. Die Datei `IR-RF-Controller_V2.6_ESPHome-2026.11.1_factory.bin` wird mit esptool aufgespielt: `esptool --chip esp32 write-flash 0x0 IR-RF-Controller_V2.6_ESPHome-2026.11.1_factory.bin`
3. Das DevKit wird wieder auf die Platine gesteckt.

## Einrichtung nach dem ersten Start

1. Die Platine öffnet den Zugangspunkt „IR-RF-Controller Setup“. Nach dem Verbinden mit diesem Zugangspunkt öffnet sich die Einrichtungsseite. Dort werden das WLAN ausgewählt und sein Passwort eingegeben.
2. Die Platine speichert diese Daten und verbindet sich mit dem WLAN.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Das Image wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

Eine Einrichtung über die serielle Schnittstelle (Improv über USB) ist auf dieser Platine nicht möglich, weil der Logger dieser Konfiguration keine UART verwendet.

## Update

Spätere Updates werden über WLAN aufgespielt (OTA-Update oder Einrichtungsseite des Zugangspunkts).

## Firmware übersetzen

Die Dateien wurden mit ESPHome 2026.11.1 übersetzt.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei wird jeder Wert ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller_v2.6.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **Sender von DMX OUT:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) ist der Sender von DMX OUT aus, und nichts gelangt auf die DMX-Leitung an J10. Der Schalter „DMX OUT Sender“ schaltet ihn ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle Kanäle von DMX OUT auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Sender aus.
- **Schalter SW2 in Stellung THRU:** Eine Sperre in der Hardware gibt es nicht, und die Firmware kann die Stellung des Schalters nicht lesen. „DMX OUT Sender“ darf nur eingeschaltet werden, wenn SW2 in Stellung TERM steht. In Stellung THRU muss der Sender aus bleiben, weil dann beide Bausteine an derselben Leitung liegen.
- **Nebel über DMX:** Steht die Auswahl „Nebel Modus“ auf DMX, ist der Schalter „Nebel“ gesperrt, solange „DMX OUT Sender“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT Sender“ einschalten, nach jedem Neustart der Platine erneut.
- **OTA-Update:** Zu Beginn eines OTA-Updates über ESPHome oder Home Assistant schaltet die Firmware den Nebel aus und sendet noch einen DMX-Rahmen mit ausgeschaltetem Nebel. Während der Übertragung werden keine DMX-Rahmen gesendet. Ein Firmware-Upload über die Einrichtungsseite des Zugangspunkts enthält diesen Schritt nicht.
- **Protokoll:** Der Logger hat keine serielle Ausgabe (`baud_rate: 0`). Das Protokoll ist nur über das Netzwerk verfügbar (ESPHome, Home Assistant). J4 Stift 3 ist mit GPIO1 (TXD0) verbunden. Bei jedem Start schreibt der Bootloader dort seine Meldungen (115200 Baud), der ROM-Lader, solange GPIO15 beim Start high ist, und nach einem Absturz erscheint dort auch der Fehlerbericht. Ein Gerät an J4 Stift 3 muss diese Zeichen übergehen.
- **UART-Einträge:** Der erste Eintrag der Liste `uart` (`uart0_usb`) verwendet nur die Empfangsleitung GPIO3 und belegt die UART0. Dieser Eintrag muss der erste Eintrag bleiben, sonst wird DMX OUT der UART0 zugeteilt, und seine Daten erscheinen auch an GPIO1 an J4 Stift 3 (Kommentar in der YAML-Datei).
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3. In den Images ist sie nicht aktiv.
- **DMX IN:** Die empfangenen Werte werden nur als Sensoren gemeldet („DMX IN Signal“, „DMX IN Kanal 1“, Rahmen pro Sekunde, Kanalzahl). Sie werden nicht an DMX OUT weitergegeben und schalten keinen Ausgang.
- **Funkfernbedienung der Nebelmaschine:** Die Konfiguration enthält einen Ersatzweg zur Nebelmaschine über deren Funkfernbedienung auf 315 MHz. Senden auf 315 MHz ist nicht in jedem Land erlaubt. Vor der Verwendung dieser Funktion sind die örtlichen Vorschriften zu prüfen.
- Die Namen der Entitäten sind deutsch.

## Pin-Belegung und Hinweise

Die Pin-Belegung steht in der Tabelle [Pin-Belegung](../README.de.md#pin-belegung-esp32-devkitc) auf der Seite der Fassung. Die Hinweise im Abschnitt [Hinweise für die Firmware](../README.de.md#hinweise-für-die-firmware) gelten für diese Konfiguration.
