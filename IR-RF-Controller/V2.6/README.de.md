# IR-RF-Controller V2.6

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../images/IR-RF-Controller_V2.6_3d.png" alt="3D-Ansicht des IR-RF-Controllers, Fassung V2.6" width="640">

*3D-Ansicht des Entwurfs, ohne das ESP32 DevKit dargestellt.*

Die V2.6 ist die Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Sie hat zwei getrennte DMX-Anschlüsse: DMX IN und DMX OUT. Ein Schalter verbindet beide Anschlüsse zu einer durchgeschleiften Leitung oder trennt sie und schließt den Eingang ab.

## Änderungen gegenüber V2.5

- Getrennte DMX-Anschlüsse für Eingang und Ausgang mit je einem eigenen Baustein ISO3088. Bisher teilten sich beide XLR-Anschlüsse einen Baustein.
- Schalter für DMX mit den Stellungen TERM und THRU.
- Spannungsregler TLV76750 für die isolierte 5-V-Versorgung beider DMX-Bausteine.
- Synchroner Abwärtswandler LMR51610 mit einer Spule von 3,3 µH für die 3,3-V-Versorgung, anstelle eines Linearreglers AMS1117-3.3.
- Sicherung (2 A Haltestrom) und Schutzdiode am USB-C-Eingang.
- Messung der 5-V-Versorgung an GPIO36. Der Jumper JP1 wählt zwischen dieser Messung und einem Eingang am Erweiterungsanschluss J4.
- Erweiterungsanschluss J4 neu belegt: 3,3 V, GND, TX (GPIO1), IO36 (über JP1), GND. Jeder Signalstift und der 3,3-V-Stift haben eine ESD-Schutzdiode. Der 3,3-V-Stift wird über eine rückstellende Sicherung (200 mA Haltestrom) versorgt.
- ESD-Schutzdiode an der 3,5-mm-Buchse für einen externen Infrarot-Sender.
- Geänderte GPIO-Belegung, siehe die Tabelle unten.

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt auf Buchsenleisten; zwei Buchsenleisten für die rechte Reihe erlauben die Reihenabstände 22,86 mm und 25,4 mm |
| Leiterplatte | 2 Kupferlagen, 93,98 × 93,98 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C; eine Versorgung von mindestens 5 V ist Voraussetzung; Aufdruck „Min. Supply: V:5 A:1.5“ |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei IR333-A, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838 |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3 |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Stromversorgung

- Die Platine wird über USB-C (J1) mit 5 V versorgt. Die Buchse meldet sich mit 5,1 kΩ an CC1 und CC2 als Verbraucher an.
- Hinter der Buchse liegen eine rückstellende Sicherung (1812L200/16GR, 2 A Haltestrom) und eine Schutzdiode SMF5.0A.
- Ein synchroner Abwärtswandler LMR51610YDBVR (U10, Schaltfrequenz 1,1 MHz) mit einer Spule von 3,3 µH (L1) erzeugt die 3,3 V der Platine. Ein Teiler aus 15 kΩ und 4,7 kΩ mit einem Vorwärtskondensator von 3,3 nF (C0G) stellt die Ausgangsspannung ein. Die berechnete Ausgangsspannung beträgt nominal 3,353 V und liegt mit allen Toleranzen zwischen 3,204 V und 3,542 V. Bei der vollen Last von 0,47 A beträgt die berechnete Verlustleistung von U10 0,24 W.
- Eine Versorgung von mindestens 5 V ist Voraussetzung für die Platine. Fällt die Spannung am Wandler bei einer Last von 0,47 A unter etwa 4,7 V bis 4,9 V, senkt der Wandler seine Schaltfrequenz. Das ist das vorgesehene Verhalten des Bauteils.
- Das DevKit wird über seinen 3,3-V-Pin versorgt. Ein Schalter LM66100 dazwischen sperrt den Rückstrom vom DevKit zur Platine. Der 5-V-Pin des DevKits ist nicht angeschlossen. Ist nur der USB-Anschluss des DevKits verbunden, sind die übrigen Teile der Platine nicht versorgt.
- Die DMX-Bausteine werden über den DC/DC-Wandler B0505S-1WR3 und den Spannungsregler TLV76750 galvanisch getrennt versorgt.

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V. Die Buchse führt keine Daten. |
| J2, J3, J11 | Buchsenleisten, je 19 Pin | Steckplatz für das ESP32 DevKitC. J3 und J11 liegen parallel für die beiden Reihenabstände. |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz |
| J6 | SMA | Antenne 868 MHz |
| J7 | 3,5-mm-Buchse | externer Infrarot-Sender, mit ESD-Schutzdiode |
| J8 | Klemme, 3 Pin | Relaiskontakt: COM, NO, NC |
| J9 | XLR, 3 Pin, Stecker | DMX IN (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J10 | XLR, 3 Pin, Buchse | DMX OUT (gleiche Belegung) |
| JP1 | Stiftleiste, 3 Pin, mit Jumper | Auswahl für GPIO36, siehe unten |
| SW1 | Taster | Taster für die Firmware (Aufdruck „Button“) |
| SW2 | Schiebeschalter | DMX: TERM oder THRU, siehe unten |
| LED1 | LED | Betriebs-LED (PWR), über GPIO2 abschaltbar |
| LED5, LED6 | LED | Status-LEDs S1 und S2 |
| TP1 bis TP17 | Testpunkte | Messpunkte für Signale und Versorgungen |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller_V2.6_top.pdf) zeigt alle Bezeichner.

