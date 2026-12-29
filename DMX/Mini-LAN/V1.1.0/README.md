<img src="../../../images/banner/dmx-mini-lan.jpg" width="100%" alt="DMX Mini LAN V1.1.0">

<a name="dmx-mini-lan-v11" id="dmx-mini-lan-v11"></a>

# DMX Mini LAN V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.1.0 is a revision of the [DMX Mini LAN](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions and the same pin assignment. Date of the revision: 2026-12-18. The board connects one galvanically isolated DMX512 port (XLR3 and XLR5 in parallel) with a LAN (W5500). It is supplied through Power over Ethernet or through USB-C. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">2026‑12‑18</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-LAN_V1.1.0_3d.png" alt="3D view of the DMX Mini LAN V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_3d_top.png" width="100%" alt="Top side of the DMX Mini LAN V1.1.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Mini LAN V1.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_top.png" width="100%" alt="Top side of the bare board DMX Mini LAN V1.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Mini LAN V1.1.0, seen from below, rendered from the Gerber files"></td>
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
| Design rules (DRC) | ❌ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ❌ | Firmware test | ❌ |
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

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM), soldered |
| PCB | 86.5 × 64.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; 1 oz inner layers required, JLC stackup JLC041611-7628), all parts on the top side, 4 mounting holes M3 |
| Number of parts | 134 parts and 12 test points (146 positions). 129 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 5 through-hole parts are soldered by hand: J2, J3, J4, JP1 and U12. |
| Power supply | 5 V through USB-C or through PoE (RJ45 socket) |
| PoE | module DP9900MTB-5V1.8A (SDAPO; IEEE 802.3af, output 5 V), protection diode SMBJ58CA |
| LAN | W5500 on its own SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C with integrated transformer |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, protection diodes PSM712 |
| Sockets for DMX | XLR3 NC3FAH1 (J2) and XLR5 NC5FAH (J3), both female, connected in parallel |
| Termination | 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J2 | XLR3, female | DMX (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J3 | XLR5, female | DMX, in parallel with J2 (pins 1 to 3 as J2, pins 4 and 5 not connected) |
| J4 | RJ45 | LAN and PoE; the two LEDs of the socket show link and activity |
| JP1 | pin header, 2 pins | Termination 120 ohm (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO0) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| TP1 to TP12 | test points | Measuring points for supplies and signals: 3V3, ESP32-S3 EN, BOOT, TXD0, GND, 5 V, PoE 5 V, RXD0, DMX A, DMX B, isolated GND, isolated 5 V |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors, ferrite beads, the crystal and the test points are not printed.

<details>
<summary><b>Connectors and controls: Notes</b></summary>

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors, ferrite beads, the crystal and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Mini-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-LAN_V1.1.0_top.pdf).

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source. Each fuse limits the current to about 2 A (resistors R6 and R15 with 1.65 kohm).
- PoE has priority: as soon as the PoE branch is active, the USB branch is switched off. No firmware is needed for this.
- If PoE fails while USB-C stays connected, the USB branch is designed to switch on again by itself, without a restart of the board (calculated, see the changes). This must be measured on the first build: USB power supply of 5.1 to 5.25 V and PoE connected at the same time, PoE cable removed; the ESP32-S3 must not restart.
- In PoE operation a base load of about 100 mA (0.5 W) keeps the PoE module above its minimum load. This load warms the enclosure as long as PoE supplies the board.
- The USB-C input has a protection diode SMAJ15CA and an ESD protection device SRV05-4 at the data lines. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The firmware cannot detect which source supplies the board.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO21. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the two XLR sockets. Each socket has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band in the copper layers. The DC/DC converter and the ISO3088 cross it.
- The mounting hole H3 at the left edge above the XLR5 socket J3 is connected to the isolated ground of the DMX side (GND_ISO). The other three mounting holes are connected to GND. The holes are plated. The screws must therefore not all be connected to one common metal part (for example a metal enclosure or a metal mounting plate); otherwise the isolation is bridged.
- **Do not fit a screw in the lower right ear of the XLR socket next to the LAN socket, and do not use a metal front panel: either can connect the LAN shield to the isolated DMX ground.** The printed enclosure of this project is made of plastic and leaves this ear free.
- **Known limit of the design:** in a permanent short circuit between A and B while the board is sending, the ISO3088 limits the current and switches off thermally. In the worst case the series resistors of 4.7 ohm (rated 0.33 W) carry about 0.19 W, which is 57 % of their rated power (calculated). This is to be measured on the first sample.
- Only one DMX controller may send on a DMX line. The termination is set only at the last device of a line.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 1 | DMX RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO3088 pin D) | |
| 9 | W5500 reset | pull-up 10 kohm |
| 10 | W5500 chip select | pull-up 10 kohm |
| 11 | W5500 MOSI | 33 ohm in series |
| 12 | W5500 SCK | 33 ohm in series |
| 13 | W5500 MISO | 33 ohm in series |
| 14 | W5500 interrupt | pull-up 10 kohm |
| 16 | Status LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX direction (DE and /RE) | pull-down 10 kohm; low = receive, high = send |
| 38 | LEDs of the RJ45 socket | anodes of both LEDs |
| 43, 44 | UART0 TXD0, RXD0 | test points, not used by the firmware |
| 47 | DMX LED CH1 | |

