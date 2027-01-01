<img src="../../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev V2.6.2">

# LED-Controller Lite Dev V2.6.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.2 is the last revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). It is based on [V2.6.1](../V2.6.1/README.md). Date of the revision: 2026-12-29.

> [!WARNING]
> **Do not build this board any more. The current version is the [Lite](../../Lite/README.md).** This is the last revision of the discontinued Lite Dev. It corrects the faults that checks found in V2.6.0 and V2.6.1 (see [Changes from V2.6.1](#changes-from-v261)).
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. The Lite Dev is discontinued and replaced by the [Lite](../../Lite/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.2</td><td align="center">2026‑12‑29</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d.png" alt="3D view of the LED-Controller Lite Dev V2.6.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite Dev V2.6.2, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite Dev V2.6.2, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite Dev V2.6.2, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite Dev V2.6.2, seen from below, rendered from the Gerber files"></td>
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
| PCB manufacturability (DFM) <sub><sup>*3</sup></sub> | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked part by part on an earlier state of the board; for this revision the changed places were checked again. The remaining deviations from the datasheets are listed under [Known limits](#known-limits).</sub><br>
<sub>*2 The thermal paths of the regulators U10 and U11 are calculated for V2.6.1 and are unchanged, all other values for an earlier state. The limit is 6 A in total with the air inside the enclosure at up to 45 °C. The values are calculated, not measured.</sub><br>
<sub>*3 Pending for this revision: the DFM check of JLCPCB has not yet run with the files of this revision. For V2.6.1 it has run; the two places that it found are corrected here: the solder mask opening at pad 5 of U5 (I2C_SCL) is 0.143 mm away from the neighbouring 3.3 V track (0.079 mm in V2.6.1; JLCPCB states at least 0.09 mm), and no print lies in the openings of U17. The limits stated by JLCPCB for 1 oz copper outside and 0.5 oz inside were checked in the Gerber files of this revision; all layers were compared with V2.6.1 and differ only at these two places and in the printed revision number. The solder mask must not be ordered in black or white, because the narrowest web is 0.118 mm wide. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub>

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

## Changes from V2.6.1

Only faults are corrected. There are no new functions.

- The 3.3 V track next to pad 5 of U5 (I2C_SCL) is moved away from the pad. The solder mask opening of the pad is now 0.143 mm away from the track. In V2.6.1 the distance was 0.079 mm, and a solder bridge was possible there.
- The dot that marks pin 1 of the temperature sensor U17 is moved 0.25 mm to the left. It no longer lies in the solder mask opening of the pad.
- The new revision number is printed on the board.

Circuit, parts, part positions, pin assignment, firmware, enclosure and the outline of the board are the same as in V2.6.1; all other copper is unchanged. The changes of [V2.6.1](../V2.6.1/README.md#changes-from-v260) from V2.6.0 apply as well.

<a name="known-issues" id="known-issues"></a>

## Known limits

- **Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- The reverse polarity protection circuits U1 and U2 (LM74700) have no capacitor at their output. The datasheet asks for at least 100 nF.
- **Input capacitors of the 5 V converter (U10):** corrected in the parts list since 2027-01-01. C32 and C33 are FH 1206B475K500NT (LCSC C29823, 4.7 µF, 50 V, X7R) and C34 is CL10B224KB8NNNC (LCSC C64705, 220 nF, 50 V, X7R), as the datasheet of U10 asks. The footprints and the board are unchanged. C32 and C33 together then have an effective capacitance of about 4.6 µF at 24 V, in addition to C34. The value is calculated, not measured; for C29823 the curve of a comparable capacitor is assumed. **A board ordered with the previous parts list has only about 2.8 µF effective at 24 V** (at 12 V about 6.9 µF, which is sufficient). The schematic still shows the previous values of 10 µF and 100 nF.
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
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite-Dev_V2.6.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.2_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite-Dev_V2.6.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.2_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf`](manufacturing/Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled.png" alt="3D view of the LED-Controller Lite Dev V2.6.2 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite Dev V2.6.2

Die V2.6.2 ist die letzte Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Sie baut auf der [V2.6.1](../V2.6.1/README.md#deutsch) auf. Datum der Fassung: 29.12.2026.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../../Lite/README.md#deutsch).** Dies ist die letzte Fassung der eingestellten Lite Dev. Sie berichtigt die Fehler, die Prüfungen an der V2.6.0 und der V2.6.1 gefunden haben (siehe „Änderungen gegenüber der V2.6.1“).
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Lite Dev ist eingestellt und durch die [Lite](../../Lite/README.md#deutsch) ersetzt.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.2</td><td align="center">29.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.6.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite Dev V2.6.2, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite Dev V2.6.2, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.6.2, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.6.2_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.6.2, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Produktionsprüfung Platine (DFM) <sub><sup>*3</sup></sub> | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Teil für Teil geprüft an einem früheren Stand der Platine; für diese Fassung sind die geänderten Stellen nachgeprüft. Die verbliebenen Abweichungen von den Datenblättern stehen unter „Bekannte Grenzen“.</sub><br>
<sub>*2 Für die V2.6.1 gerechnet und unverändert sind die Wärmewege der Regler U10 und U11, alle übrigen Werte für einen früheren Stand. Die Grenze sind 6 A gesamt bei Luft im Gehäuse bis 45 °C. Die Werte sind gerechnet, nicht gemessen.</sub><br>
<sub>*3 Für diese Fassung noch ausstehend: Die DFM-Prüfung von JLCPCB ist mit den Dateien dieser Fassung noch nicht gelaufen. Für die V2.6.1 ist sie gelaufen; die zwei Stellen, die sie gefunden hat, sind hier behoben: Die Lötstopp-Öffnung an Pad 5 von U5 (I2C_SCL) liegt 0,143 mm neben der benachbarten 3,3-V-Bahn (0,079 mm bei der V2.6.1; JLCPCB nennt mindestens 0,09 mm), und in den Öffnungen von U17 liegt kein Aufdruck. Die von JLCPCB genannten Grenzwerte für 1 oz Kupfer außen und 0,5 oz innen sind an den Gerber-Dateien dieser Fassung geprüft; alle Lagen sind mit der V2.6.1 verglichen und unterscheiden sich nur an diesen zwei Stellen und in der aufgedruckten Fassungsnummer. Der Lötstopplack darf nicht in Schwarz oder Weiß bestellt werden, weil der schmalste Steg 0,118 mm breit ist. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub>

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

## Änderungen gegenüber der V2.6.1

Berichtigt sind nur Fehler. Neue Funktionen gibt es nicht.

- Die 3,3-V-Bahn neben Pad 5 von U5 (I2C_SCL) ist vom Pad weg versetzt. Die Lötstopp-Öffnung des Pads liegt jetzt 0,143 mm neben der Bahn. Bei der V2.6.1 waren es 0,079 mm, dort war eine Lötbrücke möglich.
- Der Punkt für Stift 1 des Temperatursensors U17 ist um 0,25 mm nach links versetzt. Er liegt nicht mehr in der Lötstopp-Öffnung des Pads.
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, Bauteile, Bauteillagen, Pin-Belegung, Firmware, Gehäuse und der Umriss der Platine sind dieselben wie bei der V2.6.1; alles übrige Kupfer ist unverändert. Es gelten auch die Änderungen der [V2.6.1](../V2.6.1/README.md#deutsch) gegenüber der V2.6.0.

<a name="bekannte-fehler" id="bekannte-fehler"></a>

## Bekannte Grenzen

- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- Die Verpolschutz-Bausteine U1 und U2 (LM74700) haben keinen Kondensator am Ausgang. Das Datenblatt verlangt mindestens 100 nF.
- **Eingangskondensatoren des 5-V-Wandlers (U10):** seit dem 01.01.2027 in der Stückliste behoben. C32 und C33 sind FH 1206B475K500NT (LCSC C29823, 4,7 µF, 50 V, X7R), C34 ist CL10B224KB8NNNC (LCSC C64705, 220 nF, 50 V, X7R), wie es das Datenblatt von U10 verlangt. Die Bauformen und die Platine sind unverändert. C32 und C33 haben damit bei 24 V zusammen etwa 4,6 µF wirksame Kapazität, dazu kommt C34. Der Wert ist gerechnet, nicht gemessen; für C29823 ist die Kurve eines vergleichbaren Kondensators angenommen. **Wer mit der bisherigen Stückliste bestellt hat, hat bei 24 V nur etwa 2,8 µF wirksam** (bei 12 V etwa 6,9 µF, das reicht aus). Der Schaltplan zeigt noch die bisherigen Werte 10 µF und 100 nF.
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
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite-Dev_V2.6.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.2_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite-Dev_V2.6.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.6.2_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf`](manufacturing/Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled.png" alt="3D-Ansicht: LED-Controller Lite Dev V2.6.2 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
