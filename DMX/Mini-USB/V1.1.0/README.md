<img src="../../../images/banner/dmx-mini-usb.jpg" width="100%" alt="DMX Mini USB V1.1.0">

<a name="dmx-mini-usb-v11" id="dmx-mini-usb-v11"></a>

# DMX Mini USB V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.1.0 is a revision of the [DMX Mini USB](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions and the same pin assignment. Date of the revision: 2026-12-18. The board connects one galvanically isolated DMX512 port (XLR3 and XLR5 in parallel) with a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-S3. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">2026‑12‑18</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-USB_V1.1.0_3d.png" alt="3D view of the DMX Mini USB V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_3d_top.png" width="100%" alt="Top side of the DMX Mini USB V1.1.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Mini USB V1.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_top.png" width="100%" alt="Top side of the bare board DMX Mini USB V1.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Mini USB V1.1.0, seen from below, rendered from the Gerber files"></td>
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

V1.1.0 is a revision of the [DMX Mini USB](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions and the same pin assignment. Date of the revision: 2026-12-18. The board connects one galvanically isolated DMX512 port (XLR3 and XLR5 in parallel) with a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-S3. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The DMX side is the same as on the [DMX Mini LAN](../../Mini-LAN/README.md); the board has no LAN and no Power over Ethernet.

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
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM), soldered; the antenna is at the rear edge on the right, and the area around it is free of copper on all layers |
| PCB | 75.6 × 50.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; standard 0.5 oz inner layers with the JLC stackup JLC04161H-7628 are sufficient), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 64 parts and 10 test points (74 positions). 60 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 4 through-hole parts are soldered by hand: J2, J3, JP1 and U12. |
| Power supply | 5 V through USB-C (J1) |
| USB | USB-C J1 at the front edge, data lines connected to the native USB of the ESP32-S3 (GPIO19, GPIO20), ESD protection device SRV05-4 |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 4.7 ohm, protection diodes PSM712 |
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

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed. Assembly drawing with all designators: [`Assembly_DMX-Mini-USB_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.1.0_top.pdf).

</details>

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied through USB-C with 5 V. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The input has a protection diode SMAJ15CA, an ESD protection device SRV05-4 at the data lines and an electronic fuse TPS259470A. The fuse switches off at overvoltage and blocks reverse current into the source. It limits the current to about 1 A (resistor R6 with 3.3 kohm).
- A buck converter SY8089 generates the 3.3 V of the board.
- Current from USB-C, calculated with the maximum values of the datasheets: up to 0.48 A continuously (Wi-Fi transmitting all the time, DMX sending into a terminated line), short peaks up to 0.72 A in the worst case (short circuit on the DMX line). Typical operation needs about 0.12 to 0.25 A. A USB 2.0 port is specified for 500 mA; the board requests only the standard current (5.1 kohm at the CC lines).

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO21. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 4.7 ohm to the two XLR sockets. Each socket has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band in the copper layers. The DC/DC converter and the ISO3088 cross it. All parts of the DMX side are at the same positions as on the DMX Mini LAN.
- The mounting hole H3 at the left edge above the XLR5 socket J3 is connected to the isolated ground of the DMX side (GND_ISO). The other two mounting holes are connected to GND. The holes are plated. The screws must therefore not all be connected to one common metal part (for example a metal enclosure or a metal mounting plate); otherwise the isolation is bridged.
- **Known limit of the design:** in a permanent short circuit between A and B while the board is sending, the ISO3088 limits the current and switches off thermally. In the worst case the series resistors of 4.7 ohm (rated 0.33 W) carry about 0.19 W, which is 57 % of their rated power (calculated). This is to be measured on the first sample.
- Only one DMX controller may send on a DMX line. The termination is set only at the last device of a line.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 1 | DMX RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO3088 pin D) | |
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
- **Wi-Fi:** the board has no LAN. The ready-made firmware image opens the setup network `dmx-mini-usb` as long as no Wi-Fi network is stored; the network can also be entered through the USB-C port (Improv). The [README of the firmware](firmware/README.md) describes the procedure.
- **Wi-Fi:** the transmit power is set with the substitution `wlan_leistung` (default 20 dB, as before). Lowering it is intended only after a measurement. Wi-Fi channels 1, 6 and 11 are recommended.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (3)</b></summary>

- A row of ground vias along the module edge, as on the Mini LAN, is not possible on this board: the module pads reach to 0.5 mm of the edge, and the two remaining gaps are the zones of the screw heads.
- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).
- Wi-Fi: the isolated DC/DC converter U12 (10.2 mm high) stands 8.9 mm beside the antenna of the module. The Wi-Fi signal strength is to be checked on the first sample.

</details>

<a name="changes-from-v10" id="changes-from-v10"></a><a name="changes-from-v100" id="changes-from-v100"></a>

<details>
<summary><b>Changes from V1.0.0</b></summary>

- Filter for the isolated supply of the DMX side: an inductor and a capacitor in the 5 V line before the DC/DC converter, and a capacitor across the isolation barrier. They reduce the interference that the converter conducts into the 5 V supply and the coupling across the barrier. <sub><sup>*1</sup></sub>
- Larger capacitor at the output of the electronic fuse (2.2 µF instead of 100 nF). <sub><sup>*2</sup></sub>
- Series resistors in the DMX lines 4.7 ohm instead of 10 ohm. In a permanent short circuit of the bus, the resistors were loaded above their rated power; now they stay below it. The voltage at the bus also rises slightly. <sub><sup>*3</sup></sub>
- Larger free area beside the antenna of the ESP32-S3 module: 8.5 mm instead of 3.8 mm, free of copper, parts and holes on all layers. Espressif recommends 15 mm; that is not possible without a new layout. For this, the tracks of the 3.3 V and 5 V supply and of the DMX signals turn away from the board edge further from the antenna, and the new capacitor C47 sits outside the area.
- The rear mounting slots of the USB-C socket are 1.40 mm instead of 1.20 mm long. <sub><sup>*4</sup></sub>
- Firmware: the transmit power of Wi-Fi can be set with the substitution `wlan_leistung`. The default is the same as before (20 dB, no reduction). A lower value is intended only after a measurement at the place of installation.
- The title on the board reads V1.1.

<sub>*1 Inductor 6.8 µH (TDK VLS252012HBX-6R8M-1), capacitor 10 µF at the converter input, and a ceramic capacitor 270 pF / 2 kV (class C0G, size 1812, Yageo CC1812JKNPODBN271) between the ground of the logic side and the isolated ground. The converter manufacturer shows this circuit in its data sheet. The capacitor is the only part besides the transceiver and the converter that crosses the free band of 3.0 mm; its pads are 3.2 mm apart. It is a 2 kV ceramic capacitor and not a safety-certified type; its rated voltage is above the isolation test voltage of the converter (1500 V DC). If the part is not in stock at the time of the order, a capacitor 1 nF / 2 kV (FH 1808B102K202NT) fits the same land pattern.</sub><br>
<sub>*2 Murata GRM188Z71E225KE43D, 2.2 µF, 25 V, X7R. Calculated: at 5.5 V, with tolerance and temperature range, at least 1.2 µF remain. The manufacturer of the electronic fuse requires at least 1 µF close to the output.</sub><br>
<sub>*3 Vishay CRCW06034R70FKEAHP, 0603, 0.333 W. Calculated: an ISO3088 limits a bus short circuit to 200 mA at most; 0.2 A² × 4.7 ohm = 0.19 W, which is 57 % of the rated power (with 10 ohm: 0.40 W). The voltage at the bus is limited by the protection diodes at the sockets, independent of these resistors; the current into the transceiver doubles for a short pulse. Level at the bus with two terminations of 120 ohm (about 60 ohm): 1.73 V with 4.7 ohm, 1.50 V with 10 ohm (minimum differential output voltage of the transceiver 2.0 V). An ESD test on the first sample is recommended.</sub><br>
<sub>*4 The land pattern of the manufacturer (HX TYPE-C 16P) shows a rear slot of 0.60 × 1.40 mm; the footprint had 0.60 × 1.20 mm. The pad is 1.80 mm wide.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Mini-USB_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-USB_V1.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Mini-USB_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-USB_V1.1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [`Assembly_DMX-Mini-USB_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration, configuration for the first setup without key and ready-made firmware images (`factory` for the first installation through USB, `ota` for updates), licence files |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-mini-usb-v11-1" id="dmx-mini-usb-v11-1"></a>

# DMX Mini USB V1.1.0

Die V1.1.0 ist eine Fassung des [DMX Mini USB](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen und dieselbe Pin-Belegung. Datum der Fassung: 2026-12-18. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss (XLR3 und XLR5 parallel) mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-S3. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">18.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Mini-USB_V1.1.0_3d.png" alt="3D-Ansicht des DMX Mini USB V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_3d_top.png" width="100%" alt="Oberseite des DMX Mini USB V1.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Mini USB V1.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Mini USB V1.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Mini-USB_V1.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Mini USB V1.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Die V1.1.0 ist eine Fassung des [DMX Mini USB](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen und dieselbe Pin-Belegung. Datum der Fassung: 2026-12-18. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss (XLR3 und XLR5 parallel) mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-S3. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die DMX-Seite ist dieselbe wie beim [DMX Mini LAN](../../Mini-LAN/README.md#deutsch); die Platine hat kein LAN und kein Power over Ethernet.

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
| ESP-Modul | ESP32-S3-WROOM-1-N8 (8 MB Flash, ohne PSRAM), aufgelötet; die Antenne liegt an der Hinterkante rechts, die Fläche darum ist auf allen Lagen frei von Kupfer |
| Leiterplatte | 75,6 × 50,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen mit dem Standard 0,5 oz und dem JLC-Lagenaufbau JLC04161H-7628 reichen), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 64 Bauteile und 10 Testpunkte (74 Positionen). 60 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 4 bedrahtete Bauteile werden von Hand gelötet: J2, J3, JP1 und U12. |
| Stromversorgung | 5 V über USB-C (J1) |
| USB | USB-C J1 an der Vorderkante, Datenleitungen am nativen USB des ESP32-S3 (GPIO19, GPIO20), ESD-Schutzbaustein SRV05-4 |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 4,7 Ohm und Schutzdioden PSM712 |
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

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Mini-USB_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.1.0_top.pdf).

