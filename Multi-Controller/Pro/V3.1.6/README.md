<img src="../../../images/banner/multi-controller-pro.jpg" width="100%" alt="Multi-Controller Pro V3.1.6">

# Multi-Controller Pro V3.1.6

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

Pro V3.1.6 is a revision of the [Multi-Controller Pro](../README.md). It has the functions of [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md), except for the measurement of the 5 V supply. Instead of the plug-in DevKit it carries a soldered ESP32-S3-WROOM-1-N8 module. In addition it has a network port (LAN) with Power over Ethernet (PoE). Firmware updates are possible through the USB-C port of the board. It is based on [Pro V3.1.5](../V3.1.5/README.md). Date of the revision: 2026-12-31.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V3.1.6</td><td align="center">2026‑12‑31</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/Multi-Controller-Pro_V3.1.6_3d.png" alt="3D view of the Multi-Controller Pro V3.1.6" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_3d_top.png" width="100%" alt="Top side of the Multi-Controller Pro V3.1.6, 3D view"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_3d_bottom.png" width="100%" alt="Bottom side of the Multi-Controller Pro V3.1.6, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_top.png" width="100%" alt="Top side of the bare board Multi-Controller Pro V3.1.6, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_bottom.png" width="100%" alt="Bottom side of the bare board Multi-Controller Pro V3.1.6, seen from below, rendered from the Gerber files"></td>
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
> - **Own ESPHome configuration:** the infrared carrier must have a duty cycle of 26 %. With the usual 50 %, the current limiter U18 switches the infrared LEDs off. [Details](#changes-from-v315)
> - **Antennas and 3.5 mm plug:** the foot of the antenna at J6 and the plug at J7 may have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. An antenna foot at J5 and J6 may be up to 11 mm wide. [Details](#connectors-and-controls)

**Radio modules after a restart:** each data line GDO0 has a pull-down resistor of 10 kΩ (R85, R86). After power-on, after a hardware reset and in the download mode it holds the line low, and the module sends no carrier. After a software restart or a crash, the ESP32-S3 can keep the state of its pins until the firmware resets both modules, which is its first action after every start; for that time a carrier is possible if a module was transmitting. If the firmware hangs, this can take up to 5 seconds, until the watchdog restarts the ESP32-S3. All of this is derived from the datasheets, the circuit and the program and has not been measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)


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
| Schematic / PCB cross-check | ✅ | Firmware test <sub><sup>*5</sup></sub> | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 One part is still open: the case size of the polymer capacitor 220 µF / 16 V is not listed in the manufacturer catalogue. All other parts were checked on the final state without deviation. The calculated pulse current of the infrared LEDs LED2 and LED3 (TSAL6100) is about 156 mA at 5.0 V and up to 199 mA at 5.5 V, at a duty cycle of 26 %; the curve in the datasheet permits about 300 mA at a duty cycle of 33 % and this pulse length (read from the curve).</sub><br>
<sub>*2 Checked on 2027-01-01 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The check page always calculates with 1 oz copper outside and 0.5 oz inside, which matches this board. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. Reported smaller distances are between copper of the same net. At one place the check page reports a distance although there is no copper at the measuring point; the limits are met there.</sub><br>
<sub>*3 Values of V3.1.0 carried over, changes calculated in addition; calculated, not measured. The infrared transmitter of this revision produces less heat than the one in this calculation, because duty cycle and send time are lower. The calculation requires the limits of the infrared transmission time and of the Wi-Fi power in the firmware. **Recommended room temperature: at most 19 °C** with PoE and an average Wi-Fi load, at most 29 °C in LAN operation with Wi-Fi switched off (pessimistic case of the enclosure model); in the normal case of the model it is 31 °C and 38 °C. These values were calculated with the enclosure of V3.1.3, with DMX OUT sending, relay and infrared off. The enclosure of V3.1.4 and of this revision has larger ventilation slots in place of the gaps around the connectors; the calculation was not repeated for it. With the relay switched on permanently and infrared transmission at the limit of the firmware, only 7 °C remain with PoE and an average Wi-Fi load (normal case 21 °C). In normal operation the limiting part is the 3.5 mm socket J7 (70 °C, stated only by the distributor). Semiconductors, modules, fuses, inductors and capacitors keep a margin of 15 K to their maximum operating temperature. The push buttons, the indicator LEDs, the crystal, the antenna sockets, the USB-C socket, the XLR connectors and J7 keep a margin of only 5 K (USB-C and XLR 80 °C, J7 70 °C, the others 85 °C).</sub><br>
<sub>*4 Checked in the model with the manufacturing data of this revision, not verified by a print. The enclosure has the same shape as the one of V3.1.4. The enclosures up to V3.1.3 do not fit, because the XLR socket J10 is 5.20 mm and the RJ45 socket J12 is 2.95 mm further out.</sub><br>
<sub>*5 One point is measured on the first board: whether a radio module can send a carrier for a short time when the firmware restarts or crashes. If the firmware hangs, this could take up to 5 seconds, until the watchdog restarts the ESP32-S3.</sub>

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
| Infrared | four infrared LEDs on the board (two TSAL6100, two TSAL6400), 3.5 mm socket for an external infrared transmitter, receiver TSOP4838, current limiter TPS2553-1 for the infrared LEDs on the board |
| DMX512 | two ISO3088 transceivers, galvanically isolated through the DC/DC converter B0505S-1WR3; same design as V2.8.1, with current measurement of DMX OUT |
| Relay | SRD-05VDC-SL-C, changeover contact on a 3-pin terminal; printed on the board: "Relay: max 30 V DC / 2 A" |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J4 | pin header, 5 pins | Expansion header, see below |
| J5 | SMA | Antenna 433 MHz, foot up to 11 mm in diameter |
| J6 | SMA | Antenna 868 MHz, foot up to 11 mm in diameter; together with the plug at J7 at most 17.5 mm (distance of the axes 8.89 mm) |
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

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) shows all designators.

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

