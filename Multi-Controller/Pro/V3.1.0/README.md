<img src="../../../images/banner/ir-rf-controller-pro.jpg" width="100%" alt="IR-RF-Controller Pro V3.1.0">

<a name="ir-rf-controller-pro-v31" id="ir-rf-controller-pro-v31"></a>

# IR-RF-Controller Pro V3.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

Pro V3.1.0 is a revision of the [IR-RF-Controller Pro](../README.md). It has the same functions as [V2.8.0](../../../IR-RF-Controller/Dev/V2.8.0/README.md). Instead of the plug-in DevKit it carries a soldered ESP32-S3-WROOM-1-N8 module. In addition it has a network port (LAN) with Power over Ethernet (PoE). Firmware updates are possible through the USB-C port of the board. It is based on [Pro V3.0.0](../V3.0.0/README.md). Date of the revision: 2026-12-17.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): the corrected revision is [V3.1.2](../V3.1.2/README.md).** [Details](#notes-on-this-revision)
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V3.1.0</td><td align="center">2026‑12‑17</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d.png" alt="3D view of the IR-RF-Controller Pro V3.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Pro V3.1.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Pro V3.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Pro V3.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Pro V3.1.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

## Before the first use

> [!CAUTION]
> - **Expansion header J4:** 3.3 V only. No pin may receive 5 V or a higher voltage. [Details](#expansion-header-j4)
> - **DMX switch in the position THRU:** the board must not send; the switch “DMX OUT transmitter” must stay off. [Details](#dmx)
> - **Relay:** max 30 V DC / 2 A. [Details](#technical-data)
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. The electronic fuse at the input does not react. [Details and what to do](#ir-fault)

**Radio modules after a restart:** if the ESP32 restarts while a radio module transmits, the module can continue to send a carrier until it is reset. Firmware published before 31 December 2026 does not reset the modules in the safe mode of ESPHome; the current firmware resets them first after every start. In the download mode no firmware runs: there the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at the data line GDO0 of each module would prevent it in every case; this revision does not have these resistors. All of this is derived from the datasheets, the circuit and the program. It has not been observed or measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)

**Infrared transmitter:** firmware published before 31 December 2026 transmits with a duty cycle of 50 %. By calculation, the infrared LEDs can then exceed the limits of their datasheets at a supply voltage near 5.5 V: the pulses of LED4 and LED7 reach about 210 mA (permitted at 50 %: 200 mA), and the average current of LED2 and LED3 reaches about 115 mA (permitted: 100 mA). The current firmware uses 33 %. The average current then stays below 80 mA, and the calculated range is about 93 % of the previous one. Current and range have not been measured on a board.

<a name="ir-fault" id="ir-fault"></a>

<details>
<summary><b>Infrared transmitter: continuous current after a fault</b></summary>

All values in this section are calculated, not measured.

- **What happens:** all infrared LEDs are switched by the transistor Q1. If Q1 fails with a short circuit between drain and source, the LEDs carry current continuously, about 0.6 A in total and about 3 W. The same happens when a switched contact of the 3.5 mm socket J7 is connected to ground. The time limit of the firmware has no effect in this case, and the electronic fuse at the USB-C input does not react, because the current is below its limit. A control signal that stays on does not cause this fault: the capacitor C19 separates it from the gate.
- **Effect:** the resistors R6, R19 and R21 to R23 carry up to about 1.4 to 2.8 times their rated load and reach about 115 °C, up to about 160 °C in the unfavourable case (5.25 V, room temperature 35 °C). The infrared LEDs carry about 0.2 A continuously, twice their rated current, and reach about 115 °C to 135 °C, up to about 160 °C; their limit is 100 °C. The enclosure reaches about 85 °C at the screws next to the LEDs and at the LED openings, up to about 110 °C in the unfavourable case. This is above the softening temperature of ASA and ABS (about 100 °C, data sheet values). PETG (about 78 °C) and PLA soften earlier and are not suitable.
- **How to recognise it:** the infrared LEDs light continuously. The camera of many phones shows this as a weak light. The board has to be disconnected from the supply in this case.

What can be done on a board of this revision:

- **Without the infrared transmitter:** R6, R19, R22 and R7 are not fitted, or are removed. Then no current can flow through the infrared LEDs and the socket J7. The infrared receiver and all other functions are not affected.
- **With a reduced range:** R6 is fitted with 39 Ω and R19, R21, R22 and R23 with 27 Ω (size 1206, 0.5 W), and R7 with 150 Ω (size 0603, 0.25 W). In case of the fault the current is then about 0.2 A, the LEDs carry less than 80 mA, and the resistors stay at or below about 105 °C. The range of the infrared transmitter falls to about 60 %.
- **A fuse cannot be added afterwards** without cutting tracks: the resistors are connected to the 5 V track at separate points.

Corrected in [V3.1.5](../V3.1.5/README.md) with a current limiter in front of the infrared LEDs that switches off.

</details>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

**Note on manufacturing (2026-12-26): the corrected revision is [V3.1.2](../V3.1.2/README.md).** Two solder pads are connected only at their edge. The pad of the capacitor C52 at the crystal of the Ethernet controller and its ground trace overlap by only about 0.003 mm, but they touch over a width of about 0.24 mm. After manufacturing they are probably connected, but this is not proven. Without this connection the clock frequency of the Ethernet controller can be off, and Ethernet may then not work or work with errors. The resistor R81 overlaps its trace only at one corner of the pad (about 0.03 mm); this connection can be missing after etching. R81 is an additional pull-down resistor in the switchover between PoE and USB; according to the circuit the switchover probably also works without it. Wi-Fi, radio, infrared and DMX are not affected. This was found in the manufacturing data and has not been tested on a board.

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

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
| Firmware built <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub><br>
<sub>*1 The image was built for revision V3.0.0 and also applies to this revision.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM) |
| PCB | 4 copper layers, 94 × 94 mm, all parts on the top side |
| Power supply | 5 V through USB-C (printed on the board: "Min. Supply: V:5 A:1.5") or PoE through the RJ45 socket |
| LAN | W5500 on SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C |
| PoE | module DP9900MTB-5V1.8A (IEEE 802.3af, output 5 V) |
| Radio | two modules E07-400MM10S (433 MHz) and E07-900MM10S (868 MHz) with CC1101, one SMA antenna connector each |
| Infrared | four infrared LEDs on the board (two IR333-A, two TSAL6400), 3.5 mm socket for an external infrared transmitter, receiver TSOP4838 |
| DMX512 | two ISO3088 transceivers, galvanically isolated through the DC/DC converter B0505S-1WR3; same design as V2.8.0 |
| Relay | SRD-05VDC-SL-C, changeover contact on a 3-pin terminal; printed on the board: "Relay: max 30 V DC / 2 A" |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J4 | pin header, 5 pins | Expansion header, see below |
| J5 | SMA | Antenna 433 MHz |
| J6 | SMA | Antenna 868 MHz |
| J7 | 3.5 mm socket | External infrared transmitter, with ESD protection diode |
| J8 | terminal, 3 pins | Relay contact: COM, NO, NC |
| J9 | XLR, 3 pins, male | DMX IN (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J10 | XLR, 3 pins, female | DMX OUT (same assignment) |
| J12 | RJ45 | LAN and PoE (printed "LAN / PoE") |
| SW1 | push button | Push button for the firmware (printed "Button") |
| SW2 | push button | BOOT (GPIO0) |
| SW3 | slide switch | DMX: TERM or THRU, as on V2.8.0 |
| LED1 | LED | Power LED (PWR), can be switched off through GPIO48 |
| LED5, LED6 | LED | Status LEDs S1 and S2 |
| TP1 to TP19 | test points | Measuring points for signals and supplies |

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf) shows all designators.

### Expansion header J4

| Pin | Printed | Signal | Circuit |
|---|---|---|---|
| 1 | 3V3 | 3.3 V | resettable fuse SMD0805P020TF (200 mA hold current), ESD protection |
| 2 | GND | Ground | |
| 3 | TX | GPIO43 (TXD0) | 220 Ω in series, ESD protection |
| 4 | RX | GPIO44 (RXD0) | 220 Ω in series, ESD protection |
| 5 | GND | Ground | |

The ESD protection on J4 is an SRV05-4 device.

**J4 is a 3.3 V connector.** No pin may receive 5 V or a higher voltage. An accessory that is supplied from pin 1 may draw at most about 0.1 A, because the hold current of the fuse decreases with the temperature (0.14 A at 50 °C, 0.12 A at 60 °C).

## Details

<a name="differences-from-v28" id="differences-from-v28"></a><a name="differences-from-v280" id="differences-from-v280"></a>

<details>
<summary><b>Differences from V2.8.0</b></summary>

| Item | V2.8.0 | Pro V3.1.0 |
|---|---|---|
| Preview | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.0_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.8.0"> | <img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d.png" width="130" alt="3D view of the IR-RF-Controller Pro V3.1.0"> |
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32-S3-WROOM-1-N8, soldered |
| LAN | no | W5500, 10/100 Mbit/s, RJ45 socket |
| Power over Ethernet | no | IEEE 802.3af |
| USB-C | supply only | supply and data (firmware through USB) |
| Supply protection | fuse (2 A hold current) and protection diode | one electronic fuse each for USB and PoE, protection diode |
| BOOT button | on the DevKit | on the board |
| Expansion header J4 | 3.3 V through a fuse (200 mA hold current), TX, input IO36 through JP1 | 3.3 V through a fuse (200 mA hold current), TX and RX (UART0) |
| Measurement of the 5 V supply | through jumper JP1 | not available |

</details>

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source.
- PoE has priority: as soon as the fuse of the PoE branch is switched on, it disconnects the USB branch. No firmware is needed for this.
- A buck converter SY8089 generates the 3.3 V of the board.
- The USB-C input has a protection diode SMAJ15CA, the input of the PoE module a protection diode SMBJ58CA.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

The DMX part has the same design as on V2.8.0: separate ports DMX IN (J9, transceiver U16) and DMX OUT (J10, transceiver U7), voltage regulator TLV76750, 10 Ω series resistors, PSM712 protection diodes and switch SW3 with the positions TERM and THRU. The description is on the [page of V2.8.0](../../../IR-RF-Controller/Dev/V2.6.0/README.md#dmx).

In the THRU position both transceivers are connected to the same line. There is no hardware lock. The firmware cannot read the position of the switch. In the THRU position the board must not send: in the published firmware the switch "DMX OUT transmitter" must stay off.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

This assignment is also printed on the board ("GPIO (ESPHome)").

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button (SW2) | strapping pin, 10 kΩ to 3.3 V |
| 1 | Infrared receiver | |
| 2 | GDO2 433 MHz | |
| 4 | CS 433 MHz | 10 kΩ to 3.3 V |
| 5 | SPI MOSI | both radio modules |
| 6 | Push button SW1 | 10 kΩ to 3.3 V |
| 7 | GDO0 868 MHz | |
| 8 | DMX IN TX (U16) | not used by the firmware, DMX IN only receives |
| 9 | LAN RST (W5500) | 10 kΩ to 3.3 V |
| 10 | LAN CS (W5500) | |
| 11 | LAN MOSI (W5500) | |
| 12 | LAN SCK (W5500) | |
| 13 | LAN MISO (W5500) | |
| 14 | LAN INT (W5500) | 10 kΩ to 3.3 V |
| 15 | GDO2 868 MHz | |
| 16 | CS 868 MHz | 10 kΩ to 3.3 V |
| 17 | DMX IN RX (U16) | 10 kΩ to 3.3 V |
| 18 | DMX IN DE (U16) | 10 kΩ to GND |
| 19 | USB D− | |
| 20 | USB D+ | |
| 21 | Relay | |
| 35 | DMX OUT TX (U7) | |
| 36 | DMX OUT DE (U7) | 10 kΩ to GND; the firmware keeps it low until the transmitter is switched on |
| 37 | DMX OUT RX (U7) | 10 kΩ to 3.3 V; not used by the firmware |
| 38 | Status LED S1 | |
| 39 | Status LED S2 | |
| 40 | SPI MISO | both radio modules |
| 41 | SPI SCK | both radio modules |
| 42 | GDO0 433 MHz | |
| 43 | J4 pin 3 (TX) | TXD0 |
| 44 | J4 pin 4 (RX) | RXD0 |
| 47 | Infrared transmitter | |
| 48 | Power LED (PWR) | 100 kΩ to GND |
| 3, 45, 46 | not used | strapping pins, not connected |

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO35, GPIO36 and GPIO37 are free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8. Modules with octal PSRAM (for example N8R8 or N16R8) do not match this assignment.
- **Download mode through USB-C:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode. Without the button pressed it starts normally. This procedure is derived from the circuit and not yet tested on a board.
- **Start-up messages on J4 pin 3:** the strapping pins GPIO3, GPIO45 and GPIO46 are not connected. In this state the ROM loader outputs messages at every start (115200 baud). J4 pin 3 is connected to TXD0 (GPIO43). A device on J4 pin 3 must tolerate these messages at start-up. The published configuration outputs the log of the firmware through the USB-C port, not through J4.
- **LAN:** W5500 on its own SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **DMX:** reception on DMX IN through GPIO17, sending on DMX OUT through GPIO35 with DE on GPIO36. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after every start and is switched on with the switch "DMX OUT transmitter" (see the [README of the firmware](firmware/README.md)).
- The ESP32 errata on GPIO36 and GPIO39 does not apply to the ESP32-S3.
- There is no measurement of the 5 V supply on this revision. All ADC-capable pins except the strapping pin GPIO3 are in use.

</details>

<a name="changes-from-v30" id="changes-from-v30"></a><a name="changes-from-v300" id="changes-from-v300"></a>

<details>
<summary><b>Changes from V3.0.0</b></summary>

- **Return from PoE to USB:** when PoE fails, the board now switches back to USB without replugging the USB cable. On V3.0.0 the USB fuse U8 was switched off through its overvoltage input OVLO and, depending on the USB voltage, could stay off after PoE had failed. On V3.1.0 the transistor Q4 pulls the enable input EN of U8 low while PoE is present. The pull-up resistor R39 of the PoE status signal is now supplied from the PoE side (5V_POE) instead of 3.3 V, and the new resistor R81 (220 kΩ) holds the signal low without PoE. The board may restart briefly when the supply changes over. The resistor R40 is no longer fitted.
- **Supply of the DMX side:** filter in front of the DC/DC converter U6 as recommended in its datasheet: inductor L2 (6.8 µH) with the capacitor C61 (10 µF), and a capacitor C62 (270 pF, 2 kV, size 1812) between the ground of the board and the isolated DMX ground. The gap between the pads of C62 is 3.2 mm.
- **Capacitors at the electronic fuses:** a 100 nF capacitor C63 directly at the input of the PoE fuse U10 and a 1 µF capacitor C64 at its output. The capacitor C58 at the output of the USB fuse U8 is now 1 µF instead of 100 nF.
- **Radio:** additional ground via between the antenna pin of the 433 MHz module U3 and the GDO2 pin of the 868 MHz module U4. The 868 MHz module U4 has its own footprint with the pad size from the datasheet.
- **USB-C socket J1:** the rear slots of the shield are 1.40 mm long, with larger pads.
- **Infrared LEDs LED2 and LED3:** the anode pad is square.
- **Silk screen:** one font for all texts (Fira Sans Condensed Bold, upper case), title block at the bottom left.
- The pin assignment of the ESP32-S3 is unchanged.

</details>

**Accessories:** the axes of the antenna connector J6 and the 3.5 mm socket J7 are 8.89 mm apart. The foot of the antenna at J6 and the plug at J7 may therefore have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. The value is calculated from the drill data of this revision.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Pro_V3.1.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Pro_V3.1.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration; the firmware compiles but has not been run on this board revision (copy of the firmware of V3.0.0, same pin assignment) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-pro-v31-1" id="ir-rf-controller-pro-v31-1"></a>

# IR-RF-Controller Pro V3.1.0

Die Pro V3.1.0 ist eine Fassung des [IR-RF-Controllers Pro](../README.md#deutsch). Sie hat dieselben Funktionen wie die [V2.8.0](../../../IR-RF-Controller/Dev/V2.8.0/README.md#deutsch). Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.0.0](../V3.0.0/README.md#deutsch) auf.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die berichtigte Fassung ist die [V3.1.2](../V3.1.2/README.md#deutsch).** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V3.1.0</td><td align="center">17.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Pro V3.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Pro V3.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Pro V3.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Pro V3.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Pro V3.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **Erweiterungsanschluss J4:** nur 3,3 V. An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. [Einzelheiten](#erweiterungsanschluss-j4)
> - **DMX-Schalter in Stellung THRU:** Die Platine darf nicht senden; der Schalter „DMX OUT transmitter“ muss aus bleiben. [Einzelheiten](#dmx-1)
> - **Relais:** max 30 V DC / 2 A. [Einzelheiten](#technische-daten)
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. Die elektronische Sicherung am Eingang reagiert nicht. [Einzelheiten und Abhilfe](#ir-fault-de)

**Funkmodule nach einem Neustart:** Startet der ESP32 neu, während ein Funkmodul sendet, kann das Modul weiter einen Träger senden, bis es zurückgesetzt wird. Firmware, die vor dem 31.12.2026 veröffentlicht wurde, setzt die Module im abgesicherten Modus von ESPHome nicht zurück; die aktuelle Firmware setzt sie nach jedem Start als Erstes zurück. Im Download-Modus läuft keine Firmware: Dort endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. In jedem Fall verhindern würde ihn nur ein Pull-down-Widerstand an der Datenleitung GDO0 jedes Moduls; diese Fassung hat keine solchen Widerstände. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet. An einer Platine wurde es weder beobachtet noch gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)

**Infrarot-Sender:** Firmware, die vor dem 31.12.2026 veröffentlicht wurde, sendet mit einem Tastgrad von 50 %. Rechnerisch können die Infrarot-LEDs dann bei einer Versorgung nahe 5,5 V die Grenzen ihrer Datenblätter überschreiten: Die Impulse von LED4 und LED7 erreichen etwa 210 mA (bei 50 % erlaubt: 200 mA), und der Mittelwert von LED2 und LED3 erreicht etwa 115 mA (erlaubt: 100 mA). Die aktuelle Firmware verwendet 33 %. Der Mittelwert bleibt dann unter 80 mA, und die gerechnete Reichweite beträgt etwa 93 % der bisherigen. Strom und Reichweite sind an keiner Platine gemessen.

<a name="ir-fault-de" id="ir-fault-de"></a>

<details>
<summary><b>Infrarot-Sender: Dauerstrom nach einem Fehler</b></summary>

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Alle Infrarot-LEDs werden vom Transistor Q1 geschaltet. Fällt Q1 mit einem Kurzschluss zwischen Drain und Source aus, führen die LEDs dauernd Strom, zusammen etwa 0,6 A bei etwa 3 W. Dasselbe geschieht, wenn ein geschalteter Kontakt der 3,5-mm-Buchse J7 mit Masse verbunden wird. Die Zeitbegrenzung der Firmware wirkt dann nicht, und die elektronische Sicherung am USB-C-Eingang reagiert nicht, weil der Strom unter ihrem Grenzwert liegt. Ein dauernd eingeschaltetes Steuersignal löst diesen Fehler nicht aus: Der Kondensator C19 trennt es vom Gate.
- **Auswirkung:** Die Widerstände R6, R19 und R21 bis R23 werden mit etwa dem 1,4- bis 2,8-Fachen ihrer Nennlast belastet und erreichen etwa 115 °C, im ungünstigen Fall (5,25 V, Raumtemperatur 35 °C) bis etwa 160 °C. Die Infrarot-LEDs führen dauernd etwa 0,2 A, das Doppelte ihres Nennstroms, und erreichen etwa 115 °C bis 135 °C, im ungünstigen Fall etwa 160 °C; ihr Grenzwert ist 100 °C. Das Gehäuse erreicht an den Schrauben neben den LEDs und an den LED-Öffnungen etwa 85 °C, im ungünstigen Fall etwa 110 °C. Das liegt über der Erweichungstemperatur von ASA und ABS (etwa 100 °C, Datenblattwerte). PETG (etwa 78 °C) und PLA erweichen früher und sind nicht geeignet.
- **Erkennen:** Die Infrarot-LEDs leuchten dauernd. Die Kamera vieler Telefone zeigt das als schwaches Licht. Die Platine ist dann von der Versorgung zu trennen.

Was an einer Platine dieser Fassung getan werden kann:

- **Ohne Infrarot-Sender:** R6, R19, R22 und R7 werden nicht bestückt oder wieder entfernt. Dann kann durch die Infrarot-LEDs und die Buchse J7 kein Strom fließen. Der Infrarot-Empfänger und alle anderen Funktionen sind nicht betroffen.
- **Mit kleinerer Reichweite:** R6 wird mit 39 Ω bestückt, R19, R21, R22 und R23 mit 27 Ω (Größe 1206, 0,5 W) und R7 mit 150 Ω (Größe 0603, 0,25 W). Im Fehlerfall fließen dann etwa 0,2 A, die LEDs führen weniger als 80 mA, und die Widerstände bleiben bei höchstens etwa 105 °C. Die Reichweite des Infrarot-Senders sinkt auf etwa 60 %.
- **Eine Sicherung lässt sich nicht nachrüsten**, ohne Leiterbahnen zu trennen: Die Widerstände sind an getrennten Stellen mit der 5-V-Leitung verbunden.

Behoben in der [V3.1.5](../V3.1.5/README.md#deutsch) durch einen Strombegrenzer vor den Infrarot-LEDs, der abschaltet.

</details>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

**Hinweis zur Fertigung (26.12.2026): Die berichtigte Fassung ist die [V3.1.2](../V3.1.2/README.md#deutsch).** Zwei Lötpads sind nur an ihrem Rand angeschlossen. Das Pad des Kondensators C52 am Quarz des Ethernet-Bausteins und seine Massebahn überdecken sich nur um etwa 0,003 mm, berühren sich aber auf einer Breite von etwa 0,24 mm. Nach der Fertigung sind sie wahrscheinlich verbunden, belegt ist das nicht. Ohne diese Verbindung kann die Taktfrequenz des Ethernet-Bausteins abweichen, und Ethernet arbeitet dann möglicherweise nicht oder mit Fehlern. Der Widerstand R81 überdeckt seine Bahn nur an einer Padecke (etwa 0,03 mm); diese Verbindung kann nach dem Ätzen fehlen. R81 ist ein zusätzlicher Pull-down-Widerstand in der Umschaltung zwischen PoE und USB; nach der Schaltung arbeitet die Umschaltung voraussichtlich auch ohne ihn. WLAN, Funk, Infrarot und DMX sind nicht betroffen. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft.

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

</details>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die Pro V3.1.0 ist eine Fassung des [IR-RF-Controllers Pro](../README.md#deutsch). Sie hat dieselben Funktionen wie die [V2.8.0](../../../IR-RF-Controller/Dev/V2.8.0/README.md#deutsch). Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.0.0](../V3.0.0/README.md#deutsch) auf. Datum der Fassung: 17.12.2026.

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
| Firmware erstellt <sub><sup>*1</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub><br>
<sub>*1 Das Image wurde für die Fassung V3.0.0 gebaut und gilt auch für diese Fassung.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM) |
| Leiterplatte | 4 Kupferlagen, 94 × 94 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C (Aufdruck „Min. Supply: V:5 A:1.5“) oder PoE über die RJ45-Buchse |
| LAN | W5500 am SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C |
| PoE | Modul DP9900MTB-5V1.8A (IEEE 802.3af, Ausgang 5 V) |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei IR333-A, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838 |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3; Aufbau wie V2.8.0 |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz |
| J6 | SMA | Antenne 868 MHz |
| J7 | 3,5-mm-Buchse | externer Infrarot-Sender, mit ESD-Schutzdiode |
| J8 | Klemme, 3 Pin | Relaiskontakt: COM, NO, NC |
| J9 | XLR, 3 Pin, Stecker | DMX IN (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J10 | XLR, 3 Pin, Buchse | DMX OUT (gleiche Belegung) |
| J12 | RJ45 | LAN und PoE (Aufdruck „LAN / PoE“) |
| SW1 | Taster | Taster für die Firmware (Aufdruck „Button“) |
| SW2 | Taster | BOOT (GPIO0) |
| SW3 | Schiebeschalter | DMX: TERM oder THRU, wie bei der V2.8.0 |
| LED1 | LED | Betriebs-LED (PWR), über GPIO48 abschaltbar |
| LED5, LED6 | LED | Status-LEDs S1 und S2 |
| TP1 bis TP19 | Testpunkte | Messpunkte für Signale und Versorgungen |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf) zeigt alle Bezeichner.

### Erweiterungsanschluss J4

| Stift | Aufdruck | Signal | Schaltung |
|---|---|---|---|
| 1 | 3V3 | 3,3 V | rückstellende Sicherung SMD0805P020TF (200 mA Haltestrom), ESD-Schutz |
| 2 | GND | Masse | |
| 3 | TX | GPIO43 (TXD0) | 220 Ω in Reihe, ESD-Schutz |
| 4 | RX | GPIO44 (RXD0) | 220 Ω in Reihe, ESD-Schutz |
| 5 | GND | Masse | |

Der ESD-Schutz an J4 ist ein Baustein SRV05-4.

**J4 ist ein 3,3-V-Anschluss.** An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. Zubehör, das aus Stift 1 versorgt wird, darf höchstens etwa 0,1 A aufnehmen, weil der Haltestrom der Sicherung mit der Temperatur sinkt (0,14 A bei 50 °C, 0,12 A bei 60 °C).

## Einzelheiten

<a name="unterschiede-zur-v28" id="unterschiede-zur-v28"></a><a name="unterschiede-zur-v280" id="unterschiede-zur-v280"></a>

<details>
<summary><b>Unterschiede zur V2.8.0</b></summary>

| Merkmal | V2.8.0 | Pro V3.1.0 |
|---|---|---|
| Vorschau | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.0_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.0"> | <img src="../../images/IR-RF-Controller-Pro_V3.1.0_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Pro V3.1.0"> |
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32-S3-WROOM-1-N8, aufgelötet |
| LAN | nein | W5500, 10/100 Mbit/s, RJ45-Buchse |
| Power over Ethernet | nein | IEEE 802.3af |
| USB-C | nur Versorgung | Versorgung und Daten (Firmware über USB) |
| Schutz der Versorgung | Sicherung (2 A Haltestrom) und Schutzdiode | je eine elektronische Sicherung für USB und PoE, Schutzdiode |
| Taster BOOT | am DevKit | auf der Platine |
| Erweiterungsanschluss J4 | 3,3 V über eine Sicherung (200 mA Haltestrom), TX, Eingang IO36 über JP1 | 3,3 V über eine Sicherung (200 mA Haltestrom), TX und RX (UART0) |
| Messung der 5-V-Versorgung | über Jumper JP1 | nicht vorhanden |

</details>

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle.
- PoE hat Vorrang: Sobald die Sicherung des PoE-Zweigs eingeschaltet ist, trennt sie den USB-Zweig ab. Dafür ist keine Firmware nötig.
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Am USB-C-Eingang liegt eine Schutzdiode SMAJ15CA, am Eingang des PoE-Moduls eine Schutzdiode SMBJ58CA.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

Der DMX-Teil ist wie bei der V2.8.0 aufgebaut: getrennte Anschlüsse DMX IN (J9, Baustein U16) und DMX OUT (J10, Baustein U7), Spannungsregler TLV76750, Widerstände von 10 Ω in Reihe, Schutzdioden PSM712 und der Schalter SW3 mit den Stellungen TERM und THRU. Die Beschreibung steht auf der [Seite der V2.8.0](../../../IR-RF-Controller/Dev/V2.8.0/README.md#deutsch).

In Stellung THRU sind beide Bausteine mit derselben Leitung verbunden. Eine Sperre in der Hardware gibt es nicht. Die Firmware kann die Stellung des Schalters nicht lesen. In Stellung THRU darf die Platine nicht senden: In der veröffentlichten Firmware muss der Schalter „DMX OUT transmitter“ dann aus bleiben.

</details>

<a name="pin-belegung-esp32-s3" id="pin-belegung-esp32-s3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-S3)</b></summary>

Diese Belegung steht auch auf der Platine (Aufdruck „GPIO (ESPHome)“).

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT (SW2) | Strapping-Pin, 10 kΩ nach 3,3 V |
| 1 | Infrarot-Empfänger | |
| 2 | GDO2 433 MHz | |
| 4 | CS 433 MHz | 10 kΩ nach 3,3 V |
| 5 | SPI MOSI | beide Funkmodule |
| 6 | Taster SW1 | 10 kΩ nach 3,3 V |
| 7 | GDO0 868 MHz | |
| 8 | DMX IN TX (U16) | von der Firmware nicht verwendet, DMX IN empfängt nur |
| 9 | LAN RST (W5500) | 10 kΩ nach 3,3 V |
| 10 | LAN CS (W5500) | |
| 11 | LAN MOSI (W5500) | |
| 12 | LAN SCK (W5500) | |
| 13 | LAN MISO (W5500) | |
| 14 | LAN INT (W5500) | 10 kΩ nach 3,3 V |
| 15 | GDO2 868 MHz | |
| 16 | CS 868 MHz | 10 kΩ nach 3,3 V |
| 17 | DMX IN RX (U16) | 10 kΩ nach 3,3 V |
| 18 | DMX IN DE (U16) | 10 kΩ nach GND |
| 19 | USB D− | |
| 20 | USB D+ | |
| 21 | Relais | |
| 35 | DMX OUT TX (U7) | |
| 36 | DMX OUT DE (U7) | 10 kΩ nach GND; die Firmware hält ihn auf low, bis der Sender eingeschaltet wird |
| 37 | DMX OUT RX (U7) | 10 kΩ nach 3,3 V; von der Firmware nicht verwendet |
| 38 | Status-LED S1 | |
| 39 | Status-LED S2 | |
| 40 | SPI MISO | beide Funkmodule |
| 41 | SPI SCK | beide Funkmodule |
| 42 | GDO0 433 MHz | |
| 43 | J4 Stift 3 (TX) | TXD0 |
| 44 | J4 Stift 4 (RX) | RXD0 |
| 47 | Infrarot-Sender | |
| 48 | Betriebs-LED (PWR) | 100 kΩ nach GND |
| 3, 45, 46 | nicht belegt | Strapping-Pins, nicht beschaltet |

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO35, GPIO36 und GPIO37 sind nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt. Module mit Octal-PSRAM (zum Beispiel N8R8 oder N16R8) passen nicht zu dieser Belegung.
- **Download-Modus über USB-C:** nur nötig, wenn esptool keine Verbindung über USB herstellen kann. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus. Ohne gedrückten Taster startet er normal. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.
- **Startmeldungen an J4 Stift 3:** Die Strapping-Pins GPIO3, GPIO45 und GPIO46 sind nicht beschaltet. In diesem Zustand gibt der ROM-Lader bei jedem Start Meldungen aus (115200 Baud). J4 Stift 3 ist mit TXD0 (GPIO43) verbunden. Ein Gerät an J4 Stift 3 muss diese Meldungen beim Start dulden. Die veröffentlichte Konfiguration gibt das Protokoll der Firmware über den USB-C-Anschluss aus, nicht über J4.
- **LAN:** W5500 an einem eigenen SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **DMX:** Empfang an DMX IN über GPIO17, Senden an DMX OUT über GPIO35 mit DE an GPIO36. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach jedem Start aus und wird mit dem Schalter „DMX OUT transmitter“ eingeschaltet (siehe die [README der Firmware](firmware/README.md#deutsch)).
- Das Errata des ESP32 zu GPIO36 und GPIO39 betrifft den ESP32-S3 nicht.
- Eine Messung der 5-V-Versorgung gibt es auf dieser Fassung nicht. Alle ADC-fähigen Pins außer dem Strapping-Pin GPIO3 sind belegt.

</details>

<a name="änderungen-gegenüber-der-v30" id="änderungen-gegenüber-der-v30"></a><a name="änderungen-gegenüber-der-v300" id="änderungen-gegenüber-der-v300"></a>

<details>
<summary><b>Änderungen gegenüber der V3.0.0</b></summary>

- **Rückfall von PoE auf USB:** Fällt PoE aus, schaltet die Platine jetzt wieder auf USB um, ohne dass das USB-Kabel neu gesteckt werden muss. Bei der V3.0.0 wurde die USB-Sicherung U8 über ihren Überspannungseingang OVLO abgeschaltet und konnte je nach USB-Spannung nach einem PoE-Ausfall aus bleiben. Bei der V3.1.0 zieht der Transistor Q4 den Freigabeeingang EN von U8 auf Masse, solange PoE anliegt. Der Pull-up-Widerstand R39 des PoE-Statussignals hängt jetzt an der PoE-Seite (5V_POE) statt an 3,3 V, und der neue Widerstand R81 (220 kΩ) hält das Signal ohne PoE auf Masse. Beim Umschalten der Versorgung kann die Platine kurz neu starten. Der Widerstand R40 entfällt.
- **Versorgung der DMX-Seite:** Filter vor dem DC/DC-Wandler U6 nach der Empfehlung seines Datenblatts: Drossel L2 (6,8 µH) mit dem Kondensator C61 (10 µF) und ein Kondensator C62 (270 pF, 2 kV, Bauform 1812) zwischen der Masse der Platine und der isolierten DMX-Masse. Der Spalt zwischen den Pads von C62 beträgt 3,2 mm.
- **Kondensatoren an den elektronischen Sicherungen:** ein Kondensator C63 mit 100 nF direkt am Eingang der PoE-Sicherung U10 und ein Kondensator C64 mit 1 µF an ihrem Ausgang. Der Kondensator C58 am Ausgang der USB-Sicherung U8 hat jetzt 1 µF statt 100 nF.
- **Funk:** zusätzliches Masse-Via zwischen dem Antennenpin des 433-MHz-Moduls U3 und dem GDO2-Pin des 868-MHz-Moduls U4. Das 868-MHz-Modul U4 hat einen eigenen Footprint mit der Padgröße aus dem Datenblatt.
- **USB-C-Buchse J1:** Die hinteren Schlitze der Abschirmung sind 1,40 mm lang, mit größeren Pads.
- **Infrarot-LEDs LED2 und LED3:** Das Anodenpad ist eckig.
- **Bestückungsdruck:** eine Schrift für alle Texte (Fira Sans Condensed Bold, Großbuchstaben), Titelblock links unten.
- Die Pin-Belegung des ESP32-S3 ist unverändert.

</details>

**Zubehör:** Die Achsen der Antennenbuchse J6 und der 3,5-mm-Buchse J7 liegen 8,89 mm auseinander. Der Fuß der Antenne an J6 und der Stecker an J7 dürfen deshalb zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Der Wert ist aus den Bohrdaten dieser Fassung gerechnet.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Pro_V3.1.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Pro_V3.1.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben (Kopie der Firmware der V3.0.0, dieselbe Pin-Belegung) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
