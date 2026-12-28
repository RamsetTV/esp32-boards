<img src="../../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev V2.6.0">

<a name="led-controller-lite-dev-v26" id="led-controller-lite-dev-v26"></a>

# LED-Controller Lite Dev V2.6.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.0 is a revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-12-12.

> [!WARNING]
> **Do not build this board any more. The current version is the [Lite](../../Lite/README.md).** [Details](#notes-on-this-revision)
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. The Lite Dev is discontinued and replaced by the [Lite](../../Lite/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">2026‑12‑12</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d.png" alt="3D view of the LED-Controller Lite Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite Dev V2.6.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite Dev V2.6.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite Dev V2.6.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite Dev V2.6.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

> **⚠️ Do not build this board any more. The current version is the [Lite](../../Lite/README.md).** On this revision the thermal pads of the voltage regulators are poorly connected to the ground copper. According to a calculation, the regulators can become too hot under load. This has been calculated, not measured. The solder pads of the measuring resistor RS1 do not match its datasheet, so the displayed current depends on the amount of solder. These faults are corrected in [V2.6.1](../V2.6.1/README.md).

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked on an earlier state of the board; the corrections made afterwards have not been checked completely.</sub><br>
<sub>*2 Calculated for an earlier state; at continuous full load some parts exceed their limit.</sub>

</details>
<!-- /checks -->

## Details

<a name="input-voltage-on-gpio-36" id="input-voltage-on-gpio-36"></a>

<details>
<summary><b>Input voltage on GPIO 36</b></summary>

The board has a voltage divider for the input voltage on GPIO 36 (R8 100 kΩ, R9 10 kΩ). The firmware does not evaluate it, as on V2.0.0 to V2.5.0. The INA226 measures the input voltage.

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in [V2.5.0](../V2.5.0/README.md). The open points and the limits that apply to all revisions are listed on the page of the LED-Controller Lite Dev: [Known issues of V2.0.0](../README.md#known-issues).

</details>

<a name="changes-from-v25" id="changes-from-v25"></a>

## Changes from V2.5.0

- Larger copper-free zone below the antenna of the ESP32 module. With a DevKitC with the narrow module (socket rows 22.86 mm apart) and with the wide module (rows 25.4 mm apart) no copper lies below the antenna. With a wide module, the socket strip of the 22.86 mm row next to the antenna is best left unpopulated: its pads lie 0.36 mm next to the antenna.
- The push button SW2 (Omron B3F-3152) has a new footprint. Its pins 3 and 4 are connected to GND.
- Larger pads at the plated holes and slots of the XT60 connector J1, the DC socket J2, the fan connector J10, the jumper header JP3 and the fuse holders F1, F3, F5 and F6, so that the annular ring is at least 0.254 mm. Exception: the fuse holder F4 keeps its original pads with an annular ring of 0.1995 mm, because a larger pad would come closer than 0.10 mm to a track on the bottom layer.
- The text printed on the board is in English.
- The capacitor C9 is moved by 0.38 mm. The circuit is the same as in V2.5.0.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-lite-dev-v26-1" id="led-controller-lite-dev-v26-1"></a>

# LED-Controller Lite Dev V2.6.0

Die V2.6.0 ist eine Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Datum der Fassung: 12.12.2026.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../../Lite/README.md#deutsch).** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Lite Dev ist eingestellt und durch die [Lite](../../Lite/README.md#deutsch) ersetzt.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">12.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite Dev V2.6.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite Dev V2.6.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.6.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.6.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

> **⚠️ Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../../Lite/README.md#deutsch).** Bei dieser Fassung sind die Wärmepads der Spannungsregler schlecht an die Massefläche angebunden. Laut Rechnung können die Regler unter Last zu heiß werden. Das ist gerechnet, nicht gemessen. Die Lötpads des Messwiderstands RS1 entsprechen nicht seinem Datenblatt, die Stromanzeige hängt deshalb von der Lotmenge ab. Diese Fehler sind in der [V2.6.1](../V2.6.1/README.md#deutsch) berichtigt.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Geprüft an einem früheren Stand der Platine; die danach ausgeführten Korrekturen sind nicht vollständig nachgeprüft.</sub><br>
<sub>*2 Gerechnet für einen früheren Stand; bei dauernder Volllast liegen einzelne Bauteile über ihrer Grenze.</sub>

</details>
<!-- /checks -->

## Einzelheiten

<a name="eingangsspannung-an-gpio-36" id="eingangsspannung-an-gpio-36"></a>

<details>
<summary><b>Eingangsspannung an GPIO 36</b></summary>

Die Platine hat an GPIO 36 einen Spannungsteiler für die Eingangsspannung (R8 100 kΩ, R9 10 kΩ). Die Firmware wertet ihn nicht aus, wie bei V2.0.0 bis V2.5.0. Der INA226 misst die Eingangsspannung.

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der [V2.5.0](../V2.5.0/README.md#deutsch). Die offenen Punkte und die Grenzen, die für alle Fassungen gelten, stehen auf der Seite des LED-Controllers Lite Dev: [Bekannte Fehler der V2.0.0](../README.md#deutsch).

</details>

<a name="änderungen-gegenüber-der-v25" id="änderungen-gegenüber-der-v25"></a>

## Änderungen gegenüber der V2.5.0

- Größere kupferfreie Zone unter der Antenne des ESP32-Moduls. Mit einem DevKitC mit dem schmalen Modul (Buchsenreihen 22,86 mm auseinander) und mit dem breiten Modul (Reihen 25,4 mm auseinander) liegt kein Kupfer unter der Antenne. Bei einem breiten Modul bleibt die Buchsenleiste der 22,86-mm-Reihe neben der Antenne am besten unbestückt: Ihre Pads liegen 0,36 mm neben der Antenne.
- Der Taster SW2 (Omron B3F-3152) hat einen neuen Footprint. Seine Pins 3 und 4 sind mit GND verbunden.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen des XT60-Anschlusses J1, der DC-Buchse J2, des Lüfteranschlusses J10, der Stiftleiste JP3 und der Sicherungshalter F1, F3, F5 und F6, sodass der Restring mindestens 0,254 mm beträgt. Ausnahme: Der Sicherungshalter F4 behält seine ursprünglichen Pads mit einem Restring von 0,1995 mm, weil ein größeres Pad einer Leiterbahn auf der Unterseite näher als 0,10 mm käme.
- Der Aufdruck auf der Platine ist englisch.
- Der Kondensator C9 ist um 0,38 mm versetzt. Die Schaltung ist dieselbe wie bei der V2.5.0.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