### Erweiterungsanschluss J4

| Stift | Aufdruck | Signal | Schaltung |
|---|---|---|---|
| 1 | 3V3 | 3,3 V | rückstellende Sicherung SMD0805P020TF (200 mA Haltestrom), ESD-Schutzdiode |
| 2 | GND | Masse | |
| 3 | TX | GPIO1 (TXD0), nur Ausgang | 220 Ω in Reihe, ESD-Schutzdiode |
| 4 | IO36 | Eingang zu GPIO36, nur wenn JP1 auf EXT steht | 220 Ω in Reihe, ESD-Schutzdiode |
| 5 | GND | Masse | |

**J4 ist ein 3,3-V-Anschluss.** An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. Zubehör, das aus Stift 1 versorgt wird, darf höchstens etwa 0,1 A aufnehmen, weil der Haltestrom der Sicherung mit der Temperatur sinkt (0,14 A bei 50 °C, 0,12 A bei 60 °C).

GPIO1 ist auch mit dem USB-Seriell-Wandler des DevKits verbunden. Stift 3 gibt deshalb dieselben Daten aus wie die serielle Schnittstelle des DevKits. Das Aufspielen der Firmware über den USB-Anschluss des DevKits bleibt möglich. Hinweise zum Startverhalten stehen im Abschnitt „Hinweise für die Firmware“.

### Jumper JP1 (GPIO36)

| Stellung | Aufdruck | Wirkung |
|---|---|---|
| Stifte 2 und 3 | 5V | GPIO36 misst die 5-V-Versorgung über einen Spannungsteiler 150 kΩ / 100 kΩ. Bei 5,0 V liegen 2,0 V am Pin (Faktor 2,5). Gemessen wird hinter der Sicherung F1. |
| Stifte 1 und 2 | EXT | GPIO36 ist mit J4 Stift 4 verbunden. Der Spannungsteiler ist abgetrennt. |
| ohne Jumper | | GPIO36 ist offen. |

## DMX

- **J9 DMX IN** (XLR-Stecker) ist mit dem Baustein U8 verbunden. **J10 DMX OUT** (XLR-Buchse) ist mit dem Baustein U7 verbunden.
- Beide Bausteine sind über den DC/DC-Wandler B0505S-1WR3 und den Spannungsregler TLV76750 versorgt und galvanisch von der übrigen Platine getrennt (Aufdruck „DMX galvanically isolated“).
- Jede Datenleitung hat einen Widerstand von 10 Ω in Reihe zum Baustein. An jedem Anschluss liegt eine Schutzdiode PSM712.
- Die Bausteine haben eingebaute Fail-safe-Eingänge. Externe Widerstände für die Ruhelage gibt es nicht.
- Beim Start halten Widerstände nach GND die DE-Leitungen beider Bausteine auf low. Beide Bausteine empfangen dann und senden nicht.

### Schalter SW2

| Stellung | Aufdruck | Wirkung |
|---|---|---|
| TERM | „<TERM“ | Die Anschlüsse sind getrennt. DMX IN ist mit 120 Ω abgeschlossen (zwei Widerstände 240 Ω parallel). DMX OUT ist ein eigener Ausgang. |
| THRU | „THRU>“ | A und B von DMX IN sind direkt mit A und B von DMX OUT verbunden. Es gibt keinen Abschlusswiderstand. Der Weg von Buchse zu Buchse führt durch keinen Widerstand. |

In Stellung THRU sind beide Bausteine mit derselben Leitung verbunden. Eine Sperre in der Hardware, die das Senden in dieser Stellung verhindert, gibt es nicht. Die Firmware kann die Stellung des Schalters nicht lesen. In Stellung THRU darf die Platine nicht senden: In der veröffentlichten Firmware muss der Schalter „DMX OUT Sender“ dann aus bleiben.

## Pin-Belegung (ESP32 DevKitC)

Diese Belegung steht auch auf der Platine (Aufdruck „GPIO (ESPHome)“).