All other GPIOs are not connected.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO35, GPIO36 and GPIO37 are free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8.
- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the board is switched on. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to the test point of GPIO43 (TXD0, 115200 baud).
- **LAN LEDs:** GPIO38 must not stay low, because the LEDs of the RJ45 socket would then receive a reverse voltage. The brightness of these LEDs is limited to 5 % or more.
- **Wi-Fi:** the transmit power is set with the substitution `wlan_leistung` (default 20 dB, as before). Lowering it is intended only after a measurement. Wi-Fi channels 1, 6 and 11 are recommended; on a board with LAN, harmonics of the 25 MHz clock of the Ethernet controller fall on channels 3 and 13.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (1)</b></summary>

- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).

</details>

<a name="changes-from-v10" id="changes-from-v10"></a><a name="changes-from-v100" id="changes-from-v100"></a>

<details>
<summary><b>Changes from V1.0.0</b></summary>

- If PoE fails while USB-C stays connected, the board is now designed to continue from USB-C without a restart (calculated, not measured). In V1.0.0 the board stayed off when the USB power supply delivered more than about 5.1 V. <sub><sup>*1</sup></sub>
- Filter for the isolated supply of the DMX side: an inductor and a capacitor in the 5 V line before the DC/DC converter, and a capacitor across the isolation barrier. They reduce the interference that the converter conducts into the 5 V supply and the coupling across the barrier. To make room, the input capacitor and a decoupling capacitor of the interface transceiver are moved. <sub><sup>*2</sup></sub>
- Larger capacitors at the outputs of both electronic fuses (2.2 µF instead of 100 nF). <sub><sup>*3</sup></sub>
- Higher base load of the PoE module (about 100 mA instead of about 33 mA), as the module requires. As long as PoE supplies the board, the base load adds about 0.5 W of heat in the enclosure. <sub><sup>*4</sup></sub>
- Timing capacitor of the PoE fuse moved out of the keep-out zone of the PoE module; an additional 100 nF capacitor at the input of this fuse. <sub><sup>*5</sup></sub>
- Ferrite bead in the supply of the Ethernet controller replaced by a listed type with similar data. <sub><sup>*6</sup></sub>
- Series resistors in the DMX lines 4.7 ohm instead of 10 ohm. In a permanent short circuit of the bus, the resistors were loaded above their rated power; now they stay below it. The voltage at the bus also rises slightly. <sub><sup>*7</sup></sub>
- Larger free area at the feed side of the antenna of the ESP32-S3 module: 5.6 mm instead of 3.7 mm, free of copper, parts and holes on all layers. The resistor R11 is moved for this. The electrolytic capacitor C8 limits the area; 15 mm would need a different capacitor and a new layout.
- Ground vias along the top edge and the right edge of the board: five new vias; three vias at the former edge of the antenna area are removed. <sub><sup>*8</sup></sub>
- The rear mounting slots of the USB-C socket are 1.40 mm instead of 1.20 mm long. <sub><sup>*9</sup></sub>
- Firmware: the transmit power of Wi-Fi can be set with the substitution `wlan_leistung`. The default is the same as before (20 dB, no reduction). A lower value is intended only after a measurement at the place of installation. Wi-Fi stays active next to Ethernet, as in V1.0.0.
- The title on the board reads V1.1.

