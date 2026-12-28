<img src="../../../images/banner/dmx-nano-lan.jpg" width="100%" alt="DMX Nano LAN V1.1.0">

<a name="dmx-nano-lan-v11" id="dmx-nano-lan-v11"></a>

# DMX Nano LAN V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.1.0 is a revision of the [DMX Nano LAN](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions; the pin assignment changes at GPIO4 (current measurement of the DMX driver instead of the interrupt of the W5500), and GPIO9 also switches the PoE base load. Date of the revision: 2026-12-22. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a LAN (W5500).

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V1.2.0](../V1.2.0/README.md).** It uses the DMX transceiver ISO1410B, which is specified up to 125 °C ambient temperature instead of 85 °C, and a push button that is specified up to 85 °C instead of 70 °C. Its firmware sends the value 0 on all channels before the transmitter goes off and after a restart while transmitting; the firmware of this folder does not.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">2026‑12‑22</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-LAN_V1.1.0_3d.png" alt="3D view of the DMX Nano LAN V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_3d_top.png" width="100%" alt="Top side of the DMX Nano LAN V1.1.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Nano LAN V1.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_top.png" width="100%" alt="Top side of the bare board DMX Nano LAN V1.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Nano LAN V1.1.0, seen from below, rendered from the Gerber files"></td>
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
> - **DMX isolation:** it breaks ground loops; it is not an isolation for mains voltage. [Details](#dmx)
> - **Mounting:** screw heads and spacers must not be wider than 6 mm. [Details](#dmx)

<details>
<summary><b>Full description</b></summary>

V1.1.0 is a revision of the [DMX Nano LAN](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions; the pin assignment changes at GPIO4 (current measurement of the DMX driver instead of the interrupt of the W5500), and GPIO9 also switches the PoE base load. Date of the revision: 2026-12-22. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a LAN (W5500). It is supplied through Power over Ethernet or through USB-C; the USB-C port also carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board combines the DMX side and the LAN and PoE part of the [DMX Mini LAN](../../Mini-LAN/README.md) with the small ESP32-C3 module of the [DMX Nano USB](../../Nano-USB/README.md).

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
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ✅ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The polymer capacitor 220 µF / 16 V is still open: this case size is not listed in the manufacturer catalogue. All other parts were checked on the final state without deviation.</sub><br>
<sub>*2 Checked before the last correction of the text printed on the board. Copper, solder mask, solder paste, holes and outline are identical to the checked files. All messages of the check have been evaluated; none of them requires a change to the board.</sub><br>
<sub>*3 Calculated, not measured: 45 °C air inside the closed enclosure; during continuous Wi-Fi transmission at full power the firmware has to limit the power.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered, in the top right corner; the antenna is at the right edge of the board, and the area around it is free of copper, parts, vias and holes on all layers (6.0 mm deep, 32 mm long) |
| PCB | 68.2 × 63.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; 1 oz inner layers required, JLC stackup JLC041611-7628), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 137 parts and 10 test points (147 positions). 133 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 4 through-hole parts are soldered by hand: J2, J4, JP1 and U12. |
| Power supply | 5 V through USB-C or through PoE (RJ45 socket) |
| PoE | module DP9900MTB-5V1.8A (SDAPO, type DP9905MTB of the DP9900 series; IEEE 802.3af, output 5 V), protection diode SMBJ58CA |
| LAN | W5500 on its own SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C with integrated transformer |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3 with an EMI filter and a capacitor across the isolation barrier, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, protection diode PSM712, current measurement of the driver |
| Socket for DMX | XLR3 NC3FAH1 (J2), female, at the front edge |
| Termination | 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-C3 (firmware, log), at the top edge |
| J2 | XLR3, female | DMX (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +), at the front edge |
| J4 | RJ45 | LAN and PoE, at the front edge; the two LEDs of the socket show link and activity |
| JP1 | pin header, 2 pins | Termination 120 ohm (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO9) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| TP1 to TP12 (without TP4 and TP8) | test points | Measuring points for supplies and signals: 3V3, ESP32-C3 EN, BOOT (GPIO9), GND, 5 V, PoE 5 V, DMX A, DMX B, isolated GND, isolated 5 V. The numbers TP4 and TP8 are not used. |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads, the crystal and the test points are not printed.

**Shield of the RJ45 socket:** the shield of the socket J4 is connected to ground through a resistor of 1 megohm in parallel with a capacitor of 1 nF. A design rule keeps the copper of the shield at least 1.6 mm from every other net on all copper layers. A track on the top layer links the two shield legs of the socket.

<details>
<summary><b>Connectors and controls: Notes</b></summary>

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads, the crystal and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Nano-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.1.0_top.pdf).

**Shield of the RJ45 socket:** the shield of the socket J4 is connected to ground through a resistor of 1 megohm in parallel with a capacitor of 1 nF. A design rule keeps the copper of the shield at least 1.6 mm from every other net on all copper layers. A track on the top layer links the two shield legs of the socket. These are values of the design, not measured on a board.

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source. Each fuse limits the current to about 2 A (resistors R6 and R15 with 1.65 kohm). The capacitors at the fuse outputs are 2.2 µF.
- PoE has priority: as soon as the PoE branch is active, the USB branch is switched off. No firmware is needed for this.
- If PoE fails while USB-C stays connected, the USB branch is designed to switch on again by itself, without a restart of the board (calculated, not measured; the circuit is the same as on the DMX Mini LAN V1.2.0). With unfavourable part tolerances, a cold board and a USB voltage above about 5.22 V, the USB branch may stay off after PoE has failed (calculated). This must be measured on the first build: USB power supply of 5.1 to 5.25 V and PoE connected at the same time, PoE cable removed; the ESP32-C3 must not restart.
- The base load of the PoE module (R10 and R11, about 0.5 W) is switchable and off in operation; it is also off without firmware, in reset and in download mode. The board itself draws about 114 to 231 mA at 5 V, which is above the minimum load of 100 mA that the PoE module asks for, and at the PoE input it stays above the 10 mA that a PoE switch requires to keep the port on (calculated, not measured; to be measured on the first build).
- The capacitor of 470 pF at the overvoltage input of the USB fuse keeps the overshoot of a plugged-in live USB cable from switching the fuse off (calculated).
- If the board is supplied through USB-C and PoE at the same time, the PoE switch may switch its port off and on again; this is a short interruption without damage.
- A USB power supply should be rated at least 1 A. With less than about 4.85 V at the USB-C socket the supply of the isolated DMX side can fall below 4.5 V in the worst case (calculated, not measured). The ISO3088 then works outside the range for which its datasheet guarantees the output level. A power supply with at least 5.0 V and a short cable are therefore recommended.
- The USB-C input has a protection diode SMF15CA and an ESD protection device SRV05-4 at the data lines. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMF15CA is designed for operation at 5 V.
- The firmware cannot detect which source supplies the board.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO0. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Before the converter there is a filter (inductor 6.8 µH and capacitors), as recommended in the data sheet of the converter. Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the XLR socket J2, which has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band of 3.0 mm in the copper layers. The DC/DC converter, the ISO3088 and one ceramic capacitor (270 pF, 2 kV, not a safety-certified type) cross it.
- All three mounting holes are connected to GND of the logic side; none of them is on the DMX side. Screw heads and spacers must not be wider than 6 mm, because tracks of other nets run directly beside the copper rings under the solder mask.
- **Known limit of the design:** in a short circuit between A and B while the board is sending, the current guard is designed to switch the driver off after about 60 ms; the ISO3088 also limits the current and switches off thermally. In the worst case the series resistors of 4.7 ohm (rated 0.33 W) carry about 0.19 W, which is 57 % of their rated power (calculated). This is to be measured on the first sample.
- The driver current of the DMX side is measured (shunt in the ground return of U12, GPIO4). If three readings in a row (about 60 ms) are more than 95 mA above the learnt idle value, the firmware switches the driver off, reports a bus fault and tries again every 30 seconds. The threshold is calculated and has not been checked on hardware. A short circuit between Data + and Data − is meant to be recognised. A short circuit of a single wire to the DMX common can remain unrecognised, depending on the transmitted values; the transceiver then limits the current itself, and its temperature stays within the limits (calculated). Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- While the transmitter is on, packets with start code 0 and 512 slots are sent every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). On reception only packets with start code 0 are evaluated; after 2 seconds without a packet the value reports −1 and the signal is reported as lost.
- A DMX line is terminated once, at its far end. With more than two terminators on one line, the driver current rises, and the current guard may switch the output off and report a bus fault.
- The termination is a 120 ohm resistor between A and B, designed for normal DMX signal levels. A foreign voltage between A and B while the termination is switched on can overload the resistors. The firmware cannot read or change the jumper.
- The DMX port is galvanically isolated from the rest of the board (marked ISO). The isolation breaks ground loops; it is not an isolation for mains voltage.
- ANSI E1.11 specifies 5-pin XLR. This board has one 3-pin socket, because many common devices use 3-pin XLR; this is a deliberate deviation from the standard. All DMX connectors are female sockets, also for receiving; receiving from a console with a standard DMX cable therefore needs a male-to-male adapter.
- The 3-pin socket (Neutrik NC3FAH1) connects pin 1 (DMX common) to its metal shell. In a conductive front panel that is connected to ground or protective earth, this bridges the galvanic isolation. Such a panel needs an insulating layer between the socket flange and the panel (for example polyimide film or a plastic washer), a cutout in which the metal of the socket touches nothing, and screws that do not bridge the isolation. The printed enclosure of this project is made of plastic and needs none of this. In a metal enclosure, which strongly attenuates Wi-Fi, this variant is used through LAN.
- Only one DMX controller may send on a DMX line.

