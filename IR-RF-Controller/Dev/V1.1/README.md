# IR-RF-Controller Dev V1.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: hardware-verified revision (partly).** The known issues of V1.1 and the functions that have been tested are listed on the page of the IR-RF-Controller: [Known issues of V1.1](../../README.md#known-issues-of-v11), [What has been tested on V1.1](../../README.md#what-has-been-tested-on-v11).

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller Dev, revision V1.1" width="640">

*Photo of revision V1.1 with the ESP32 module and the antennas.*

<img src="../../images/IR-RF-Controller-Dev_V1.1_3d.png" alt="3D view of the IR-RF-Controller Dev V1.1" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_top.png" alt="Top side of the IR-RF-Controller Dev V1.1, 3D view" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_bottom.png" alt="Bottom side of the IR-RF-Controller Dev V1.1, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_top.png" alt="Top side of the bare board IR-RF-Controller Dev V1.1, rendered from the Gerber files" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_bottom.png" alt="Bottom side of the bare board IR-RF-Controller Dev V1.1, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V1.1 is the first revision of the [IR-RF-Controller Dev](../../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-02.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf)). No schematic export of V1.1 is available; these PDFs are derived from those of V1.2, with the value of R7 and the version label changed |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets: the complete export from EasyEDA Pro and the files with the suffix `_JLC` with only the columns that JLCPCB requires for the upload |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V1.1 to V2.0; the firmware compiles but has not been run on a board |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V1.1

**Status: in Hardware geprüfte Fassung (teilweise).** Die bekannten Fehler der V1.1 und die getesteten Funktionen stehen auf der Seite des IR-RF-Controllers: [Bekannte Fehler der V1.1](../../README.md#deutsch), [Was auf der V1.1 getestet ist](../../README.md#deutsch).

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

<img src="../../images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1" width="640">

*Foto der Fassung V1.1 mit dem ESP32-Modul und den Antennen.*

<img src="../../images/IR-RF-Controller-Dev_V1.1_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V1.1" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_top.png" alt="Oberseite des IR-RF-Controllers Dev V1.1, 3D-Ansicht" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_3d_bottom.png" alt="Unterseite des IR-RF-Controllers Dev V1.1, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/IR-RF-Controller-Dev_V1.1_top.png" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V1.1, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/IR-RF-Controller-Dev_V1.1_bottom.png" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V1.1, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V1.1 ist die erste Fassung des [IR-RF-Controller Dev](../../README.md#deutsch) mit gestecktem ESP32 DevKitC. Datum der Fassung: 02.11.2026.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V1.1_schematic_overview_A3.pdf)). Von der V1.1 liegt kein Schaltplan-Export vor; diese PDFs sind aus denen der V1.2 abgeleitet, geändert sind der Wert von R7 und die Versionsangabe |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen: der vollständige Export aus EasyEDA Pro und die Dateien mit dem Zusatz `_JLC` mit nur den Spalten, die JLCPCB für das Hochladen verlangt |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration für V1.1 bis V2.0; die Firmware lässt sich übersetzen, auf einer Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
