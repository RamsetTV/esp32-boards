# IR-RF-Controller V2.2

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V2.2 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.1

- Der Versionsaufdruck auf der Platine ist geändert. Abgesehen von diesem Aufdruck stimmen die Fertigungsdaten mit denen der V2.1 überein.

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.1](../V2.1/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.1 überein. Schaltplan der V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | Kopie der Firmware der V2.1 (gleiche Pin-Belegung): ESPHome-Konfiguration und fertige Firmware-Images (Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.de.md)); die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
