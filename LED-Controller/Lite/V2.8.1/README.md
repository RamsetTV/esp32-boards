<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.1">

# LED-Controller Lite V2.8.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.1 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.0](../V2.8.0/README.md). Date of the revision: 2026-12-19.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on the placement file (2026-12-23):** Until 2026-12-23, the placement file (CPL) for JLCPCB of this revision contained a wrong rotation of the input capacitors C8 and C9 (90° instead of 270°). Assembled with that file, the two capacitors would probably have been placed with reversed polarity and could be destroyed when the supply is switched on. The file in this folder is corrected. [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.1</td><td align="center">2026‑12‑19</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.1_3d.png" alt="3D view of the LED-Controller Lite V2.8.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.1, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.1, seen from below, rendered from the Gerber files"></td>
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

**Note on the placement file (2026-12-23):** Until 2026-12-23, the placement file (CPL) for JLCPCB of this revision contained a wrong rotation of the input capacitors C8 and C9 (90° instead of 270°). Assembled with that file, the two capacitors would probably have been placed with reversed polarity and could be destroyed when the supply is switched on. The file in this folder is corrected. Files downloaded before 2026-12-23 must not be used for an order; [V2.8.3](../V2.8.3/README.md) or the corrected file is to be used instead.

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
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

## Technical data

The technical data of [V2.8.0](../V2.8.0/README.md#technical-data) apply, with the changes listed above. The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

Currents: at most 8 A in total and 5 A per output, main fuse F1 10 A, through the DC socket J2 at most 4 A continuous with the fuse F2 of 5 A (calculated for 2 oz copper on all layers, not measured; a higher value printed on the board does not apply).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (7)</b></summary>

- The main fuse F1 has a value of 10 A, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured).
- The revision has not been tested in hardware. This includes the firmware, the protection stage and the entry into the download mode.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosures of V2.7.0 and V2.8.0 do not fit this revision, because one mounting hole has moved (see above). The enclosure for this revision is in [`enclosure/`](enclosure/README.md); its screw dome sits at the new hole. The connectors and the outline are unchanged. It is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

<a name="changes-from-v28" id="changes-from-v28"></a><a name="changes-from-v280" id="changes-from-v280"></a>

<details>
<summary><b>Changes from V2.8.0</b></summary>

- ESD protection diodes sit directly at the four output terminals, so that a discharge at a terminal is diverted over a short path. <sub><sup>*1</sup></sub>
- Damping resistors of 33 ohm in the four data outputs instead of 0 ohm. They slow the edges of the data signals and reduce radiated interference. <sub><sup>*2</sup></sub>
- Ferrite bead in the supply of the fan regulator, to keep its switching noise away from the input rail. <sub><sup>*3</sup></sub>
- The area in front of the antenna of the ESP32 module, on the side opposite the feed point, is free of copper, parts and holes on all layers over a width of 15 mm (before: about 1.4 mm). For this the mounting hole next to the microphone connector moves from 62.48 / 90.17 mm to 64.57 / 81.64 mm, and three small parts and four signal lines move.
- Additional ground vias along the board edge and around the antenna of the ESP32 module. <sub><sup>*4</sup></sub>
- The footprint of the current-measuring shunt follows the land pattern of the manufacturer, and the sense lines of the current measurement are connected at the inner edges of the pads (four-wire measurement). <sub><sup>*5</sup></sub>
- A 100 nF capacitor at the output of the reverse-polarity controller in addition to the existing ones.
- The power-good pin of the regulator is tied to ground, as the manufacturer recommends for an unused pin.
- The thermal pad of the regulator follows the land pattern of the manufacturer. The ground vias sit next to the pad under the solder mask, not in the pad, and the pad is connected to the ground copper without thermal relief. By calculation the regulator runs about 10 K cooler than in V2.8.0 at a load of 1 A on the 5 V rail.
- The protection diode against overvoltage at the supply is replaced by a type with a higher pulse rating, with new pads. <sub><sup>*6</sup></sub>
- Lower on-resistance of the switching transistor Q1 of the reverse-polarity protection at the input J1 and a larger capacitor at its gate. The turn-on behaviour of the transistor must be measured on the first build. <sub><sup>*7</sup></sub>
- The main fuse F1 has a value of 10 A. The fuse holder (XF-506P) is rated 15 A per contact; at the rated current of 8 A it is loaded to 53 %.
- The tracks from the DC socket J2 are wider (60 to 100 mil instead of 50 mil).
- Adjustments for the manufacture with 2 oz copper: the land pattern of the USB-C socket J3 follows the datasheet, and at J3 and at several small parts the solder mask openings of the pads are no longer enlarged. Between pads of different nets the solder mask bridges are now at least 0.22 mm wide on the whole board (before: 0.12 mm at J3; JLCPCB states a minimum of 0.20 mm for 2 oz copper).
- Electrolytic capacitors with a longer rated life (5000 h) at the inputs of the regulators. <sub><sup>*8</sup></sub>
- Firmware: the Wi-Fi transmit power stays at the default of the firmware (19.5 dBm). A build switch `WLED_TX_POWER` is added; a lower value is intended only after a measurement of the signal strength on the first build. <sub><sup>*9</sup></sub>
- Lettering on the board in upper case letters with a new font and a new title block ("LED-CONTROLLER" and "LITE V2.8.1"). <sub><sup>*10</sup></sub>
- The 5 V pin (pin 6) of the pin header J11 may supply external devices with at most 0.5 A in total.

