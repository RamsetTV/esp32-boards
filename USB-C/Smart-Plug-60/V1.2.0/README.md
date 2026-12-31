<img src="../../../images/banner/usb-c-smart-plug-60.jpg" width="100%" alt="USB-C Smart Plug 60 V1.2.0">

<a name="usb-c-smart-plug-60-v12" id="usb-c-smart-plug-60-v12"></a>

# USB-C Smart Plug 60 V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.2.0 is the third revision of the [USB-C Smart Plug 60](../README.md). The USB-C Smart Plug 60 is plugged in between a USB-C power supply and a device. It switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 20 V and 3 A (60 W). The USB data lines including the USB 3 pairs are passed through.

It switches, measures and switches off on overload. It is not a complete protection device; what it does not protect against is listed under [What the Smart Plug protects against](#what-the-smart-plug-protects-against).

A smaller successor of this board is in preparation.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">2026‑12‑27</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d.png" alt="3D view of the USB-C Smart Plug 60 V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d_top.png" width="100%" alt="Top side of the USB-C Smart Plug 60 V1.2.0, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d_bottom.png" width="100%" alt="Bottom side of the USB-C Smart Plug 60 V1.2.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_top.png" width="100%" alt="Top side of the bare board USB-C Smart Plug 60 V1.2.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_bottom.png" width="100%" alt="Bottom side of the bare board USB-C Smart Plug 60 V1.2.0, seen from below, rendered from the Gerber files"></td>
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

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision. No parts are shown.*

</details>

**Former name:** until 2026-12-30 this board was called USB-C Guard 60. The board itself still carries the print `USB-C GUARD 60 V1.2`, and the manufacturing data and the schematic of this revision are unchanged and keep the former name.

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
| Enclosure fit check <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware built <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The circuit and the pin assignment of the semiconductors and connectors are checked against the datasheets. The datasheet of the plug J2 states no operating voltage; some body dimensions are not taken from a datasheet.</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness and 1 oz copper. This board is 1.0 mm thick with 1 oz outside; the limits were checked in the Gerber files, and none of them depends on the thickness. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. The reported gaps below 0.09 mm are between copper of the same net. To be selected for the order: 1.0 mm thickness, see the [manufacturing page](manufacturing/README.md).</sub><br>
<sub>*3 Calculated, not measured: 2.5 A continuous at up to 25 °C ambient temperature, lying free. In the closed enclosure 2.5 A are not assured; the temperature shutdown of the firmware protects the board there.</sub><br>
<sub>*4 Checked with the 3D model, not with a print.</sub><br>
<sub>*5 Compiled and simulated on a computer, not checked on hardware.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Voltage | up to 20 V (PPS up to 21 V), negotiated by the power supply and the device |
| Largest current | 3 A (design value, not measured) |
| Continuous current | 2.5 A, calculated, not measured; the conditions are in the section "Current and temperature" |
| USB data | 5 Gbit/s (USB 3.2 Gen 1), design target, not measured; all USB 3 pairs, D+/D− and SBU are passed through |
| Additional voltage drop | about 0.15 to 0.26 V at 3 A (calculated) |
| Switch | two MOSFETs BSZ042N06NS (60 V) in series with opposite directions, isolated gate driver VOM1271T |
| Measurement | INA237 with a measuring resistor of 5 mΩ; voltage on both sides |
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered |
| Supply of the electronics | from the side that carries voltage; converter LMR36506 for 3.3 V |
| Own consumption | about 0.10 W with the output off, about 0.18 W with the output on and no load; at 20 V input, calculated with an assumed average current of the Wi-Fi connection, not measured |
| PCB | 54 × 16 mm, 1.0 mm thick, 4 copper layers, controlled impedance with the stackup JLC04101H-3313, all parts on the top side; the antenna of the ESP module extends beyond the long edge |
| Number of parts | 68 surface-mounted parts and 9 bare copper pads (6 for programming, 3 for measuring) |
| Enclosure | 58.9 × 27.5 × 7.7 mm without the plug |

## Current and temperature

Continuous current: 2.5 A at an ambient temperature of up to 25 °C, lying free with common cables and with Wi-Fi connected or switched off. 3 A are possible for a limited time. In the closed enclosure 2.5 A are not assured. There, at a higher ambient temperature or while the board searches for a lost Wi-Fi network, the continuous current is lower (about 2.0 to 2.4 A). If the load is higher for a longer time, the temperature shutdown acts, and the output switches on again after cooling down; the supply of the device is then interrupted. After the third switch-off, each less than 2 hours after the one before, the output stays off until it is switched on again in Home Assistant or the Smart Plug is unplugged and plugged in again. **These values are calculated, not measured.**

A temperature sensor at the plug J2 and the measured current are used to estimate the temperature of the connectors. The firmware is designed to switch off before 70 °C is reached and to switch on again after cooling down. After the third switch-off, each less than 2 hours after the one before, the output stays off until it is switched on again in Home Assistant or the Smart Plug is unplugged and plugged in again.

## What the Smart Plug protects against

Design values, not measured. The thresholds and reactions are listed under [Protective functions](#protective-functions).

| Hazard | Protection |
|---|---|
| Current too high | yes: switches off above 3.2 A after 1 s; needs the running firmware |
| Short circuit during operation | yes, from 6.5 A, if the power supply limits its current, as USB Power Delivery supplies do |
| Voltage too high | yes: switches off from about 22.5 V. The device receives the higher voltage for the short time until then |
| Hot connectors | yes: switches off at an estimated 70 °C; needs the running firmware |
| Current from the device back into the power supply | only while the output is off. While it is on, current flows in both directions, within the same limits |
| Short circuit, overload or large capacitors when switching on | **no** above 5 V: the switching transistor can be overloaded and then conduct permanently (calculated: critical from about 10 V). As delivered the output switches on only at 5 V |
| Short circuit at a source without current limit | **no**: the switch can be damaged. There is no fuse |
| Voltage spikes and electrostatic discharge | **no**: the Smart Plug switches off, it does not limit spikes |
| Faults on the data, CC and SBU lines, for example from moisture in the connector | **no**: these lines are passed through and stay connected while the output is off |
| Negotiation of a voltage above 20 V (EPR) | **no**: the Smart Plug cannot prevent it, it only switches off |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C receptacle Hirose CX90B2-24P | side A, input or output |
| J2 | USB-C plug XUNPU TYPE-C-978-WFRP24 | side B, input or output |
| LED1 | LED | status |
| TP1 to TP6 | programming pads | GND, 3V3, EN, IO9, RX, TX, pitch 2.54 mm, on the bottom side |
| TP7 to TP9 | measuring pads | gate, common source of the MOSFETs, supply of the converter |

Only the designators of connectors, integrated circuits, measuring pads and the LED are printed on the board, as far as there is space. The programming pads carry their function. The assembly drawing contains all designators.

## Details

<a name="protective-functions" id="protective-functions"></a>

<details>
<summary><b>Protective functions</b></summary>

| Event | Reaction (design values, not measured) |
|---|---|
| Overcurrent | more than 3.2 A for longer than 1 s: shutdown by the firmware |
| Short circuit | from 6.5 A in either direction: the INA237 switches off through a hardware line and stores the fault; the firmware sets the limit at the start |
| Overvoltage, first stage | 22.5 V: INA237, through the same hardware line |
| Overvoltage, second stage | 22.38 to 24.26 V (calculated, including tolerances): TPS3700, independent of the firmware |
| Overheating | shutdown by the firmware before 70 °C at a connector |
| Restart of the firmware | the output is off |
| Crash of the firmware | the restarted program switches the output off at its very beginning, after about half a second (estimate); until then the hardware limits apply |
| Firmware stands still while the output is on | a watchdog in the ESP32 with its own clock resets it after about 3 s, the output goes off; until then the hardware limits for current and voltage apply |

The Smart Plug does not limit the current; it switches off. The power supply has to limit its current itself, as USB Power Delivery supplies do. With large capacitors in the power supply or without its current limit, a short circuit can damage the switch, which may then no longer disconnect; the limits are given in the notes on operation. The shutdown disconnects the device from the power supply. It does not limit voltage spikes. After a stored fault the output stays off until it is switched on again in Home Assistant or the connection is unplugged and plugged in again.

</details>

<a name="notes-on-operation" id="notes-on-operation"></a>

<details>
<summary><b>Notes on operation</b></summary>

- **Switching on:** The firmware is designed to switch on only when exactly one side carries voltage and this voltage is at most 22 V.
- **Setting "Switch on only at 5 V":** as delivered it is on (firmware 1.1.1). The output then switches on only at 5 V; if the power supply has kept a higher voltage, the Smart Plug has to be unplugged and plugged in again first. If the setting is turned off, the output can be switched on again at any time, but a power supply that has kept a higher voltage passes it on at once, with the risk described in the next point. After an update from firmware 1.1.0 it stays off if it was off; it then has to be turned on once.
- **Switching on above 5 V:** while the output voltage rises, the switching transistor carries voltage and current at the same time. From about 10 V a short circuit or an overload can overload it. At 20 V a load of more than about 3 A or capacitors of more than about 100 µF at the output are already critical. The transistor can then conduct permanently, and the Smart Plug no longer switches off. The values are calculated for a warm board and a power supply that does not limit its current; nothing has been measured. At 5 V an overload, capacitors of up to 1000 µF and a hard short circuit stay within the limits of the transistor (short circuit calculated with up to about 50 A from the power supply). As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies. A revision with a changed board is in preparation.
- **Voltage change up to 21 V while the output is on:** in usual operation the load on the switching transistor stays far below its limit. A higher load is possible if a device keeps drawing its full current while the voltage rises. This is allowed within a PPS range; between fixed voltages the USB PD specification requires the device to reduce its current to 0.5 A first. If full current, large capacitors (1000 µF), a warm board (80 °C) and the most unfavourable tolerances come together, up to about 85 % of the limit curve of the transistor can be reached; about 60 % is recommended for a warm board. Calculated, not measured.
- **Short circuit while the output is on:** the capacitors at the output of the power supply discharge through the switching transistor before the Smart Plug can switch off. At 20 V the transistor stays within its limits up to the following capacitance at the output of the power supply. With firmware 1.1.2: at least 10,000 µF in normal operation, about 1000 µF in the least favourable case. With earlier firmware versions: about 4000 µF and about 1000 µF. Normal operation means a start at 60 °C and 0.12 Ω for cable, connectors and power supply together; the least favourable case means 90 °C and 0.05 Ω. With larger capacitors the transistor can be destroyed and conduct permanently; the Smart Plug then no longer switches off. For comparison: a 65 W reference design for USB-C power supplies by Texas Instruments (UCC28782EVM-030) has about 820 µF at its output. All limits are calculated, not measured.
- **Not intended for EPR:** the devices negotiate the voltage directly, and the Smart Plug cannot prevent a voltage above 20 V (or 21 V with PPS). If the devices negotiate such a voltage, the Smart Plug switches off.
- **Largest current:** the board is intended for power supplies and devices that agree on at most 3 A. With a cable rated for 5 A and a power supply above 60 W a device can draw more than 3 A; the Smart Plug then switches off.
- **Adapter from receptacle to plug:** the USB Type-C specification does not define this kind of adapter. The Smart Plug adds a voltage drop to that of the cable, about 0.15 to 0.26 V at 3 A (calculated). Short cables are recommended for high currents.
- **Wi-Fi:** if no Wi-Fi connection is made within 5 minutes after plugging in, the firmware is designed to switch Wi-Fi off until the next plug-in. The protective functions continue to work.

</details>

<a name="pin-assignment-esp32-c3" id="pin-assignment-esp32-c3"></a>

<details>
<summary><b>Pin assignment (ESP32-C3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | Voltage on side A | voltage divider, ADC input |
| 1 | Voltage on side B | voltage divider, ADC input |
| 2 | not used | strapping pin, pull-up 10 kΩ |
| 3 | Shutdown signal | input, low = the hardware has switched off |
| 4 | Temperature sensor at J2 | ADC input |
| 5 | Status LED | dimmable (PWM) |
| 8 | not used | strapping pin, pull-up 10 kΩ |
| 9 | Programming pad IO9 | strapping pin, pull-up 10 kΩ; low at the start = download mode |
| 10 | Gate driver | high = output on; a pull-down resistor keeps the output off |
| 18, 19 | I²C data, clock | measuring device INA237, address 0x40 |
| 20, 21 | UART0 RX, TX | programming pads |

All other GPIOs are not connected.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (4)</b></summary>

- No value on this page has been measured. On the first build the temperatures of both connectors under load, the shutdown times, the accuracy of the measurement, the USB data rate and the Wi-Fi range are to be checked.
- Firmware: compiled and simulated on a computer; it has not run on a board yet. The functions described here require it.
- Enclosure: 3D-printed, status design, not verified by a print.
- The datasheet of the plug J2 states no operating voltage, only a test voltage of 100 V AC.

</details>

<a name="changes-compared-with-v11" id="changes-compared-with-v11"></a>

## Changes compared with V1.1.0

- Four vias at the connector J1 have an outer diameter of 0.452 mm instead of 0.447 mm and are moved by a few micrometres. JLCPCB charges extra below 0.45 mm.
- A printed mark or line of a neighbouring part no longer lies on a solder pad (3 places). The mark for pin 1 is moved and smaller. <sub><sup>*1</sup></sub>
- The new revision number is printed on the board.
- Enclosure: the opening encloses the receptacle J1 all round with a clearance of 0.2 mm. Base and lid are new.
- Firmware 1.1.0: new setting "Switch on only at 5 V".
- Firmware 1.1.1: "Switch on only at 5 V" is on as delivered; "Switch-on protection" shows the state in plain words.
- Firmware 1.1.0: after the third switch-off because of a warm connector the output stays off until it is switched on again in Home Assistant or the Smart Plug is unplugged and plugged in again.
- Firmware 1.1.2: other measuring times of the measuring device INA237. A short circuit during operation is switched off only after most of the charge of the capacitors in the power supply has flowed off. At 20 V the switching transistor stays within its limits up to at least 10,000 µF (earlier firmware: about 4000 µF) in the power supply in normal operation and up to about 1000 µF (unchanged) in the least favourable case. Calculated, not measured.

The circuit, the parts, the part positions and the dimensions are the same as in V1.1.0. The [changes of V1.1.0](../V1.1.0/README.md#changes-compared-with-v100) compared with V1.0.0 apply, including the connected ground contacts of the plug J2.

<details>
<summary><b>Notes *1</b></summary>

<sub>*1 In V1.1.0, the print covers between 0.006 mm² and 0.07 mm² per pad.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([PDF](schematic/USB-C-Guard-60_V1.2.0_schematic_sheets_A4.pdf)) and the overview in A3 with all parts arranged as on the board ([PDF](schematic/USB-C-Guard-60_V1.2.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [PDF](manufacturing/Assembly_USB-C-Guard-60_V1.2.0_top.pdf) |
| [`enclosure/`](enclosure/README.md) | Print files and source files of the 3D-printed enclosure |
| [`firmware/`](firmware/README.md) | ESPHome configuration, own component and ready-made firmware images |

<a href="enclosure/README.md"><img src="enclosure/USB-C-Smart-Plug-60_V1.2.0_enclosure_assembled.png" alt="3D view of the USB-C Smart Plug 60 V1.2.0 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="usb-c-smart-plug-60-v12-1" id="usb-c-smart-plug-60-v12-1"></a>

# USB-C Smart Plug 60 V1.2.0

Die V1.2.0 ist die dritte Fassung des [USB-C Smart Plug 60](../README.md#deutsch). Der USB-C Smart Plug 60 wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt. Er schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet.

Er schaltet, misst und schaltet bei Überlast ab. Ein vollständiger Schutz ist er nicht; wovor er nicht schützt, steht unter [Wovor der Smart Plug schützt](#wovor-der-smart-plug-schützt).

Ein kleinerer Nachfolger dieser Platine ist in Arbeit.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">27.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d.png" alt="3D-Ansicht des USB-C Smart Plug 60 V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d_top.png" width="100%" alt="Oberseite des USB-C Smart Plug 60 V1.2.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_3d_bottom.png" width="100%" alt="Unterseite des USB-C Smart Plug 60 V1.2.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_top.png" width="100%" alt="Oberseite der unbestückten Platine USB-C Smart Plug 60 V1.2.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60_V1.2.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine USB-C Smart Plug 60 V1.2.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung. Bauteile sind nicht dargestellt.*

</details>

**Früherer Name:** Bis zum 30.12.2026 hieß diese Platine USB-C Guard 60. Auf der Platine selbst steht weiterhin `USB-C GUARD 60 V1.2`; Fertigungsdaten und Schaltplan dieser Fassung sind unverändert und behalten den früheren Namen.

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
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Schaltung und Pinbelegung der Halbleiter und Steckverbinder sind gegen die Datenblätter geprüft. Das Datenblatt des Steckers J2 nennt keine Betriebsspannung; einige Körpermaße stammen nicht aus einem Datenblatt.</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke und 1 oz Kupfer. Diese Platine ist 1,0 mm dick mit 1 oz außen; die Grenzwerte sind an den Gerber-Dateien geprüft, keiner davon hängt von der Dicke ab. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Für die Bestellung zu wählen: 1,0 mm Dicke, siehe [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 2,5 A dauernd bis 25 °C Umgebungstemperatur, frei liegend. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert; dort schützt die Temperaturabschaltung der Firmware.</sub><br>
<sub>*4 Am 3D-Modell geprüft, nicht an einem Druck.</sub><br>
<sub>*5 Übersetzt und am Rechner simuliert, nicht auf Hardware geprüft.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| Spannung | bis 20 V (PPS bis 21 V), ausgehandelt von Netzteil und Gerät |
| Größter Strom | 3 A (Entwurfswert, nicht gemessen) |
| Dauerstrom | 2,5 A, gerechnet, nicht gemessen; die Bedingungen stehen im Abschnitt „Strom und Temperatur“ |
| USB-Daten | 5 Gbit/s (USB 3.2 Gen 1), Entwurfsziel, nicht gemessen; alle USB-3-Paare, D+/D− und SBU werden durchgeleitet |
| Zusätzlicher Spannungsabfall | etwa 0,15 bis 0,26 V bei 3 A (gerechnet) |
| Schalter | zwei gegensinnig in Reihe geschaltete MOSFETs BSZ042N06NS (60 V), getrennter Gate-Treiber VOM1271T |
| Messung | INA237 mit einem Messwiderstand von 5 mΩ; Spannung auf beiden Seiten |
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet |
| Versorgung der Elektronik | aus der Seite, die Spannung führt; Wandler LMR36506 für 3,3 V |
| Eigenverbrauch | etwa 0,10 W bei ausgeschaltetem Ausgang, etwa 0,18 W bei eingeschaltetem Ausgang ohne Last; bei 20 V am Eingang, berechnet mit einem angenommenen mittleren Strom der WLAN-Verbindung, nicht gemessen |
| Leiterplatte | 54 × 16 mm, 1,0 mm dick, 4 Kupferlagen, kontrollierte Impedanz mit dem Lagenaufbau JLC04101H-3313, alle Bauteile auf der Oberseite; die Antenne des ESP-Moduls steht über die Längskante hinaus |
| Anzahl der Bauteile | 68 oberflächenmontierte Bauteile und 9 blanke Kupferflächen (6 zum Programmieren, 3 zum Messen) |
| Gehäuse | 58,9 × 27,5 × 7,7 mm ohne den Stecker |

## Strom und Temperatur

Dauerstrom: 2,5 A bei einer Umgebungstemperatur bis 25 °C, frei liegend mit üblichen Kabeln und mit verbundenem oder abgeschaltetem WLAN. 3 A sind zeitweise möglich. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert. Dort, bei höherer Umgebungstemperatur oder während die Platine ein verlorenes WLAN sucht, ist der Dauerstrom niedriger (etwa 2,0 bis 2,4 A). Ist die Last längere Zeit höher, greift die Temperaturabschaltung, und der Ausgang schaltet nach dem Abkühlen wieder ein; die Versorgung des Geräts ist dann unterbrochen. Nach der dritten Abschaltung, jeweils weniger als 2 Stunden nach der vorigen, bleibt der Ausgang aus, bis er in Home Assistant neu eingeschaltet oder der Smart Plug neu eingesteckt wird. **Diese Werte sind gerechnet, nicht gemessen.**

Aus einem Temperatursensor am Stecker J2 und dem gemessenen Strom wird die Temperatur der Steckverbinder geschätzt. Die Firmware soll abschalten, bevor 70 °C erreicht sind, und nach dem Abkühlen wieder einschalten. Nach der dritten Abschaltung, jeweils weniger als 2 Stunden nach der vorigen, bleibt der Ausgang aus, bis er in Home Assistant neu eingeschaltet oder der Smart Plug neu eingesteckt wird.

## Wovor der Smart Plug schützt

Auslegungswerte, nicht gemessen. Die Schwellen und Reaktionen stehen unter „Schutzfunktionen“.

| Gefahr | Schutz |
|---|---|
| Zu hoher Strom | ja: schaltet über 3,2 A nach 1 s ab; braucht die laufende Firmware |
| Kurzschluss im Betrieb | ja, ab 6,5 A, wenn das Netzteil seinen Strom begrenzt, wie es Netzteile mit USB Power Delivery tun |
| Zu hohe Spannung | ja: schaltet ab etwa 22,5 V ab. Bis dahin liegt die höhere Spannung für kurze Zeit am Gerät an |
| Heiße Steckverbinder | ja: schaltet bei geschätzten 70 °C ab; braucht die laufende Firmware |
| Strom vom Gerät zurück in das Netzteil | nur bei ausgeschaltetem Ausgang. Bei eingeschaltetem Ausgang fließt Strom in beide Richtungen, mit denselben Grenzen |
| Kurzschluss, Überlast oder große Kondensatoren beim Einschalten | **nein** über 5 V: Der Schalttransistor kann überlastet werden und danach dauerhaft leiten (gerechnet: kritisch ab etwa 10 V). Im Lieferzustand schaltet der Ausgang nur bei 5 V ein |
| Kurzschluss an einer Quelle ohne Strombegrenzung | **nein**: Der Schalter kann beschädigt werden. Eine Sicherung ist nicht vorhanden |
| Spannungsspitzen und elektrostatische Entladung | **nein**: Der Smart Plug schaltet ab, er begrenzt keine Spitzen |
| Fehler auf den Daten-, CC- und SBU-Leitungen, zum Beispiel durch Feuchte im Stecker | **nein**: Diese Leitungen sind durchgeleitet und bleiben auch bei ausgeschaltetem Ausgang verbunden |
| Aushandeln einer Spannung über 20 V (EPR) | **nein**: Der Smart Plug kann es nicht verhindern, er schaltet nur ab |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C-Buchse Hirose CX90B2-24P | Seite A, Ein- oder Ausgang |
| J2 | USB-C-Stecker XUNPU TYPE-C-978-WFRP24 | Seite B, Ein- oder Ausgang |
| LED1 | LED | Status |
| TP1 bis TP6 | Programmierflächen | GND, 3V3, EN, IO9, RX, TX, Raster 2,54 mm, auf der Unterseite |
| TP7 bis TP9 | Messflächen | Gate, gemeinsame Source der MOSFETs, Versorgung des Wandlers |

Auf der Platine sind nur die Bezeichner der Steckverbinder, der integrierten Schaltungen, der Messflächen und der LED gedruckt, soweit Platz vorhanden ist. Die Programmierflächen tragen ihre Funktion. Der Bestückungsplan enthält alle Bezeichner.

## Einzelheiten

<a name="schutzfunktionen" id="schutzfunktionen"></a>

<details>
<summary><b>Schutzfunktionen</b></summary>

| Ereignis | Reaktion (Entwurfswerte, nicht gemessen) |
|---|---|
| Überstrom | mehr als 3,2 A länger als 1 s: Abschaltung durch die Firmware |
| Kurzschluss | ab 6,5 A in beiden Richtungen: Der INA237 schaltet über eine Hardware-Leitung ab und speichert die Störung; die Firmware stellt den Grenzwert beim Start ein |
| Überspannung, erste Stufe | 22,5 V: INA237, über dieselbe Hardware-Leitung |
| Überspannung, zweite Stufe | 22,38 bis 24,26 V (gerechnet, mit Toleranzen): TPS3700, unabhängig von der Firmware |
| Übertemperatur | Abschaltung durch die Firmware vor 70 °C an einem Steckverbinder |
| Neustart der Firmware | der Ausgang ist aus |
| Absturz der Firmware | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus, nach etwa einer halben Sekunde (geschätzt); bis dahin gelten die Grenzen der Hardware |
| Stillstand der Firmware bei eingeschaltetem Ausgang | ein Watchdog im ESP32 mit eigenem Takt setzt ihn nach etwa 3 s zurück, der Ausgang geht aus; bis dahin gelten die Hardwaregrenzen für Strom und Spannung |

Der Smart Plug begrenzt den Strom nicht, er schaltet ab. Das Netzteil muss seinen Strom selbst begrenzen, wie es Netzteile mit USB Power Delivery tun. Bei großen Kondensatoren im Netzteil oder ohne dessen Strombegrenzung kann ein Kurzschluss den Schalter beschädigen, der dann möglicherweise nicht mehr trennt; die Grenzen stehen in den Hinweisen zum Betrieb. Die Abschaltung trennt das Gerät vom Netzteil. Sie begrenzt keine Spannungsspitzen. Nach einer gespeicherten Störung bleibt der Ausgang aus, bis er in Home Assistant wieder eingeschaltet oder die Verbindung aus- und wieder eingesteckt wird.

</details>

<a name="hinweise-zum-betrieb" id="hinweise-zum-betrieb"></a>

<details>
<summary><b>Hinweise zum Betrieb</b></summary>

- **Einschalten:** Die Firmware soll nur einschalten, wenn genau eine Seite Spannung führt und diese höchstens 22 V beträgt.
- **Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten):** Im Lieferzustand ist sie an (Firmware 1.1.1). Der Ausgang schaltet dann nur bei 5 V ein; ist das Netzteil auf einer höheren Spannung geblieben, muss der Smart Plug vorher aus- und wieder eingesteckt werden. Ist die Einstellung ausgeschaltet, lässt sich der Ausgang jederzeit wieder einschalten, aber ein Netzteil, das auf einer höheren Spannung geblieben ist, gibt diese sofort weiter, mit dem Risiko aus dem nächsten Punkt. Nach einem Update von Firmware 1.1.0 bleibt sie aus, wenn sie aus war; sie ist dann einmal einzuschalten.
- **Einschalten über 5 V:** Während die Ausgangsspannung steigt, liegen am Schalttransistor Spannung und Strom gleichzeitig an. Ab etwa 10 V kann ihn ein Kurzschluss oder eine Überlast überlasten. Bei 20 V sind schon eine Last über etwa 3 A oder Kondensatoren über etwa 100 µF am Ausgang kritisch. Der Transistor kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab. Die Werte sind für eine warme Platine und ein Netzteil ohne Strombegrenzung gerechnet, gemessen ist nichts. Bei 5 V bleiben eine Überlast, Kondensatoren bis 1000 µF und ein harter Kurzschluss innerhalb der Grenzen des Transistors (Kurzschluss gerechnet mit bis zu etwa 50 A aus dem Netzteil). Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko. Eine Fassung mit geänderter Platine ist in Arbeit.
- **Spannungswechsel bis 21 V bei eingeschaltetem Ausgang:** Im üblichen Betrieb bleibt die Belastung des Schalttransistors weit unter seiner Grenze. Höher wird sie, wenn ein Gerät seinen vollen Strom weiter zieht, während die Spannung steigt. Innerhalb eines PPS-Bereichs ist das erlaubt; zwischen festen Spannungen muss das Gerät nach der USB-PD-Norm seinen Strom vorher auf 0,5 A senken. Kommen voller Strom, große Kondensatoren (1000 µF), eine warme Platine (80 °C) und die ungünstigsten Toleranzen zusammen, sind bis zu etwa 85 % der Grenzkurve des Transistors möglich; für eine warme Platine sind etwa 60 % empfohlen. Gerechnet, nicht gemessen.
- **Kurzschluss bei eingeschaltetem Ausgang:** Die Kondensatoren am Ausgang des Netzteils entladen sich über den Schalttransistor, bevor der Smart Plug abschalten kann. Bei 20 V bleibt der Transistor bis zu folgender Kapazität am Ausgang des Netzteils innerhalb seiner Grenzen. Mit Firmware 1.1.2: mindestens 10.000 µF im normalen Betrieb, etwa 1000 µF im ungünstigsten Fall. Mit älterer Firmware: etwa 4000 µF und etwa 1000 µF. Normaler Betrieb heißt Start bei 60 °C und 0,12 Ohm für Kabel, Stecker und Netzteil zusammen, ungünstigster Fall 90 °C und 0,05 Ohm. Mit größeren Kondensatoren kann der Transistor zerstört werden und dauerhaft leiten; der Smart Plug schaltet dann nicht mehr ab. Zum Vergleich: Ein Referenzentwurf von Texas Instruments für USB-C-Netzteile mit 65 W (UCC28782EVM-030) hat etwa 820 µF am Ausgang. Alle Grenzen sind gerechnet, nicht gemessen.
- **Nicht für EPR vorgesehen:** Die Geräte handeln die Spannung direkt aus, und der Smart Plug kann eine Spannung über 20 V (bei PPS 21 V) nicht verhindern. Handeln die Geräte eine solche Spannung aus, schaltet der Smart Plug ab.
- **Größter Strom:** Die Platine ist für Netzteile und Geräte vorgesehen, die höchstens 3 A vereinbaren. Mit einem Kabel für 5 A und einem Netzteil über 60 W kann ein Gerät mehr als 3 A aufnehmen; der Smart Plug schaltet dann ab.
- **Zwischenstück von Buchse auf Stecker:** Die USB-Type-C-Spezifikation sieht ein solches Zwischenstück nicht vor. Der Smart Plug verursacht einen Spannungsabfall zusätzlich zu dem des Kabels, etwa 0,15 bis 0,26 V bei 3 A (gerechnet). Bei hohen Strömen sind kurze Kabel empfehlenswert.
- **WLAN:** Kommt innerhalb von 5 Minuten nach dem Einstecken keine WLAN-Verbindung zustande, soll die Firmware das WLAN bis zum nächsten Einstecken abschalten. Die Schutzfunktionen arbeiten weiter.

</details>

<a name="pin-belegung-esp32-c3" id="pin-belegung-esp32-c3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Spannung Seite A | Spannungsteiler, ADC-Eingang |
| 1 | Spannung Seite B | Spannungsteiler, ADC-Eingang |
| 2 | nicht verwendet | Strapping-Pin, Pull-up 10 kΩ |
| 3 | Abschaltsignal | Eingang, Low = die Hardware hat abgeschaltet |
| 4 | Temperatursensor an J2 | ADC-Eingang |
| 5 | Status-LED | dimmbar (PWM) |
| 8 | nicht verwendet | Strapping-Pin, Pull-up 10 kΩ |
| 9 | Programmierfläche IO9 | Strapping-Pin, Pull-up 10 kΩ; Low beim Start = Download-Modus |
| 10 | Gate-Treiber | High = Ausgang ein; ein Pull-down-Widerstand hält den Ausgang aus |
| 18, 19 | I²C Daten, Takt | Messbaustein INA237, Adresse 0x40 |
| 20, 21 | UART0 RX, TX | Programmierflächen |

Alle anderen GPIOs sind nicht angeschlossen.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (4)</b></summary>

- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind die Temperaturen beider Steckverbinder unter Last, die Abschaltzeiten, die Genauigkeit der Messung, die USB-Datenrate und die WLAN-Reichweite zu prüfen.
- Firmware: übersetzt und am Rechner simuliert; sie lief noch auf keiner Platine. Die hier beschriebenen Funktionen setzen sie voraus.
- Gehäuse: 3D-Druck, Status Entwurf, nicht durch einen Druck bestätigt.
- Das Datenblatt des Steckers J2 nennt keine Betriebsspannung, nur eine Prüfspannung von 100 V AC.

</details>

<a name="änderungen-gegenüber-der-v11" id="änderungen-gegenüber-der-v11"></a>

## Änderungen gegenüber der V1.1.0

- Vier Vias an der Buchse J1 haben 0,452 mm statt 0,447 mm Außendurchmesser und sind um wenige Mikrometer versetzt. Unter 0,45 mm berechnet JLCPCB einen Aufpreis.
- Eine gedruckte Marke oder Linie eines Nachbarbauteils liegt nicht mehr auf einer Lötfläche (3 Stellen). Die Marke für Stift 1 ist versetzt und kleiner. <sub><sup>*1</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.
- Gehäuse: Die Öffnung umschließt die Buchse J1 rundum mit 0,2 mm Luft. Boden und Deckel sind neu.
- Firmware 1.1.0: neue Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten).
- Firmware 1.1.1: „Switch on only at 5 V“ (nur bei 5 V einschalten) ist im Lieferzustand an; „Switch-on protection“ zeigt den Zustand im Klartext.
- Firmware 1.1.0: Nach der dritten Abschaltung wegen einer warmen Steckstelle bleibt der Ausgang aus, bis er in Home Assistant neu eingeschaltet oder der Smart Plug neu eingesteckt wird.
- Firmware 1.1.2: andere Messzeiten des Messbausteins INA237. Ein Kurzschluss im Betrieb wird erst abgeschaltet, wenn der größte Teil der Ladung aus den Kondensatoren des Netzteils abgeflossen ist. Bei 20 V bleibt der Schalttransistor im normalen Betrieb bis mindestens 10.000 µF (ältere Firmware: etwa 4000 µF) im Netzteil innerhalb seiner Grenzen und im ungünstigsten Fall bis etwa 1000 µF (unverändert). Gerechnet, nicht gemessen.

Schaltung, Bauteile, Bauteillagen und Maße sind dieselben wie bei der V1.1.0. Es gelten die [Änderungen der V1.1.0](../V1.1.0/README.md#deutsch) gegenüber der V1.0.0 einschließlich der angeschlossenen Massekontakte des Steckers J2.

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>*1 In der V1.1.0 bedeckt der Aufdruck je Lötfläche zwischen 0,006 mm² und 0,07 mm².</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([PDF](schematic/USB-C-Guard-60_V1.2.0_schematic_sheets_A4.pdf)) und die Übersicht in A3 mit allen Teilen in der Anordnung der Platine ([PDF](schematic/USB-C-Guard-60_V1.2.0_schematic_overview_A3.pdf)). Die PDF sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, Stückliste und Bestückungsliste für JLCPCB und für andere Fertiger sowie die Optionen für die Bestellung, siehe [README](manufacturing/README.md#deutsch). Bestückungsplan: [PDF](manufacturing/Assembly_USB-C-Guard-60_V1.2.0_top.pdf) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien des 3D-gedruckten Gehäuses |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, eigene Komponente und fertige Firmware-Images |

<a href="enclosure/README.md#deutsch"><img src="enclosure/USB-C-Smart-Plug-60_V1.2.0_enclosure_assembled.png" alt="3D-Ansicht: USB-C Smart Plug 60 V1.2.0 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
