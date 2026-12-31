<img src="../../../images/banner/ir-rf-controller-pro.jpg" width="100%" alt="IR-RF-Controller Pro V3.1.3">

# IR-RF-Controller Pro V3.1.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

Pro V3.1.3 is a revision of the [IR-RF-Controller Pro](../README.md). It has the same functions as [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md). Instead of the plug-in DevKit it carries a soldered ESP32-S3-WROOM-1-N8 module. In addition it has a network port (LAN) with Power over Ethernet (PoE). Firmware updates are possible through the USB-C port of the board. It is based on [Pro V3.1.2](../V3.1.2/README.md). Date of the revision: 2026-12-27.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V3.1.3</td><td align="center">2026‑12‑27</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d.png" alt="3D view of the IR-RF-Controller Pro V3.1.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Pro V3.1.3, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Pro V3.1.3, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Pro V3.1.3, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Pro V3.1.3, seen from below, rendered from the Gerber files"></td>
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
> - **3.5 mm socket J7:** no contact is ground. Only a bare infrared LED at the end of a cable may be connected. [Details](#power-supply)
> - **Expansion header J4:** 3.3 V only. No pin may receive 5 V or a higher voltage. [Details](#expansion-header-j4)
> - **DMX switch in the position THRU:** the board must not send; the switch “DMX OUT transmitter” must stay off. [Details](#dmx)
> - **Fog machine on DMX OUT:** the firmware cannot stop the fog when the board has no supply or when the DMX cable is pulled out during the fog. [Details](#dmx)
> - **Relay:** max 30 V DC / 2 A. [Details](#technical-data)
> - **DMX isolation:** it breaks ground loops; it is not an isolation for mains voltage. [Details](#dmx)
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. The electronic fuse at the input does not react. [Details and what to do](#ir-fault)

**Radio modules after a restart:** if the ESP32 restarts while a radio module transmits, the module can continue to send a carrier until it is reset. Firmware published before 31 December 2026 does not reset the modules in the safe mode of ESPHome; the current firmware resets them first after every start. In the download mode no firmware runs: there the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at the data line GDO0 of each module would prevent it in every case; this revision does not have these resistors. All of this is derived from the datasheets, the circuit and the program. It has not been observed or measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)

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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 One part is still open: the case size of the polymer capacitor 220 µF / 16 V is not listed in the manufacturer catalogue. All other parts were checked on the final state without deviation. The calculated pulse current of the infrared LEDs LED2 and LED3 (TSAL6100) is about 180 mA and up to about 230 mA in the worst case, at a duty cycle of 33 %; the curve in the datasheet permits about 300 mA at this duty cycle and pulse length (read from the curve).</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness, 1 oz copper outside and 0.5 oz inside, which matches this board; the limits were also checked directly in the Gerber files. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. The reported gaps below 0.09 mm are between copper of the same net. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub><br>
<sub>*3 Values of V3.1.0 carried over, changes calculated in addition; calculated, not measured. The calculation requires the limits of the infrared transmission time and of the Wi-Fi power in the firmware. **Recommended room temperature: at most 19 °C** with PoE and an average Wi-Fi load, at most 29 °C in LAN operation with Wi-Fi switched off (pessimistic case of the enclosure model); in the normal case of the model it is 31 °C and 38 °C. These values apply with the enclosure of this revision, with DMX OUT sending, relay and infrared off. With the relay switched on permanently and infrared transmission at the limit of the firmware, only 7 °C remain with PoE and an average Wi-Fi load (normal case 21 °C). In normal operation the limiting part is the 3.5 mm socket J7 (70 °C, stated only by the distributor). Semiconductors, modules, fuses, inductors and capacitors keep a margin of 15 K to their maximum operating temperature. The push buttons, the indicator LEDs, the crystal, the antenna sockets, the USB-C socket, the XLR connectors and J7 keep a margin of only 5 K (USB-C and XLR 80 °C, J7 70 °C, the others 85 °C).</sub><br>
<sub>*4 Checked with the data of V3.1.1; positions, holes for the enclosure and part heights are the same; the infrared receiver reaches into its opening as intended, the solder pads of some part models differ in position from the manufacturing data.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM) |
| PCB | 4 copper layers (outer layers 1 oz, inner layers 0.5 oz; 2 oz outer copper is not suitable; solder mask not in black or white, see the [README of the manufacturing data](manufacturing/README.md)), 94 × 94 mm, all parts on the top side |
| Power supply | 5 V through USB-C (printed on the board: "Min. Supply: V:5 A:1.5") or PoE through the RJ45 socket |
| LAN | W5500 on SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C |
| PoE | module DP9900MTB-5V1.8A (IEEE 802.3af, output 5 V) |
| Radio | two modules E07-400MM10S (433 MHz) and E07-900MM10S (868 MHz) with CC1101, one SMA antenna connector each |
| Infrared | four infrared LEDs on the board (two TSAL6100, two TSAL6400), 3.5 mm socket for an external infrared transmitter, receiver TSOP4838 |
| DMX512 | two ISO3088 transceivers, galvanically isolated through the DC/DC converter B0505S-1WR3; same design as V2.8.1, with current measurement of DMX OUT |
| Relay | SRD-05VDC-SL-C, changeover contact on a 3-pin terminal; printed on the board: "Relay: max 30 V DC / 2 A" |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J4 | pin header, 5 pins | Expansion header, see below |
| J5 | SMA | Antenna 433 MHz |
| J6 | SMA | Antenna 868 MHz |
| J7 | 3.5 mm socket | External infrared LED, with ESD protection diode; no contact is ground, see the note above |
| J8 | terminal, 3 pins | Relay contact: COM, NO, NC |
| J9 | XLR, 3 pins, male | DMX IN (pin 1 isolated ground, pin 2 B or Data −, pin 3 A or Data +; pin G not connected) |
| J10 | XLR, 3 pins, female | DMX OUT (same assignment) |
| J12 | RJ45 | LAN and PoE (printed "LAN / PoE"); the two LEDs of the socket are dimmable through GPIO3 |
| SW1 | push button | Push button for the firmware (printed "Button") |
| SW2 | push button | BOOT (GPIO0) |
| SW3 | slide switch | DMX: TERM ON (slider to the left) or OFF / THRU; the direction is taken from the drawing of the switch and is not confirmed on a part |
| LED1 | LED | Power LED (PWR), can be switched off through GPIO48 |
| LED5, LED6 | LED | Status LEDs S1 and S2 |
| TP1 to TP19 | test points | Measuring points for signals and supplies |

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf) shows all designators.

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

<a name="differences-from-v281" id="differences-from-v281"></a>

<details>
<summary><b>Differences from V2.8.1</b></summary>

| Item | V2.8.1 | Pro V3.1.3 |
|---|---|---|
| Preview | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.8.1"> | <img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d.png" width="130" alt="3D view of the IR-RF-Controller Pro V3.1.3"> |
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
- **Isolation of the network cable:** the pins 7 and 8 of the RJ45 socket J12 are not shown in the schematic of the datasheet. They are not used on this board. The isolation between network cable and board assumes that these pins are not connected inside the socket. This has to be checked with a continuity tester on a socket. If they are connected to the cable side, a distance of about 1.4 mm to the copper of the board side is needed by calculation for 1500 V. The copper areas and the tracks of the board side keep about 1.6 mm. The neighbouring contacts 5 and 6 of the socket, which belong to the board side, are about 1.0 mm away; this distance is given by the socket. The distances are taken from the layout data, not measured on a board.
- **3.5 mm socket J7 (external infrared transmitter):** no contact of this socket is ground. According to the circuit, one contact carries 5 V through the resistor R7 (56 Ω); the others, including the sleeve, are the switched negative side of all infrared LEDs. Only a bare infrared LED at the end of a cable may be connected. No contact may be connected to ground, to a metal enclosure or to another device: a connection of the switched contacts to ground makes all infrared LEDs light continuously, past the time limit of the firmware, overloads LEDs and resistors (about 0.6 A and 3 W, calculated) and does not trip the fuse. The position of the contacts at tip, ring and sleeve has not been measured and has to be checked with a multimeter at the first build.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

The DMX part has the same design as on V2.8.1: separate ports DMX IN (J9, transceiver U16) and DMX OUT (J10, transceiver U7), voltage regulator TLV76750, 10 Ω series resistors, PSM712 protection diodes and switch SW3. The basic description of the circuit is on the [page of V2.6.0](../../../IR-RF-Controller/Dev/V2.6.0/README.md#dmx).

- DMX IN and DMX OUT are galvanically isolated from the rest of the board (one common isolated supply for both ports). Pin 1 of both XLR connectors is the isolated DMX ground. The isolation breaks ground loops; it is not an isolation for mains voltage.
- DMX IN is a 3-pin XLR plug (male), DMX OUT a 3-pin XLR socket (female). ANSI E1.11 specifies 5-pin XLR; 3-pin XLR is used here because many common devices use it.
- **Switch SW3:** in the position TERM ON, 120 Ω are connected between Data + and Data − of DMX IN, and DMX OUT is a separate port. In the position OFF / THRU there is no termination, and DMX IN is connected straight through to the DMX OUT socket.
- In the position THRU both transceivers are connected to the same line. There is no hardware lock, and the firmware cannot read the position of the switch. In this position the board must not send: the switch "DMX OUT transmitter" must stay off.
- **DMX OUT:** after power-up the driver is off and no data are sent until the switch "DMX OUT transmitter" is turned on. The only exception: if the transmitter was on when the board lost its supply or restarted, it sends the value 0 for 10 seconds. While it is on, packets with start code 0 and all 512 channels are sent (BREAK 176 µs, MARK AFTER BREAK 20 µs). If the current of the driver is more than 85 mA above the learnt idle value, the current guard switches the driver off. The threshold is calculated and has not been checked on hardware. A short circuit between Data + and Data − is meant to be recognised. A short circuit of a single wire to the DMX common can remain unrecognised, depending on the transmitted values; the transceiver then limits the current itself, and its temperature stays within the limits (calculated).
- **Fog safety and loss of Home Assistant:** the maximum fog time runs on the board and also applies without Home Assistant. In addition, the firmware checks every second that fog is sent only while this time is running. In earlier firmware the switch "Fog" was shown as on when its start had been blocked, and a change of the fog density could then start fog without the maximum time; this gap is closed. Without Home Assistant, DMX OUT continues to send the last values. After 15 minutes (adjustable) the fog is switched off and all channels are set to 0; the return of Home Assistant does not switch the fog on again. If the board restarts while DMX OUT is sending (crash, watchdog, supply dip, OTA update), it sends the value 0 on all channels for 10 seconds, before the network starts, and then switches the transmitter off. Many devices hold the last values when the DMX signal ends; without this step a fog machine could continue after a crash. I have checked this in a simulation, not on hardware. The firmware cannot stop the fog when the board has no supply or when the DMX cable is pulled out during the fog. If the fog machine has a setting for the loss of the DMX signal, set it to "off" (blackout), not to "hold". See the [README of the firmware](firmware/README.md#operation).
- **DMX IN:** only packets with start code 0 are evaluated. The values are reported to Home Assistant and do not switch any output. After 1.5 seconds without a valid packet the signal is reported as lost.
- The 3-pin XLR socket DMX OUT connects its metal parts (flange and latch) to pin 1. In a conductive front panel that is connected to earth, this bridges the isolation of DMX OUT. To keep it, an insulating layer lies between the flange and the panel, and the socket is fastened with plastic screws or with screws in insulating bushes and washers. A non-conductive front panel needs no such measure.
- A metal enclosure strongly attenuates Wi-Fi. It is only suitable when the board is operated through LAN.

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
| 3 | LEDs of the RJ45 socket (anodes) | strapping pin |
| 4 | CS 433 MHz | 10 kΩ to 3.3 V |
| 5 | SPI MOSI | both radio modules |
| 6 | Push button SW1 | 10 kΩ to 3.3 V |
| 7 | GDO0 868 MHz | |
| 8 | DMX OUT driver current | ADC input, filter 100 kΩ / 100 nF at the shunt |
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
| 45, 46 | not used | strapping pins, not connected |

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO35, GPIO36 and GPIO37 are free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8. Modules with octal PSRAM (for example N8R8 or N16R8) do not match this assignment.
- **Download mode through USB-C:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode. Without the button pressed it starts normally. This procedure is derived from the circuit and not yet tested on a board.
- **Start-up messages on J4 pin 3:** the strapping pins GPIO45 and GPIO46 are not connected. In this state the ROM loader outputs messages at every start (115200 baud). J4 pin 3 is connected to TXD0 (GPIO43). A device on J4 pin 3 must tolerate these messages at start-up. The published configuration outputs the log of the firmware through the USB-C port, not through J4.
- **LAN:** W5500 on its own SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **GPIO3:** strapping pin with the LEDs of the LAN socket; the eFuse `EFUSE_STRAP_JTAG_SEL` must not be burnt.
- **Wi-Fi:** used only while the LAN has no connection. Above a chip temperature of 81 °C the firmware lowers the transmit power step by step.
- **Current guard:** the published configuration switches DMX OUT off on excess current, reports the fault and tests again after 30 seconds. Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- **DMX:** reception on DMX IN through GPIO17, sending on DMX OUT through GPIO35 with DE on GPIO36. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after a start and is switched on with the switch "DMX OUT transmitter". The only exception: if it was on when the board restarted, the firmware sends the value 0 for 10 seconds (see the [README of the firmware](firmware/README.md)).
- The ESP32 errata on GPIO36 and GPIO39 does not apply to the ESP32-S3.
- There is no measurement of the 5 V supply on this revision. All ADC-capable pins are in use.

</details>

<a name="changes-from-v312" id="changes-from-v312"></a>

<details>
<summary><b>Changes from V3.1.2</b></summary>

- The copper areas and the tracks of the board side keep a distance of about 1.6 mm to the unused pins 7 and 8 of the RJ45 socket J12, on all copper layers. In V3.1.2, a track on the bottom side was only about 0.55 mm away from pin 7. This track, the signal for the activity LED of the socket, now takes a different path. <sub><sup>*1</sup></sub>
- The push buttons SW1 and SW2 are now GT-TW084A-H015-L1 (G-Switch), specified for −40 to +85 °C, instead of TS-1187A-B-A-B, for which the manufacturer states +70 °C in one document and +85 °C in another. Height, operating force and solder pads are the same; the button extensions of the enclosure fit unchanged.
- The infrared LEDs LED2 and LED3 are now TSAL6100 (Vishay) instead of IR333-A: the datasheet of the previous type does not cover the pulse current of this circuit. The duty cycle of the infrared carrier in the firmware is 33 % instead of the 50 % that the firmware of the previous revision used until 31 December 2026. The calculated range of all four LEDs together is about 20 % larger along the axis than before; for LED4 and LED7 alone it is about 7 % smaller. The holes, the position and the polarity are the same.
- The logo and the octopus on the bottom side are centred on the board.
- The name and the revision of the board are printed at the top edge of the bottom side. The lines of the pin list on the bottom side start at a common left edge.
- The type of each infrared LED is printed next to it: 6100 at LED2 and LED3 (TSAL6100), 6400 at LED4 and LED7 (TSAL6400). The designator U5 of the infrared receiver is printed as well.
- The new revision number is printed on the board.

Circuit, all other parts, part positions, pin assignment, enclosure and the outline of the board are the same as in V3.1.2. The firmware differs only in the revision number that it reports. The [changes of V3.1.2](../V3.1.2/README.md#changes-from-v311) and of [V3.1.1](../V3.1.1/README.md#changes-from-v310) apply, including the current measurement of DMX OUT.

<sub>*1 The datasheet of the socket does not show these pins, see "Isolation of the network cable" in the section [Power supply](#power-supply).</sub>

</details>

**Accessories:** the axes of the antenna connector J6 and the 3.5 mm socket J7 are 8.89 mm apart. The foot of the antenna at J6 and the plug at J7 may therefore have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. The value is calculated from the drill data of this revision.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Pro_V3.1.3_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.1.3_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Pro_V3.1.3_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.1.3_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image; the firmware has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/IR-RF-Controller-Pro_V3.1.3_enclosure_assembled.png" alt="3D view of the IR-RF-Controller Pro V3.1.3 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Pro V3.1.3

Die Pro V3.1.3 ist eine Fassung des [IR-RF-Controllers Pro](../README.md#deutsch). Sie hat dieselben Funktionen wie die [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md#deutsch). Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.1.2](../V3.1.2/README.md#deutsch) auf.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V3.1.3</td><td align="center">27.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d.png" alt="3D-Ansicht des IR-RF-Controllers Pro V3.1.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Pro V3.1.3, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Pro V3.1.3, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Pro V3.1.3, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Pro_V3.1.3_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Pro V3.1.3, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **3,5-mm-Buchse J7:** Kein Kontakt liegt an Masse. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels. [Einzelheiten](#stromversorgung)
> - **Erweiterungsanschluss J4:** nur 3,3 V. An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. [Einzelheiten](#erweiterungsanschluss-j4)
> - **DMX-Schalter in Stellung THRU:** Die Platine darf nicht senden; der Schalter „DMX OUT transmitter“ muss aus bleiben. [Einzelheiten](#dmx-1)
> - **Nebelmaschine an DMX OUT:** Die Firmware kann den Nebel nicht beenden, wenn die Platine keine Versorgung hat oder das DMX-Kabel während des Nebelns gezogen wird. [Einzelheiten](#dmx-1)
> - **Relais:** max 30 V DC / 2 A. [Einzelheiten](#technische-daten)
> - **DMX-Trennung:** Sie unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. [Einzelheiten](#dmx-1)
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. Die elektronische Sicherung am Eingang reagiert nicht. [Einzelheiten und Abhilfe](#ir-fault-de)

**Funkmodule nach einem Neustart:** Startet der ESP32 neu, während ein Funkmodul sendet, kann das Modul weiter einen Träger senden, bis es zurückgesetzt wird. Firmware, die vor dem 31.12.2026 veröffentlicht wurde, setzt die Module im abgesicherten Modus von ESPHome nicht zurück; die aktuelle Firmware setzt sie nach jedem Start als Erstes zurück. Im Download-Modus läuft keine Firmware: Dort endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. In jedem Fall verhindern würde ihn nur ein Pull-down-Widerstand an der Datenleitung GDO0 jedes Moduls; diese Fassung hat keine solchen Widerstände. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet. An einer Platine wurde es weder beobachtet noch gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)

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

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die Pro V3.1.3 ist eine Fassung des [IR-RF-Controllers Pro](../README.md#deutsch). Sie hat dieselben Funktionen wie die [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md#deutsch). Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.1.2](../V3.1.2/README.md#deutsch) auf. Datum der Fassung: 27.12.2026.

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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Offen ist ein Teil: Die Bauform des Polymerkondensators 220 µF / 16 V steht nicht im Katalog des Herstellers. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft. Der gerechnete Impulsstrom der Infrarot-LEDs LED2 und LED3 (TSAL6100) beträgt etwa 180 mA, im ungünstigsten Fall bis etwa 230 mA, bei 33 % Tastgrad; die Kennlinie im Datenblatt erlaubt bei diesem Tastgrad und dieser Impulsdauer etwa 300 mA (aus der Kennlinie abgelesen).</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke, 1 oz Kupfer außen und 0,5 oz innen, das entspricht dieser Platine; die Grenzwerte sind zusätzlich direkt an den Gerber-Dateien geprüft. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Werte der V3.1.0 übernommen, Änderungen ergänzend gerechnet; gerechnet, nicht gemessen. Die Rechnung setzt die Begrenzung der Infrarot-Sendezeit und der WLAN-Leistung durch die Firmware voraus. **Empfohlene Raumtemperatur: höchstens 19 °C** mit PoE und mittlerer WLAN-Last, höchstens 29 °C im LAN-Betrieb mit ausgeschaltetem WLAN (ungünstiger Fall des Gehäusemodells); im normalen Fall des Modells sind es 31 °C und 38 °C. Diese Werte gelten mit dem Gehäuse dieser Fassung, bei sendendem DMX OUT, Relais und Infrarot aus. Mit dauernd angezogenem Relais und Infrarot-Senden an der Grenze der Firmware bleiben mit PoE und mittlerer WLAN-Last nur 7 °C (normaler Fall 21 °C). Im Normalbetrieb begrenzt die 3,5-mm-Buchse J7 (70 °C, nur vom Händler angegeben). Halbleiter, Module, Sicherungen, Spulen und Kondensatoren behalten 15 K Abstand zu ihrer höchsten Betriebstemperatur. Taster, Anzeige-LEDs, Quarz, Antennenbuchsen, USB-C-Buchse, XLR-Anschlüsse und J7 behalten nur 5 K Abstand (USB-C und XLR 80 °C, J7 70 °C, die übrigen 85 °C).</sub><br>
<sub>*4 Geprüft mit den Daten der V3.1.1; Lagen, Löcher für das Gehäuse und Bauteilhöhen sind gleich; der Infrarot-Empfänger ragt wie vorgesehen in seine Öffnung, einzelne Bauteilmodelle weichen in der Lage der Lötflächen von den Fertigungsdaten ab.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM) |
| Leiterplatte | 4 Kupferlagen (Außenlagen 1 oz, Innenlagen 0,5 oz; 2 oz außen ist nicht geeignet; Lötstopplack nicht in Schwarz oder Weiß, siehe die [README der Fertigungsdaten](manufacturing/README.md#deutsch)), 94 × 94 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C (Aufdruck „Min. Supply: V:5 A:1.5“) oder PoE über die RJ45-Buchse |
| LAN | W5500 am SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C |
| PoE | Modul DP9900MTB-5V1.8A (IEEE 802.3af, Ausgang 5 V) |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei TSAL6100, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838 |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3; Aufbau wie V2.8.1, mit Strommessung von DMX OUT |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz |
| J6 | SMA | Antenne 868 MHz |
| J7 | 3,5-mm-Buchse | externe Infrarot-LED, mit ESD-Schutzdiode; kein Kontakt ist Masse, siehe den Hinweis oben |
| J8 | Klemme, 3 Pin | Relaiskontakt: COM, NO, NC |
| J9 | XLR, 3 Pin, Stecker | DMX IN (Stift 1 getrennte Masse, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +; Stift G nicht beschaltet) |
| J10 | XLR, 3 Pin, Buchse | DMX OUT (gleiche Belegung) |
| J12 | RJ45 | LAN und PoE (Aufdruck „LAN / PoE“); die beiden LEDs der Buchse sind über GPIO3 dimmbar |
| SW1 | Taster | Taster für die Firmware (Aufdruck „Button“) |
| SW2 | Taster | BOOT (GPIO0) |
| SW3 | Schiebeschalter | DMX: TERM ON (Schieber links) oder OFF / THRU; die Richtung stammt aus der Zeichnung des Schalters und ist nicht am Bauteil bestätigt |
| LED1 | LED | Betriebs-LED (PWR), über GPIO48 abschaltbar |
| LED5, LED6 | LED | Status-LEDs S1 und S2 |
| TP1 bis TP19 | Testpunkte | Messpunkte für Signale und Versorgungen |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf) zeigt alle Bezeichner.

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

<a name="unterschiede-zur-v281" id="unterschiede-zur-v281"></a>

<details>
<summary><b>Unterschiede zur V2.8.1</b></summary>

| Merkmal | V2.8.1 | Pro V3.1.3 |
|---|---|---|
| Vorschau | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.1"> | <img src="../../images/IR-RF-Controller-Pro_V3.1.3_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Pro V3.1.3"> |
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
- **Isolation des Netzwerkkabels:** Die Stifte 7 und 8 der RJ45-Buchse J12 sind im Schaltbild des Datenblatts nicht gezeichnet. Auf dieser Platine sind sie nicht benutzt. Die Isolation zwischen Netzwerkkabel und Platine setzt voraus, dass diese Stifte in der Buchse nicht verbunden sind. Das ist mit einem Durchgangsprüfer an einer Buchse zu klären. Sind sie mit der Kabelseite verbunden, sind zum Kupfer der Platinenseite rechnerisch etwa 1,4 mm für 1500 V nötig. Die Kupferflächen und die Leiterbahnen der Platinenseite halten etwa 1,6 mm Abstand. Die benachbarten Kontakte 5 und 6 der Buchse, die zur Platinenseite gehören, sind etwa 1,0 mm entfernt; diesen Abstand gibt die Buchse vor. Die Abstände stammen aus den Layoutdaten, nicht aus einer Messung an einer Platine.
- **3,5-mm-Buchse J7 (externer Infrarotsender):** Kein Kontakt dieser Buchse ist Masse. Nach der Schaltung führt ein Kontakt 5 V über den Widerstand R7 (56 Ω); die übrigen, auch der Schaft, sind der geschaltete Minuspol aller Infrarot-LEDs. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels. Kein Kontakt darf mit Masse, einem Metallgehäuse oder einem anderen Gerät verbunden werden: Eine Verbindung der geschalteten Kontakte mit Masse lässt alle Infrarot-LEDs dauernd leuchten, an der Zeitgrenze der Firmware vorbei, überlastet LEDs und Widerstände (etwa 0,6 A und 3 W, gerechnet) und löst die Sicherung nicht aus. Die Lage der Kontakte an Spitze, Ring und Schaft ist nicht gemessen und beim ersten Aufbau mit dem Multimeter zu prüfen.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

Der DMX-Teil ist wie bei der V2.8.1 aufgebaut: getrennte Anschlüsse DMX IN (J9, Baustein U16) und DMX OUT (J10, Baustein U7), Spannungsregler TLV76750, Widerstände von 10 Ω in Reihe, Schutzdioden PSM712 und der Schalter SW3. Die grundlegende Beschreibung der Schaltung steht auf der [Seite der V2.6.0](../../../IR-RF-Controller/Dev/V2.6.0/README.md#deutsch).

- DMX IN und DMX OUT sind galvanisch vom Rest der Platine getrennt (eine gemeinsame getrennte Versorgung für beide Anschlüsse). Stift 1 beider XLR-Anschlüsse ist die getrennte DMX-Masse. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- DMX IN ist ein 3-poliger XLR-Stecker, DMX OUT eine 3-polige XLR-Buchse. ANSI E1.11 sieht 5-polige XLR vor; 3-polig wird hier verwendet, weil viele verbreitete Geräte so ausgeführt sind.
- **Schalter SW3:** In Stellung TERM ON liegen 120 Ω zwischen Data + und Data − von DMX IN, und DMX OUT ist ein eigener Anschluss. In Stellung OFF / THRU gibt es keinen Abschluss, und DMX IN ist direkt zur Buchse DMX OUT durchgeschleift.
- In Stellung THRU sind beide Bausteine mit derselben Leitung verbunden. Eine Sperre in der Hardware gibt es nicht, und die Firmware kann die Stellung des Schalters nicht lesen. In dieser Stellung darf die Platine nicht senden: Der Schalter „DMX OUT transmitter“ muss aus bleiben.
- **DMX OUT:** Nach dem Einschalten ist der Treiber aus, und es werden keine Daten gesendet, bis der Schalter „DMX OUT transmitter“ eingeschaltet wird. Einzige Ausnahme: War der Sender an, als die Platine ihre Versorgung verlor oder neu startete, sendet sie 10 Sekunden lang den Wert 0. Solange er an ist, werden Pakete mit Startcode 0 und allen 512 Kanälen gesendet (BREAK 176 µs, MARK AFTER BREAK 20 µs). Liegt der Strom des Treibers mehr als 85 mA über dem gelernten Ruhewert, schaltet der Stromwächter den Treiber ab. Die Schwelle ist gerechnet und nicht an Hardware geprüft. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse kann je nach gesendeten Werten unerkannt bleiben; der Transceiver begrenzt den Strom dann selbst, und seine Temperatur bleibt innerhalb der Grenzen (gerechnet).
- **Nebelsicherheit und Ausfall von Home Assistant:** Die Höchstdauer des Nebels läuft auf der Platine und gilt auch ohne Home Assistant. Zusätzlich prüft die Firmware jede Sekunde, dass Nebel nur gesendet wird, solange diese Zeit läuft. In früherer Firmware wurde der Schalter „Fog“ als eingeschaltet angezeigt, wenn sein Start gesperrt war, und eine Änderung der Nebeldichte konnte dann Nebel ohne Höchstdauer starten; diese Lücke ist geschlossen. Ohne Home Assistant sendet DMX OUT die letzten Werte weiter. Nach 15 Minuten (einstellbar) wird der Nebel ausgeschaltet, und alle Kanäle werden auf 0 gesetzt; die Rückkehr von Home Assistant schaltet den Nebel nicht wieder ein. Startet die Platine neu, während DMX OUT sendet (Absturz, Watchdog, Spannungseinbruch, OTA-Update), sendet sie vor dem Start des Netzwerks und danach insgesamt 10 Sekunden lang auf allen Kanälen den Wert 0 und schaltet dann den Sender aus. Viele Geräte halten die letzten Werte, wenn das DMX-Signal endet; ohne diesen Schritt könnte eine Nebelmaschine nach einem Absturz weiterlaufen. Ich habe das in einer Simulation geprüft, nicht an Hardware. Die Firmware kann den Nebel nicht beenden, wenn die Platine keine Versorgung hat oder das DMX-Kabel während des Nebelns gezogen wird. Hat die Nebelmaschine eine Einstellung für den Ausfall des DMX-Signals, gehört sie auf „Aus“ (Blackout), nicht auf „Halten“. Siehe die [README der Firmware](firmware/README.md#deutsch).
- **DMX IN:** Ausgewertet werden nur Pakete mit Startcode 0. Die Werte werden an Home Assistant gemeldet und schalten keinen Ausgang. Nach 1,5 Sekunden ohne gültiges Paket wird das Signal als verloren gemeldet.
- Die 3-polige XLR-Buchse DMX OUT verbindet ihre Metallteile (Flansch und Verriegelung) mit Stift 1. In einer leitenden Frontplatte, die an Erde liegt, überbrückt das die Trennung von DMX OUT. Damit sie erhalten bleibt, liegt zwischen Flansch und Frontplatte eine isolierende Zwischenlage, und die Buchse wird mit Kunststoffschrauben oder mit Schrauben in Isolierbuchsen und -scheiben befestigt. Eine nicht leitende Frontplatte braucht keine dieser Maßnahmen.
- Ein Metallgehäuse dämpft WLAN stark. Es eignet sich nur, wenn die Platine über LAN betrieben wird.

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
| 3 | LEDs der RJ45-Buchse (Anoden) | Strapping-Pin |
| 4 | CS 433 MHz | 10 kΩ nach 3,3 V |
| 5 | SPI MOSI | beide Funkmodule |
| 6 | Taster SW1 | 10 kΩ nach 3,3 V |
| 7 | GDO0 868 MHz | |
| 8 | Treiberstrom DMX OUT | ADC-Eingang, Filter 100 kΩ / 100 nF am Shunt |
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
| 45, 46 | nicht belegt | Strapping-Pins, nicht beschaltet |

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO35, GPIO36 und GPIO37 sind nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt. Module mit Octal-PSRAM (zum Beispiel N8R8 oder N16R8) passen nicht zu dieser Belegung.
- **Download-Modus über USB-C:** nur nötig, wenn esptool keine Verbindung über USB herstellen kann. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus. Ohne gedrückten Taster startet er normal. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.
- **Startmeldungen an J4 Stift 3:** Die Strapping-Pins GPIO45 und GPIO46 sind nicht beschaltet. In diesem Zustand gibt der ROM-Lader bei jedem Start Meldungen aus (115200 Baud). J4 Stift 3 ist mit TXD0 (GPIO43) verbunden. Ein Gerät an J4 Stift 3 muss diese Meldungen beim Start dulden. Die veröffentlichte Konfiguration gibt das Protokoll der Firmware über den USB-C-Anschluss aus, nicht über J4.
- **LAN:** W5500 an einem eigenen SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **GPIO3:** Strapping-Pin mit den LEDs der LAN-Buchse; die eFuse `EFUSE_STRAP_JTAG_SEL` darf nicht gebrannt werden.
- **WLAN:** Es wird nur genutzt, solange keine LAN-Verbindung besteht. Ab einer Chiptemperatur von 81 °C senkt die Firmware die Sendeleistung stufenweise.
- **Stromwächter:** Die veröffentlichte Konfiguration schaltet DMX OUT bei Überstrom ab, meldet den Fehler und prüft nach 30 Sekunden erneut. Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- **DMX:** Empfang an DMX IN über GPIO17, Senden an DMX OUT über GPIO35 mit DE an GPIO36. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach einem Start aus und wird mit dem Schalter „DMX OUT transmitter“ eingeschaltet. Einzige Ausnahme: War er beim Neustart der Platine an, sendet die Firmware 10 Sekunden lang den Wert 0 (siehe die [README der Firmware](firmware/README.md#deutsch)).
- Das Errata des ESP32 zu GPIO36 und GPIO39 betrifft den ESP32-S3 nicht.
- Eine Messung der 5-V-Versorgung gibt es auf dieser Fassung nicht. Alle ADC-fähigen Pins sind belegt.

</details>

<a name="änderungen-gegenüber-der-v312" id="änderungen-gegenüber-der-v312"></a>

<details>
<summary><b>Änderungen gegenüber der V3.1.2</b></summary>

- Die Kupferflächen und die Leiterbahnen der Platinenseite halten auf allen Kupferlagen etwa 1,6 mm Abstand zu den unbenutzten Stiften 7 und 8 der RJ45-Buchse J12. Bei der V3.1.2 lag eine Leiterbahn auf der Unterseite nur etwa 0,55 mm neben Stift 7. Diese Bahn, das Signal für die Aktivitäts-LED der Buchse, hat jetzt einen anderen Weg. <sub><sup>*1</sup></sub>
- Die Taster SW1 und SW2 sind jetzt GT-TW084A-H015-L1 (G-Switch), angegeben für −40 bis +85 °C, statt TS-1187A-B-A-B, für den der Hersteller in einem Dokument +70 °C und in einem anderen +85 °C nennt. Bauhöhe, Betätigungskraft und Lötflächen sind gleich; die Tasterverlängerungen des Gehäuses passen unverändert.
- Die Infrarot-LEDs LED2 und LED3 sind jetzt TSAL6100 (Vishay) statt IR333-A: das Datenblatt des bisherigen Typs deckt den Impulsstrom dieser Schaltung nicht ab. Der Tastgrad des Infrarotträgers in der Firmware beträgt 33 % statt der 50 %, die die Firmware der vorigen Fassung bis zum 31.12.2026 verwendete. Die gerechnete Reichweite aller vier LEDs zusammen ist in der Achse etwa 20 % größer als bisher; für LED4 und LED7 allein ist sie etwa 7 % kleiner. Bohrungen, Lage und Polung sind gleich.
- Logo und Oktopus auf der Unterseite sitzen auf der Mitte der Platine.
- Name und Fassung der Platine stehen am oberen Rand der Unterseite. Die Zeilen der Pin-Liste auf der Unterseite beginnen an einer gemeinsamen linken Kante.
- Neben jeder Infrarot-LED steht ihr Typ: 6100 an LED2 und LED3 (TSAL6100), 6400 an LED4 und LED7 (TSAL6400). Auch der Bezeichner U5 des Infrarot-Empfängers ist aufgedruckt.
- Die neue Fassungsnummer ist auf der Platine aufgedruckt.

Schaltung, alle übrigen Bauteile, Bauteillagen, Pin-Belegung, Gehäuse und der Umriss der Platine sind dieselben wie bei der V3.1.2. Die Firmware unterscheidet sich nur in der Fassungsnummer, die sie meldet. Es gelten die Änderungen der [V3.1.2](../V3.1.2/README.md#deutsch) und der [V3.1.1](../V3.1.1/README.md#deutsch) einschließlich der Strommessung von DMX OUT.

<sub>*1 Das Datenblatt der Buchse zeigt diese Stifte nicht, siehe „Isolation des Netzwerkkabels“ im Abschnitt [Stromversorgung](#stromversorgung).</sub>

</details>

**Zubehör:** Die Achsen der Antennenbuchse J6 und der 3,5-mm-Buchse J7 liegen 8,89 mm auseinander. Der Fuß der Antenne an J6 und der Stecker an J7 dürfen deshalb zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Der Wert ist aus den Bohrdaten dieser Fassung gerechnet.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Pro_V3.1.3_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.1.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Pro_V3.1.3_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.1.3_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.1.3_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild; auf dieser Fassung der Platine wurde die Firmware noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/IR-RF-Controller-Pro_V3.1.3_enclosure_assembled.png" alt="3D-Ansicht: IR-RF-Controller Pro V3.1.3 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