| Item | V2.8.1 | Pro V3.1.6 |
|---|---|---|
| Preview | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.8.1"> | <img src="../../images/Multi-Controller-Pro_V3.1.6_3d.png" width="130" alt="3D view of the Multi-Controller Pro V3.1.6"> |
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
- **3.5 mm socket J7 (external infrared transmitter):** no contact of this socket is ground. According to the circuit, one contact carries up to 5 V through the resistor R7 (56 Ω) while a code is sent and for some time after it, because the capacitors C11 and C67 stay charged; the others, including the sleeve, are the switched negative side of all infrared LEDs. Only a bare infrared LED at the end of a cable may be connected. No contact may be connected to ground, to a metal enclosure or to another device: a connection of the switched contacts to ground makes all infrared LEDs light continuously while a code is sent; U18 then switches the infrared LEDs off after 5 ms to 10 ms. The position of the contacts at tip, ring and sleeve has not been measured and has to be checked with a multimeter at the first build.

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
- The flange of the 3-pin XLR socket DMX OUT is plastic. Its metal ground contact reaches the lower right screw hole (seen from the front) and is connected to pin 1, the isolated DMX common; a metal screw in this hole can touch it. In a conductive front panel that is connected to earth, this bridges the isolation of DMX OUT. To keep it, no metal part of the socket may touch the panel, and the socket is fastened with plastic screws or with screws in insulating bushes and washers. A non-conductive front panel needs no such measure.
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
| 7 | GDO0 868 MHz | 10 kΩ to GND |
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
| 42 | GDO0 433 MHz | 10 kΩ to GND |
| 43 | J4 pin 3 (TX) | TXD0 |
| 44 | J4 pin 4 (RX) | RXD0 |
| 47 | Infrared transmitter | |
| 48 | Power LED (PWR) | 100 kΩ to GND |
| 45 | IR_FAULT | strapping pin; fault output of U18, open drain, low = switched off; no pull-up resistor on the board |
| 46 | IR_EN | strapping pin; enable input of U18, 100 kΩ to GND |

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO35, GPIO36 and GPIO37 are free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8. Modules with octal PSRAM (for example N8R8 or N16R8) do not match this assignment.
- **Download mode through USB-C:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode. Without the button pressed it starts normally. This procedure is derived from the circuit and not yet tested on a board.
- **Start-up messages on J4 pin 3:** the strapping pins GPIO45 and GPIO46 are low at the start (GPIO46 through 100 kΩ, GPIO45 through the internal resistor of the ESP32-S3). In this state the ROM loader outputs messages at every start (115200 baud). J4 pin 3 is connected to TXD0 (GPIO43). A device on J4 pin 3 must tolerate these messages at start-up. The published configuration outputs the log of the firmware through the USB-C port, not through J4.
- **IR_EN (GPIO46) and IR_FAULT (GPIO45):** the published configuration generates IR_EN with an RMT channel (component `ir_tx_limit`). It is a single hardware pulse of at most 1 s that ends without the processor. With a plain output that stays on, the infrared LEDs are no longer protected against a transistor that conducts only partly. The pull-up at IR_FAULT is the internal one of the ESP32-S3; the firmware switches it on after the start. An external pull-up or an LED at GPIO45 is not permitted, because the pin must be low while the ESP32-S3 starts.
- **LAN:** W5500 on its own SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **GPIO3:** strapping pin with the LEDs of the LAN socket; the eFuse `EFUSE_STRAP_JTAG_SEL` must not be burnt.
- **Wi-Fi:** used only while the LAN has no connection. Above a chip temperature of 81 °C the firmware lowers the transmit power step by step.
- **Current guard:** the published configuration switches DMX OUT off on excess current, reports the fault and tests again after 30 seconds. Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- **DMX:** reception on DMX IN through GPIO17, sending on DMX OUT through GPIO35 with DE on GPIO36. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after a start and is switched on with the switch "DMX OUT transmitter". The only exception: if it was on when the board restarted, the firmware sends the value 0 for 10 seconds (see the [README of the firmware](firmware/README.md)).
- The ESP32 errata on GPIO36 and GPIO39 does not apply to the ESP32-S3.
- There is no measurement of the 5 V supply on this revision. All ADC-capable pins are in use.

