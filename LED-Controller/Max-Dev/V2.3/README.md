# LED-Controller Max Dev V2.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The Max Dev with a plug-in ESP32 DevKit is not developed further and is not recommended for new builds. The successor is the [Max](../../Max/README.md).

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

The title printed on the board reads "LED Controller V2.3"; the schematic PDFs carry the earlier name "Max". The name of this variant is now Max Dev.

<img src="../../images/LED-Controller-Max-Dev_V2.3_3d.png" alt="3D view of the LED-Controller Max Dev V2.3" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Max-Dev_V2.3_3d_top.png" alt="Top side of the LED-Controller Max Dev V2.3, 3D view" width="49%">
  <img src="../../images/LED-Controller-Max-Dev_V2.3_3d_bottom.png" alt="Bottom side of the LED-Controller Max Dev V2.3, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Max-Dev_V2.3_top.png" alt="Top side of the bare board LED-Controller Max Dev V2.3, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Max-Dev_V2.3_bottom.png" alt="Bottom side of the bare board LED-Controller Max Dev V2.3, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.3 is a revision of the [LED-Controller Max Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-22.

## Changes from V2.2

- The text printed on the board is larger and follows the same scheme as on the Lite Dev.
- The outputs are also labelled on the bottom side.
- A second row "+ D -" is printed above the output LEDs, because a fitted output terminal covers the row between terminal and fuse holder.
- The fuse text also names the USB-C input J3: "Fuse: J1 15A - J2/J3 5A".

The circuit and the parts are unchanged: the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.2.

Known faults of this revision that are corrected in a later revision concern the position of the microphone connectors and the input for USB-C Power Delivery. Details are on the page of the Max Dev: [Known issues of V2.1 to V2.5](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Max-Dev_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Max-Dev_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.3_schematic_overview_A3.pdf)). The PDFs are in German. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Dev V2.3

**Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Max Dev mit gestecktem ESP32 DevKit wird nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Max](../../Max/README.md#deutsch).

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

Der Titel auf der Platine lautet „LED Controller V2.3“; die Schaltplan-PDF tragen den früheren Namen „Max“. Der Name dieser Variante lautet jetzt Max Dev.

<img src="../../images/LED-Controller-Max-Dev_V2.3_3d.png" alt="3D-Ansicht des LED-Controllers Max Dev V2.3" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Max-Dev_V2.3_3d_top.png" alt="Oberseite des LED-Controllers Max Dev V2.3, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Max-Dev_V2.3_3d_bottom.png" alt="Unterseite des LED-Controllers Max Dev V2.3, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Max-Dev_V2.3_top.png" alt="Oberseite der unbestückten Platine LED-Controller Max Dev V2.3, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Max-Dev_V2.3_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Max Dev V2.3, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.3 ist eine Fassung des [LED-Controllers Max Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.2

- Die Beschriftung auf der Platine ist größer und folgt demselben Schema wie auf der Lite Dev.
- Die Ausgänge sind zusätzlich auf der Unterseite beschriftet.
- Eine zweite Zeile „+ D -“ steht über den Ausgangs-LEDs, weil eine bestückte Ausgangsklemme die Zeile zwischen Klemme und Sicherungshalter verdeckt.
- Der Sicherungstext nennt auch den USB-C-Eingang J3: „Fuse: J1 15A - J2/J3 5A“.

Schaltung und Bauteile sind unverändert: Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.2 überein.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen die Lage der Mikrofonanschlüsse und den Eingang für USB-C Power Delivery. Einzelheiten stehen auf der Seite der Max Dev: [Bekannte Fehler der V2.1 bis V2.5](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Max-Dev_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Max-Dev_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.3_schematic_overview_A3.pdf)). Die PDF sind in deutscher Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
