<img src="../../../images/banner/dmx-mini-usb.jpg" width="100%" alt="DMX Mini USB V1.2.0">

<a name="dmx-mini-usb-v12" id="dmx-mini-usb-v12"></a>

# DMX Mini USB V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.2.0 is a revision of the [DMX Mini USB](../README.md). It is based on [V1.1.0](../V1.1.0/README.md) and has the same functions; the pin assignment is the one of V1.1.0 with one addition, GPIO7 for the current measurement of the DMX driver. Date of the revision: 2026-12-22. The board connects one galvanically isolated DMX512 port (XLR3 and XLR5 in parallel) with a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-S3.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V1.3.0](../V1.3.0/README.md).** It uses the DMX transceiver ISO1410B, which is specified up to 125 °C ambient temperature instead of 85 °C, and a push button that is specified up to 85 °C instead of 70 °C. Its firmware sends the value 0 on all channels before the transmitter goes off and after a restart while transmitting; the firmware of this folder does not.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">2026‑12‑22</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-USB_V1.2.0_3d.png" alt="3D view of the DMX Mini USB V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_3d_top.png" width="100%" alt="Top side of the DMX Mini USB V1.2.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Mini USB V1.2.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_top.png" width="100%" alt="Top side of the bare board DMX Mini USB V1.2.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Mini USB V1.2.0, seen from below, rendered from the Gerber files"></td>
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

