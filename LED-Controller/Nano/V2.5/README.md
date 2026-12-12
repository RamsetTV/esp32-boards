# LED-Controller Nano V2.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../../images/LED-Controller-Nano_V2.5_3d.png" alt="3D view of the LED-Controller Nano, revision V2.5" width="640">

*3D view of the design. The 3D view was rendered with EasyEDA Pro. The 3D models of the parts come from the EasyEDA/LCSC library; they belong to their owners and are not covered by the licence of this project.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.5_top.png" alt="Top side of the bare board LED-Controller Nano V2.5, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.5_bottom.png" alt="Bottom side of the bare board LED-Controller Nano V2.5, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.5 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.4

- The onboard USB-C socket J3 is longer (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall.

The open points of this revision and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md), with the parts of another type listed below. Apart from the connections of these parts, the netlist in the manufacturing data agrees with that of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

| Designator | V2.3 | V2.5 | Note |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.5

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../../images/LED-Controller-Nano_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Nano, Fassung V2.5" width="640">

*3D-Ansicht des Entwurfs. Die 3D-Ansicht wurde mit EasyEDA Pro erstellt. Die 3D-Modelle der Bauteile stammen aus der EasyEDA/LCSC-Bibliothek; sie gehören ihren Inhabern und fallen nicht unter die Lizenz dieses Projekts.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.5_top.png" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.5, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.5_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.5, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.5 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.4

- Die Onboard-USB-C-Buchse J3 ist länger (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Die offenen Punkte dieser Fassung und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.md#deutsch), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

| Bezeichner | V2.3 | V2.5 | Hinweis |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