| GPIO | Funktion | Hinweis |
|---|---|---|
| 1 | J4 Stift 3 (TX) | TXD0, auch am USB-Seriell-Wandler des DevKits |
| 2 | Betriebs-LED (PWR) | Strapping-Pin, 100 kΩ nach GND |
| 3 | RXD0 | mit dem USB-Seriell-Wandler des DevKits verbunden; die veröffentlichte Firmware verwendet ihn nur als Empfangsleitung der UART0 (siehe [README der Firmware](firmware/README.de.md)) |
| 4 | DMX IN DE (U8) | 10 kΩ nach GND |
| 5 | CS 433 MHz | Strapping-Pin, 10 kΩ nach 3,3 V |
| 12 | DMX OUT DE (U7) | Strapping-Pin (MTDI), 10 kΩ nach GND; die Firmware hält ihn auf low, bis der Sender eingeschaltet wird |
| 13 | Infrarot-Sender | |
| 14 | Status-LED S1 | |
| 15 | Status-LED S2 | Strapping-Pin (MTDO), steuert die Startmeldungen |
| 16 | DMX OUT RX (U7) | 10 kΩ nach 3,3 V; von der Firmware nicht verwendet |
| 17 | DMX IN TX (U8) | von der Firmware nicht verwendet, DMX IN empfängt nur |
| 18 | SPI SCK | beide Funkmodule |
| 19 | SPI MISO | beide Funkmodule |
| 21 | CS 868 MHz | 10 kΩ nach 3,3 V |
| 22 | DMX OUT TX (U7) | |
| 23 | SPI MOSI | beide Funkmodule |
| 25 | GDO0 868 MHz | |
| 26 | GDO2 868 MHz | |
| 27 | Relais | |
| 32 | GDO0 433 MHz | |
| 33 | GDO2 433 MHz | |
| 34 | DMX IN RX (U8) | nur Eingang, 10 kΩ nach 3,3 V |
| 35 | Infrarot-Empfänger | nur Eingang |
| 36 | Messung 5 V oder Eingang J4 Stift 4 (über JP1) | nur Eingang, Errata, siehe unten |
| 39 | Taster SW1 | nur Eingang, 10 kΩ nach 3,3 V, 100 nF, Errata, siehe unten |
| 0 | nicht belegt | Strapping-Pin |

## Hinweise für die Firmware

- **Startmeldungen an J4 Stift 3:** Nach jedem Reset gibt der ROM-Lader des ESP32 Text auf GPIO1 aus (115200 Baud, 8N1, Ruhepegel high). Das geschieht, solange GPIO15 beim Start high ist. GPIO15 steuert die Status-LED S2, und sein Pegel beim Start ist nicht sicher; mit den Meldungen ist deshalb zu rechnen. Auch der Bootloader schreibt seine Meldungen auf GPIO1, und nach einem Absturz erscheint dort der Fehlerbericht. Ein Gerät an J4 Stift 3 muss diese Zeichen dulden. Damit die Firmware den Stift im Betrieb selbst nutzen kann, muss die serielle Ausgabe des Loggers abgeschaltet sein (in ESPHome `logger:` mit `baud_rate: 0`, wie in der veröffentlichten Konfiguration). Die Meldungen beim Start bleiben trotzdem.
- **GPIO36 und GPIO39 (Errata des ESP32):** Laut Errata des ESP32 (Version 3.1, Abschnitt GPIO-3.11) werden die Eingänge GPIO36 und GPIO39 für etwa 80 ns auf low gezogen, wenn bestimmte interne Baugruppen eingeschaltet werden (SAR-ADC, auch durch das WLAN). Abhilfe laut Espressif: Der SAR-ADC bleibt dauerhaft eingeschaltet. Ein ADC-Sensor in ESPHome hält den SAR-ADC ab dem Start eingeschaltet.
  - **Taster an GPIO39:** Der Eingang wird ohne Interrupt abgefragt (`use_interrupt: false`) und entprellt (`delayed_on_off: 30ms`). Ein Impuls von 80 ns löst dann keinen Tastendruck aus.
  - **GPIO36 in Stellung EXT:** Wird J4 Stift 4 als digitaler Eingang benutzt, muss die Firmware den SAR-ADC dauerhaft eingeschaltet halten.
  - DMX ist auf dieser Fassung nicht an GPIO36 oder GPIO39 angeschlossen.
- **Messung der 5-V-Versorgung (JP1 auf 5V):** ADC-Sensor an GPIO36 mit dem Messbereich bis etwa 2,45 V (in ESPHome `attenuation: 12db`) und dem Faktor 2,5. Der Messwert enthält die Fehler des ADC des ESP32 und die Toleranz der Widerstände (1 %).
- **GPIO34 bis GPIO39** sind nur Eingänge und haben keine internen Pull-up- oder Pull-down-Widerstände.
- **DMX:** Empfang an DMX IN über GPIO34, Senden an DMX OUT über GPIO22 mit DE an GPIO12. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach jedem Start aus und wird mit dem Schalter „DMX OUT Sender“ eingeschaltet (siehe die [README der Firmware](firmware/README.de.md)).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller_V2.6_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.6_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller_V2.6_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.6_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, Bestückungsplan mit allen Bezeichnern ([`Assembly_IR-RF-Controller_V2.6_top.pdf`](manufacturing/Assembly_IR-RF-Controller_V2.6_top.pdf)), siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | ESPHome-Konfiguration und fertige Firmware-Images; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
