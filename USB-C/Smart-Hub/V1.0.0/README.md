<img src="../../../images/banner/usb-c-smart-hub.jpg" width="100%" alt="Smart Hub V1.0.0">

<a name="smart-hub-v10" id="smart-hub-v10"></a>

# Smart Hub V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the current revision of the [Smart Hub](../README.md). The Smart Hub distributes the power of one USB-C power supply to four USB-C ports. Every port can be switched on and off from Home Assistant, and voltage, current and power are measured for each port. In addition, the four ports work as a USB 3.2 Gen 1 hub for a computer. The firmware is based on ESPHome. The board works without a computer, but not without the power supply.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. Known open points are listed in the section "Open points".

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">2026‑12‑25</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/Smart-Hub_V1.0.0_3d.png" alt="3D view of the Smart Hub V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_3d_top.png" width="100%" alt="Top side of the Smart Hub V1.0.0, 3D view"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the Smart Hub V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_top.png" width="100%" alt="Top side of the bare board Smart Hub V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board Smart Hub V1.0.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<img src="enclosure/Smart-Hub_V1.0.0_enclosure_exploded.png" alt="Exploded view of the enclosure of the Smart Hub V1.0.0" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision. No parts are shown.*

*Enclosure with fan and board, exploded view. Rendered from the STL files; the board, the parts and the fan are shown as simple bodies.*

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
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The pin assignment of the integrated circuits is compared with the datasheets. No datasheet was available for the transistor of the fan and for the buttons. Resistors and capacitors have not been checked individually.</sub><br>
<sub>*2 Checked with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. All messages have been evaluated. The pads of the data switches U14, U102, U202, U302 and U402 are 0.13 mm apart because of the small pitch of the package; JLCPCB states 0.15 mm. The reported gaps below 0.09 mm are between copper of the same net.</sub><br>
<sub>*3 Calculated with a simplified model, not measured: 2.3 A at all four ports with the fan at up to 45 °C air temperature in the enclosure, reserve about 9 K to the design limit (15 K below the maximum rating of each part). The heat transfer with the fan is assumed and only roughly recalculated. Higher currents are not proven.</sub><br>
<sub>*4 Checked with the 3D model: no overlap between the enclosure and the parts. The part bodies are taken from the design data, not from the 3D export of the finished board.</sub><br>
<sub>*5 Compiled and simulated on a computer, not checked on hardware.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Input PD IN | USB-C with USB Power Delivery, requests 20 V; permitted from 9 V, with less power at the ports; at most 5 A |
| Power supply | 20 V and at least 3.25 A (65 W); about 53 W at the input for four times 2.3 A (calculated) |
| Ports 1 to 4 | USB-C, 5 V; 2.3 A released by the firmware, at most 0.9 A without fan |
| USB data | USB 3.2 Gen 1 (5 Gbit/s) and USB 2.0, design target, not measured |
| Converters | four SY8368A (5.1 V), one for each port; the converter of port 2 also supplies the data hub |
| Input switches | four TPS259474L, one for each converter: soft start, short-circuit and overvoltage shutdown |
| ESD protection | TPD4E05U06 at HOST, PROG and the ports 1 to 4, SMF5.0A at the port voltages; at PD IN two PESD24VS1UL for CC1 and CC2, two PESD5V0U1BL for D+ and D− and one SMBJ22A for the supply voltage. A test level has not been verified |
| Port switches | four TPS25810: detection of the device, current announcement, current limiter |
| Data hub | CH634X, with FUSB340 for both orientations of the plug; own supply of 4.4 V (TLV76701) |
| Measurement | two INA3221 at the ports, one INA226 at the input |
| ESP module | ESP32-C6-MINI-1-N4 (4 MB flash), soldered |
| PCB | 100 × 100 mm, 1.6 mm thick, 4 copper layers with controlled impedance, all parts on the top side |
| Number of parts | 371 with the data hub, of these 370 surface-mounted; 302 in the power-only variant; in addition 17 test pads. 16 positions stay empty in the variant with the data hub, see "Empty positions (DNP)" |
| Fan | 60 × 60 × 15 mm, 5 V, three wires (ground, +5 V, speed signal); designed with the data of the Noctua NF-A6x15 5V |
| Enclosure | 111.6 × 105.6 × 38.6 mm, 3D-printed, without feet |

## Current and temperature

Current per port: the firmware releases 2.3 A at all four ports at the same time as a mean value of 10 s, with the fan and up to 45 °C air temperature in the enclosure. **This value is calculated, not measured.** The release requires the fan and the enclosure to reach the calculated air flow (about 27 W/m²K); with less cooling, or if the temperature sensors read too high, the firmware reduces the ports to 1.5 A earlier. Higher currents are not released. Without a running fan the ports announce the USB default current (at most 0.9 A), and all ports together may draw 2.2 A.

