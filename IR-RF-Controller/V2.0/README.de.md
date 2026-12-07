# IR-RF-Controller V2.0

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.0 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 20.11.2026.

## Änderungen gegenüber der V1.3

- Die Schaltung des Infrarot-Senders ist neu ausgelegt.
- Der DMX-Baustein ist auf den ISO3088 geändert.
- Die Umschaltung der Versorgung ist korrigiert.
- Für den isolierten DC/DC-Wandler ist eine Mindestlast ergänzt.
- Die Betriebs-LED ist gedimmt: R3 ist von 1 kΩ auf 22 kΩ geändert.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Betriebs-LED, die sich nicht abschalten lässt. Einzelheiten stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../README.de.md#bekannte-fehler-der-v11).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller_V2.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller_V2.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Berechnungen: [`Durchrechnung_V2.0.md`](docs/Durchrechnung_V2.0.md) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | Kopie der Firmware der V1.1 (gleiche Pin-Belegung): ESPHome-Konfiguration und fertige Firmware-Images; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