</details>

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C mit 5 V versorgt. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Der Eingang hat eine Schutzdiode SMAJ15CA, an den Datenleitungen einen ESD-Schutzbaustein SRV05-4 und eine elektronische Sicherung TPS259470A. Die Sicherung schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Sie begrenzt den Strom auf etwa 1 A (Widerstand R6 mit 3,3 kOhm).
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Strom aus USB-C, gerechnet mit den Höchstwerten der Datenblätter: bis 0,48 A dauernd (WLAN sendet ununterbrochen, DMX sendet in eine abgeschlossene Leitung), kurze Spitzen bis 0,72 A im ungünstigsten Fall (Kurzschluss auf der DMX-Leitung). Im üblichen Betrieb braucht die Platine etwa 0,12 bis 0,25 A. Ein USB-2.0-Anschluss ist für 500 mA ausgelegt; die Platine fordert nur den Standardstrom an (5,1 kOhm an den CC-Leitungen).

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO21 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 4,7 Ohm zu den beiden XLR-Buchsen. Jede Buchse hat eine Schutzdiode PSM712.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band in den Kupferlagen. Der DC/DC-Wandler und der ISO3088 überbrücken es. Alle Bauteile der DMX-Seite liegen an denselben Stellen wie beim DMX Mini LAN.
- Das Befestigungsloch H3 am linken Rand oberhalb der XLR5-Buchse J3 ist mit der getrennten Masse der DMX-Seite (GND_ISO) verbunden. Die anderen beiden Befestigungslöcher sind mit GND verbunden. Die Bohrungen sind durchkontaktiert. Die Schrauben dürfen deshalb nicht alle mit einem gemeinsamen Metallteil verbunden sein (zum Beispiel einem Metallgehäuse oder einer Montageplatte aus Metall); sonst ist die Trennung überbrückt.
- **Bekannte Grenze des Entwurfs:** Bei einem Dauerkurzschluss zwischen A und B während des Sendens begrenzt der ISO3088 den Strom und schaltet thermisch ab. Im ungünstigsten Fall führen die Längswiderstände von 4,7 Ohm (0,33 W) etwa 0,19 W, das sind 57 % ihrer Nennleistung (gerechnet). Dies ist am ersten Muster zu messen.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