| State | Current per port |
|---|---|
| Released by the firmware until the temperatures have been measured | 2.3 A |
| Fan at a standstill, up to 45 °C air in the enclosure, permitted by the firmware as a mean value of the four ports | 0.55 A |

The thermal model assumes a heat transfer of 30 W/m²K on each side of the board; about 18 W/m²K are necessary for 2.3 A. For the enclosure with the fan, 27 to 32 W/m²K were calculated by a rough estimate. The model has not been compared with a real board.

If the fan stops at full load, the calculated temperature limits are reached after about 10 to 15 s. The firmware detects the failure through the speed signal and reduces the ports. In the simulation every port was below 1 A within 6 s after the failure. A fan that already stands still when the board is switched on is found by a test after every start; until the test is passed, no port announces more than the USB default current. A fan that was found once is stored; if it is missing later, the message names a failed fan. **This protection only works while the firmware runs.** Without firmware, for example in download mode, a pull-up resistor keeps the fan running, but its speed is not monitored.

<details>
<summary><b>Current and temperature: Notes</b></summary>

If the fan stops at full load, the calculated temperature limits are reached after about 10 to 15 s. The firmware detects the failure through the speed signal and reduces the ports. In the simulation every port was below 1 A within 6 s after the failure. A fan that already stands still when the board is switched on is found by a test after every start; until the test is passed, no port announces more than the USB default current. A fan that was found once is stored; if it is missing later, the message names a failed fan. **This protection only works while the firmware runs.** Without firmware, for example in download mode, a pull-up resistor keeps the fan running, but its speed is not monitored. In the hardware only the temperature shutdown of the converters at about 100 °C remains.

</details>

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C receptacle | PD IN, power supply |
| J2 | USB-C receptacle | HOST, computer (data only) |
| J3 | USB-C receptacle | PROG, installation of the firmware |
| J4 | pin header with 3 pins, pitch 2.54 mm | FAN: ground (switched), +5 V, speed signal |
| J101, J201, J301, J401 | USB-C receptacles | ports 1 to 4, from left to right |
| LED1 to LED4 | LED | status, each to the right of its port |
| SW1 | button | BOOT: short = LEDs on or off, 3 s = all ports off; at the start: download mode |
| SW2 | button | RESET |
| TP1 to TP6, TP8 to TP14, TP703, TP714, TP803, TP814 | test pads | voltages and signals, see the schematic |

## Details

<a name="prepared-cooling-areas" id="prepared-cooling-areas"></a>

<details>
<summary><b>Prepared cooling areas</b></summary>

On the bottom side of the board nine areas are prepared for heatsinks. **They do not change the released current: the firmware stays at 2.3 A per port, with and without heatsinks.** According to the calculation, heatsinks do not reliably permit a higher current, because the parts that limit it (LEDs, crystal, ESP module, USB switches) are not under the heatsinks. A higher current requires a temperature measurement on the built board and a separate release.

| Item | Value |
|---|---|
| Areas | nine frames with the marking `HEATSINK`: under the four converters, the four port switches and the data hub |
| Frame | 15 × 15 mm; inside there are only copper under solder mask and covered vias, no solder joints, pins or test pads |
| Heatsink | 14 × 14 × 10 mm, for example XSD1690-058 (LCSC C286230) |
| Fixing | double-sided thermal adhesive tape **with an insulating carrier (polyimide film or glass fabric)**, 14 × 14 mm, with a dielectric breakdown voltage of at least 1 kV stated in the datasheet |
| Enclosure | the base `smart_hub_base_deep.stl` (8 mm deeper) and four screws M3 × 25 instead of M3 × 16 |

**Insulation:** copper with 20 V, 5 V and ground lies side by side under the same heatsink. Solder mask, covered vias and the coating of the heatsink are not sufficient as insulation. Tapes without a carrier, graphite or aluminium tapes and thermal paste must not be used. The tape has to cover the whole face of the heatsink.

</details>

<a name="protective-functions" id="protective-functions"></a>

<details>
<summary><b>Protective functions</b></summary>

