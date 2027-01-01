<img src="../../../images/banner/led-controller-max-dev.jpg" width="100%" alt="LED-Controller Max Dev V2.6.1">

<a name="led-controller-max-dev-v26" id="led-controller-max-dev-v26"></a>

# LED-Controller Max Dev V2.6.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.1 is the last revision of the [LED-Controller Max Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). It is based on [V2.6.0](../V2.6.0/README.md). Date of the revision: 2027-01-01.

> [!WARNING]
> **Do not build this board any more. The current version is the [Max](../../Max/README.md).** This is the last revision of the discontinued Max Dev. It corrects faults that checks found in V2.6.0 (see [Changes from V2.6.0](#changes-from-v260)). The remaining limits are listed under [Known limits](#known-limits).
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. The Max Dev is discontinued and replaced by the [Max](../../Max/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.1</td><td align="center">2027‑01‑01</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d.png" alt="3D view of the LED-Controller Max Dev V2.6.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d_top.png" width="100%" alt="Top side of the LED-Controller Max Dev V2.6.1, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max Dev V2.6.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_top.png" width="100%" alt="Top side of the bare board LED-Controller Max Dev V2.6.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max Dev V2.6.1, seen from below, rendered from the Gerber files"></td>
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
| PCB manufacturability (DFM) <sub><sup>*4</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked part by part on V2.6.0; for this revision the changed places were checked again. The remaining deviations from the datasheets are listed under [Known limits](#known-limits).</sub><br>
<sub>*2 The regulators U6, U10 and U11 are calculated for this revision with an air temperature at the board of 45 °C, all other values for an earlier state. The limit is 6 A in total. The values are calculated, not measured.</sub><br>
<sub>*3 There is no enclosure for this revision.</sub><br>
<sub>*4 Checked on 2027-01-01 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The check page always calculates with 1 oz copper outside and 0.5 oz inside, which matches this board. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. Reported smaller distances are between copper of the same net. The solder mask must not be ordered in black or white, because the narrowest web is 0.118 mm wide. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub>

</details>
<!-- /checks -->

## Details

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

The folder [`firmware/`](firmware/README.md) contains WLED build settings for this revision and ready-made firmware images. The status LEDs of this board are switched only by the slide switch SW1; the firmware does not dim them. With the jumper JP2 in position 2-3, the firmware switches off the 5 V converter while the LEDs are off (relay function of WLED, GPIO 5).

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="changes-from-v260" id="changes-from-v260"></a>

## Changes from V2.6.0

Only faults are corrected. There are no new functions.

- **5 V converter U6, input capacitors:** C13, C14 and C15 are connected to the input pin of U6 through copper areas directly next to it. In V2.6.0 the traces to C13 and C14 were about 23 mm long.
- **5 V converter U6, heat:** eight more vias connect the thermal pad to the ground copper. By calculation, U6 stays below 125 °C with the currents listed under [Known limits](#known-limits).
- **3.3 V regulator U11:** three more vias connect the thermal pad to the ground copper.
- **5 V supply:** the copper areas between the transistor Q8 and the measuring resistor RS2 now overlap. In V2.6.0 they only touched at their edges.
- **Current measurement:** the measuring resistors RS1 and RS2 have pads according to their datasheet, and the measuring lines start at the inner edges of the pads.
- **Status LEDs:** the new diode D12 keeps the reverse voltage away from LED7 and LED12 to LED15 when SW1 switches the status LEDs off. These five LEDs are therefore slightly darker.
- **Input of the 5 V converter U10:** C32 and C33 are 4.7 µF (LCSC C29823) instead of 10 µF, and C34 is 220 nF (LCSC C64705) instead of 100 nF.
- **Surge protection of the input:** the suppressor diode D3 is connected to the supply with a trace of 1 mm width.
- **Input for an external 5 V supply:** the trace to the gate of the transistor Q9 now ends in the middle of the pad.
- **Protection device U15:** pin 5 is no longer connected to the 5 V supply. The protection of the data outputs against electrostatic discharge remains.
- **Solder mask:** the tracks next to pad 5 of the socket strip J5 and next to U8 are moved, so that the solder mask openings keep the distance stated by JLCPCB (0.09 mm).
- **Text printed on the board:** the currents and fuse values are corrected, the new revision number is printed, and the font is free of licence restrictions.
- **Files for JLCPCB:** they list only the surface-mounted parts.

Outline, mounting holes, connectors, positions of the existing parts, pin assignment and firmware are the same as in V2.6.0. The revision has not been tested in hardware.

<a name="known-limits" id="known-limits"></a>

## Known limits

- **Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **Current of the 5 V outputs:** the outputs 5 to 8 together carry at most 3 A at a supply voltage of 12 V and at most 2 A at higher voltages up to 24 V, with an air temperature at the board of up to 45 °C. This limit concerns only the internal supply, not an external 5 V supply at the terminal J4. Calculated, not measured.
- **Total current and fuses:** at most 6 A in total apply to the whole board. The fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A with the XT60 connector J1 and of 5 A or less with the DC socket J2. Through the DC socket J2: 4 A continuous. External 5 V supply at the terminal J4: 6 A continuous with a fuse of 7.5 A in F2. Calculated, not measured.
- The reverse polarity protection circuits U1 and U2 (LM74700) have no capacitor at their output. The datasheet asks for at least 100 nF.
- **Input capacitors of the 5 V converter U10:** C32 and C33 (4.7 µF each) and C34 (220 nF) are connected as the datasheet of U10 specifies. C32 and C33 together have an effective capacitance of about 4.6 µF at 24 V, in addition to C34. The value is calculated, not measured; for C32 and C33 (LCSC C29823) the curve of a comparable capacitor is assumed.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- The watchdog of WLED is switched off in the firmware images.
- **Fan (optional):** the fan connector J10 supplies 5 V (net ESP5V) and is made for a 4-pin 5 V PWM fan. A 12 V fan is not suitable. The stated currents apply without a fan and do not increase with a fan.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max-Dev_V2.6.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.6.1_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max-Dev_V2.6.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.6.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_LED-Controller-Max-Dev_V2.6.1_top.pdf`](manufacturing/Assembly_LED-Controller-Max-Dev_V2.6.1_top.pdf) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-max-dev-v26-1" id="led-controller-max-dev-v26-1"></a>

# LED-Controller Max Dev V2.6.1

Die V2.6.1 ist die letzte Fassung des [LED-Controllers Max Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Sie baut auf der [V2.6.0](../V2.6.0/README.md#deutsch) auf. Datum der Fassung: 01.01.2027.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../../Max/README.md#deutsch).** Dies ist die letzte Fassung der eingestellten Max Dev. Sie berichtigt Fehler, die Prüfungen an der V2.6.0 gefunden haben (siehe „Änderungen gegenüber der V2.6.0“). Die verbliebenen Grenzen stehen unter „Bekannte Grenzen“.
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Max Dev ist eingestellt und durch die [Max](../../Max/README.md#deutsch) ersetzt.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.1</td><td align="center">01.01.2027</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d.png" alt="3D-Ansicht des LED-Controllers Max Dev V2.6.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max Dev V2.6.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max Dev V2.6.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max Dev V2.6.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max Dev V2.6.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Produktionsprüfung Platine (DFM) <sub><sup>*4</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Teil für Teil geprüft an der V2.6.0; für diese Fassung sind die geänderten Stellen nachgeprüft. Die verbliebenen Abweichungen von den Datenblättern stehen unter „Bekannte Grenzen“.</sub><br>
<sub>*2 Für diese Fassung gerechnet sind die Regler U6, U10 und U11 bei 45 °C Lufttemperatur an der Platine, alle übrigen Werte für einen früheren Stand. Die Grenze sind 6 A gesamt. Die Werte sind gerechnet, nicht gemessen.</sub><br>
<sub>*3 Für diese Fassung gibt es kein Gehäuse.</sub><br>
<sub>*4 Geprüft am 01.01.2027 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die Prüfseite rechnet immer mit 1 oz Kupfer außen und 0,5 oz innen, das entspricht dieser Platine. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Gemeldete kleinere Abstände liegen zwischen Kupfer desselben Netzes. Der Lötstopplack darf nicht in Schwarz oder Weiß bestellt werden, weil der schmalste Steg 0,118 mm breit ist. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub>

</details>
<!-- /checks -->

## Einzelheiten

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Der Ordner [`firmware/`](firmware/README.md#deutsch) enthält WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images. Die Status-LEDs dieser Platine schaltet nur der Schiebeschalter SW1; die Firmware dimmt sie nicht. Mit dem Jumper JP2 in Stellung 2-3 schaltet die Firmware den 5-V-Wandler ab, solange die LEDs aus sind (Relaisfunktion von WLED, GPIO 5).

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

## Änderungen gegenüber der V2.6.0

Berichtigt sind nur Fehler. Neue Funktionen gibt es nicht.

- **5-V-Wandler U6, Eingangskondensatoren:** C13, C14 und C15 sind über Kupferflächen direkt am Eingang von U6 angeschlossen. Bei der V2.6.0 waren die Leiterbahnen zu C13 und C14 etwa 23 mm lang.
- **5-V-Wandler U6, Wärme:** Acht weitere Vias verbinden das Wärmepad mit der Massefläche. Nach der Rechnung bleibt U6 mit den Strömen unter „Bekannte Grenzen“ unter 125 °C.
- **3,3-V-Regler U11:** Drei weitere Vias verbinden das Wärmepad mit der Massefläche.
- **5-V-Versorgung:** Die Kupferflächen zwischen dem Transistor Q8 und dem Messwiderstand RS2 überlappen sich jetzt. Bei der V2.6.0 berührten sie sich nur an den Kanten.
- **Strommessung:** Die Messwiderstände RS1 und RS2 haben Lötflächen nach ihrem Datenblatt, und die Messleitungen beginnen an den Innenkanten der Lötflächen.
- **Status-LEDs:** Die neue Diode D12 hält die Sperrspannung von LED7 und LED12 bis LED15 fern, wenn SW1 die Status-LEDs ausschaltet. Diese fünf LEDs leuchten dadurch etwas dunkler.
- **Eingang des 5-V-Wandlers U10:** C32 und C33 haben 4,7 µF (LCSC C29823) statt 10 µF, C34 hat 220 nF (LCSC C64705) statt 100 nF.
- **Überspannungsschutz am Eingang:** Die Schutzdiode D3 ist mit einer 1 mm breiten Leiterbahn an die Versorgung angeschlossen.
- **Eingang für eine externe 5-V-Versorgung:** Die Leiterbahn zum Gate des Transistors Q9 endet jetzt in der Mitte der Lötfläche.
- **Schutzbaustein U15:** Pin 5 ist nicht mehr mit der 5-V-Versorgung verbunden. Der Schutz der Datenausgänge gegen elektrostatische Entladung bleibt erhalten.
- **Lötstopp:** Die Leiterbahnen neben Pad 5 der Buchsenleiste J5 und neben U8 sind versetzt, sodass die Lötstopp-Öffnungen den von JLCPCB genannten Abstand (0,09 mm) einhalten.
- **Aufdruck:** Ströme und Sicherungswerte sind berichtigt, die neue Fassungsnummer ist gedruckt, und die Schrift ist lizenzfrei.
- **Dateien für JLCPCB:** Sie enthalten nur die oberflächenmontierten Bauteile.

Umriss, Befestigungslöcher, Anschlüsse, Lage der vorhandenen Bauteile, Pin-Belegung und Firmware sind dieselben wie bei der V2.6.0. Die Fassung ist nicht in Hardware getestet.

<a name="bekannte-grenzen" id="bekannte-grenzen"></a>

## Bekannte Grenzen

- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Strom der 5-V-Ausgänge:** Für die Ausgänge 5 bis 8 gelten zusammen höchstens 3 A bei 12 V Versorgungsspannung und höchstens 2 A bei höheren Spannungen bis 24 V, bei einer Lufttemperatur an der Platine bis 45 °C. Diese Grenze betrifft nur die interne Versorgung, nicht eine externe 5-V-Versorgung an der Klemme J4. Gerechnet, nicht gemessen.
- **Gesamtstrom und Sicherungen:** Für die gesamte Platine gelten höchstens 6 A. Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat am XT60-Anschluss J1 einen Wert von 7,5 A und an der DC-Buchse J2 höchstens 5 A. Über die DC-Buchse J2: 4 A dauerhaft. Externe 5-V-Versorgung an der Klemme J4: 6 A dauerhaft mit einer Sicherung von 7,5 A in F2. Gerechnet, nicht gemessen.
- Die Verpolschutz-Bausteine U1 und U2 (LM74700) haben keinen Kondensator am Ausgang. Das Datenblatt verlangt mindestens 100 nF.
- **Eingangskondensatoren des 5-V-Wandlers U10:** C32 und C33 (je 4,7 µF) und C34 (220 nF) sind so beschaltet, wie es das Datenblatt von U10 angibt. C32 und C33 haben bei 24 V zusammen etwa 4,6 µF wirksame Kapazität, dazu kommt C34. Der Wert ist gerechnet, nicht gemessen; für C32 und C33 (LCSC C29823) ist die Kurve eines vergleichbaren Kondensators angenommen.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- Der Watchdog von WLED ist in den Firmware-Images ausgeschaltet.
- **Lüfter (optional):** Der Lüfteranschluss J10 liefert 5 V (Netz ESP5V) und ist für einen 4-poligen 5-V-PWM-Lüfter ausgelegt. Ein 12-V-Lüfter ist nicht geeignet. Die angegebenen Ströme gelten ohne Lüfter und steigen mit einem Lüfter nicht.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max-Dev_V2.6.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.6.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max-Dev_V2.6.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.6.1_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_LED-Controller-Max-Dev_V2.6.1_top.pdf`](manufacturing/Assembly_LED-Controller-Max-Dev_V2.6.1_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
