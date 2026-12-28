<img src="../../../images/banner/dmx-nano-usb.jpg" width="100%" alt="DMX Nano USB V1.3.0">

<a name="dmx-nano-usb-v13" id="dmx-nano-usb-v13"></a>

# DMX Nano USB V1.3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.3.0 is a revision of the [DMX Nano USB](../README.md). It is based on [V1.2.0](../V1.2.0/README.md) and has the same functions and the same pin assignment. Date of the revision: 2026-12-24. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board is the smallest of the family.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.3.0</td><td align="center">2026‑12‑24</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-USB_V1.3.0_3d.png" alt="3D view of the DMX Nano USB V1.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_3d_top.png" width="100%" alt="Top side of the DMX Nano USB V1.3.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Nano USB V1.3.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_top.png" width="100%" alt="Top side of the bare board DMX Nano USB V1.3.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Nano USB V1.3.0, seen from below, rendered from the Gerber files"></td>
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

<details>
<summary><b>Full description</b></summary>

V1.3.0 is a revision of the [DMX Nano USB](../README.md). It is based on [V1.2.0](../V1.2.0/README.md) and has the same functions and the same pin assignment. Date of the revision: 2026-12-24. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board is the smallest of the family. In addition to the basic circuit it has 10 test points, a second LED for the DMX channel (GPIO5) and a third mounting hole.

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
| Datasheet check <sub><sup>*1</sup></sub> | ✅ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 All parts were checked against the datasheets on the final state; the loads are calculated, not measured.</sub><br>
<sub>*2 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. All messages have been evaluated; none of them requires a change to the board. The reported gaps below 0.09 mm are between copper of the same net. The printed text and outlines partly reach into openings of the solder mask and may be incomplete there.</sub><br>
<sub>*3 Calculated, not measured, for continuous operation with DMX sent into a terminated line and an average Wi-Fi load, with the enclosure of this revision. **Recommended room temperature: at most 12 °C** (pessimistic case of the enclosure model); in the normal case of the model it is 19 °C. The limiting part is the USB-C socket J1. With the 10 mm higher lid (variant, see the [enclosure](enclosure/README.md)): at most 15 °C, in the normal case 21 °C; the limiting part is the USB-C socket J1. Semiconductors, modules, inductors and capacitors keep a margin of 15 K to their maximum operating temperature; for the 3.3 V converter U8 this applies to the junction, not to the ambient rating of 85 °C. The push button, the LEDs, the USB-C socket and the XLR sockets keep a margin of only 5 K to the maximum operating temperature stated in their datasheets (USB-C and XLR 80 °C, the others 85 °C), because I found no type with a noticeably larger reserve. During continuous Wi-Fi transmission at full power the firmware has to limit the power.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered; the antenna is at the right edge of the board, and the area around it is free of copper on all layers |
| PCB | 50.0 × 50.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; standard 0.5 oz inner layers with the JLC stackup JLC04161H-7628 are sufficient), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 69 parts and 10 test points (79 positions). 66 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 3 through-hole parts are soldered by hand: J2, JP1 and U12. |
| Power supply | 5 V through USB-C (J1) |
| USB | USB-C J1 at the front edge, data lines connected to the native USB of the ESP32-C3 (GPIO18, GPIO19), ESD protection device SRV05-4 |
| DMX512 | one port with the transceiver ISO1410B, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, protection diode PSM712, current measurement of the driver |
| Socket for DMX | XLR3 NC3FAH1 (J2), female, at the front edge |
| Termination | 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-C3 (firmware, log) |
| J2 | XLR3, female | DMX (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| JP1 | pin header, 2 pins | Termination 120 ohm (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO9) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 to TP12 | test points | Measuring points for supplies and signals: 3V3, ESP32-C3 EN, TXD0, GND, 5 V, RXD0, DMX A, DMX B, isolated GND, isolated 5 V. The numbers TP3 and TP7 are not used; the other numbers are the same as on the DMX Mini LAN and the DMX Mini USB. |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed.

<details>
<summary><b>Connectors and controls: Notes</b></summary>

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Nano-USB_V1.3.0_top.pdf`](manufacturing/Assembly_DMX-Nano-USB_V1.3.0_top.pdf).

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied through USB-C with 5 V. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The input has a protection diode SMAJ15CA, an ESD protection device SRV05-4 at the data lines and an electronic fuse TPS259470A. The fuse switches off at overvoltage and blocks reverse current into the source. It limits the current to about 1 A (resistor R6 with 3.3 kohm).
- A buck converter SY8089 generates the 3.3 V of the board.
- Current from USB-C (calculated): up to about 0.47 A. A power supply rated at least 1 A should be used. The board requests only the standard current (5.1 kohm at the CC lines). The transceiver ISO1410B works on the isolated side from 3 V. Over the permitted supply range (USB-C 4.5 to 5.25 V) about 4.1 V remain there in the worst case (calculated, not measured), so the supply voltage does not restrict the operation. The output level on the DMX line falls with this voltage; the datasheet states it for 3 to 3.6 V and for 4.5 to 5.5 V, not for the range between. A short USB cable is therefore still recommended.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO1410B). The driver enable and the receiver enable are connected and are driven by GPIO0. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start. Exception with the default setting of the firmware: if a port was transmitting when the board restarted, it sends the value 0 for 10 seconds first, see [firmware](firmware/README.md).
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the socket J2, which has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band in the copper layers. The DC/DC converter and the ISO1410B cross it.
- All three mounting holes are connected to GND of the logic side; none of them is on the DMX side.
- **Known limit of the design:** in a permanent short circuit of a single wire against the isolated ground with the full current (250 mA, typical value of the datasheet), the firmware has to recognise the fault and switch the driver off. Without it the ISO1410B would reach about 145 °C at 45 °C air inside the enclosure (calculated; maximum rating 150 °C). According to the datasheet (SLLSF22I, page 27) its own thermal shutdown acts only at 170 °C typical, above the maximum rating. The stated temperature applies only to 45 °C air inside the enclosure. If the room temperature and with it the air inside is higher, the temperature of the part rises as well; it can then exceed the maximum rating of 150 °C without the thermal shutdown acting. In the pessimistic case of the enclosure model this already happens at a room temperature of 25 °C (calculated, not measured). A series resistor of 4.7 ohm (rated 0.33 W) then carries about 0.29 W, about 89 % of its rated power (calculated). As long as no firmware runs, the driver is off. This is to be measured on the first sample.
- The datasheet of the ISO1410B does not state the capacitance of the bus pins. The protection diode and the copper account for about 80 to 85 pF per DMX wire (calculated); ANSI E1.11 allows at most 125 pF, so about 40 pF remain for the transceiver. Whether this is kept has to be measured on the first build.
- The driver current of the DMX side is measured (shunt in the ground return of U12, GPIO4). If three readings in a row (about 60 ms) are more than 130 mA above the learnt idle value, the firmware switches the driver off, reports a bus fault and tries again every 30 seconds. The threshold is calculated and has not been checked on hardware; its uncertainty is about ±12 to ±20 mA. A short circuit between Data + and Data − is meant to be recognised; with a transceiver at the lower end of its datasheet values it can stay below the threshold as well. A short circuit of a single wire to the DMX common is recognised only when the average current exceeds the threshold; this depends on the transmitted values. Where a fault remains unrecognised, the average current is below the threshold, and the temperature of the transceiver stays within the limits (calculated). Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- While the transmitter is on, packets with start code 0 and 512 slots are sent every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). On reception only packets with start code 0 are evaluated; after 2 seconds without a packet the value reports −1 and the signal is reported as lost.
- A DMX line is terminated once, at its far end. With more than two terminators on one line, the driver current rises, and the current guard may switch the output off and report a bus fault.
- The termination is a 120 ohm resistor between A and B, designed for normal DMX signal levels. A foreign voltage between A and B while the termination is switched on can overload the resistors. The firmware cannot read or change the jumper.
- The DMX port is galvanically isolated from the rest of the board (marked ISO). The isolation breaks ground loops; it is not an isolation for mains voltage.
- ANSI E1.11 specifies 5-pin XLR. This board has one 3-pin socket, because many common devices use 3-pin XLR; this is a deliberate deviation from the standard. All DMX connectors are female sockets, also for receiving; receiving from a console with a standard DMX cable therefore needs a male-to-male adapter.
- The 3-pin socket (Neutrik NC3FAH1) connects pin 1 (DMX common) to its metal shell. In a conductive front panel that is connected to ground or protective earth, this bridges the galvanic isolation. Such a panel needs an insulating layer between the socket flange and the panel (for example polyimide film or a plastic washer), a cutout in which the metal of the socket touches nothing, and screws that do not bridge the isolation. The printed enclosure of this project is made of plastic and needs none of this.
- Only one DMX controller may send on a DMX line.

</details>

<a name="pin-assignment-esp32-c3" id="pin-assignment-esp32-c3"></a>

<details>
<summary><b>Pin assignment (ESP32-C3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | DMX direction (DE and /RE of the ISO1410B) | pull-down 10 kohm; low = receive, high = send |
| 1 | DMX RX (ISO1410B pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO1410B pin D) | strapping pin, pull-up 10 kohm |
| 3 | Status LED STAT | |
| 4 | DMX driver current | shunt and filter 100 kΩ / 100 nF, ADC input |
| 5 | DMX LED CH1 | |
| 8 | not used | strapping pin, pull-up 10 kohm |
| 9 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20, 21 | UART0 RXD0, TXD0 | test points, not used by the firmware |

All other GPIOs (6, 7, 10) are not connected. The LED CH1 and the test points of UART0 use their own pins.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the USB cable is plugged in. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to the test point of GPIO21 (TXD0, 115200 baud).
- **Wi-Fi:** the board has no LAN. The configuration opens the setup access point "DMX Nano USB Setup" when there is no Wi-Fi connection; the network can also be entered through the USB-C port (Improv). The [README of the firmware](firmware/README.md) describes the procedure.
- **Wi-Fi:** the published configuration does not set a transmit power; the default of ESPHome applies (20 dBm). A lower value is set with `output_power` under `wifi:`; the variable `wlan_leistung_qdbm` of the package `wlan_sicherheitsnetz.yaml` then has to be changed to the same value (in 0.25 dBm). Lowering it is intended only after a measurement. Wi-Fi channels 1, 6 and 11 are recommended.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.
- **Safety net:** above a chip temperature of 89 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (2)</b></summary>

- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).
- No value on this page has been measured. On the first build the idle value and the threshold of the current measurement (with one and two terminators and with a short circuit between the data wires), the capacitance of the DMX wires, the supply of the isolated DMX side while sending, plugging in a USB cable that already carries voltage (20 times at about 5.2 V) and the temperatures in the closed enclosure are to be checked.

</details>

<a name="changes-from-v12" id="changes-from-v12"></a><a name="changes-from-v120" id="changes-from-v120"></a>

<details>
<summary><b>Changes from V1.2.0</b></summary>

- **DMX transceiver ISO1410B** (ISO1410BDWR) instead of the ISO3088. It is specified up to 125 °C ambient temperature instead of 85 °C, works from 3 V on the isolated side instead of 4.5 V, has limited slopes (240 to 680 ns) and a specified ESD protection at the bus pins (±16 kV contact discharge according to IEC 61000-4-2). Its data rate of up to 500 kbit/s is twice the data rate of DMX512. <sub><sup>*1</sup></sub>
- **Current guard:** the threshold is 130 mA instead of 95 mA of extra current, because the new transceiver delivers more current into the line. <sub><sup>*2</sup></sub>
- **Push button SW1:** GT-TW084A-H015-L1 (G-Switch), specified for −40 to +85 °C, instead of the previous type, for which +70 °C is documented. Height, operating force and travel are the same.
- **USB-C socket:** the two guide holes are moved by 0.06 mm to the position in the drawing of the manufacturer.
- **Layout:** narrow gaps between copper areas of the same net are closed (3V3).
- **Enclosure:** more ventilation slots, see [enclosure](enclosure/README.md).
- **Firmware:** before the transmitter goes off, the value 0 is sent, also after a restart while transmitting. The setting `dmx_zero_before_stop` switches this; the default is "on". See [firmware](firmware/README.md).
- The title on the board reads V1.3.

<sub>*1 The pins 7 and 10 of the ISO1410B are not connected inside the part; on the board they stay connected to ground, which the datasheet allows. The datasheet does not state the capacitance of the bus pins; it is to be measured on the first build (see the section DMX).</sub><br>
<sub>*2 Shunt in the ground return of the isolated DC/DC converter U12 (R_S1 and R_S2, 2 × 1 Ω in parallel), filter 100 kΩ / 100 nF, measured on GPIO4. Three readings in a row above the threshold (60 ms) switch the driver off; after 30 seconds it is tested again. Normal transmission into a line with two terminators takes about 65 to 95 mA of extra current, depending on the transmitted values, a short circuit between the data wires about 160 mA or more (calculated from typical curves of the datasheet, not measured).</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Nano-USB_V1.3.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-USB_V1.3.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Nano-USB_V1.3.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-USB_V1.3.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Nano-USB_V1.3.0_top.pdf`](manufacturing/Assembly_DMX-Nano-USB_V1.3.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-nano-usb-v13-1" id="dmx-nano-usb-v13-1"></a>

# DMX Nano USB V1.3.0

Die V1.3.0 ist eine Fassung des [DMX Nano USB](../README.md#deutsch). Sie baut auf der [V1.2.0](../V1.2.0/README.md#deutsch) auf und hat dieselben Funktionen und dieselbe Pin-Belegung. Datum der Fassung: 2026-12-24. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.3.0</td><td align="center">24.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-USB_V1.3.0_3d.png" alt="3D-Ansicht des DMX Nano USB V1.3.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_3d_top.png" width="100%" alt="Oberseite des DMX Nano USB V1.3.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Nano USB V1.3.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Nano USB V1.3.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.3.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Nano USB V1.3.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die V1.3.0 ist eine Fassung des [DMX Nano USB](../README.md#deutsch). Sie baut auf der [V1.2.0](../V1.2.0/README.md#deutsch) auf und hat dieselben Funktionen und dieselbe Pin-Belegung. Datum der Fassung: 2026-12-24. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine ist die kleinste der Familie. Zusätzlich zur Grundschaltung hat sie 10 Testpunkte, eine zweite LED für den DMX-Kanal (GPIO5) und ein drittes Befestigungsloch.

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
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ✅ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Alle Teile am Endstand gegen die Datenblätter geprüft; Belastungen gerechnet, nicht gemessen.</sub><br>
<sub>*2 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Alle Meldungen sind ausgewertet; keine davon erfordert eine Änderung an der Platine. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Der Aufdruck reicht an einigen Stellen in Öffnungen des Lötstopplacks und kann dort unvollständig sein.</sub><br>
<sub>*3 Gerechnet, nicht gemessen, für Dauerbetrieb mit DMX-Senden in eine abgeschlossene Leitung und mittlere WLAN-Last, mit dem Gehäuse dieser Fassung. **Empfohlene Raumtemperatur: höchstens 12 °C** (ungünstiger Fall des Gehäusemodells); im normalen Fall des Modells sind es 19 °C. Begrenzend ist die USB-C-Buchse J1. Mit dem 10 mm höheren Deckel (Variante, siehe [Gehäuse](enclosure/README.md#deutsch)): höchstens 15 °C, im normalen Fall 21 °C; begrenzend ist die USB-C-Buchse J1. Halbleiter, Module, Spulen und Kondensatoren behalten dabei 15 K Abstand zu ihrer höchsten Betriebstemperatur; beim 3,3-V-Wandler U8 gilt das für die Sperrschicht, nicht für die Umgebungsangabe von 85 °C. Taster, LEDs, USB-C-Buchse und XLR-Buchsen behalten nur 5 K Abstand zu der im Datenblatt genannten höchsten Betriebstemperatur (USB-C und XLR 80 °C, übrige 85 °C), weil ich keinen Typ mit merklich mehr Reserve gefunden habe. Bei dauerndem WLAN-Senden mit voller Leistung muss die Firmware die Leistung begrenzen.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet; die Antenne liegt am rechten Rand der Platine, die Fläche darum ist auf allen Lagen frei von Kupfer |
| Leiterplatte | 50,0 × 50,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen mit dem Standard 0,5 oz und dem JLC-Lagenaufbau JLC04161H-7628 reichen), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 69 Bauteile und 10 Testpunkte (79 Positionen). 66 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 3 bedrahtete Bauteile werden von Hand gelötet: J2, JP1 und U12. |
| Stromversorgung | 5 V über USB-C (J1) |
| USB | USB-C J1 an der Vorderkante, Datenleitungen am nativen USB des ESP32-C3 (GPIO18, GPIO19), ESD-Schutzbaustein SRV05-4 |
| DMX512 | ein Anschluss mit dem Baustein ISO1410B, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm, Schutzdiode PSM712 und Strommessung des Treibers |
| Buchse für DMX | XLR3 NC3FAH1 (J2), weiblich, an der Vorderkante |
| Abschluss | 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-C3 (Firmware, Protokoll) |
| J2 | XLR3, weiblich | DMX (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO9) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 bis TP12 | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-C3, TXD0, GND, 5 V, RXD0, DMX A, DMX B, getrenntes GND, getrennte 5 V. Die Nummern TP3 und TP7 sind nicht belegt; die übrigen Nummern sind dieselben wie beim DMX Mini LAN und beim DMX Mini USB. |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine.

<details>
<summary><b>Anschlüsse und Bedienelemente: Anmerkungen</b></summary>

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-USB_V1.3.0_top.pdf`](manufacturing/Assembly_DMX-Nano-USB_V1.3.0_top.pdf).

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C mit 5 V versorgt. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Der Eingang hat eine Schutzdiode SMAJ15CA, an den Datenleitungen einen ESD-Schutzbaustein SRV05-4 und eine elektronische Sicherung TPS259470A. Die Sicherung schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Sie begrenzt den Strom auf etwa 1 A (Widerstand R6 mit 3,3 kOhm).
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Strom aus USB-C (gerechnet): bis etwa 0,47 A. Das Netzteil sollte mindestens 1 A liefern. Die Platine fordert nur den Standardstrom an (5,1 kOhm an den CC-Leitungen). Der Transceiver ISO1410B arbeitet auf der getrennten Seite ab 3 V. Über den zulässigen Bereich der Versorgung (USB-C 4,5 bis 5,25 V) bleiben dort im ungünstigsten Fall etwa 4,1 V (gerechnet, nicht gemessen), die Versorgungsspannung schränkt den Betrieb also nicht ein. Der Ausgangspegel an der DMX-Leitung sinkt mit dieser Spannung; das Datenblatt nennt ihn für 3 bis 3,6 V und für 4,5 bis 5,5 V, nicht für den Bereich dazwischen. Ein kurzes USB-Kabel ist deshalb weiterhin sinnvoll.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO1410B). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO0 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start. Ausnahme mit der Vorgabe der Firmware: Hat ein Anschluss gesendet, als die Platine neu startete, sendet er zuerst 10 Sekunden lang den Wert 0, siehe [Firmware](firmware/README.md#deutsch).
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zur Buchse J2, die eine Schutzdiode PSM712 hat.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band in den Kupferlagen. Der DC/DC-Wandler und der ISO1410B überbrücken es.
- Alle drei Befestigungslöcher sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite.
- **Bekannte Grenze des Entwurfs:** Bei einem dauernden Kurzschluss einer einzelnen Ader gegen die getrennte Masse mit vollem Strom (250 mA, typischer Wert des Datenblatts) muss die Firmware den Fehler erkennen und den Treiber abschalten. Ohne sie würde der ISO1410B bei 45 °C Innenluft etwa 145 °C erreichen (gerechnet; Höchstwert 150 °C). Seine eigene Übertemperaturabschaltung greift laut Datenblatt (SLLSF22I, Seite 27) erst bei typisch 170 °C, also über dem Höchstwert. Die genannte Temperatur gilt nur für 45 °C Innenluft. Ist die Raumtemperatur und damit die Innenluft höher, steigt auch die Temperatur des Bausteins; sie kann dann den Höchstwert von 150 °C überschreiten, ohne dass die Übertemperaturabschaltung greift. Im ungünstigen Fall des Gehäusemodells geschieht das schon bei 25 °C Raumtemperatur (gerechnet, nicht gemessen). Ein Längswiderstand von 4,7 Ohm (0,33 W) führt dabei etwa 0,29 W, das sind etwa 89 % seiner Nennleistung (gerechnet). Solange keine Firmware läuft, ist der Treiber aus. Dies ist am ersten Muster zu messen.
- Das Datenblatt des ISO1410B nennt keine Kapazität der Bus-Pins. Schutzdiode und Kupfer machen je DMX-Ader etwa 80 bis 85 pF aus (gerechnet); ANSI E1.11 erlaubt höchstens 125 pF, für den Transceiver bleiben also etwa 40 pF. Ob das eingehalten ist, muss am ersten Aufbau gemessen werden.
- Der Treiberstrom der DMX-Seite wird gemessen (Shunt in der Masserückleitung von U12, GPIO4). Liegen drei Messwerte nacheinander (etwa 60 ms) mehr als 130 mA über dem gelernten Ruhewert, schaltet die Firmware den Treiber ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. Die Schwelle ist gerechnet und nicht an Hardware geprüft; ihre Unsicherheit beträgt etwa ±12 bis ±20 mA. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −; mit einem Transceiver am unteren Ende seiner Datenblattwerte kann auch er unter der Schwelle bleiben. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse wird nur erkannt, wenn der mittlere Strom die Schwelle überschreitet; das hängt von den gesendeten Werten ab. Bleibt ein Fehler unerkannt, liegt der mittlere Strom unter der Schwelle, und die Temperatur des Transceivers bleibt innerhalb der Grenzen (gerechnet). Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- Bei eingeschaltetem Sender werden alle 25 ms Pakete mit Startcode 0 und 512 Slots gesendet (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beim Empfang werden nur Pakete mit Startcode 0 ausgewertet; nach 2 Sekunden ohne Paket meldet der Wert −1, und das Signal wird als verloren gemeldet.
- Eine DMX-Leitung wird einmal abgeschlossen, an ihrem fernen Ende. Mit mehr als zwei Abschlusswiderständen an einer Leitung steigt der Treiberstrom, und der Stromwächter kann den Ausgang abschalten und einen Busfehler melden.
- Der Abschluss ist ein Widerstand von 120 Ohm zwischen A und B, ausgelegt für normale DMX-Pegel. Eine fremde Spannung zwischen A und B bei eingeschaltetem Abschluss kann die Widerstände überlasten. Die Firmware kann den Jumper weder lesen noch umschalten.
- Der DMX-Anschluss ist galvanisch vom Rest der Platine getrennt (Kennzeichnung ISO). Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- ANSI E1.11 sieht 5-polige XLR vor. Diese Platine hat eine 3-polige Buchse, weil viele verbreitete Geräte 3-polige XLR verwenden; das ist eine bewusste Abweichung von der Norm. Alle DMX-Anschlüsse sind Buchsen, auch zum Empfangen; zum Empfang von einem Pult mit einem üblichen DMX-Kabel ist deshalb ein Adapter Stecker–Stecker nötig.
- Die 3-polige Buchse (Neutrik NC3FAH1) verbindet Stift 1 (DMX-Masse) mit ihrem Metallgehäuse. In einer leitenden Frontplatte, die mit Erde oder Schutzleiter verbunden ist, ist damit die galvanische Trennung überbrückt. Eine solche Frontplatte braucht eine isolierende Zwischenlage zwischen Buchsenflansch und Frontplatte (zum Beispiel Polyimidfolie oder eine Kunststoffscheibe), einen Ausschnitt, in dem das Metall der Buchse nichts berührt, und Schrauben, die die Trennung nicht überbrücken. Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und braucht nichts davon.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden.

</details>

<a name="pin-belegung-esp32-c3" id="pin-belegung-esp32-c3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | DMX-Richtung (DE und /RE des ISO1410B) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 1 | DMX RX (ISO1410B Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO1410B Pin D) | Strapping-Pin, Pull-up 10 kOhm |
| 3 | Status-LED STAT | |
| 4 | Treiberstrom DMX | Shunt und Filter 100 kΩ / 100 nF, ADC-Eingang |
| 5 | DMX-LED CH1 | |
| 8 | nicht verwendet | Strapping-Pin, Pull-up 10 kOhm |
| 9 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20, 21 | UART0 RXD0, TXD0 | Testpunkte, von der Firmware nicht verwendet |

Alle anderen GPIOs (6, 7, 10) sind nicht angeschlossen. Die LED CH1 und die Testpunkte von UART0 haben eigene Pins.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf den Testpunkt von GPIO21 (TXD0, 115200 Baud).
- **WLAN:** Die Platine hat kein LAN. Die Konfiguration öffnet den Einrichtungs-Zugangspunkt „DMX Nano USB Setup“, wenn keine WLAN-Verbindung besteht; das WLAN kann auch über den USB-C-Anschluss (Improv) eingetragen werden. Die [README der Firmware](firmware/README.md#deutsch) beschreibt den Ablauf.
- **WLAN:** Die veröffentlichte Konfiguration stellt keine Sendeleistung ein; es gilt die Voreinstellung von ESPHome (20 dBm). Ein kleinerer Wert wird mit `output_power` unter `wifi:` eingestellt; die Variable `wlan_leistung_qdbm` des Pakets `wlan_sicherheitsnetz.yaml` ist dann auf denselben Wert zu ändern (in 0,25 dBm). Ein Absenken ist nur nach einer Messung vorgesehen. Empfohlen sind die WLAN-Kanäle 1, 6 und 11.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.
- **Thermische Sicherung:** Ab einer Chiptemperatur von 89 °C senkt die Firmware die WLAN-Sendeleistung stufenweise und hebt sie wieder an, wenn die Platine abgekühlt ist.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (2)</b></summary>

- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).
- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind der Ruhewert und die Schwelle der Strommessung (mit einem und zwei Abschlüssen und mit einem Kurzschluss zwischen den Datenadern), die Kapazität der DMX-Adern, die Versorgung der getrennten DMX-Seite beim Senden, das Einstecken eines Spannung führenden USB-Kabels (20-mal bei etwa 5,2 V) und die Temperaturen im geschlossenen Gehäuse zu prüfen.

</details>

<a name="änderungen-gegenüber-der-v12" id="änderungen-gegenüber-der-v12"></a><a name="änderungen-gegenüber-der-v120" id="änderungen-gegenüber-der-v120"></a>

<details>
<summary><b>Änderungen gegenüber der V1.2.0</b></summary>

- **DMX-Transceiver ISO1410B** (ISO1410BDWR) statt des ISO3088. Er ist bis 125 °C Umgebungstemperatur statt 85 °C angegeben, arbeitet auf der getrennten Seite ab 3 V statt 4,5 V, hat begrenzte Flanken (240 bis 680 ns) und einen angegebenen ESD-Schutz an den Bus-Pins (±16 kV Kontaktentladung nach IEC 61000-4-2). Seine Datenrate von bis zu 500 kbit/s ist das Doppelte der Datenrate von DMX512. <sub><sup>*1</sup></sub>
- **Stromwächter:** Die Schwelle liegt bei 130 mA statt 95 mA Zusatzstrom, weil der neue Transceiver mehr Strom in die Leitung liefert. <sub><sup>*2</sup></sub>
- **Taster SW1:** GT-TW084A-H015-L1 (G-Switch), angegeben für −40 bis +85 °C, statt des bisherigen Typs, für den +70 °C belegt sind. Bauhöhe, Betätigungskraft und Schaltweg sind gleich.
- **USB-C-Buchse:** Die zwei Führungslöcher sind um 0,06 mm auf die Lage der Herstellerzeichnung versetzt.
- **Layout:** Schmale Spalte zwischen Kupferflächen desselben Netzes sind geschlossen (3V3).
- **Gehäuse:** mehr Lüftungsschlitze, siehe [Gehäuse](enclosure/README.md#deutsch).
- **Firmware:** Bevor der Sender ausgeht, wird der Wert 0 gesendet, auch nach einem Neustart während des Sendens. Die Einstellung `dmx_zero_before_stop` schaltet das um; die Vorgabe ist „ein“. Siehe [Firmware](firmware/README.md#deutsch).
- Der Aufdruck auf der Platine lautet V1.3.

<sub>*1 Die Pins 7 und 10 des ISO1410B sind im Baustein nicht angeschlossen; auf der Platine liegen sie weiter an Masse, was das Datenblatt erlaubt. Die Kapazität der Bus-Pins steht nicht im Datenblatt; sie ist am ersten Aufbau zu messen (siehe Abschnitt DMX).</sub><br>
<sub>*2 Shunt in der Masserückleitung des getrennten DC/DC-Wandlers U12 (R_S1 und R_S2, 2 × 1 Ω parallel), Filter 100 kΩ / 100 nF, gemessen an GPIO4. Drei Messungen in Folge über der Schwelle (60 ms) schalten den Treiber ab; nach 30 Sekunden wird erneut geprüft. Normales Senden in eine Leitung mit zwei Abschlüssen nimmt je nach gesendeten Werten etwa 65 bis 95 mA Zusatzstrom auf, ein Kurzschluss zwischen den Datenadern etwa 160 mA oder mehr (gerechnet aus typischen Kurven des Datenblatts, nicht gemessen).</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Nano-USB_V1.3.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-USB_V1.3.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Nano-USB_V1.3.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-USB_V1.3.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Nano-USB_V1.3.0_top.pdf`](manufacturing/Assembly_DMX-Nano-USB_V1.3.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild |

</details>