</details>

<a name="pin-belegung-esp32-s3" id="pin-belegung-esp32-s3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-S3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 1 | DMX RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO3088 Pin D) | |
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
- **WLAN:** Die Platine hat kein LAN. Das fertige Firmware-Abbild öffnet das Einrichtungsnetz `dmx-mini-usb`, solange kein WLAN gespeichert ist; das WLAN kann auch über den USB-C-Anschluss (Improv) eingetragen werden. Die [README der Firmware](firmware/README.md#deutsch) beschreibt den Ablauf.
- **WLAN:** Die Sendeleistung wird mit der Substitution `wlan_leistung` eingestellt (Standard 20 dB, wie bisher). Ein Absenken ist nur nach einer Messung vorgesehen. Empfohlen sind die WLAN-Kanäle 1, 6 und 11.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (3)</b></summary>

- Eine Reihe von Masse-Vias am Rand des Moduls wie beim Mini LAN ist auf dieser Platine nicht möglich: Die Modul-Pads reichen bis auf 0,5 mm an die Kante, und die zwei verbleibenden Lücken sind die Zonen der Schraubenköpfe.
- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).
- WLAN: Der getrennte DC/DC-Wandler U12 (10,2 mm hoch) steht 8,9 mm neben der Antenne des Moduls. Die WLAN-Signalstärke ist am ersten Muster zu prüfen.

