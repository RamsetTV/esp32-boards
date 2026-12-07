# LED-Controller Mini V2.1

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.1 ist die älteste vorhandene Fassung des [LED-Controllers Mini](../README.de.md). Das Modul ESP32-S3 (ESP32-S3-WROOM-1) ist auf die Platine gelötet. Datum der Fassung: 08.11.2026.

## Änderungen gegenüber dem ersten Stand (V2.0)

- Der INA226 hat eigene Messleitungen zum Messwiderstand.
- Der Kondensator C34 sitzt direkt am Eingang des 5-V-Wandlers.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2 und die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Mini_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.6](../V2.6/firmware/README.md)) |
