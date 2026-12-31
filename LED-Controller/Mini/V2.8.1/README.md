<img src="../../../images/banner/led-controller-mini.jpg" width="100%" alt="LED-Controller Mini V2.8.1">

# LED-Controller Mini V2.8.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.1 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.0](../V2.8.0/README.md). Date of the revision: 2026-12-19.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)
>
> **Newer revision: [V2.8.2](../V2.8.2/README.md).** It adds an electronic fuse in the 5 V supply. In V2.8.1 a single fault of the voltage regulator U10 can raise the 5 V supply to the supply voltage of the board and destroy the parts connected to it (derived from the circuit, not tested).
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

<img src="../../images/LED-Controller-Mini_V2.8.1_3d.png" alt="3D view of the LED-Controller Mini V2.8.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_3d_top.png" width="100%" alt="Top side of the LED-Controller Mini V2.8.1, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Mini V2.8.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_top.png" width="100%" alt="Top side of the bare board LED-Controller Mini V2.8.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Mini V2.8.1, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Several copper areas that carry the supply only touch at their edges and do not overlap: between the main fuse F1 and the current measurement, at both LED outputs, and on an inner layer in the connection to the 5 V regulator. The areas probably merge during manufacturing, but this is not proven. Without these connections the LED outputs and the control electronics are not supplied from the 12–24 V input. This was found in the manufacturing data and has not been tested on a board. It is corrected in [V2.8.3](../V2.8.3/README.md); V2.8.2 has the same fault.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (4)</b></summary>

- **Main fuse F1:** a fuse of 7.5 A is used, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the transistor Q1 and the terminals above their limits (calculated for V2.8.4, which has the same current paths, not measured).
- **Temperature sensor:** the Mini uses the same sensor type as the Lite Dev (DS18B20U(MY), LCSC C22360666). On the Lite Dev V2.0.0, a sensor of this type reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. Whether every sensor of this type behaves in this way is not known.
- **Only USB connected:** the level shifter is then supplied and drives the data line of an LED strip that has no supply.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ✅ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked on the final state without deviation.</sub><br>
<sub>*2 Checked before the last correction of the text printed on the board. Copper, solder mask, solder paste, holes and outline are identical to the checked files. All messages of the check have been evaluated; none of them requires a change to the board.</sub><br>
<sub>*3 Calculated, not measured: 6 A in total and 5 A per output in a closed enclosure with 45 °C air inside.</sub><br>
<sub>*4 Checked on an earlier state of V2.8.1; some small parts were moved slightly afterwards.</sub>

</details>
<!-- /checks -->

## Currents

- Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 6 A total, 5 A per output (a higher value printed on the board does not apply). J11 pin 6 (5 V) supplies at most 0.3 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.
- Fuses: main fuse F1 7.5 A, output fuses F3 and F4 7.5 A each. Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A.
- The values are calculated with little reserve at three places (output fuses, diode D12, ambient of the module). They are to be measured on the first build.

**USB-C port J3:** it is intended only for installing the firmware. The capacitance at the port is about 56 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (5)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the dimming of the status LEDs and the protection stage.
- 16 places with a distance of 6.94 to 7.45 mil (0.18 to 0.19 mm) between copper of different nets. The design rule check with the rules for 2 oz copper reports no error.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosures of V2.6.0 and V2.8.0 do not fit this revision: the terminal J1 is taller (inner height 25 mm instead of 22 mm, screwdriver shafts in the lid), the reset button SW3 is removed and the opening for SW2 moves. The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.

</details>

<a name="changes-from-v28" id="changes-from-v28"></a><a name="changes-from-v280" id="changes-from-v280"></a>

<details>
<summary><b>Changes from V2.8.0</b></summary>