V1.2.0 is a revision of the [DMX Mini USB](../README.md). It is based on [V1.1.0](../V1.1.0/README.md) and has the same functions; the pin assignment is the one of V1.1.0 with one addition, GPIO7 for the current measurement of the DMX driver. Date of the revision: 2026-12-22. The board connects one galvanically isolated DMX512 port (XLR3 and XLR5 in parallel) with a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-S3. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The DMX side is the same as on the [DMX Mini LAN](../../Mini-LAN/README.md); the board has no LAN and no Power over Ethernet.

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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ✅ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 All parts were checked against the datasheets on the final state; the loads are calculated, not measured.</sub><br>
<sub>*2 Checked before the last corrections of the board. Since then parts of the copper, the holes and the printed text have changed; the check has to be repeated with the present files.</sub><br>
<sub>*3 Calculated, not measured: 45 °C air inside the closed enclosure, all operating cases within the limits.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM), soldered; the antenna is at the rear edge on the right, and the area around it is free of copper on all layers |
| PCB | 75.6 × 50.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; standard 0.5 oz inner layers with the JLC stackup JLC04161H-7628 are sufficient), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 68 parts and 10 test points (78 positions). 64 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 4 through-hole parts are soldered by hand: J2, J3, JP1 and U12. |
| Power supply | 5 V through USB-C (J1) |
| USB | USB-C J1 at the front edge, data lines connected to the native USB of the ESP32-S3 (GPIO19, GPIO20), ESD protection device SRV05-4 |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, one protection diode PSM712, current measurement of the driver |
| Sockets for DMX | XLR3 NC3FAH1 (J2) and XLR5 NC5FAH (J3), both female, connected in parallel, at the front edge |
| Termination | 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J2 | XLR3, female | DMX (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J3 | XLR5, female | DMX, in parallel with J2 (pins 1 to 3 as J2, pins 4 and 5 not connected) |
| JP1 | pin header, 2 pins | Termination 120 ohm (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO0) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 to TP12 | test points | Measuring points for supplies and signals: 3V3, ESP32-S3 EN, TXD0, GND, 5 V, RXD0, DMX A, DMX B, isolated GND, isolated 5 V. The numbers TP3 and TP7 are not used; the other numbers are the same as on the DMX Mini LAN. |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed.

<details>
<summary><b>Connectors and controls: Notes</b></summary>

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Mini-USB_V1.2.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.2.0_top.pdf).

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied through USB-C with 5 V. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The input has a protection diode SMAJ15CA, an ESD protection device SRV05-4 at the data lines and an electronic fuse TPS259470A. The fuse switches off at overvoltage and blocks reverse current into the source. It limits the current to about 1 A (resistor R6 with 3.3 kohm).
- A buck converter SY8089 generates the 3.3 V of the board.
- Current from USB-C (calculated): up to about 0.4 A. A power supply rated at least 1 A should be used. The board requests only the standard current (5.1 kohm at the CC lines). With less than about 4.85 V at the USB-C socket the supply of the isolated DMX side can fall below 4.5 V in the worst case (calculated, not measured). The ISO3088 then works outside the range for which its datasheet guarantees the output level. A power supply with at least 5.0 V and a short cable are therefore recommended.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO21. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the two XLR sockets. One protection diode PSM712 at the XLR3 socket J2 serves both sockets.
- The isolation barrier between the logic side and the DMX side is a free band in the copper layers. The DC/DC converter and the ISO3088 cross it. All parts of the DMX side are at the same positions as on the DMX Mini LAN.
- The mounting hole H3 at the left edge above the XLR5 socket J3 has no copper and is not connected to any net. The copper of the isolated DMX side keeps at least 3.0 mm from the edge of this hole on all layers, so that a screw in it does not bridge the isolation. The other two mounting holes are plated and connected to GND.
- **Known limit of the design:** in a short circuit between A and B while the board is sending, the current guard is designed to switch the driver off after about 60 ms; the ISO3088 also limits the current and switches off thermally. In the worst case the series resistors of 4.7 ohm (rated 0.33 W) carry about 0.19 W, which is 57 % of their rated power (calculated). This is to be measured on the first sample.
- The driver current of the DMX side is measured (shunt in the ground return of U12, GPIO7). If three readings in a row (about 60 ms) are more than 95 mA above the learnt idle value, the firmware switches the driver off, reports a bus fault and tries again every 30 seconds. The threshold is calculated and has not been checked on hardware. A short circuit between Data + and Data − is meant to be recognised. A short circuit of a single wire to the DMX common can remain unrecognised, depending on the transmitted values; the transceiver then limits the current itself, and its temperature stays within the limits (calculated). Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- While the transmitter is on, packets with start code 0 and 512 slots are sent every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). On reception only packets with start code 0 are evaluated; after 2 seconds without a packet the value reports −1 and the signal is reported as lost.
- A DMX line is terminated once, at its far end. With more than two terminators on one line, the driver current rises, and the current guard may switch the output off and report a bus fault.
- The termination is a 120 ohm resistor between A and B, designed for normal DMX signal levels. A foreign voltage between A and B while the termination is switched on can overload the resistors. The firmware cannot read or change the jumper.
- The DMX port is galvanically isolated from the rest of the board (marked ISO). The isolation breaks ground loops; it is not an isolation for mains voltage.
- ANSI E1.11 specifies 5-pin XLR. This board has a 5-pin and a 3-pin socket. All DMX connectors are female sockets, also for receiving; receiving from a console with a standard DMX cable therefore needs a male-to-male adapter.
- The 3-pin socket (Neutrik NC3FAH1) connects pin 1 (DMX common) to its metal shell. In a conductive front panel that is connected to ground or protective earth, this bridges the galvanic isolation. Such a panel needs an insulating layer between the socket flange and the panel (for example polyimide film or a plastic washer), a cutout in which the metal of the socket touches nothing, and screws that do not bridge the isolation. The printed enclosure of this project is made of plastic and needs none of this. The shell contact of the 5-pin socket J3 is not connected.
- Only one DMX controller may send on a DMX line.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 1 | DMX RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO3088 pin D) | |
| 7 | DMX driver current | shunt and filter 100 kΩ / 100 nF, ADC input |
| 16 | Status LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX direction (DE and /RE) | pull-down 10 kohm; low = receive, high = send |
| 43, 44 | UART0 TXD0, RXD0 | test points, not used by the firmware |
| 47 | DMX LED CH1 | |

All other GPIOs are not connected. The assignment is the same as on the DMX Mini LAN without the pins of the LAN.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO47 is free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8.
- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the USB cable is plugged in. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to the test point of GPIO43 (TXD0, 115200 baud).
- **Wi-Fi:** the board has no LAN. The Wi-Fi network is entered in the configuration or through the USB-C port (Improv). The [README of the firmware](firmware/README.md) describes the procedure.
- **Wi-Fi:** the published configuration does not set a transmit power; the default of ESPHome applies (20 dBm). A lower value is set with `output_power` under `wifi:`; the variable `wlan_leistung_qdbm` of the package `wlan_sicherheitsnetz.yaml` then has to be changed to the same value (in 0.25 dBm). Lowering it is intended only after a measurement. Wi-Fi channels 1, 6 and 11 are recommended.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.
- **Safety net:** above a chip temperature of 96 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (4)</b></summary>

