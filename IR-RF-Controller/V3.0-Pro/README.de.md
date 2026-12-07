# IR-RF-Controller Pro V3.0

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../images/IR-RF-Controller-Pro_V3.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Pro, Fassung V3.0" width="640">

*3D-Ansicht des Entwurfs.*

Die Pro V3.0 (kurz V3 Pro) ist eine Variante des [IR-RF-Controllers](../README.de.md). Sie hat dieselben Funktionen wie die [V2.6](../V2.6/README.de.md). Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich.

## Unterschiede zur V2.6

| Merkmal | V2.6 | V3 Pro |
|---|---|---|
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32-S3-WROOM-1-N8, aufgelötet |
| LAN | nein | W5500, 10/100 Mbit/s, RJ45-Buchse |
| Power over Ethernet | nein | IEEE 802.3af |
| USB-C | nur Versorgung | Versorgung und Daten (Firmware über USB) |
| Schutz der Versorgung | Sicherung (2 A Haltestrom) und Schutzdiode | je eine elektronische Sicherung für USB und PoE, Schutzdiode |
| Taster BOOT | am DevKit | auf der Platine |
| Erweiterungsanschluss J4 | 3,3 V über eine Sicherung (200 mA Haltestrom), TX, Eingang IO36 über JP1 | 3,3 V über eine Sicherung (200 mA Haltestrom), TX und RX (UART0) |
| Messung der 5-V-Versorgung | über Jumper JP1 | nicht vorhanden |
| Kupferlagen | 2 | 4 |

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM) |
| Leiterplatte | 4 Kupferlagen, 94 × 94 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C (Aufdruck „Min. Supply: V:5 A:1.5“) oder PoE über die RJ45-Buchse |
| LAN | W5500 am SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C |
| PoE | Modul DP9900MTB-5V1.8A (IEEE 802.3af, Ausgang 5 V) |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei IR333-A, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838 |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3; Aufbau wie V2.6 |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Stromversorgung

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle.
- PoE hat Vorrang: Sobald die Sicherung des PoE-Zweigs eingeschaltet ist, trennt sie den USB-Zweig ab. Dafür ist keine Firmware nötig.
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Am USB-C-Eingang liegt eine Schutzdiode SMAJ15CA, am Eingang des PoE-Moduls eine Schutzdiode SMBJ58CA.

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz |
| J6 | SMA | Antenne 868 MHz |
| J7 | 3,5-mm-Buchse | externer Infrarot-Sender, mit ESD-Schutzdiode |
| J8 | Klemme, 3 Pin | Relaiskontakt: COM, NO, NC |
| J9 | XLR, 3 Pin, Stecker | DMX IN (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J10 | XLR, 3 Pin, Buchse | DMX OUT (gleiche Belegung) |
| J12 | RJ45 | LAN und PoE (Aufdruck „LAN / PoE“) |
| SW1 | Taster | Taster für die Firmware (Aufdruck „Button“) |
| SW2 | Taster | BOOT (GPIO0) |
| SW3 | Schiebeschalter | DMX: TERM oder THRU, wie bei der V2.6 |
| LED1 | LED | Betriebs-LED (PWR), über GPIO48 abschaltbar |
| LED5, LED6 | LED | Status-LEDs S1 und S2 |
| TP1 bis TP19 | Testpunkte | Messpunkte für Signale und Versorgungen |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller-Pro_V3.0_top.pdf) zeigt alle Bezeichner.

### Erweiterungsanschluss J4

| Stift | Aufdruck | Signal | Schaltung |
|---|---|---|---|
| 1 | 3V3 | 3,3 V | rückstellende Sicherung SMD0805P020TF (200 mA Haltestrom), ESD-Schutz |
| 2 | GND | Masse | |
| 3 | TX | GPIO43 (TXD0) | 220 Ω in Reihe, ESD-Schutz |
| 4 | RX | GPIO44 (RXD0) | 220 Ω in Reihe, ESD-Schutz |
| 5 | GND | Masse | |

Der ESD-Schutz an J4 ist ein Baustein SRV05-4.

**J4 ist ein 3,3-V-Anschluss.** An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. Zubehör, das aus Stift 1 versorgt wird, darf höchstens etwa 0,1 A aufnehmen, weil der Haltestrom der Sicherung mit der Temperatur sinkt (0,14 A bei 50 °C, 0,12 A bei 60 °C).

## DMX