| Event | Reaction (design values, not measured) |
|---|---|
| Overcurrent at a port | the TPS25810 limits to 3.16 to 3.64 A, or to about 1.7 A with a lower announcement; the firmware switches the port off after 0.1 to 0.2 s |
| Failure of a converter with overvoltage | the input switch disconnects this converter at 5.40 to 5.60 V on its 5 V rail, independent of the firmware. The voltage at the port then rises to 5.9 to 6.4 V (calculated), with unfavourable tolerances to 6.6 to about 7 V. The port switches TPS25810 are specified up to 7 V, so in the most unfavourable case there is no reserve. Without a connected load this voltage falls only slowly. The data hub is supplied by its own regulator with 4.30 to 4.54 V (calculated) and does not see this peak |
| Failure of the 3.3 V converter | an electronic switch disconnects the logic supply at 3.60 to 3.77 V (calculated), independent of the firmware. The ESP32-C6 may be damaged by this fault; the 5 V at the ports does not depend on this supply |
| Short circuit at the input of a converter | the input switch disconnects at 5.3 to 6.5 A |
| Fan failure or no fan | all ports reduced to the USB default current by the firmware; above 2.2 A for all ports together the port with the last rank is switched off; alarm in Home Assistant, the LEDs blink red |
| Overheating | the firmware reduces in two steps (1.5 A, 0.9 A) and then switches off; the hardware switches off each converter at about 100 °C |
| Power supply too weak | the firmware announces less current or switches off ports with a low rank |
| Restart of the ESP32 by the firmware | the ports keep their state; after an unexpected restart they announce only the USB default current for 30 s |
| Button RESET | all ports are off for a few seconds |
| Interruption of a temperature sensor | the firmware reads the sensors of all four converters and the one beside the data hub and switches everything off. The hardware shutdown of the affected converter does not act in this case |

</details>

<a name="notes-on-operation" id="notes-on-operation"></a>

<details>
<summary><b>Notes on operation</b></summary>

- **Power supply:** the receptacle PD IN needs a USB Power Delivery power supply. Without it the ports stay off, also if a computer is connected to HOST.
- **HOST** is only for data. The hub does not take power from the computer.
- **Port off:** the USB 2.0 lines are not switched. A device with its own power supply can therefore stay connected through USB 2.0.
- **Data at port 2:** the data hub is supplied by the converter of port 2. If this converter fails, the data connection of all ports ends.
- **Fan:** the fan is supplied by the converter of port 1. If this converter is switched off, for example by its hardware shutdown at about 100 °C, the fan also stops. The firmware detects this through the speed signal. The fan blows from the lid onto the board. The enclosure needs feet of at least 5 mm height, because a part of the air leaves through the base.
- **PROG** is only for the installation of the firmware. The ESP32 also runs from this receptacle, but the ports stay off.

</details>

<a name="pin-assignment-esp32-c6" id="pin-assignment-esp32-c6"></a>

<details>
<summary><b>Pin assignment (ESP32-C6)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0, 1, 2 | Temperature sensors converter A, converter B, data hub | ADC inputs |
| 3 | Voltage at HOST | ADC input, voltage divider |
| 4, 5 | Temperature sensors converter C, converter D | ADC inputs |
| 6, 7 | SMBus data, clock | data hub |
| 8 | Data line of the LEDs | strapping pin, pull-up 10 kΩ |
| 9 | Button BOOT | strapping pin, pull-up 10 kΩ |
| 12, 13 | USB D−, D+ | receptacle PROG |
| 14 | Input switches off | high = all four converters without input voltage |
| 15 | Interrupt of the port expanders | not used by the firmware |
| 16 | UART TX | test pad |
| 17 | Speed signal of the fan | input, series resistor 47 kΩ |
| 18, 19 | I²C data, clock | addresses 0x20, 0x21, 0x22 or 0x23, 0x40, 0x41, 0x44 |
| 20, 21 | Converters A and D, converters B and C in order | inputs |
| 22 | Reset of the data hub | open drain, low = reset |
| 23 | Fan on or off | high = on; a pull-up resistor keeps the fan running while the firmware does not run |

The converters C, B, A and D supply the ports 1, 2, 3 and 4 in this order.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (10)</b></summary>

The following points are open:

- The design is drawn completely in the PCB program. The check of the assembly data (SMT DFM) is still missing.
- No value on this page has been measured. The thermal model has not been compared with a real board, and its reserve at the released 2.3 A is about 9 K to the design limit (15 K below the maximum rating of each part) with the assumed air flow. More than 2.3 A per port are not proven and not released.
- The attenuation of the USB 3 lines has only been estimated, not simulated. The longest lines (port 4) are 97 to 104 mm long; the estimated reserve is small. Between the sockets and the switches FUSB340, the two lines of each pair are further apart than in the rest of the layout (0.3 to 1.0 mm on 10 to 16.5 mm). There the impedance is estimated at 100 to 105 ohms instead of 90 ohms, and the impedance control of the manufacturer does not cover these sections. The USB 3 connection has to be checked at every port in both orientations of the plug.
- In the manufacturing data, the clearance between copper of different nets is between 0.100 and 0.13 mm at 131 places (all four layers). These places can be manufactured, but are below the preferred value. At 9 layer changes of the USB 3 lines the nearest ground connection is more than 1.5 mm away.
- The input switch TPS259474LRPWR was not in stock at JLCPCB in December (stock 0). The stock has to be checked before an order. The type TPS259474ARPWR has the same package; after a fault it switches on again by itself instead of staying off.
- The self-test of the firmware cannot check the input switches of the converters C and A.
- If one of the protection parts itself fails without a visible effect (for example an open resistor at the overvoltage detection of an input switch), the board does not detect it. The protection is then missing if a second fault occurs.
- If only the PROG socket supplies the board, the ESP32-C6 starts from about 4.6 V at that socket (calculated); a long, thin cable at a weak USB port may not be sufficient.
- The logic supply is 3.20 to 3.42 V (calculated). The status LEDs are specified from 3.3 V; their colour and brightness have to be checked on the built board.
- The enclosure has the status design and was only checked with the 3D model. No temperature has been measured in it.

