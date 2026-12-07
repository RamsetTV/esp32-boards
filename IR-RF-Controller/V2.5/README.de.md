# IR-RF-Controller V2.5

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.5 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.4

- Die Antennenanschlüsse sind durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt.

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.1](../V2.1/README.de.md), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.1 überein. Schaltplan der V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

| Bezeichner | V2.1 | V2.5 | Hinweis |
|---|---|---|---|
| J1 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |
| J7 | PJ-320A | PJ-3200 | 3,5-mm-Buchse eines anderen Typs; die Pin-Nummern unterscheiden sich, die Buchse liegt an denselben Netzen (IR_EXT über R7, IR_DRV am Transistor Q1) |
| J5, J6 | BWSMA-KWE-Z001 | KH-SMA-KWE17-G | längere SMA-Antennenanschlüsse; dieselben Verbindungen |

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | Kopie der Firmware der V2.1 (gleiche Pin-Belegung): ESPHome-Konfiguration und fertige Firmware-Images; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
