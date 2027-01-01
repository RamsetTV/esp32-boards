<img src="../../../images/banner/led-controller-max-dev.jpg" width="100%" alt="LED-Controller Max Dev V2.6.0">

<a name="led-controller-max-dev-v26" id="led-controller-max-dev-v26"></a>

# LED-Controller Max Dev V2.6.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.0 is a revision of the [LED-Controller Max Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). The earlier revisions V2.1.0 to V2.5.0 are listed on the [page of the Max Dev](../README.md#revisions). Date of the revision: 2026-12-12.

> [!WARNING]
> **Do not build this board any more. The current version is the [Max](../../Max/README.md).** On this revision the thermal pads of the voltage regulators are poorly connected to the ground copper. According to a calculation, the regulators can become too hot under load. This has been calculated, not measured.
>
> The last revision of this variant is [V2.6.1](../V2.6.1/README.md). It corrects faults that checks found in V2.6.0.
>
> **Discontinued, replaced by the [Max V2.7.0](../../Max/V2.7.0/README.md).** Status: design. This variant is not developed further. The files stay online for reference; they are not recommended for new builds.
>
> **Note on manufacturing (2026-12-26):** two more connections are faulty in the manufacturing data. The trace from the suppressor diode D3 at the supply input touches the copper area of the supply only at one point and does not overlap it. In the manufacturing data the diode is therefore not connected to the supply; after etching a connection is not to be expected. The surge protection of the input is then missing. [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">2026‑12‑12</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d.png" alt="3D view of the LED-Controller Max Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Max Dev V2.6.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max Dev V2.6.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Max Dev V2.6.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max Dev V2.6.0, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26):** two more connections are faulty in the manufacturing data. The trace from the suppressor diode D3 at the supply input touches the copper area of the supply only at one point and does not overlap it. In the manufacturing data the diode is therefore not connected to the supply; after etching a connection is not to be expected. The surge protection of the input is then missing. The gate of the transistor Q9 at the input for the external 5 V supply overlaps its trace by only about 0.01 mm. If this connection is missing, the current flows through the body diode of Q9 or the transistor is only partly switched on; it can then become too hot. When the board is supplied through this input, the voltage at the outputs 5 to 8 is lower, and the protection of this input against reverse current and reverse polarity is not assured. This was found in the manufacturing data and has not been tested on a board. The successor Max V2.7.0 does not have these two faults.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (9)</b></summary>

- **Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **Current of the 5 V outputs:** for the outputs 5 to 8 together, at most 2.5 A at a supply voltage of 12 V and at most 1 A at higher voltages up to 24 V, with an air temperature at the board of up to 45 °C. The 4 A printed on the board does not apply. The thermal pad of the converter U6 is connected to the ground copper only through one via and a short, narrow piece of copper, so its heat is not carried away well enough. At 24 V and 4 A, U6 would exceed 160 °C according to the calculation and switch off; the datasheet recommends at most 125 °C. This limit concerns only the internal supply, not an external 5 V supply at the terminal J4. Calculated, not measured.
- **Total current printed on the board:** the 12 A printed next to the outputs 1 to 4 does not apply. At most 6 A in total apply to the whole board (calculated, not measured).
- **Status LEDs switched off with SW1:** the LEDs LED7 to LED15 have no blocking diodes. When the slide switch SW1 switches the status LEDs off, LED7 and LED12 to LED15 receive up to about 17 V in reverse direction at a supply voltage of 24 V. At an output without a fuse, the LED of this output receives up to about 22 V. The datasheets allow 5 V, so the LEDs can be damaged. When SW1 is in the position ON, this does not occur. Calculated, not measured.
- **Copper areas of the 5 V supply without overlap:** between the transistor Q8 and the measuring resistor RS2, the copper areas only touch at their edges in two places, on the top and on the bottom layer. The areas probably merge during manufacturing, but this is not proven. Without these connections the whole current of the 5 V outputs flows through a thin trace, which can become too hot. This was found in the manufacturing data and has not been tested on a board. The successor [Max](../../Max/README.md) does not have this fault.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has the following value: 7.5 A with the XT60 connector J1 (a higher value printed on the board does not apply), 5 A or less with the DC socket J2. At most 6 A in total (calculated, not measured). Through the DC socket J2: 4 A continuous. With a fuse of 15 A in F1, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured). External 5 V supply at the terminal J4: 6 A continuous with a fuse of 7.5 A in F2 (higher values printed on the board do not apply; calculated, not measured).
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by 1206B475K500NT (LCSC C29823) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured; for C29823 the curve of a comparable capacitor is assumed.
- **Input capacitors of U6:** C13, C14 and C15 are connected to the input pin of U6 through long traces (C13 and C14 about 23 mm, C15 about 5.5 mm). The datasheet asks for them to be placed as close as possible. The absolute limit of this pin is 42 V, for at most 400 ms 45 V. At 24 V and 4 A, the calculated voltage peaks are between about 30 and 62 V, at 12 V and 4 A between about 16 and 45 V. The value depends on the switching speed of U6, which the datasheet does not state. Calculated, not measured.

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
| Enclosure fit check <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked on an earlier state of the board; the corrections made afterwards have not been checked completely.</sub><br>
<sub>*2 Calculated for an earlier state; at continuous full load some parts exceed their limit.</sub><br>
<sub>*3 There is no enclosure for this revision.</sub>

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

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points</b></summary>