- A row of ground vias along the module edge, as on the Mini LAN, is not possible on this board: the module pads reach to 0.5 mm of the edge, and the two remaining gaps are the zones of the screw heads.
- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).
- No value on this page has been measured. On the first build the idle value and the threshold of the current measurement, plugging in a USB cable that already carries voltage (20 times at about 5.2 V) and the temperatures in the closed enclosure are to be checked.
- Wi-Fi: the isolated DC/DC converter U12 (10.2 mm high) stands 8.9 mm beside the antenna of the module. The Wi-Fi signal strength is to be checked on the first sample.

</details>

<a name="changes-from-v11" id="changes-from-v11"></a><a name="changes-from-v110" id="changes-from-v110"></a>

<details>
<summary><b>Changes from V1.1.0</b></summary>

- **Current measurement of the DMX driver:** the board now measures the current of the DMX side. If the current rises clearly above the learnt idle value, as in a short circuit between the data wires, the firmware switches the driver off, reports a bus fault and tries again every 30 seconds. <sub><sup>*1</sup></sub>
- **Ceramic capacitors:** all ceramic capacitors are X7R or C0G. <sub><sup>*2</sup></sub>
- **Capacitor at the overvoltage input of the USB fuse** (470 pF), so that plugging in a live USB cable does not leave the board switched off. <sub><sup>*3</sup></sub>
- **One protection diode PSM712** at the XLR3 socket J2 now protects both sockets; the diode D3 at the XLR5 socket J3 is removed. <sub><sup>*4</sup></sub>
- **XLR5 socket:** the shell contact of J3 is no longer connected to the isolated ground, so that an earthed front panel does not bridge the isolation through this contact.
- **Markings:** the DMX ports are marked ISO; the text at the jumper reads `TERM`, `120R`, `JMP:ON` and `OPEN:OFF`.
- **Layout:** the annular rings of the vias are at least 0.1 mm, except for the 12 vias in the ground pad of the ESP32-S3 module (0.05 mm: drill 0.3 mm, diameter 0.40 mm, the published minimum of JLCPCB), and several parts, tracks and vias are moved so that solder pads and the assembly spacing of JLCPCB are respected.
- **Silk screen:** the back carries the RamsetTV logo and a large octopus.
- **Enclosure:** the enclosure carries the same markings; it is intended to be printed in ASA or ABS.
- **Firmware:** thermal safety net for the Wi-Fi transmit power, MARK AFTER BREAK 20 µs instead of 12 µs.
- The title on the board reads V1.2.

<sub>*1 Shunt in the ground return of the isolated DC/DC converter U12 (R_S1 and R_S2, 2 × 1 Ω in parallel), filter 100 kΩ / 100 nF, measured on GPIO7. While the driver is off, the firmware learns the idle value. Three readings in a row with more than 95 mA of extra current (60 ms) switch the driver off; after 30 seconds it is tested again. Normal transmission into a terminated line takes about 45 mA of extra current (calculated, not measured).</sub><br>
<sub>*2 C1: 10 µF / 25 V X7R instead of 22 µF (Murata GRM21BZ71E106KE15L). C14, C15, C17 to C19, C42, C44 and C45: 22 µF / 10 V X7R (Murata GRM21BZ71A226ME15L). C21: 1 µF X7R (Samsung CL10B105KA8NNNC). C41 and C47: 10 µF / 16 V X7R (Samsung CL21B106KOQNNNE).</sub><br>
<sub>*3 470 pF, C0G, from the overvoltage input of the USB fuse to ground (C51). When a USB cable is plugged in that already carries voltage, the input voltage can overshoot to about 6 to 8 V for a moment. The fuse switches off at about 5.67 V and switches on again only below about 5.15 V, so with a power supply of about 5.2 V the input could stay off. The capacitor slows the overvoltage input (time constant about 44 µs): less than one tenth of the overshoot reaches the input, and a real overvoltage is still detected before the output switches on. All values are calculated.</sub><br>
<sub>*4 The capacitance of each DMX line is thereby about 101 pF (typical, calculated); ANSI E1.11 allows at most 125 pF.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Mini-USB_V1.2.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-USB_V1.2.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Mini-USB_V1.2.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-USB_V1.2.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Mini-USB_V1.2.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.2.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-mini-usb-v12-1" id="dmx-mini-usb-v12-1"></a>

