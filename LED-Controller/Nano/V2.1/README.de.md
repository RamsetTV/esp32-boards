# LED-Controller Nano V2.1

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.1 ist die erste Fassung des [LED-Controllers Nano](../README.de.md). Das Modul ESP32-C3 (ESP32-C3-MINI-1) ist auf die Platine gelötet. Datum der Fassung: 10.11.2026.

## Änderungen gegenüber dem ersten Stand vom 09.11.2026

- Der Abwärtswandler ist ein LMR51610 für eine Eingangsspannung bis 65 V.
- Der Taster ist von der Antenne weg versetzt.
- Die Leistungsflächen haben zusätzliche Durchkontaktierungen.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen die Spule L1 und den Titel auf der Unterseite, der spiegelverkehrt gedruckt ist. Einzelheiten stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md)) |
