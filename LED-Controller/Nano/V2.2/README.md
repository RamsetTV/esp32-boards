# LED-Controller Nano V2.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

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
<sub>*1 The folder `firmware` refers to the image of another revision.</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Nano_V2.2_3d.png" alt="3D view of the LED-Controller Nano V2.2" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.2_3d_top.png" alt="Top side of the LED-Controller Nano V2.2, 3D view" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.2_3d_bottom.png" alt="Bottom side of the LED-Controller Nano V2.2, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.2_top.png" alt="Top side of the bare board LED-Controller Nano V2.2, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.2_bottom.png" alt="Bottom side of the bare board LED-Controller Nano V2.2, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.2 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-21.

## Changes from V2.1

- After a check against the datasheets, the inductor L1 is replaced by a type with a higher saturation current.

A known fault of this revision that is corrected in a later revision concerns the title on the bottom side, which is printed mirrored. Details are on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.2

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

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
<sub>*1 Der Ordner `firmware` verweist auf das Image einer anderen Fassung.</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Nano_V2.2_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.2" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.2_3d_top.png" alt="Oberseite des LED-Controllers Nano V2.2, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.2_3d_bottom.png" alt="Unterseite des LED-Controllers Nano V2.2, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.2_top.png" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.2, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.2_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.2, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.2 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 21.11.2026.

## Änderungen gegenüber der V2.1

- Nach einer Prüfung gegen die Datenblätter ist die Spule L1 durch einen Typ mit höherem Sättigungsstrom ersetzt.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft den Titel auf der Unterseite, der spiegelverkehrt gedruckt ist. Einzelheiten stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
