<img src="../../../images/banner/dmx-duo-lan.jpg" width="100%" alt="DMX Duo LAN V1.0.0">

<a name="dmx-duo-lan-v10" id="dmx-duo-lan-v10"></a>

# DMX Duo LAN V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the first revision of the [DMX Duo LAN](../README.md). The board connects two galvanically isolated DMX512 ports with a LAN (W5500), with Wi-Fi as second connection. Each port has an XLR3 socket and an XLR5 socket in parallel and its own isolated supply; the two ports are also separated from each other. Each port receives or sends independently of the other (two universes). The board is supplied through Power over Ethernet or through USB-C.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V1.1.0](../V1.1.0/README.md).** It uses the DMX transceiver ISO1410B, which is specified up to 125 °C ambient temperature instead of 85 °C, and a push button that is specified up to 85 °C instead of 70 °C. Its firmware sends the value 0 on all channels before the transmitter goes off and after a restart while transmitting; the firmware of this folder does not.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">2026‑12‑23</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Duo-LAN_V1.0.0_3d.png" alt="3D view of the DMX Duo LAN V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_3d_top.png" width="100%" alt="Top side of the DMX Duo LAN V1.0.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Duo LAN V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_top.png" width="100%" alt="Top side of the bare board DMX Duo LAN V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Duo LAN V1.0.0, seen from below, rendered from the Gerber files"></td>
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

