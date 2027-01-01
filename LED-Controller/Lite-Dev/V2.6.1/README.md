<img src="../../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev V2.6.1">

# LED-Controller Lite Dev V2.6.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.1 is the last revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). It is based on [V2.6.0](../V2.6.0/README.md). Date of the revision: 2026-12-28.

> [!WARNING]
> **Do not build this board any more. The current version is the [Lite](../../Lite/README.md).** This is the last revision of the discontinued Lite Dev. It corrects the faults that a check found in V2.6.0 (see [Changes from V2.6.0](#changes-from-v260)).
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. The Lite Dev is discontinued and replaced by the [Lite](../../Lite/README.md). **Replaced by [V2.6.2](../V2.6.2/README.md)**, which corrects the distance at pad 5 of U5. **Possible solder bridge at pad 5 of U5: check this place before powering the board.**

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.1</td><td align="center">2026‑12‑28</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d.png" alt="3D view of the LED-Controller Lite Dev V2.6.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite Dev V2.6.1, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite Dev V2.6.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite Dev V2.6.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite Dev V2.6.1, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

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
| PCB manufacturability (DFM) <sub><sup>*3</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked part by part on an earlier state of the board; for this revision the changed places were checked again. The remaining deviations from the datasheets are listed under [Known limits](#known-limits).</sub><br>
<sub>*2 The thermal paths of the regulators U10 and U11 are calculated for this revision, all other values for an earlier state. The limit is 6 A in total with the air inside the enclosure at up to 45 °C. The values are calculated, not measured.</sub><br>
<sub>*3 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness, 1 oz copper outside and 0.5 oz inside, which matches this board; the limits were also checked directly in the Gerber files. The limits stated by JLCPCB for copper of different nets, holes, annular rings, solder mask webs and outline are met, with one exception: the solder mask opening at pad 5 of U5 (I2C_SCL) is only 0.079 mm away from the neighbouring 3.3 V track; JLCPCB states at least 0.09 mm. A solder bridge is possible there. After soldering, this place has to be checked before the board is powered. The print reaches slightly into the opening of one pad at U17. The solder mask must not be ordered in black or white, because the narrowest web is 0.118 mm wide. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub>

</details>
<!-- /checks -->

## Details

<a name="input-voltage-on-gpio-36" id="input-voltage-on-gpio-36"></a>

<details>
<summary><b>Input voltage on GPIO 36</b></summary>

The board has a voltage divider for the input voltage on GPIO 36 (R8 100 kΩ, R9 10 kΩ). The firmware does not evaluate it, as on V2.0.0 to V2.6.0. The INA226 measures the input voltage.

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the same as in [V2.6.0](../V2.6.0/README.md). The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

</details>

<a name="changes-from-v26" id="changes-from-v26"></a><a name="changes-from-v260" id="changes-from-v260"></a>

<details>
<summary><b>Changes from V2.6.0</b></summary>

Only faults are corrected. There are no new functions.

- The thermal pads of the 5 V converter U10 and the 3.3 V regulator U11 are connected to the ground copper over an area, with additional vias next to the pad: five at U10 and four at U11. In V2.6.0 they had one via each and at most two narrow bridges. <sub><sup>*1</sup></sub>
- The measuring resistor RS1 has the solder pads that its datasheet specifies (3.05 × 3.68 mm with a gap of 1.27 mm). In V2.6.0 the pads were 1.28 × 3.46 mm with a gap of 4.85 mm, so only a part of the terminals was soldered and the displayed current depended on the amount of solder. The two measuring lines to the INA226 now start at the inner edges of these pads.
- The copper weight and the maximum current are stated: 1 oz copper and at most 6 A in total, see the [manufacturing page](manufacturing/README.md). The board is labelled with 6 A at the outputs, with 7.5 A at the main fuse F1 and with at most 5 A for the DC socket J2. J2 has no fuse of its own; if the board is supplied through J2, a fuse of 5 A or less is used in F1.
- The current limit of WLED, which works with an estimated current, is preset to 6 A in the firmware, see the [README of the firmware](firmware/README.md).
- The name and the revision number are printed at the lower edge of the front side. All printed texts are set in capital letters in the licence-free font Fira Sans Condensed Bold. The GPIO lists and the pin names form straight columns, and some labels are moved next to their connector.
- The parts list in `manufacturing/Other/` names the fuse holders F1 and F3 to F6 as XF-506P (LCSC C492610), as the schematic does. The parts list of V2.6.0 named the wrong type XF-505P (C843270). The holes on the board match the datasheet of the XF-506P. The placement file (CPL) still shows the name XF-505P in the columns "Device" and "Footprint".

Circuit, parts, part positions, pin assignment, enclosure and the outline of the board are the same as in V2.6.0.

<sub>*1 By calculation, the thermal pad of U10 becomes about 11 K cooler and that of U11 about 14 K, at a power loss of 0.47 W and 0.8 W. The power losses are assumed. Not measured.</sub>

</details>

<a name="known-issues" id="known-issues"></a>

## Known limits

- The reverse polarity protection circuits U1 and U2 (LM74700) have no capacitor at their output. The datasheet asks for at least 100 nF.
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by CL31B475KBHNNNE (LCSC C51205) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured.
- The 3.3 V regulator U11 becomes warm: at an assumed power loss of 0.8 W (about 0.47 A) its thermal pad is by calculation about 62 K warmer than the air at the board, and the chip about 12 K more. Up to about 35 °C air temperature at the board, a reserve of 15 K remains to the limit of 125 °C.
- When an output fuse is removed, the green LED of this output can receive up to about 23 V in reverse direction.
- The watchdog of WLED is switched off in the firmware images.
- **Temperature sensor:** the DS18B20-compatible sensor on the tested boards of V2.0.0 reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) do not protect the board if a data line touches the supply voltage of the LED strip. The voltage reaches the 5 V supply of the board through the protection device U15. U15 and other parts of the 5 V supply can be damaged. This is derived from the circuit, not tested.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The continuous total current is at most 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1. The continuous current is then at most 4 A.
- **Buck converter LMR36520 (U10):** the bootstrap capacitor C36, the VCC capacitor C35 and the feedback resistor R24 are connected through longer tracks than the layout guidelines of the datasheet specify. Measured in the manufacturing data of all revisions from V2.0.0 to V2.6.2, the tracks are 24 to 30 mm (C36, switch node), 12 mm (C35) and 19 to 20 mm (R24) long. On the [Lite](../../Lite/README.md) these parts are placed directly at the converter.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite-Dev_V2.6.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.1_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite-Dev_V2.6.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_LED-Controller-Lite-Dev_V2.6.1_top.pdf`](manufacturing/Assembly_LED-Controller-Lite-Dev_V2.6.1_top.pdf) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/LED-Controller-Lite-Dev_V2.6.1_enclosure_assembled.png" alt="3D view of the LED-Controller Lite Dev V2.6.1 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite Dev V2.6.1

Die V2.6.1 ist die letzte Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Sie baut auf der [V2.6.0](../V2.6.0/README.md#deutsch) auf. Datum der Fassung: 28.12.2026.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../../Lite/README.md#deutsch).** Dies ist die letzte Fassung der eingestellten Lite Dev. Sie berichtigt die Fehler, die eine Prüfung an der V2.6.0 gefunden hat (siehe „Änderungen gegenüber der V2.6.0“).
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Lite Dev ist eingestellt und durch die [Lite](../../Lite/README.md#deutsch) ersetzt. **Ersetzt durch die [V2.6.2](../V2.6.2/README.md#deutsch)**, die den Abstand an Pad 5 von U5 berichtigt. **Mögliche Lötbrücke an Pad 5 von U5: diese Stelle vor dem Einschalten prüfen.**

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.1</td><td align="center">28.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.6.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite Dev V2.6.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite Dev V2.6.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.6.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.6.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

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
| Produktionsprüfung Platine (DFM) <sub><sup>*3</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Teil für Teil geprüft an einem früheren Stand der Platine; für diese Fassung sind die geänderten Stellen nachgeprüft. Die verbliebenen Abweichungen von den Datenblättern stehen unter „Bekannte Grenzen“.</sub><br>
<sub>*2 Für diese Fassung gerechnet sind die Wärmewege der Regler U10 und U11, alle übrigen Werte für einen früheren Stand. Die Grenze sind 6 A gesamt bei Luft im Gehäuse bis 45 °C. Die Werte sind gerechnet, nicht gemessen.</sub><br>
<sub>*3 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke, 1 oz Kupfer außen und 0,5 oz innen, das entspricht dieser Platine; die Grenzwerte sind zusätzlich direkt an den Gerber-Dateien geprüft. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Restringe, Lötstoppstege und Umriss sind eingehalten, mit einer Ausnahme: Die Lötstopp-Öffnung an Pad 5 von U5 (I2C_SCL) liegt nur 0,079 mm neben der benachbarten 3,3-V-Bahn; JLCPCB nennt mindestens 0,09 mm. Dort ist eine Lötbrücke möglich. Nach dem Löten ist diese Stelle zu prüfen, bevor die Platine Spannung bekommt. Der Aufdruck reicht an U17 etwas in die Öffnung eines Pads. Der Lötstopplack darf nicht in Schwarz oder Weiß bestellt werden, weil der schmalste Steg 0,118 mm breit ist. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub>

</details>
<!-- /checks -->

## Einzelheiten

<a name="eingangsspannung-an-gpio-36" id="eingangsspannung-an-gpio-36"></a>

<details>
<summary><b>Eingangsspannung an GPIO 36</b></summary>

Die Platine hat an GPIO 36 einen Spannungsteiler für die Eingangsspannung (R8 100 kΩ, R9 10 kΩ). Die Firmware wertet ihn nicht aus, wie bei V2.0.0 bis V2.6.0. Der INA226 misst die Eingangsspannung.

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist dieselbe wie bei der [V2.6.0](../V2.6.0/README.md#deutsch). Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

</details>

<a name="änderungen-gegenüber-der-v26" id="änderungen-gegenüber-der-v26"></a><a name="änderungen-gegenüber-der-v260" id="änderungen-gegenüber-der-v260"></a>

<details>
<summary><b>Änderungen gegenüber der V2.6.0</b></summary>

Berichtigt sind nur Fehler. Neue Funktionen gibt es nicht.

- Die Wärmepads des 5-V-Wandlers U10 und des 3,3-V-Reglers U11 sind flächig an die Masse angebunden, mit zusätzlichen Vias neben dem Pad: fünf an U10 und vier an U11. Bei der V2.6.0 hatten sie je ein Via und höchstens zwei schmale Stege. <sub><sup>*1</sup></sub>
- Der Messwiderstand RS1 hat die Lötpads, die sein Datenblatt vorgibt (3,05 × 3,68 mm mit 1,27 mm Lücke). Bei der V2.6.0 waren die Pads 1,28 × 3,46 mm groß mit 4,85 mm Lücke; dadurch war nur ein Teil der Anschlüsse verlötet, und die Stromanzeige hing von der Lotmenge ab. Die zwei Messleitungen zum INA226 beginnen jetzt an den Innenkanten dieser Pads.
- Kupferstärke und Höchststrom sind angegeben: 1 oz Kupfer und höchstens 6 A gesamt, siehe die [Fertigungsseite](manufacturing/README.md#deutsch). Auf der Platine stehen 6 A an den Ausgängen, 7,5 A an der Hauptsicherung F1 und höchstens 5 A für die DC-Buchse J2. J2 hat keine eigene Sicherung; wird die Platine über J2 versorgt, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt.
- Die Stromgrenze von WLED, die mit einem geschätzten Strom arbeitet, ist in der Firmware auf 6 A voreingestellt, siehe die [README der Firmware](firmware/README.md#deutsch).
- Name und Fassungsnummer stehen am unteren Rand der Vorderseite. Alle Aufdrucke stehen in Großbuchstaben in der lizenzfreien Schrift Fira Sans Condensed Bold. Die GPIO-Listen und die Stiftnamen bilden gerade Spalten, einzelne Beschriftungen sind näher an ihren Anschluss gerückt.
- Die Stückliste in `manufacturing/Other/` nennt für die Sicherungshalter F1 und F3 bis F6 den Typ XF-506P (LCSC C492610), wie der Schaltplan. Die Stückliste der V2.6.0 nannte den falschen Typ XF-505P (C843270). Die Bohrungen auf der Platine passen zum Datenblatt des XF-506P. Die Bestückungsdatei (CPL) zeigt in den Spalten „Device“ und „Footprint“ weiterhin den Namen XF-505P.

Schaltung, Bauteile, Bauteillagen, Pin-Belegung, Gehäuse und der Umriss der Platine sind dieselben wie bei der V2.6.0.

<sub>*1 Laut Rechnung wird das Wärmepad von U10 um etwa 11 K kühler und das von U11 um etwa 14 K, bei 0,47 W und 0,8 W Verlustleistung. Die Verlustleistungen sind angenommen. Nicht gemessen.</sub>

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

## Bekannte Grenzen

- Die Verpolschutz-Bausteine U1 und U2 (LM74700) haben keinen Kondensator am Ausgang. Das Datenblatt verlangt mindestens 100 nF.
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch CL31B475KBHNNNE (LCSC C51205) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen.
- Der 3,3-V-Regler U11 wird warm: Bei angenommenen 0,8 W Verlustleistung (etwa 0,47 A) ist sein Wärmepad laut Rechnung etwa 62 K wärmer als die Luft an der Platine, der Chip noch etwa 12 K mehr. Bis etwa 35 °C Lufttemperatur an der Platine bleiben 15 K Reserve zur Grenze von 125 °C.
- Ist eine Ausgangssicherung gezogen, kann die grüne LED dieses Ausgangs bis etwa 23 V in Sperrrichtung bekommen.
- Der Watchdog von WLED ist in den Firmware-Images ausgeschaltet.
- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den getesteten Platinen der V2.0.0 meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) schützen die Platine nicht, wenn eine Datenleitung die Versorgungsspannung des LED-Streifens berührt. Die Spannung gelangt über den Schutzbaustein U15 in die 5-V-Versorgung der Platine. U15 und weitere Bauteile der 5-V-Versorgung können beschädigt werden. Das ist aus der Schaltung abgeleitet, nicht geprüft.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Der dauerhafte Gesamtstrom beträgt höchstens 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt. Der Dauerstrom beträgt dann höchstens 4 A.
- **Schaltregler LMR36520 (U10):** Der Bootstrap-Kondensator C36, der VCC-Kondensator C35 und der Rückführwiderstand R24 sind über längere Leitungswege angeschlossen, als die Layoutvorgabe des Datenblatts verlangt. In den Fertigungsdaten aller Fassungen von V2.0.0 bis V2.6.2 gemessen, sind die Wege 24 bis 30 mm (C36, Schaltknoten), 12 mm (C35) und 19 bis 20 mm (R24) lang. Beim [Lite](../../Lite/README.md#deutsch) sitzen diese Bauteile direkt am Schaltregler.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite-Dev_V2.6.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite-Dev_V2.6.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.1_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_LED-Controller-Lite-Dev_V2.6.1_top.pdf`](manufacturing/Assembly_LED-Controller-Lite-Dev_V2.6.1_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/LED-Controller-Lite-Dev_V2.6.1_enclosure_assembled.png" alt="3D-Ansicht: LED-Controller Lite Dev V2.6.1 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
