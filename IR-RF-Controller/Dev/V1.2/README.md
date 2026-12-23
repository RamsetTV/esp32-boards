# IR-RF-Controller Dev V1.2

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
<sub>*1 The image was built for revision V1.1 and also applies to this revision.</sub>
<!-- /checks -->

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.2_3d.png" alt="3D view of the IR-RF-Controller Dev V1.2" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.2_3d_top.png" alt="Top side of the IR-RF-Controller Dev V1.2, 3D view" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.2_3d_bottom.png" alt="Bottom side of the IR-RF-Controller Dev V1.2, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.2_top.png" alt="Top side of the bare board IR-RF-Controller Dev V1.2, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.2_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V1.2, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V1.2 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-08.

## Changes from V1.1

- R7 is changed to 56 Ω.
- The antenna tracks are revised.
- The text "Min. Supply: V:5 A:1.5" (minimum supply 5 V, 1.5 A) is added to the printing on the board, and some designators are moved.

Known faults of this revision that are corrected in a later revision concern the DMX transceiver ISO3082, the switch U2 (LM66100), the power LED and the rating of R7 (0.1 W) with an external infrared transmitter at J7. Details are on the page of the IR-RF-Controller: [Known issues of V1.1](../../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V1.2_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.2_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V1.2_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1 (same pin assignment): ESPHome configuration; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V1.2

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
<sub>*1 Das Image wurde für die Fassung V1.1 gebaut und gilt auch für diese Fassung.</sub>
<!-- /checks -->

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.2_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V1.2" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.2_3d_top.png" alt="Oberseite des IR-RF-Controllers Dev V1.2, 3D-Ansicht" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.2_3d_bottom.png" alt="Unterseite des IR-RF-Controllers Dev V1.2, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.2_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V1.2, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.2_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V1.2, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V1.2 ist eine Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 08.11.2026.

## Änderungen gegenüber der V1.1

- R7 ist auf 56 Ω geändert.
- Die Antennenleitungen sind überarbeitet.
- Der Aufdruck „Min. Supply: V:5 A:1.5“ (Mindestversorgung 5 V, 1,5 A) ist ergänzt, und einige Bauteilbezeichner sind versetzt.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen den DMX-Baustein ISO3082, den Schalter U2 (LM66100), die Betriebs-LED und die Belastbarkeit von R7 (0,1 W) mit einem externen Infrarot-Sender an J7. Einzelheiten stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V1.2_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.2_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V1.2_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | Kopie der Firmware der V1.1 (gleiche Pin-Belegung): ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
