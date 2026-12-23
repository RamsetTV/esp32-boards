# IR-RF-Controller Dev V2.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ❌ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ❌ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built <sub><sup>*1</sup></sub> | ⚠️ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub><br>
<sub>*1 The image was built for revision V2.1 and also applies to this revision.</sub>
<!-- /checks -->

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V2.5_3d.png" alt="3D view of the IR-RF-Controller Dev V2.5" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.5_3d_top.png" alt="Top side of the IR-RF-Controller Dev V2.5, 3D view" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.5_3d_bottom.png" alt="Bottom side of the IR-RF-Controller Dev V2.5, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.5_top.png" alt="Top side of the bare board IR-RF-Controller Dev V2.5, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.5_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V2.5, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.5 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-22.

## Changes from V2.4

- The antenna connectors are replaced by a longer type that can be fastened to the enclosure with a nut.

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.1](../V2.1/README.md), with the parts of another type listed below. Apart from the connections of these parts, the netlist in the manufacturing data agrees with that of V2.1. Schematic of V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

| Designator | V2.1 | V2.5 | Note |
|---|---|---|---|
| J1 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |
| J7 | PJ-320A | PJ-3200 | 3.5 mm socket of another type; the pin numbers differ, the socket is connected to the same nets (IR_EXT through R7, IR_DRV at transistor Q1) |
| J5, J6 | BWSMA-KWE-Z001 | KH-SMA-KWE17-G | longer SMA antenna connectors; same connections |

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

# IR-RF-Controller Dev V2.5

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ❌ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ❌ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt <sub><sup>*1</sup></sub> | ⚠️ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub><br>
<sub>*1 Das Image wurde für die Fassung V2.1 gebaut und gilt auch für diese Fassung.</sub>
<!-- /checks -->

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V2.5_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.5" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.5_3d_top.png" alt="Oberseite des IR-RF-Controllers Dev V2.5, 3D-Ansicht" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.5_3d_bottom.png" alt="Unterseite des IR-RF-Controllers Dev V2.5, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.5_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.5, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.5_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.5, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.5 ist eine Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.4

- Die Antennenanschlüsse sind durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt.

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.1](../V2.1/README.md#deutsch), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.1 überein. Schaltplan der V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

| Bezeichner | V2.1 | V2.5 | Hinweis |
|---|---|---|---|
| J1 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |
| J7 | PJ-320A | PJ-3200 | 3,5-mm-Buchse eines anderen Typs; die Pin-Nummern unterscheiden sich, die Buchse liegt an denselben Netzen (IR_EXT über R7, IR_DRV am Transistor Q1) |
| J5, J6 | BWSMA-KWE-Z001 | KH-SMA-KWE17-G | längere SMA-Antennenanschlüsse; dieselben Verbindungen |

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | Kopie der Firmware der V2.1 (gleiche Pin-Belegung): ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
