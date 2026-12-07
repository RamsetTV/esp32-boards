# IR-RF-Controller V1.1

*English version: [README.md](README.md)*

**Status: in Hardware geprüfte Fassung (teilweise).** Die bekannten Fehler der V1.1 und die getesteten Funktionen stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../README.de.md#bekannte-fehler-der-v11), [Was auf der V1.1 getestet ist](../README.de.md#was-auf-der-v11-getestet-ist).

<img src="../images/IR-RF-Controller_V1.1_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1" width="640">

*Foto der Fassung V1.1 mit dem ESP32-Modul und den Antennen.*

Die V1.1 ist die erste Fassung des [IR-RF-Controllers](../README.de.md) mit gestecktem ESP32 DevKitC. Datum der Fassung: 02.11.2026.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V1.1_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V1.1_schematic_overview_A3.pdf)). Von der V1.1 liegt kein Schaltplan-Export vor; diese PDFs sind aus denen der V1.2 abgeleitet, geändert sind der Wert von R7 und die Versionsangabe |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen: der vollständige Export aus EasyEDA Pro und die Dateien mit dem Zusatz `_JLC` mit nur den Spalten, die JLCPCB für das Hochladen verlangt |
| [`firmware/`](firmware/README.de.md) | ESPHome-Konfiguration für V1.1 bis V2.0 und fertige Firmware-Images (Image-Dateien im Ordner `firmware` der [V2.0](../V2.0/firmware/README.de.md)); die Firmware lässt sich übersetzen, auf einer Platine wurde sie noch nicht betrieben |
