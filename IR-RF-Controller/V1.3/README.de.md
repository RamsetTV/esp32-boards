# IR-RF-Controller V1.3

*English version: [README.md](README.md)*

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Die V1.3 ist eine Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 18.11.2026.

## Änderungen gegenüber der V1.2

- Die Beschriftung auf der Platine ist größer.
- Die Pin-Namen des ESP32-Moduls sind auf die Platine gedruckt.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen den DMX-Baustein ISO3082, den Schalter U2 (LM66100), die Betriebs-LED und die Belastbarkeit von R7 (0,1 W) mit einem externen Infrarot-Sender an J7. Einzelheiten stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../README.de.md#bekannte-fehler-der-v11).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V1.2](../V1.2/README.de.md): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V1.2 überein. Schaltplan der V1.2: [`../V1.2/schematic/`](../V1.2/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.de.md) | Kopie der Firmware der V1.1 (gleiche Pin-Belegung): ESPHome-Konfiguration und fertige Firmware-Images (Image-Dateien im Ordner `firmware` der [V2.0](../V2.0/firmware/README.de.md)); die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
