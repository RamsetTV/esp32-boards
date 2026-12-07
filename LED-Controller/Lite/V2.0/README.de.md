# LED-Controller Lite V2.0

*English version: [README.md](README.md)*

**Status: in Hardware geprüfte Fassung (teilweise), auslaufend.** Die bekannten Fehler der V2.0 und die getesteten Funktionen stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.de.md#bekannte-fehler-der-v20), [Was auf der V2.0 getestet ist](../README.de.md#was-auf-der-v20-getestet-ist). Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt.

Die V2.0 ist die erste Fassung des [LED-Controllers Lite](../README.de.md) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 02.11.2026.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`LED-Controller-Lite_V2.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`LED-Controller-Lite_V2.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro: Die CPL nennt alle 126 Bauteile, die BOM die 104 oberflächenmontierten Bauteile. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre BOM und CPL nennen die 105 Bauteile für die Bestückung durch den Hersteller: die 104 oberflächenmontierten Bauteile und den XT60-Anschluss J1. Nach diesen Dateien wurden die getesteten Platinen gefertigt |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
