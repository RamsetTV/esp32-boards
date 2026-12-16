# LED-Controller Lite Dev V2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: hardware-verified revision (partly), superseded.** The known issues of V2.0 and the functions that have been tested are listed on the page of the Lite Dev: [Known issues of V2.0](../README.md#known-issues-of-v20), [What has been tested on V2.0](../README.md#what-has-been-tested-on-v20). The revisions of the Lite Dev with a plug-in ESP32 DevKit are not developed further and are not recommended for new builds. The successor is the [Lite](../../Lite/README.md).

The text printed on the board, the schematic PDFs and the manufacturing files carry the earlier name "Light". The name of this variant is now Lite Dev.

<img src="../../images/LED-Controller-Lite-Dev_V2.0_3d.png" alt="3D view of the LED-Controller Lite Dev V2.0" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_3d_top.png" alt="Top side of the LED-Controller Lite Dev V2.0, 3D view" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_3d_bottom.png" alt="Bottom side of the LED-Controller Lite Dev V2.0, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_top.png" alt="Top side of the bare board LED-Controller Lite Dev V2.0, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_bottom.png" alt="Bottom side of the bare board LED-Controller Lite Dev V2.0, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.0 is the first revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-02.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`LED-Controller-Lite-Dev_V2.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`LED-Controller-Lite-Dev_V2.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets. The files without a suffix are the complete export from EasyEDA Pro: the CPL lists all 126 parts, the BOM the 104 surface-mounted parts. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their BOM and CPL list the 105 parts for the assembly by the manufacturer: the 104 surface-mounted parts and the XT60 connector J1. These are the files from which the tested boards were manufactured |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite Dev V2.0

**Status: in Hardware geprüfte Fassung (teilweise), abgelöst.** Die bekannten Fehler der V2.0 und die getesteten Funktionen stehen auf der Seite der Lite Dev: [Bekannte Fehler der V2.0](../README.md#deutsch), [Was auf der V2.0 getestet ist](../README.md#deutsch). Die Fassungen der Lite Dev mit gestecktem ESP32 DevKit werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Lite](../../Lite/README.md#deutsch).

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den früheren Namen „Light“. Der Name dieser Variante lautet jetzt Lite Dev.

<img src="../../images/LED-Controller-Lite-Dev_V2.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.0" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_3d_top.png" alt="Oberseite des LED-Controllers Lite Dev V2.0, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_3d_bottom.png" alt="Unterseite des LED-Controllers Lite Dev V2.0, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_top.png" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.0, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Lite-Dev_V2.0_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.0, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.0 ist die erste Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 02.11.2026.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([`LED-Controller-Lite-Dev_V2.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.0_schematic_sheets_A4.pdf)) und die Gesamtseite in A3 ([`LED-Controller-Lite-Dev_V2.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv sowie BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro: Die CPL nennt alle 126 Bauteile, die BOM die 104 oberflächenmontierten Bauteile. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre BOM und CPL nennen die 105 Bauteile für die Bestückung durch den Hersteller: die 104 oberflächenmontierten Bauteile und den XT60-Anschluss J1. Nach diesen Dateien wurden die getesteten Platinen gefertigt |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
