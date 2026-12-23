# IR-RF-Controller Dev V2.7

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
<sub>*1 The image was built for revision V2.6 and also applies to this revision.</sub>
<!-- /checks -->

The text printed on the board and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V2.7_3d.png" alt="3D view of the IR-RF-Controller Dev V2.7" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.7_3d_top.png" alt="Top side of the IR-RF-Controller Dev V2.7, 3D view" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.7_3d_bottom.png" alt="Bottom side of the IR-RF-Controller Dev V2.7, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.7_top.png" alt="Top side of the bare board IR-RF-Controller Dev V2.7, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.7_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V2.7, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.7 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. It is based on [V2.6](../V2.6/README.md) and has the same functions: two separate DMX ports, radio modules for 433 MHz and 868 MHz, infrared transmitter and receiver, relay. Date of the revision: 2026-12-13.

## Changes from V2.6

- Larger copper-free zone below the antenna of the ESP32 module. With a DevKitC with the narrow module (socket rows 22.86 mm apart) and with the wide module (rows 25.4 mm apart) no copper lies below the antenna. With a wide module, the socket strip of the 22.86 mm row next to the antenna is best left unpopulated. On V2.6 a narrow copper strip remained below the antenna of the wide module.
- Smaller solder mask openings at the signal pads of the USB-C socket J1, so that the solder mask bridges between the pads are wider.
- Larger pads at the shield of the USB-C socket J1 and at the fixing pins of the switch SW2, so that the annular ring is at least 0.254 mm.
- One track of the isolated DMX ground (GND_ISO) is wider (0.61 mm instead of 0.51 mm).
- The circuit, the parts and their positions are the same as in V2.6.

## Technical data

The technical data, the connectors, the pin assignment and the notes for the firmware of [V2.6](../V2.6/README.md#technical-data) apply unchanged.

## Circuit

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in V2.6. Schematic of V2.6: [`../V2.6/schematic/`](../V2.6/schematic/)

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Dev_V2.7_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.7_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Dev_V2.7_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.7_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | ESPHome configuration; the firmware compiles but has not been run on this board revision (copy of the firmware of V2.6, same pin assignment) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V2.7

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
<sub>*1 Das Image wurde für die Fassung V2.6 gebaut und gilt auch für diese Fassung.</sub>
<!-- /checks -->

Der Aufdruck auf der Platine und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante ist jetzt IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V2.7_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.7" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.7_3d_top.png" alt="Oberseite des IR-RF-Controllers Dev V2.7, 3D-Ansicht" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.7_3d_bottom.png" alt="Unterseite des IR-RF-Controllers Dev V2.7, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.7_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.7, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.7_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.7, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.7 ist eine Fassung des [IR-RF-Controllers Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Sie baut auf der [V2.6](../V2.6/README.md#deutsch) auf und hat dieselben Funktionen: zwei getrennte DMX-Anschlüsse, Funkmodule für 433 MHz und 868 MHz, Infrarot-Sender und -Empfänger, Relais. Datum der Fassung: 13.12.2026.

## Änderungen gegenüber der V2.6

- Größere kupferfreie Zone unter der Antenne des ESP32-Moduls. Mit einem DevKitC mit dem schmalen Modul (Buchsenreihen 22,86 mm auseinander) und mit dem breiten Modul (Reihen 25,4 mm auseinander) liegt kein Kupfer unter der Antenne. Bei einem breiten Modul bleibt die Buchsenleiste der 22,86-mm-Reihe neben der Antenne am besten unbestückt. Auf der V2.6 blieb unter der Antenne des breiten Moduls ein schmaler Kupferstreifen.
- Kleinere Lötstopplack-Öffnungen an den Signalpads der USB-C-Buchse J1, damit die Stege zwischen den Pads breiter sind.
- Größere Pads an der Abschirmung der USB-C-Buchse J1 und an den Haltestiften des Schalters SW2, sodass der Restring mindestens 0,254 mm beträgt.
- Eine Leiterbahn der isolierten DMX-Masse (GND_ISO) ist breiter (0,61 mm statt 0,51 mm).
- Die Schaltung, die Bauteile und ihre Lage sind dieselben wie bei der V2.6.

## Technische Daten

Die technischen Daten, die Anschlüsse, die Pin-Belegung und die Hinweise für die Firmware der [V2.6](../V2.6/README.md#deutsch) gelten unverändert.

## Schaltung

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der V2.6. Schaltplan der V2.6: [`../V2.6/schematic/`](../V2.6/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Dev_V2.7_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.7_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Dev_V2.7_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.7_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration; die Firmware lässt sich übersetzen, wurde aber auf dieser Fassung der Platine nicht ausgeführt (Kopie der Firmware der V2.6, dieselbe Pin-Belegung) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