</details>

<a name="empty-positions-dnp" id="empty-positions-dnp"></a>

<details>
<summary><b>Empty positions (DNP)</b></summary>

The schematic and the assembly drawing show all positions of the board. 16 of them stay empty in the variant with the data hub (DNP, do not populate): C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510.

**With the data hub, R510 and R110, R210, R310 and R410 must never be fitted.** R510 (0 Ω) would short the 3.3 V supply of the data hub to ground. R110, R210, R310 and R410 (0 Ω) would connect D+ with D− of a port.

The parts of the variant for power only, without the data hub, are listed on the [page of the manufacturing files](manufacturing/README.md).

</details>

## Files

| Folder | Content |
|---|---|
| [`firmware/`](firmware/README.md) | ESPHome configuration, own component and ready-made firmware image |
| [`enclosure/`](enclosure/README.md) | Print files and source files of the 3D-printed enclosure |
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([PDF](schematic/Smart-Hub_V1.0.0_schematic_sheets_A4.pdf)) and the overview in A3 (seven sheets, one per area of the board) with the parts arranged as on the board ([PDF](schematic/Smart-Hub_V1.0.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: [PDF](manufacturing/Assembly_Smart-Hub_V1.0.0_top.pdf) |

<a href="enclosure/README.md"><img src="enclosure/Smart-Hub_V1.0.0_enclosure_assembled.png" alt="3D view of the Smart Hub V1.0.0 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="smart-hub-v10-1" id="smart-hub-v10-1"></a>

# Smart Hub V1.0.0

Die V1.0.0 ist die aktuelle Fassung des [Smart Hub](../README.md#deutsch). Der Smart Hub verteilt die Leistung eines USB-C-Netzteils auf vier USB-C-Ports. Jeder Port lässt sich aus Home Assistant ein- und ausschalten, und Spannung, Strom und Leistung werden je Port gemessen. Zusätzlich arbeiten die vier Ports als USB-3.2-Gen-1-Hub für einen Computer. Die Firmware basiert auf ESPHome. Die Platine arbeitet ohne Computer, aber nicht ohne das Netzteil.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Bekannte offene Punkte stehen im Abschnitt „Offene Punkte“.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">25.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/Smart-Hub_V1.0.0_3d.png" alt="3D-Ansicht des Smart Hub V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_3d_top.png" width="100%" alt="Oberseite des Smart Hub V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des Smart Hub V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine Smart Hub V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/Smart-Hub_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine Smart Hub V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<img src="enclosure/Smart-Hub_V1.0.0_enclosure_exploded.png" alt="Explosionsansicht des Gehäuses des Smart Hub V1.0.0" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung. Bauteile sind nicht dargestellt.*

*Gehäuse mit Lüfter und Platine, Explosionsansicht. Gerendert aus den STL-Dateien; Platine, Bauteile und Lüfter sind als einfache Körper dargestellt.*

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
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die Pinbelegung der Bausteine ist gegen die Datenblätter verglichen. Für den Transistor des Lüfters und die Taster lag kein Datenblatt vor. Widerstände und Kondensatoren sind nicht einzeln geprüft.</sub><br>
<sub>*2 Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Alle Meldungen sind ausgewertet. Die Pads der Datenschalter U14, U102, U202, U302 und U402 liegen wegen des kleinen Rasters der Bauform 0,13 mm auseinander; JLCPCB nennt 0,15 mm. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes.</sub><br>
<sub>*3 Mit einem vereinfachten Modell gerechnet, nicht gemessen: 2,3 A an allen vier Ports mit Lüfter bis 45 °C Lufttemperatur im Gehäuse, Reserve etwa 9 K bis zur Entwurfsgrenze (15 K unter dem Höchstwert jedes Bauteils). Der Wärmeübergang mit Lüfter ist angenommen und nur grob nachgerechnet. Höhere Ströme sind nicht nachgewiesen.</sub><br>
<sub>*4 Am 3D-Modell geprüft: keine Durchdringung zwischen Gehäuse und Bauteilen. Die Bauteilkörper stammen aus den Plandaten, nicht aus dem 3D-Export der fertigen Platine.</sub><br>
<sub>*5 Gebaut und am Rechner simuliert, nicht auf Hardware geprüft.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| Eingang PD IN | USB-C mit USB Power Delivery, fordert 20 V an; zulässig ab 9 V, mit weniger Leistung an den Ports; höchstens 5 A |
| Netzteil | 20 V und mindestens 3,25 A (65 W); etwa 53 W am Eingang bei viermal 2,3 A (gerechnet) |
| Port 1 bis 4 | USB-C, 5 V; 2,3 A von der Firmware freigegeben, höchstens 0,9 A ohne Lüfter |
| USB-Daten | USB 3.2 Gen 1 (5 Gbit/s) und USB 2.0, Entwurfsziel, nicht gemessen |
| Wandler | vier SY8368A (5,1 V), einer für jeden Port; der Wandler von Port 2 versorgt auch den Datenhub |
| Eingangsschalter | vier TPS259474L, einer für jeden Wandler: Sanftanlauf, Kurzschluss- und Überspannungsabschaltung |
| ESD-Schutz | TPD4E05U06 an HOST, PROG und den Ports 1 bis 4, SMF5.0A an den Portspannungen; an PD IN zwei PESD24VS1UL für CC1 und CC2, zwei PESD5V0U1BL für D+ und D− und eine SMBJ22A für die Versorgungsspannung. Ein Prüfpegel ist nicht nachgewiesen |
| Portschalter | vier TPS25810: Erkennung des Geräts, Stromankündigung, Strombegrenzer |
| Datenhub | CH634X, mit FUSB340 für beide Lagen des Steckers; eigene Versorgung mit 4,4 V (TLV76701) |
| Messung | zwei INA3221 an den Ports, ein INA226 am Eingang |
| ESP-Modul | ESP32-C6-MINI-1-N4 (4 MB Flash), aufgelötet |
| Leiterplatte | 100 × 100 mm, 1,6 mm dick, 4 Kupferlagen mit kontrollierter Impedanz, alle Bauteile auf der Oberseite |
| Anzahl der Bauteile | 371 mit Datenhub, davon 370 oberflächenmontiert; 302 in der Variante nur für Strom; dazu 17 Prüfflächen. 16 Positionen bleiben in der Variante mit Datenhub leer, siehe „Leere Positionen (DNP)“ |
| Lüfter | 60 × 60 × 15 mm, 5 V, drei Leitungen (Masse, +5 V, Drehzahlsignal); ausgelegt mit den Daten des Noctua NF-A6x15 5V |
| Gehäuse | 111,6 × 105,6 × 38,6 mm, 3D-Druck, ohne Füße |

## Strom und Temperatur

Strom je Port: Die Firmware gibt 2,3 A an allen vier Ports gleichzeitig im Mittel über 10 s frei, mit Lüfter und bis 45 °C Lufttemperatur im Gehäuse. **Dieser Wert ist gerechnet, nicht gemessen.** Voraussetzung ist, dass Lüfter und Gehäuse die gerechnete Luftströmung erreichen (etwa 27 W/m²K); bei schlechterer Kühlung oder zu hoch messenden Temperatursensoren drosselt die Firmware die Ports früher auf 1,5 A. Höhere Ströme sind nicht freigegeben. Ohne laufenden Lüfter kündigen die Ports den USB-Standardstrom an (höchstens 0,9 A), und alle Ports zusammen dürfen 2,2 A ziehen.

| Zustand | Strom je Port |
|---|---|
| Von der Firmware freigegeben, bis die Temperaturen gemessen sind | 2,3 A |
| Lüfter steht, bis 45 °C Luft im Gehäuse, von der Firmware zugelassen als Mittelwert der vier Ports | 0,55 A |

Das Wärmemodell nimmt auf jeder Seite der Platine einen Wärmeübergang von 30 W/m²K an; für 2,3 A sind etwa 18 W/m²K nötig. Für das Gehäuse mit Lüfter ergab eine grobe Rechnung 27 bis 32 W/m²K. Das Modell ist nicht mit einer echten Platine verglichen.

Bleibt der Lüfter bei Volllast stehen, sind die gerechneten Temperaturgrenzen nach etwa 10 bis 15 s erreicht. Die Firmware erkennt den Ausfall am Drehzahlsignal und drosselt die Ports. In der Simulation lag jeder Port spätestens 6 s nach dem Ausfall unter 1 A. Einen Lüfter, der schon beim Einschalten steht, findet eine Prüfung nach jedem Start; bis sie bestanden ist, kündigt kein Port mehr als den USB-Standardstrom an. Ein einmal gefundener Lüfter bleibt gespeichert; fehlt er später, nennt die Meldung einen ausgefallenen Lüfter. **Dieser Schutz wirkt nur, solange die Firmware läuft.** Ohne Firmware, zum Beispiel im Download-Modus, lässt ein Pull-up-Widerstand den Lüfter laufen, seine Drehzahl wird aber nicht überwacht.

<details>
<summary><b>Strom und Temperatur: Anmerkungen</b></summary>

Bleibt der Lüfter bei Volllast stehen, sind die gerechneten Temperaturgrenzen nach etwa 10 bis 15 s erreicht. Die Firmware erkennt den Ausfall am Drehzahlsignal und drosselt die Ports. In der Simulation lag jeder Port spätestens 6 s nach dem Ausfall unter 1 A. Einen Lüfter, der schon beim Einschalten steht, findet eine Prüfung nach jedem Start; bis sie bestanden ist, kündigt kein Port mehr als den USB-Standardstrom an. Ein einmal gefundener Lüfter bleibt gespeichert; fehlt er später, nennt die Meldung einen ausgefallenen Lüfter. **Dieser Schutz wirkt nur, solange die Firmware läuft.** Ohne Firmware, zum Beispiel im Download-Modus, lässt ein Pull-up-Widerstand den Lüfter laufen, seine Drehzahl wird aber nicht überwacht. In der Hardware bleibt dann nur die Temperaturabschaltung der Wandler bei etwa 100 °C.

</details>

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C-Buchse | PD IN, Netzteil |
| J2 | USB-C-Buchse | HOST, Computer (nur Daten) |
| J3 | USB-C-Buchse | PROG, Installation der Firmware |
| J4 | Stiftleiste mit 3 Stiften, Raster 2,54 mm | FAN: Masse (geschaltet), +5 V, Drehzahlsignal |
| J101, J201, J301, J401 | USB-C-Buchsen | Port 1 bis 4, von links nach rechts |
| LED1 bis LED4 | LED | Status, jeweils rechts neben dem Port |
| SW1 | Taste | BOOT: kurz = LEDs ein oder aus, 3 s = alle Ports aus; beim Start: Download-Modus |
| SW2 | Taste | RESET |
| TP1 bis TP6, TP8 bis TP14, TP703, TP714, TP803, TP814 | Prüfflächen | Spannungen und Signale, siehe Schaltplan |

## Einzelheiten

<a name="vorbereitete-kühlflächen" id="vorbereitete-kühlflächen"></a>

<details>
<summary><b>Vorbereitete Kühlflächen</b></summary>

Auf der Unterseite der Platine sind neun Flächen für Kühlkörper vorbereitet. **Diese Flächen ändern den freigegebenen Strom nicht: Die Firmware bleibt mit und ohne Kühlkörper bei 2,3 A je Port.** Nach der Rechnung erlauben Kühlkörper keinen sicher höheren Strom, weil die begrenzenden Bauteile (LEDs, Quarz, ESP-Modul, USB-Umschalter) nicht unter den Kühlkörpern liegen. Ein höherer Strom setzt eine Temperaturmessung an der gebauten Platine und eine eigene Freigabe voraus.

| Angabe | Wert |
|---|---|
| Flächen | neun Rahmen mit der Beschriftung `HEATSINK`: unter den vier Wandlern, den vier Portschaltern und dem Datenhub |
| Rahmen | 15 × 15 mm; darin liegen nur Kupfer unter Lötstopplack und abgedeckte Vias, keine Lötstellen, Stifte oder Prüfflächen |
| Kühlkörper | 14 × 14 × 10 mm, zum Beispiel XSD1690-058 (LCSC C286230) |
| Befestigung | doppelseitiges Wärmeleitklebeband **mit isolierendem Träger (Polyimidfolie oder Glasgewebe)**, 14 × 14 mm, mit einer im Datenblatt angegebenen Durchschlagspannung von mindestens 1 kV |
| Gehäuse | der Boden `smart_hub_base_deep.stl` (8 mm tiefer) und vier Schrauben M3 × 25 statt M3 × 16 |

**Isolation:** Unter demselben Kühlkörper liegt Kupfer mit 20 V, 5 V und Masse nebeneinander. Lötstopplack, abgedeckte Vias und die Beschichtung des Kühlkörpers reichen als Isolation nicht aus. Bänder ohne Träger, Grafit- oder Aluminiumbänder und Wärmeleitpaste dürfen nicht verwendet werden. Das Band muss die ganze Fläche des Kühlkörpers abdecken.

</details>

<a name="schutzfunktionen" id="schutzfunktionen"></a>

<details>
<summary><b>Schutzfunktionen</b></summary>

| Ereignis | Reaktion (Entwurfswerte, nicht gemessen) |
|---|---|
| Überstrom an einem Port | der TPS25810 begrenzt auf 3,16 bis 3,64 A, bei kleinerer Ankündigung auf etwa 1,7 A; die Firmware schaltet den Port nach 0,1 bis 0,2 s ab |
| Ausfall eines Wandlers mit Überspannung | der Eingangsschalter trennt diesen Wandler bei 5,40 bis 5,60 V auf seiner 5-V-Schiene, unabhängig von der Firmware. Die Spannung am Port steigt dabei auf 5,9 bis 6,4 V (gerechnet), mit ungünstigen Toleranzen auf 6,6 bis rund 7 V. Die Portschalter TPS25810 sind bis 7 V spezifiziert, im ungünstigsten Fall bleibt also keine Reserve. Ohne angeschlossene Last sinkt diese Spannung nur langsam. Der Datenhub wird über einen eigenen Regler mit 4,30 bis 4,54 V versorgt (gerechnet) und sieht diese Spitze nicht |
| Ausfall des 3,3-V-Wandlers | ein elektronischer Schalter trennt die Logikversorgung bei 3,60 bis 3,77 V (gerechnet), unabhängig von der Firmware. Der ESP32-C6 kann bei diesem Fehler beschädigt werden; die 5 V an den Ports hängen nicht an dieser Versorgung |
| Kurzschluss am Eingang eines Wandlers | der Eingangsschalter trennt bei 5,3 bis 6,5 A |
| Ausfall des Lüfters oder kein Lüfter | alle Ports durch die Firmware auf den USB-Standardstrom gedrosselt; über 2,2 A für alle Ports zusammen wird der Port mit dem letzten Rang abgeschaltet; Alarm in Home Assistant, die LEDs blinken rot |
| Übertemperatur | die Firmware drosselt in zwei Stufen (1,5 A, 0,9 A) und schaltet dann ab; die Hardware schaltet jeden Wandler bei etwa 100 °C ab |
| Netzteil zu schwach | die Firmware kündigt weniger Strom an oder schaltet Ports mit niedrigem Rang ab |
| Neustart des ESP32 durch die Firmware | die Ports behalten ihren Zustand; nach einem unerwarteten Neustart kündigen sie 30 s lang nur den USB-Standardstrom an |
| Taste RESET | alle Ports sind einige Sekunden aus |
| Unterbrechung eines Temperatursensors | die Firmware liest die Sensoren aller vier Wandler und den Sensor neben dem Datenhub und schaltet alles ab. Die Hardware-Abschaltung des betroffenen Wandlers wirkt in diesem Fall nicht |

</details>

<a name="hinweise-zum-betrieb" id="hinweise-zum-betrieb"></a>

<details>
<summary><b>Hinweise zum Betrieb</b></summary>

- **Netzteil:** Die Buchse PD IN braucht ein Netzteil mit USB Power Delivery. Ohne dieses bleiben die Ports aus, auch wenn ein Computer an HOST angeschlossen ist.
- **HOST** ist nur für Daten. Der Hub entnimmt dem Computer keine Leistung.
- **Port aus:** Die USB-2.0-Leitungen werden nicht geschaltet. Ein Gerät mit eigener Stromversorgung kann deshalb über USB 2.0 verbunden bleiben.
- **Daten an Port 2:** Der Datenhub wird vom Wandler von Port 2 versorgt. Fällt dieser Wandler aus, endet die Datenverbindung aller Ports.
- **Lüfter:** Der Wandler von Port 1 versorgt den Lüfter. Schaltet dieser Wandler ab, zum Beispiel durch seine Hardware-Abschaltung bei etwa 100 °C, steht auch der Lüfter. Die Firmware erkennt das am Drehzahlsignal. Der Lüfter bläst vom Deckel auf die Platine. Das Gehäuse braucht Füße von mindestens 5 mm Höhe, weil ein Teil der Luft durch den Boden austritt.
- **PROG** ist nur für die Installation der Firmware. Der ESP32 läuft auch aus dieser Buchse, die Ports bleiben dabei aus.

</details>

<a name="pin-belegung-esp32-c6" id="pin-belegung-esp32-c6"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C6)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0, 1, 2 | Temperatursensoren Wandler A, Wandler B, Datenhub | ADC-Eingänge |
| 3 | Spannung an HOST | ADC-Eingang, Spannungsteiler |
| 4, 5 | Temperatursensoren Wandler C, Wandler D | ADC-Eingänge |
| 6, 7 | SMBus Daten, Takt | Datenhub |
| 8 | Datenleitung der LEDs | Strapping-Pin, Pull-up 10 kΩ |
| 9 | Taste BOOT | Strapping-Pin, Pull-up 10 kΩ |
| 12, 13 | USB D−, D+ | Buchse PROG |
| 14 | Eingangsschalter aus | High = alle vier Wandler ohne Eingangsspannung |
| 15 | Interrupt der Port-Erweiterungen | von der Firmware nicht verwendet |
| 16 | UART TX | Prüffläche |
| 17 | Drehzahlsignal des Lüfters | Eingang, Serienwiderstand 47 kΩ |
| 18, 19 | I²C Daten, Takt | Adressen 0x20, 0x21, 0x22 oder 0x23, 0x40, 0x41, 0x44 |
| 20, 21 | Wandler A und D, Wandler B und C in Ordnung | Eingänge |
| 22 | Reset des Datenhubs | Open Drain, Low = Reset |
| 23 | Lüfter ein oder aus | High = ein; ein Pull-up-Widerstand lässt den Lüfter laufen, solange die Firmware nicht läuft |

Die Wandler C, B, A und D versorgen in dieser Reihenfolge die Ports 1, 2, 3 und 4.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (10)</b></summary>

Folgende Punkte sind offen:

- Der Entwurf ist im Platinenprogramm vollständig gezeichnet. Es fehlt noch die Produktionsprüfung der Bestückung (SMT DFM).
- Kein Wert auf dieser Seite ist gemessen. Das Wärmemodell ist nicht mit einer echten Platine verglichen, und seine Reserve bei den freigegebenen 2,3 A beträgt mit der angenommenen Luftströmung etwa 9 K bis zur Entwurfsgrenze (15 K unter dem Höchstwert jedes Bauteils). Mehr als 2,3 A je Port sind nicht nachgewiesen und nicht freigegeben.
- Die Dämpfung der USB-3-Leitungen ist nur geschätzt, nicht simuliert. Die längsten Leitungen (Port 4) sind 97 bis 104 mm lang; die geschätzte Reserve ist klein. Zwischen den Buchsen und den Umschaltern FUSB340 liegen die beiden Leitungen jedes Paars weiter auseinander als im übrigen Layout (0,3 bis 1,0 mm auf 10 bis 16,5 mm). Dort ist die Impedanz auf 100 bis 105 Ohm statt 90 Ohm geschätzt, und die Impedanzkontrolle des Herstellers erfasst diese Abschnitte nicht. Die USB-3-Verbindung ist an jedem Port in beiden Lagen des Steckers zu prüfen.
- In den Fertigungsdaten liegt der Abstand zwischen Kupfer verschiedener Netze an 131 Stellen (alle vier Lagen) zwischen 0,100 und 0,13 mm. Diese Stellen sind herstellbar, liegen aber unter dem Vorzugswert. An 9 Lagenwechseln der USB-3-Leitungen ist die nächste Masseverbindung mehr als 1,5 mm entfernt.
- Der Eingangsschalter TPS259474LRPWR war im Dezember bei JLCPCB nicht am Lager (Bestand 0). Der Bestand ist vor einer Bestellung zu prüfen. Der Typ TPS259474ARPWR hat dasselbe Gehäuse; nach einem Fehler schaltet er selbst wieder ein, statt aus zu bleiben.
- Der Selbsttest der Firmware kann die Eingangsschalter der Wandler C und A nicht prüfen.
- Fällt eines der Schutzteile selbst ohne sichtbare Wirkung aus (zum Beispiel ein offener Widerstand an der Überspannungserkennung eines Eingangsschalters), erkennt die Platine das nicht. Bei einem zweiten Fehler fehlt dann der Schutz.
- Versorgt nur die Buchse PROG die Platine, startet der ESP32-C6 ab etwa 4,6 V an dieser Buchse (gerechnet); ein langes, dünnes Kabel an einem schwachen USB-Anschluss kann zu wenig sein.
- Die Logikversorgung beträgt 3,20 bis 3,42 V (gerechnet). Die Status-LEDs sind ab 3,3 V angegeben; Farbe und Helligkeit sind an der gebauten Platine zu prüfen.
- Das Gehäuse hat den Status Entwurf und ist nur am 3D-Modell geprüft. Darin ist keine Temperatur gemessen.

</details>

<a name="leere-positionen-dnp" id="leere-positionen-dnp"></a>

<details>
<summary><b>Leere Positionen (DNP)</b></summary>

Schaltplan und Bestückungsplan zeigen alle Positionen der Platine. 16 davon bleiben in der Variante mit Datenhub leer (DNP, nicht bestücken): C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510.

**Mit Datenhub dürfen R510 sowie R110, R210, R310 und R410 nie bestückt werden.** R510 (0 Ω) würde die 3,3-V-Versorgung des Datenhubs gegen Masse kurzschließen. R110, R210, R310 und R410 (0 Ω) würden D+ mit D− eines Ports verbinden.

Die Bauteile der Variante nur für Strom, ohne Datenhub, stehen auf der [Seite der Fertigungsdaten](manufacturing/README.md#deutsch).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, eigene Komponente und fertiges Firmware-Image |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien des 3D-gedruckten Gehäuses |
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([PDF](schematic/Smart-Hub_V1.0.0_schematic_sheets_A4.pdf)) und die Übersicht in A3 (sieben Blätter, je ein Bereich der Platine) mit den Teilen in der Anordnung der Platine ([PDF](schematic/Smart-Hub_V1.0.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Gerber-Archiv, Stückliste und Bestückungsliste für JLCPCB und für andere Fertiger, siehe [README](manufacturing/README.md#deutsch). Bestückungsplan: [PDF](manufacturing/Assembly_Smart-Hub_V1.0.0_top.pdf) |

<a href="enclosure/README.md#deutsch"><img src="enclosure/Smart-Hub_V1.0.0_enclosure_assembled.png" alt="3D-Ansicht: Smart Hub V1.0.0 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