</details>

<a name="änderungen-gegenüber-der-v10" id="änderungen-gegenüber-der-v10"></a><a name="änderungen-gegenüber-der-v100" id="änderungen-gegenüber-der-v100"></a>

<details>
<summary><b>Änderungen gegenüber der V1.0.0</b></summary>

- Filter für die getrennte Versorgung der DMX-Seite: eine Spule und ein Kondensator in der 5-V-Leitung vor dem DC/DC-Wandler und ein Kondensator über die Trennstrecke. Sie verringern die Störungen, die der Wandler in die 5-V-Versorgung leitet, und die Kopplung über die Trennstrecke. <sub><sup>*1</sup></sub>
- Größerer Kondensator am Ausgang der elektronischen Sicherung (2,2 µF statt 100 nF). <sub><sup>*2</sup></sub>
- Längswiderstände in den DMX-Leitungen 4,7 Ohm statt 10 Ohm. Bei einem Dauerkurzschluss des Busses wurden die Widerstände über ihrer Nennleistung belastet; jetzt bleiben sie darunter. Die Spannung am Bus steigt außerdem leicht. <sub><sup>*3</sup></sub>
- Größere freie Fläche neben der Antenne des Moduls ESP32-S3: 8,5 mm statt 3,8 mm, auf allen Lagen frei von Kupfer, Bauteilen und Löchern. Espressif empfiehlt 15 mm; das ist ohne ein neues Layout nicht möglich. Dafür biegen die Leitungen der 3,3-V- und 5-V-Versorgung und der DMX-Signale weiter von der Antenne entfernt vom Platinenrand ab, und der neue Kondensator C47 liegt außerhalb der Fläche.
- Die hinteren Befestigungsschlitze der USB-C-Buchse sind 1,40 mm statt 1,20 mm lang. <sub><sup>*4</sup></sub>
- Firmware: Die Sendeleistung des WLAN lässt sich mit der Substitution `wlan_leistung` einstellen. Der Standardwert ist derselbe wie bisher (20 dB, keine Absenkung). Ein niedrigerer Wert ist nur nach einer Messung am Einbauort vorgesehen.
- Der Aufdruck auf der Platine lautet V1.1.

