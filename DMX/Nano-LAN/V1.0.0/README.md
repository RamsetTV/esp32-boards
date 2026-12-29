<img src="../../../images/banner/dmx-nano-lan.jpg" width="100%" alt="DMX Nano LAN V1.0.0">

<a name="dmx-nano-lan-v10" id="dmx-nano-lan-v10"></a>

# DMX Nano LAN V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the first revision of the [DMX Nano LAN](../README.md). Date of the revision: 2026-12-19. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a LAN (W5500). It is supplied through Power over Ethernet or through USB-C; the USB-C port also carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">2026‑12‑19</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-LAN_V1.0.0_3d.png" alt="3D view of the DMX Nano LAN V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_3d_top.png" width="100%" alt="Top side of the DMX Nano LAN V1.0.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Nano LAN V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_top.png" width="100%" alt="Top side of the bare board DMX Nano LAN V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Nano LAN V1.0.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Full description</b></summary>

V1.0.0 is the first revision of the [DMX Nano LAN](../README.md). Date of the revision: 2026-12-19. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a LAN (W5500). It is supplied through Power over Ethernet or through USB-C; the USB-C port also carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board combines the DMX side and the LAN and PoE part of the [DMX Mini LAN](../../Mini-LAN/README.md) with the small ESP32-C3 module of the [DMX Nano USB](../../Nano-USB/README.md). Revision V1.1.0 of the Mini LAN and of the Nano USB introduced the same circuit blocks (filter for the isolated supply, fallback from PoE to USB, larger output capacitors at the electronic fuses).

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
| ESP module | ESP32-C3-MINI-1-N4 (4 MB flash), soldered, in the top right corner; the antenna is at the right edge of the board, and the area around it is free of copper, parts, vias and holes on all layers (6.0 mm deep, 32 mm long) |
| PCB | 68.2 × 63.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 2 oz, inner layers 0.5 oz), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 130 parts and 10 test points (140 positions). 126 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 4 through-hole parts are soldered by hand: J2, J4, JP1 and U12. |
| Power supply | 5 V through USB-C or through PoE (RJ45 socket) |
| PoE | module DP9900MTB-5V1.8A (SDAPO, type DP9905MTB of the DP9900 series; IEEE 802.3af, output 5 V), protection diode SMBJ58CA |
| LAN | W5500 on its own SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C with integrated transformer |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3 with an EMI filter and a capacitor across the isolation barrier, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, protection diode PSM712 |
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

**Shield of the RJ45 socket:** The shield of the RJ45 socket J4 is connected to ground through a resistor of 1 megohm in parallel with a capacitor of 1 nF; a track on the top layer links the two shield legs of the socket. A rule for the net of the shield keeps its copper at least 1.6 mm from every other net on all copper layers.

<details>
<summary><b>Connectors and controls: Notes</b></summary>

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads, the crystal and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.0.0_top.pdf).