# DMX Mini USB V1.2.0

Die V1.2.0 ist eine Fassung des [DMX Mini USB](../README.md#deutsch). Sie baut auf der [V1.1.0](../V1.1.0/README.md#deutsch) auf und hat dieselben Funktionen; die Pin-Belegung ist die der V1.1.0 mit einer Ergänzung, GPIO7 für die Strommessung des DMX-Treibers. Datum der Fassung: 2026-12-22. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss (XLR3 und XLR5 parallel) mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-S3.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V1.3.0](../V1.3.0/README.md#deutsch).** Sie verwendet den DMX-Baustein ISO1410B, der bis 125 °C statt bis 85 °C Umgebungstemperatur spezifiziert ist, und einen Taster, der bis 85 °C statt bis 70 °C spezifiziert ist. Ihre Firmware sendet auf allen Kanälen den Wert 0, bevor der Sender ausgeht und nach einem Neustart während des Sendens; die Firmware dieses Ordners tut das nicht.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">22.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-USB_V1.2.0_3d.png" alt="3D-Ansicht des DMX Mini USB V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_3d_top.png" width="100%" alt="Oberseite des DMX Mini USB V1.2.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Mini USB V1.2.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Mini USB V1.2.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.2.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Mini USB V1.2.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Die V1.2.0 ist eine Fassung des [DMX Mini USB](../README.md#deutsch). Sie baut auf der [V1.1.0](../V1.1.0/README.md#deutsch) auf und hat dieselben Funktionen; die Pin-Belegung ist die der V1.1.0 mit einer Ergänzung, GPIO7 für die Strommessung des DMX-Treibers. Datum der Fassung: 2026-12-22. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss (XLR3 und XLR5 parallel) mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-S3. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die DMX-Seite ist dieselbe wie beim [DMX Mini LAN](../../Mini-LAN/README.md#deutsch); die Platine hat kein LAN und kein Power over Ethernet.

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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ✅ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Alle Teile am Endstand gegen die Datenblätter geprüft; Belastungen gerechnet, nicht gemessen.</sub><br>
<sub>*2 Geprüft vor den letzten Korrekturen der Platine. Seitdem sind Teile des Kupfers, der Bohrungen und des Aufdrucks geändert; die Prüfung ist mit den heutigen Dateien zu wiederholen.</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 45 °C Innenluft im geschlossenen Gehäuse, alle Betriebsfälle innerhalb der Grenzen.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM), aufgelötet; die Antenne liegt an der Hinterkante rechts, die Fläche darum ist auf allen Lagen frei von Kupfer |
| Leiterplatte | 75,6 × 50,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen mit dem Standard 0,5 oz und dem JLC-Lagenaufbau JLC04161H-7628 reichen), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 68 Bauteile und 10 Testpunkte (78 Positionen). 64 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 4 bedrahtete Bauteile werden von Hand gelötet: J2, J3, JP1 und U12. |
| Stromversorgung | 5 V über USB-C (J1) |
| USB | USB-C J1 an der Vorderkante, Datenleitungen am nativen USB des ESP32-S3 (GPIO19, GPIO20), ESD-Schutzbaustein SRV05-4 |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm, einer Schutzdiode PSM712 und Strommessung des Treibers |
| Buchsen für DMX | XLR3 NC3FAH1 (J2) und XLR5 NC5FAH (J3), beide weiblich, parallel geschaltet, an der Vorderkante |
| Abschluss | 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J2 | XLR3, weiblich | DMX (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J3 | XLR5, weiblich | DMX, parallel zu J2 (Stifte 1 bis 3 wie J2, Stifte 4 und 5 nicht beschaltet) |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO0) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 bis TP12 | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-S3, TXD0, GND, 5 V, RXD0, DMX A, DMX B, getrenntes GND, getrennte 5 V. Die Nummern TP3 und TP7 sind nicht belegt; die übrigen Nummern sind dieselben wie beim DMX Mini LAN. |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine.

