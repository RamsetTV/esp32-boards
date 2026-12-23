# LED-Controller Lite Dev V2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite Dev with a plug-in ESP32 DevKit are not developed further and are not recommended for new builds. The successor is the [Lite](../../Lite/README.md).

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

The text printed on the board, the schematic PDFs and the manufacturing files carry the earlier name "Light". The name of this variant is now Lite Dev.

<img src="../../images/LED-Controller-Lite-Dev_V2.1_3d.png" alt="3D view of the LED-Controller Lite Dev V2.1" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_3d_top.png" alt="Top side of the LED-Controller Lite Dev V2.1, 3D view" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_3d_bottom.png" alt="Bottom side of the LED-Controller Lite Dev V2.1, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_top.png" alt="Top side of the bare board LED-Controller Lite Dev V2.1, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_bottom.png" alt="Bottom side of the bare board LED-Controller Lite Dev V2.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.1 is a revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-08.

## Changes from V2.0

- The current measurement has separate measuring lines from the INA226 to the measuring resistor.
- The capacitor C34 (100 nF) is moved directly to the input of the 5 V converter U10.
- The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610) instead of XF-505P. Both types have the same pin pattern. In the placement file (CPL), the columns "Device" and "Footprint" still show the name XF-505P.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diode D8, the fan jumper JP3 and the position of the microphone connectors. Details are on the page of the Lite Dev: [Known issues of V2.0](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Lite-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Lite-Dev_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite Dev V2.1

**Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite Dev mit gestecktem ESP32 DevKit werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Lite](../../Lite/README.md#deutsch).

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

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den früheren Namen „Light“. Der Name dieser Variante lautet jetzt Lite Dev.

<img src="../../images/LED-Controller-Lite-Dev_V2.1_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.1" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_3d_top.png" alt="Oberseite des LED-Controllers Lite Dev V2.1, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_3d_bottom.png" alt="Unterseite des LED-Controllers Lite Dev V2.1, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_top.png" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.1_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.1 ist eine Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 08.11.2026.

## Änderungen gegenüber der V2.0

- Die Strommessung hat eigene Messleitungen vom INA226 zum Messwiderstand.
- Der Kondensator C34 (100 nF) ist direkt an den Eingang des 5-V-Wandlers U10 versetzt.
- Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610) statt XF-505P. Beide Typen haben dasselbe Anschlussbild. In der Bestückungsdatei (CPL) zeigen die Spalten „Device“ und „Footprint“ weiterhin den Namen XF-505P.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Diode D8, den Lüfter-Jumper JP3 und die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Lite Dev: [Bekannte Fehler der V2.0](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Lite-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Lite-Dev_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