<sub>*1 Added branch at the voltage divider of the USB fuse: a transistor (MMBT3904W) with resistors 604 kΩ, 1 MΩ and 560 kΩ and a capacitor 10 nF; the resistor R5 changes from 118 kΩ to 127 kΩ. Calculated, not measured: while PoE supplies the board, the transistor adds a resistor in parallel to R5. When PoE fails, the voltage at the overvoltage input of the USB fuse falls to about 1.0 V, below the restart threshold of the fuse (1.076 to 1.116 V), and the fuse restarts quickly without its slow start ramp. After about 2 ms the transistor switches off again; the overvoltage protection at the USB input stays active (switch-off at 5.69 V typical). An alternative with a different divider is not possible, because it would raise the switch-off voltage above the limit of the 3.3 V converter (6.0 V). Switching through the enable input would restart the board.</sub><br>
<sub>*2 Inductor 6.8 µH (TDK VLS252012HBX-6R8M-1), capacitor 10 µF at the converter input, and a ceramic capacitor 270 pF / 2 kV (class C0G, size 1812, Yageo CC1812JKNPODBN271) between the ground of the logic side and the isolated ground. The converter manufacturer shows this circuit in its data sheet. The capacitor is the only part besides the transceiver and the converter that crosses the free band of 3.0 mm; its pads are 3.2 mm apart. It is a 2 kV ceramic capacitor and not a safety-certified type; its rated voltage is above the isolation test voltage of the converter (1500 V DC). If the part is not in stock at the time of the order, a capacitor 1 nF / 2 kV (FH 1808B102K202NT) fits the same land pattern.</sub><br>
<sub>*3 Murata GRM188Z71E225KE43D, 2.2 µF, 25 V, X7R. Calculated: at 5.5 V, with tolerance and temperature range, at least 1.2 µF remain. The manufacturer of the electronic fuse requires at least 1 µF close to the output.</sub><br>
<sub>*4 Resistors R10 and R11 change from 300 ohm (1206, 0.25 W) to 100 ohm (1206, 0.75 W, Vishay CRCW1206100RFKEAHP). Together they draw about 100 mA at 5.0 V (0.5 W). The PoE module requires a minimum load of 100 mA.</sub><br>
<sub>*5 The timing capacitor C10 of the PoE fuse is moved out of the keep-out zone of the PoE module (distance to the module according to its data sheet). The new capacitor C49 (100 nF) sits directly at the input pin of this fuse; the manufacturer asks for at least 0.1 µF there.</sub><br>
<sub>*6 Ferrite bead FB1 in the supply of the Ethernet controller: Sunlord GZ2012D121TF (120 ohm at 100 MHz, 800 mA) instead of GZ2012D101TF, which is no longer listed.</sub><br>
<sub>*7 Vishay CRCW06034R70FKEAHP, 0603, 0.333 W. Calculated: an ISO3088 limits a bus short circuit to 200 mA at most; 0.2 A² × 4.7 ohm = 0.19 W, which is 57 % of the rated power (with 10 ohm: 0.40 W). The voltage at the bus is limited by the protection diodes at the sockets, independent of these resistors; the current into the transceiver doubles for a short pulse. Level at the bus with two terminations of 120 ohm (about 60 ohm): 1.73 V with 4.7 ohm, 1.50 V with 10 ohm (minimum differential output voltage of the transceiver 2.0 V). An ESD test on the first sample is recommended.</sub><br>
<sub>*8 Two vias at the top edge and three at the right edge. Three ground vias at the former edge of the antenna area are removed, because the free area is larger now. The gaps at the bottom edge (RJ45 socket and the primary side of the PoE module, which has no ground) and at the antenna remain.</sub><br>
<sub>*9 The land pattern of the manufacturer (HX TYPE-C 16P) shows a rear slot of 0.60 × 1.40 mm; the footprint had 0.60 × 1.20 mm. The pad is 1.80 mm wide.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Mini-LAN_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-LAN_V1.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Mini-LAN_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-LAN_V1.1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Mini-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-LAN_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration, configuration for the first setup without key and ready-made firmware images (`factory` for the first installation through USB, `ota` for updates), licence files |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-mini-lan-v11-1" id="dmx-mini-lan-v11-1"></a>

