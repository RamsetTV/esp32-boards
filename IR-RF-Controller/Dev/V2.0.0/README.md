<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V2.0.0">

<a name="ir-rf-controller-dev-v20" id="ir-rf-controller-dev-v20"></a>

# IR-RF-Controller Dev V2.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.0.0 is a revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-20.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.0.0</td><td align="center">2026‑11‑20</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a> · <a href="docs/">Documentation</a></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d.png" alt="3D view of the IR-RF-Controller Dev V2.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V2.0.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V2.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V2.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V2.0.0, seen from below, rendered from the Gerber files"></td>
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
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

## Before the first use

> [!CAUTION]
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. [Details and what to do](../README.md#ir-fault-v2)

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

<details>
<summary><b>Notes *1</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub><br>
<sub>*1 The image was built for revision V1.1.0 and also applies to this revision.</sub>

</details>
<!-- /checks -->

<a name="changes-from-v13" id="changes-from-v13"></a>

## Changes from V1.3.0

- The circuit of the infrared transmitter is redesigned.
- The DMX transceiver is changed to the ISO3088.
- The switching of the supply is corrected.
- A minimum load is added for the isolated DC/DC converter.
- The power LED is dimmed: R3 is changed from 1 kΩ to 22 kΩ.

A known fault of this revision that is corrected in a later revision concerns the power LED, which cannot be switched off. Details are on the page of the IR-RF-Controller Dev: [Known issues of V1.1.0](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V2.0.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.0.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V2.0.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.0.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Calculations: [`Calculation_V2.0.0.md`](docs/Calculation_V2.0.0.md) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1.0 (same pin assignment): ESPHome configuration; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v20-1" id="ir-rf-controller-dev-v20-1"></a>

# IR-RF-Controller Dev V2.0.0

Die V2.0.0 ist eine Fassung des [IR-RF-Controller Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 20.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.0.0</td><td align="center">20.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a> · <a href="docs/">Dokumentation</a></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V2.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V2.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

## Vor der ersten Verwendung

> [!CAUTION]
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. [Einzelheiten und Abhilfe](../README.md#ir-fault-v2-de)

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

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub><br>
<sub>*1 Das Image wurde für die Fassung V1.1.0 gebaut und gilt auch für diese Fassung.</sub>

</details>
<!-- /checks -->

<a name="änderungen-gegenüber-der-v13" id="änderungen-gegenüber-der-v13"></a>

## Änderungen gegenüber der V1.3.0

- Die Schaltung des Infrarot-Senders ist neu ausgelegt.
- Der DMX-Baustein ist auf den ISO3088 geändert.
- Die Umschaltung der Versorgung ist korrigiert.
- Für den isolierten DC/DC-Wandler ist eine Mindestlast ergänzt.
- Die Betriebs-LED ist gedimmt: R3 ist von 1 kΩ auf 22 kΩ geändert.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Betriebs-LED, die sich nicht abschalten lässt. Einzelheiten stehen auf der Seite des IR-RF-Controllers Dev: [Bekannte Fehler der V1.1.0](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V2.0.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.0.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V2.0.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.0.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Berechnungen: [`Calculation_V2.0.0.md`](docs/Calculation_V2.0.0.md#deutsch) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | Kopie der Firmware der V1.1.0 (gleiche Pin-Belegung): ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
