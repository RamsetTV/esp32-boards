# LED-Controller Mini V2.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Several copper areas that carry the supply only touch at their edges and do not overlap: between the main fuse F1 and the current measurement, at both LED outputs J12 and J13, and in the connection through FB2 to the 5 V converter U10. The areas probably merge during manufacturing, but this is not proven. Without these connections the LED outputs and the control electronics are not supplied from the supply input. This was found in the manufacturing data and has not been tested on a board. It is corrected in [V2.8.3](../V2.8.3/README.md).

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

<img src="../../images/LED-Controller-Mini_V2.3_3d.png" alt="3D view of the LED-Controller Mini V2.3" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Mini_V2.3_3d_top.png" alt="Top side of the LED-Controller Mini V2.3, 3D view" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.3_3d_bottom.png" alt="Bottom side of the LED-Controller Mini V2.3, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Mini_V2.3_top.png" alt="Top side of the bare board LED-Controller Mini V2.3, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.3_bottom.png" alt="Bottom side of the bare board LED-Controller Mini V2.3, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.3 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1). Date of the revision: 2026-11-22.

## Changes from V2.2

- The resistor R25 has 24.9 kΩ instead of 24 kΩ. With this value, the 5 V supply of the control electronics is set to 5.0 V instead of 5.17 V.
- 240 vias in the power areas are removed.
- The text printed on the board follows the scheme of the Lite Dev: the text is larger, the fuse values are printed, and the outputs are also labelled on the bottom side.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Mini_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Mini V2.3

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten und überlappen nicht: zwischen der Hauptsicherung F1 und der Strommessung, an beiden LED-Ausgängen J12 und J13 und in der Verbindung über FB2 zum 5-V-Wandler U10. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen werden die LED-Ausgänge und die Steuerelektronik nicht aus dem Versorgungseingang versorgt. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Es ist in der [V2.8.3](../V2.8.3/README.md#deutsch) behoben.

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

<img src="../../images/LED-Controller-Mini_V2.3_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.3" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Mini_V2.3_3d_top.png" alt="Oberseite des LED-Controllers Mini V2.3, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.3_3d_bottom.png" alt="Unterseite des LED-Controllers Mini V2.3, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Mini_V2.3_top.png" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.3, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Mini_V2.3_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.3, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.3 ist eine Fassung des [LED-Controllers Mini](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1). Datum der Fassung: 22.11.2026.

## Änderungen gegenüber der V2.2

- Der Widerstand R25 hat 24,9 kΩ statt 24 kΩ. Mit diesem Wert ist die 5-V-Versorgung der Steuerelektronik auf 5,0 V statt 5,17 V eingestellt.
- 240 Durchkontaktierungen in den Leistungsflächen sind entfernt.
- Die Beschriftung auf der Platine folgt dem Schema der Lite Dev: Die Schrift ist größer, die Sicherungswerte sind aufgedruckt, und die Ausgänge sind zusätzlich auf der Unterseite beschriftet.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite des LED-Controllers Mini: [Bekannte Punkte](../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Mini_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache; Image-Dateien im Ordner `firmware` der [V2.6](../V2.6/firmware/README.md#deutsch)) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
