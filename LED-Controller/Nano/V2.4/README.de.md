# LED-Controller Nano V2.4

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.4 ist eine Fassung des [LED-Controllers Nano](../README.de.md) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.3

- Die DC-Buchse J1 ist um 2,77 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Die offenen Punkte der aktuellen Fassung V2.5 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt. Diese Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md)) |
