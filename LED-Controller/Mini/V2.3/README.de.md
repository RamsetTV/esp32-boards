# LED-Controller Mini V2.3

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.3 ist eine Fassung des [LED-Controllers Mini](../README.de.md) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.2

- Der Widerstand R25 hat 24,9 kΩ statt 24 kΩ. Mit diesem Wert ist die 5-V-Versorgung der Steuerelektronik auf 5,0 V statt 5,17 V eingestellt.
- 240 Durchkontaktierungen in den Leistungsflächen sind entfernt.
- Die Beschriftung auf der Platine folgt dem Schema der Lite: Die Schrift ist größer, die Sicherungswerte sind aufgedruckt, und die Ausgänge sind zusätzlich auf der Unterseite beschriftet.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Mini_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.6](../V2.6/firmware/README.md)) |
