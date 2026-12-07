# LED-Controller Lite V2.1

*English version: [README.md](README.md)*

**Status: Entwurf, auslaufend.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt.

Die V2.1 ist eine Fassung des [LED-Controllers Lite](../README.de.md) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 08.11.2026.

## Änderungen gegenüber der V2.0

- Die Strommessung hat eigene Messleitungen vom INA226 zum Messwiderstand.
- Der Kondensator C34 (100 nF) ist direkt an den Eingang des 5-V-Wandlers U10 versetzt.
- Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610) statt XF-505P. Beide Typen haben dasselbe Anschlussbild. In der Bestückungsdatei (CPL) zeigen die Spalten „Device“ und „Footprint“ weiterhin den Namen XF-505P.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Diode D8, den Lüfter-Jumper JP3 und die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.de.md#bekannte-fehler-der-v20).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Lite_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Lite_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
