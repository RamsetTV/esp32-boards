# LED-Controller Nano V2.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<p>
  <img src="../../images/LED-Controller-Nano_V2.3_top.png" alt="Top side of the bare board LED-Controller Nano V2.3, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.3_bottom.png" alt="Bottom side of the bare board LED-Controller Nano V2.3, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.3 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.2

- The text printed on the board follows the scheme of the Lite Dev: the output terminal is labelled "+ D −", the output and the fuse value are printed on the bottom side, and the title on the bottom side, which was printed mirrored, is corrected.
- Three ground vias are moved and one is removed, so that all ground vias have a distance of at least 10 mil (0.25 mm) to other copper.

The open points of the current revision V2.5 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air. These points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.3

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<p>
  <img src="../../images/LED-Controller-Nano_V2.3_top.png" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.3, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.3_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.3, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.3 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.2

- Die Beschriftung auf der Platine folgt dem Schema der Lite Dev: Die Ausgangsklemme ist mit „+ D −“ beschriftet, Ausgang und Sicherungswert sind auf der Unterseite aufgedruckt, und der Titel auf der Unterseite, der spiegelverkehrt gedruckt war, ist korrigiert.
- Drei Masse-Durchkontaktierungen sind versetzt und eine ist entfernt, sodass alle Masse-Durchkontaktierungen mindestens 10 mil (0,25 mm) Abstand zu anderem Kupfer haben.

Die offenen Punkte der aktuellen Fassung V2.5 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt. Diese Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
