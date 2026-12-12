# IR-RF-Controller Dev V2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.0_top.png" alt="Top side of the bare board IR-RF-Controller Dev V2.0, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.0_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V2.0, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.0 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-20.

## Changes from V1.3

- The circuit of the infrared transmitter is redesigned.
- The DMX transceiver is changed to the ISO3088.
- The switching of the supply is corrected.
- A minimum load is added for the isolated DC/DC converter.
- The power LED is dimmed: R3 is changed from 1 kΩ to 22 kΩ.

A known fault of this revision that is corrected in a later revision concerns the power LED, which cannot be switched off. Details are on the page of the IR-RF-Controller: [Known issues of V1.1](../../README.md#known-issues-of-v11).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V2.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V2.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Calculations (in German): [`Durchrechnung_V2.0.md`](docs/Durchrechnung_V2.0.md) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1 (same pin assignment): ESPHome configuration; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V2.0

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.0_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.0, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.0_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.0, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.0 ist eine Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 20.11.2026.

## Änderungen gegenüber der V1.3

- Die Schaltung des Infrarot-Senders ist neu ausgelegt.
- Der DMX-Baustein ist auf den ISO3088 geändert.
- Die Umschaltung der Versorgung ist korrigiert.
- Für den isolierten DC/DC-Wandler ist eine Mindestlast ergänzt.
- Die Betriebs-LED ist gedimmt: R3 ist von 1 kΩ auf 22 kΩ geändert.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Betriebs-LED, die sich nicht abschalten lässt. Einzelheiten stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../../README.md#deutsch).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V2.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V2.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Berechnungen: [`Durchrechnung_V2.0.md`](docs/Durchrechnung_V2.0.md) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | Kopie der Firmware der V1.1 (gleiche Pin-Belegung): ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