<details>
<summary><b>Anschlüsse und Bedienelemente: Anmerkungen</b></summary>

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Mini-USB_V1.2.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.2.0_top.pdf).

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C mit 5 V versorgt. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Der Eingang hat eine Schutzdiode SMAJ15CA, an den Datenleitungen einen ESD-Schutzbaustein SRV05-4 und eine elektronische Sicherung TPS259470A. Die Sicherung schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Sie begrenzt den Strom auf etwa 1 A (Widerstand R6 mit 3,3 kOhm).
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Strom aus USB-C (gerechnet): bis etwa 0,4 A. Das Netzteil sollte mindestens 1 A liefern. Die Platine fordert nur den Standardstrom an (5,1 kOhm an den CC-Leitungen). Bei weniger als etwa 4,85 V an der USB-C-Buchse kann die Versorgung der getrennten DMX-Seite im ungünstigsten Fall unter 4,5 V fallen (gerechnet, nicht gemessen). Der ISO3088 arbeitet dann außerhalb des Bereichs, für den sein Datenblatt den Ausgangspegel zusichert. Empfohlen sind deshalb ein Netzteil mit mindestens 5,0 V und ein kurzes Kabel.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO21 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zu den beiden XLR-Buchsen. Eine Schutzdiode PSM712 an der XLR3-Buchse J2 dient beiden Buchsen.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band in den Kupferlagen. Der DC/DC-Wandler und der ISO3088 überbrücken es. Alle Bauteile der DMX-Seite liegen an denselben Stellen wie beim DMX Mini LAN.
- Das Befestigungsloch H3 am linken Rand oberhalb der XLR5-Buchse J3 hat kein Kupfer und ist mit keinem Netz verbunden. Das Kupfer der getrennten DMX-Seite hält auf allen Lagen mindestens 3,0 mm Abstand vom Rand dieses Lochs, damit eine Schraube darin die Trennung nicht überbrückt. Die anderen beiden Befestigungslöcher sind durchkontaktiert und mit GND verbunden.
- **Bekannte Grenze des Entwurfs:** Bei einem Kurzschluss zwischen A und B während des Sendens soll der Stromwächter den Treiber nach etwa 60 ms abschalten; der ISO3088 begrenzt außerdem den Strom und schaltet thermisch ab. Im ungünstigsten Fall führen die Längswiderstände von 4,7 Ohm (0,33 W) etwa 0,19 W, das sind 57 % ihrer Nennleistung (gerechnet). Dies ist am ersten Muster zu messen.
- Der Treiberstrom der DMX-Seite wird gemessen (Shunt in der Masserückleitung von U12, GPIO7). Liegen drei Messwerte nacheinander (etwa 60 ms) mehr als 95 mA über dem gelernten Ruhewert, schaltet die Firmware den Treiber ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. Die Schwelle ist gerechnet und nicht an Hardware geprüft. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse kann je nach gesendeten Werten unerkannt bleiben; der Transceiver begrenzt den Strom dann selbst, und seine Temperatur bleibt innerhalb der Grenzen (gerechnet). Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- Bei eingeschaltetem Sender werden alle 25 ms Pakete mit Startcode 0 und 512 Slots gesendet (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beim Empfang werden nur Pakete mit Startcode 0 ausgewertet; nach 2 Sekunden ohne Paket meldet der Wert −1, und das Signal wird als verloren gemeldet.
- Eine DMX-Leitung wird einmal abgeschlossen, an ihrem fernen Ende. Mit mehr als zwei Abschlusswiderständen an einer Leitung steigt der Treiberstrom, und der Stromwächter kann den Ausgang abschalten und einen Busfehler melden.
- Der Abschluss ist ein Widerstand von 120 Ohm zwischen A und B, ausgelegt für normale DMX-Pegel. Eine fremde Spannung zwischen A und B bei eingeschaltetem Abschluss kann die Widerstände überlasten. Die Firmware kann den Jumper weder lesen noch umschalten.
- Der DMX-Anschluss ist galvanisch vom Rest der Platine getrennt (Kennzeichnung ISO). Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- ANSI E1.11 sieht 5-polige XLR vor. Diese Platine hat eine 5-polige und eine 3-polige Buchse. Alle DMX-Anschlüsse sind Buchsen, auch zum Empfangen; zum Empfang von einem Pult mit einem üblichen DMX-Kabel ist deshalb ein Adapter Stecker–Stecker nötig.
- Die 3-polige Buchse (Neutrik NC3FAH1) verbindet Stift 1 (DMX-Masse) mit ihrem Metallgehäuse. In einer leitenden Frontplatte, die mit Erde oder Schutzleiter verbunden ist, ist damit die galvanische Trennung überbrückt. Eine solche Frontplatte braucht eine isolierende Zwischenlage zwischen Buchsenflansch und Frontplatte (zum Beispiel Polyimidfolie oder eine Kunststoffscheibe), einen Ausschnitt, in dem das Metall der Buchse nichts berührt, und Schrauben, die die Trennung nicht überbrücken. Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und braucht nichts davon. Der Gehäusekontakt der 5-poligen Buchse J3 ist nicht beschaltet.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden.

</details>

<a name="pin-belegung-esp32-s3" id="pin-belegung-esp32-s3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-S3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 1 | DMX RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO3088 Pin D) | |
| 7 | Treiberstrom DMX | Shunt und Filter 100 kΩ / 100 nF, ADC-Eingang |
| 16 | Status-LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX-Richtung (DE und /RE) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 43, 44 | UART0 TXD0, RXD0 | Testpunkte, von der Firmware nicht verwendet |
| 47 | DMX-LED CH1 | |

Alle anderen GPIOs sind nicht angeschlossen. Die Belegung ist dieselbe wie beim DMX Mini LAN ohne die Pins des LAN.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO47 ist nur bei den Modulen mit Quad-Flash und ohne Octal-PSRAM frei. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt.
- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf den Testpunkt von GPIO43 (TXD0, 115200 Baud).
- **WLAN:** Die Platine hat kein LAN. Das WLAN wird in der Konfiguration oder über den USB-C-Anschluss (Improv) eingetragen. Die [README der Firmware](firmware/README.md#deutsch) beschreibt den Ablauf.
- **WLAN:** Die veröffentlichte Konfiguration stellt keine Sendeleistung ein; es gilt die Voreinstellung von ESPHome (20 dBm). Ein kleinerer Wert wird mit `output_power` unter `wifi:` eingestellt; die Variable `wlan_leistung_qdbm` des Pakets `wlan_sicherheitsnetz.yaml` ist dann auf denselben Wert zu ändern (in 0,25 dBm). Ein Absenken ist nur nach einer Messung vorgesehen. Empfohlen sind die WLAN-Kanäle 1, 6 und 11.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.
- **Thermische Sicherung:** Ab einer Chiptemperatur von 96 °C senkt die Firmware die WLAN-Sendeleistung stufenweise und hebt sie wieder an, wenn die Platine abgekühlt ist.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (4)</b></summary>

- Eine Reihe von Masse-Vias am Rand des Moduls wie beim Mini LAN ist auf dieser Platine nicht möglich: Die Modul-Pads reichen bis auf 0,5 mm an die Kante, und die zwei verbleibenden Lücken sind die Zonen der Schraubenköpfe.
- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).
- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind der Ruhewert und die Schwelle der Strommessung, das Einstecken eines Spannung führenden USB-Kabels (20-mal bei etwa 5,2 V) und die Temperaturen im geschlossenen Gehäuse zu prüfen.
- WLAN: Der getrennte DC/DC-Wandler U12 (10,2 mm hoch) steht 8,9 mm neben der Antenne des Moduls. Die WLAN-Signalstärke ist am ersten Muster zu prüfen.

</details>

<a name="änderungen-gegenüber-der-v11" id="änderungen-gegenüber-der-v11"></a><a name="änderungen-gegenüber-der-v110" id="änderungen-gegenüber-der-v110"></a>

<details>
<summary><b>Änderungen gegenüber der V1.1.0</b></summary>

- **Strommessung des DMX-Treibers:** Die Platine misst jetzt den Strom der DMX-Seite. Steigt der Strom deutlich über den gelernten Ruhewert, wie bei einem Kurzschluss zwischen den Datenadern, schaltet die Firmware den Treiber ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. <sub><sup>*1</sup></sub>
- **Keramikkondensatoren:** Alle Keramikkondensatoren sind X7R oder C0G. <sub><sup>*2</sup></sub>
- **Kondensator am Überspannungseingang der USB-Sicherung** (470 pF), damit das Einstecken eines Spannung führenden USB-Kabels die Platine nicht ausgeschaltet lässt. <sub><sup>*3</sup></sub>
- **Eine Schutzdiode PSM712** an der XLR3-Buchse J2 schützt jetzt beide Buchsen; die Diode D3 an der XLR5-Buchse J3 entfällt. <sub><sup>*4</sup></sub>
- **XLR5-Buchse:** Der Gehäusekontakt von J3 ist nicht mehr mit der getrennten Masse verbunden, damit eine geerdete Frontplatte die Trennung nicht über diesen Kontakt überbrückt.
- **Kennzeichnung:** Die DMX-Anschlüsse sind mit ISO beschriftet; am Jumper stehen `TERM`, `120R`, `JMP:ON` und `OPEN:OFF`.
- **Layout:** Die Restringe der Vias sind mindestens 0,1 mm breit, ausgenommen die 12 Vias im Massepad des Moduls ESP32-S3 (0,05 mm: Bohrung 0,3 mm, Durchmesser 0,40 mm, der veröffentlichte Mindestwert von JLCPCB), und mehrere Bauteile, Leiterbahnen und Vias sind versetzt, damit Lötpads und Bestückungsabstände von JLCPCB eingehalten werden.
- **Bestückungsdruck:** Die Rückseite trägt das RamsetTV-Logo und einen großen Oktopus.
- **Gehäuse:** Das Gehäuse trägt dieselbe Beschriftung; es ist für den Druck in ASA oder ABS vorgesehen.
- **Firmware:** thermische Sicherung für die WLAN-Sendeleistung, MARK AFTER BREAK 20 µs statt 12 µs.
- Der Aufdruck auf der Platine lautet V1.2.

<sub>*1 Shunt in der Masserückleitung des getrennten DC/DC-Wandlers U12 (R_S1 und R_S2, 2 × 1 Ω parallel), Filter 100 kΩ / 100 nF, gemessen an GPIO7. Bei ausgeschaltetem Treiber lernt die Firmware den Ruhewert. Drei Messungen in Folge mit mehr als 95 mA Zusatzstrom (60 ms) schalten den Treiber ab; nach 30 Sekunden wird erneut geprüft. Normales Senden in eine abgeschlossene Leitung nimmt etwa 45 mA Zusatzstrom auf (gerechnet, nicht gemessen).</sub><br>
<sub>*2 C1: 10 µF / 25 V X7R statt 22 µF (Murata GRM21BZ71E106KE15L). C14, C15, C17 bis C19, C42, C44 und C45: 22 µF / 10 V X7R (Murata GRM21BZ71A226ME15L). C21: 1 µF X7R (Samsung CL10B105KA8NNNC). C41 und C47: 10 µF / 16 V X7R (Samsung CL21B106KOQNNNE).</sub><br>
<sub>*3 470 pF, C0G, vom Überspannungseingang der USB-Sicherung nach Masse (C51). Wird ein USB-Kabel eingesteckt, das bereits Spannung führt, kann die Eingangsspannung kurz auf etwa 6 bis 8 V überschwingen. Die Sicherung schaltet bei etwa 5,67 V ab und erst unter etwa 5,15 V wieder ein; mit einem Netzteil von etwa 5,2 V könnte der Eingang daher aus bleiben. Der Kondensator verlangsamt den Überspannungseingang (Zeitkonstante etwa 44 µs): Vom Überschwinger kommt weniger als ein Zehntel am Eingang an, und eine echte Überspannung wird weiterhin erkannt, bevor der Ausgang einschaltet. Alle Werte sind gerechnet.</sub><br>
<sub>*4 Die Kapazität je DMX-Ader beträgt damit etwa 101 pF (typisch, gerechnet); ANSI E1.11 erlaubt höchstens 125 pF.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Mini-USB_V1.2.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-USB_V1.2.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Mini-USB_V1.2.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-USB_V1.2.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Mini-USB_V1.2.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.2.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild |

</details>