<sub>*1 The path from the terminal to the diode is 6.5, 8.0, 6.5 and 6.5 mm for the four outputs (measured from the centre of the terminal pad to the centre of the diode); before it was 35.2, 19.6, 25.9 and 11.1 mm.</sub><br>
<sub>*2 Edge time about 33 to 51 ns (calculated). A clock line of an SPI-type LED strip should stay below about 5 MHz. Resistors R47 to R50.</sub><br>
<sub>*3 Ferrite bead Sunlord UPZ2012U221-3R0TF (C56066, 3 A, 40 mΩ) between the input rail and the regulator input. The ground path of the input capacitor cannot be made shorter without leaving the layout recommendation of the regulator manufacturer.</sub><br>
<sub>*4 46 more ground vias than in the previous revision.</sub><br>
<sub>*5 The measurement of the current must be compared with a multimeter on the first build.</sub><br>
<sub>*6 Diode 5.0SMDJ26A (BORN, C910143) instead of the earlier one; the clamping voltage stays suitable for the 24 V supply and the rated voltage of the regulator.</sub><br>
<sub>*7 Transistor BSC028N06LS3 G (C534316); gate capacitor from 100 nF to 220 nF (C64705).</sub><br>
<sub>*8 Type EEEFT1H331GP (C542207).</sub><br>
<sub>*9 The switch is a patch (`tx_power_default.patch`) and a line `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; without the line the default applies.</sub><br>
<sub>*10 Font Fira Sans Condensed Bold, 59 mil. For lack of space three labels are smaller: REVERSED 42 mil, BUTTON/BOOT 45 mil and the line OUTPUT 1-4 57 mil.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.1_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.1_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.1

Die V2.8.1 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.0](../V2.8.0/README.md#deutsch) auf. Datum der Fassung: 19.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Bestückungsdatei (23.12.2026):** Bis zum 23.12.2026 enthielt die Bestückungsdatei (CPL) für JLCPCB dieser Fassung eine falsche Drehung der Eingangskondensatoren C8 und C9 (90° statt 270°). Mit dieser Datei wären die beiden Kondensatoren voraussichtlich verpolt bestückt worden und könnten beim Einschalten der Versorgung zerstört werden. Die Datei in diesem Ordner ist berichtigt. [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.1</td><td align="center">19.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.1_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Bestückungsdatei (23.12.2026):** Bis zum 23.12.2026 enthielt die Bestückungsdatei (CPL) für JLCPCB dieser Fassung eine falsche Drehung der Eingangskondensatoren C8 und C9 (90° statt 270°). Mit dieser Datei wären die beiden Kondensatoren voraussichtlich verpolt bestückt worden und könnten beim Einschalten der Versorgung zerstört werden. Die Datei in diesem Ordner ist berichtigt. Vor dem 23.12.2026 heruntergeladene Dateien dürfen nicht für eine Bestellung verwendet werden; zu verwenden ist die [V2.8.3](../V2.8.3/README.md#deutsch) oder die berichtigte Datei.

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
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

## Technische Daten

Es gelten die technischen Daten der [V2.8.0](../V2.8.0/README.md#deutsch) mit den oben genannten Änderungen. Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

Ströme: höchstens 8 A gesamt und 5 A je Ausgang, Hauptsicherung F1 10 A, über die DC-Buchse J2 höchstens 4 A dauerhaft mit der Sicherung F2 von 5 A (gerechnet für 2 oz Kupfer auf allen Lagen, nicht gemessen; ein höherer Aufdruck auf der Platine gilt nicht).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (7)</b></summary>

- Die Hauptsicherung F1 hat einen Wert von 10 A, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen).
- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Schutzstufe und den Wechsel in den Download-Modus.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Die Gehäuse der V2.7.0 und der V2.8.0 passen nicht zu dieser Fassung, weil ein Befestigungsloch versetzt ist (siehe oben). Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); sein Schraubendom sitzt am neuen Loch. Die Anschlüsse und der Umriss sind unverändert. Es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

<a name="änderungen-gegenüber-der-v28" id="änderungen-gegenüber-der-v28"></a><a name="änderungen-gegenüber-der-v280" id="änderungen-gegenüber-der-v280"></a>

<details>
<summary><b>Änderungen gegenüber der V2.8.0</b></summary>

- ESD-Schutzdioden sitzen unmittelbar an den vier Ausgangsklemmen, damit eine Entladung über einen kurzen Weg abgeleitet wird. <sub><sup>*1</sup></sub>
- Dämpfungswiderstände von 33 Ohm in den vier Datenausgängen statt 0 Ohm. Sie verlangsamen die Flanken der Datensignale und verringern Störabstrahlung. <sub><sup>*2</sup></sub>
- Ferrit in der Versorgung des Lüfterreglers, damit dessen Schaltstörungen von der Eingangsschiene fernbleiben. <sub><sup>*3</sup></sub>
- Der Bereich vor der Antenne des ESP32-Moduls, auf der dem Speisepunkt gegenüberliegenden Seite, ist auf allen Lagen auf 15 mm Breite frei von Kupfer, Bauteilen und Löchern (vorher: etwa 1,4 mm). Dafür rückt das Befestigungsloch neben dem Mikrofonanschluss von 62,48 / 90,17 mm nach 64,57 / 81,64 mm, und drei kleine Bauteile und vier Signalleitungen werden verlegt.
- Zusätzliche Masse-Vias am Platinenrand und rund um die Antenne des ESP32-Moduls. <sub><sup>*4</sup></sub>
- Der Footprint des Messwiderstands für die Strommessung folgt dem Landmuster des Herstellers, und die Messleitungen der Strommessung sind an den inneren Padkanten angeschlossen (Vierleitermessung). <sub><sup>*5</sup></sub>
- Ein Kondensator 100 nF am Ausgang des Verpolschutz-Controllers zusätzlich zu den vorhandenen.
- Der Power-Good-Pin des Reglers liegt auf Masse, wie der Hersteller es für einen unbenutzten Pin empfiehlt.
- Das Wärmepad des Reglers folgt dem Landmuster des Herstellers. Die Masse-Vias sitzen neben dem Pad unter dem Lötstopplack, nicht im Pad, und das Pad ist ohne Wärmefalle an die Massefläche angebunden. Laut Rechnung bleibt der Regler bei 1 A Last an der 5-V-Schiene etwa 10 K kühler als in der V2.8.0.
- Die Schutzdiode gegen Überspannung an der Versorgung ist durch einen Typ mit höherer Impulsleistung ersetzt, mit neuen Pads. <sub><sup>*6</sup></sub>
- Geringerer Durchlasswiderstand des Schalttransistors Q1 im Verpolschutz am Eingang J1 und ein größerer Kondensator an seinem Gate. Das Einschaltverhalten des Transistors ist am ersten Aufbau zu messen. <sub><sup>*7</sup></sub>
- Die Hauptsicherung F1 hat einen Wert von 10 A. Der Sicherungshalter (XF-506P) ist für 15 A je Kontakt ausgelegt; beim Nennstrom von 8 A ist er zu 53 % belastet.
- Die Leiterbahnen von der DC-Buchse J2 sind breiter (60 bis 100 mil statt 50 mil).
- Anpassungen für die Fertigung mit 2 oz Kupfer: Das Landmuster der USB-C-Buchse J3 folgt dem Datenblatt, und an J3 und an einigen kleinen Bauteilen sind die Lötstopplack-Öffnungen der Pads nicht mehr vergrößert. Zwischen Pads verschiedener Netze sind die Lötstopplack-Stege jetzt auf der ganzen Platine mindestens 0,22 mm breit (vorher 0,12 mm an J3; JLCPCB nennt für 2 oz Kupfer mindestens 0,20 mm).
- Elektrolytkondensatoren mit längerer Nennlebensdauer (5000 h) an den Reglereingängen. <sub><sup>*8</sup></sub>
- Firmware: Die WLAN-Sendeleistung bleibt beim Standardwert der Firmware (19,5 dBm). Ein Build-Schalter `WLED_TX_POWER` kommt hinzu; ein niedrigerer Wert ist nur nach einer Messung der Signalstärke am ersten Aufbau vorgesehen. <sub><sup>*9</sup></sub>
- Beschriftung auf der Platine in Großbuchstaben mit neuer Schrift und neuem Titelblock („LED-CONTROLLER“ und „LITE V2.8.1“). <sub><sup>*10</sup></sub>
- Pin 6 (5 V) der Stiftleiste J11 darf fremde Geräte mit insgesamt höchstens 0,5 A versorgen.

<sub>*1 Der Weg von der Klemme zur Diode beträgt 6,5, 8,0, 6,5 und 6,5 mm für die vier Ausgänge (gemessen von der Mitte des Klemmenpads bis zur Mitte der Diode); vorher waren es 35,2, 19,6, 25,9 und 11,1 mm.</sub><br>
<sub>*2 Flankenzeit etwa 33 bis 51 ns (gerechnet). Eine Taktleitung eines LED-Streifens vom SPI-Typ sollte unter etwa 5 MHz bleiben. Widerstände R47 bis R50.</sub><br>
<sub>*3 Ferrit Sunlord UPZ2012U221-3R0TF (C56066, 3 A, 40 mΩ) zwischen Eingangsschiene und Reglereingang. Der Massepfad des Eingangskondensators lässt sich nicht verkürzen, ohne die Layout-Empfehlung des Reglerherstellers zu verlassen.</sub><br>
<sub>*4 46 Masse-Vias mehr als in der vorigen Fassung.</sub><br>
<sub>*5 Die Strommessung ist am ersten Aufbau mit einem Multimeter zu vergleichen.</sub><br>
<sub>*6 Diode 5.0SMDJ26A (BORN, C910143) statt der bisherigen; die Klemmspannung bleibt für die 24-V-Versorgung und die Nennspannung des Reglers geeignet.</sub><br>
<sub>*7 Transistor BSC028N06LS3 G (C534316); Gate-Kondensator von 100 nF auf 220 nF (C64705).</sub><br>
<sub>*8 Typ EEEFT1H331GP (C542207).</sub><br>
<sub>*9 Der Schalter besteht aus einem Patch (`tx_power_default.patch`) und einer Zeile `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; ohne die Zeile gilt der Standardwert.</sub><br>
<sub>*10 Schrift Fira Sans Condensed Bold, 59 mil. Aus Platzgründen sind drei Beschriftungen kleiner: REVERSED 42 mil, BUTTON/BOOT 45 mil und die Zeile OUTPUT 1-4 57 mil.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.1_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.1_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
