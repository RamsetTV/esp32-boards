# LED-Controller Lite V2.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design, superseded.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further and are not recommended for new builds. The successor is the [Lite S3](../../Lite-S3/README.md).

<img src="../../images/LED-Controller-Lite_V2.5_3d.png" alt="3D view of the LED-Controller Lite, revision V2.5" width="640">

*3D view of the design, shown without the ESP32 DevKit.*

V2.5 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-26.

## Changes from V2.4

- The microphone connectors and the fan connector are moved away from the ESP32 module, so that a round microphone module fits next to the module.

The limits that apply to all revisions (temperature sensor, protective resistors R47 to R50, fuses) are listed on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.5

**Status: Entwurf, abgelöst.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Lite S3](../../Lite-S3/README.md#deutsch).

<img src="../../images/LED-Controller-Lite_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Lite, Fassung V2.5" width="640">

*3D-Ansicht des Entwurfs, ohne das ESP32 DevKit dargestellt.*

Die V2.5 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 26.11.2026.

## Änderungen gegenüber der V2.4

- Die Mikrofonanschlüsse und der Lüfteranschluss sind vom ESP32-Modul weg versetzt, sodass ein rundes Mikrofonmodul neben das Modul passt.

Die Grenzen, die für alle Fassungen gelten (Temperatursensor, Schutzwiderstände R47 bis R50, Sicherungen), stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.md#deutsch).

## Schaltung

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3](../V2.3/README.md#deutsch): Die Netzliste in den Fertigungsdaten und die Bauteile in BOM und CPL stimmen mit denen der V2.3 überein. Schaltplan der V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
