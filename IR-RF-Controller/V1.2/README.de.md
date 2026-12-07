# IR-RF-Controller V1.2

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../images/IR-RF-Controller_V1.2_3d.png" alt="3D-Ansicht des IR-RF-Controllers, Fassung V1.2" width="640">

*3D-Ansicht des Entwurfs, ohne das ESP32 DevKit dargestellt.*

Die V1.2 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 08.11.2026.

## Änderungen gegenüber der V1.1

- R7 ist auf 56 Ω geändert.
- Die Antennenleitungen sind überarbeitet.
- Der Aufdruck „Min. Supply: V:5 A:1.5“ (Mindestversorgung 5 V, 1,5 A) ist ergänzt, und einige Bauteilbezeichner sind versetzt.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen den DMX-Baustein ISO3082, den Schalter U2 (LM66100), die Betriebs-LED und die Belastbarkeit von R7 (0,1 W) mit einem externen Infrarot-Sender an J7. Einzelheiten stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../README.de.md#bekannte-fehler-der-v11).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller_V1.2_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V1.2_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller_V1.2_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V1.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | Kopie der Firmware der V1.1 (gleiche Pin-Belegung): ESPHome-Konfiguration und fertige Firmware-Images (Image-Dateien im Ordner `firmware` der [V2.0](../V2.0/firmware/README.de.md)); die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
