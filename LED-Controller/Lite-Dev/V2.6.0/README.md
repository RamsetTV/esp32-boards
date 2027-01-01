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

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (5)</b></summary>

- **Temperature sensor:** the DS18B20-compatible sensor on the tested boards of V2.0.0 reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) do not protect the board if a data line touches the supply voltage of the LED strip. The voltage reaches the 5 V supply of the board through the protection device U15. U15 and other parts of the 5 V supply can be damaged. This is derived from the circuit, not tested.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The continuous total current is at most 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1. The continuous current is then at most 4 A.
- **Buck converter LMR36520 (U10):** the bootstrap capacitor C36, the VCC capacitor C35 and the feedback resistor R24 are connected through longer tracks than the layout guidelines of the datasheet specify. Measured in the manufacturing data of all revisions from V2.0.0 to V2.6.2, the tracks are 24 to 30 mm (C36, switch node), 12 mm (C35) and 19 to 20 mm (R24) long. On the [Lite](../../Lite/README.md) these parts are placed directly at the converter.
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by CL31B475KBHNNNE (LCSC C51205) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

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

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in [V2.5.0](../V2.5.0/README.md). The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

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

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (5)</b></summary>

- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den getesteten Platinen der V2.0.0 meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) schützen die Platine nicht, wenn eine Datenleitung die Versorgungsspannung des LED-Streifens berührt. Die Spannung gelangt über den Schutzbaustein U15 in die 5-V-Versorgung der Platine. U15 und weitere Bauteile der 5-V-Versorgung können beschädigt werden. Das ist aus der Schaltung abgeleitet, nicht geprüft.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Der dauerhafte Gesamtstrom beträgt höchstens 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt. Der Dauerstrom beträgt dann höchstens 4 A.
- **Schaltregler LMR36520 (U10):** Der Bootstrap-Kondensator C36, der VCC-Kondensator C35 und der Rückführwiderstand R24 sind über längere Leitungswege angeschlossen, als die Layoutvorgabe des Datenblatts verlangt. In den Fertigungsdaten aller Fassungen von V2.0.0 bis V2.6.2 gemessen, sind die Wege 24 bis 30 mm (C36, Schaltknoten), 12 mm (C35) und 19 bis 20 mm (R24) lang. Beim [Lite](../../Lite/README.md#deutsch) sitzen diese Bauteile direkt am Schaltregler.
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch CL31B475KBHNNNE (LCSC C51205) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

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

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der [V2.5.0](../V2.5.0/README.md#deutsch). Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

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
