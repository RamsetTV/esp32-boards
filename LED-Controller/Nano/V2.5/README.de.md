# LED-Controller Nano V2.5

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../../images/LED-Controller-Nano_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Nano, Fassung V2.5" width="640">

*3D-Ansicht des Entwurfs.*

Die V2.5 ist eine Fassung des [LED-Controllers Nano](../README.de.md) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.4

- Die Onboard-USB-C-Buchse J3 ist länger (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Die offenen Punkte dieser Fassung und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

| Bezeichner | V2.3 | V2.5 | Hinweis |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache) |