- ESD protection diodes sit directly at the two output terminals, so that a discharge at a terminal is diverted over a short path. On the top layer the copper of the output voltage is led around the diode. <sub><sup>*1</sup></sub>
- Damping resistors of 33 ohm in the two data outputs instead of 0 ohm. They slow the edges of the data signals and reduce radiated interference. <sub><sup>*2</sup></sub>
- The microphone word-select line no longer runs between the pads of the current-measuring shunt; this section is routed on an inner layer.
- The input terminal J1 is a DG636-7.62-02P (C581337, the same terminal as J21 on the Max) with a rated current of 30 A (UL) instead of 10 A. It is taller (21.5 mm instead of 14 mm), so the enclosure is 3 mm higher and has new shafts for the screwdriver in the lid. <sub><sup>*3</sup></sub>
- The bill of materials of the ferrite bead FB2 is corrected: the export of V2.8.0 listed another part than the one drawn. <sub><sup>*4</sup></sub>
- The area in front of the antenna of the ESP32 module, on the side opposite the feed point, is free of copper, parts and holes on all layers over a width of 15 mm (before: about 1.4 mm).
- The reset button SW3 is removed, and the boot button SW2 moves 1.5 mm to the left, so that the area in front of the antenna stays free. To restart the board, switch the supply off and on. For a firmware update over USB-C the bootloader starts automatically. If this does not work, hold the BOOT button SW2 while switching on the supply.
- Additional ground vias along the board edge and around the antenna of the ESP32 module. <sub><sup>*5</sup></sub>
- The footprint of the current-measuring shunt follows the land pattern of the manufacturer, and the sense lines of the current measurement are connected at the inner edges of the pads (four-wire measurement). <sub><sup>*6</sup></sub>
- A 100 nF capacitor at the output of the reverse-polarity controller in addition to the existing ones.
- The power-good pin of the regulator is tied to ground, as the manufacturer recommends for an unused pin.
- The thermal pad of the regulator follows the land pattern of the manufacturer. The ground vias sit next to the pad under the solder mask, not in the pad, and the pad is connected to the ground copper without thermal relief. By calculation the regulator runs about 10 K cooler than in V2.8.0 at a load of 1 A on the 5 V rail.
- The protection diode against overvoltage at the supply is replaced by a type with a higher pulse rating, with new pads. <sub><sup>*7</sup></sub>
- Lower on-resistance of the switching transistor Q1 of the reverse-polarity protection at the input J1 and a larger capacitor at its gate. The turn-on behaviour of the transistor must be measured on the first build. <sub><sup>*8</sup></sub>
- The main fuse F1 has a value of 7.5 A. The fuse holder (XF-506P) is rated 15 A per contact; at the rated current of 6 A it is loaded to 40 %.
- Electrolytic capacitors with a longer rated life (5000 h) at the inputs of the regulators. <sub><sup>*9</sup></sub>
- Firmware: the Wi-Fi transmit power stays at the default of the firmware (19.5 dBm). A build switch `WLED_TX_POWER` is added; a lower value is intended only after a measurement of the signal strength on the first build. <sub><sup>*10</sup></sub>
- Lettering on the board in upper case letters with a new font and a new title block ("LED-CONTROLLER" and "MINI V2.8.1"). The logo on the top side is 20 % smaller and moved, so that it no longer covers pads. The GPIO table on the bottom side is set anew; before, the slotted pad of the fuse holder F2 cut through two of its lines. The designators of C8 and C9 are no longer printed. <sub><sup>*11</sup></sub>
- The 5 V pin (pin 6) of the pin header J11 may supply external devices with at most 0.3 A in total (printed on the board: "5V 0.3A").
- 5 V supply diodes with lower losses (D4, D12). <sub><sup>*12</sup></sub>
- X7R capacitors instead of X5R in the supply lines. <sub><sup>*13</sup></sub>
- The current-sense shunt gets solder paste on its pads.
- The USB supply line VBUS has a discharge resistor of 1 kΩ (R88), so that the open USB socket does not charge up through the reverse current of D4.
- Wider current path of the input voltage on the inner layer; the ground pad of the input terminal J1 is connected to the copper areas of all four layers without thermal relief.
- The rear mounting slots of the USB-C socket J3 are 1.40 mm long, as in the land pattern of the manufacturer.
- The fuse holder F2 is the same part as F1, F3 and F4 (XF-506P, C492610). The footprint of all four holders is corrected; the printed frame of the fuse holders follows the real body of the holder (14.80 × 4.80 mm, pin row off-centre), so the holder fits the frame in one direction only; the side with the bracket marks is the wide side.
- The reverse-polarity controller U1 with its capacitors C1 and C2 and several small parts moved by up to 0.7 mm to keep the assembly spacing of the manufacturer. The texts "DC 12-24V" and "FUSE 5 A" stand in one line above the fuse holder F2.
- The input terminal J1 and the socket J4 are soldered by hand and are not in the JLCPCB assembly files.
- New current ratings, see "Currents". The text on the board reads "MAX. 10A TOTAL".
- Adjustment for the manufacture with 2 oz copper: at the USB-C socket J3 and at some small parts the solder mask openings of the pads are no longer enlarged. Between pads of different nets the solder mask bridges are now at least 0.21 mm wide on the whole board (before: down to 0.12 mm, and 0.149 mm at J3; JLCPCB states a minimum of 0.20 mm for 2 oz copper).