V1.0.0 is the first revision of the [DMX Duo LAN](../README.md). The board connects two galvanically isolated DMX512 ports with a LAN (W5500), with Wi-Fi as second connection. Each port has an XLR3 socket and an XLR5 socket in parallel and its own isolated supply; the two ports are also separated from each other. Each port receives or sends independently of the other (two universes). The board is supplied through Power over Ethernet or through USB-C. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The circuit is derived from the [DMX Mini LAN](../../Mini-LAN/README.md) V1.2.0.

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
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*3</sup></sub> | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The pin assignment of all integrated circuits is checked against the datasheets. The capacitor 220 µF / 16 V is not listed in the manufacturer catalogue in this case size. For the capacitors 22 µF / 25 V (1210) the datasheet does not state the capacitance under DC voltage.</sub><br>
<sub>*2 Calculated, not measured: 45 °C air inside the closed enclosure. During continuous Wi-Fi transmission at full power the firmware has to lower the transmit power, and on a short circuit of a DMX line it has to switch the driver off.</sub><br>
<sub>*3 Checked with the 3D model and the data of the design, not with a print.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM), soldered; the area around the antenna is free of copper on all layers |
| PCB | 100 × 78 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; 1 oz inner layers required, JLC stackup JLC041611-7628), all parts on the top side, 5 mounting holes M3 |
| Number of parts | 174 parts and 16 test points (190 positions). 165 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 9 through-hole parts are soldered by hand: J2 to J6, JP1, JP2, U12 and U22. |
| Power supply | 5 V through USB-C or through PoE (RJ45 socket) |
| PoE | module DP9900MTB-5V1.8A (SDAPO; IEEE 802.3af, output 5 V), protection diode SMBJ58CA |
| LAN | W5500 on its own SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C with integrated transformer |
| DMX512 | two ports, each with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, one protection diode PSM712 and current measurement of the driver |
| Sockets for DMX | per port XLR3 NC3FAH1 and XLR5 NC5FAH, all female, connected in parallel: DMX 1 at J2 and J3, DMX 2 at J4 and J5 |
| Termination | per port 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 (DMX 1) or JP2 (DMX 2) |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J2 | XLR3, female | DMX 1 (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J3 | XLR5, female | DMX 1, in parallel with J2 (pins 1 to 3 as J2, pins 4 and 5 not connected) |
| J4 | XLR3, female | DMX 2 (pins as J2) |
| J5 | XLR5, female | DMX 2, in parallel with J4 (pins as J3) |
| J6 | RJ45 | LAN and PoE; the two LEDs of the socket show link and activity |
| JP1 | pin header, 2 pins | Termination 120 ohm of DMX 1 (jumper set = termination on) |
| JP2 | pin header, 2 pins | Termination 120 ohm of DMX 2 (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO0) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| LED3 | LED | DMX LED CH2 |
| TP1 to TP16 | test points | Measuring points for supplies and signals: 3V3, ESP32-S3 EN, BOOT, TXD0, GND, 5 V, PoE 5 V, RXD0; per DMX port A, B, isolated GND and isolated 5 V |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs and labels for the test points are printed on the board. Assembly drawing with all designators: [`Assembly_DMX-Duo-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Duo-LAN_V1.0.0_top.pdf).

**Shield of the RJ45 socket:** the shield of the socket J6 is connected to ground through a resistor of 1 megohm in parallel with a capacitor of 1 nF. In the design, the copper of the shield keeps about 1.6 mm from other copper on the outer layers and 1.0 mm on the inner layers. These values have not been measured on a board.

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source. Each fuse limits the current to about 2 A (resistors R6 and R15 with 1.65 kohm).
- PoE has priority: as soon as the PoE branch is active, the USB branch is switched off. No firmware is needed for this.
- If PoE fails while USB-C stays connected, the USB branch is designed to switch on again by itself, without a restart of the board. With unfavourable part tolerances, a cold board and a USB voltage above about 5.22 V, the USB branch may stay off after PoE has failed (calculated). This must be measured on the first build.
- The PoE module needs a minimum load of 100 mA. The base load R10 and R11 (about 0.5 W) is switched on by the hardware as long as the firmware does not run. The firmware switches it off after the start, because the running board then draws more than the minimum load by itself (calculated, not measured; to be measured on the first build).
- If the board is supplied through USB-C and PoE at the same time, the PoE switch may switch its port off and on again; this is a short interruption without damage.
- A USB power supply should be rated at least 1 A. Through USB-C the board draws up to about 0.6 A in operation (calculated). With less than about 4.85 V at the USB-C socket the supply of the isolated DMX side can fall below 4.5 V in the worst case (calculated, not measured). The ISO3088 then works outside the range for which its datasheet guarantees the output level. A power supply with at least 5.0 V and a short cable are therefore recommended.
- The USB-C input has a protection diode SMAJ15CA and an ESD protection device SRV05-4 at the data lines. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported.
- A capacitor of 470 pF at the overvoltage input of the USB fuse (C51) is designed to keep the overshoot of a plugged-in live USB cable from switching the fuse off (calculated).
- The firmware cannot detect which source supplies the board.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceivers U11 (DMX 1) and U21 (DMX 2), both ISO3088. The driver enable and the receiver enable of a transceiver are connected and are driven by GPIO21 (DMX 1) and GPIO7 (DMX 2). Pull-down resistors of 10 kohm keep the drivers off until the firmware runs, so both ports receive after every start.
- Each port has its own isolated supply: DC/DC converter U12 or U22 (B0505S-1WR3), followed by the linear regulator U13 or U23 (TLV76750). Three resistors of 750 ohm are the minimum load of each converter.
- The isolation barrier between the logic side and each DMX side is a band of 3.0 mm without copper on all layers. A band of the same width separates DMX 1 from DMX 2. Only the ISO3088, the DC/DC converter and a capacitor of 270 pF / 2 kV per port cross the barrier to the logic side; at their pins the distances are given by the parts.
- The mounting holes H1 (area of DMX 1) and H2 (area of DMX 2) have no copper and are not connected to any net. The copper areas of the DMX sides keep 3.0 mm from the edge of these holes on all layers; single tracks and solder pads keep at least 1.6 mm. A screw M3 therefore does not bridge the isolation. Spacers and washers at H1 and H2 have to be made of plastic, because tracks of the DMX sides lie 3.2 mm from the centre of the hole. The other mounting holes are plated and connected to GND. Screw heads and spacers must not be wider than 6 mm, because tracks of other nets run directly beside the copper rings under the solder mask.
- The current of each driver is measured (shunt of 0.5 ohm in the ground return of the DC/DC converter, GPIO4 for DMX 1 and GPIO8 for DMX 2). If three readings in a row (60 ms) are more than 95 mA above the learnt idle value, the firmware switches the driver of this port off, reports a bus fault and tries again every 30 seconds. The threshold is calculated and has not been checked on hardware. A short circuit between Data + and Data − is meant to be recognised. A short circuit of a single wire to the DMX common can remain unrecognised, depending on the transmitted values; the transceiver then limits the current itself, and its temperature stays within the limits (calculated). Once after the first switch-on and then every 10 minutes the output pauses for about 100 to 120 ms while the idle value is learnt.
- **Known limit of the design:** in a permanent short circuit of a line against the isolated ground, the temperature of the ISO3088 stays within its limit only because the firmware switches the driver off (calculated). As long as no firmware runs, the driver is off.
- While a transmitter is on, packets with start code 0 and 512 slots are sent every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). On reception only packets with start code 0 are evaluated; after 2 seconds without a packet the value reports −1 and the signal is reported as lost.
- A DMX line is terminated once, at its far end. The termination is a 120 ohm resistor between A and B, designed for normal DMX signal levels. A foreign voltage between A and B while the termination is switched on can overload the resistors. The firmware cannot read or change the jumpers.
- The isolation breaks ground loops; it is not an isolation for mains voltage. The ports are marked `DMX 1 ISO` and `DMX 2 ISO`.
- ANSI E1.11 specifies 5-pin XLR. The 3-pin sockets are added because many devices on the market use them. All DMX connectors are female sockets, also for receiving; receiving from a console with a standard DMX cable therefore needs a male-to-male adapter.
- The 3-pin socket (Neutrik NC3FAH1) connects pin 1 (DMX common) to its metal shell. A conductive front panel connects the isolated grounds of DMX 1 and DMX 2 with each other through the two 3-pin sockets, also when the panel is not earthed; if the panel is earthed, the isolation from earth is bridged as well. Such a panel needs an insulating layer between the socket flange and the panel (for example polyimide film or a plastic washer), a cutout in which the metal of the socket touches nothing, and screws that do not bridge the isolation. The printed enclosure of this project is made of plastic and needs none of this. The shell contacts of the 5-pin sockets are not connected. A metal enclosure also attenuates Wi-Fi strongly; in a metal enclosure the board is to be operated through LAN.
- Only one DMX controller may send on a DMX line.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 1 | DMX 1 RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX 1 TX (ISO3088 pin D) | |
| 4 | DMX 1 driver current | shunt and filter 100 kΩ / 100 nF, ADC input |
| 5 | DMX 2 TX (ISO3088 pin D) | |
| 6 | DMX 2 RX (ISO3088 pin R) | pull-up 10 kohm |
| 7 | DMX 2 direction (DE and /RE) | pull-down 10 kohm; low = receive, high = send |
| 8 | DMX 2 driver current | shunt and filter 100 kΩ / 100 nF, ADC input |
| 9 | W5500 reset | pull-up 10 kohm |
| 10 | W5500 chip select | pull-up 10 kohm |
| 11 | W5500 MOSI | 33 ohm in series |
| 12 | W5500 SCK | 33 ohm in series |
| 13 | W5500 MISO | 33 ohm in series |
| 14 | W5500 interrupt | pull-up 10 kohm |
| 15 | PoE base load | pull-down 100 kohm; low = load on, high = load off |
| 16 | Status LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX 1 direction (DE and /RE) | pull-down 10 kohm; low = receive, high = send |
| 38 | LEDs of the RJ45 socket | anodes of both LEDs |
| 43, 44 | UART0 TXD0, RXD0 | test points, not used by the firmware |
| 47 | DMX LED CH1 | |
| 48 | DMX LED CH2 | |

All other GPIOs are not connected.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Module:** GPIO47 and GPIO48 need a module with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8.
- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the board is switched on. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to the test point of GPIO43 (TXD0, 115200 baud).
- **LAN LEDs:** GPIO38 must not stay low, because the LEDs of the RJ45 socket would then receive a reverse voltage. The brightness of these LEDs is limited to 5 % or more.
- **Wi-Fi:** switched off while the LAN is connected and switched on again when the LAN connection is lost; it then carries the traffic. Wi-Fi channels 1, 6 and 11 are recommended; harmonics of the 25 MHz clock of the Ethernet controller fall on channels 3 and 13.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.
- **Safety net:** from a chip temperature of 84 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (3)</b></summary>

- The firmware is built but has not been tested on real hardware.
- No value on this page has been measured. On the first build, the start of the board on PoE and the load at the output of the PoE module, the fallback from PoE to USB-C, plugging in a USB cable that already carries voltage, both DMX ports at the same time, the idle values and the thresholds of the current measurement and the temperatures in the closed enclosure are to be checked.
- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Duo-LAN_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Duo-LAN_V1.0.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Duo-LAN_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Duo-LAN_V1.0.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure: OpenSCAD source and STL files |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-duo-lan-v10-1" id="dmx-duo-lan-v10-1"></a>

# DMX Duo LAN V1.0.0

Die V1.0.0 ist die erste Fassung des [DMX Duo LAN](../README.md#deutsch). Die Platine verbindet zwei galvanisch getrennte DMX512-Anschlüsse mit einem LAN (W5500), mit WLAN als zweiter Verbindung. Jeder Anschluss hat eine XLR3- und eine XLR5-Buchse, die parallel geschaltet sind, und eine eigene getrennte Versorgung; die beiden Anschlüsse sind auch voneinander getrennt. Jeder Anschluss empfängt oder sendet unabhängig vom anderen (zwei Universen).

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V1.1.0](../V1.1.0/README.md#deutsch).** Sie verwendet den DMX-Baustein ISO1410B, der bis 125 °C statt bis 85 °C Umgebungstemperatur spezifiziert ist, und einen Taster, der bis 85 °C statt bis 70 °C spezifiziert ist. Ihre Firmware sendet auf allen Kanälen den Wert 0, bevor der Sender ausgeht und nach einem Neustart während des Sendens; die Firmware dieses Ordners tut das nicht.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">23.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Duo-LAN_V1.0.0_3d.png" alt="3D-Ansicht des DMX Duo LAN V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_3d_top.png" width="100%" alt="Oberseite des DMX Duo LAN V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Duo LAN V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Duo LAN V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Duo-LAN_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Duo LAN V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Die V1.0.0 ist die erste Fassung des [DMX Duo LAN](../README.md#deutsch). Die Platine verbindet zwei galvanisch getrennte DMX512-Anschlüsse mit einem LAN (W5500), mit WLAN als zweiter Verbindung. Jeder Anschluss hat eine XLR3- und eine XLR5-Buchse, die parallel geschaltet sind, und eine eigene getrennte Versorgung; die beiden Anschlüsse sind auch voneinander getrennt. Jeder Anschluss empfängt oder sendet unabhängig vom anderen (zwei Universen). Die Platine wird über Power over Ethernet oder über USB-C versorgt. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Schaltung ist vom [DMX Mini LAN](../../Mini-LAN/README.md#deutsch) V1.2.0 abgeleitet.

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
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die Pinbelegung aller Bausteine ist gegen die Datenblätter geprüft. Der Kondensator 220 µF / 16 V steht in dieser Bauform nicht im Katalog des Herstellers. Für die Kondensatoren 22 µF / 25 V (1210) nennt das Datenblatt keine Kapazität bei anliegender Gleichspannung.</sub><br>
<sub>*2 Gerechnet, nicht gemessen: 45 °C Innenluft im geschlossenen Gehäuse. Bei dauerndem WLAN-Senden mit voller Leistung muss die Firmware die Sendeleistung senken, und bei einem Kurzschluss einer DMX-Leitung muss sie den Treiber abschalten.</sub><br>
<sub>*3 Am 3D-Modell mit den Daten des Entwurfs geprüft, nicht an einem Druck.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM), aufgelötet; der Bereich um die Antenne ist auf allen Lagen frei von Kupfer |
| Leiterplatte | 100 × 78 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen 1 oz erforderlich, JLC-Lagenaufbau JLC041611-7628), alle Bauteile auf der Oberseite, 5 Befestigungslöcher M3 |
| Anzahl der Bauteile | 174 Bauteile und 16 Testpunkte (190 Positionen). 165 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 9 bedrahtete Bauteile werden von Hand gelötet: J2 bis J6, JP1, JP2, U12 und U22. |
| Stromversorgung | 5 V über USB-C oder über PoE (RJ45-Buchse) |
| PoE | Modul DP9900MTB-5V1.8A (SDAPO; IEEE 802.3af, Ausgang 5 V), Schutzdiode SMBJ58CA |
| LAN | W5500 an einem eigenen SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C mit eingebautem Übertrager |
| DMX512 | zwei Anschlüsse, jeder mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm, einer Schutzdiode PSM712 und Strommessung des Treibers |
| Buchsen für DMX | je Anschluss XLR3 NC3FAH1 und XLR5 NC5FAH, alle weiblich, parallel geschaltet: DMX 1 an J2 und J3, DMX 2 an J4 und J5 |
| Abschluss | je Anschluss 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 (DMX 1) oder JP2 (DMX 2) |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J2 | XLR3, weiblich | DMX 1 (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J3 | XLR5, weiblich | DMX 1, parallel zu J2 (Stifte 1 bis 3 wie J2, Stifte 4 und 5 nicht beschaltet) |
| J4 | XLR3, weiblich | DMX 2 (Stifte wie J2) |
| J5 | XLR5, weiblich | DMX 2, parallel zu J4 (Stifte wie J3) |
| J6 | RJ45 | LAN und PoE; die beiden LEDs der Buchse zeigen Verbindung und Aktivität |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm von DMX 1 (Steckbrücke gesetzt = Abschluss ein) |
| JP2 | Stiftleiste, 2 Pin | Abschluss 120 Ohm von DMX 2 (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO0) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| LED3 | LED | DMX-LED CH2 |
| TP1 bis TP16 | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-S3, BOOT, TXD0, GND, 5 V, PoE-5-V, RXD0; je DMX-Anschluss A, B, getrenntes GND und getrennte 5 V |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs und die Beschriftung der Testpunkte gedruckt. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Duo-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Duo-LAN_V1.0.0_top.pdf).

**Schirm der RJ45-Buchse:** Der Schirm der Buchse J6 ist über einen Widerstand von 1 Megaohm parallel zu einem Kondensator von 1 nF mit Masse verbunden. Im Entwurf hält das Kupfer des Schirms auf den Außenlagen etwa 1,6 mm und auf den Innenlagen 1,0 mm Abstand zu anderem Kupfer. Diese Werte sind nicht an einer Platine gemessen.

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Jede Sicherung begrenzt den Strom auf etwa 2 A (Widerstände R6 und R15 mit 1,65 kOhm).
- PoE hat Vorrang: Sobald der PoE-Zweig aktiv ist, wird der USB-Zweig abgeschaltet. Dafür ist keine Firmware nötig.
- Fällt PoE aus, während USB-C angeschlossen bleibt, ist der USB-Zweig darauf ausgelegt, von selbst wieder einzuschalten, ohne Neustart der Platine. Bei ungünstigen Bauteiltoleranzen, kalter Platine und einer USB-Spannung über etwa 5,22 V kann der USB-Zweig nach einem Ausfall von PoE ausgeschaltet bleiben (gerechnet). Das ist am ersten Aufbau zu messen.
- Das PoE-Modul braucht eine Mindestlast von 100 mA. Die Grundlast R10 und R11 (etwa 0,5 W) ist durch die Schaltung eingeschaltet, solange die Firmware nicht läuft. Die Firmware schaltet sie nach dem Start ab, weil die laufende Platine dann von selbst mehr als die Mindestlast aufnimmt (gerechnet, nicht gemessen; am ersten Aufbau zu messen).
- Wird die Platine gleichzeitig über USB-C und PoE versorgt, kann der PoE-Switch den Port kurz ab- und wieder einschalten; das ist eine kurze Unterbrechung ohne Schaden.
- Ein USB-Netzteil sollte mindestens 1 A liefern. Über USB-C nimmt die Platine im Betrieb bis etwa 0,6 A auf (gerechnet). Bei weniger als etwa 4,85 V an der USB-C-Buchse kann die Versorgung der getrennten DMX-Seite im ungünstigsten Fall unter 4,5 V fallen (gerechnet, nicht gemessen). Der ISO3088 arbeitet dann außerhalb des Bereichs, für den sein Datenblatt den Ausgangspegel zusichert. Empfohlen sind deshalb ein Netzteil mit mindestens 5,0 V und ein kurzes Kabel.
- Der USB-C-Eingang hat eine Schutzdiode SMAJ15CA und an den Datenleitungen einen ESD-Schutzbaustein SRV05-4. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt.
- Ein Kondensator von 470 pF am Überspannungseingang der USB-Sicherung (C51) soll verhindern, dass der Überschwinger eines eingesteckten, Spannung führenden USB-Kabels die Sicherung abschaltet (gerechnet).
- Die Firmware kann nicht erkennen, welche Quelle die Platine versorgt.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Bausteine U11 (DMX 1) und U21 (DMX 2), beide ISO3088. Treiberfreigabe und Empfängerfreigabe eines Bausteins sind verbunden und werden von GPIO21 (DMX 1) und GPIO7 (DMX 2) gesteuert. Pull-down-Widerstände von 10 kOhm halten die Treiber aus, bis die Firmware läuft; beide Anschlüsse empfangen also nach jedem Start.
- Jeder Anschluss hat eine eigene getrennte Versorgung: DC/DC-Wandler U12 oder U22 (B0505S-1WR3), danach der Linearregler U13 oder U23 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast jedes Wandlers.
- Die Trennstrecke zwischen der Logikseite und jeder DMX-Seite ist ein 3,0 mm breites Band ohne Kupfer auf allen Lagen. Ein gleich breites Band trennt DMX 1 von DMX 2. Nur der ISO3088, der DC/DC-Wandler und je Anschluss ein Kondensator von 270 pF / 2 kV überbrücken die Trennstrecke zur Logikseite; an ihren Anschlüssen geben die Bauteile die Abstände vor.
- Die Befestigungslöcher H1 (Bereich von DMX 1) und H2 (Bereich von DMX 2) haben kein Kupfer und sind mit keinem Netz verbunden. Die Kupferflächen der DMX-Seiten halten auf allen Lagen 3,0 mm Abstand vom Rand dieser Löcher, einzelne Leiterbahnen und Lötpads mindestens 1,6 mm. Eine Schraube M3 überbrückt die Trennung deshalb nicht. Abstandhalter und Scheiben an H1 und H2 müssen aus Kunststoff sein, weil Leiterbahnen der DMX-Seiten 3,2 mm neben der Lochmitte liegen. Die übrigen Befestigungslöcher sind durchkontaktiert und mit GND verbunden. Schraubenköpfe und Abstandhalter dürfen nicht breiter als 6 mm sein, weil neben den Kupferringen Leiterbahnen anderer Netze unter dem Lötstopplack liegen.
- Der Strom jedes Treibers wird gemessen (Shunt von 0,5 Ohm in der Masserückleitung des DC/DC-Wandlers, GPIO4 für DMX 1 und GPIO8 für DMX 2). Liegen drei Messwerte nacheinander (60 ms) mehr als 95 mA über dem gelernten Ruhewert, schaltet die Firmware den Treiber dieses Anschlusses ab, meldet einen Busfehler und versucht es alle 30 Sekunden erneut. Die Schwelle ist gerechnet und nicht an Hardware geprüft. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse kann je nach gesendeten Werten unerkannt bleiben; der Transceiver begrenzt den Strom dann selbst, und seine Temperatur bleibt innerhalb der Grenzen (gerechnet). Einmal nach dem ersten Einschalten und danach alle 10 Minuten pausiert der Ausgang für etwa 100 bis 120 ms, während der Ruhewert gelernt wird.
- **Bekannte Grenze des Entwurfs:** Bei einem dauernden Kurzschluss einer Leitung gegen die getrennte Masse bleibt die Temperatur des ISO3088 nur deshalb innerhalb seiner Grenze, weil die Firmware den Treiber abschaltet (gerechnet). Solange keine Firmware läuft, ist der Treiber aus.
- Bei eingeschaltetem Sender werden alle 25 ms Pakete mit Startcode 0 und 512 Slots gesendet (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beim Empfang werden nur Pakete mit Startcode 0 ausgewertet; nach 2 Sekunden ohne Paket meldet der Wert −1, und das Signal wird als verloren gemeldet.
- Eine DMX-Leitung wird einmal abgeschlossen, an ihrem fernen Ende. Der Abschluss ist ein Widerstand von 120 Ohm zwischen A und B, ausgelegt für normale DMX-Pegel. Eine fremde Spannung zwischen A und B bei eingeschaltetem Abschluss kann die Widerstände überlasten. Die Firmware kann die Steckbrücken weder lesen noch umschalten.
- Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. Die Anschlüsse tragen den Aufdruck `DMX 1 ISO` und `DMX 2 ISO`.
- ANSI E1.11 sieht 5-polige XLR vor. Die 3-poligen Buchsen sind zusätzlich vorhanden, weil viele handelsübliche Geräte sie verwenden. Alle DMX-Anschlüsse sind Buchsen, auch zum Empfangen; zum Empfang von einem Pult mit einem üblichen DMX-Kabel ist deshalb ein Adapter Stecker–Stecker nötig.
- Die 3-polige Buchse (Neutrik NC3FAH1) verbindet Stift 1 (DMX-Masse) mit ihrem Metallgehäuse. Eine leitende Frontplatte verbindet über die beiden 3-poligen Buchsen die getrennten Massen von DMX 1 und DMX 2 miteinander, auch wenn sie nicht geerdet ist; ist sie geerdet, ist auch die Trennung gegen Erde überbrückt. Eine solche Frontplatte braucht eine isolierende Zwischenlage zwischen Buchsenflansch und Frontplatte (zum Beispiel Polyimidfolie oder eine Kunststoffscheibe), einen Ausschnitt, in dem das Metall der Buchse nichts berührt, und Schrauben, die die Trennung nicht überbrücken. Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und braucht nichts davon. Die Gehäusekontakte der 5-poligen Buchsen sind nicht beschaltet. Ein Metallgehäuse dämpft außerdem das WLAN stark; in einem Metallgehäuse ist die Platine über LAN zu betreiben.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden.

</details>

<a name="pin-belegung-esp32-s3" id="pin-belegung-esp32-s3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-S3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 1 | DMX 1 RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX 1 TX (ISO3088 Pin D) | |
| 4 | Treiberstrom DMX 1 | Shunt und Filter 100 kΩ / 100 nF, ADC-Eingang |
| 5 | DMX 2 TX (ISO3088 Pin D) | |
| 6 | DMX 2 RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 7 | DMX-2-Richtung (DE und /RE) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 8 | Treiberstrom DMX 2 | Shunt und Filter 100 kΩ / 100 nF, ADC-Eingang |
| 9 | W5500 Reset | Pull-up 10 kOhm |
| 10 | W5500 Chip Select | Pull-up 10 kOhm |
| 11 | W5500 MOSI | 33 Ohm in Reihe |
| 12 | W5500 SCK | 33 Ohm in Reihe |
| 13 | W5500 MISO | 33 Ohm in Reihe |
| 14 | W5500 Interrupt | Pull-up 10 kOhm |
| 15 | PoE-Grundlast | Pull-down 100 kOhm; Low = Last ein, High = Last aus |
| 16 | Status-LED STAT | |
| 19, 20 | USB D−, D+ | USB-C J1 |
| 21 | DMX-1-Richtung (DE und /RE) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 38 | LEDs der RJ45-Buchse | Anoden beider LEDs |
| 43, 44 | UART0 TXD0, RXD0 | Testpunkte, von der Firmware nicht verwendet |
| 47 | DMX-LED CH1 | |
| 48 | DMX-LED CH2 | |

Alle anderen GPIOs sind nicht beschaltet.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Modul:** GPIO47 und GPIO48 brauchen ein Modul mit Quad-Flash und ohne Octal-PSRAM. Die Platine ist für das ESP32-S3-WROOM-1-N8 ausgelegt.
- **Download-Modus über USB-C:** nur nötig, wenn der Computer über USB keine Verbindung bekommt. Der BOOT-Taster SW1 wird gehalten, während die Platine eingeschaltet wird. Dieses Vorgehen ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen an den Testpunkt von GPIO43 (TXD0, 115200 Baud).
- **LAN-LEDs:** GPIO38 darf nicht dauerhaft auf Low liegen, weil die LEDs der RJ45-Buchse dann eine Sperrspannung bekommen. Die Helligkeit dieser LEDs ist auf mindestens 5 % begrenzt.
- **WLAN:** ausgeschaltet, solange das LAN verbunden ist, und wieder eingeschaltet, wenn die LAN-Verbindung ausfällt; es trägt dann den Verkehr. Empfohlen sind die WLAN-Kanäle 1, 6 und 11; Oberwellen des 25-MHz-Takts des Ethernet-Bausteins fallen auf die Kanäle 3 und 13.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.
- **Sicherheitsnetz:** Ab einer Chiptemperatur von 84 °C senkt die Firmware die WLAN-Sendeleistung schrittweise und erhöht sie wieder, wenn die Platine abgekühlt ist.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (3)</b></summary>

- Die Firmware ist gebaut, aber nicht auf echter Hardware getestet.
- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind der Start der Platine an PoE und die Last am Ausgang des PoE-Moduls, der Rückfall von PoE auf USB-C, das Einstecken eines Spannung führenden USB-Kabels, beide DMX-Anschlüsse gleichzeitig, die Ruhewerte und die Schwellen der Strommessung und die Temperaturen im geschlossenen Gehäuse zu prüfen.
- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-gedruckt, Status Entwurf).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDFs: die gezeichneten Blätter in A4, nach Funktionen geteilt, mit der Übersicht aller Bauteile als letzter Seite ([`DMX-Duo-LAN_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Duo-LAN_V1.0.0_schematic_sheets_A4.pdf)), und die Übersicht in A3 mit allen Bauteilen in der Anordnung der Platine ([`DMX-Duo-LAN_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Duo-LAN_V1.0.0_schematic_overview_A3.pdf)). Die PDFs sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand gelöteten Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Abbild |
| [`enclosure/`](enclosure/README.md#deutsch) | 3D-gedrucktes Gehäuse: OpenSCAD-Quelle und STL-Dateien |

</details>
