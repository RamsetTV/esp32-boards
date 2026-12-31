<img src="../../../images/banner/usb-c-smart-plug-240.jpg" width="100%" alt="USB-C Smart Plug 240 V1.2.1">

<a name="usb-c-smart-plug-240-v12" id="usb-c-smart-plug-240-v12"></a>

# USB-C Smart Plug 240 V1.2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.2.1 is the current revision of the [USB-C Smart Plug 240](../README.md). Compared with [V1.0.0](../V1.0.0/README.md) it is cooled with stock parts: seven small heatsinks and a fan replace the milled heatsink, printed frames on the bottom side show the position of the heatsinks, and a flat enclosure leads the air along the heatsinks. New on the board are the supply and the control of the fan and one digital temperature sensor at each connector.

**As delivered up to 20 V and 5 A.** Above 22.5 V the output switches off (firmware 1.1.1). More than 20 V, up to 48 V, is possible with the setting "Allow more than 20 V", at own risk: a voltage change under load can destroy the switching transistor (calculated, not measured). A revision with a changed board is in preparation.

**A fan is required for the full current:** 30 × 30 mm, 5 V, with three wires (5 V, GND, speed signal), for example Sunon MF30060V1-1000U-G99, see [Heatsinks and fan](#heatsinks-and-fan). Without a turning fan the output switches off above 2.4 A.

It switches, measures and switches off on overload. It is not a complete protection device; what it does not protect against is listed under [What the Smart Plug protects against](#what-the-smart-plug-protects-against).

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.2.1</td><td align="center">2026‑12‑30</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d.png" alt="3D view of the USB-C Smart Plug 240 V1.2.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d_top.png" width="100%" alt="Top side of the USB-C Smart Plug 240 V1.2.1, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d_bottom.png" width="100%" alt="Bottom side of the USB-C Smart Plug 240 V1.2.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_top.png" width="100%" alt="Top side of the bare board USB-C Smart Plug 240 V1.2.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_bottom.png" width="100%" alt="Bottom side of the bare board USB-C Smart Plug 240 V1.2.1, seen from below, rendered from the Gerber files"></td>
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
> - **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Smart Plug no longer switches off (calculated, not measured). As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies. A revision with a changed board is in preparation. [Details](#notes-on-operation)
> - **Voltage change to 28 V or 48 V while the output is on:** under load or with large capacitors at the output it can overload the switching transistor in the same way (calculated, not measured). As delivered, the output therefore switches off above 22.5 V, and the board works up to 20 V and 5 A. More than 20 V only with the setting "Allow more than 20 V" and at own risk. The first change of the voltage is not fully covered; a power supply with at most 20 V avoids it. [Details](#notes-on-operation)
> - **Unplugging:** at voltages up to 48 V it is recommended to switch the Smart Plug off in Home Assistant before unplugging. [Details](#notes-on-operation)
> - **Heatsinks:** they must not touch the board. [Details](#notes-on-operation)
> - **Air flow:** the grille above the fan and the slots in the long side must not be covered. [Details](#notes-on-operation)

<details>
<summary><b>Full description</b></summary>

V1.2.1 is the current revision of the [USB-C Smart Plug 240](../README.md). Compared with [V1.0.0](../V1.0.0/README.md) it is cooled with stock parts: seven small heatsinks and a fan replace the milled heatsink, printed frames on the bottom side show the position of the heatsinks, and a flat enclosure leads the air along the heatsinks. New on the board are the supply and the control of the fan and one digital temperature sensor at each connector. The power path and the USB lines are the same as in V1.0.0. The USB-C Smart Plug 240 is plugged in between a USB-C power supply and a device. It switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 48 V and 5 A (240 W), the Extended Power Range (EPR). The USB data lines including the USB 3 pairs are passed through. The board needs seven small heatsinks and a fan.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision. No parts are shown.*

</details>

**Former name:** up to revision V1.2.0 this board was called USB-C Guard 240.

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
<sub>*1 The circuit and the pin assignment of the semiconductors and connectors are checked against the datasheets. Not all resistors and capacitors have been checked individually.</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness and 1 oz copper. This board is 1.0 mm thick with 1 oz outside; the limits were checked in the Gerber files, and none of them depends on the thickness. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. The smallest distance between the copper ring of a via and a track of another net is 0.099 mm. JLCPCB states 0.09 mm for track spacing and 0.10 mm for pad to track; it does not state which value applies to the ring of a via. The reported gaps below 0.09 mm are between copper of the same net. To be selected for the order: 1.0 mm thickness, see the [manufacturing page](manufacturing/README.md).</sub><br>
<sub>*3 Calculated with a simplified model, not measured. According to the calculation the firmware permits at least 4.5 A at 25 °C ambient temperature with the fan running; more is possible after a measurement of the connectors.</sub><br>
<sub>*4 Checked with the 3D model: no contact between the enclosure and the parts. The part bodies are taken from the design data, not from the 3D export of the finished board.</sub><br>
<sub>*5 Compiled and simulated on a computer, not checked on hardware.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Voltage | as delivered up to 20 V; with the setting "Allow more than 20 V" up to 48 V (EPR), at own risk; negotiated by the power supply and the device |
| Largest current | 5 A (design value, not measured) |
| Continuous current | at least 4.5 A at 25 °C ambient temperature with the fan running until the connectors have been measured, target 5 A, calculated, not measured; the conditions are in the section "Current and temperature" |
| USB data | 5 Gbit/s (USB 3.2 Gen 1), design target, not measured; all USB 3 pairs, D+/D− and SBU are passed through |
| Additional voltage drop | about 0.26 V at 5 A (calculated) |
| Switch | two MOSFETs BSC040N10NS5 (100 V) in series with opposite directions, isolated gate driver VOM1271T, additional fast turn-off |
| Measurement | INA237 with a measuring resistor of 2 mΩ; voltage on both sides |
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered |
| Supply of the electronics | from the side that carries voltage; converter LMR36506 for 3.3 V |
| Own consumption | about 0.15 W with the output off, about 1.1 W with the output on and no load (most of it for the fan); at 48 V input, calculated with an assumed average current of the Wi-Fi connection, not measured |
| PCB | 80 × 30 mm, 1.0 mm thick, 4 copper layers, controlled impedance with the stackup JLC04101H-3313, filled and capped vias under the two MOSFETs, all parts on the top side; the bottom side carries the heatsinks; the antenna of the ESP module extends beyond the long edge |
| Number of parts | 88 surface-mounted parts and 9 bare copper pads (6 for programming, 3 for measuring) |
| Enclosure | 118.9 × 41.5 × 18.4 mm without the plug, with heatsinks and fan |
| Cooling | 5 heatsinks 14 × 14 × 10 mm and 2 heatsinks 8.8 × 8.8 × 5 mm on the bottom side, insulated with thermal pads of 1.5 mm; fan 30 × 30 × 6.5 to 7.5 mm, 5 V, three wires; fitted by hand, see [Heatsinks and fan](#heatsinks-and-fan) |
| Fan control | by the firmware with about 4.8 to 5 V while the output is on, full speed from 4 A; the fan rests while the output is off and the connectors are cool; without a running firmware the fan runs at almost full speed |

## Current and temperature

The board with its seven heatsinks and its fan is designed for a continuous current of 5 A. **Until both connectors have been measured on a real board, the firmware permits 5 A continuously only under favourable conditions.** It keeps the connectors below 70 °C even if the connected device or power supply takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, see [Continuous current](#continuous-current). The limit may only be raised by a firmware update after both connectors have been measured on the first board; 5 A up to about 35 °C are expected then.

Two digital temperature sensors (TMP112), one next to each connector, monitor the connectors. The firmware estimates the temperature of the contacts from the sensors and the current and switches off at 70 °C. Both sensors also switch off through the hardware line, without the help of the firmware. According to the calculation the contacts stay below 85 °C in this case, even if the connected device takes no heat from them.

<details>
<summary><b>Current and temperature: Notes</b></summary>

The board with its seven heatsinks and its fan is designed for a continuous current of 5 A. **Until both connectors have been measured on a real board, the firmware permits 5 A continuously only under favourable conditions.** It keeps the connectors below 70 °C even if the connected device or power supply takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, see [Continuous current](#continuous-current). The limit may only be raised by a firmware update after both connectors have been measured on the first board; 5 A up to about 35 °C are expected then. If the fan stands still or is not connected, the output switches off earlier, at roughly 2.4 A at 25 °C (estimate). All values are calculated with assumptions about the contacts and the air flow, not measured. The board is not intended for operation without the heatsinks. More than 3 A also requires a USB-C cable rated for 5 A (with an e-marker).

</details>

## What the Smart Plug protects against

Design values, not measured. The thresholds and reactions are listed under [Protective functions](#protective-functions).

| Hazard | Protection |
|---|---|
| Current too high | yes: switches off above 5.15 A after 1 s; needs the running firmware |
| Short circuit during operation | **no**: the Smart Plug switches off from 8 A, but the switching transistor can be destroyed before; see the notes on operation |
| Voltage too high | yes: switches off from about 22.5 V as delivered, with "Allow more than 20 V" from about 52 V. The device receives the higher voltage for the short time until then |
| Hot connectors | yes: switches off at an estimated 70 °C; needs the running firmware, and in addition two temperature sensors switch off in hardware |
| Current from the device back into the power supply | only while the output is off. While it is on, current flows in both directions, within the same limits |
| Short circuit, overload or large capacitors when switching on | **no** above 5 V: the switching transistor can be overloaded and then conduct permanently (calculated: critical from about 12 V). As delivered the output switches on only at 5 V |
| Voltage change to 28 V or 48 V under load or with large capacitors | **not completely**: as delivered the output switches off above 22.5 V, but the first change can already overload the switching transistor, which then conducts permanently (calculated) |
| Short circuit at a source without current limit | **no**: the switch can be damaged. There is no fuse |
| Voltage spikes and electrostatic discharge | **no**: the Smart Plug switches off, it does not limit spikes |
| Faults on the data, CC and SBU lines, for example from moisture in the connector | **no**: these lines are passed through and stay connected while the output is off |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C receptacle Hirose CX90B2-24P | side A, input or output |
| J2 | USB-C plug GCT USB4155-03-C | side B, input or output |
| J3 | three solder holes, pitch 2.0 mm | fan: 5 V (+), GND (-), speed signal (T) |
| LED1 | LED | status |
| TP1 to TP6 | programming pads | GND, 3V3, EN, IO9, RX, TX, pitch 2.54 mm, on the top side |
| TP7 to TP9 | measuring pads | gate, common source of the MOSFETs, supply of the converter |

Only the designators of connectors, integrated circuits, measuring pads and the LED are printed on the board, as far as there is space. The programming pads carry their function. The assembly drawing contains all designators.

## Details

<a name="heatsinks-and-fan" id="heatsinks-and-fan"></a>

<details>
<summary><b>Heatsinks and fan</b></summary>

The heatsinks, the thermal pads and the fan are stock parts. They are not part of the machine assembly and are fitted by hand.

| Part | Quantity | Type | Source |
|---|---|---|---|
| Heatsink 14 × 14 × 10 mm, black, with pins | 5 | XSD XSD1690-058 | LCSC [C286230](https://www.lcsc.com/product-detail/C286230.html); same dimensions: Fischer Elektronik ICK S 14 x 14 x 10 (RS 674-4793, Bürklin, Farnell) |
| Heatsink 8.8 × 8.8 × 5 mm, black, with pins | 2 | F12-04-05 | LCSC [C5250879](https://www.lcsc.com/product-detail/C5250879.html) |
| Fan 30 × 30 × 6.5 mm, 5 V, at most 0.129 A, three wires with speed signal | 1 | Sunon MF30060V1-1000U-G99 | electronics distributors. Its wires are only 60 mm long and have to be extended to about 120 mm |
| Alternative: fan 30 × 30 × 7.5 mm, 5 V, typically 0.13 A, at most 0.20 A, three wires, 300 mm long | 1 | Same Sky CFM-3007CF-085-264-20 | electronics distributors. **Limitation:** the supply of the fan on the board assures only about 0.17 A. If a fan draws more, its voltage falls, and the firmware reports a fan fault and applies the lower limit of 2.4 A. According to the calculation up to 0.1 A less continuous current than with the Sunon fan |
| Thermal pad, 1.5 mm thick, at least 3 W/mK, soft; 5 pieces of 13 × 8 mm and 2 pieces of 7.8 × 7.8 mm are cut with scissors | 1 sheet | NDST NDST-CP120-T300-1.5T | LCSC [C2837505](https://www.lcsc.com/product-detail/C2837505.html), electronics and PC shops |

The frames printed on the bottom side show the position of the heatsinks. Under the large heatsinks the thermal pad covers only the field marked `PAD 13X8 MM`; the other part of the frame lies above the USB pairs, and a pad there would change their impedance. The heatsinks have no electrical connection. The side of the fan with the struts, which is the outlet, faces the floor of the enclosure: the fan blows into the enclosure. Its wires are put into the three holes of J3 from the bottom side and soldered on the top side before the lid is fitted: `+` is 5 V (red), `-` is GND (black), `T` is the speed signal (yellow). The connector of the fan is cut off. With the speed signal the firmware finds the fan by itself at the first start and reports a fan that has stopped in Home Assistant. With a fan with two wires or without a fan the limit of 2.4 A applies.

### Continuous current

| Ambient temperature | Permitted today, fan running | Permitted today, fan standing still | Expected after the measurement, fan running | Expected after the measurement, fan standing still |
|---|---|---|---|---|
| 20 °C | 4.8 A | 2.6 A | 5.0 A | 3.3 A |
| 25 °C | 4.5 A | 2.4 A | 5.0 A | 3.0 A |
| 30 °C | 4.3 A | 2.1 A | 5.0 A | 2.7 A |
| 35 °C | 3.9 A | 1.8 A | 5.0 A | 2.3 A |
| 40 °C | 3.6 A | 1.5 A | 4.7 A | 1.9 A |

**All values are calculated, not measured.** They are based on assumptions: 48 K/W between a contact and the solder pads and 50 mΩ for each contact. The columns "fan standing still" are a rough estimate: they assume that 30 % of the cooling by the air remains, and the real current can be clearly lower. The temperature rule switches off in time in any case. The columns "today" apply to this case: the connected device or power supply takes no heat from the contacts, the fan reaches 70 % of its speed, and 30 % of the inlet is covered. A thick cable plug above the grille reduces the values by about 0.1 A. Under better conditions the firmware permits more, at most 5 A. Above these currents the output switches off before a connector reaches 70 °C. The measurement of both connectors on the first board is mandatory before the limit is raised. The columns "after the measurement" only apply when it has confirmed the expected heating; the procedure is in the [README of the firmware](firmware/README.md#after-the-measurement). More than 5 A and more than 70 °C are not permitted afterwards either.

</details>

<a name="protective-functions" id="protective-functions"></a>

<details>
<summary><b>Protective functions</b></summary>

| Event | Reaction (design values, not measured) |
|---|---|
| Overcurrent | more than 5.15 A, without a turning fan more than 2.4 A, for longer than 1 s: shutdown by the firmware |
| Short circuit | from 8 A in either direction: the INA237 switches off through a hardware line and stores the fault; the firmware sets the limit at the start. This does not protect the switching transistor, see the notes on operation |
| Overvoltage, first stage | as delivered 22.5 V, with the setting "Allow more than 20 V" 52.0 V: INA237, through the same hardware line |
| Overvoltage, second stage | 52.35 to 56.04 V (calculated, including tolerances): TPS3700, independent of the firmware |
| Overheating | shutdown by the firmware at an estimated connector temperature of 70 °C; the output switches on again after cooling down. After the third switch-off of this kind, each less than 2 hours after the one before, the output stays off until it is switched on again in Home Assistant or the Smart Plug is unplugged and plugged in again. |
| Hot connector, in hardware | the two TMP112 switch off through the hardware line; their limit falls with the current from 72 °C to 45 °C at 5.15 A. The firmware sets it and follows the current; it always assumes the highest heating of the contacts |
| Standstill of the fan | reported in Home Assistant by means of the speed signal; after about 10 seconds the limit of 2.4 A applies, and a higher current is switched off |
| Failure of a temperature sensor | shutdown by the firmware within 0.5 s |
| Restart of the firmware | the output is off |
| Crash of the firmware | the restarted program switches the output off at its very beginning, after about half a second (estimate); until then the hardware limits apply |
| Firmware stands still while the output is on | a watchdog in the ESP32 with its own clock resets it after about 3 s, the output goes off; until then the limits set last in the hardware apply |

The Smart Plug does not limit the current; it switches off. The power supply has to limit its current itself, as USB Power Delivery supplies do. Before the shutdown, the capacitors in the power supply discharge through the switch. A short circuit can therefore damage the switch, which may then no longer disconnect; see the notes on operation. The shutdown disconnects the device from the power supply. It does not limit voltage spikes. After a stored fault the output stays off until it is switched on again in Home Assistant or the connection is unplugged and plugged in again. Exception: the fault "more than 20 V" is released only by the button "Confirm voltage fault".

</details>

<a name="notes-on-operation" id="notes-on-operation"></a>

<details>
<summary><b>Notes on operation</b></summary>

- **Switching on:** The firmware is designed to switch on only when exactly one side carries voltage and this voltage is at most 22 V. After that the devices can negotiate a higher voltage: as delivered up to 20 V, with the setting "Allow more than 20 V" up to 48 V.
- **Setting "Switch on only at 5 V":** as delivered it is on (firmware 1.1.1). The output then switches on only at 5 V; if the power supply has kept a higher voltage, the Smart Plug has to be unplugged and plugged in again first. If the setting is turned off, the output can be switched on again at any time, but a power supply that has kept a higher voltage passes it on at once, with the risk described in the next point. After an update from firmware 1.1.0 it stays off if it was off; it then has to be turned on once.
- **Switching on above 5 V:** while the output voltage rises, the switching transistor carries voltage and current at the same time. From about 12 V a short circuit or an overload can overload it. At 20 V a load of more than about 5 A or capacitors of more than about 200 µF at the output are already critical. The transistor can then conduct permanently, and the Smart Plug no longer switches off. The values are calculated for a warm board and a power supply that does not limit its current; nothing has been measured. At 5 V all these cases stay within the limits of the transistor. As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies. A revision with a changed board is in preparation.
- **Voltage change up to 21 V while the output is on:** in usual operation the load on the switching transistor stays far below its limit. A higher load is possible if a device keeps drawing its full current while the voltage rises. This is allowed within a PPS range; between fixed voltages the USB PD specification requires the device to reduce its current to 0.5 A first. If full current, large capacitors (1000 µF), a warm board (80 °C) and the most unfavourable tolerances come together, up to about 95 % of the limit curve of the transistor can be reached; about 60 % is recommended for a warm board. Calculated, not measured.
- **Short circuit while the output is on:** the Smart Plug does not protect against this. The capacitors at the output of the power supply discharge through the switching transistor before the Smart Plug can switch off. By calculation, the transistor stays within its limits in usual operation with a power supply of up to about 4700 µF at 20 V, up to about 1000 µF at 28 V and up to about 47 µF at 48 V; this applies up to 60 °C on the board and with a cable of about 1 m, where the cable and the power supply together have at least 0.12 Ω. With a shorter or thicker cable the limit is lower. On a hot board and with unfavourable component tolerances it is much lower. Above the limit, a short circuit can destroy the transistor. The transistor can then conduct permanently, and the Smart Plug no longer switches off. All values are calculated, not measured.
- **Setting "Allow more than 20 V":** off as delivered. Above 22.5 V the measuring device INA237 then switches off without the program flow of the firmware, at the latest about 5 ms after it sees this voltage. The INA237 measures at the receptacle; if the power supply is at the plug, it measures the output, which rises more slowly, and the switch-off follows later. The fault stays stored, also after a restart or a power failure. It is released only by the button "Confirm voltage fault"; afterwards the output has to be switched on again. A power supply and a device that both support more than 20 V (EPR) negotiate it on their own; as delivered the output then switches off and stays off. At a power supply that already supplies more than 22 V the output stays off in every case. Power supplies for 20 V supply at most 21.0 V (+5 %), with PPS at most 22.05 V; the switch-off lies between 22.35 and 22.65 V with the errors of the INA237 (calculated from the datasheet).
- **What the limit does not cover:** the first change of the voltage is faster than the switch-off. Calculated for the most unfavourable gate driver, a warm board and the fastest rise that USB Power Delivery permits, not measured:

  | Voltage change | Load | Switching transistor |
  |---|---|---|
  | 5 V to 28 V | 0.5 A | within its limits |
  | 5 V to 28 V | 3 A | can be overloaded |
  | 5 V to 48 V | 0.5 A | can be overloaded |
  | 20 V to 48 V | 0.5 A and 100 µF | within its limits |
  | 20 V to 48 V | 3 A | can be overloaded |

- **Unplugging:** at voltages up to 48 V it is recommended to switch the Smart Plug off in Home Assistant before unplugging. The contacts are then separated without load current, which reduces their wear. The Smart Plug can nevertheless be unplugged at any time, like any other USB-C connection.
- **Cooling:** the board needs all seven heatsinks and the fan. The heatsinks must not touch the board; the thermal pads lie only in the marked fields, not on the USB pairs. The grille above the fan and the slots in the long side must not be covered. Dust reduces the air flow, so the grille should be cleaned from time to time. The Smart Plug should rest on a surface, so that its weight does not hang on the plug.
- **Adapter from receptacle to plug:** the USB Type-C specification does not define this kind of adapter. The Smart Plug adds a voltage drop to that of the cable, about 0.26 V at 5 A (calculated). Short cables are recommended for high currents.

</details>

<a name="pin-assignment-esp32-c3" id="pin-assignment-esp32-c3"></a>

<details>
<summary><b>Pin assignment (ESP32-C3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | Voltage on side A | voltage divider, ADC input |
| 1 | Voltage on side B | voltage divider, ADC input |
| 2 | Fan supply on | strapping pin, pull-up 10 kΩ: the fan runs without firmware; also switches the current limiter of the fan supply (0.4 A) |
| 3 | Shutdown signal | input, low = the hardware has switched off |
| 4 | Fan speed | PWM, filtered; sets the voltage of the fan |
| 5 | Status LED | dimmable (PWM) |
| 7 | Tachometer of the fan | input with internal pull-up, 1 kΩ in series |
| 8 | not used | strapping pin, pull-up 10 kΩ |
| 9 | Programming pad IO9 | strapping pin, pull-up 10 kΩ; low at the start = download mode |
| 10 | Gate driver | high = output on; a pull-down resistor keeps the output off |
| 18, 19 | I²C data, clock | measuring device INA237, address 0x40; temperature sensors, addresses 0x48 and 0x49 |
| 20, 21 | UART0 RX, TX | programming pads |

All other GPIOs are not connected.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (6)</b></summary>

- No value on this page has been measured. On the first build the temperatures of both connectors under load, the shutdown times, the accuracy of the measurement, the USB data rate and the Wi-Fi range are to be checked.
- Firmware: compiled and simulated on a computer; it has not run on a board yet. The functions described here require it.
- Enclosure: 3D-printed, status design, not verified by a print.
- The continuous current of 5 A has to be confirmed by measuring the temperatures of both connectors. Until then the strict limits of the firmware must not be changed.
- The stock of the heatsinks, of the fan and of the thermal pad is to be checked before an order is placed.
- At the time of the design JLCPCB had no stock of the plug J2. Its availability is to be checked before an order is placed.

</details>

<a name="changes-compared-with-v11" id="changes-compared-with-v11"></a>

## Changes compared with V1.2.0

- The board carries the new name: `SMART PLUG 240 V1.2.1`.
- Manufacturing data and schematic use the new name.
- The capacitor C21 is connected directly to the supply pin of the voltage monitor U5 (pin 5) by a short track on the top side. The track length is about 4 mm. In V1.2.0 it is 62 mm. Both lengths are calculated from the board data.
- Firmware 1.1.1: "Switch on only at 5 V" is on as delivered; "Switch-on protection" shows the state in plain words.
- Firmware 1.1.1: as delivered the output switches off above 22.5 V; more than 20 V only with the setting "Allow more than 20 V".

The circuit, the parts, their positions and the remaining copper are the same as in [V1.2.0](../V1.2.0/README.md). The files of the enclosure are the same. The firmware here is newer (1.1.1); V1.2.0 contains firmware 1.1.0.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([PDF](schematic/USB-C-Smart-Plug-240_V1.2.1_schematic_sheets_A4.pdf)) and the overview in A3 with all parts arranged as on the board ([PDF](schematic/USB-C-Smart-Plug-240_V1.2.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [PDF](manufacturing/Assembly_USB-C-Smart-Plug-240_V1.2.1_top.pdf) |
| [`enclosure/`](enclosure/README.md) | Print files and source files of the 3D-printed enclosure |
| [`firmware/`](firmware/README.md) | ESPHome configuration, own component and ready-made firmware images |

<a href="enclosure/README.md"><img src="enclosure/USB-C-Smart-Plug-240_V1.2.1_enclosure_assembled.png" alt="3D view of the USB-C Smart Plug 240 V1.2.1 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="usb-c-smart-plug-240-v12-1" id="usb-c-smart-plug-240-v12-1"></a>

# USB-C Smart Plug 240 V1.2.1

Die V1.2.1 ist die aktuelle Fassung des [USB-C Smart Plug 240](../README.md#deutsch). Gegenüber der [V1.0.0](../V1.0.0/README.md#deutsch) wird sie mit handelsüblichen Teilen gekühlt: Sieben kleine Kühlkörper und ein Lüfter ersetzen den gefrästen Kühlkörper, aufgedruckte Rahmen auf der Unterseite zeigen die Lage der Kühlkörper, und ein flaches Gehäuse führt die Luft an den Kühlkörpern entlang.

**Im Lieferzustand bis 20 V und 5 A.** Über 22,5 V schaltet der Ausgang ab (Firmware 1.1.1). Mehr als 20 V, bis 48 V, sind mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) möglich, auf eigenes Risiko: Ein Spannungssprung unter Last kann den Schalttransistor zerstören (gerechnet, nicht gemessen). Eine Fassung mit geänderter Platine ist in Arbeit.

**Für den vollen Strom ist ein Lüfter nötig:** 30 × 30 mm, 5 V, mit drei Drähten (5 V, GND, Drehzahlsignal), zum Beispiel Sunon MF30060V1-1000U-G99, siehe [Kühlkörper und Lüfter](#kühlkörper-und-lüfter). Ohne laufenden Lüfter schaltet der Ausgang über 2,4 A ab.

Er schaltet, misst und schaltet bei Überlast ab. Ein vollständiger Schutz ist er nicht; wovor er nicht schützt, steht unter [Wovor der Smart Plug schützt](#wovor-der-smart-plug-schützt).

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.2.1</td><td align="center">30.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d.png" alt="3D-Ansicht des USB-C Smart Plug 240 V1.2.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d_top.png" width="100%" alt="Oberseite des USB-C Smart Plug 240 V1.2.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_3d_bottom.png" width="100%" alt="Unterseite des USB-C Smart Plug 240 V1.2.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_top.png" width="100%" alt="Oberseite der unbestückten Platine USB-C Smart Plug 240 V1.2.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.2.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine USB-C Smart Plug 240 V1.2.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko. Eine Fassung mit geänderter Platine ist in Arbeit. [Einzelheiten](#hinweise-zum-betrieb)
> - **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Unter Last oder mit großen Kondensatoren am Ausgang kann er den Schalttransistor ebenso überlasten (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb über 22,5 V ab, und die Platine arbeitet bis 20 V und 5 A. Mehr als 20 V nur mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) und auf eigenes Risiko. Der erste Spannungssprung ist nicht vollständig abgedeckt; ein Netzteil mit höchstens 20 V vermeidet ihn. [Einzelheiten](#hinweise-zum-betrieb)
> - **Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Smart Plug vor dem Abziehen in Home Assistant auszuschalten. [Einzelheiten](#hinweise-zum-betrieb)
> - **Kühlkörper:** Sie dürfen die Platine nicht berühren. [Einzelheiten](#hinweise-zum-betrieb)
> - **Luftstrom:** Das Gitter über dem Lüfter und die Schlitze an der Längsseite dürfen nicht verdeckt sein. [Einzelheiten](#hinweise-zum-betrieb)

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die V1.2.1 ist die aktuelle Fassung des [USB-C Smart Plug 240](../README.md#deutsch). Gegenüber der [V1.0.0](../V1.0.0/README.md#deutsch) wird sie mit handelsüblichen Teilen gekühlt: Sieben kleine Kühlkörper und ein Lüfter ersetzen den gefrästen Kühlkörper, aufgedruckte Rahmen auf der Unterseite zeigen die Lage der Kühlkörper, und ein flaches Gehäuse führt die Luft an den Kühlkörpern entlang. Neu auf der Platine sind die Versorgung und die Steuerung des Lüfters und je ein digitaler Temperaturfühler an beiden Steckverbindern. Der Strompfad und die USB-Leitungen sind gleich wie bei der V1.0.0. Der USB-C Smart Plug 240 wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt. Er schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet. Die Platine braucht sieben kleine Kühlkörper und einen Lüfter.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung. Bauteile sind nicht dargestellt.*

</details>

**Früherer Name:** Bis zur Fassung V1.2.0 hieß diese Platine USB-C Guard 240.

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
<sub>*1 Schaltung und Pinbelegung der Halbleiter und Steckverbinder sind gegen die Datenblätter geprüft. Widerstände und Kondensatoren sind nicht alle einzeln geprüft.</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke und 1 oz Kupfer. Diese Platine ist 1,0 mm dick mit 1 oz außen; die Grenzwerte sind an den Gerber-Dateien geprüft, keiner davon hängt von der Dicke ab. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Der kleinste Abstand zwischen dem Kupferring eines Vias und einer Leiterbahn eines anderen Netzes beträgt 0,099 mm. JLCPCB nennt 0,09 mm für den Abstand von Leiterbahnen und 0,10 mm für Pad zu Leiterbahn; welcher Wert für den Ring eines Vias gilt, nennt JLCPCB nicht. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Für die Bestellung zu wählen: 1,0 mm Dicke, siehe [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Mit einem vereinfachten Modell gerechnet, nicht gemessen. Nach der Rechnung lässt die Firmware mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A zu; nach einer Messung der Steckverbinder ist mehr möglich.</sub><br>
<sub>*4 Am 3D-Modell geprüft: keine Berührung zwischen Gehäuse und Bauteilen. Die Bauteilkörper stammen aus den Entwurfsdaten, nicht aus dem 3D-Export der fertigen Platine.</sub><br>
<sub>*5 Übersetzt und am Rechner simuliert, nicht auf Hardware geprüft.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| Spannung | im Lieferzustand bis 20 V; mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) bis 48 V (EPR), auf eigenes Risiko; ausgehandelt von Netzteil und Gerät |
| Größter Strom | 5 A (Entwurfswert, nicht gemessen) |
| Dauerstrom | mindestens 4,5 A bei 25 °C Umgebungstemperatur mit laufendem Lüfter, bis die Steckverbinder gemessen sind, Ziel 5 A, gerechnet, nicht gemessen; die Bedingungen stehen im Abschnitt „Strom und Temperatur“ |
| USB-Daten | 5 Gbit/s (USB 3.2 Gen 1), Entwurfsziel, nicht gemessen; alle USB-3-Paare, D+/D− und SBU werden durchgeleitet |
| Zusätzlicher Spannungsabfall | etwa 0,26 V bei 5 A (gerechnet) |
| Schalter | zwei gegensinnig in Reihe geschaltete MOSFETs BSC040N10NS5 (100 V), getrennter Gate-Treiber VOM1271T, zusätzliche schnelle Abschaltung |
| Messung | INA237 mit einem Messwiderstand von 2 mΩ; Spannung auf beiden Seiten |
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet |
| Versorgung der Elektronik | aus der Seite, die Spannung führt; Wandler LMR36506 für 3,3 V |
| Eigenverbrauch | etwa 0,15 W bei ausgeschaltetem Ausgang, etwa 1,1 W bei eingeschaltetem Ausgang ohne Last (davon das meiste für den Lüfter); bei 48 V am Eingang, berechnet mit einem angenommenen mittleren Strom der WLAN-Verbindung, nicht gemessen |
| Leiterplatte | 80 × 30 mm, 1,0 mm dick, 4 Kupferlagen, kontrollierte Impedanz mit dem Lagenaufbau JLC04101H-3313, gefüllte und verschlossene Vias unter den beiden MOSFETs, alle Bauteile auf der Oberseite; die Unterseite trägt die Kühlkörper; die Antenne des ESP-Moduls steht über die Längskante hinaus |
| Anzahl der Bauteile | 88 oberflächenmontierte Bauteile und 9 blanke Kupferflächen (6 zum Programmieren, 3 zum Messen) |
| Gehäuse | 118,9 × 41,5 × 18,4 mm ohne den Stecker, mit Kühlkörpern und Lüfter |
| Kühlung | 5 Kühlkörper 14 × 14 × 10 mm und 2 Kühlkörper 8,8 × 8,8 × 5 mm auf der Unterseite, isoliert mit Wärmeleitpads von 1,5 mm; Lüfter 30 × 30 × 6,5 bis 7,5 mm, 5 V, drei Drähte; von Hand angebracht, siehe [Kühlkörper und Lüfter](#kühlkörper-und-lüfter) |
| Lüftersteuerung | durch die Firmware mit etwa 4,8 bis 5 V bei eingeschaltetem Ausgang, volle Drehzahl ab 4 A; bei ausgeschaltetem Ausgang und kühlen Steckverbindern ruht der Lüfter; ohne laufende Firmware läuft er mit fast voller Drehzahl |

## Strom und Temperatur

Die Platine ist mit ihren sieben Kühlkörpern und ihrem Lüfter für einen Dauerstrom von 5 A ausgelegt. **Bis beide Steckverbinder an einer echten Platine gemessen sind, lässt die Firmware 5 A dauernd nur unter günstigen Bedingungen zu.** Die Steckverbinder bleiben auch dann unter 70 °C, wenn das angeschlossene Gerät oder Netzteil den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, siehe [Dauerstrom](#dauerstrom). Die Grenze darf erst durch ein Firmware-Update angehoben werden, nachdem beide Steckverbinder am ersten Aufbau gemessen sind; erwartet werden dann 5 A bis etwa 35 °C.

Zwei digitale Temperaturfühler (TMP112), je einer neben jedem Steckverbinder, überwachen die Steckverbinder. Die Firmware schätzt die Temperatur der Kontakte aus den Fühlern und dem Strom und schaltet bei 70 °C ab. Beide Fühler schalten außerdem über die Hardware-Leitung ab, ohne Mitwirkung der Firmware. Nach der Rechnung bleiben die Kontakte dabei unter 85 °C, auch wenn das angeschlossene Gerät ihnen keine Wärme abnimmt.

<details>
<summary><b>Strom und Temperatur: Anmerkungen</b></summary>

Die Platine ist mit ihren sieben Kühlkörpern und ihrem Lüfter für einen Dauerstrom von 5 A ausgelegt. **Bis beide Steckverbinder an einer echten Platine gemessen sind, lässt die Firmware 5 A dauernd nur unter günstigen Bedingungen zu.** Die Steckverbinder bleiben auch dann unter 70 °C, wenn das angeschlossene Gerät oder Netzteil den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, siehe [Dauerstrom](#dauerstrom). Die Grenze darf erst durch ein Firmware-Update angehoben werden, nachdem beide Steckverbinder am ersten Aufbau gemessen sind; erwartet werden dann 5 A bis etwa 35 °C. Steht der Lüfter still oder ist er nicht angeschlossen, schaltet der Ausgang früher ab, bei 25 °C grob geschätzt bei 2,4 A. Alle Werte sind mit Annahmen zu den Kontakten und zum Luftstrom gerechnet, nicht gemessen. Die Platine ist nicht für den Betrieb ohne die Kühlkörper vorgesehen. Mehr als 3 A erfordern außerdem ein USB-C-Kabel für 5 A (mit E-Marker).

</details>

## Wovor der Smart Plug schützt

Auslegungswerte, nicht gemessen. Die Schwellen und Reaktionen stehen unter „Schutzfunktionen“.

| Gefahr | Schutz |
|---|---|
| Zu hoher Strom | ja: schaltet über 5,15 A nach 1 s ab; braucht die laufende Firmware |
| Kurzschluss im Betrieb | **nein**: Der Smart Plug schaltet ab 8 A ab, der Schalttransistor kann aber vorher zerstört werden; siehe die Hinweise zum Betrieb |
| Zu hohe Spannung | ja: schaltet im Lieferzustand ab etwa 22,5 V ab, mit „Allow more than 20 V“ ab etwa 52 V. Bis dahin liegt die höhere Spannung für kurze Zeit am Gerät an |
| Heiße Steckverbinder | ja: schaltet bei geschätzten 70 °C ab; braucht die laufende Firmware, zusätzlich schalten zwei Temperaturfühler in Hardware ab |
| Strom vom Gerät zurück in das Netzteil | nur bei ausgeschaltetem Ausgang. Bei eingeschaltetem Ausgang fließt Strom in beide Richtungen, mit denselben Grenzen |
| Kurzschluss, Überlast oder große Kondensatoren beim Einschalten | **nein** über 5 V: Der Schalttransistor kann überlastet werden und danach dauerhaft leiten (gerechnet: kritisch ab etwa 12 V). Im Lieferzustand schaltet der Ausgang nur bei 5 V ein |
| Spannungssprung auf 28 V oder 48 V unter Last oder mit großen Kondensatoren | **nicht vollständig**: Im Lieferzustand schaltet der Ausgang über 22,5 V ab, aber schon der erste Sprung kann den Schalttransistor überlasten, der danach dauerhaft leitet (gerechnet) |
| Kurzschluss an einer Quelle ohne Strombegrenzung | **nein**: Der Schalter kann beschädigt werden. Eine Sicherung ist nicht vorhanden |
| Spannungsspitzen und elektrostatische Entladung | **nein**: Der Smart Plug schaltet ab, er begrenzt keine Spitzen |
| Fehler auf den Daten-, CC- und SBU-Leitungen, zum Beispiel durch Feuchte im Stecker | **nein**: Diese Leitungen sind durchgeleitet und bleiben auch bei ausgeschaltetem Ausgang verbunden |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C-Buchse Hirose CX90B2-24P | Seite A, Ein- oder Ausgang |
| J2 | USB-C-Stecker GCT USB4155-03-C | Seite B, Ein- oder Ausgang |
| J3 | drei Lötlöcher, Raster 2,0 mm | Lüfter: 5 V (+), GND (-), Drehzahlsignal (T) |
| LED1 | LED | Status |
| TP1 bis TP6 | Programmierflächen | GND, 3V3, EN, IO9, RX, TX, Raster 2,54 mm, auf der Oberseite |
| TP7 bis TP9 | Messflächen | Gate, gemeinsame Source der MOSFETs, Versorgung des Wandlers |

Auf der Platine sind nur die Bezeichner der Steckverbinder, der integrierten Schaltungen, der Messflächen und der LED gedruckt, soweit Platz vorhanden ist. Die Programmierflächen tragen ihre Funktion. Der Bestückungsplan enthält alle Bezeichner.

## Einzelheiten

<a name="kühlkörper-und-lüfter" id="kühlkörper-und-lüfter"></a>

<details>
<summary><b>Kühlkörper und Lüfter</b></summary>

Die Kühlkörper, die Wärmeleitpads und der Lüfter sind handelsübliche Teile. Sie gehören nicht zur maschinellen Bestückung und werden von Hand angebracht.

| Teil | Anzahl | Typ | Bezugsquelle |
|---|---|---|---|
| Kühlkörper 14 × 14 × 10 mm, schwarz, mit Stiften | 5 | XSD XSD1690-058 | LCSC [C286230](https://www.lcsc.com/product-detail/C286230.html); gleiche Maße: Fischer Elektronik ICK S 14 x 14 x 10 (RS 674-4793, Bürklin, Farnell) |
| Kühlkörper 8,8 × 8,8 × 5 mm, schwarz, mit Stiften | 2 | F12-04-05 | LCSC [C5250879](https://www.lcsc.com/product-detail/C5250879.html) |
| Lüfter 30 × 30 × 6,5 mm, 5 V, höchstens 0,129 A, drei Drähte mit Drehzahlsignal | 1 | Sunon MF30060V1-1000U-G99 | Elektronik-Distributoren. Seine Drähte sind nur 60 mm lang und müssen auf etwa 120 mm verlängert werden |
| Alternative: Lüfter 30 × 30 × 7,5 mm, 5 V, typisch 0,13 A, höchstens 0,20 A, drei Drähte, 300 mm lang | 1 | Same Sky CFM-3007CF-085-264-20 | Elektronik-Distributoren. **Einschränkung:** Die Lüfterversorgung der Platine sichert nur etwa 0,17 A zu. Zieht ein Lüfter mehr, sinkt seine Spannung; die Firmware meldet dann eine Lüfterstörung und wendet die niedrigere Grenze von 2,4 A an. Nach der Rechnung bis 0,1 A weniger Dauerstrom als mit dem Lüfter von Sunon |
| Wärmeleitpad, 1,5 mm dick, mindestens 3 W/mK, weich; 5 Stücke von 13 × 8 mm und 2 Stücke von 7,8 × 7,8 mm werden mit der Schere geschnitten | 1 Platte | NDST NDST-CP120-T300-1.5T | LCSC [C2837505](https://www.lcsc.com/product-detail/C2837505.html), Elektronik- und PC-Händler |

Die Rahmen auf der Unterseite zeigen die Lage der Kühlkörper. Unter den großen Kühlkörpern deckt das Wärmeleitpad nur das Feld mit dem Aufdruck `PAD 13X8 MM` ab; der andere Teil des Rahmens liegt über den USB-Paaren, und ein Pad an dieser Stelle würde deren Impedanz verändern. Die Kühlkörper haben keine elektrische Verbindung. Die Seite des Lüfters mit den Streben, also der Auslass, zeigt zum Gehäuseboden: Der Lüfter bläst in das Gehäuse. Seine Drähte werden von der Unterseite in die drei Löcher von J3 gesteckt und auf der Oberseite gelötet, bevor der Deckel aufgesetzt wird: `+` ist 5 V (rot), `-` ist GND (schwarz), `T` ist das Drehzahlsignal (gelb). Der Stecker des Lüfters wird abgeschnitten. Mit dem Drehzahlsignal findet die Firmware den Lüfter beim ersten Start selbst und meldet einen stehen gebliebenen Lüfter in Home Assistant. Mit einem Lüfter mit zwei Drähten oder ohne Lüfter gilt die Grenze von 2,4 A.

### Dauerstrom

| Umgebungstemperatur | Heute zugelassen, Lüfter läuft | Heute zugelassen, Lüfter steht | Nach der Messung erwartet, Lüfter läuft | Nach der Messung erwartet, Lüfter steht |
|---|---|---|---|---|
| 20 °C | 4,8 A | 2,6 A | 5,0 A | 3,3 A |
| 25 °C | 4,5 A | 2,4 A | 5,0 A | 3,0 A |
| 30 °C | 4,3 A | 2,1 A | 5,0 A | 2,7 A |
| 35 °C | 3,9 A | 1,8 A | 5,0 A | 2,3 A |
| 40 °C | 3,6 A | 1,5 A | 4,7 A | 1,9 A |

**Alle Werte sind gerechnet, nicht gemessen.** Die Werte beruhen auf Annahmen: 48 K/W zwischen einem Kontakt und den Lötflächen und 50 mΩ je Kontakt. Die Spalten „Lüfter steht“ sind eine grobe Schätzung: Sie setzen voraus, dass 30 % der Kühlung durch die Luft erhalten bleiben, der wirkliche Strom kann deutlich kleiner sein. Die Temperaturregel schaltet in jedem Fall rechtzeitig ab. Die Spalten „heute“ gelten für diesen Fall: Das angeschlossene Gerät oder Netzteil nimmt den Kontakten keine Wärme ab, der Lüfter erreicht 70 % seiner Drehzahl, und der Einlass ist zu 30 % verdeckt. Ein dicker Kabelstecker über dem Gitter verringert die Werte um etwa 0,1 A. Unter günstigeren Bedingungen lässt die Firmware mehr zu, höchstens 5 A. Oberhalb dieser Ströme schaltet der Ausgang ab, bevor ein Steckverbinder 70 °C erreicht. Die Messung an beiden Steckverbindern des ersten Aufbaus ist Pflicht, bevor die Grenze angehoben wird. Die Spalten „nach der Messung“ gelten erst, wenn sie die erwartete Erwärmung bestätigt hat; der Ablauf steht im [README der Firmware](firmware/README.md#nach-der-messung). Mehr als 5 A und mehr als 70 °C werden auch danach nicht zugelassen.

</details>

<a name="schutzfunktionen" id="schutzfunktionen"></a>

<details>
<summary><b>Schutzfunktionen</b></summary>

| Ereignis | Reaktion (Entwurfswerte, nicht gemessen) |
|---|---|
| Überstrom | mehr als 5,15 A, ohne laufenden Lüfter mehr als 2,4 A, länger als 1 s: Abschaltung durch die Firmware |
| Kurzschluss | ab 8 A in beiden Richtungen: Der INA237 schaltet über eine Hardware-Leitung ab und speichert die Störung; die Firmware stellt den Grenzwert beim Start ein. Das schützt den Schalttransistor nicht, siehe die Hinweise zum Betrieb |
| Überspannung, erste Stufe | im Lieferzustand 22,5 V, mit der Einstellung „Allow more than 20 V“ 52,0 V: INA237, über dieselbe Hardware-Leitung |
| Überspannung, zweite Stufe | 52,35 bis 56,04 V (gerechnet, mit Toleranzen): TPS3700, unabhängig von der Firmware |
| Übertemperatur | Abschaltung durch die Firmware bei einer geschätzten Temperatur der Steckverbinder von 70 °C; nach dem Abkühlen schaltet der Ausgang wieder ein. Nach der dritten Abschaltung dieser Art, jeweils weniger als 2 Stunden nach der vorigen, bleibt der Ausgang aus, bis er in Home Assistant neu eingeschaltet oder der Smart Plug neu eingesteckt wird. |
| Heißer Steckverbinder, in Hardware | die beiden TMP112 schalten über die Hardware-Leitung ab; ihre Grenze sinkt mit dem Strom von 72 °C auf 45 °C bei 5,15 A. Die Firmware stellt sie ein und führt sie dem Strom nach; sie nimmt dabei immer die größte Erwärmung der Kontakte an |
| Stillstand des Lüfters | Meldung in Home Assistant über das Drehzahlsignal; nach etwa 10 Sekunden gilt die Grenze von 2,4 A, ein höherer Strom wird abgeschaltet |
| Ausfall eines Temperaturfühlers | Abschaltung durch die Firmware innerhalb von 0,5 s |
| Neustart der Firmware | der Ausgang ist aus |
| Absturz der Firmware | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus, nach etwa einer halben Sekunde (geschätzt); bis dahin gelten die Grenzen der Hardware |
| Stillstand der Firmware bei eingeschaltetem Ausgang | ein Watchdog im ESP32 mit eigenem Takt setzt ihn nach etwa 3 s zurück, der Ausgang geht aus; bis dahin gelten die zuletzt eingestellten Grenzen der Hardware |

Der Smart Plug begrenzt den Strom nicht, er schaltet ab. Das Netzteil muss seinen Strom selbst begrenzen, wie es Netzteile mit USB Power Delivery tun. Vor der Abschaltung entladen sich die Kondensatoren im Netzteil über den Schalter. Ein Kurzschluss kann den Schalter deshalb beschädigen, der dann möglicherweise nicht mehr trennt; siehe die Hinweise zum Betrieb. Die Abschaltung trennt das Gerät vom Netzteil. Sie begrenzt keine Spannungsspitzen. Nach einer gespeicherten Störung bleibt der Ausgang aus, bis er in Home Assistant wieder eingeschaltet oder die Verbindung aus- und wieder eingesteckt wird. Ausnahme: Die Störung „more than 20 V“ gibt nur die Taste „Confirm voltage fault“ frei.

</details>

<a name="hinweise-zum-betrieb" id="hinweise-zum-betrieb"></a>

<details>
<summary><b>Hinweise zum Betrieb</b></summary>

- **Einschalten:** Die Firmware soll nur einschalten, wenn genau eine Seite Spannung führt und diese höchstens 22 V beträgt. Danach können die Geräte eine höhere Spannung aushandeln: im Lieferzustand bis 20 V, mit der Einstellung „Allow more than 20 V“ bis 48 V.
- **Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten):** Im Lieferzustand ist sie an (Firmware 1.1.1). Der Ausgang schaltet dann nur bei 5 V ein; ist das Netzteil auf einer höheren Spannung geblieben, muss der Smart Plug vorher aus- und wieder eingesteckt werden. Ist die Einstellung ausgeschaltet, lässt sich der Ausgang jederzeit wieder einschalten, aber ein Netzteil, das auf einer höheren Spannung geblieben ist, gibt diese sofort weiter, mit dem Risiko aus dem nächsten Punkt. Nach einem Update von Firmware 1.1.0 bleibt sie aus, wenn sie aus war; sie ist dann einmal einzuschalten.
- **Einschalten über 5 V:** Während die Ausgangsspannung steigt, liegen am Schalttransistor Spannung und Strom gleichzeitig an. Ab etwa 12 V kann ihn ein Kurzschluss oder eine Überlast überlasten. Bei 20 V sind schon eine Last über etwa 5 A oder Kondensatoren über etwa 200 µF am Ausgang kritisch. Der Transistor kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab. Die Werte sind für eine warme Platine und ein Netzteil ohne Strombegrenzung gerechnet, gemessen ist nichts. Bei 5 V bleiben alle diese Fälle innerhalb der Grenzen des Transistors. Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko. Eine Fassung mit geänderter Platine ist in Arbeit.
- **Spannungswechsel bis 21 V bei eingeschaltetem Ausgang:** Im üblichen Betrieb bleibt die Belastung des Schalttransistors weit unter seiner Grenze. Höher wird sie, wenn ein Gerät seinen vollen Strom weiter zieht, während die Spannung steigt. Innerhalb eines PPS-Bereichs ist das erlaubt; zwischen festen Spannungen muss das Gerät nach der USB-PD-Norm seinen Strom vorher auf 0,5 A senken. Kommen voller Strom, große Kondensatoren (1000 µF), eine warme Platine (80 °C) und die ungünstigsten Toleranzen zusammen, sind bis zu etwa 95 % der Grenzkurve des Transistors möglich; für eine warme Platine sind etwa 60 % empfohlen. Gerechnet, nicht gemessen.
- **Kurzschluss bei eingeschaltetem Ausgang:** Davor schützt der Smart Plug nicht. Die Kondensatoren am Ausgang des Netzteils entladen sich über den Schalttransistor, bevor der Smart Plug abschalten kann. Nach der Rechnung bleibt der Transistor im üblichen Betrieb mit einem Netzteil bis etwa 4700 µF bei 20 V, bis etwa 1000 µF bei 28 V und bis etwa 47 µF bei 48 V innerhalb seiner Grenzen; das gilt bis 60 °C auf der Platine und mit einem Kabel von etwa 1 m, wobei Kabel und Netzteil zusammen mindestens 0,12 Ω haben. Bei kürzerem oder dickerem Kabel liegt die Grenze niedriger. Auf einer heißen Platine und bei ungünstigen Bauteiltoleranzen liegt sie deutlich niedriger. Oberhalb der Grenze kann ein Kurzschluss den Transistor zerstören. Der Transistor kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab. Alle Werte sind gerechnet, nicht gemessen.
- **Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben):** im Lieferzustand aus. Über 22,5 V schaltet dann der Messbaustein INA237 ohne den Programmablauf der Firmware ab, spätestens etwa 5 ms, nachdem er diese Spannung sieht. Der INA237 misst an der Buchse; hängt das Netzteil am Stecker, misst er den Ausgang, der langsamer steigt, und die Abschaltung folgt später. Die Störung bleibt gespeichert, auch nach einem Neustart oder Stromausfall. Nur die Taste „Confirm voltage fault“ (Spannungsstörung quittieren) gibt sie frei; danach ist der Ausgang neu einzuschalten. Netzteil und Gerät, die beide mehr als 20 V beherrschen (EPR), handeln das von selbst aus; im Lieferzustand schaltet der Ausgang dann ab und bleibt aus. An einem Netzteil, das schon mehr als 22 V liefert, bleibt der Ausgang in jedem Fall aus. Netzteile für 20 V liefern höchstens 21,0 V (+5 %), mit PPS höchstens 22,05 V; die Abschaltung liegt mit den Fehlern des INA237 zwischen 22,35 und 22,65 V (aus dem Datenblatt gerechnet).
- **Was die Grenze nicht abdeckt:** Der erste Spannungssprung ist schneller als die Abschaltung. Gerechnet für den ungünstigsten Gate-Treiber, eine warme Platine und den schnellsten Anstieg, den USB Power Delivery erlaubt, nicht gemessen:

  | Spannungssprung | Last | Schalttransistor |
  |---|---|---|
  | 5 V auf 28 V | 0,5 A | innerhalb seiner Grenzen |
  | 5 V auf 28 V | 3 A | kann überlastet werden |
  | 5 V auf 48 V | 0,5 A | kann überlastet werden |
  | 20 V auf 48 V | 0,5 A und 100 µF | innerhalb seiner Grenzen |
  | 20 V auf 48 V | 3 A | kann überlastet werden |

- **Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Smart Plug vor dem Abziehen in Home Assistant auszuschalten. Die Kontakte werden dann ohne Laststrom getrennt; das schont sie. Der Smart Plug kann trotzdem jederzeit abgezogen werden, wie jede andere USB-C-Verbindung.
- **Kühlung:** Die Platine braucht alle sieben Kühlkörper und den Lüfter. Die Kühlkörper dürfen die Platine nicht berühren; die Wärmeleitpads liegen nur in den gekennzeichneten Feldern, nicht auf den USB-Paaren. Das Gitter über dem Lüfter und die Schlitze an der Längsseite dürfen nicht verdeckt sein. Staub verringert den Luftstrom, das Gitter sollte deshalb von Zeit zu Zeit gereinigt werden. Der Smart Plug sollte auf einer Fläche aufliegen, damit sein Gewicht nicht am Stecker hängt.
- **Zwischenstück von Buchse auf Stecker:** Die USB-Type-C-Spezifikation sieht ein solches Zwischenstück nicht vor. Der Smart Plug verursacht einen Spannungsabfall zusätzlich zu dem des Kabels, etwa 0,26 V bei 5 A (gerechnet). Bei hohen Strömen sind kurze Kabel empfehlenswert.

</details>

<a name="pin-belegung-esp32-c3" id="pin-belegung-esp32-c3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Spannung Seite A | Spannungsteiler, ADC-Eingang |
| 1 | Spannung Seite B | Spannungsteiler, ADC-Eingang |
| 2 | Lüfterversorgung ein | Strapping-Pin, Pull-up 10 kΩ: Der Lüfter läuft auch ohne Firmware; schaltet auch die Strombegrenzung der Lüfterversorgung (0,4 A) |
| 3 | Abschaltsignal | Eingang, Low = die Hardware hat abgeschaltet |
| 4 | Lüfterdrehzahl | PWM, gefiltert; stellt die Spannung des Lüfters |
| 5 | Status-LED | dimmbar (PWM) |
| 7 | Tachosignal des Lüfters | Eingang mit innerem Pull-up, 1 kΩ in Reihe |
| 8 | nicht verwendet | Strapping-Pin, Pull-up 10 kΩ |
| 9 | Programmierfläche IO9 | Strapping-Pin, Pull-up 10 kΩ; Low beim Start = Download-Modus |
| 10 | Gate-Treiber | High = Ausgang ein; ein Pull-down-Widerstand hält den Ausgang aus |
| 18, 19 | I²C Daten, Takt | Messbaustein INA237, Adresse 0x40; Temperaturfühler, Adressen 0x48 und 0x49 |
| 20, 21 | UART0 RX, TX | Programmierflächen |

Alle anderen GPIOs sind nicht angeschlossen.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (6)</b></summary>

- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind die Temperaturen beider Steckverbinder unter Last, die Abschaltzeiten, die Genauigkeit der Messung, die USB-Datenrate und die WLAN-Reichweite zu prüfen.
- Firmware: übersetzt und am Rechner simuliert; sie lief noch auf keiner Platine. Die hier beschriebenen Funktionen setzen sie voraus.
- Gehäuse: 3D-Druck, Status Entwurf, nicht durch einen Druck bestätigt.
- Der Dauerstrom von 5 A muss durch eine Messung der Temperaturen beider Steckverbinder bestätigt werden. Bis dahin dürfen die strengen Grenzen der Firmware nicht geändert werden.
- Der Bestand der Kühlkörper, des Lüfters und des Wärmeleitpads ist vor einer Bestellung zu prüfen.
- Der Stecker J2 war zum Zeitpunkt des Entwurfs bei JLCPCB nicht auf Lager. Die Verfügbarkeit ist vor einer Bestellung zu prüfen.

</details>

<a name="änderungen-gegenüber-der-v11" id="änderungen-gegenüber-der-v11"></a>

## Änderungen gegenüber der V1.2.0

- Auf der Platine steht der neue Name: `SMART PLUG 240 V1.2.1`.
- Fertigungsdaten und Schaltplan tragen den neuen Namen.
- Der Kondensator C21 ist über eine kurze Leiterbahn auf der Oberseite direkt mit dem Versorgungsstift der Spannungsüberwachung U5 (Stift 5) verbunden. Der Leitungsweg ist rund 4 mm lang, bei der V1.2.0 sind es 62 mm. Beide Längen sind aus den Platinendaten berechnet.
- Firmware 1.1.1: „Switch on only at 5 V“ (nur bei 5 V einschalten) ist im Lieferzustand an; „Switch-on protection“ zeigt den Zustand im Klartext.
- Firmware 1.1.1: Im Lieferzustand schaltet der Ausgang über 22,5 V ab; mehr als 20 V nur mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben).

Schaltung, Bauteile, deren Lage und das übrige Kupfer sind dieselben wie bei der [V1.2.0](../V1.2.0/README.md#deutsch). Die Gehäusedateien sind dieselben. Die Firmware hier ist neuer (1.1.1); bei der V1.2.0 liegt die Firmware 1.1.0.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([PDF](schematic/USB-C-Smart-Plug-240_V1.2.1_schematic_sheets_A4.pdf)) und die Übersicht in A3 mit allen Teilen in der Anordnung der Platine ([PDF](schematic/USB-C-Smart-Plug-240_V1.2.1_schematic_overview_A3.pdf)). Die PDF sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, Stückliste und Bestückungsliste für JLCPCB und für andere Fertiger sowie die Optionen für die Bestellung, siehe [README](manufacturing/README.md#deutsch). Bestückungsplan: [PDF](manufacturing/Assembly_USB-C-Smart-Plug-240_V1.2.1_top.pdf) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien des 3D-gedruckten Gehäuses |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, eigene Komponente und fertige Firmware-Images |

<a href="enclosure/README.md#deutsch"><img src="enclosure/USB-C-Smart-Plug-240_V1.2.1_enclosure_assembled.png" alt="3D-Ansicht: USB-C Smart Plug 240 V1.2.1 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