<sub>*1 The path from the terminal to the diode is 6.0 mm for both outputs (measured from the centre of the terminal pad to the centre of the diode); before it was 28.5 and 16.4 mm. The copper area of the output voltage on the top layer has a recess for the diode; its narrowest point is 82 mil (before: 95 mil at the connection to the terminal pad, which is unchanged). The copper area of the output voltage on the bottom layer runs in parallel over the full width as before.</sub><br>
<sub>*2 Edge time about 33 to 51 ns (calculated). A clock line of an SPI-type LED strip should stay below about 5 MHz. Resistors R47 and R48.</sub><br>
<sub>*3 The rated current of the terminal used up to V2.8.0 (KF128-7.5, UL 10 A) leaves no reserve at the input current of the board.</sub><br>
<sub>*4 Correct part: C56066; the BOM of this revision lists it.</sub><br>
<sub>*5 37 new ground vias along the board edge and around the antenna. In total the board has 42 ground vias more than the previous revision (including the vias next to the thermal pad of the regulator).</sub><br>
<sub>*6 The measurement of the current must be compared with a multimeter on the first build.</sub><br>
<sub>*7 Diode 5.0SMDJ26A (BORN, C910143) instead of the earlier one; capacitor C1 moves by 12 mil. The clamping voltage stays suitable for the 24 V supply and the rated voltage of the regulator.</sub><br>
<sub>*8 Transistor BSC028N06LS3 G (C534316); gate capacitor from 100 nF to 220 nF (C64705).</sub><br>
<sub>*9 Type EEEFT1H331GP (C542207).</sub><br>
<sub>*10 The switch is a patch (`tx_power_default.patch`) and a line `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; without the line the default applies.</sub><br>
<sub>*11 Font Fira Sans Condensed Bold (SIL Open Font License 1.1), 59 mil, also for the designators. For lack of space some labels are smaller: the line OUTPUT 1/OUTPUT 2 52 mil, FUSE 7.5 A 55 mil, REVERSED 50 mil and GND/VDD/SD at J9 50 mil.</sub><br>
<sub>*12 Schottky diodes MBR230LSFT1G (C126673) in SOD-123FL instead of the earlier ones, cathode at pin 1.</sub><br>
<sub>*13 10 µF 50 V 1206 (C89632) at the input voltage, 1 µF 25 V (C29936), 22 µF 10 V (C907991), 10 µF 16 V (C95841) and 10 µF 6.3 V (C3039698), each in the same size as before.</sub>

</details>

<a name="changes-of-v28-from-v26-kept-for-the-description-of-the-board" id="changes-of-v28-from-v26-kept-for-the-description-of-the-board"></a><a name="changes-of-v280-from-v260-kept-for-the-description-of-the-board" id="changes-of-v280-from-v260-kept-for-the-description-of-the-board"></a>

<details>
<summary><b>Changes of V2.8.0 from V2.6.0 (kept for the description of the board)</b></summary>

- **Supply voltage 12 to 24 V.** Operation with 5 V is no longer intended. The text printed at the inputs reads "12-24V".
- Switching regulator LMR51610 (U21) with a 3.3 µH inductor for the 3.3 V supply, as on the [Lite](../../Lite/README.md). The linear regulator U11 (TLV76733) and the part U12 (LM66100) are removed.
- The DC socket J2 has its own fuse F2.
- Level shifter SN74AHCT540 (U13). Protection stage in each data output (150 Ω 2512 resistor, transistors 2N7002K and BSS84DW, diode 1N4148WS, resettable fuse 0603L002 with 47 nF in parallel, TVS diode SD36C). According to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips; all data outputs at the same time withstand it only for a short time. This has not been tested. U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO. The resistors R47 and R48 are 0 Ω.
- Status LEDs with a common switching transistor (Q11) that the firmware dims through GPIO 16. Without firmware the status LEDs are off. The slide switch SW1 switches them off in any case. Series resistors R7, R64 and R65: 15 kΩ; the diodes D9 and D10 protect the output LEDs against reverse voltage.
- Filter in the 3.3 V line of the microphone connector, as on the Lite.
- Input capacitors C32 and C33: 10 µF, 50 V, X7R, size 1210.
- The push buttons SW2 and SW3 (Omron B3F-3152) have a new footprint. Their pins 3 and 4 are connected to GND.
- Copper weight 2 oz on all layers; vias with 0.30 mm drill and 0.61 mm diameter. Larger pads at the plated holes and slots of F1 to F4 and J2, so that the annular ring is at least 0.254 mm. The 12 signal pads of the USB-C socket J3 are 0.025 mm narrower.
- The text printed on the board is in English. The designators of resistors, capacitors, diodes, transistors and inductors are no longer printed.
- Board: 129 parts instead of 94.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Mini_V2.8.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.1_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Mini_V2.8.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Mini_V2.8.1_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Mini V2.8.1

Die V2.8.1 ist eine Fassung des [LED-Controllers Mini](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.0](../V2.8.0/README.md#deutsch) auf. Datum der Fassung: 19.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Neuere Fassung: [V2.8.2](../V2.8.2/README.md#deutsch).** Sie enthält zusätzlich eine elektronische Sicherung in der 5-V-Versorgung. Bei der V2.8.1 kann ein einzelner Fehler des Spannungsreglers U10 die 5-V-Versorgung auf die Versorgungsspannung der Platine anheben und die angeschlossenen Teile zerstören (aus der Schaltung abgeleitet, nicht getestet).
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

<img src="../../images/LED-Controller-Mini_V2.8.1_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.8.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Mini V2.8.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Mini V2.8.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.8.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.8.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten und überlappen nicht: zwischen der Hauptsicherung F1 und der Strommessung, an beiden LED-Ausgängen und auf einer Innenlage in der Verbindung zum 5-V-Regler. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen werden die LED-Ausgänge und die Steuerelektronik nicht aus dem 12–24-V-Eingang versorgt. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Es ist in der [V2.8.3](../V2.8.3/README.md#deutsch) behoben; die V2.8.2 hat denselben Fehler.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (4)</b></summary>

- **Hauptsicherung F1:** Es wird eine Sicherung mit 7,5 A eingesetzt, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Transistor Q1 und die Klemmen über ihre Grenzwerte (gerechnet für die V2.8.4, die dieselben Strompfade hat, nicht gemessen).
- **Temperatursensor:** Der Mini verwendet denselben Sensortyp wie die Lite Dev (DS18B20U(MY), LCSC C22360666). Auf der Lite Dev V2.0.0 meldet ein Sensor dieses Typs eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Ob sich jeder Sensor dieses Typs so verhält, ist nicht bekannt.
- **Nur USB angeschlossen:** Der Pegelwandler ist dann versorgt und treibt die Datenleitung eines LED-Streifens, der keine Versorgung hat.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ✅ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft.</sub><br>
<sub>*2 Geprüft vor der letzten Korrektur des Aufdrucks. Kupfer, Lötstopplack, Lotpaste, Bohrungen und Umriss sind mit den geprüften Dateien identisch. Alle Meldungen der Prüfung sind bewertet; keine erfordert eine Änderung der Platine.</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 6 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft.</sub><br>
<sub>*4 Geprüft an einem früheren Stand der V2.8.1; einige kleine Bauteile sind danach geringfügig verschoben worden.</sub>

</details>
<!-- /checks -->

## Ströme

- Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 6 A gesamt, 5 A je Ausgang (ein höherer Aufdruck auf der Platine gilt nicht). J11 Pin 6 (5 V) liefert höchstens 0,3 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.
- Sicherungen: Hauptsicherung F1 7,5 A, Ausgangssicherungen F3 und F4 je 7,5 A. Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A.
- Die Werte sind an drei Stellen mit wenig Reserve gerechnet (Ausgangssicherungen, Diode D12, Umgebung des Moduls). Sie sind am ersten Aufbau zu messen.

**USB-C-Anschluss J3:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 56 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (5)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, das Dimmen der Status-LEDs und die Schutzstufe.
- 16 Stellen mit 6,94 bis 7,45 mil (0,18 bis 0,19 mm) Abstand zwischen Kupfer verschiedener Netze. Die Entwurfsprüfung mit den Regeln für 2 oz Kupfer meldet keinen Fehler.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Die Gehäuse der V2.6.0 und der V2.8.0 passen nicht zu dieser Fassung: Die Klemme J1 ist höher (Innenhöhe 25 mm statt 22 mm, Schächte für den Schraubendreher im Deckel), der Reset-Taster SW3 entfällt, und die Öffnung für SW2 rückt. Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.

</details>

<a name="änderungen-gegenüber-der-v28" id="änderungen-gegenüber-der-v28"></a><a name="änderungen-gegenüber-der-v280" id="änderungen-gegenüber-der-v280"></a>

<details>
<summary><b>Änderungen gegenüber der V2.8.0</b></summary>

- ESD-Schutzdioden sitzen unmittelbar an den beiden Ausgangsklemmen, damit eine Entladung über einen kurzen Weg abgeleitet wird. Auf der Oberseite ist das Kupfer der Ausgangsspannung um die Diode herumgeführt. <sub><sup>*1</sup></sub>
- Dämpfungswiderstände von 33 Ohm in den beiden Datenausgängen statt 0 Ohm. Sie verlangsamen die Flanken der Datensignale und verringern Störabstrahlung. <sub><sup>*2</sup></sub>
- Die Wortauswahl-Leitung des Mikrofons läuft nicht mehr zwischen den Pads des Messwiderstands hindurch; dieses Stück ist auf einer Innenlage verlegt.
- Die Eingangsklemme J1 ist eine DG636-7.62-02P (C581337, dieselbe Klemme wie J21 auf der Max) mit 30 A Nennstrom (UL) statt 10 A. Sie ist höher (21,5 mm statt 14 mm); das Gehäuse wird deshalb 3 mm höher und bekommt neue Schächte für den Schraubendreher im Deckel. <sub><sup>*3</sup></sub>
- Die Stückliste des Ferrits FB2 ist berichtigt: Der Export der V2.8.0 führte ein anderes Teil als das gezeichnete. <sub><sup>*4</sup></sub>
- Der Bereich vor der Antenne des ESP32-Moduls, auf der dem Speisepunkt gegenüberliegenden Seite, ist auf allen Lagen auf 15 mm Breite frei von Kupfer, Bauteilen und Löchern (vorher: etwa 1,4 mm).
- Der Reset-Taster SW3 entfällt, und der BOOT-Taster SW2 rückt 1,5 mm nach links, damit der Bereich vor der Antenne frei bleibt. Neustart: Versorgung aus- und wieder einschalten. Für ein Firmware-Update über USB-C startet der Bootloader automatisch. Gelingt das nicht, den BOOT-Taster SW2 gedrückt halten und dabei die Versorgung einschalten.
- Zusätzliche Masse-Vias am Platinenrand und rund um die Antenne des ESP32-Moduls. <sub><sup>*5</sup></sub>
- Der Footprint des Messwiderstands für die Strommessung folgt dem Landmuster des Herstellers, und die Messleitungen der Strommessung sind an den inneren Padkanten angeschlossen (Vierleitermessung). <sub><sup>*6</sup></sub>
- Ein Kondensator 100 nF am Ausgang des Verpolschutz-Controllers zusätzlich zu den vorhandenen.
- Der Power-Good-Pin des Reglers liegt auf Masse, wie der Hersteller es für einen unbenutzten Pin empfiehlt.
- Das Wärmepad des Reglers folgt dem Landmuster des Herstellers. Die Masse-Vias sitzen neben dem Pad unter dem Lötstopplack, nicht im Pad, und das Pad ist ohne Wärmefalle an die Massefläche angebunden. Laut Rechnung bleibt der Regler bei 1 A Last an der 5-V-Schiene etwa 10 K kühler als in der V2.8.0.
- Die Schutzdiode gegen Überspannung an der Versorgung ist durch einen Typ mit höherer Impulsleistung ersetzt, mit neuen Pads. <sub><sup>*7</sup></sub>
- Geringerer Durchlasswiderstand des Schalttransistors Q1 im Verpolschutz am Eingang J1 und ein größerer Kondensator an seinem Gate. Das Einschaltverhalten des Transistors ist am ersten Aufbau zu messen. <sub><sup>*8</sup></sub>
- Die Hauptsicherung F1 hat einen Wert von 7,5 A. Der Sicherungshalter (XF-506P) ist für 15 A je Kontakt ausgelegt; beim Nennstrom von 6 A ist er zu 40 % belastet.
- Elektrolytkondensatoren mit längerer Nennlebensdauer (5000 h) an den Reglereingängen. <sub><sup>*9</sup></sub>
- Firmware: Die WLAN-Sendeleistung bleibt beim Standardwert der Firmware (19,5 dBm). Ein Build-Schalter `WLED_TX_POWER` kommt hinzu; ein niedrigerer Wert ist nur nach einer Messung der Signalstärke am ersten Aufbau vorgesehen. <sub><sup>*10</sup></sub>
- Beschriftung auf der Platine in Großbuchstaben mit neuer Schrift und neuem Titelblock („LED-CONTROLLER“ und „MINI V2.8.1“). Das Logo auf der Oberseite ist 20 % kleiner und versetzt, sodass es keine Pads mehr überdeckt. Die GPIO-Tabelle auf der Unterseite ist neu gesetzt; vorher schnitt das Schlitzpad des Sicherungshalters F2 zwei ihrer Zeilen. Die Bezeichner von C8 und C9 sind nicht mehr gedruckt. <sub><sup>*11</sup></sub>
- Pin 6 (5 V) der Stiftleiste J11 darf fremde Geräte mit insgesamt höchstens 0,3 A versorgen (Aufdruck „5V 0.3A“).
- 5-V-Versorgungsdioden mit geringeren Verlusten (D4, D12). <sub><sup>*12</sup></sub>
- X7R-Kondensatoren statt X5R in den Versorgungsleitungen. <sub><sup>*13</sup></sub>
- Der Strommesswiderstand bekommt Lotpaste auf seinen Pads.
- Die USB-Versorgung VBUS hat einen Ableitwiderstand von 1 kΩ (R88), damit sich die offene USB-Buchse nicht über den Sperrstrom von D4 auflädt.
- Breiterer Strompfad der Eingangsspannung auf der Innenlage; das Massepad der Eingangsklemme J1 ist auf allen vier Lagen ohne Wärmefalle an die Kupferflächen angebunden.
- Die hinteren Befestigungsschlitze der USB-C-Buchse J3 sind 1,40 mm lang, wie im Landmuster des Herstellers.
- Der Sicherungshalter F2 ist dasselbe Teil wie F1, F3 und F4 (XF-506P, C492610). Der Footprint aller vier Halter ist berichtigt; der aufgedruckte Rahmen der Sicherungshalter folgt dem echten Körper des Halters (14,80 × 4,80 mm, Stiftreihe außermittig); der Halter passt deshalb nur in einer Richtung in den Rahmen, die Seite mit den Klammermarken ist die breite Seite.
- Der Verpolschutz-Controller U1 mit seinen Kondensatoren C1 und C2 und mehrere kleine Bauteile sind um bis zu 0,7 mm verschoben, damit der Bestückungsabstand des Herstellers eingehalten ist. Die Texte „DC 12-24V“ und „FUSE 5 A“ stehen in einer Zeile über dem Sicherungshalter F2.
- Die Eingangsklemme J1 und die Buchse J4 werden von Hand gelötet und stehen nicht in den JLCPCB-Bestückungsdateien.
- Neue Stromwerte, siehe „Ströme“. Der Aufdruck lautet „MAX. 10A TOTAL“.
- Anpassung für die Fertigung mit 2 oz Kupfer: An der USB-C-Buchse J3 und an einigen kleinen Bauteilen sind die Lötstopplack-Öffnungen der Pads nicht mehr vergrößert. Zwischen Pads verschiedener Netze sind die Lötstopplack-Stege jetzt auf der ganzen Platine mindestens 0,21 mm breit (vorher bis hinab zu 0,12 mm, an J3 0,149 mm; JLCPCB nennt für 2 oz Kupfer mindestens 0,20 mm).

<sub>*1 Der Weg von der Klemme zur Diode beträgt für beide Ausgänge 6,0 mm (gemessen von der Mitte des Klemmenpads bis zur Mitte der Diode); vorher waren es 28,5 und 16,4 mm. Die Kupferfläche der Ausgangsspannung auf der Oberseite hat eine Aussparung für die Diode; ihre schmalste Stelle ist 82 mil breit (vorher 95 mil am Anschluss zum Klemmenpad, der unverändert ist). Die Kupferfläche der Ausgangsspannung auf der Unterseite läuft wie bisher auf voller Breite parallel.</sub><br>
<sub>*2 Flankenzeit etwa 33 bis 51 ns (gerechnet). Eine Taktleitung eines LED-Streifens vom SPI-Typ sollte unter etwa 5 MHz bleiben. Widerstände R47 und R48.</sub><br>
<sub>*3 Der Nennstrom der bis zur V2.8.0 verwendeten Klemme (KF128-7.5, UL 10 A) lässt beim Eingangsstrom der Platine keine Reserve.</sub><br>
<sub>*4 Richtiges Teil: C56066; die Stückliste dieser Fassung führt es.</sub><br>
<sub>*5 37 neue Masse-Vias am Platinenrand und rund um die Antenne. Insgesamt hat die Platine 42 Masse-Vias mehr als die vorige Fassung (einschließlich der Vias neben dem Wärmepad des Reglers).</sub><br>
<sub>*6 Die Strommessung ist am ersten Aufbau mit einem Multimeter zu vergleichen.</sub><br>
<sub>*7 Diode 5.0SMDJ26A (BORN, C910143) statt der bisherigen; Kondensator C1 rückt um 12 mil. Die Klemmspannung bleibt für die 24-V-Versorgung und die Nennspannung des Reglers geeignet.</sub><br>
<sub>*8 Transistor BSC028N06LS3 G (C534316); Gate-Kondensator von 100 nF auf 220 nF (C64705).</sub><br>
<sub>*9 Typ EEEFT1H331GP (C542207).</sub><br>
<sub>*10 Der Schalter besteht aus einem Patch (`tx_power_default.patch`) und einer Zeile `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; ohne die Zeile gilt der Standardwert.</sub><br>
<sub>*11 Schrift Fira Sans Condensed Bold (SIL Open Font License 1.1), 59 mil, auch für die Bezeichner. Aus Platzgründen sind einige Beschriftungen kleiner: die Zeile OUTPUT 1/OUTPUT 2 52 mil, FUSE 7.5 A 55 mil, REVERSED 50 mil und GND/VDD/SD an J9 50 mil.</sub><br>
<sub>*12 Schottky-Dioden MBR230LSFT1G (C126673) in SOD-123FL statt der bisherigen, Kathode an Pin 1.</sub><br>
<sub>*13 10 µF 50 V 1206 (C89632) an der Eingangsspannung, 1 µF 25 V (C29936), 22 µF 10 V (C907991), 10 µF 16 V (C95841) und 10 µF 6,3 V (C3039698), jeweils in derselben Bauform wie bisher.</sub>

