# LED-Controller Nano V2.6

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
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Nano_V2.6_3d.png" alt="3D view of the LED-Controller Nano V2.6" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.6_3d_top.png" alt="Top side of the LED-Controller Nano V2.6, 3D view" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.6_3d_bottom.png" alt="Bottom side of the LED-Controller Nano V2.6, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.6_top.png" alt="Top side of the bare board LED-Controller Nano V2.6, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.6_bottom.png" alt="Bottom side of the bare board LED-Controller Nano V2.6, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.6 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-12-12.

## Changes from V2.5

- The text printed on the board is in English (for example "Output - max. 5A", "Fuse: J1 5A" and "5-24V").
- The designators of resistors, capacitors, diodes, transistors and inductors are no longer printed.
- Larger pads at the plated holes and slots of the DC socket J1 and of the shield of the USB-C socket J3, so that the annular ring is at least 0.254 mm.
- The circuit, the parts and their positions are the same as in V2.5.

## Circuit

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in [V2.5](../V2.5/README.md#circuit). The open points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.6_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.6_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.6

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
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

<img src="../../images/LED-Controller-Nano_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.6" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.6_3d_top.png" alt="Oberseite des LED-Controllers Nano V2.6, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.6_3d_bottom.png" alt="Unterseite des LED-Controllers Nano V2.6, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Nano_V2.6_top.png" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.6, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Nano_V2.6_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.6, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.6 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 12.12.2026.

## Änderungen gegenüber der V2.5

- Der Aufdruck auf der Platine ist englisch (zum Beispiel „Output - max. 5A“, „Fuse: J1 5A“ und „5-24V“).
- Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen sind nicht mehr gedruckt.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen von der DC-Buchse J1 und der Abschirmung der USB-C-Buchse J3, sodass der Restring mindestens 0,254 mm beträgt.
- Die Schaltung, die Bauteile und ihre Lage sind dieselben wie bei der V2.5.

## Schaltung

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der [V2.5](../V2.5/README.md#deutsch). Die offenen Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Nano: [Bekannte Punkte](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.6_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.6_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
