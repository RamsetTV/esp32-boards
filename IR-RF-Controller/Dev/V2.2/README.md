# IR-RF-Controller Dev V2.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.2_top.png" alt="Top side of the bare board IR-RF-Controller Dev V2.2, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.2_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V2.2, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.2 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-22.

## Changes from V2.1

- The version label on the board is changed. Apart from this label, the manufacturing data agree with those of V2.1.

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.1](../V2.1/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.1. Schematic of V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V2.1 (same pin assignment): ESPHome configuration; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V2.2

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.2_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.2, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.2_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.2, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.2 ist eine Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.1

- Der Versionsaufdruck auf der Platine ist geändert. Abgesehen von diesem Aufdruck stimmen die Fertigungsdaten mit denen der V2.1 überein.

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.1](../V2.1/README.md#deutsch): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.1 überein. Schaltplan der V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | Kopie der Firmware der V2.1 (gleiche Pin-Belegung): ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
