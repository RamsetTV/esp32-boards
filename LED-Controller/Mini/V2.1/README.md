# LED-Controller Mini V2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<p>
  <img src="../../images/LED-Controller-Mini_V2.1_top.png" alt="Top side of the bare board LED-Controller Mini V2.1, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.1_bottom.png" alt="Bottom side of the bare board LED-Controller Mini V2.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.1 is the oldest available revision of the [LED-Controller Mini](../README.md). The module ESP32-S3 (ESP32-S3-WROOM-1) is soldered onto the board. Date of the revision: 2026-11-08.

## Changes from the first state (V2.0)

- The INA226 has separate measuring lines to the measuring resistor.
- The capacitor C34 sits directly at the input of the 5 V converter.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2 and the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Mini_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Mini V2.1

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<p>
  <img src="../../images/LED-Controller-Mini_V2.1_top.png" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.1_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.1 ist die älteste vorhandene Fassung des [LED-Controllers Mini](../README.md#deutsch). Das Modul ESP32-S3 (ESP32-S3-WROOM-1) ist auf die Platine gelötet. Datum der Fassung: 08.11.2026.

## Änderungen gegenüber dem ersten Stand (V2.0)

- Der INA226 hat eigene Messleitungen zum Messwiderstand.
- Der Kondensator C34 sitzt direkt am Eingang des 5-V-Wandlers.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2 und die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Mini_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.6](../V2.6/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
