<img src="../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev">

# IR-RF-Controller Dev

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The IR-RF-Controller Dev controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. The ESP32 DevKitC module (38 pins) is plugged into socket strips on the board. The board is supplied with 5 V through USB-C. From revision V2.6.0 the board has separate DMX ports for input and output.

> [!WARNING]
> **Discontinued.** The Dev is no longer developed and is not recommended for new builds. The successor with a soldered ESP32-S3 module, LAN and PoE is the [Multi-Controller Pro](../../Multi-Controller/Pro/README.md). A new, smaller IR-RF-Controller without DMX512 is in planning. The files of the revisions V1.1.0 to V2.8.3 stay online.
>
> **Prototype, work in progress.** Only revision V1.1.0 is verified in hardware (partly). V1.1.0 has faults. They are listed below and are corrected in the newer revisions. All newer revisions have the status design. The ready-made firmware images are built but have not yet been tested on real hardware.

## Last revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.3/README.md">V2.8.3</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.8.3/schematic/">Schematic</a> · <a href="V2.8.3/manufacturing/README.md">Manufacturing data</a> · <a href="V2.8.3/firmware/README.md">Firmware</a> · <a href="V2.8.3/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/IR-RF-Controller-Dev_V2.8.3_3d.png" alt="3D view of the IR-RF-Controller Dev V2.8.3" width="640">

<img src="../images/IR-RF-Controller-Dev_V1.1.0_photo.jpg" alt="Photo of the IR-RF-Controller Dev, revision V1.1.0" width="480">

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.8.3 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Photo of revision V1.1.0 with the ESP32 DevKit and the antennas. Pictures of the other revisions are on the pages of these revisions.*

</details>

## Features

| Feature | V1.1.0 to V2.5.0 | V2.6.0 to V2.8.3 |
|---|:---:|:---:|
| Preview <sub><sup>*1</sup></sub> | <img src="../images/IR-RF-Controller-Dev_V2.5.0_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.5.0"> | <img src="../images/IR-RF-Controller-Dev_V2.8.3_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.8.3"> |
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32 DevKitC (38 pins), plug-in |
| 3.3 V supply of the board | linear regulator | switching regulator |
| Wi-Fi (2.4 GHz) | ✅ | ✅ |
| Bluetooth <sub><sup>*2</sup></sub> | ✅ | ✅ |
| Radio 433 MHz <sub><sup>*3</sup></sub> | ✅ | ✅ |
| Radio 868 MHz <sub><sup>*3</sup></sub> | ✅ | ✅ |
| DMX512, galvanically isolated <sub><sup>*4</sup></sub> | ✅ | ✅ |
| Infrared transmitter <sub><sup>*5</sup></sub> | ✅ | ✅ |
| 3.5 mm socket for an external infrared transmitter <sub><sup>*6</sup></sub> | ✅ | ✅ |
| Infrared receiver <sub><sup>*7</sup></sub> | ✅ | ✅ |
| Relay output <sub><sup>*8</sup></sub> | ✅ | ✅ |
| Push button | ✅ | ✅ |
| Expansion header (3.3 V) <sub><sup>*9</sup></sub> | ✅ | ✅ |
| Power supply via USB-C (5 V) <sub><sup>*10</sup></sub> | ✅ | ✅ |
| Firmware updates through USB <sub><sup>*11</sup></sub> | ✅ | ✅ |
| Switch for DMX: loop-through (THRU) or termination (TERM) | ❌ | ✅ |
| Short-circuit detection on DMX OUT <sub><sup>*12</sup></sub> | ❌ | ✅ |
| Measurement of the 5 V supply <sub><sup>*13</sup></sub> | ❌ | ✅ |

Not available: LAN · Power over Ethernet · Thread · Outputs for addressable LED strips · Current and power measurement · Temperature sensor · Fan connector · Microphone connector · Motion sensor connector · Power supply 12–24 V.

<details>
<summary><b>Notes *1 to *13</b></summary>

<sub>*1 3D view of the newest revision of each column: V2.5.0 and V2.8.3 (design). The other revisions of a column may look different; their pictures are on the pages of these revisions.</sub><br>
<sub>*2 Bluetooth of the ESP32 module; ESPHome can use it as a Bluetooth proxy for Home Assistant.</sub><br>
<sub>*3 One CC1101 radio module per frequency, each with its own antenna connector.</sub><br>
<sub>*4 XLR connectors, galvanically isolated from the rest of the board. V1.1.0 to V2.5.0: one transceiver for input and output, the board either sends or receives. From V2.6.0: separate ports DMX IN and DMX OUT, each with its own transceiver. From V2.8.0: the isolated DMX supply has a filter (inductor before the DC/DC converter, capacitor across the isolation barrier).</sub><br>
<sub>*5 Infrared LEDs on the board; from V2.6.0 four LEDs.</sub><br>
<sub>*6 V2.6.0 to V2.8.3: From V2.6.0 the socket is protected against electrostatic discharge (ESD).</sub><br>
<sub>*7 For learning the codes of remote controls.</sub><br>
<sub>*8 Changeover contact (COM, NO, NC) on a 3-pin terminal, for low voltage only. V1.1.0 to V2.5.0: up to 24 V. From V2.6.0, printed on the board: max 30 V DC / 2 A.</sub><br>
<sub>*9 Pin header J4 for accessories with 3.3 V. V1.1.0 to V2.5.0: three GPIOs and 3.3 V. V2.6.0 to V2.8.3: 3.3 V through a resettable fuse (200 mA hold current), one output (TX), one input (EXT), ESD protection.</sub><br>
<sub>*10 V1.1.0 to V2.8.3: supply only, no data. V2.6.0 to V2.8.3: resettable fuse (2 A hold current) and a protection diode against voltage spikes; a supply of at least 5 V is required.</sub><br>
<sub>*11 V1.1.0 to V2.8.3: through the USB port of the plug-in DevKit.</sub><br>
<sub>*12 The board measures the current of the isolated supply of DMX OUT. On a short circuit or a wiring fault the firmware switches the transmitter off and tries again after 30 seconds. Only from V2.8.1, not on V2.6.0 to V2.8.0; design values, not measured.</sub><br>
<sub>*13 GPIO36 measures the 5 V supply through a voltage divider; the jumper JP1 selects between this measurement and an input on the expansion header.</sub>

