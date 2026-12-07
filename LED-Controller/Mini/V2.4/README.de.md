# LED-Controller Mini V2.4

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.4 ist eine Fassung des [LED-Controllers Mini](../README.de.md) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.3

- Die DC-Buchse J2 ist um 1,25 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.6](../V2.6/firmware/README.md)) |
