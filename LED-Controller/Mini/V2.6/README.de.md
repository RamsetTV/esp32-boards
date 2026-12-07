# LED-Controller Mini V2.6

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../../images/LED-Controller-Mini_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Mini, Fassung V2.6" width="640">

*3D-Ansicht des Entwurfs.*

Die V2.6 ist eine Fassung des [LED-Controllers Mini](../README.de.md) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1). Datum der Fassung: 26.11.2026.

## Änderungen gegenüber der V2.5

- Die Mikrofonanschlüsse sind um 3,81 mm versetzt, sodass ein rundes Mikrofonmodul die Stiftleiste J11 nicht mehr überdeckt.

Die offenen Punkte dieser Fassung und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.de.md#bekannte-punkte).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.de.md), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

| Bezeichner | V2.3 | V2.6 | Hinweis |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