# DMX Mini LAN V1.1.0

Die V1.1.0 ist eine Fassung des [DMX Mini LAN](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen und dieselbe Pin-Belegung. Datum der Fassung: 2026-12-18. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss (XLR3 und XLR5 parallel) mit einem LAN (W5500). Sie wird über Power over Ethernet oder über USB-C versorgt. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">18.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-LAN_V1.1.0_3d.png" alt="3D-Ansicht des DMX Mini LAN V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_3d_top.png" width="100%" alt="Oberseite des DMX Mini LAN V1.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Mini LAN V1.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Mini LAN V1.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Mini-LAN_V1.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Mini LAN V1.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Entwurfsregeln (DRC) | ❌ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ❌ | Firmwaretest | ❌ |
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

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM), aufgelötet |
| Leiterplatte | 86,5 × 64,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen 1 oz erforderlich, JLC-Lagenaufbau JLC041611-7628), alle Bauteile auf der Oberseite, 4 Befestigungslöcher M3 |
| Anzahl der Bauteile | 134 Bauteile und 12 Testpunkte (146 Positionen). 129 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 5 bedrahtete Bauteile werden von Hand gelötet: J2, J3, J4, JP1 und U12. |
| Stromversorgung | 5 V über USB-C oder über PoE (RJ45-Buchse) |
| PoE | Modul DP9900MTB-5V1.8A (SDAPO; IEEE 802.3af, Ausgang 5 V), Schutzdiode SMBJ58CA |
| LAN | W5500 an einem eigenen SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C mit eingebautem Übertrager |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm und Schutzdioden PSM712 |
| Buchsen für DMX | XLR3 NC3FAH1 (J2) und XLR5 NC5FAH (J3), beide weiblich, parallel geschaltet |
| Abschluss | 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J2 | XLR3, weiblich | DMX (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J3 | XLR5, weiblich | DMX, parallel zu J2 (Stifte 1 bis 3 wie J2, Stifte 4 und 5 nicht beschaltet) |
| J4 | RJ45 | LAN und PoE; die beiden LEDs der Buchse zeigen Verbindung und Aktivität |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO0) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| TP1 bis TP12 | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-S3, BOOT, TXD0, GND, 5 V, PoE-5-V, RXD0, DMX A, DMX B, getrenntes GND, getrennte 5 V |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Transistoren, Spulen und Ferrite, des Quarzes und der Testpunkte fehlen auf der Platine.