</details>

<a name="changes-from-v315" id="changes-from-v315"></a>
<a name="changes-from-v314" id="changes-from-v314"></a>
<a name="changes-from-v312" id="changes-from-v312"></a>

<details>
<summary><b>Changes from V3.1.5</b></summary>

- **Infrared pulses below the limit of U18.** In V3.1.5 every infrared pulse reaches the current limit of U18 by calculation. In this revision a polymer capacitor (C67, 100 µF) behind a resistor (R83, 1 Ω) supplies the pulses. The current through U18 stays at 0.21 A or below while a code is sent, the smallest limit is 0.232 A (calculated at 38 kHz and 5.5 V).
- **Duty cycle 26 % instead of 33 %** and other series resistors of the infrared LEDs (R6: 15 Ω, R19, R21, R22 and R23: 11 Ω each). The calculated pulse current is 156 mA at 5.0 V and at most 199 mA at 5.5 V. The range of the infrared transmitter is 86 % of the range of V3.1.5 (calculated).
- **An own ESPHome configuration** with the usual duty cycle of 50 % makes U18 switch the infrared LEDs off. From about 30 % on this is possible.
- **U18 is switched on only while a code is sent.** The enable signal IR_EN (GPIO46) is a single hardware pulse of at most 1 s that ends without the processor, also when the program hangs. The firmware reads the fault output of U18 (GPIO45). After a fault the next code is possible after 30 s; after the fourth fault in a row the output stays off until the next start. The board no longer has to be disconnected from the supply after a fault.
- **Behaviour at a fault:** if the transistor Q1 fails with a short circuit, or if a switched contact of the socket J7 is connected to ground, U18 limits the current to 0.23 A to 0.31 A and switches the infrared LEDs off after 5 ms to 10 ms (calculated for a supply of at least 4.75 V). If Q1 conducts only partly, or with a lower supply, the current can stay below this limit. The infrared LEDs then carry up to about 0.13 A instead of the rated 0.1 A, until the enable signal ends after at most 1 s.
- **R7 at the 3.5 mm socket J7** is now behind U18. It is supplied only while a code is sent; after a code, up to 5 V can remain at the socket for some time, because C11 and C67 stay charged.
- **Pull-down resistors at the data lines GDO0** of both radio modules (R85, R86, 10 kΩ), see [Before the first use](#before-the-first-use).
- **D7:** SMF6.0A.
- The new revision number is printed on the board.

Outline of the board, holes and position of all connectors are the same as in V3.1.5; the enclosure has the same shape. The firmware of V3.1.5 does not switch on the infrared LEDs of this revision, and the other way round the firmware of this revision is not intended for V3.1.5. The [changes of V3.1.5](../V3.1.5/README.md#changes-from-v314) and of the revisions before it apply unless they are changed here.

All values are calculated and have not been measured on a board.

</details>

<a name="first-board" id="first-board"></a>

<details>
<summary><b>What is measured on the first board</b></summary>

| Measurement | Where | Expected (calculated) |
|---|---|---|
| Peak current through U18 while sending | voltage at R83 (1 Ω) | at most 0.21 A at 38 kHz; U18 does not switch off |
| Charging time at the first IR_EN | voltage at R83 and behind it | the limit ends after at most 4.4 ms |
| Peak current of the LEDs at 5.5 V | voltage at R6 (15 Ω) and at R19, R21, R22, R23 (11 Ω) | at most 200 mA |
| Bridged Q1 | current at the input, IR_FAULT | off after 5 to 10 ms |
| Program stopped during a code | IR_EN | ends after the set length |
| Carrier of the radio modules at a restart, a crash and a hanging firmware during a transmission | GDO0 (R85, R86) and a receiver | no carrier after the reset of the modules; at most 5 s if the firmware hangs |
| LAN in continuous operation | sent and received packets at both ends, error counters of the switch port | no loss of the link and no lost packets |
| Idle value and noise of the DMX current measurement | GPIO8 | about 25 mV when idle |
| USB data connection | firmware upload and log through USB-C while the board is supplied through PoE | complete and without errors |

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`Multi-Controller-Pro_V3.1.6_schematic_sheets_A4.pdf`](schematic/Multi-Controller-Pro_V3.1.6_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`Multi-Controller-Pro_V3.1.6_schematic_overview_A3.pdf`](schematic/Multi-Controller-Pro_V3.1.6_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_Multi-Controller-Pro_V3.1.6_top.pdf`](manufacturing/Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image; the firmware has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/Multi-Controller-Pro_V3.1.6_enclosure_open.png" alt="3D view of the Multi-Controller Pro V3.1.6 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Multi-Controller Pro V3.1.6

Die Pro V3.1.6 ist eine Fassung des [Multi-Controllers Pro](../README.md#deutsch). Sie hat die Funktionen der [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md#deutsch), bis auf die Messung der 5-V-Versorgung. Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.1.4](../V3.1.4/README.md#deutsch) auf.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V3.1.6</td><td align="center">30.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/Multi-Controller-Pro_V3.1.6_3d.png" alt="3D-Ansicht des Multi-Controllers Pro V3.1.6" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_3d_top.png" width="100%" alt="Oberseite des Multi-Controllers Pro V3.1.6, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_3d_bottom.png" width="100%" alt="Unterseite des Multi-Controllers Pro V3.1.6, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_top.png" width="100%" alt="Oberseite der unbestückten Platine Multi-Controller Pro V3.1.6, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/Multi-Controller-Pro_V3.1.6_bottom.png" width="100%" alt="Unterseite der unbestückten Platine Multi-Controller Pro V3.1.6, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
> - **Eigene ESPHome-Konfiguration:** Der Infrarotträger muss ein Tastverhältnis von 26 % haben. Mit den üblichen 50 % schaltet der Strombegrenzer U18 die Infrarot-LEDs ab. [Einzelheiten](#änderungen-v315)
> - **Antennen und 3,5-mm-Stecker:** Der Fuß der Antenne an J6 und der Stecker an J7 dürfen zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Ein Antennenfuß an J5 und J6 darf bis 11 mm breit sein. [Einzelheiten](#anschlüsse-und-bedienelemente)

**Funkmodule nach einem Neustart:** Jede Datenleitung GDO0 hat einen Widerstand von 10 kΩ gegen Masse (R85, R86). Nach dem Einschalten, nach einem Hardware-Reset und im Download-Modus hält er die Leitung auf 0 V, und das Modul sendet keinen Träger. Nach einem Software-Neustart oder einem Absturz kann der ESP32-S3 den Zustand seiner Anschlüsse behalten, bis die Firmware beide Module zurücksetzt; das ist ihre erste Aktion nach jedem Start. In dieser Zeit ist ein Träger möglich, wenn gerade ein Modul gesendet hat. Hängt die Firmware, kann das bis zu 5 Sekunden dauern, bis der Watchdog den ESP32-S3 neu startet. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet und an keiner Platine gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)


<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die Pro V3.1.6 ist eine Fassung des [Multi-Controllers Pro](../README.md#deutsch). Sie hat die Funktionen der [V2.8.1](../../../IR-RF-Controller/Dev/V2.8.1/README.md#deutsch), bis auf die Messung der 5-V-Versorgung. Statt des gesteckten DevKits trägt sie ein aufgelötetes Modul ESP32-S3-WROOM-1-N8. Zusätzlich hat sie einen Netzwerkanschluss (LAN) mit Power over Ethernet (PoE). Firmware-Updates sind über den USB-C-Anschluss der Platine möglich. Sie baut auf der [Pro V3.1.5](../V3.1.5/README.md#deutsch) auf. Datum der Fassung: 31.12.2026.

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
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest <sub><sup>*5</sup></sub> | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Offen ist ein Teil: Die Bauform des Polymerkondensators 220 µF / 16 V steht nicht im Katalog des Herstellers. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft. Der gerechnete Impulsstrom der Infrarot-LEDs LED2 und LED3 (TSAL6100) beträgt etwa 156 mA bei 5,0 V und höchstens 199 mA bei 5,5 V, bei 26 % Tastgrad; die Kennlinie im Datenblatt erlaubt bei 33 % Tastgrad und dieser Impulsdauer etwa 300 mA (aus der Kennlinie abgelesen).</sub><br>
<sub>*2 Geprüft am 01.01.2027 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die Prüfseite rechnet immer mit 1 oz Kupfer außen und 0,5 oz innen, das entspricht dieser Platine. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Gemeldete kleinere Abstände liegen zwischen Kupfer desselben Netzes. An einer Stelle meldet die Prüfseite einen Abstand, obwohl am Messpunkt kein Kupfer liegt; die Grenzwerte sind dort eingehalten.</sub><br>
<sub>*3 Werte der V3.1.0 übernommen, Änderungen ergänzend gerechnet; gerechnet, nicht gemessen. Der Infrarot-Sender dieser Fassung erzeugt weniger Wärme als der in dieser Rechnung, weil Tastverhältnis und Sendezeit kleiner sind. Die Rechnung setzt die Begrenzung der Infrarot-Sendezeit und der WLAN-Leistung durch die Firmware voraus. **Empfohlene Raumtemperatur: höchstens 19 °C** mit PoE und mittlerer WLAN-Last, höchstens 29 °C im LAN-Betrieb mit ausgeschaltetem WLAN (ungünstiger Fall des Gehäusemodells); im normalen Fall des Modells sind es 31 °C und 38 °C. Diese Werte sind mit dem Gehäuse der V3.1.3 gerechnet, bei sendendem DMX OUT, Relais und Infrarot aus. Das Gehäuse der V3.1.4 und dieser Fassung hat größere Lüftungsschlitze anstelle der Spalte um die Anschlüsse; die Rechnung wurde dafür nicht wiederholt. Mit dauernd angezogenem Relais und Infrarot-Senden an der Grenze der Firmware bleiben mit PoE und mittlerer WLAN-Last nur 7 °C (normaler Fall 21 °C). Im Normalbetrieb begrenzt die 3,5-mm-Buchse J7 (70 °C, nur vom Händler angegeben). Halbleiter, Module, Sicherungen, Spulen und Kondensatoren behalten 15 K Abstand zu ihrer höchsten Betriebstemperatur. Taster, Anzeige-LEDs, Quarz, Antennenbuchsen, USB-C-Buchse, XLR-Anschlüsse und J7 behalten nur 5 K Abstand (USB-C und XLR 80 °C, J7 70 °C, die übrigen 85 °C).</sub><br>
<sub>*4 Im Modell mit den Fertigungsdaten dieser Fassung geprüft, nicht durch einen Druck. Das Gehäuse hat dieselbe Form wie das der V3.1.4. Die Gehäuse bis zur V3.1.3 passen nicht, weil die XLR-Buchse J10 5,20 mm und die RJ45-Buchse J12 2,95 mm weiter außen sitzen.</sub><br>
<sub>*5 Ein Punkt wird an der ersten Platine gemessen: ob ein Funkmodul beim Neustart oder Absturz der Firmware kurz einen Träger senden kann. Hängt die Firmware, könnte das bis zu 5 Sekunden dauern, bis der Watchdog den ESP32-S3 neu startet.</sub>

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
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei TSAL6100, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838, Strombegrenzer TPS2553-1 für die Infrarot-LEDs auf der Platine |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3; Aufbau wie V2.8.1, mit Strommessung von DMX OUT |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz, Fuß bis 11 mm Durchmesser |
| J6 | SMA | Antenne 868 MHz, Fuß bis 11 mm Durchmesser; zusammen mit dem Stecker an J7 höchstens 17,5 mm (Abstand der Achsen 8,89 mm) |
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

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) zeigt alle Bezeichner.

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

| Merkmal | V2.8.1 | Pro V3.1.6 |
|---|---|---|
| Vorschau | <img src="../../../IR-RF-Controller/images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.1"> | <img src="../../images/Multi-Controller-Pro_V3.1.6_3d.png" width="130" alt="3D-Ansicht des Multi-Controllers Pro V3.1.6"> |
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
- **3,5-mm-Buchse J7 (externer Infrarotsender):** Kein Kontakt dieser Buchse ist Masse. Nach der Schaltung führt ein Kontakt bis zu 5 V über den Widerstand R7 (56 Ω), während ein Code gesendet wird und noch einige Zeit danach, weil die Kondensatoren C11 und C67 geladen bleiben; die übrigen, auch der Schaft, sind der geschaltete Minuspol aller Infrarot-LEDs. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels. Kein Kontakt darf mit Masse, einem Metallgehäuse oder einem anderen Gerät verbunden werden: Eine Verbindung der geschalteten Kontakte mit Masse lässt alle Infrarot-LEDs dauernd leuchten, während ein Code gesendet wird; U18 schaltet sie dann nach 5 ms bis 10 ms ab. Die Lage der Kontakte an Spitze, Ring und Schaft ist nicht gemessen und beim ersten Aufbau mit dem Multimeter zu prüfen.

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
- Der Flansch der 3-poligen XLR-Buchse DMX OUT ist aus Kunststoff. Ihr metallener Massekontakt reicht bis an das rechte untere Schraubloch (von vorn gesehen) und ist mit Stift 1 verbunden, der getrennten DMX-Masse; eine Metallschraube in diesem Loch kann ihn berühren. In einer leitenden Frontplatte, die an Erde liegt, überbrückt das die Trennung von DMX OUT. Damit sie erhalten bleibt, darf kein Metallteil der Buchse die Frontplatte berühren, und die Buchse wird mit Kunststoffschrauben oder mit Schrauben in Isolierbuchsen und -scheiben befestigt. Eine nicht leitende Frontplatte braucht keine dieser Maßnahmen.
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
| 7 | GDO0 868 MHz | 10 kΩ nach Masse |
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
| 42 | GDO0 433 MHz | 10 kΩ nach Masse |
| 43 | J4 Stift 3 (TX) | TXD0 |
| 44 | J4 Stift 4 (RX) | RXD0 |
| 47 | Infrarot-Sender | |
| 48 | Betriebs-LED (PWR) | 100 kΩ nach GND |
| 45 | IR_FAULT | Strapping-Pin; Fehlerausgang von U18, Open Drain, 0 V = abgeschaltet; kein Pull-up auf der Platine |
| 46 | IR_EN | Strapping-Pin; Freigabeeingang von U18, 100 kΩ nach Masse |

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO35, GPIO36 und GPIO37 sind nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt. Module mit Octal-PSRAM (zum Beispiel N8R8 oder N16R8) passen nicht zu dieser Belegung.
- **Download-Modus über USB-C:** nur nötig, wenn esptool keine Verbindung über USB herstellen kann. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus. Ohne gedrückten Taster startet er normal. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.
- **Startmeldungen an J4 Stift 3:** Die Strapping-Pins GPIO45 und GPIO46 liegen beim Start auf 0 V (GPIO46 über 100 kΩ, GPIO45 über den internen Widerstand des ESP32-S3). In diesem Zustand gibt der ROM-Lader bei jedem Start Meldungen aus (115200 Baud). J4 Stift 3 ist mit TXD0 (GPIO43) verbunden. Ein Gerät an J4 Stift 3 muss diese Meldungen beim Start dulden. Die veröffentlichte Konfiguration gibt das Protokoll der Firmware über den USB-C-Anschluss aus, nicht über J4.
- **IR_EN (GPIO46) und IR_FAULT (GPIO45):** Die veröffentlichte Konfiguration erzeugt IR_EN mit einem RMT-Kanal (Komponente `ir_tx_limit`). Es ist ein einzelner Hardware-Impuls von höchstens 1 s, der ohne Zutun des Prozessors endet. Mit einem einfachen Ausgang, der eingeschaltet bleibt, sind die Infrarot-LEDs nicht mehr gegen einen nur teilweise leitenden Transistor geschützt. Der Pull-up an IR_FAULT ist der interne des ESP32-S3; die Firmware schaltet ihn nach dem Start ein. Ein äußerer Pull-up oder eine LED an GPIO45 ist nicht zulässig, weil der Pin beim Start des ESP32-S3 auf 0 V liegen muss.
- **LAN:** W5500 an einem eigenen SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **GPIO3:** Strapping-Pin mit den LEDs der LAN-Buchse; die eFuse `EFUSE_STRAP_JTAG_SEL` darf nicht gebrannt werden.
- **WLAN:** Es wird nur genutzt, solange keine LAN-Verbindung besteht. Ab einer Chiptemperatur von 81 °C senkt die Firmware die Sendeleistung stufenweise.
- **Stromwächter:** Die veröffentlichte Konfiguration schaltet DMX OUT bei Überstrom ab, meldet den Fehler und prüft nach 30 Sekunden erneut. Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- **DMX:** Empfang an DMX IN über GPIO17, Senden an DMX OUT über GPIO35 mit DE an GPIO36. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach einem Start aus und wird mit dem Schalter „DMX OUT transmitter“ eingeschaltet. Einzige Ausnahme: War er beim Neustart der Platine an, sendet die Firmware 10 Sekunden lang den Wert 0 (siehe die [README der Firmware](firmware/README.md#deutsch)).
- Das Errata des ESP32 zu GPIO36 und GPIO39 betrifft den ESP32-S3 nicht.
- Eine Messung der 5-V-Versorgung gibt es auf dieser Fassung nicht. Alle ADC-fähigen Pins sind belegt.

</details>

<a name="änderungen-gegenüber-der-v312" id="änderungen-gegenüber-der-v312"></a>

<a name="änderungen-v315" id="änderungen-v315"></a>
<a name="änderungen-v314" id="änderungen-v314"></a>

<details>
<summary><b>Änderungen gegenüber der V3.1.5</b></summary>

- **Infrarotimpulse unter der Grenze von U18.** Bei der V3.1.5 erreicht rechnerisch jeder Infrarotimpuls die Stromgrenze von U18. Bei dieser Fassung liefert ein Polymerkondensator (C67, 100 µF) hinter einem Widerstand (R83, 1 Ω) die Impulse. Der Strom durch U18 bleibt beim Senden bei höchstens 0,21 A, die kleinste Grenze beträgt 0,232 A (gerechnet bei 38 kHz und 5,5 V).
- **Tastverhältnis 26 % statt 33 %** und andere Vorwiderstände der Infrarot-LEDs (R6: 15 Ω, R19, R21, R22 und R23: je 11 Ω). Der gerechnete Impulsstrom beträgt 156 mA bei 5,0 V und höchstens 199 mA bei 5,5 V. Die Reichweite des Infrarot-Senders beträgt 86 % der Reichweite der V3.1.5 (gerechnet).
- **Eine eigene ESPHome-Konfiguration** mit dem üblichen Tastverhältnis von 50 % führt dazu, dass U18 die Infrarot-LEDs abschaltet. Ab etwa 30 % ist das möglich.
- **U18 ist nur eingeschaltet, während ein Code gesendet wird.** Das Freigabesignal IR_EN (GPIO46) ist ein einzelner Hardware-Impuls von höchstens 1 s, der ohne Zutun des Prozessors endet, auch wenn das Programm hängt. Die Firmware liest den Fehlerausgang von U18 (GPIO45). Nach einem Fehler ist der nächste Code nach 30 s möglich; nach dem vierten Fehler in Folge bleibt der Ausgang bis zum nächsten Start aus. Die Platine muss nach einem Fehler nicht mehr von der Versorgung getrennt werden.
- **Verhalten bei einem Fehler:** Fällt der Transistor Q1 mit einem Kurzschluss aus oder wird ein geschalteter Kontakt der Buchse J7 mit Masse verbunden, begrenzt U18 den Strom auf 0,23 A bis 0,31 A und schaltet die Infrarot-LEDs nach 5 ms bis 10 ms ab (gerechnet für eine Versorgung ab 4,75 V). Leitet Q1 nur teilweise oder ist die Versorgung niedriger, kann der Strom unter dieser Grenze bleiben. Die Infrarot-LEDs führen dann bis etwa 0,13 A statt der zulässigen 0,1 A, bis das Freigabesignal nach höchstens 1 s endet.
- **R7 an der 3,5-mm-Buchse J7** liegt jetzt hinter U18. Versorgt wird sie nur, während ein Code gesendet wird; danach können an der Buchse noch einige Zeit bis zu 5 V anliegen, weil C11 und C67 geladen bleiben.
- **Pull-down-Widerstände an den Datenleitungen GDO0** beider Funkmodule (R85, R86, 10 kΩ), siehe [Vor der ersten Verwendung](#vor-der-ersten-verwendung).
- **D7:** SMF6.0A.
- Die neue Fassungsnummer ist auf der Platine aufgedruckt.

Umriss, Löcher und Lage aller Anschlüsse sind dieselben wie bei der V3.1.5; das Gehäuse hat dieselbe Form. Die Firmware der V3.1.5 schaltet die Infrarot-LEDs dieser Fassung nicht ein, und umgekehrt ist die Firmware dieser Fassung nicht für die V3.1.5 vorgesehen. Es gelten die Änderungen der [V3.1.5](../V3.1.5/README.md#deutsch) und der Fassungen davor, soweit sie hier nicht geändert sind.

Alle Werte sind gerechnet und an keiner Platine gemessen.

</details>

<details>
<summary><b>Was an der ersten Platine gemessen wird</b></summary>

| Messung | Wo | Erwartet (gerechnet) |
|---|---|---|
| Stromspitze durch U18 beim Senden | Spannung an R83 (1 Ω) | höchstens 0,21 A bei 38 kHz; U18 schaltet nicht ab |
| Ladezeit beim ersten IR_EN | Spannung an R83 und dahinter | die Begrenzung endet nach höchstens 4,4 ms |
| Stromspitze der LEDs bei 5,5 V | Spannung an R6 (15 Ω) und an R19, R21, R22, R23 (11 Ω) | höchstens 200 mA |
| Q1 überbrückt | Strom am Eingang, IR_FAULT | aus nach 5 bis 10 ms |
| Programm während eines Codes angehalten | IR_EN | endet nach der eingestellten Länge |
| Träger der Funkmodule bei Neustart, Absturz und hängender Firmware während einer Sendung | GDO0 (R85, R86) und ein Empfänger | kein Träger nach dem Zurücksetzen der Module; höchstens 5 s, wenn die Firmware hängt |
| LAN im Dauerbetrieb | gesendete und empfangene Pakete an beiden Enden, Fehlerzähler am Switch-Anschluss | keine Verbindungsabbrüche und keine verlorenen Pakete |
| Ruhewert und Rauschen der DMX-Strommessung | GPIO8 | im Ruhezustand etwa 25 mV |
| USB-Datenverbindung | Aufspielen der Firmware und Protokoll über USB-C, während die Platine über PoE versorgt wird | vollständig und ohne Fehler |

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`Multi-Controller-Pro_V3.1.6_schematic_sheets_A4.pdf`](schematic/Multi-Controller-Pro_V3.1.6_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`Multi-Controller-Pro_V3.1.6_schematic_overview_A3.pdf`](schematic/Multi-Controller-Pro_V3.1.6_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_Multi-Controller-Pro_V3.1.6_top.pdf`](manufacturing/Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild; auf dieser Fassung der Platine wurde die Firmware noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/Multi-Controller-Pro_V3.1.6_enclosure_open.png" alt="3D-Ansicht: Multi-Controller Pro V3.1.6 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