**Shield of the RJ45 socket:** The shield of the RJ45 socket J4 is connected to ground through a resistor of 1 megohm in parallel with a capacitor of 1 nF; a track on the top layer links the two shield legs of the socket. A rule for the net of the shield keeps its copper at least 1.6 mm from every other net on all copper layers. In a model of the copper layers made from the board file, no place is below this clearance; the line LAN_LED crosses the link on the first inner layer. The distances are calculated, not measured on a board. Design rule check of the design software after the project was saved, closed and opened again: 0 errors. In the copper of the Gerber files the smallest distance between the shield and another net is 1.60 mm.

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source. Each fuse limits the current to about 2 A (resistors R6 and R15 with 1.65 kohm). The capacitors at the fuse outputs are 2.2 µF.
- PoE has priority: as soon as the PoE branch is active, the USB branch is switched off. No firmware is needed for this.
- If PoE fails while USB-C stays connected, the USB branch is designed to switch on again by itself, without a restart of the board (calculated, not measured; the circuit is the same as on the DMX Mini LAN V1.1.0). This must be measured on the first build: USB power supply of 5.1 to 5.25 V and PoE connected at the same time, PoE cable removed; the ESP32-C3 must not restart.
- In PoE operation a base load of about 100 mA (0.5 W) keeps the PoE module above its minimum load. The load warms the enclosure as long as PoE supplies the board.
- The USB-C input has a protection diode SMAJ15CA and an ESD protection device SRV05-4 at the data lines. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The firmware cannot detect which source supplies the board.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO0. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Before the converter there is a filter (inductor 6.8 µH and capacitors), as recommended in the data sheet of the converter. Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the XLR socket J2, which has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band of 3.0 mm in the copper layers. The DC/DC converter, the ISO3088 and one ceramic capacitor (270 pF, 2 kV, not a safety-certified type) cross it.
- All three mounting holes are connected to GND of the logic side; none of them is on the DMX side.
- **Do not fit a screw in the lower right ear of the XLR socket next to the LAN socket, and do not use a metal front panel: either can connect the LAN shield to the isolated DMX ground.** The printed enclosure of this project is made of plastic and leaves this ear free.
- **Known limit of the design:** in a permanent short circuit between A and B while the board is sending, the ISO3088 limits the current and switches off thermally. In the worst case the series resistors of 4.7 ohm (rated 0.33 W) carry about 0.19 W, which is 57 % of their rated power (calculated). This is to be measured on the first sample.
- Only one DMX controller may send on a DMX line. The termination is set only at the last device of a line.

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
| 4 | W5500 interrupt | pull-up 10 kohm |
| 5 | DMX LED CH1 | |
| 6 | W5500 SCK | 33 ohm in series |
| 7 | W5500 MOSI | 33 ohm in series |
| 8 | W5500 reset | strapping pin, pull-up 10 kohm |
| 9 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 10 | W5500 chip select | pull-up 10 kohm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20 | LEDs of the RJ45 socket | anodes of both LEDs |
| 21 | W5500 MISO | 33 ohm in series |

All other GPIOs are not connected.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the board is switched on. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to GPIO21 (TXD0, 115200 baud). GPIO21 is also the MISO line of the W5500; the messages are harmless as long as the chip select of the W5500 is held high by its pull-up resistor. There is no test point for UART0.
- **Strapping pins:** GPIO2 (DMX TX) and GPIO8 (W5500 reset) are strapping pins and are held high by pull-up resistors at start-up; ESPHome reports a warning for both.
- **LAN LEDs:** GPIO20 must not stay low, because the LEDs of the RJ45 socket would then receive a reverse voltage. The brightness of these LEDs is limited to 5 % or more.
- **Wi-Fi:** the transmit power is set with the substitution `wlan_leistung` (default 20 dB). Lowering it is intended only after a measurement. Wi-Fi stays active next to Ethernet (`network: priority: [ethernet, wifi]`). Wi-Fi channels 1, 6 and 11 are recommended; harmonics of the 25 MHz clock of the Ethernet controller fall on channels 3 and 13.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (8)</b></summary>