<details>
<summary><b>Anschlüsse und Bedienelemente: Anmerkungen</b></summary>

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Transistoren, Spulen und Ferrite, des Quarzes und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Mini-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-LAN_V1.1.0_top.pdf).

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Jede Sicherung begrenzt den Strom auf etwa 2 A (Widerstände R6 und R15 mit 1,65 kOhm).
- PoE hat Vorrang: Sobald der PoE-Zweig aktiv ist, wird der USB-Zweig abgeschaltet. Dafür ist keine Firmware nötig.
- Fällt PoE aus, während USB-C angeschlossen bleibt, ist der USB-Zweig darauf ausgelegt, von selbst wieder einzuschalten, ohne Neustart der Platine (gerechnet, siehe die Änderungen). Das ist am ersten Aufbau zu messen: USB-Netzteil mit 5,1 bis 5,25 V und PoE gleichzeitig angeschlossen, PoE-Kabel abgezogen; der ESP32-S3 darf nicht neu starten.
- Im PoE-Betrieb hält eine Grundlast von etwa 100 mA (0,5 W) das PoE-Modul über seiner Mindestlast. Diese Last erwärmt das Gehäuse, solange PoE die Platine versorgt.
- Der USB-C-Eingang hat eine Schutzdiode SMAJ15CA und an den Datenleitungen einen ESD-Schutzbaustein SRV05-4. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Die Firmware kann nicht erkennen, welche Quelle die Platine versorgt.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO21 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zu den beiden XLR-Buchsen. Jede Buchse hat eine Schutzdiode PSM712.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band in den Kupferlagen. Der DC/DC-Wandler und der ISO3088 überbrücken es.
- Das Befestigungsloch H3 am linken Rand oberhalb der XLR5-Buchse J3 ist mit der getrennten Masse der DMX-Seite (GND_ISO) verbunden. Die anderen drei Befestigungslöcher sind mit GND verbunden. Die Bohrungen sind durchkontaktiert. Die Schrauben dürfen deshalb nicht alle mit einem gemeinsamen Metallteil verbunden sein (zum Beispiel einem Metallgehäuse oder einer Montageplatte aus Metall); sonst ist die Trennung überbrückt.
- **In das untere rechte Ohr der XLR-Buchse neben der LAN-Buchse keine Schraube setzen und keine Frontplatte aus Metall verwenden: Beides kann den LAN-Schirm mit der isolierten DMX-Masse verbinden.** Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und lässt dieses Ohr frei.
- **Bekannte Grenze des Entwurfs:** Bei einem Dauerkurzschluss zwischen A und B während des Sendens begrenzt der ISO3088 den Strom und schaltet thermisch ab. Im ungünstigsten Fall führen die Längswiderstände von 4,7 Ohm (0,33 W) etwa 0,19 W, das sind 57 % ihrer Nennleistung (gerechnet). Dies ist am ersten Muster zu messen.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

</details>

<a name="pin-belegung-esp32-s3" id="pin-belegung-esp32-s3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-S3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 1 | DMX RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO3088 Pin D) | |
| 9 | W5500 Reset | Pull-up 10 kOhm |
| 10 | W5500 Chip Select | Pull-up 10 kOhm |
| 11 | W5500 MOSI | 33 Ohm in Reihe |
| 12 | W5500 SCK | 33 Ohm in Reihe |
| 13 | W5500 MISO | 33 Ohm in Reihe |
| 14 | W5500 Interrupt | Pull-up 10 kOhm |
| 16 | Status-LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX-Richtung (DE und /RE) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 38 | LEDs der RJ45-Buchse | Anoden beider LEDs |
| 43, 44 | UART0 TXD0, RXD0 | Testpunkte, von der Firmware nicht verwendet |
| 47 | DMX-LED CH1 | |

Alle anderen GPIOs sind nicht angeschlossen.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO35, GPIO36 und GPIO37 sind nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt.
- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während die Platine eingeschaltet wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf den Testpunkt von GPIO43 (TXD0, 115200 Baud).
- **LAN-LEDs:** GPIO38 darf nicht dauerhaft auf Low liegen, weil die LEDs der RJ45-Buchse sonst eine Sperrspannung erhalten. Die Helligkeit dieser LEDs ist auf 5 % oder mehr begrenzt.
- **WLAN:** Die Sendeleistung wird mit der Substitution `wlan_leistung` eingestellt (Standard 20 dB, wie bisher). Ein Absenken ist nur nach einer Messung vorgesehen. Empfohlen sind die WLAN-Kanäle 1, 6 und 11; bei einer Platine mit LAN fallen Oberwellen des 25-MHz-Takts des Ethernet-Bausteins auf die Kanäle 3 und 13.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (1)</b></summary>

- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).

</details>

<a name="änderungen-gegenüber-der-v10" id="änderungen-gegenüber-der-v10"></a><a name="änderungen-gegenüber-der-v100" id="änderungen-gegenüber-der-v100"></a>

<details>
<summary><b>Änderungen gegenüber der V1.0.0</b></summary>

