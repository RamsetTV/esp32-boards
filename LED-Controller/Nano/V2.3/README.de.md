# LED-Controller Nano V2.3

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.3 ist eine Fassung des [LED-Controllers Nano](../README.de.md) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.2

- Die Beschriftung auf der Platine folgt dem Schema der Lite: Die Ausgangsklemme ist mit „+ D −“ beschriftet, Ausgang und Sicherungswert sind auf der Unterseite aufgedruckt, und der Titel auf der Unterseite, der spiegelverkehrt gedruckt war, ist korrigiert.
- Drei Masse-Durchkontaktierungen sind versetzt und eine ist entfernt, sodass alle Masse-Durchkontaktierungen mindestens 10 mil (0,25 mm) Abstand zu anderem Kupfer haben.

Die offenen Punkte der aktuellen Fassung V2.5 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt. Diese Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md)) |