<sub>*1 Spule 6,8 µH (TDK VLS252012HBX-6R8M-1), Kondensator 10 µF am Wandlereingang und ein Keramikkondensator 270 pF / 2 kV (Klasse C0G, Bauform 1812, Yageo CC1812JKNPODBN271) zwischen der Masse der Logikseite und der getrennten Masse. Der Hersteller des Wandlers zeigt diese Schaltung in seinem Datenblatt. Der Kondensator ist neben dem Transceiver und dem Wandler das einzige Bauteil, das das freie Band von 3,0 mm überbrückt; seine Pads haben 3,2 mm Abstand. Es ist ein Keramikkondensator für 2 kV und kein sicherheitszertifiziertes Bauteil; seine Nennspannung liegt über der Isolationsprüfspannung des Wandlers (1500 V DC). Ist das Teil zum Zeitpunkt der Bestellung nicht lieferbar, passt ein Kondensator 1 nF / 2 kV (FH 1808B102K202NT) auf dasselbe Landmuster.</sub><br>
<sub>*2 Murata GRM188Z71E225KE43D, 2,2 µF, 25 V, X7R. Gerechnet: Bei 5,5 V bleiben mit Toleranz und Temperaturbereich mindestens 1,2 µF wirksam. Der Hersteller der elektronischen Sicherung verlangt mindestens 1 µF nahe am Ausgang.</sub><br>
<sub>*3 Vishay CRCW06034R70FKEAHP, 0603, 0,333 W. Gerechnet: Ein ISO3088 begrenzt einen Buskurzschluss auf höchstens 200 mA; 0,2 A² × 4,7 Ohm = 0,19 W, das sind 57 % der Nennleistung (mit 10 Ohm: 0,40 W). Die Spannung am Bus begrenzen die Schutzdioden an den Buchsen, unabhängig von diesen Widerständen; der Strom in den Transceiver verdoppelt sich für einen kurzen Impuls. Pegel am Bus mit zwei Abschlüssen von 120 Ohm (etwa 60 Ohm): 1,73 V mit 4,7 Ohm, 1,50 V mit 10 Ohm (kleinste Differenz-Ausgangsspannung des Transceivers 2,0 V). Ein ESD-Test am ersten Muster wird empfohlen.</sub><br>
<sub>*4 Das Landmuster des Herstellers (HX TYPE-C 16P) zeigt einen hinteren Schlitz von 0,60 × 1,40 mm; der Footprint hatte 0,60 × 1,20 mm. Das Pad ist 1,80 mm breit.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Mini-USB_V1.1.0_schematic_sheets_A4.pdf`](schematic/DMX-Mini-USB_V1.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Mini-USB_V1.1.0_schematic_overview_A3.pdf`](schematic/DMX-Mini-USB_V1.1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: [`Assembly_DMX-Mini-USB_V1.1.0_top.pdf`](manufacturing/Assembly_DMX-Mini-USB_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, Konfiguration für die erste Einrichtung ohne Schlüssel und fertige Firmware-Abbilder (`factory` für die erste Installation über USB, `ota` für Updates), Lizenzdateien |

</details>
