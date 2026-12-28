<img src="../../../images/banner/led-controller-nano.jpg" width="100%" alt="LED-Controller Nano V2.3.0">

<a name="led-controller-nano-v23" id="led-controller-nano-v23"></a>

# LED-Controller Nano V2.3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.3.0 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.3.0</td><td align="center">2026‑11‑22</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.3.0_3d.png" alt="3D view of the LED-Controller Nano V2.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Nano V2.3.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Nano V2.3.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Nano V2.3.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Nano V2.3.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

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
<sub>*1 The folder `firmware` refers to the image of another revision.</sub>

</details>
<!-- /checks -->

<a name="changes-from-v22" id="changes-from-v22"></a>

## Changes from V2.2.0

- The text printed on the board follows the scheme of the Lite Dev: the output terminal is labelled "+ D −", the output and the fuse value are printed on the bottom side, and the title on the bottom side, which was printed mirrored, is corrected.
- Three ground vias are moved and one is removed, so that all ground vias have a distance of at least 10 mil (0.25 mm) to other copper.

The open points of revision V2.5.0 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air.

<details>
<summary><b>Changes from V2.2.0: Notes</b></summary>

The open points of revision V2.5.0 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air. These points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.3.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3.0_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.3.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5.0](../V2.5.0/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-nano-v23-1" id="led-controller-nano-v23-1"></a>

# LED-Controller Nano V2.3.0

Die V2.3.0 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.3.0</td><td align="center">22.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.3.0_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Nano V2.3.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Nano V2.3.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.3.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.3.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.3.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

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
<sub>*1 Der Ordner `firmware` verweist auf das Image einer anderen Fassung.</sub>

</details>
<!-- /checks -->

<a name="änderungen-gegenüber-der-v22" id="änderungen-gegenüber-der-v22"></a>

## Änderungen gegenüber der V2.2.0

- Die Beschriftung auf der Platine folgt dem Schema der Lite Dev: Die Ausgangsklemme ist mit „+ D −“ beschriftet, Ausgang und Sicherungswert sind auf der Unterseite aufgedruckt, und der Titel auf der Unterseite, der spiegelverkehrt gedruckt war, ist korrigiert.
- Drei Masse-Durchkontaktierungen sind versetzt und eine ist entfernt, sodass alle Masse-Durchkontaktierungen mindestens 10 mil (0,25 mm) Abstand zu anderem Kupfer haben.

Die offenen Punkte der Fassung V2.5.0 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt.

<details>
<summary><b>Änderungen gegenüber der V2.2.0: Anmerkungen</b></summary>

Die offenen Punkte der Fassung V2.5.0 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt. Diese Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.3.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.3.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5.0](../V2.5.0/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