</details>

<a name="pin-assignment-esp32-c3" id="pin-assignment-esp32-c3"></a>

<details>
<summary><b>Pin assignment (ESP32-C3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | DMX direction (DE and /RE of the ISO3088) | pull-down 10 kohm; low = receive, high = send |
| 1 | DMX RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO3088 pin D) | strapping pin, pull-up 10 kohm |
| 3 | Status LED STAT | |
| 4 | DMX driver current | shunt and filter 100 kΩ / 100 nF, ADC input |
| 5 | DMX LED CH1 | |
| 6 | W5500 SCK | 33 ohm in series |
| 7 | W5500 MOSI | 33 ohm in series |
| 8 | W5500 reset | strapping pin, pull-up 10 kohm |
| 9 | BOOT button SW1; PoE base load (gate of Q_B) | strapping pin, pull-up 10 kohm; open drain, low = load on |
| 10 | W5500 chip select | pull-up 10 kohm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20 | LEDs of the RJ45 socket | anodes of both LEDs |
| 21 | W5500 MISO | 33 ohm in series |

All other GPIOs are not connected. The interrupt output of the W5500 is not connected to the ESP32-C3; it keeps only its pull-up resistor.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the board is switched on. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to GPIO21 (TXD0, 115200 baud). GPIO21 is also the MISO line of the W5500; the messages are harmless as long as the chip select of the W5500 is held high by its pull-up resistor. There is no test point for UART0.
- **Strapping pins:** GPIO2 (DMX TX) and GPIO8 (W5500 reset) are strapping pins and are held high by pull-up resistors at start-up; ESPHome reports a warning for both.
- **LAN LEDs:** GPIO20 must not stay low, because the LEDs of the RJ45 socket would then receive a reverse voltage. The brightness of these LEDs is limited to 5 % or more.
- **PoE base load:** while the base load is switched on (at most 60 seconds), a watchdog or brown-out reset can leave the chip in download mode; the supply then has to be disconnected once.
- **Wi-Fi:** switched off while the LAN is connected and switched on again when the LAN connection is lost; it then carries the traffic. The transmit power is set with the substitution `wlan_leistung` (default 20 dB). Lowering it is intended only after a measurement. Wi-Fi channels 1, 6 and 11 are recommended; harmonics of the 25 MHz clock of the Ethernet controller fall on channels 3 and 13.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.
- **Safety net:** above a chip temperature of 89 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (9)</b></summary>

