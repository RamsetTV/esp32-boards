# LED-Controller Nano V2.4

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<p>
  <img src="../../images/LED-Controller-Nano_V2.4_top.png" alt="Top side of the bare board LED-Controller Nano V2.4, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.4_bottom.png" alt="Bottom side of the bare board LED-Controller Nano V2.4, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.4 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.3

- The DC socket J1 is moved outward by 2.77 mm, so that its front face is level with the outer side of the enclosure wall.

The open points of the current revision V2.5 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air. These points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.4

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<p>
  <img src="../../images/LED-Controller-Nano_V2.4_top.png" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.4, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.4_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.4, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.4 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.3

- Die DC-Buchse J1 ist um 2,77 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Die offenen Punkte der aktuellen Fassung V2.5 gelten auch für diese Fassung: der geringe Abstand zwischen C7 und U2, der Name von U2 in der Bestückungsdatei und die Spule L1, die sich nur mit Heißluft löten lässt. Diese Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.md#deutsch): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.5](../V2.5/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
