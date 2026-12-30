<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V1.1.0">

<a name="ir-rf-controller-dev-v11" id="ir-rf-controller-dev-v11"></a>

# IR-RF-Controller Dev V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.1.0 is the first revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-02.

> [!WARNING]
> **Status: hardware-verified revision (partly).** The known issues of V1.1.0 and the functions that have been tested are listed on the page of the IR-RF-Controller Dev: [Known issues of V1.1.0](../README.md#known-issues), [What has been tested on V1.1.0](../README.md#what-has-been-tested-on-v110).
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">2026‑11‑02</td><td align="center"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d.png" alt="3D view of the IR-RF-Controller Dev V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V1.1.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V1.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V1.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V1.1.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<img src="../../images/IR-RF-Controller-Dev_V1.1.0_photo.jpg" alt="Photo of the IR-RF-Controller Dev, revision V1.1.0" width="640">

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

</details>

<details>
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Photo of revision V1.1.0 with the ESP32 module and the antennas.*

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

## Before the first use

> [!CAUTION]
> - **Infrared transmitter and 3.5 mm socket J7:** if the transistor Q1 fails with a short circuit or its control signal stays on, a continuous current flows, and R6, R7 and the infrared LEDs exceed their limits. Nothing should stay plugged into J7 permanently. [Details and what to do](../README.md#ir-fault-v1)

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

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Compared without deviation before the last layout change; after that, the netlist of the manufacturing data was checked pin by pin.</sub><br>
<sub>*2 Checked afterwards; the deviations found (among others R7 and the DMX transceiver) are listed in the known issues and are corrected in newer revisions.</sub><br>
<sub>*3 Operated with ESPHome, using radio, infrared and DMX; the ready-made image in this folder has not yet run on a board.</sub><br>
<sub>*4 The base and the lid are printed and fit; the current state of the button extension and of the plug has not been verified by a print.</sub>

</details>
<!-- /checks -->

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V1.1.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V1.1.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1.0_schematic_overview_A3.pdf)). No schematic export of V1.1.0 is available; these PDFs are derived from those of V1.2.0, with the value of R7 and the version label changed |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets: the complete export from EasyEDA Pro and the files with the suffix `_JLC` with only the columns that JLCPCB requires for the upload |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V1.1.0 to V2.0.0; the firmware compiles but has not been run on a board |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v11-1" id="ir-rf-controller-dev-v11-1"></a>

# IR-RF-Controller Dev V1.1.0

Die V1.1.0 ist die erste Fassung des [IR-RF-Controller Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 02.11.2026.

> **⚠️ Warnung**
>
> **Status: in Hardware geprüfte Fassung (teilweise).** Die bekannten Fehler der V1.1.0 und die getesteten Funktionen stehen auf der Seite des IR-RF-Controllers Dev: [Bekannte Fehler der V1.1.0](../README.md#deutsch), [Was auf der V1.1.0 getestet ist](../README.md#deutsch).
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">02.11.2026</td><td align="center"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V1.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V1.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V1.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V1.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V1.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<img src="../../images/IR-RF-Controller-Dev_V1.1.0_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1.0" width="640">

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

</details>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Foto der Fassung V1.1.0 mit dem ESP32-Modul und den Antennen.*

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

## Vor der ersten Verwendung

> [!CAUTION]
> - **Infrarot-Sender und 3,5-mm-Buchse J7:** Fällt der Transistor Q1 mit einem Kurzschluss aus oder bleibt sein Steuersignal eingeschaltet, fließt Dauerstrom, und R6, R7 und die Infrarot-LEDs überschreiten ihre Grenzwerte. In J7 sollte nichts dauerhaft stecken. [Einzelheiten und Abhilfe](../README.md#ir-fault-v1-de)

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

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Vor der letzten Layoutänderung ohne Abweichung verglichen; danach wurde die Netzliste der Fertigungsdaten Pin für Pin geprüft.</sub><br>
<sub>*2 Nachträglich geprüft; die gefundenen Abweichungen (unter anderem R7 und der DMX-Treiber) stehen unter den bekannten Fehlern und sind in neueren Fassungen berichtigt.</sub><br>
<sub>*3 Mit ESPHome betrieben, dabei Funk, Infrarot und DMX benutzt; das fertige Image in diesem Ordner lief noch nicht auf einer Platine.</sub><br>
<sub>*4 Boden und Deckel sind gedruckt und passen; Tasterverlängerung und Stopfen sind im aktuellen Stand nicht durch einen Druck geprüft.</sub>

</details>
<!-- /checks -->

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V1.1.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V1.1.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1.0_schematic_overview_A3.pdf)). Von der V1.1.0 liegt kein Schaltplan-Export vor; diese PDFs sind aus denen der V1.2.0 abgeleitet, geändert sind der Wert von R7 und die Versionsangabe |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen: der vollständige Export aus EasyEDA Pro und die Dateien mit dem Zusatz `_JLC` mit nur den Spalten, die JLCPCB für das Hochladen verlangt |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration für V1.1.0 bis V2.0.0; die Firmware lässt sich übersetzen, auf einer Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
