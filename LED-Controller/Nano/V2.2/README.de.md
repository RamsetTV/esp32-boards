# LED-Controller Nano V2.2

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.2 ist eine Fassung des [LED-Controllers Nano](../README.de.md) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 21.11.2026.

## Änderungen gegenüber der V2.1

- Nach einer Prüfung gegen die Datenblätter ist die Spule L1 durch einen Typ mit höherem Sättigungsstrom ersetzt.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft den Titel auf der Unterseite, der spiegelverkehrt gedruckt ist. Einzelheiten stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md)) |