- The board is a design. No value on this page has been measured.
- **Antenna:** Espressif recommends 15 mm of free space without metal around the antenna in the enclosure. The area on the board is free as specified; the board is not milled out under the antenna. In the enclosure of this revision the right wall is about 1.2 mm away from the module, as on the other DMX enclosures. The influence on the Wi-Fi range is not measured.
- **Heat:** the air in a closed enclosure becomes warm. The temperatures, in particular of the module, the transceiver and the polymer capacitors, must be measured on the first build (sending continuously, much Wi-Fi traffic).
- **Fallback from PoE to USB-C** without a restart: calculated, to be measured (see above).
- **Wi-Fi range:** Wi-Fi reception and throughput with LAN traffic and PoE operation, with and without enclosure, must be measured on the first build.
- The two LEDs are 2.9 mm apart. The enclosure has a separate light well for each LED; whether the wells keep the light apart is not verified by a print.
- The stock of the PoE module, the transceiver, the electronic fuse and the 2 kV capacitor must be checked before an order.
- The start of the board on PoE, the load at the output of the PoE module and the idle value and threshold of the current measurement are to be measured on the first build.
- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).

</details>

<a name="changes-from-v10" id="changes-from-v10"></a><a name="changes-from-v100" id="changes-from-v100"></a>

<details>
<summary><b>Changes from V1.0.0</b></summary>

- **Current measurement of the DMX driver:** the board now measures the current of the DMX side. If the current rises clearly above the learnt idle value, as in a short circuit between the data wires, the firmware switches the driver off, reports a bus fault and tries again every 30 seconds. <sub><sup>*1</sup></sub>
- **The interrupt of the W5500 is no longer used;** the network controller is polled every 10 ms, and GPIO4 is free for the current measurement.
- **PoE base load switchable and off in operation.** The previous revision loaded the PoE module permanently with about 100 mA (0.5 W), which warmed the enclosure. <sub><sup>*2</sup></sub>
- **Fallback from PoE to USB:** two resistors of this branch are changed, so that the overvoltage protection of the USB input no longer shifts upwards when the board is warm. <sub><sup>*3</sup></sub>
- **Capacitor at the overvoltage input of the USB fuse** (470 pF), so that plugging in a live USB cable does not leave the board switched off. <sub><sup>*4</sup></sub>
- **ESP module ESP32-C3-MINI-1-H4X** for −40 to 105 °C instead of the ESP32-C3-MINI-1-N4.
- **Ceramic capacitors:** all ceramic capacitors are X7R or C0G. <sub><sup>*5</sup></sub>
- **Protection diode at the USB input:** SMF15CA (smaller package) instead of SMAJ15CA.
- **Wi-Fi is switched off while the LAN is connected** and switched on again when the LAN connection is lost.
- **Copper:** the inner layers need 1 oz (JLC stackup JLC041611-7628) instead of 0.5 oz.
- **Markings:** the DMX port is marked `DMX ISO`; the text at the jumper reads `TERM`, `120R`, `JMP:ON` and `OPEN:OFF`.
- **Layout:** the annular rings of the vias are at least 0.1 mm, and several parts, tracks and vias are moved so that solder pads and the assembly spacing of JLCPCB are respected.
- **Silk screen:** the back carries the RamsetTV logo and a large octopus, the top a small octopus.
- **Enclosure:** the enclosure carries the same markings; it is intended to be printed in ASA or ABS.
- **Firmware:** thermal safety net for the Wi-Fi transmit power, MARK AFTER BREAK 20 µs instead of 12 µs.
- The title on the board reads V1.1.