</details>

<a name="änderungen-der-v28-gegenüber-der-v26-zur-beschreibung-der-platine-beibehalten" id="änderungen-der-v28-gegenüber-der-v26-zur-beschreibung-der-platine-beibehalten"></a><a name="änderungen-der-v280-gegenüber-der-v260-zur-beschreibung-der-platine-beibehalten" id="änderungen-der-v280-gegenüber-der-v260-zur-beschreibung-der-platine-beibehalten"></a>

<details>
<summary><b>Änderungen der V2.8.0 gegenüber der V2.6.0 (zur Beschreibung der Platine beibehalten)</b></summary>

- **Versorgungsspannung 12 bis 24 V.** Der Betrieb mit 5 V ist nicht mehr vorgesehen. Der Aufdruck an den Eingängen lautet „12-24V“.
- Schaltregler LMR51610 (U21) mit einer 3,3-µH-Spule für die 3,3-V-Versorgung, wie bei der [Lite](../../Lite/README.md#deutsch). Der Linearregler U11 (TLV76733) und das Bauteil U12 (LM66100) entfallen.
- Die DC-Buchse J2 hat eine eigene Sicherung F2.
- Pegelwandler SN74AHCT540 (U13). Schutzstufe in jedem Datenausgang (Widerstand 150 Ω 2512, Transistoren 2N7002K und BSS84DW, Diode 1N4148WS, rückstellende Sicherung 0603L002 mit 47 nF parallel, TVS-Diode SD36C). Nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus; alle Datenausgänge gleichzeitig halten sie nur kurze Zeit aus. Das ist nicht getestet. U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO. Die Widerstände R47 und R48 haben 0 Ω.
- Status-LEDs mit einem gemeinsamen Schalttransistor (Q11), den die Firmware über GPIO 16 dimmt. Ohne Firmware sind die Status-LEDs aus. Der Schiebeschalter SW1 schaltet sie in jedem Fall aus. Vorwiderstände R7, R64 und R65: 15 kΩ; die Dioden D9 und D10 schützen die Ausgangs-LEDs vor Sperrspannung.
- Filter in der 3,3-V-Leitung des Mikrofonanschlusses, wie bei der Lite.
- Eingangskondensatoren C32 und C33: 10 µF, 50 V, X7R, Bauform 1210.
- Die Taster SW2 und SW3 (Omron B3F-3152) haben einen neuen Footprint. Ihre Pins 3 und 4 sind mit GND verbunden.
- Kupferstärke 2 oz auf allen Lagen; Vias mit 0,30 mm Bohrung und 0,61 mm Durchmesser. Größere Pads an den durchkontaktierten Bohrungen und Schlitzen von F1 bis F4 und J2, sodass der Restring mindestens 0,254 mm beträgt. Die 12 Signalpads der USB-C-Buchse J3 sind 0,025 mm schmaler.
- Der Aufdruck auf der Platine ist englisch. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen sind nicht mehr gedruckt.
- Platine: 129 Bauteile statt 94.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Mini_V2.8.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Mini_V2.8.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.1_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Mini_V2.8.1_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
