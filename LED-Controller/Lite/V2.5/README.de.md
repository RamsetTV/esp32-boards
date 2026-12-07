# LED-Controller Lite V2.5

*English version: [README.md](README.md)*

**Status: Entwurf, auslaufend.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt.

<img src="../../images/LED-Controller-Lite_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Lite, Fassung V2.5" width="640">

*3D-Ansicht des Entwurfs, ohne das ESP32 DevKit dargestellt.*

Die V2.5 ist eine Fassung des [LED-Controllers Lite](../README.de.md) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 26.11.2026.

## Änderungen gegenüber der V2.4

- Die Mikrofonanschlüsse und der Lüfteranschluss sind vom ESP32-Modul weg versetzt, sodass ein rundes Mikrofonmodul neben das Modul passt.

Die Grenzen, die für alle Fassungen gelten (Temperatursensor, Schutzwiderstände R47 bis R50, Sicherungen), stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.de.md#bekannte-fehler-der-v20).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