- Fällt PoE aus, während USB-C angeschlossen bleibt, ist die Platine jetzt darauf ausgelegt, ohne Neustart mit USB-C weiterzulaufen (gerechnet, nicht gemessen). In der V1.0.0 blieb die Platine aus, wenn das USB-Netzteil mehr als etwa 5,1 V lieferte. <sub><sup>*1</sup></sub>
- Filter für die getrennte Versorgung der DMX-Seite: eine Spule und ein Kondensator in der 5-V-Leitung vor dem DC/DC-Wandler und ein Kondensator über die Trennstrecke. Sie verringern die Störungen, die der Wandler in die 5-V-Versorgung leitet, und die Kopplung über die Trennstrecke. Um Platz zu schaffen, sind der Eingangskondensator und ein Stützkondensator des Schnittstellen-Transceivers versetzt. <sub><sup>*2</sup></sub>
- Größere Kondensatoren an den Ausgängen beider elektronischen Sicherungen (2,2 µF statt 100 nF). <sub><sup>*3</sup></sub>
- Höhere Grundlast des PoE-Moduls (etwa 100 mA statt etwa 33 mA), wie das Modul sie verlangt. Solange PoE die Platine versorgt, erzeugt die Grundlast etwa 0,5 W Wärme im Gehäuse. <sub><sup>*4</sup></sub>
- Zeitkondensator der PoE-Sicherung aus der Sperrzone des PoE-Moduls verlegt; zusätzlich ein Kondensator 100 nF am Eingang dieser Sicherung. <sub><sup>*5</sup></sub>
- Ferrit in der Versorgung des Ethernet-Bausteins durch einen gelisteten Typ mit ähnlichen Daten ersetzt. <sub><sup>*6</sup></sub>
- Längswiderstände in den DMX-Leitungen 4,7 Ohm statt 10 Ohm. Bei einem Dauerkurzschluss des Busses wurden die Widerstände über ihrer Nennleistung belastet; jetzt bleiben sie darunter. Die Spannung am Bus steigt außerdem leicht. <sub><sup>*7</sup></sub>
- Größere freie Fläche an der Speiseseite der Antenne des Moduls ESP32-S3: 5,6 mm statt 3,7 mm, auf allen Lagen frei von Kupfer, Bauteilen und Löchern. Dafür ist der Widerstand R11 versetzt. Der Elektrolytkondensator C8 begrenzt die Fläche; für 15 mm wären ein anderer Kondensator und ein neues Layout nötig.
- Masse-Vias an der Oberkante und an der rechten Kante der Platine: fünf neue Vias; drei Vias an der früheren Kante der Antennenfläche entfallen. <sub><sup>*8</sup></sub>
- Die hinteren Befestigungsschlitze der USB-C-Buchse sind 1,40 mm statt 1,20 mm lang. <sub><sup>*9</sup></sub>
- Firmware: Die Sendeleistung des WLAN lässt sich mit der Substitution `wlan_leistung` einstellen. Der Standardwert ist derselbe wie bisher (20 dB, keine Absenkung). Ein niedrigerer Wert ist nur nach einer Messung am Einbauort vorgesehen. Das WLAN bleibt wie in der V1.0.0 neben Ethernet aktiv.
- Der Aufdruck auf der Platine lautet V1.1.

