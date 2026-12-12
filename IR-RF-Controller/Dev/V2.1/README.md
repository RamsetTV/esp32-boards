# IR-RF-Controller Dev V2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.1_top.png" alt="Top side of the bare board IR-RF-Controller Dev V2.1, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.1_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V2.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.1 is a revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-21.

## Changes from V2.0

- The infrared LEDs are arranged in one row.
- The infrared receiver is moved.
- The 3.5 mm socket is moved 2.1 mm toward the board edge.
- The power LED can be switched off and dimmed by the ESP32 (transistor Q3 at GPIO2; R3 is changed back to 1 kΩ).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.1_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V2.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.1_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Supplement to the calculations (in German): [`Durchrechnung_V2.1_Nachtrag.md`](docs/Durchrechnung_V2.1_Nachtrag.md) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V2.1 to V2.5; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V2.1

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<p>
  <img src="../../images/IR-RF-Controller-Dev_V2.1_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V2.1_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.1 ist eine Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 21.11.2026.

## Änderungen gegenüber der V2.0

- Die Infrarot-LEDs sind in einer Reihe angeordnet.
- Der Infrarot-Empfänger ist versetzt.
- Die 3,5-mm-Buchse ist um 2,1 mm zum Platinenrand hin versetzt.
- Die Betriebs-LED lässt sich über den ESP32 abschalten und dimmen (Transistor Q3 an GPIO2; R3 ist wieder 1 kΩ).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V2.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.1_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V2.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.1_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Ergänzung zu den Berechnungen: [`Durchrechnung_V2.1_Nachtrag.md`](docs/Durchrechnung_V2.1_Nachtrag.md) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration für V2.1 bis V2.5; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