<sub>*1 Shunt in the ground return of the isolated DC/DC converter U12 (R_S, 0.5 Ω), filter 100 kΩ / 100 nF, measured on GPIO4. While the driver is off, the firmware learns the idle value. Three readings in a row with more than 95 mA of extra current (60 ms) switch the driver off; after 30 seconds it is tested again. Normal transmission into a terminated line takes about 45 mA of extra current (calculated, not measured).</sub><br>
<sub>*2 R10 and R11 (100 ohm) are now switched by the transistors Q_A (AO3400A) and Q_B (AO3401A), with the gate resistor R_G (10 kΩ). GPIO9 drives Q_B as an open-drain output; low switches the load on. There is no free GPIO, so pressing BOOT also switches the load on while the button is held. The firmware has an internal switch "PoE base load" that is off after start, switches itself off after 60 seconds and is not switched on by the firmware in operation. With the load on permanently the thermal calculation does not hold.</sub><br>
<sub>*3 R5 127 kΩ → 124 kΩ and R62 560 kΩ → 430 kΩ. With the old values the transistor of the fallback branch conducted already when warm, and the switch-off voltage of the USB input would have risen from about 5.7 V to about 6.5 V at 65 °C, above the 6.0 V that the 3.3 V converter allows. With the new values it is about 5.94 V at 65 °C and typically 5.79 V when cold (calculated, not measured). The function of the branch is unchanged.</sub><br>
<sub>*4 470 pF, C0G, from the overvoltage input of the USB fuse to ground (C51). When a USB cable is plugged in that already carries voltage, the input voltage can overshoot for a moment; the fuse could then switch off and, with a power supply of about 5.2 V, stay off. The capacitor slows the overvoltage input (time constant about 44 µs): less than one tenth of the overshoot reaches the input, and a real overvoltage is still detected before the output switches on. All values are calculated.</sub><br>
<sub>*5 C1: 10 µF / 25 V X7R instead of 22 µF (Murata GRM21BZ71E106KE15L). C14, C15, C17 to C19, C42, C44 and C45: 22 µF / 10 V X7R (Murata GRM21BZ71A226ME15L). C21: 1 µF X7R (Samsung CL10B105KA8NNNC). C9, C41 and C48: 10 µF / 16 V X7R (Samsung CL21B106KOQNNNE). C25: 4.7 µF X7R (Samsung CL10B475KQ8NQNC). C33 and C34: 10 µF / 10 V X7R (Murata GRM188Z71A106KA73D).</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Nano-LAN_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-LAN_V1.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Nano-LAN_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-LAN_V1.1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`: Gerber archive, BOM and CPL, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Nano-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure (base, lid, light pipe, plunger for the push button): STL print files, OpenSCAD source files and description; status design |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-nano-lan-v11-1" id="dmx-nano-lan-v11-1"></a>

# DMX Nano LAN V1.1.0

Die V1.1.0 ist eine Fassung des [DMX Nano LAN](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen; die Pin-Belegung ändert sich an GPIO4 (Strommessung des DMX-Treibers statt Interrupt des W5500), und GPIO9 schaltet außerdem die PoE-Grundlast. Datum der Fassung: 2026-12-22. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem LAN (W5500).

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V1.2.0](../V1.2.0/README.md#deutsch).** Sie verwendet den DMX-Baustein ISO1410B, der bis 125 °C statt bis 85 °C Umgebungstemperatur spezifiziert ist, und einen Taster, der bis 85 °C statt bis 70 °C spezifiziert ist. Ihre Firmware sendet auf allen Kanälen den Wert 0, bevor der Sender ausgeht und nach einem Neustart während des Sendens; die Firmware dieses Ordners tut das nicht.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">22.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-LAN_V1.1.0_3d.png" alt="3D-Ansicht des DMX Nano LAN V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_3d_top.png" width="100%" alt="Oberseite des DMX Nano LAN V1.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Nano LAN V1.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Nano LAN V1.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Nano LAN V1.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **DMX-Trennung:** Sie unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. [Einzelheiten](#dmx-1)
> - **Befestigung:** Schraubenköpfe und Abstandhalter dürfen nicht breiter als 6 mm sein. [Einzelheiten](#dmx-1)

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die V1.1.0 ist eine Fassung des [DMX Nano LAN](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen; die Pin-Belegung ändert sich an GPIO4 (Strommessung des DMX-Treibers statt Interrupt des W5500), und GPIO9 schaltet außerdem die PoE-Grundlast. Datum der Fassung: 2026-12-22. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem LAN (W5500). Sie wird über Power over Ethernet oder über USB-C versorgt; der USB-C-Anschluss führt außerdem die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine verbindet die DMX-Seite sowie den LAN- und PoE-Teil des [DMX Mini LAN](../../Mini-LAN/README.md#deutsch) mit dem kleinen Modul ESP32-C3 des [DMX Nano USB](../../Nano-USB/README.md#deutsch).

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
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ✅ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Der Polymerkondensator 220 µF / 16 V ist offen: Diese Bauform steht nicht im Katalog des Herstellers. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft.</sub><br>
<sub>*2 Geprüft vor der letzten Korrektur des Aufdrucks. Kupfer, Lötstopplack, Lotpaste, Bohrungen und Umriss sind mit den geprüften Dateien identisch. Alle Meldungen der Prüfung sind bewertet; keine erfordert eine Änderung der Platine.</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 45 °C Innenluft im geschlossenen Gehäuse; bei dauerndem WLAN-Senden mit voller Leistung muss die Firmware die Leistung begrenzen.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet, in der Ecke oben rechts; die Antenne liegt am rechten Rand der Platine, und die Fläche um sie ist auf allen Lagen frei von Kupfer, Bauteilen, Vias und Löchern (6,0 mm tief, 32 mm lang) |
| Leiterplatte | 68,2 × 63,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen 1 oz erforderlich, JLC-Lagenaufbau JLC041611-7628), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 137 Bauteile und 10 Testpunkte (147 Positionen). 133 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, einschließlich der USB-C-Buchse J1. 4 bedrahtete Bauteile werden von Hand gelötet: J2, J4, JP1 und U12. |
| Stromversorgung | 5 V über USB-C oder über PoE (RJ45-Buchse) |
| PoE | Modul DP9900MTB-5V1.8A (SDAPO, Typ DP9905MTB der Reihe DP9900; IEEE 802.3af, Ausgang 5 V), Schutzdiode SMBJ58CA |
| LAN | W5500 an einem eigenen SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C mit eingebautem Übertrager |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3 mit EMV-Filter und einem Kondensator über die Trennstrecke, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm, Schutzdiode PSM712 und Strommessung des Treibers |
| Buchse für DMX | XLR3 NC3FAH1 (J2), weiblich, am vorderen Rand |
| Abschluss | 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-C3 (Firmware, Protokoll), am oberen Rand |
| J2 | XLR3, weiblich | DMX (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +), am vorderen Rand |
| J4 | RJ45 | LAN und PoE, am vorderen Rand; die beiden LEDs der Buchse zeigen Verbindung und Aktivität |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO9) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| TP1 bis TP12 (ohne TP4 und TP8) | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-C3, BOOT (GPIO9), GND, 5 V, PoE-5-V, DMX A, DMX B, getrenntes GND, getrennte 5 V. Die Nummern TP4 und TP8 sind nicht belegt. |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Transistoren, Spulen und Ferrite, des Quarzes und der Testpunkte fehlen auf der Platine.

**Schirm der RJ45-Buchse:** Der Schirm der Buchse J4 ist über einen Widerstand von 1 Megaohm parallel zu einem Kondensator von 1 nF mit Masse verbunden. Eine Entwurfsregel hält das Kupfer des Schirms auf allen Kupferlagen mindestens 1,6 mm von jedem anderen Netz entfernt.

<details>
<summary><b>Anschlüsse und Bedienelemente: Anmerkungen</b></summary>

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Transistoren, Spulen und Ferrite, des Quarzes und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.1.0_top.pdf).

**Schirm der RJ45-Buchse:** Der Schirm der Buchse J4 ist über einen Widerstand von 1 Megaohm parallel zu einem Kondensator von 1 nF mit Masse verbunden. Eine Entwurfsregel hält das Kupfer des Schirms auf allen Kupferlagen mindestens 1,6 mm von jedem anderen Netz entfernt. Eine Leiterbahn auf der Oberseite verbindet die beiden Schirmbeine der Buchse. Das sind Werte des Entwurfs, nicht an einer Platine gemessen.

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Jede Sicherung begrenzt den Strom auf etwa 2 A (Widerstände R6 und R15 mit 1,65 kOhm). Die Kondensatoren an den Ausgängen der Sicherungen haben 2,2 µF.
- PoE hat Vorrang: Sobald der PoE-Zweig aktiv ist, wird der USB-Zweig abgeschaltet. Dafür ist keine Firmware nötig.
- Fällt PoE aus, während USB-C angeschlossen bleibt, ist der USB-Zweig darauf ausgelegt, von selbst wieder einzuschalten, ohne Neustart der Platine (gerechnet, nicht gemessen; die Schaltung ist dieselbe wie beim DMX Mini LAN V1.2.0). Bei ungünstigen Bauteiltoleranzen, kalter Platine und einer USB-Spannung über etwa 5,22 V kann der USB-Zweig nach einem Ausfall von PoE ausgeschaltet bleiben (gerechnet). Das ist am ersten Aufbau zu messen: USB-Netzteil mit 5,1 bis 5,25 V und PoE gleichzeitig angeschlossen, PoE-Kabel abgezogen; der ESP32-C3 darf nicht neu starten.
- Die Grundlast des PoE-Moduls (R10 und R11, etwa 0,5 W) ist schaltbar und im Betrieb aus; sie ist auch ohne Firmware, im Reset und im Download-Modus aus. Die Platine selbst nimmt etwa 114 bis 231 mA bei 5 V auf, mehr als die Mindestlast von 100 mA, die das PoE-Modul verlangt, und bleibt am PoE-Eingang über den 10 mA, die ein PoE-Switch braucht, um den Port eingeschaltet zu lassen (gerechnet, nicht gemessen; am ersten Aufbau zu messen).
- Der Kondensator von 470 pF am Überspannungseingang der USB-Sicherung verhindert, dass der Überschwinger eines eingesteckten, Spannung führenden USB-Kabels die Sicherung abschaltet (gerechnet).
- Wird die Platine gleichzeitig über USB-C und PoE versorgt, kann der PoE-Switch den Port kurz ab- und wieder einschalten; das ist eine kurze Unterbrechung ohne Schaden.
- Ein USB-Netzteil sollte mindestens 1 A liefern. Bei weniger als etwa 4,85 V an der USB-C-Buchse kann die Versorgung der getrennten DMX-Seite im ungünstigsten Fall unter 4,5 V fallen (gerechnet, nicht gemessen). Der ISO3088 arbeitet dann außerhalb des Bereichs, für den sein Datenblatt den Ausgangspegel zusichert. Empfohlen sind deshalb ein Netzteil mit mindestens 5,0 V und ein kurzes Kabel.
- Der USB-C-Eingang hat eine Schutzdiode SMF15CA und an den Datenleitungen einen ESD-Schutzbaustein SRV05-4. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMF15CA ist für den Betrieb mit 5 V ausgelegt.
- Die Firmware kann nicht erkennen, welche Quelle die Platine versorgt.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO0 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Vor dem Wandler liegt ein Filter (Spule 6,8 µH und Kondensatoren), wie im Datenblatt des Wandlers empfohlen. Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zur XLR-Buchse J2, die eine Schutzdiode PSM712 hat.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band von 3,0 mm in den Kupferlagen. Der DC/DC-Wandler, der ISO3088 und ein Keramikkondensator (270 pF, 2 kV, kein sicherheitszertifiziertes Bauteil) überbrücken es.
- Alle drei Befestigungslöcher sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite. Schraubenköpfe und Abstandhalter dürfen nicht breiter als 6 mm sein, weil neben den Kupferringen Leiterbahnen anderer Netze unter dem Lötstopplack liegen.
- **Bekannte Grenze des Entwurfs:** Bei einem Kurzschluss zwischen A und B während des Sendens soll der Stromwächter den Treiber nach etwa 60 ms abschalten; der ISO3088 begrenzt außerdem den Strom und schaltet thermisch ab. Im ungünstigsten Fall führen die Längswiderstände von 4,7 Ohm (0,33 W) etwa 0,19 W, das sind 57 % ihrer Nennleistung (gerechnet). Dies ist am ersten Muster zu messen.
- Der Treiberstrom der DMX-Seite wird gemessen (Shunt in der Masserückleitung von U12, GPIO4). Liegen drei Messwerte nacheinander (etwa 60 ms) mehr als 95 mA über dem gelernten Ruhewert, schaltet die Firmware den Treiber ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. Die Schwelle ist gerechnet und nicht an Hardware geprüft. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse kann je nach gesendeten Werten unerkannt bleiben; der Transceiver begrenzt den Strom dann selbst, und seine Temperatur bleibt innerhalb der Grenzen (gerechnet). Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- Bei eingeschaltetem Sender werden alle 25 ms Pakete mit Startcode 0 und 512 Slots gesendet (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beim Empfang werden nur Pakete mit Startcode 0 ausgewertet; nach 2 Sekunden ohne Paket meldet der Wert −1, und das Signal wird als verloren gemeldet.
- Eine DMX-Leitung wird einmal abgeschlossen, an ihrem fernen Ende. Mit mehr als zwei Abschlusswiderständen an einer Leitung steigt der Treiberstrom, und der Stromwächter kann den Ausgang abschalten und einen Busfehler melden.
- Der Abschluss ist ein Widerstand von 120 Ohm zwischen A und B, ausgelegt für normale DMX-Pegel. Eine fremde Spannung zwischen A und B bei eingeschaltetem Abschluss kann die Widerstände überlasten. Die Firmware kann den Jumper weder lesen noch umschalten.
- Der DMX-Anschluss ist galvanisch vom Rest der Platine getrennt (Kennzeichnung ISO). Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- ANSI E1.11 sieht 5-polige XLR vor. Diese Platine hat eine 3-polige Buchse, weil viele verbreitete Geräte 3-polige XLR verwenden; das ist eine bewusste Abweichung von der Norm. Alle DMX-Anschlüsse sind Buchsen, auch zum Empfangen; zum Empfang von einem Pult mit einem üblichen DMX-Kabel ist deshalb ein Adapter Stecker–Stecker nötig.
- Die 3-polige Buchse (Neutrik NC3FAH1) verbindet Stift 1 (DMX-Masse) mit ihrem Metallgehäuse. In einer leitenden Frontplatte, die mit Erde oder Schutzleiter verbunden ist, ist damit die galvanische Trennung überbrückt. Eine solche Frontplatte braucht eine isolierende Zwischenlage zwischen Buchsenflansch und Frontplatte (zum Beispiel Polyimidfolie oder eine Kunststoffscheibe), einen Ausschnitt, in dem das Metall der Buchse nichts berührt, und Schrauben, die die Trennung nicht überbrücken. Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und braucht nichts davon. In einem Metallgehäuse, das WLAN stark dämpft, wird diese Variante über LAN betrieben.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden.

</details>

<a name="pin-belegung-esp32-c3" id="pin-belegung-esp32-c3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | DMX-Richtung (DE und /RE des ISO3088) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 1 | DMX RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO3088 Pin D) | Strapping-Pin, Pull-up 10 kOhm |
| 3 | Status-LED STAT | |
| 4 | Treiberstrom DMX | Shunt und Filter 100 kΩ / 100 nF, ADC-Eingang |
| 5 | DMX-LED CH1 | |
| 6 | W5500 SCK | 33 Ohm in Reihe |
| 7 | W5500 MOSI | 33 Ohm in Reihe |
| 8 | W5500 Reset | Strapping-Pin, Pull-up 10 kOhm |
| 9 | Taster BOOT SW1; PoE-Grundlast (Gate von Q_B) | Strapping-Pin, Pull-up 10 kOhm; Open Drain, Low = Last ein |
| 10 | W5500 Chip Select | Pull-up 10 kOhm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20 | LEDs der RJ45-Buchse | Anoden beider LEDs |
| 21 | W5500 MISO | 33 Ohm in Reihe |

Alle anderen GPIOs sind nicht angeschlossen. Der Interrupt-Ausgang des W5500 ist nicht mit dem ESP32-C3 verbunden; er hat nur seinen Pull-up-Widerstand.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während die Platine eingeschaltet wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf GPIO21 (TXD0, 115200 Baud). GPIO21 ist zugleich die MISO-Leitung des W5500; die Meldungen sind harmlos, solange der Chip Select des W5500 durch seinen Pull-up-Widerstand auf High liegt. Einen Testpunkt für UART0 gibt es nicht.
- **Strapping-Pins:** GPIO2 (DMX TX) und GPIO8 (W5500 Reset) sind Strapping-Pins und werden beim Start durch Pull-up-Widerstände auf High gehalten; ESPHome meldet für beide eine Warnung.
- **LAN-LEDs:** GPIO20 darf nicht dauerhaft auf Low liegen, weil die LEDs der RJ45-Buchse sonst eine Sperrspannung erhalten. Die Helligkeit dieser LEDs ist auf 5 % oder mehr begrenzt.
- **PoE-Grundlast:** Löst während der eingeschalteten Grundlast (höchstens 60 Sekunden) ein Watchdog- oder Brown-out-Reset aus, kann der Chip im Download-Modus bleiben; dann ist die Versorgung einmal zu trennen.
- **WLAN:** Es ist aus, solange LAN verbunden ist, und geht wieder an, wenn die LAN-Verbindung fehlt; dann führt es den Datenverkehr. Die Sendeleistung wird mit der Substitution `wlan_leistung` eingestellt (Standard 20 dB). Ein Absenken ist nur nach einer Messung vorgesehen. Empfohlen sind die WLAN-Kanäle 1, 6 und 11; Oberwellen des 25-MHz-Takts des Ethernet-Bausteins fallen auf die Kanäle 3 und 13.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.
- **Thermische Sicherung:** Ab einer Chiptemperatur von 89 °C senkt die Firmware die WLAN-Sendeleistung stufenweise und hebt sie wieder an, wenn die Platine abgekühlt ist.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (9)</b></summary>

- Die Platine ist ein Entwurf. Kein Wert auf dieser Seite ist gemessen.
- **Antenne:** Espressif empfiehlt im Gehäuse 15 mm Freiraum ohne Metall um die Antenne. Die Fläche auf der Platine ist wie vorgegeben frei; unter der Antenne ist die Platine nicht ausgefräst. Im Gehäuse dieser Fassung ist die rechte Wand wie bei den anderen DMX-Gehäusen etwa 1,2 mm vom Modul entfernt. Der Einfluss auf die WLAN-Reichweite ist nicht gemessen.
- **Wärme:** Die Luft in einem geschlossenen Gehäuse wird warm. Die Temperaturen, vor allem des Moduls, des Transceivers und der Polymer-Kondensatoren, sind am ersten Aufbau zu messen (Dauersenden, viel WLAN-Verkehr).
- **Rückfall von PoE auf USB-C** ohne Neustart: gerechnet, noch zu messen (siehe oben).
- **WLAN-Reichweite:** Empfang und Durchsatz des WLAN bei LAN-Verkehr und PoE-Betrieb, mit und ohne Gehäuse, sind am ersten Aufbau zu messen.
- Die beiden LEDs haben nur 2,9 mm Abstand. Das Gehäuse hat für jede LED einen eigenen Lichtschacht; ob die Schächte das Licht trennen, ist nicht durch einen Druck geprüft.
- Der Bestand von PoE-Modul, Transceiver, elektronischer Sicherung und 2-kV-Kondensator ist vor einer Bestellung zu prüfen.
- Der Anlauf an PoE, die Last am Ausgang des PoE-Moduls sowie Ruhewert und Schwelle der Strommessung sind am ersten Aufbau zu messen.
- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).

</details>

<a name="änderungen-gegenüber-der-v10" id="änderungen-gegenüber-der-v10"></a><a name="änderungen-gegenüber-der-v100" id="änderungen-gegenüber-der-v100"></a>

<details>
<summary><b>Änderungen gegenüber der V1.0.0</b></summary>

- **Strommessung des DMX-Treibers:** Die Platine misst jetzt den Strom der DMX-Seite. Steigt der Strom deutlich über den gelernten Ruhewert, wie bei einem Kurzschluss zwischen den Datenadern, schaltet die Firmware den Treiber ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. <sub><sup>*1</sup></sub>
- **Der Interrupt des W5500 wird nicht mehr verwendet;** der Netzwerkbaustein wird alle 10 ms abgefragt, und GPIO4 ist für die Strommessung frei.
- **PoE-Grundlast schaltbar und im Betrieb aus.** Die Vorfassung belastete das PoE-Modul dauernd mit etwa 100 mA (0,5 W), was das Gehäuse erwärmte. <sub><sup>*2</sup></sub>
- **Rückfall von PoE auf USB:** Zwei Widerstände dieses Zweigs sind geändert, damit sich der Überspannungsschutz des USB-Eingangs bei warmer Platine nicht mehr nach oben verschiebt. <sub><sup>*3</sup></sub>
- **Kondensator am Überspannungseingang der USB-Sicherung** (470 pF), damit das Einstecken eines Spannung führenden USB-Kabels die Platine nicht ausgeschaltet lässt. <sub><sup>*4</sup></sub>
- **ESP-Modul ESP32-C3-MINI-1-H4X** für −40 bis 105 °C statt des ESP32-C3-MINI-1-N4.
- **Keramikkondensatoren:** Alle Keramikkondensatoren sind X7R oder C0G. <sub><sup>*5</sup></sub>
- **Schutzdiode am USB-Eingang:** SMF15CA (kleineres Gehäuse) statt SMAJ15CA.
- **Das WLAN ist aus, solange LAN verbunden ist,** und geht wieder an, wenn die LAN-Verbindung fehlt.
- **Kupfer:** Die Innenlagen brauchen 1 oz (JLC-Lagenaufbau JLC041611-7628) statt 0,5 oz.
- **Kennzeichnung:** Der DMX-Anschluss ist mit `DMX ISO` beschriftet; am Jumper stehen `TERM`, `120R`, `JMP:ON` und `OPEN:OFF`.
- **Layout:** Die Restringe der Vias sind mindestens 0,1 mm breit, und mehrere Bauteile, Leiterbahnen und Vias sind versetzt, damit Lötpads und Bestückungsabstände von JLCPCB eingehalten werden.
- **Bestückungsdruck:** Die Rückseite trägt das RamsetTV-Logo und einen großen Oktopus, die Oberseite einen kleinen Oktopus.
- **Gehäuse:** Das Gehäuse trägt dieselbe Beschriftung; es ist für den Druck in ASA oder ABS vorgesehen.
- **Firmware:** thermische Sicherung für die WLAN-Sendeleistung, MARK AFTER BREAK 20 µs statt 12 µs.
- Der Aufdruck auf der Platine lautet V1.1.

<sub>*1 Shunt in der Masserückleitung des getrennten DC/DC-Wandlers U12 (R_S, 0,5 Ω), Filter 100 kΩ / 100 nF, gemessen an GPIO4. Bei ausgeschaltetem Treiber lernt die Firmware den Ruhewert. Drei Messungen in Folge mit mehr als 95 mA Zusatzstrom (60 ms) schalten den Treiber ab; nach 30 Sekunden wird erneut geprüft. Normales Senden in eine abgeschlossene Leitung nimmt etwa 45 mA Zusatzstrom auf (gerechnet, nicht gemessen).</sub><br>
<sub>*2 R10 und R11 (100 Ohm) werden jetzt von den Transistoren Q_A (AO3400A) und Q_B (AO3401A) mit dem Gate-Widerstand R_G (10 kΩ) geschaltet. GPIO9 steuert Q_B als Open-Drain-Ausgang; Low schaltet die Last ein. Ein freier GPIO fehlt, deshalb schaltet auch das Drücken von BOOT die Last ein, solange der Taster gehalten wird. Die Firmware hat einen internen Schalter „PoE base load“, der nach dem Start aus ist, sich nach 60 Sekunden selbst abschaltet und von der Firmware im Betrieb nicht eingeschaltet wird. Mit dauernd eingeschalteter Last hält die Wärmerechnung nicht.</sub><br>
<sub>*3 R5 127 kΩ → 124 kΩ und R62 560 kΩ → 430 kΩ. Mit den alten Werten leitete der Transistor des Rückfallzweigs schon bei Wärme, und die Abschaltspannung des USB-Eingangs wäre bei 65 °C von etwa 5,7 V auf etwa 6,5 V gestiegen, über die 6,0 V, die der 3,3-V-Wandler verträgt. Mit den neuen Werten sind es bei 65 °C etwa 5,94 V und kalt typisch 5,79 V (gerechnet, nicht gemessen). Die Funktion des Zweigs ist unverändert.</sub><br>
<sub>*4 470 pF, C0G, vom Überspannungseingang der USB-Sicherung nach Masse (C51). Wird ein USB-Kabel eingesteckt, das bereits Spannung führt, kann die Eingangsspannung kurz überschwingen; die Sicherung könnte dann abschalten und mit einem Netzteil von etwa 5,2 V aus bleiben. Der Kondensator verlangsamt den Überspannungseingang (Zeitkonstante etwa 44 µs): Vom Überschwinger kommt weniger als ein Zehntel am Eingang an, und eine echte Überspannung wird weiterhin erkannt, bevor der Ausgang einschaltet. Alle Werte sind gerechnet.</sub><br>
<sub>*5 C1: 10 µF / 25 V X7R statt 22 µF (Murata GRM21BZ71E106KE15L). C14, C15, C17 bis C19, C42, C44 und C45: 22 µF / 10 V X7R (Murata GRM21BZ71A226ME15L). C21: 1 µF X7R (Samsung CL10B105KA8NNNC). C9, C41 und C48: 10 µF / 16 V X7R (Samsung CL21B106KOQNNNE). C25: 4,7 µF X7R (Samsung CL10B475KQ8NQNC). C33 und C34: 10 µF / 10 V X7R (Murata GRM188Z71A106KA73D).</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Nano-LAN_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-LAN_V1.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Nano-LAN_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-LAN_V1.1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`: Gerber-Archiv, BOM und CPL, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Nano-LAN_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild |
| [`enclosure/`](enclosure/README.md#deutsch) | Gehäuse aus dem 3D-Druck (Unterteil, Deckel, Lichtleiter, Stößel für den Taster): STL-Druckdateien, OpenSCAD-Quelldateien und Beschreibung; Status Entwurf |

</details>
