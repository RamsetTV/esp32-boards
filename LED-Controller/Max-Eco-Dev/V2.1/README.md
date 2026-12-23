# LED-Controller Max Eco Dev V2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The Max Eco Dev with a plug-in ESP32 DevKit is not developed further and is not recommended for new builds. The successor is the [Max](../../Max/README.md).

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

The text printed on the board and the schematic PDFs carry the earlier name "Max Eco". The name of this variant is now Max Eco Dev.

<img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d.png" alt="3D view of the LED-Controller Max Eco Dev V2.1" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d_top.png" alt="Top side of the LED-Controller Max Eco Dev V2.1, 3D view" width="49%">
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d_bottom.png" alt="Bottom side of the LED-Controller Max Eco Dev V2.1, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_top.png" alt="Top side of the bare board LED-Controller Max Eco Dev V2.1, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_bottom.png" alt="Bottom side of the bare board LED-Controller Max Eco Dev V2.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.1 is a revision of the [LED-Controller Max Eco Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-08.

## Changes from the first state (V2.0)

- The two INA226 have separate measuring lines to their measuring resistors: U5 to RS1 and U9 to RS2.
- The capacitor C34 (100 nF) sits directly at the input of the 5 V converter U10.

The first state V2.0 is not published.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diode D8, the fan jumper JP3 and the position of the microphone connectors. Details are on the page of the Max Eco Dev: [Known issues of V2.1 to V2.5](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Max-Eco-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Eco-Dev_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Max-Eco-Dev_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Eco-Dev_V2.1_schematic_overview_A3.pdf)). The PDFs are in German. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Eco Dev V2.1

**Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Max Eco Dev mit gestecktem ESP32 DevKit wird nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Max](../../Max/README.md#deutsch).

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

Der Aufdruck auf der Platine und die Schaltplan-PDF tragen den früheren Namen „Max Eco“. Der Name dieser Variante lautet jetzt Max Eco Dev.

<img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d.png" alt="3D-Ansicht des LED-Controllers Max Eco Dev V2.1" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d_top.png" alt="Oberseite des LED-Controllers Max Eco Dev V2.1, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_3d_bottom.png" alt="Unterseite des LED-Controllers Max Eco Dev V2.1, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_top.png" alt="Oberseite der unbestückten Platine LED-Controller Max Eco Dev V2.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Max-Eco-Dev_V2.1_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Max Eco Dev V2.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.1 ist eine Fassung des [LED-Controllers Max Eco Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Datum der Fassung: 08.11.2026.

## Änderungen gegenüber dem ersten Stand (V2.0)

- Die beiden INA226 haben eigene Messleitungen zu ihren Messwiderständen: U5 zu RS1 und U9 zu RS2.
- Der Kondensator C34 (100 nF) sitzt direkt am Eingang des 5-V-Wandlers U10.

Der erste Stand V2.0 ist nicht veröffentlicht.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Diode D8, den Lüfter-Jumper JP3 und die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Max Eco Dev: [Bekannte Fehler der V2.1 bis V2.5](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Max-Eco-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Eco-Dev_V2.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Max-Eco-Dev_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Eco-Dev_V2.1_schematic_overview_A3.pdf)). Die PDF sind in deutscher Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