</details>

Board size: 94 × 94 mm (all revisions).

The values for V2.6.0 to V2.8.3 are design values. Connectors, pin assignment and notes are on the page [V2.6.0](V2.6.0/README.md); V2.7.0 has the same circuit as V2.6.0; V2.8.0 adds the filter in the isolated DMX supply, V2.8.1 the current measurement of DMX OUT.

## Revisions

Revision V2.8.0 is named V2.8 on the board, in the schematics and in older links; the same applies to V1.1.0 to V1.4.0 and V2.0.0 to V2.7.0.

| Revision | Date | &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Available here | Changes |
|---|---|---|---|---|
| [**V1.1.0**](V1.1.0/README.md) | 2026‑11‑02 | <img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware, enclosure | first revision; see "Known Issues" |
| [V1.2.0](V1.2.0/README.md) | 2026‑11‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware, enclosure | R7 changed to 56 Ω; antenna tracks revised; printing on the board extended |
| [V1.3.0](V1.3.0/README.md) | 2026‑11‑18 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure | larger text printed on the board; pin names of the ESP32 module printed on the board |
| [V1.4.0](V1.4.0/README.md) | 2026‑12‑13 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic; assembly drawing (coming soon) | text printed on the board in English; larger copper-free zone below the antenna, also for a DevKitC with the wide module; smaller solder mask openings at the USB-C socket; larger pads at the 3.5 mm socket J7 |
| [V2.0.0](V2.0.0/README.md) | 2026‑11‑20 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, calculations, manufacturing data, firmware, enclosure | infrared transmitter circuit redesigned; DMX transceiver changed to ISO3088; switching of the supply corrected; minimum load added for the isolated DC/DC converter; power LED dimmed (R3 22 kΩ) |
| [V2.1.0](V2.1.0/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, supplement to the calculations, manufacturing data, firmware, enclosure | infrared LEDs arranged in one row; infrared receiver moved; power LED can be switched off; 3.5 mm socket moved toward the board edge |
| [V2.2.0](V2.2.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure | version label changed; manufacturing data otherwise as V2.1.0 |
| [V2.3.0](V2.3.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure | USB-C port replaced by a longer type that reaches the enclosure wall |
| [V2.4.0](V2.4.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure | 3.5 mm socket replaced by another type |
| [V2.5.0](V2.5.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure | antenna connectors replaced by a longer type that can be fastened to the enclosure with a nut |
| [V2.6.0](V2.6.0/README.md) | 2026‑12‑06 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware, enclosure, assembly drawing | separate DMX ports for input and output with a THRU / TERM switch; buck converter for the 3.3 V supply, minimum supply 5 V; fuse and protection diode at the USB-C input; measurement of the 5 V supply; expansion header J4 with a new pin assignment, fuse and ESD protection; ESD protection at the 3.5 mm socket; changed GPIO assignment; see the page of the revision |
| [V2.7.0](V2.7.0/README.md) | 2026‑12‑13 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic; assembly drawing (coming soon) | larger copper-free zone below the antenna, also for a DevKitC with the wide module; smaller solder mask openings at the USB-C socket; larger pads at J1 and SW2; one ground track of the DMX part wider |
| [V2.8.0](V2.8.0/README.md) | 2026‑12‑17 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | no tracks on the top side below the radio modules, more ground vias at the modules, additional capacitor at a radio module, filter in the supply of the isolated DMX converter, land pattern of the 868 MHz module per data sheet, polarity marks of the infrared LEDs, new silkscreen |
| [V2.8.1](V2.8.1/README.md) | 2026‑12‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | current measurement of DMX OUT with switch-off on a short circuit, DMX ports marked ISO, protection diodes with a lower capacitance, X7R ceramic capacitors, silk screen no longer on pads |
| [V2.8.2](V2.8.2/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V2.8.1; longer slots for the metal tabs of the slide switch SW2; guide holes of the USB-C connector corrected |
| [V2.8.3](V2.8.3/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V2.8.2; infrared LEDs LED2 and LED3 changed, infrared duty cycle 33 %; print aligned |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

The revisions V1.x and V2.x are two development lines. V1.3.0 continues the line of V1.1.0. V2.0.0 is a reworked design that starts from V1.3.0. The newest revision of the line V1 is [V1.4.0](V1.4.0/README.md).

## Known Issues

<a name="ir-fault-v2" id="ir-fault-v2"></a>

**Infrared transmitter: continuous current after a fault (V2.0.0 to V2.8.3)**

All values in this section are calculated, not measured.

- **What happens:** all infrared LEDs are switched by the transistor Q1. If Q1 fails with a short circuit between drain and source, the LEDs carry current continuously, about 0.6 A in total and about 3 W. The same happens when a switched contact of the 3.5 mm socket J7 is connected to ground. The time limit of the firmware has no effect in this case, and the fuse at the input (fitted from V2.6.0) does not react, because the current is below its limit. A control signal that stays on does not cause this fault: the capacitor C19 separates it from the gate.
- **Effect:** the resistors R6, R19 and R21 to R23 carry up to about 1.4 to 2.8 times their rated load and reach about 120 °C, up to about 160 °C in the unfavourable case (5.25 V, room temperature 35 °C). The infrared LEDs carry about 0.2 A continuously, twice their rated current, and reach about 115 °C to 135 °C, up to about 160 °C; their limit is 100 °C. The enclosure reaches about 85 °C at the screws next to the LEDs and at the LED openings, up to about 110 °C in the unfavourable case. This is above the softening temperature of ASA and ABS (about 100 °C, data sheet values). PETG (about 78 °C) and PLA soften earlier and are not suitable.
- **How to recognise it:** the infrared LEDs light continuously. The camera of many phones shows this as a weak light. The board has to be disconnected from the supply in this case.

What can be done on a board of these revisions:

- **Without the infrared transmitter:** R6, R19, R22 and R7 are not fitted, or are removed. Then no current can flow through the infrared LEDs and the socket J7. The infrared receiver and all other functions are not affected.
- **With a reduced range:** R6 is fitted with 39 Ω and R19, R21, R22 and R23 with 27 Ω (size 1206, 0.5 W), and R7 with 150 Ω (size 0603, 0.25 W). In case of the fault the current is then about 0.2 A, the LEDs carry less than 80 mA, and the resistors stay at or below about 105 °C. The range of the infrared transmitter falls to about 60 %.
- **A fuse cannot be added afterwards** without cutting tracks: the resistors are connected to the 5 V track at separate points.

<a name="ir-fault-v1" id="ir-fault-v1"></a>

**Infrared transmitter and socket J7: continuous current after a fault (V1.1.0 to V1.4.0)**

All values in this section are calculated, not measured.

- **What happens:** the transistor Q1 is controlled directly by the ESP32. If Q1 fails with a short circuit, or if its control signal stays on, the infrared LEDs carry current continuously, about 0.11 A, up to about 0.17 A. This is above their rated current of 0.1 A. R6 is loaded with 0.13 W to 0.28 W (rated 0.1 W) and reaches about 60 °C, up to about 90 °C.
- **With an infrared LED plugged into J7** the resistor R7 also carries current continuously. On V1.1.0 (22 Ω) it is loaded with 0.6 W to 0.7 W and reaches about 115 °C, up to about 150 °C. On V1.2.0 to V1.4.0 (56 Ω) it is loaded with 0.25 W to 0.29 W and reaches about 75 °C, up to about 105 °C.
- **With the contacts of J7 short-circuited** (cable or plug faulty) R7 reaches about 175 °C on V1.1.0, up to about 215 °C, at 1.1 W to 1.3 W, and about 100 °C on V1.2.0 to V1.4.0, up to about 125 °C.

What can be done:

- Nothing stays plugged into J7 permanently.
- If J7 is not used, R7 is not fitted or is removed.
- If an external infrared LED is used, R7 is replaced with 150 Ω (size 0603, 0.25 W). With this value R7 stays within its rating even in case of the fault; the external LED then has a shorter range.
- Without the infrared transmitter, R6 and R7 are not fitted or are removed.

<a name="v11" id="v11"></a><a name="v110" id="v110"></a>

<details>
<summary><b>V1.1.0 (4)</b></summary>

- **R7 at the socket for an external infrared transmitter (V1.1.0 to V1.3.0)** is loaded beyond its rating of 0.1 W when the board transmits with an external transmitter at this socket and a duty cycle of 50 %: about 0.30 W on V1.1.0 (22 Ω) and about 0.12 W on V1.2.0 and V1.3.0 (56 Ω). On V1.1.0 the socket is therefore used only for short transmissions, or R7 is replaced with a resistor of 56 Ω, size 0603, rated 0.25 W. On V1.2.0 and V1.3.0 a duty cycle of 25 % is sufficient (about 0.06 W). Corrected from V2.0.0 (56 Ω, 0.25 W).
- **DMX transceiver ISO3082:** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s. In all tests so far, with short cables, it sent and received without errors. From V2.0.0 the design uses the ISO3088.
- **U2 (LM66100) does not block reverse current.** U2 connects the 3.3 V supply of the board to the 3.3 V pin of the DevKit. The enable pin of U2 is connected to ground. According to the datasheet, the part blocks reverse current only if this pin is connected to its output. Corrected from V2.0.0.
- **The power LED** is bright and cannot be switched off. From V2.1.0 it can be switched off.

</details>

<a name="what-has-been-tested-on-v11" id="what-has-been-tested-on-v11"></a>

## What has been tested on V1.1.0

- The revision has been operated with ESPHome. Radio, infrared and the DMX output have been used in this operation.
- Sending and receiving DMX512 between two boards has been tested. The test report is in the repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- No schematic export of revision V1.1.0 is available. The schematic PDFs of V1.1.0 are derived from those of V1.2.0. Only the value of R7 and the version label were changed. The other changes of V1.2.0 affect only the PCB layout.
- `V1.1.0/manufacturing/` contains two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro. They list all 67 parts, including the 16 through-hole parts, with the manufacturer part numbers. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their CPL lists only the 51 SMD parts for machine assembly. An order requires the Gerber archive, one BOM and one CPL.
- From V2.6.0 the folder `manufacturing/` contains two subfolders with the same file names: `JLCPCB/` with the files for the upload at JLCPCB, and `Other/` with the same board data for other manufacturers. In addition, the folder contains an assembly drawing with all designators, because not every designator is printed on the board. The README in the folder `manufacturing/` explains the differences.
- The manufacturing data of the revisions with the status design are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The technical documentation in [`docs/`](../docs/) describes V1.2.0 and lists the differences from V1.1.0.
- Each revision has its own folder `enclosure/` with the print files and source files for the 3D-printed enclosure of this revision. The overview of all enclosures of the Dev is in the folder [`IR-RF-Controller/enclosure/`](../enclosure/README.md).
- The folder `firmware/` of each revision contains the ESPHome configuration and a ready-made firmware image for the first installation, with an OTA update file. Revisions with the same pin assignment use the same configuration: V1.1.0 to V2.0.0, V2.1.0 to V2.5.0 and V2.6.0 to V2.8.0; the file names carry the first revision of each group. V2.8.1, V2.8.2 and V2.8.3 have their own configuration with the current measurement of DMX OUT. The configurations of V1.1.0 to V2.5.0 are derived from that of V2.6.0. The firmware is built but has not yet been tested on real hardware. Soldering and commissioning guide: (coming soon)
- The schematic PDFs of V1.1.0 to V2.1.0 and the technical documentation in [`docs/`](../docs/) are in German. The schematic PDFs of V1.4.0 and V2.6.0 to V2.8.3 and the calculations of V2.0.0 and V2.1.0 are in English; the pages and the calculations contain the German text in a collapsible block.

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folders contain ESPHome configurations and my own ESPHome components; for these files the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev

Der IR-RF-Controller Dev steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine wird über USB-C mit 5 V versorgt. Ab der Fassung V2.6.0 hat die Platine getrennte DMX-Anschlüsse für Eingang und Ausgang.

> **⚠️ Warnung**
>
> **Eingestellt.** Die Dev wird nicht mehr weiterentwickelt und ist für Neubauten nicht empfohlen. Der Nachfolger mit aufgelötetem ESP32-S3-Modul, LAN und PoE ist der [Multi-Controller Pro](../../Multi-Controller/Pro/README.md#deutsch). Ein neuer, kleinerer IR-RF-Controller ohne DMX512 ist in Planung. Die Dateien der Fassungen V1.1.0 bis V2.8.3 bleiben online.
>
> **Prototyp, Work in Progress.** Nur die Fassung V1.1.0 ist in Hardware geprüft (teilweise). Die V1.1.0 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen haben den Status Entwurf. Die fertigen Firmware-Images sind gebaut, aber noch nicht auf echter Hardware getestet.

## Letzte Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.3/README.md#deutsch">V2.8.3</a></td><td align="center">27.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.8.3/schematic/">Schaltplan</a> · <a href="V2.8.3/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.8.3/firmware/README.md#deutsch">Firmware</a> · <a href="V2.8.3/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/IR-RF-Controller-Dev_V2.8.3_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.3" width="640">

<img src="../images/IR-RF-Controller-Dev_V1.1.0_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1.0" width="480">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.8.3 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Foto der Fassung V1.1.0 mit dem ESP32 DevKit und den Antennen. Bilder der übrigen Fassungen stehen auf den Seiten dieser Fassungen.*

</details>

## Funktionen

| Funktion | V1.1.0 bis V2.5.0 | V2.6.0 bis V2.8.3 |
|---|:---:|:---:|
| Vorschau <sub><sup>*1</sup></sub> | <img src="../images/IR-RF-Controller-Dev_V2.5.0_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.5.0"> | <img src="../images/IR-RF-Controller-Dev_V2.8.3_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.3"> |
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32 DevKitC (38 Pin), gesteckt |
| 3,3-V-Versorgung der Platine | Linearregler | Schaltregler |
| WLAN (2,4 GHz) | ✅ | ✅ |
| Bluetooth <sub><sup>*2</sup></sub> | ✅ | ✅ |
| Funk 433 MHz <sub><sup>*3</sup></sub> | ✅ | ✅ |
| Funk 868 MHz <sub><sup>*3</sup></sub> | ✅ | ✅ |
| DMX512, galvanisch getrennt <sub><sup>*4</sup></sub> | ✅ | ✅ |
| Infrarot-Sender <sub><sup>*5</sup></sub> | ✅ | ✅ |
| 3,5-mm-Buchse für einen externen Infrarot-Sender <sub><sup>*6</sup></sub> | ✅ | ✅ |
| Infrarot-Empfänger <sub><sup>*7</sup></sub> | ✅ | ✅ |
| Relaisausgang <sub><sup>*8</sup></sub> | ✅ | ✅ |
| Taster | ✅ | ✅ |
| Erweiterungsanschluss (3,3 V) <sub><sup>*9</sup></sub> | ✅ | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*10</sup></sub> | ✅ | ✅ |
| Firmware-Updates über USB <sub><sup>*11</sup></sub> | ✅ | ✅ |
| Schalter für DMX: Durchschleifen (THRU) oder Abschluss (TERM) | ❌ | ✅ |
| Kurzschluss-Erkennung an DMX OUT <sub><sup>*12</sup></sub> | ❌ | ✅ |
| Messung der 5-V-Versorgung <sub><sup>*13</sup></sub> | ❌ | ✅ |

Nicht vorhanden: LAN · Power over Ethernet · Thread · Ausgänge für adressierbare LED-Streifen · Messung von Strom und Leistung · Temperatursensor · Lüfteranschluss · Mikrofonanschluss · Anschluss für Bewegungsmelder · Stromversorgung 12–24 V.

<details>
<summary><b>Anmerkungen *1 bis *13</b></summary>

<sub>*1 3D-Ansicht der neuesten Fassung jeder Spalte: V2.5.0 und V2.8.3 (Entwurf). Die anderen Fassungen einer Spalte können abweichen; ihre Bilder stehen auf den Seiten dieser Fassungen.</sub><br>
<sub>*2 Bluetooth des ESP32-Moduls; ESPHome kann es als Bluetooth-Proxy für Home Assistant nutzen.</sub><br>
<sub>*3 Ein Funkmodul CC1101 je Frequenz, jedes mit eigenem Antennenanschluss.</sub><br>
<sub>*4 XLR-Anschlüsse, galvanisch vom Rest der Platine getrennt. V1.1.0 bis V2.5.0: ein Baustein für Eingang und Ausgang, die Platine sendet oder empfängt. Ab V2.6.0: getrennte Anschlüsse DMX IN und DMX OUT mit je einem eigenen Baustein. Ab V2.8.0: Die getrennte DMX-Versorgung hat ein Filter (Spule vor dem Gleichspannungswandler, Kondensator über die Trennstelle).</sub><br>
<sub>*5 Infrarot-LEDs auf der Platine; ab V2.6.0 vier LEDs.</sub><br>
<sub>*6 V2.6.0 bis V2.8.3: Ab V2.6.0 ist die Buchse gegen elektrostatische Entladung (ESD) geschützt.</sub><br>
<sub>*7 Zum Anlernen der Codes von Fernbedienungen.</sub><br>
<sub>*8 Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme, nur für Kleinspannung. V1.1.0 bis V2.5.0: bis 24 V. Ab V2.6.0 Aufdruck auf der Platine: max. 30 V DC / 2 A.</sub><br>
<sub>*9 Stiftleiste J4 für Zubehör mit 3,3 V. V1.1.0 bis V2.5.0: drei GPIOs und 3,3 V. V2.6.0 bis V2.8.3: 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), ein Ausgang (TX), ein Eingang (EXT), ESD-Schutz.</sub><br>
<sub>*10 V1.1.0 bis V2.8.3: nur Versorgung, keine Daten. V2.6.0 bis V2.8.3: rückstellende Sicherung (Haltestrom 2 A) und eine Schutzdiode gegen Spannungsspitzen; eine Versorgung von mindestens 5 V ist erforderlich.</sub><br>
<sub>*11 V1.1.0 bis V2.8.3: über den USB-Anschluss des gesteckten DevKits.</sub><br>
<sub>*12 Die Platine misst den Strom der getrennten Versorgung von DMX OUT. Bei einem Kurzschluss oder Verdrahtungsfehler schaltet die Firmware den Sender ab und versucht es nach 30 Sekunden erneut. Erst ab der V2.8.1, nicht bei der V2.6.0 bis V2.8.0; Auslegungswerte, nicht gemessen.</sub><br>
<sub>*13 GPIO36 misst die 5-V-Versorgung über einen Spannungsteiler; der Jumper JP1 wählt zwischen dieser Messung und einem Eingang am Erweiterungsanschluss.</sub>

</details>

Größe der Platine: 94 × 94 mm (alle Fassungen).

Die Werte für V2.6.0 bis V2.8.3 sind Entwurfswerte. Anschlüsse, Pin-Belegung und Hinweise stehen auf der Seite [V2.6.0](V2.6.0/README.md#deutsch); die V2.7.0 hat dieselbe Schaltung wie die V2.6.0, die V2.8.0 hat zusätzlich das Filter in der getrennten DMX-Versorgung, die V2.8.1 die Strommessung an DMX OUT.

## Fassungen

Die Fassung V2.8.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.8 bezeichnet; das gilt entsprechend für die Fassungen V1.1.0 bis V1.4.0 und V2.0.0 bis V2.7.0.

| Fassung | Datum | &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [**V1.1.0**](V1.1.0/README.md#deutsch) | 02.11.2026 | <img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware, Gehäuse | erste Fassung; siehe „Bekannte Fehler“ |
| [V1.2.0](V1.2.0/README.md#deutsch) | 08.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware, Gehäuse | R7 auf 56 Ω geändert; Antennenleitungen überarbeitet; Aufdruck ergänzt |
| [V1.3.0](V1.3.0/README.md#deutsch) | 18.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse | größere Beschriftung auf der Platine; Pin-Namen des ESP32-Moduls auf der Platine aufgedruckt |
| [V1.4.0](V1.4.0/README.md#deutsch) | 13.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan; Bestückungsplan (folgt) | Aufdruck auf der Platine englisch; größere kupferfreie Zone unter der Antenne, auch für ein DevKitC mit dem breiten Modul; kleinere Lötstopplack-Öffnungen an der USB-C-Buchse; größere Pads an der 3,5-mm-Buchse J7 |
| [V2.0.0](V2.0.0/README.md#deutsch) | 20.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Berechnungen, Fertigungsdaten, Firmware, Gehäuse | Schaltung des Infrarot-Senders neu ausgelegt; DMX-Baustein auf ISO3088 geändert; Umschaltung der Versorgung korrigiert; Mindestlast für den isolierten DC/DC-Wandler ergänzt; Betriebs-LED gedimmt (R3 22 kΩ) |
| [V2.1.0](V2.1.0/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Ergänzung zu den Berechnungen, Fertigungsdaten, Firmware, Gehäuse | Infrarot-LEDs in einer Reihe angeordnet; Infrarot-Empfänger versetzt; Betriebs-LED abschaltbar; 3,5-mm-Buchse zum Platinenrand hin versetzt |
| [V2.2.0](V2.2.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse | Versionsaufdruck geändert; Fertigungsdaten sonst wie V2.1.0 |
| [V2.3.0](V2.3.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse | USB-C-Anschluss durch einen längeren Typ ersetzt, der bis zur Gehäusewand reicht |
| [V2.4.0](V2.4.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse | 3,5-mm-Buchse durch einen anderen Typ ersetzt |
| [V2.5.0](V2.5.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse | Antennenanschlüsse durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt |
| [V2.6.0](V2.6.0/README.md#deutsch) | 06.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | getrennte DMX-Anschlüsse für Eingang und Ausgang mit Schalter THRU / TERM; Abwärtswandler für die 3,3-V-Versorgung, Mindestversorgung 5 V; Sicherung und Schutzdiode am USB-C-Eingang; Messung der 5-V-Versorgung; Erweiterungsanschluss J4 neu belegt, mit Sicherung und ESD-Schutz; ESD-Schutz an der 3,5-mm-Buchse; geänderte GPIO-Belegung; siehe Seite der Fassung |
| [V2.7.0](V2.7.0/README.md#deutsch) | 13.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan; Bestückungsplan (folgt) | größere kupferfreie Zone unter der Antenne, auch für ein DevKitC mit dem breiten Modul; kleinere Lötstopplack-Öffnungen an der USB-C-Buchse; größere Pads an J1 und SW2; eine Masseleitung des DMX-Teils breiter |
| [V2.8.0](V2.8.0/README.md#deutsch) | 17.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | keine Leitungen auf der Oberseite unter den Funkmodulen, mehr Masse-Vias an den Modulen, zusätzlicher Kondensator an einem Funkmodul, Filter in der Versorgung des getrennten DMX-Wandlers, Lötpads des 868-MHz-Moduls nach Datenblatt, Polungsmarken der Infrarot-LEDs, neue Beschriftung |
| [V2.8.1](V2.8.1/README.md#deutsch) | 21.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | Strommessung an DMX OUT mit Abschaltung bei Kurzschluss, DMX-Anschlüsse mit ISO beschriftet, Schutzdioden mit kleinerer Kapazität, Keramikkondensatoren X7R, Beschriftung nicht mehr auf Lötflächen |
| [V2.8.2](V2.8.2/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V2.8.1; längere Schlitze für die Metalllaschen des Schiebeschalters SW2; Führungslöcher der USB-C-Buchse berichtigt |
| [V2.8.3](V2.8.3/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V2.8.2; Infrarot-LEDs LED2 und LED3 geändert, Tastgrad des Infrarotträgers 33 %; Aufdruck ausgerichtet |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Fassungen V1.x und V2.x sind zwei Entwicklungslinien. Die V1.3.0 führt die Linie der V1.1.0 fort. Die V2.0.0 ist ein überarbeiteter Entwurf, der von der V1.3.0 ausgeht. Die neueste Fassung der Linie V1 ist die [V1.4.0](V1.4.0/README.md#deutsch).

## Bekannte Fehler

<a name="ir-fault-v2-de" id="ir-fault-v2-de"></a>

**Infrarot-Sender: Dauerstrom nach einem Fehler (V2.0.0 bis V2.8.3)**

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Alle Infrarot-LEDs werden vom Transistor Q1 geschaltet. Fällt Q1 mit einem Kurzschluss zwischen Drain und Source aus, führen die LEDs dauernd Strom, zusammen etwa 0,6 A bei etwa 3 W. Dasselbe geschieht, wenn ein geschalteter Kontakt der 3,5-mm-Buchse J7 mit Masse verbunden wird. Die Zeitbegrenzung der Firmware wirkt dann nicht, und die Sicherung am Eingang (vorhanden ab V2.6.0) reagiert nicht, weil der Strom unter ihrem Grenzwert liegt. Ein dauernd eingeschaltetes Steuersignal löst diesen Fehler nicht aus: Der Kondensator C19 trennt es vom Gate.
- **Auswirkung:** Die Widerstände R6, R19 und R21 bis R23 werden mit etwa dem 1,4- bis 2,8-Fachen ihrer Nennlast belastet und erreichen etwa 120 °C, im ungünstigen Fall (5,25 V, Raumtemperatur 35 °C) bis etwa 160 °C. Die Infrarot-LEDs führen dauernd etwa 0,2 A, das Doppelte ihres Nennstroms, und erreichen etwa 115 °C bis 135 °C, im ungünstigen Fall etwa 160 °C; ihr Grenzwert ist 100 °C. Das Gehäuse erreicht an den Schrauben neben den LEDs und an den LED-Öffnungen etwa 85 °C, im ungünstigen Fall etwa 110 °C. Das liegt über der Erweichungstemperatur von ASA und ABS (etwa 100 °C, Datenblattwerte). PETG (etwa 78 °C) und PLA erweichen früher und sind nicht geeignet.
- **Erkennen:** Die Infrarot-LEDs leuchten dauernd. Die Kamera vieler Telefone zeigt das als schwaches Licht. Die Platine ist dann von der Versorgung zu trennen.

Was an einer Platine dieser Fassungen getan werden kann:

- **Ohne Infrarot-Sender:** R6, R19, R22 und R7 werden nicht bestückt oder wieder entfernt. Dann kann durch die Infrarot-LEDs und die Buchse J7 kein Strom fließen. Der Infrarot-Empfänger und alle anderen Funktionen sind nicht betroffen.
- **Mit kleinerer Reichweite:** R6 wird mit 39 Ω bestückt, R19, R21, R22 und R23 mit 27 Ω (Größe 1206, 0,5 W) und R7 mit 150 Ω (Größe 0603, 0,25 W). Im Fehlerfall fließen dann etwa 0,2 A, die LEDs führen weniger als 80 mA, und die Widerstände bleiben bei höchstens etwa 105 °C. Die Reichweite des Infrarot-Senders sinkt auf etwa 60 %.
- **Eine Sicherung lässt sich nicht nachrüsten**, ohne Leiterbahnen zu trennen: Die Widerstände sind an getrennten Stellen mit der 5-V-Leitung verbunden.

<a name="ir-fault-v1-de" id="ir-fault-v1-de"></a>

**Infrarot-Sender und Buchse J7: Dauerstrom nach einem Fehler (V1.1.0 bis V1.4.0)**

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Der Transistor Q1 wird direkt vom ESP32 gesteuert. Fällt Q1 mit einem Kurzschluss aus oder bleibt sein Steuersignal eingeschaltet, führen die Infrarot-LEDs dauernd Strom, etwa 0,11 A, höchstens etwa 0,17 A. Das liegt über ihrem Nennstrom von 0,1 A. R6 wird mit 0,13 W bis 0,28 W belastet (Nennlast 0,1 W) und erreicht etwa 60 °C, höchstens etwa 90 °C.
- **Steckt eine Infrarot-LED in J7**, führt auch der Widerstand R7 dauernd Strom. Auf der V1.1.0 (22 Ω) wird er mit 0,6 W bis 0,7 W belastet und erreicht etwa 115 °C, höchstens etwa 150 °C. Auf der V1.2.0 bis V1.4.0 (56 Ω) wird er mit 0,25 W bis 0,29 W belastet und erreicht etwa 75 °C, höchstens etwa 105 °C.
- **Sind die Kontakte von J7 kurzgeschlossen** (Kabel oder Stecker defekt), erreicht R7 auf der V1.1.0 bei 1,1 W bis 1,3 W etwa 175 °C, höchstens etwa 215 °C, und auf der V1.2.0 bis V1.4.0 etwa 100 °C, höchstens etwa 125 °C.

Was getan werden kann:

- In J7 steckt nichts dauerhaft.
- Wird J7 nicht verwendet, wird R7 nicht bestückt oder wieder entfernt.
- Wird eine externe Infrarot-LED verwendet, wird R7 durch 150 Ω ersetzt (Größe 0603, 0,25 W). Mit diesem Wert bleibt R7 auch im Fehlerfall innerhalb seiner Nennlast; die externe LED hat dann eine kleinere Reichweite.
- Ohne Infrarot-Sender werden R6 und R7 nicht bestückt oder wieder entfernt.

<a name="v11-1" id="v11-1"></a><a name="v110-1" id="v110-1"></a>

<details>
<summary><b>V1.1.0 (4)</b></summary>

- **R7 an der Buchse für einen externen Infrarot-Sender (V1.1.0 bis V1.3.0)** wird über seine Belastbarkeit von 0,1 W hinaus belastet, wenn die Platine mit einem externen Sender an dieser Buchse und einem Tastverhältnis von 50 % sendet: etwa 0,30 W auf der V1.1.0 (22 Ω) und etwa 0,12 W auf der V1.2.0 und V1.3.0 (56 Ω). Auf der V1.1.0 wird die Buchse deshalb nur für kurze Sendungen verwendet, oder R7 wird durch einen Widerstand mit 56 Ω, Bauform 0603, 0,25 W ersetzt. Auf der V1.2.0 und V1.3.0 genügt ein Tastverhältnis von 25 % (etwa 0,06 W). Ab V2.0.0 korrigiert (56 Ω, 0,25 W).
- **DMX-Baustein ISO3082:** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s. In allen bisherigen Tests mit kurzen Leitungen hat er fehlerfrei gesendet und empfangen. Ab V2.0.0 verwendet der Entwurf den ISO3088.
- **U2 (LM66100) sperrt keinen Rückstrom.** U2 verbindet die 3,3-V-Versorgung der Platine mit dem 3,3-V-Pin des DevKits. Der Freigabe-Pin von U2 liegt an Masse. Laut Datenblatt sperrt das Bauteil Rückstrom nur, wenn dieser Pin mit seinem Ausgang verbunden ist. Ab V2.0.0 korrigiert.
- **Die Betriebs-LED** ist hell und lässt sich nicht abschalten. Ab V2.1.0 ist sie abschaltbar.

</details>

<a name="was-auf-der-v11-getestet-ist" id="was-auf-der-v11-getestet-ist"></a>

## Was auf der V1.1.0 getestet ist

- Die Fassung wurde mit ESPHome betrieben. Funk, Infrarot und der DMX-Ausgang wurden dabei verwendet.
- Das Senden und Empfangen von DMX512 zwischen zwei Platinen ist getestet. Der Testbericht steht im Repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Von der Fassung V1.1.0 liegt kein Schaltplan-Export vor. Die Schaltplan-PDFs der V1.1.0 sind aus denen der V1.2.0 abgeleitet. Geändert wurden nur der Wert von R7 und die Versionsangabe. Die übrigen Änderungen der V1.2.0 betreffen nur das Layout der Leiterplatte.
- Der Ordner `V1.1.0/manufacturing/` enthält BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro. Sie enthalten alle 67 Bauteile einschließlich der 16 bedrahteten Bauteile, mit den Teilenummern der Hersteller. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre CPL enthält nur die 51 SMD-Bauteile für die maschinelle Bestückung. Für eine Bestellung werden das Gerber-Archiv, eine BOM und eine CPL benötigt.
- Ab der V2.6.0 enthält der Ordner `manufacturing/` zwei Unterordner mit gleichen Dateinamen: `JLCPCB/` mit den Dateien für das Hochladen bei JLCPCB und `Other/` mit denselben Platinendaten für andere Hersteller. Dazu enthält der Ordner einen Bestückungsplan mit allen Bezeichnern, weil nicht alle Bezeichner auf der Platine gedruckt sind. Die README im Ordner `manufacturing/` erklärt die Unterschiede.
- Die Fertigungsdaten der Fassungen mit dem Status Entwurf sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die technische Dokumentation im Ordner [`docs/`](../docs/) beschreibt die V1.2.0 und nennt die Unterschiede zur V1.1.0.
- Jede Fassung hat einen eigenen Ordner `enclosure/` mit den Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung. Die Übersicht über alle Gehäuse der Dev steht im Ordner [`IR-RF-Controller/enclosure/`](../enclosure/README.md#deutsch).
- Der Ordner `firmware/` jeder Fassung enthält die ESPHome-Konfiguration und ein fertiges Firmware-Image für die erste Installation, dazu eine Datei für OTA-Updates. Fassungen mit gleicher Pin-Belegung verwenden dieselbe Konfiguration: V1.1.0 bis V2.0.0, V2.1.0 bis V2.5.0 und V2.6.0 bis V2.8.0; die Dateinamen tragen die erste Fassung der jeweiligen Gruppe. Die V2.8.1, die V2.8.2 und die V2.8.3 haben eine eigene Konfiguration mit der Strommessung an DMX OUT. Die Konfigurationen der V1.1.0 bis V2.5.0 sind von der Konfiguration der V2.6.0 abgeleitet. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. Löt- und Inbetriebnahme-Anleitung: (folgt)
- Die Schaltplan-PDF der V1.1.0 bis V2.1.0 und die technische Dokumentation in [`docs/`](../docs/) sind deutsch. Die Schaltplan-PDF der V1.4.0 und V2.6.0 bis V2.8.3 und die Berechnungen der V2.0.0 und V2.1.0 sind englisch; die Seiten und die Berechnungen enthalten den deutschen Text in einem Block zum Aufklappen.

</details>

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../../README.md#deutsch)). Die Ordner `firmware` enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten; für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).

</details>
