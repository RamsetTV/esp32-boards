<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V2.8.0">

<a name="ir-rf-controller-dev-v28" id="ir-rf-controller-dev-v28"></a>

# IR-RF-Controller Dev V2.8.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.0 is a revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. It is based on [V2.7.0](../V2.7.0/README.md) and has the same functions: two separate DMX ports, radio modules for 433 MHz and 868 MHz, infrared transmitter and receiver, relay. Date of the revision: 2026-12-17.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.0</td><td align="center">2026‑12‑17</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d.png" alt="3D view of the IR-RF-Controller Dev V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V2.8.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V2.8.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V2.8.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V2.8.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

## Before the first use

> [!CAUTION]
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. The fuse at the input does not react. [Details and what to do](../README.md#ir-fault-v2)

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub><br>
<sub>*1 The image was built for revision V2.6.0 and also applies to this revision.</sub>

</details>
<!-- /checks -->

## Technical data

The technical data, the connectors, the pin assignment and the notes for the firmware of [V2.6.0](../V2.6.0/README.md#technical-data) apply, with the changes listed above.

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). Compared with V2.7.0 the circuit has the filter at the DC/DC converter U6 (L2, C34) and the capacitor C33 at the 433 MHz module.

</details>

<a name="changes-from-v27" id="changes-from-v27"></a>

## Changes from V2.7.0

- **Radio modules:** the tracks for 3.3 V, MISO, GDO0, GDO2 and the infrared signal no longer run on the top side below the two radio modules U3 and U4, as the datasheet of the modules requires. Only short stubs at the pads remain there; the tracks that cannot be avoided run on the bottom side. For this the 868 MHz module U4 sits 0.254 mm lower. Every ground pin of the modules has a ground via within 1 mm, with additional rows of ground vias along both antenna feed lines and between the modules. An additional ground via sits between the antenna pin of U3 and the GDO2 pin of U4.
- **868 MHz module U4:** own footprint with the pad size from the datasheet.
- **Supply of the 433 MHz module U3:** additional 10 µF capacitor C33.
- **Supply of the DMX side:** filter in front of the DC/DC converter U6 as recommended in its datasheet: inductor L2 (6.8 µH) in the 5 V supply of U6, and a capacitor C34 (270 pF, 2 kV, size 1812) between the ground of the board and the isolated DMX ground. The gap between the pads of C34 is 3.2 mm.
- **USB-C socket J1:** the rear slots of the shield are 1.40 mm long, with larger pads.
- **Infrared LEDs LED2 and LED3:** the anode pad is square.
- **Silk screen:** one font for all texts (Fira Sans Condensed Bold, upper case), title block "IR-RF-CONTROLLER" / "DEV V2.8" at the bottom left.
- The pin assignment of the ESP32 is unchanged.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Dev_V2.8.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.8.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Dev_V2.8.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.8.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_IR-RF-Controller-Dev_V2.8.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.8.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration; the firmware compiles but has not been run on this board revision (copy of the firmware of V2.6.0, same pin assignment) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v28-1" id="ir-rf-controller-dev-v28-1"></a>

# IR-RF-Controller Dev V2.8.0

Die V2.8.0 ist eine Fassung des [IR-RF-Controllers Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Sie baut auf der [V2.7.0](../V2.7.0/README.md#deutsch) auf und hat dieselben Funktionen: zwei getrennte DMX-Anschlüsse, Funkmodule für 433 MHz und 868 MHz, Infrarot-Sender und -Empfänger, Relais. Datum der Fassung: 17.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.0</td><td align="center">17.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V2.8.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V2.8.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.8.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.8.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

## Vor der ersten Verwendung

> [!CAUTION]
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. Die Sicherung am Eingang reagiert nicht. [Einzelheiten und Abhilfe](../README.md#ir-fault-v2-de)

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub><br>
<sub>*1 Das Image wurde für die Fassung V2.6.0 gebaut und gilt auch für diese Fassung.</sub>

</details>
<!-- /checks -->

## Technische Daten

Die technischen Daten, die Anschlüsse, die Pin-Belegung und die Hinweise für die Firmware der [V2.6.0](../V2.6.0/README.md#deutsch) gelten, mit den oben genannten Änderungen.

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Gegenüber der V2.7.0 hat die Schaltung den Filter am DC/DC-Wandler U6 (L2, C34) und den Kondensator C33 am 433-MHz-Modul.

</details>

<a name="änderungen-gegenüber-der-v27" id="änderungen-gegenüber-der-v27"></a>

## Änderungen gegenüber der V2.7.0

- **Funkmodule:** Die Leiterbahnen für 3,3 V, MISO, GDO0, GDO2 und das Infrarotsignal verlaufen auf der Oberseite nicht mehr unter den beiden Funkmodulen U3 und U4, wie es das Datenblatt der Module verlangt. Dort bleiben nur kurze Stiche an den Pads; die Bahnen, die sich nicht vermeiden lassen, verlaufen auf der Unterseite. Dafür sitzt das 868-MHz-Modul U4 0,254 mm tiefer. Jeder Massepin der Module hat ein Masse-Via im Abstand von höchstens 1 mm, dazu kommen Reihen von Masse-Vias entlang beider Antennenzuleitungen und zwischen den Modulen. Ein zusätzliches Masse-Via sitzt zwischen dem Antennenpin von U3 und dem GDO2-Pin von U4.
- **868-MHz-Modul U4:** eigener Footprint mit der Padgröße aus dem Datenblatt.
- **Versorgung des 433-MHz-Moduls U3:** zusätzlicher Kondensator C33 mit 10 µF.
- **Versorgung der DMX-Seite:** Filter vor dem DC/DC-Wandler U6 nach der Empfehlung seines Datenblatts: Drossel L2 (6,8 µH) in der 5-V-Versorgung von U6 und ein Kondensator C34 (270 pF, 2 kV, Bauform 1812) zwischen der Masse der Platine und der isolierten DMX-Masse. Der Spalt zwischen den Pads von C34 beträgt 3,2 mm.
- **USB-C-Buchse J1:** Die hinteren Schlitze der Abschirmung sind 1,40 mm lang, mit größeren Pads.
- **Infrarot-LEDs LED2 und LED3:** Das Anodenpad ist eckig.
- **Bestückungsdruck:** eine Schrift für alle Texte (Fira Sans Condensed Bold, Großbuchstaben), Titelblock „IR-RF-CONTROLLER“ / „DEV V2.8“ links unten.
- Die Pin-Belegung des ESP32 ist unverändert.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Dev_V2.8.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.8.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Dev_V2.8.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.8.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_IR-RF-Controller-Dev_V2.8.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.8.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration; die Firmware lässt sich übersetzen, wurde aber auf dieser Fassung der Platine nicht ausgeführt (Kopie der Firmware der V2.6.0, dieselbe Pin-Belegung) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
