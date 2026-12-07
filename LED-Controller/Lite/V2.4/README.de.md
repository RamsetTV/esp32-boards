# LED-Controller Lite V2.4

*English version: [README.md](README.md)*

**Status: Entwurf, auslaufend.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt.

Die V2.4 ist eine Fassung des [LED-Controllers Lite](../README.de.md) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.3

- Der XT60-Anschluss J1 und die DC-Buchse J2 sind nach außen versetzt, sodass ihre Vorderseiten nahezu bündig mit der Außenseite der Gehäusewand sind (0,15 mm dahinter). Die Fertigungsdaten der [V2.3](../V2.3/README.de.md) in diesem Repository enthalten diese Änderung bereits. Bis auf die Fassungsnummer im Titel auf der Platine sind die Fertigungsdaten von V2.3 und V2.4 gleich.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.de.md#bekannte-fehler-der-v20).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