Der DMX-Teil ist wie bei der V2.6 aufgebaut: getrennte Anschlüsse DMX IN (J9, Baustein U16) und DMX OUT (J10, Baustein U7), Spannungsregler TLV76750, Widerstände von 10 Ω in Reihe, Schutzdioden PSM712 und der Schalter SW3 mit den Stellungen TERM und THRU. Die Beschreibung steht auf der [Seite der V2.6](../V2.6/README.de.md#dmx).

In Stellung THRU sind beide Bausteine mit derselben Leitung verbunden. Eine Sperre in der Hardware gibt es nicht. Die Firmware kann die Stellung des Schalters nicht lesen. In Stellung THRU darf die Platine nicht senden: In der veröffentlichten Firmware muss der Schalter „DMX OUT Sender“ dann aus bleiben.

## Pin-Belegung (ESP32-S3)

Diese Belegung steht auch auf der Platine (Aufdruck „GPIO (ESPHome)“).

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT (SW2) | Strapping-Pin, 10 kΩ nach 3,3 V |
| 1 | Infrarot-Empfänger | |
| 2 | GDO2 433 MHz | |
| 4 | CS 433 MHz | 10 kΩ nach 3,3 V |
| 5 | SPI MOSI | beide Funkmodule |
| 6 | Taster SW1 | 10 kΩ nach 3,3 V |
| 7 | GDO0 868 MHz | |
| 8 | DMX IN TX (U16) | von der Firmware nicht verwendet, DMX IN empfängt nur |
| 9 | LAN RST (W5500) | 10 kΩ nach 3,3 V |
| 10 | LAN CS (W5500) | |
| 11 | LAN MOSI (W5500) | |
| 12 | LAN SCK (W5500) | |
| 13 | LAN MISO (W5500) | |
| 14 | LAN INT (W5500) | 10 kΩ nach 3,3 V |
| 15 | GDO2 868 MHz | |
| 16 | CS 868 MHz | 10 kΩ nach 3,3 V |
| 17 | DMX IN RX (U16) | 10 kΩ nach 3,3 V |
| 18 | DMX IN DE (U16) | 10 kΩ nach GND |
| 19 | USB D− | |
| 20 | USB D+ | |
| 21 | Relais | |
| 35 | DMX OUT TX (U7) | |
| 36 | DMX OUT DE (U7) | 10 kΩ nach GND; die Firmware hält ihn auf low, bis der Sender eingeschaltet wird |
| 37 | DMX OUT RX (U7) | 10 kΩ nach 3,3 V; von der Firmware nicht verwendet |
| 38 | Status-LED S1 | |
| 39 | Status-LED S2 | |
| 40 | SPI MISO | beide Funkmodule |
| 41 | SPI SCK | beide Funkmodule |
| 42 | GDO0 433 MHz | |
| 43 | J4 Stift 3 (TX) | TXD0 |
| 44 | J4 Stift 4 (RX) | RXD0 |
| 47 | Infrarot-Sender | |
| 48 | Betriebs-LED (PWR) | 100 kΩ nach GND |
| 3, 45, 46 | nicht belegt | Strapping-Pins, nicht beschaltet |

## Hinweise für die Firmware

- **Modul:** GPIO35, GPIO36 und GPIO37 sind nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt. Module mit Octal-PSRAM (zum Beispiel N8R8 oder N16R8) passen nicht zu dieser Belegung.
- **Download-Modus über USB-C:** nur nötig, wenn esptool keine Verbindung über USB herstellen kann. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus. Ohne gedrückten Taster startet er normal. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.
- **Startmeldungen an J4 Stift 3:** Die Strapping-Pins GPIO3, GPIO45 und GPIO46 sind nicht beschaltet. In diesem Zustand gibt der ROM-Lader bei jedem Start Meldungen aus (115200 Baud). J4 Stift 3 ist mit TXD0 (GPIO43) verbunden. Ein Gerät an J4 Stift 3 muss diese Meldungen beim Start dulden. Die veröffentlichte Konfiguration gibt das Protokoll der Firmware über den USB-C-Anschluss aus, nicht über J4.
- **LAN:** W5500 an einem eigenen SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **DMX:** Empfang an DMX IN über GPIO17, Senden an DMX OUT über GPIO35 mit DE an GPIO36. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach jedem Start aus und wird mit dem Schalter „DMX OUT Sender“ eingeschaltet (siehe die [README der Firmware](firmware/README.de.md)).
- Das Errata des ESP32 zu GPIO36 und GPIO39 betrifft den ESP32-S3 nicht.
- Eine Messung der 5-V-Versorgung gibt es auf dieser Fassung nicht. Alle ADC-fähigen Pins außer dem Strapping-Pin GPIO3 sind belegt.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Pro_V3.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Pro_V3.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, Bestückungsplan mit allen Bezeichnern ([`Assembly_IR-RF-Controller-Pro_V3.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.0_top.pdf)), siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | ESPHome-Konfiguration und fertige Firmware-Images; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
