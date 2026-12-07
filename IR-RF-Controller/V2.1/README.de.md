# IR-RF-Controller V2.1

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.1 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 21.11.2026.

## Änderungen gegenüber der V2.0

- Die Infrarot-LEDs sind in einer Reihe angeordnet.
- Der Infrarot-Empfänger ist versetzt.
- Die 3,5-mm-Buchse ist um 2,1 mm zum Platinenrand hin versetzt.
- Die Betriebs-LED lässt sich über den ESP32 abschalten und dimmen (Transistor Q3 an GPIO2; R3 ist wieder 1 kΩ).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller_V2.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.1_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller_V2.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.1_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Ergänzung zu den Berechnungen: [`Durchrechnung_V2.1_Nachtrag.md`](docs/Durchrechnung_V2.1_Nachtrag.md) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | ESPHome-Konfiguration für V2.1 bis V2.5 und fertige Firmware-Images (Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.de.md)); die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