The revision has not been tested in hardware. This variant is not developed further: faults that are found and corrected on the [Max](../../Max/README.md) are not corrected on this variant.

</details>

## Changes in this revision

- Larger copper-free zone below the antenna of the ESP32 module. With a DevKitC with the narrow module (socket rows 22.86 mm apart) and with the wide module (rows 25.4 mm apart) no copper lies below the antenna. With a wide module, the socket strip of the 22.86 mm row next to the antenna is best left unpopulated. One GND via is added.
- The push button SW2 (Omron B3F-3152) has a new footprint. Its pins 3 and 4 are connected to GND.
- Larger pads at the plated holes and slots of the XT60 connector J1, the DC socket J2, the fan connector J10, the jumper headers JP2 and JP3 and the fuse holders F1 to F10, so that the annular ring is at least 0.254 mm.
- The text printed on the board is in English. The designators of resistors, capacitors, diodes, transistors and inductors are not printed.
- The input for USB-C Power Delivery of earlier revisions is removed.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.6.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.6.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-max-dev-v26-1" id="led-controller-max-dev-v26-1"></a>

# LED-Controller Max Dev V2.6.0

Die V2.6.0 ist eine Fassung des [LED-Controllers Max Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Die früheren Fassungen V2.1.0 bis V2.5.0 stehen auf der [Seite der Max Dev](../README.md#deutsch). Datum der Fassung: 12.12.2026.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../../Max/README.md#deutsch).** Bei dieser Fassung sind die Wärmepads der Spannungsregler schlecht an die Massefläche angebunden. Laut Rechnung können die Regler unter Last zu heiß werden. Das ist gerechnet, nicht gemessen.
>
> Die letzte Fassung dieser Variante ist die [V2.6.1](../V2.6.1/README.md#deutsch). Sie berichtigt Fehler, die Prüfungen an der V2.6.0 gefunden haben.
>
> **Eingestellt, ersetzt durch die [Max V2.7.0](../../Max/V2.7.0/README.md#deutsch).** Status: Entwurf. Diese Variante wird nicht weiterentwickelt. Die Dateien bleiben zum Nachschlagen online; für neue Nachbauten werden sie nicht empfohlen.
>
> **Hinweis zur Fertigung (26.12.2026):** Zwei weitere Verbindungen sind in den Fertigungsdaten fehlerhaft. Die Bahn der Schutzdiode D3 am Versorgungseingang berührt die Kupferfläche der Versorgung nur in einem Punkt und überlappt sie nicht. In den Fertigungsdaten ist die Diode damit nicht an die Versorgung angeschlossen; nach dem Ätzen ist keine Verbindung zu erwarten. Der Überspannungsschutz des Eingangs fehlt dann. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">12.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d.png" alt="3D-Ansicht des LED-Controllers Max Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max Dev V2.6.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max Dev V2.6.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max Dev V2.6.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.6.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max Dev V2.6.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026):** Zwei weitere Verbindungen sind in den Fertigungsdaten fehlerhaft. Die Bahn der Schutzdiode D3 am Versorgungseingang berührt die Kupferfläche der Versorgung nur in einem Punkt und überlappt sie nicht. In den Fertigungsdaten ist die Diode damit nicht an die Versorgung angeschlossen; nach dem Ätzen ist keine Verbindung zu erwarten. Der Überspannungsschutz des Eingangs fehlt dann. Das Gate des Transistors Q9 am Eingang für die externe 5-V-Versorgung überdeckt seine Bahn nur um etwa 0,01 mm. Fehlt diese Verbindung, fließt der Strom über die Body-Diode von Q9, oder der Transistor ist nur teilweise eingeschaltet; er kann dann zu heiß werden. Bei Versorgung über diesen Eingang ist die Spannung an den Ausgängen 5 bis 8 niedriger, und der Schutz dieses Eingangs gegen Rückstrom und Verpolung ist nicht gesichert. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Der Nachfolger Max V2.7.0 hat diese beiden Fehler nicht.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (9)</b></summary>

- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Strom der 5-V-Ausgänge:** Für die Ausgänge 5 bis 8 gelten zusammen höchstens 2,5 A bei 12 V Versorgungsspannung und höchstens 1 A bei höheren Spannungen bis 24 V, bei einer Lufttemperatur an der Platine bis 45 °C. Die aufgedruckten 4 A gelten nicht. Das Wärmepad des Wandlers U6 ist nur über eine Durchkontaktierung und ein kurzes, schmales Kupferstück mit der Massefläche verbunden und gibt seine Wärme deshalb zu schlecht ab. Bei 24 V und 4 A würde U6 nach der Rechnung 160 °C überschreiten und abschalten; das Datenblatt empfiehlt höchstens 125 °C. Diese Grenze betrifft nur die interne Versorgung, nicht eine externe 5-V-Versorgung an der Klemme J4. Gerechnet, nicht gemessen.
- **Aufgedruckter Gesamtstrom:** Die aufgedruckten 12 A an den Ausgängen 1 bis 4 gelten nicht. Für die gesamte Platine gelten höchstens 6 A (gerechnet, nicht gemessen).
- **Status-LEDs mit SW1 ausgeschaltet:** Die LEDs LED7 bis LED15 haben keine Sperrdioden. Schaltet der Schiebeschalter SW1 die Status-LEDs aus, bekommen LED7 und LED12 bis LED15 bei 24 V Versorgungsspannung bis etwa 17 V in Sperrrichtung. An einem Ausgang ohne Sicherung bekommt die LED dieses Ausgangs bis etwa 22 V. Die Datenblätter erlauben 5 V, die LEDs können also beschädigt werden. Steht SW1 auf „ON“, tritt das nicht auf. Gerechnet, nicht gemessen.
- **Kupferflächen der 5-V-Versorgung ohne Überlappung:** Zwischen dem Transistor Q8 und dem Messwiderstand RS2 berühren sich die Kupferflächen an zwei Stellen nur an ihren Kanten, oben und unten. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen fließt der gesamte Strom der 5-V-Ausgänge über eine dünne Leiterbahn, die zu heiß werden kann. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Der Nachfolger [Max](../../Max/README.md#deutsch) hat diesen Fehler nicht.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat folgenden Wert: 7,5 A am XT60-Anschluss J1 (ein höherer Aufdruck auf der Platine gilt nicht), höchstens 5 A an der DC-Buchse J2. Insgesamt höchstens 6 A (gerechnet, nicht gemessen). Über die DC-Buchse J2: 4 A dauerhaft. Mit 15 A in F1 erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen). Externe 5-V-Versorgung an der Klemme J4: 6 A dauerhaft mit einer Sicherung von 7,5 A in F2 (höhere Aufdrucke auf der Platine gelten nicht; gerechnet, nicht gemessen).
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch 1206B475K500NT (LCSC C29823) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen; für C29823 ist die Kurve eines vergleichbaren Kondensators angenommen.
- **Eingangskondensatoren von U6:** C13, C14 und C15 sind über lange Leiterbahnen mit dem Eingang von U6 verbunden (C13 und C14 etwa 23 mm, C15 etwa 5,5 mm). Das Datenblatt verlangt sie so nah wie möglich. Die absolute Grenze dieses Anschlusses ist 42 V, für höchstens 400 ms 45 V. Bei 24 V und 4 A liegen die gerechneten Spannungsspitzen zwischen etwa 30 und 62 V, bei 12 V und 4 A zwischen etwa 16 und 45 V. Der Wert hängt von der Schaltgeschwindigkeit von U6 ab, die das Datenblatt nicht nennt. Gerechnet, nicht gemessen.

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
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ❌ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Geprüft an einem früheren Stand der Platine; die danach ausgeführten Korrekturen sind nicht vollständig nachgeprüft.</sub><br>
<sub>*2 Gerechnet für einen früheren Stand; bei dauernder Volllast liegen einzelne Bauteile über ihrer Grenze.</sub><br>
<sub>*3 Für diese Fassung gibt es kein Gehäuse.</sub>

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

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte</b></summary>

Die Fassung ist nicht in Hardware getestet. Diese Variante wird nicht weiterentwickelt: Fehler, die auf der [Max](../../Max/README.md#deutsch) gefunden und behoben werden, werden auf dieser Variante nicht behoben.

</details>

## Änderungen in dieser Fassung

- Größere kupferfreie Zone unter der Antenne des ESP32-Moduls. Mit einem DevKitC mit dem schmalen Modul (Buchsenreihen 22,86 mm auseinander) und mit dem breiten Modul (Reihen 25,4 mm auseinander) liegt kein Kupfer unter der Antenne. Bei einem breiten Modul bleibt die Buchsenleiste der 22,86-mm-Reihe neben der Antenne am besten unbestückt. Ein GND-Via kommt hinzu.
- Der Taster SW2 (Omron B3F-3152) hat einen neuen Footprint. Seine Pins 3 und 4 sind mit GND verbunden.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen des XT60-Anschlusses J1, der DC-Buchse J2, des Lüfteranschlusses J10, der Stiftleisten JP2 und JP3 und der Sicherungshalter F1 bis F10, sodass der Restring mindestens 0,254 mm beträgt.
- Der Aufdruck auf der Platine ist englisch. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen sind nicht gedruckt.
- Der Eingang für USB-C Power Delivery früherer Fassungen entfällt.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.6.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.6.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
