# IR-RF-Controller Dev V1.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: hardware-verified revision (partly).** The known issues of V1.1 and the functions that have been tested are listed on the page of the IR-RF-Controller: [Known issues of V1.1](../../README.md#known-issues), [What has been tested on V1.1](../../README.md#what-has-been-tested-on-v11).

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ✅ |
| Schematic / PCB cross-check <sub><sup>*1</sup></sub> | ⚠️ | Firmware test <sub><sup>*3</sup></sub> | ⚠️ |
| Datasheet check <sub><sup>*2</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check <sub><sup>*4</sup></sub> | ⚠️ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Compared without deviation before the last layout change; after that, the netlist of the manufacturing data was checked pin by pin.</sub><br>
<sub>*2 Checked afterwards; the deviations found (among others R7 and the DMX transceiver) are listed in the known issues and are corrected in newer revisions.</sub><br>
<sub>*3 Operated with ESPHome, using radio, infrared and DMX; the ready-made image in this folder has not yet run on a board.</sub><br>
<sub>*4 The base and the lid are printed and fit; the current state of the button extension and of the plug has not been verified by a print.</sub>
<!-- /checks -->

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller Dev, revision V1.1" width="640">

*Photo of revision V1.1 with the ESP32 module and the antennas.*

<img src="../../images/IR-RF-Controller-Dev_V1.1_3d.png" alt="3D view of the IR-RF-Controller Dev V1.1" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_top.png" alt="Top side of the IR-RF-Controller Dev V1.1, 3D view" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_bottom.png" alt="Bottom side of the IR-RF-Controller Dev V1.1, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_top.png" alt="Top side of the bare board IR-RF-Controller Dev V1.1, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V1.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V1.1 is the first revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-02.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf)). No schematic export of V1.1 is available; these PDFs are derived from those of V1.2, with the value of R7 and the version label changed |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets: the complete export from EasyEDA Pro and the files with the suffix `_JLC` with only the columns that JLCPCB requires for the upload |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V1.1 to V2.0; the firmware compiles but has not been run on a board |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V1.1

**Status: in Hardware geprüfte Fassung (teilweise).** Die bekannten Fehler der V1.1 und die getesteten Funktionen stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../../README.md#deutsch), [Was auf der V1.1 getestet ist](../../README.md#deutsch).

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ✅ |
| Gegenprüfung Schaltplan / Platine <sub><sup>*1</sup></sub> | ⚠️ | Firmwaretest <sub><sup>*3</sup></sub> | ⚠️ |
| Datenblattkontrolle <sub><sup>*2</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung <sub><sup>*4</sup></sub> | ⚠️ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Vor der letzten Layoutänderung ohne Abweichung verglichen; danach wurde die Netzliste der Fertigungsdaten Pin für Pin geprüft.</sub><br>
<sub>*2 Nachträglich geprüft; die gefundenen Abweichungen (unter anderem R7 und der DMX-Treiber) stehen unter den bekannten Fehlern und sind in neueren Fassungen berichtigt.</sub><br>
<sub>*3 Mit ESPHome betrieben, dabei Funk, Infrarot und DMX benutzt; das fertige Image in diesem Ordner lief noch nicht auf einer Platine.</sub><br>
<sub>*4 Boden und Deckel sind gedruckt und passen; Tasterverlängerung und Stopfen sind im aktuellen Stand nicht durch einen Druck geprüft.</sub>
<!-- /checks -->

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1" width="640">

*Foto der Fassung V1.1 mit dem ESP32-Modul und den Antennen.*

<img src="../../images/IR-RF-Controller-Dev_V1.1_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V1.1" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_top.png" alt="Oberseite des IR-RF-Controllers Dev V1.1, 3D-Ansicht" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_bottom.png" alt="Unterseite des IR-RF-Controllers Dev V1.1, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V1.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V1.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V1.1 ist die erste Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 02.11.2026.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf)). Von der V1.1 liegt kein Schaltplan-Export vor; diese PDFs sind aus denen der V1.2 abgeleitet, geändert sind der Wert von R7 und die Versionsangabe |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen: der vollständige Export aus EasyEDA Pro und die Dateien mit dem Zusatz `_JLC` mit nur den Spalten, die JLCPCB für das Hochladen verlangt |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration für V1.1 bis V2.0; die Firmware lässt sich übersetzen, auf einer Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