- The board is a design. No value on this page has been measured.
- **Antenna:** Espressif recommends 15 mm of free space without metal around the antenna in the enclosure. The area on the board is free as specified; the board is not milled out under the antenna. In the enclosure of this revision the right wall is about 1.2 mm away from the module, as on the other DMX enclosures. The influence on the Wi-Fi range is not measured.
- **Heat:** with the base load of the PoE module the air in a closed enclosure reaches about 69 °C in the calculated worst case (continuous sending at 60 ohm, much Wi-Fi traffic). This must be measured on the first build, together with the temperatures of the transceiver and of the polymer capacitors.
- **Fallback from PoE to USB-C** without a restart: calculated, to be measured (see above).
- **Wi-Fi range:** Wi-Fi reception and throughput with LAN traffic and PoE operation, with and without enclosure, must be measured on the first build.
- The two LEDs are 2.9 mm apart. The enclosure has a separate light well for each LED; whether the wells keep the light apart is not verified by a print.
- Several parts have a limited stock at the time of the design (PoE module, transceiver, electronic fuse, 2 kV capacitor). The stock must be checked before an order.
- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Nano-LAN_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-LAN_V1.0.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Nano-LAN_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-LAN_V1.0.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`: Gerber archive, BOM and CPL, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.0.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration, configuration for the first setup without key and ready-made firmware images (`factory` for the first installation through USB, `ota` for updates), licence files |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure (base, lid, light pipe, plunger for the push button): STL print files, OpenSCAD source files and description; status design |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-nano-lan-v10-1" id="dmx-nano-lan-v10-1"></a>

# DMX Nano LAN V1.0.0

Die V1.0.0 ist die erste Fassung des [DMX Nano LAN](../README.md#deutsch). Datum der Fassung: 2026-12-19. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem LAN (W5500). Sie wird über Power over Ethernet oder über USB-C versorgt; der USB-C-Anschluss führt außerdem die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">19.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-LAN_V1.0.0_3d.png" alt="3D-Ansicht des DMX Nano LAN V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_3d_top.png" width="100%" alt="Oberseite des DMX Nano LAN V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Nano LAN V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Nano LAN V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Nano-LAN_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Nano LAN V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die V1.0.0 ist die erste Fassung des [DMX Nano LAN](../README.md#deutsch). Datum der Fassung: 2026-12-19. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem LAN (W5500). Sie wird über Power over Ethernet oder über USB-C versorgt; der USB-C-Anschluss führt außerdem die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine verbindet die DMX-Seite sowie den LAN- und PoE-Teil des [DMX Mini LAN](../../Mini-LAN/README.md#deutsch) mit dem kleinen Modul ESP32-C3 des [DMX Nano USB](../../Nano-USB/README.md#deutsch). Die Fassung V1.1.0 des Mini LAN und des Nano USB hat dieselben Schaltungsblöcke eingeführt (Filter für die getrennte Versorgung, Rückfall von PoE auf USB, größere Ausgangskondensatoren an den elektronischen Sicherungen).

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
| ESP-Modul | ESP32-C3-MINI-1-N4 (4 MB Flash), aufgelötet, in der Ecke oben rechts; die Antenne liegt am rechten Rand der Platine, und die Fläche um sie ist auf allen Lagen frei von Kupfer, Bauteilen, Vias und Löchern (6,0 mm tief, 32 mm lang) |
| Leiterplatte | 68,2 × 63,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 2 oz, Innenlagen 0,5 oz), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 130 Bauteile und 10 Testpunkte (140 Positionen). 126 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, einschließlich der USB-C-Buchse J1. 4 bedrahtete Bauteile werden von Hand gelötet: J2, J4, JP1 und U12. |
| Stromversorgung | 5 V über USB-C oder über PoE (RJ45-Buchse) |
| PoE | Modul DP9900MTB-5V1.8A (SDAPO, Typ DP9905MTB der Reihe DP9900; IEEE 802.3af, Ausgang 5 V), Schutzdiode SMBJ58CA |
| LAN | W5500 an einem eigenen SPI, 10/100 Mbit/s mit automatischer Aushandlung, RJ45-Buchse HY931147C mit eingebautem Übertrager |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3 mit EMV-Filter und einem Kondensator über die Trennstrecke, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm und Schutzdiode PSM712 |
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

**Schirm der RJ45-Buchse:** Der Schirm der RJ45-Buchse J4 ist über einen Widerstand von 1 Megaohm parallel zu einem Kondensator von 1 nF mit Masse verbunden; eine Leiterbahn auf der Oberseite verbindet die beiden Schirmbeine der Buchse.

<details>
<summary><b>Anschlüsse und Bedienelemente: Anmerkungen</b></summary>

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Transistoren, Spulen und Ferrite, des Quarzes und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.0.0_top.pdf).

**Schirm der RJ45-Buchse:** Der Schirm der RJ45-Buchse J4 ist über einen Widerstand von 1 Megaohm parallel zu einem Kondensator von 1 nF mit Masse verbunden; eine Leiterbahn auf der Oberseite verbindet die beiden Schirmbeine der Buchse. Eine Regel für das Schirmnetz hält sein Kupfer auf allen Kupferlagen mindestens 1,6 mm von jedem anderen Netz entfernt. In einem Modell der Kupferlagen aus der Platinendatei liegt keine Stelle unter diesem Abstand; die Leitung LAN_LED kreuzt die Verbindung auf der ersten Innenlage. Die Abstände sind gerechnet, nicht an einer Platine gemessen. Designregelprüfung der Entwurfssoftware nach Speichern, Schließen und erneutem Öffnen des Projekts: 0 Fehler. Im Kupfer der Gerber-Dateien beträgt der kleinste Abstand zwischen dem Schirm und einem anderen Netz 1,60 mm.

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird entweder über USB-C oder über PoE versorgt. Beide Quellen dürfen gleichzeitig angeschlossen sein.
- Jede Quelle hat eine eigene elektronische Sicherung TPS259470A. Sie schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Jede Sicherung begrenzt den Strom auf etwa 2 A (Widerstände R6 und R15 mit 1,65 kOhm). Die Kondensatoren an den Ausgängen der Sicherungen haben 2,2 µF.
- PoE hat Vorrang: Sobald der PoE-Zweig aktiv ist, wird der USB-Zweig abgeschaltet. Dafür ist keine Firmware nötig.
- Fällt PoE aus, während USB-C angeschlossen bleibt, ist der USB-Zweig darauf ausgelegt, von selbst wieder einzuschalten, ohne Neustart der Platine (gerechnet, nicht gemessen; die Schaltung ist dieselbe wie beim DMX Mini LAN V1.1.0). Das ist am ersten Aufbau zu messen: USB-Netzteil mit 5,1 bis 5,25 V und PoE gleichzeitig angeschlossen, PoE-Kabel abgezogen; der ESP32-C3 darf nicht neu starten.
- Im PoE-Betrieb hält eine Grundlast von etwa 100 mA (0,5 W) das PoE-Modul über seiner Mindestlast. Die Last erwärmt das Gehäuse, solange PoE die Platine versorgt.
- Der USB-C-Eingang hat eine Schutzdiode SMAJ15CA und an den Datenleitungen einen ESD-Schutzbaustein SRV05-4. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Die Firmware kann nicht erkennen, welche Quelle die Platine versorgt.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO0 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Vor dem Wandler liegt ein Filter (Spule 6,8 µH und Kondensatoren), wie im Datenblatt des Wandlers empfohlen. Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zur XLR-Buchse J2, die eine Schutzdiode PSM712 hat.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band von 3,0 mm in den Kupferlagen. Der DC/DC-Wandler, der ISO3088 und ein Keramikkondensator (270 pF, 2 kV, kein sicherheitszertifiziertes Bauteil) überbrücken es.
- Alle drei Befestigungslöcher sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite.
- **In das untere rechte Ohr der XLR-Buchse neben der LAN-Buchse keine Schraube setzen und keine Frontplatte aus Metall verwenden: Beides kann den LAN-Schirm mit der isolierten DMX-Masse verbinden.** Das gedruckte Gehäuse dieses Projekts ist aus Kunststoff und lässt dieses Ohr frei.
- **Bekannte Grenze des Entwurfs:** Bei einem Dauerkurzschluss zwischen A und B während des Sendens begrenzt der ISO3088 den Strom und schaltet thermisch ab. Im ungünstigsten Fall führen die Längswiderstände von 4,7 Ohm (0,33 W) etwa 0,19 W, das sind 57 % ihrer Nennleistung (gerechnet). Dies ist am ersten Muster zu messen.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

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
| 4 | W5500 Interrupt | Pull-up 10 kOhm |
| 5 | DMX-LED CH1 | |
| 6 | W5500 SCK | 33 Ohm in Reihe |
| 7 | W5500 MOSI | 33 Ohm in Reihe |
| 8 | W5500 Reset | Strapping-Pin, Pull-up 10 kOhm |
| 9 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 10 | W5500 Chip Select | Pull-up 10 kOhm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20 | LEDs der RJ45-Buchse | Anoden beider LEDs |
| 21 | W5500 MISO | 33 Ohm in Reihe |

Alle anderen GPIOs sind nicht angeschlossen.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während die Platine eingeschaltet wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf GPIO21 (TXD0, 115200 Baud). GPIO21 ist zugleich die MISO-Leitung des W5500; die Meldungen sind harmlos, solange der Chip Select des W5500 durch seinen Pull-up-Widerstand auf High liegt. Einen Testpunkt für UART0 gibt es nicht.
- **Strapping-Pins:** GPIO2 (DMX TX) und GPIO8 (W5500 Reset) sind Strapping-Pins und werden beim Start durch Pull-up-Widerstände auf High gehalten; ESPHome meldet für beide eine Warnung.
- **LAN-LEDs:** GPIO20 darf nicht dauerhaft auf Low liegen, weil die LEDs der RJ45-Buchse sonst eine Sperrspannung erhalten. Die Helligkeit dieser LEDs ist auf 5 % oder mehr begrenzt.
- **WLAN:** Die Sendeleistung wird mit der Substitution `wlan_leistung` eingestellt (Standard 20 dB). Ein Absenken ist nur nach einer Messung vorgesehen. Das WLAN bleibt neben Ethernet aktiv (`network: priority: [ethernet, wifi]`). Empfohlen sind die WLAN-Kanäle 1, 6 und 11; Oberwellen des 25-MHz-Takts des Ethernet-Bausteins fallen auf die Kanäle 3 und 13.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (8)</b></summary>

- Die Platine ist ein Entwurf. Kein Wert auf dieser Seite ist gemessen.
- **Antenne:** Espressif empfiehlt im Gehäuse 15 mm Freiraum ohne Metall um die Antenne. Die Fläche auf der Platine ist wie vorgegeben frei; unter der Antenne ist die Platine nicht ausgefräst. Im Gehäuse dieser Fassung ist die rechte Wand wie bei den anderen DMX-Gehäusen etwa 1,2 mm vom Modul entfernt. Der Einfluss auf die WLAN-Reichweite ist nicht gemessen.
- **Wärme:** Mit der Grundlast des PoE-Moduls erreicht die Luft in einem geschlossenen Gehäuse im gerechneten ungünstigsten Fall etwa 69 °C (Dauersenden auf 60 Ohm, viel WLAN-Verkehr). Das ist am ersten Aufbau zu messen, zusammen mit den Temperaturen des Transceivers und der Polymer-Kondensatoren.
- **Rückfall von PoE auf USB-C** ohne Neustart: gerechnet, noch zu messen (siehe oben).
- **WLAN-Reichweite:** Empfang und Durchsatz des WLAN bei LAN-Verkehr und PoE-Betrieb, mit und ohne Gehäuse, sind am ersten Aufbau zu messen.
- Die beiden LEDs haben nur 2,9 mm Abstand. Das Gehäuse hat für jede LED einen eigenen Lichtschacht; ob die Schächte das Licht trennen, ist nicht durch einen Druck geprüft.
- Mehrere Bauteile hatten zur Zeit des Entwurfs einen begrenzten Bestand (PoE-Modul, Transceiver, elektronische Sicherung, 2-kV-Kondensator). Der Bestand ist vor einer Bestellung zu prüfen.
- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Nano-LAN_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-LAN_V1.0.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Nano-LAN_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-LAN_V1.0.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`: Gerber-Archiv, BOM und CPL, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](manufacturing/Assembly_DMX-Nano-LAN_V1.0.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, Konfiguration für die erste Einrichtung ohne Schlüssel und fertige Firmware-Abbilder (`factory` für die erste Installation über USB, `ota` für Updates), Lizenzdateien |
| [`enclosure/`](enclosure/README.md#deutsch) | Gehäuse aus dem 3D-Druck (Unterteil, Deckel, Lichtleiter, Stößel für den Taster): STL-Druckdateien, OpenSCAD-Quelldateien und Beschreibung; Status Entwurf |

</details>