<sub>*1 Zusätzlicher Zweig am Spannungsteiler der USB-Sicherung: ein Transistor (MMBT3904W) mit Widerständen 604 kΩ, 1 MΩ und 560 kΩ und einem Kondensator 10 nF; der Widerstand R5 ändert sich von 118 kΩ auf 127 kΩ. Gerechnet, nicht gemessen: Solange PoE die Platine versorgt, schaltet der Transistor einen Widerstand parallel zu R5. Fällt PoE aus, sinkt die Spannung am Überspannungseingang der USB-Sicherung auf etwa 1,0 V, unter die Wiedereinschaltschwelle der Sicherung (1,076 bis 1,116 V), und die Sicherung schaltet schnell ohne ihre langsame Anlauframpe wieder ein. Nach etwa 2 ms sperrt der Transistor wieder; der Überspannungsschutz am USB-Eingang bleibt wirksam (Abschaltung bei typisch 5,69 V). Ein anderer Teiler ist nicht möglich, weil er die Abschaltspannung über die Grenze des 3,3-V-Wandlers (6,0 V) anheben würde. Ein Umschalten über den Freigabeeingang würde die Platine neu starten.</sub><br>
<sub>*2 Spule 6,8 µH (TDK VLS252012HBX-6R8M-1), Kondensator 10 µF am Wandlereingang und ein Keramikkondensator 270 pF / 2 kV (Klasse C0G, Bauform 1812, Yageo CC1812JKNPODBN271) zwischen der Masse der Logikseite und der getrennten Masse. Der Hersteller des Wandlers zeigt diese Schaltung in seinem Datenblatt. Der Kondensator ist neben dem Transceiver und dem Wandler das einzige Bauteil, das das freie Band von 3,0 mm überbrückt; seine Pads haben 3,2 mm Abstand. Es ist ein Keramikkondensator für 2 kV und kein sicherheitszertifiziertes Bauteil; seine Nennspannung liegt über der Isolationsprüfspannung des Wandlers (1500 V DC). Ist das Teil zum Zeitpunkt der Bestellung nicht lieferbar, passt ein Kondensator 1 nF / 2 kV (FH 1808B102K202NT) auf dasselbe Landmuster.</sub><br>
<sub>*3 Murata GRM188Z71E225KE43D, 2,2 µF, 25 V, X7R. Gerechnet: Bei 5,5 V bleiben mit Toleranz und Temperaturbereich mindestens 1,2 µF wirksam. Der Hersteller der elektronischen Sicherung verlangt mindestens 1 µF nahe am Ausgang.</sub><br>
<sub>*4 Die Widerstände R10 und R11 ändern sich von 300 Ohm (1206, 0,25 W) auf 100 Ohm (1206, 0,75 W, Vishay CRCW1206100RFKEAHP). Zusammen nehmen sie bei 5,0 V etwa 100 mA auf (0,5 W). Das PoE-Modul verlangt eine Mindestlast von 100 mA.</sub><br>
<sub>*5 Der Zeitkondensator C10 der PoE-Sicherung ist aus der Sperrzone des PoE-Moduls verlegt (Abstand zum Modul nach dessen Datenblatt). Der neue Kondensator C49 (100 nF) sitzt unmittelbar am Eingangspin dieser Sicherung; der Hersteller verlangt dort mindestens 0,1 µF.</sub><br>
<sub>*6 Ferrit FB1 in der Versorgung des Ethernet-Bausteins: Sunlord GZ2012D121TF (120 Ohm bei 100 MHz, 800 mA) anstelle des GZ2012D101TF, der nicht mehr gelistet ist.</sub><br>
<sub>*7 Vishay CRCW06034R70FKEAHP, 0603, 0,333 W. Gerechnet: Ein ISO3088 begrenzt einen Buskurzschluss auf höchstens 200 mA; 0,2 A² × 4,7 Ohm = 0,19 W, das sind 57 % der Nennleistung (mit 10 Ohm: 0,40 W). Die Spannung am Bus begrenzen die Schutzdioden an den Buchsen, unabhängig von diesen Widerständen; der Strom in den Transceiver verdoppelt sich für einen kurzen Impuls. Pegel am Bus mit zwei Abschlüssen von 120 Ohm (etwa 60 Ohm): 1,73 V mit 4,7 Ohm, 1,50 V mit 10 Ohm (kleinste Differenz-Ausgangsspannung des Transceivers 2,0 V). Ein ESD-Test am ersten Muster wird empfohlen.</sub><br>
<sub>*8 Zwei Vias an der Oberkante und drei an der rechten Kante. Drei Masse-Vias an der früheren Kante der Antennenfläche entfallen, weil die freie Fläche jetzt größer ist. Die Lücken an der Unterkante (RJ45-Buchse und Primärseite des PoE-Moduls, die keine Masse hat) und an der Antenne bleiben.</sub><br>
<sub>*9 Das Landmuster des Herstellers (HX TYPE-C 16P) zeigt einen hinteren Schlitz von 0,60 × 1,40 mm; der Footprint hatte 0,60 × 1,20 mm. Das Pad ist 1,80 mm breit.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Mini-LAN_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-LAN_V1.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Mini-LAN_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-LAN_V1.1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Mini-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-LAN_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, Konfiguration für die erste Einrichtung ohne Schlüssel und fertige Firmware-Abbilder (`factory` für die erste Installation über USB, `ota` für Updates), Lizenzdateien |

</details>
