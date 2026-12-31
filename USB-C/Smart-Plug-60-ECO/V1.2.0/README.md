<img src="../../../images/banner/usb-c-smart-plug-60-eco.jpg" width="100%" alt="USB-C Smart Plug 60 ECO V1.2.0">

<a name="usb-c-smart-plug-60-eco-v12" id="usb-c-smart-plug-60-eco-v12"></a>

# USB-C Smart Plug 60 ECO V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.2.0 is the third revision of the [USB-C Smart Plug 60 ECO](../README.md). The USB-C Smart Plug 60 ECO is the lower-priced variant of the [Smart Plug 60](../../Smart-Plug-60/README.md) for charging and USB 2.0. It is plugged in between a USB-C power supply and a device, switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 20 V and 3 A (60 W).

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

<img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d.png" alt="3D view of the USB-C Smart Plug 60 ECO V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d_top.png" width="100%" alt="Top side of the USB-C Smart Plug 60 ECO V1.2.0, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d_bottom.png" width="100%" alt="Bottom side of the USB-C Smart Plug 60 ECO V1.2.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_top.png" width="100%" alt="Top side of the bare board USB-C Smart Plug 60 ECO V1.2.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_bottom.png" width="100%" alt="Bottom side of the bare board USB-C Smart Plug 60 ECO V1.2.0, seen from below, rendered from the Gerber files"></td>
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

V1.2.0 is the third revision of the [USB-C Smart Plug 60 ECO](../README.md). The USB-C Smart Plug 60 ECO is the lower-priced variant of the [Smart Plug 60](../../Smart-Plug-60/README.md) for charging and USB 2.0. It is plugged in between a USB-C power supply and a device, switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 20 V and 3 A (60 W). USB 2.0 is passed through; USB 3 and video are not supported.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision. No parts are shown.*

</details>

**Former name:** until 2026-12-30 this board was called USB-C Guard 60 ECO. The board itself still carries the print `USB-C GUARD 60 ECO V1.2`, and the manufacturing data and the schematic of this revision are unchanged and keep the former name.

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
| Firmware built <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The circuit and the pin assignment of the semiconductors and connectors are checked against the datasheets. No datasheet was available for the ESP module, the transistor Q4 and the LED. The datasheet of the plug J2 states no operating voltage.</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness and 1 oz copper. This board is 1.0 mm thick with 1 oz outside; the limits were checked in the Gerber files, and none of them depends on the thickness. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. The reported gaps below 0.09 mm are between copper of the same net. To be selected for the order: 1.0 mm thickness, see the [manufacturing page](manufacturing/README.md).</sub><br>
<sub>*3 Calculated, not measured: 2.5 A continuous at up to 25 °C ambient temperature, lying free. In the closed enclosure 2.5 A are not assured; the temperature shutdown of the firmware protects the board there.</sub><br>
<sub>*4 Checked with the 3D model: no contact between the enclosure and the parts. The part bodies are taken from the design data, not from the 3D export of the finished board.</sub><br>
<sub>*5 Compiled and simulated on a computer, not checked on hardware.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Voltage | up to 20 V (PPS up to 21 V), negotiated by the power supply and the device |
| Largest current | 3 A (design value, not measured) |
| Continuous current | 2.5 A, calculated, not measured; the conditions are in the section "Current and temperature" |
| USB data | 480 Mbit/s (USB 2.0), not measured; D+/D− are passed through |
| Additional voltage drop | about 0.18 V at 3 A (calculated) |
| Switch | two MOSFETs XRS80N06LD (60 V) in series with opposite directions, isolated gate driver GAQV1123S |
| Measurement | INA237 with a measuring resistor of 5 mΩ; voltage on both sides |
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered |
| Supply of the electronics | from the side that carries voltage; converter LMR51610X for 3.3 V |
| Own consumption | about 0.11 W with the output off, about 0.19 W with the output on and no load; at 20 V input, calculated with an assumed average current of the Wi-Fi connection, not measured |
| PCB | 74 × 18 mm, 1.0 mm thick, 2 copper layers, all parts on the top side; the antenna of the ESP module extends beyond the long edge |
| Number of parts | 87 surface-mounted parts and 9 bare copper pads (6 for programming, 3 for measuring) |
| Enclosure | 78.9 × 29.5 × 7.8 mm without the plug |

## Current and temperature

Continuous current: 2.5 A at an ambient temperature of up to 25 °C, lying free with common cables and with Wi-Fi connected or switched off. 3 A are possible for a limited time. In the closed enclosure 2.5 A are not assured. There, at a higher ambient temperature or while the board searches for a lost Wi-Fi network, the continuous current is lower, and the temperature shutdown acts earlier. **These values are calculated with a simplified model, not measured.**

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
| Short circuit that already exists when switching on | limited: the output switches on only at 5 V, and the current is checked quickly |
| Short circuit at a source without current limit | **no**: the switch can be damaged. There is no fuse |
| Voltage spikes and electrostatic discharge | **no**: the Smart Plug switches off, it does not limit spikes |
| Faults on the data, CC and SBU lines, for example from moisture in the connector | **no**: these lines are passed through and stay connected while the output is off |
| Negotiation of a voltage above 20 V (EPR) | **no**: the Smart Plug cannot prevent it, it only switches off |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C receptacle GCT USB4105-GF-A-120 | side A, input or output |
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
| Overvoltage, second stage | 22.35 to 25.98 V (calculated, including tolerances): LM2903 with the voltage reference CJ431, one comparator for each side, independent of the firmware |
| Overheating | shutdown by the firmware before 70 °C at a connector |
| Restart of the firmware | the output is off |
| Crash of the firmware | the restarted program switches the output off at its very beginning, after about half a second (estimate); until then the hardware limits apply |
| Firmware stands still while the output is on | a watchdog in the ESP32 with its own clock resets it after about 3 s, the output goes off; until then the hardware limits for current and voltage apply |

The Smart Plug does not limit the current; it switches off. The power supply has to limit its current itself, as USB Power Delivery supplies do. With large capacitors in the power supply or without its current limit, a short circuit can damage the switch, which may then no longer disconnect; the limits are given in the notes on operation. The shutdown disconnects the device from the power supply. It does not limit voltage spikes. After a stored fault the output stays off until it is switched on again in Home Assistant or the connection is unplugged and plugged in again.

</details>

<a name="notes-on-operation" id="notes-on-operation"></a>

<details>
<summary><b>Notes on operation</b></summary>

- **Switching on:** The firmware is designed to switch on only while the input carries 5 V. If a higher voltage is already negotiated, for example after switching off in Home Assistant, switching on stays locked until the cable is unplugged and plugged in again. The power supply then starts at 5 V, the Smart Plug switches on, and the devices negotiate the higher voltage again. Sources with a fixed voltage above 5 V and without USB Power Delivery cannot be switched on.
- **Short circuit before switching on:** the output switches on only at 5 V, and the measuring device checks the current quickly for the first 0.5 s. A short circuit that already exists therefore meets the lowest voltage of the power supply.
- **Short circuit while the output is on:** the capacitors at the output of the power supply discharge through the switching transistor before the Smart Plug can switch off. At 20 V the transistor stays within its limits up to the following capacitance at the output of the power supply. These values apply to firmware 1.1.2 and to earlier versions: at least 10,000 µF in normal operation, about 1000 µF in the least favourable case. Normal operation means a start at 60 °C and 0.12 Ω for cable, connectors and power supply together; the least favourable case means 90 °C and 0.05 Ω. With larger capacitors the transistor can be destroyed and conduct permanently; the Smart Plug then no longer switches off. For comparison: a 65 W reference design for USB-C power supplies by Texas Instruments (UCC28782EVM-030) has about 820 µF at its output. All limits are calculated, not measured.
- **Not intended for EPR:** the devices negotiate the voltage directly, and the Smart Plug cannot prevent a voltage above 20 V (or 21 V with PPS). If the devices negotiate such a voltage, the Smart Plug switches off.
- **Largest current:** the board is intended for power supplies and devices that agree on at most 3 A. With a cable rated for 5 A and a power supply above 60 W a device can draw more than 3 A; the Smart Plug then switches off.
- **Adapter from receptacle to plug:** the USB Type-C specification does not define this kind of adapter. The Smart Plug adds a voltage drop to that of the cable, about 0.18 V at 3 A (calculated). Short cables are recommended for high currents.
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

- The two ground pads next to the guide holes of the USB-C connector J1 are 0.03 mm shorter. The distance between hole and copper is 0.205 mm instead of 0.175 mm; JLCPCB requires 0.20 mm.
- A printed mark or line of a neighbouring part no longer lies on a solder pad (one place). <sub><sup>*1</sup></sub>
- The new revision number is printed on the board.
- Enclosure: the opening encloses the receptacle J1 all round with a clearance of 0.2 mm. Base and lid are new.
- Firmware 1.1.0: after the third switch-off because of a warm connector the output stays off until it is switched on again in Home Assistant or the Smart Plug is unplugged and plugged in again.
- Firmware 1.1.2: other measuring times of the measuring device INA237. A short circuit during operation is switched off only after most of the charge of the capacitors in the power supply has flowed off. The limits at 20 V given in the notes on operation stay the same. With larger capacitors the voltage at the input rises less (4700 µF, least favourable case: 24 V instead of 63 V). Calculated, not measured.

The circuit, the parts, the part positions and the dimensions are the same as in V1.1.0. The [changes of V1.1.0](../V1.1.0/README.md#changes-compared-with-v100) compared with V1.0.0 apply: solder paste on the shell tabs of J1 and a watchdog in the firmware.

<details>
<summary><b>Notes *1</b></summary>

<sub>*1 In V1.1.0, the print covers less than 0.05 mm² of the pad.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([PDF](schematic/USB-C-Guard-60-ECO_V1.2.0_schematic_sheets_A4.pdf)) and the overview in A3 with all parts arranged as on the board ([PDF](schematic/USB-C-Guard-60-ECO_V1.2.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [PDF](manufacturing/Assembly_USB-C-Guard-60-ECO_V1.2.0_top.pdf) |
| [`enclosure/`](enclosure/README.md) | Print files and source files of the 3D-printed enclosure |
| [`firmware/`](firmware/README.md) | ESPHome configuration, own component and ready-made firmware images |

<a href="enclosure/README.md"><img src="enclosure/USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled.png" alt="3D view of the USB-C Smart Plug 60 ECO V1.2.0 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="usb-c-smart-plug-60-eco-v12-1" id="usb-c-smart-plug-60-eco-v12-1"></a>

# USB-C Smart Plug 60 ECO V1.2.0

Die V1.2.0 ist die dritte Fassung des [USB-C Smart Plug 60 ECO](../README.md#deutsch). Der USB-C Smart Plug 60 ECO ist die günstigere Variante des [Smart Plug 60](../../Smart-Plug-60/README.md#deutsch) zum Laden und für USB 2.0. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt, schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt.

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

<img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d.png" alt="3D-Ansicht des USB-C Smart Plug 60 ECO V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d_top.png" width="100%" alt="Oberseite des USB-C Smart Plug 60 ECO V1.2.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d_bottom.png" width="100%" alt="Unterseite des USB-C Smart Plug 60 ECO V1.2.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_top.png" width="100%" alt="Oberseite der unbestückten Platine USB-C Smart Plug 60 ECO V1.2.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-60-ECO_V1.2.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine USB-C Smart Plug 60 ECO V1.2.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Die V1.2.0 ist die dritte Fassung des [USB-C Smart Plug 60 ECO](../README.md#deutsch). Der USB-C Smart Plug 60 ECO ist die günstigere Variante des [Smart Plug 60](../../Smart-Plug-60/README.md#deutsch) zum Laden und für USB 2.0. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt, schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt. USB 2.0 wird durchgeleitet; USB 3 und Bildübertragung werden nicht unterstützt.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung. Bauteile sind nicht dargestellt.*

</details>

**Früherer Name:** Bis zum 30.12.2026 hieß diese Platine USB-C Guard 60 ECO. Auf der Platine selbst steht weiterhin `USB-C GUARD 60 ECO V1.2`; Fertigungsdaten und Schaltplan dieser Fassung sind unverändert und behalten den früheren Namen.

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
| Firmware erstellt <sub><sup>*5</sup></sub> | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Schaltung und Pinbelegung der Halbleiter und Steckverbinder sind gegen die Datenblätter geprüft. Für das ESP-Modul, den Transistor Q4 und die LED lag kein Datenblatt vor. Das Datenblatt des Steckers J2 nennt keine Betriebsspannung.</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke und 1 oz Kupfer. Diese Platine ist 1,0 mm dick mit 1 oz außen; die Grenzwerte sind an den Gerber-Dateien geprüft, keiner davon hängt von der Dicke ab. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Für die Bestellung zu wählen: 1,0 mm Dicke, siehe [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 2,5 A dauernd bis 25 °C Umgebungstemperatur, frei liegend. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert; dort schützt die Temperaturabschaltung der Firmware.</sub><br>
<sub>*4 Am 3D-Modell geprüft: keine Berührung zwischen Gehäuse und Bauteilen. Die Bauteilkörper stammen aus den Entwurfsdaten, nicht aus dem 3D-Export der fertigen Platine.</sub><br>
<sub>*5 Übersetzt und am Rechner simuliert, nicht auf Hardware geprüft.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| Spannung | bis 20 V (PPS bis 21 V), ausgehandelt von Netzteil und Gerät |
| Größter Strom | 3 A (Entwurfswert, nicht gemessen) |
| Dauerstrom | 2,5 A, gerechnet, nicht gemessen; die Bedingungen stehen im Abschnitt „Strom und Temperatur“ |
| USB-Daten | 480 Mbit/s (USB 2.0), nicht gemessen; D+/D− werden durchgeleitet |
| Zusätzlicher Spannungsabfall | etwa 0,18 V bei 3 A (gerechnet) |
| Schalter | zwei gegensinnig in Reihe geschaltete MOSFETs XRS80N06LD (60 V), getrennter Gate-Treiber GAQV1123S |
| Messung | INA237 mit einem Messwiderstand von 5 mΩ; Spannung auf beiden Seiten |
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet |
| Versorgung der Elektronik | aus der Seite, die Spannung führt; Wandler LMR51610X für 3,3 V |
| Eigenverbrauch | etwa 0,11 W bei ausgeschaltetem Ausgang, etwa 0,19 W bei eingeschaltetem Ausgang ohne Last; bei 20 V am Eingang, berechnet mit einem angenommenen mittleren Strom der WLAN-Verbindung, nicht gemessen |
| Leiterplatte | 74 × 18 mm, 1,0 mm dick, 2 Kupferlagen, alle Bauteile auf der Oberseite; die Antenne des ESP-Moduls steht über die Längskante hinaus |
| Anzahl der Bauteile | 87 oberflächenmontierte Bauteile und 9 blanke Kupferflächen (6 zum Programmieren, 3 zum Messen) |
| Gehäuse | 78,9 × 29,5 × 7,8 mm ohne den Stecker |

## Strom und Temperatur

Dauerstrom: 2,5 A bei einer Umgebungstemperatur bis 25 °C, frei liegend mit üblichen Kabeln und mit verbundenem oder abgeschaltetem WLAN. 3 A sind zeitweise möglich. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert. Dort, bei höherer Umgebungstemperatur oder während die Platine ein verlorenes WLAN sucht, ist der Dauerstrom niedriger, und die Temperaturabschaltung greift früher. **Diese Werte sind mit einem vereinfachten Modell gerechnet, nicht gemessen.**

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
| Kurzschluss, der beim Einschalten schon besteht | eingeschränkt: Der Ausgang schaltet nur bei 5 V ein, und der Strom wird schnell geprüft |
| Kurzschluss an einer Quelle ohne Strombegrenzung | **nein**: Der Schalter kann beschädigt werden. Eine Sicherung ist nicht vorhanden |
| Spannungsspitzen und elektrostatische Entladung | **nein**: Der Smart Plug schaltet ab, er begrenzt keine Spitzen |
| Fehler auf den Daten-, CC- und SBU-Leitungen, zum Beispiel durch Feuchte im Stecker | **nein**: Diese Leitungen sind durchgeleitet und bleiben auch bei ausgeschaltetem Ausgang verbunden |
| Aushandeln einer Spannung über 20 V (EPR) | **nein**: Der Smart Plug kann es nicht verhindern, er schaltet nur ab |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C-Buchse GCT USB4105-GF-A-120 | Seite A, Ein- oder Ausgang |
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
| Überspannung, zweite Stufe | 22,35 bis 25,98 V (gerechnet, mit Toleranzen): LM2903 mit der Spannungsreferenz CJ431, ein Komparator je Seite, unabhängig von der Firmware |
| Übertemperatur | Abschaltung durch die Firmware vor 70 °C an einem Steckverbinder |
| Neustart der Firmware | der Ausgang ist aus |
| Absturz der Firmware | das neu gestartete Programm schaltet den Ausgang ganz am Anfang aus, nach etwa einer halben Sekunde (geschätzt); bis dahin gelten die Grenzen der Hardware |
| Stillstand der Firmware bei eingeschaltetem Ausgang | ein Watchdog im ESP32 mit eigenem Takt setzt ihn nach etwa 3 s zurück, der Ausgang geht aus; bis dahin gelten die Hardwaregrenzen für Strom und Spannung |

Der Smart Plug begrenzt den Strom nicht, er schaltet ab. Das Netzteil muss seinen Strom selbst begrenzen, wie es Netzteile mit USB Power Delivery tun. Bei großen Kondensatoren im Netzteil oder ohne dessen Strombegrenzung kann ein Kurzschluss den Schalter beschädigen, der dann möglicherweise nicht mehr trennt; die Grenzen stehen in den Hinweisen zum Betrieb. Die Abschaltung trennt das Gerät vom Netzteil. Sie begrenzt keine Spannungsspitzen. Nach einer gespeicherten Störung bleibt der Ausgang aus, bis er in Home Assistant wieder eingeschaltet oder die Verbindung aus- und wieder eingesteckt wird.

</details>

<a name="hinweise-zum-betrieb" id="hinweise-zum-betrieb"></a>

<details>
<summary><b>Hinweise zum Betrieb</b></summary>

- **Einschalten:** Die Firmware soll nur einschalten, solange am Eingang 5 V anliegen. Ist bereits eine höhere Spannung ausgehandelt, zum Beispiel nach dem Ausschalten in Home Assistant, bleibt das Einschalten gesperrt, bis das Kabel aus- und wieder eingesteckt wird. Das Netzteil beginnt dann mit 5 V, der Smart Plug schaltet ein, und die Geräte handeln die höhere Spannung neu aus. Quellen mit einer festen Spannung über 5 V ohne USB Power Delivery lassen sich nicht einschalten.
- **Kurzschluss vor dem Einschalten:** Der Ausgang schaltet nur bei 5 V ein, und der Messbaustein prüft den Strom in den ersten 0,5 s schnell. Ein schon bestehender Kurzschluss trifft deshalb auf die niedrigste Spannung des Netzteils.
- **Kurzschluss bei eingeschaltetem Ausgang:** Die Kondensatoren am Ausgang des Netzteils entladen sich über den Schalttransistor, bevor der Smart Plug abschalten kann. Bei 20 V bleibt der Transistor bis zu folgender Kapazität am Ausgang des Netzteils innerhalb seiner Grenzen. Diese Werte gelten für Firmware 1.1.2 und für ältere Firmware: mindestens 10.000 µF im normalen Betrieb, etwa 1000 µF im ungünstigsten Fall. Normaler Betrieb heißt Start bei 60 °C und 0,12 Ohm für Kabel, Stecker und Netzteil zusammen, ungünstigster Fall 90 °C und 0,05 Ohm. Mit größeren Kondensatoren kann der Transistor zerstört werden und dauerhaft leiten; der Smart Plug schaltet dann nicht mehr ab. Zum Vergleich: Ein Referenzentwurf von Texas Instruments für USB-C-Netzteile mit 65 W (UCC28782EVM-030) hat etwa 820 µF am Ausgang. Alle Grenzen sind gerechnet, nicht gemessen.
- **Nicht für EPR vorgesehen:** Die Geräte handeln die Spannung direkt aus, und der Smart Plug kann eine Spannung über 20 V (bei PPS 21 V) nicht verhindern. Handeln die Geräte eine solche Spannung aus, schaltet der Smart Plug ab.
- **Größter Strom:** Die Platine ist für Netzteile und Geräte vorgesehen, die höchstens 3 A vereinbaren. Mit einem Kabel für 5 A und einem Netzteil über 60 W kann ein Gerät mehr als 3 A aufnehmen; der Smart Plug schaltet dann ab.
- **Zwischenstück von Buchse auf Stecker:** Die USB-Type-C-Spezifikation sieht ein solches Zwischenstück nicht vor. Der Smart Plug verursacht einen Spannungsabfall zusätzlich zu dem des Kabels, etwa 0,18 V bei 3 A (gerechnet). Bei hohen Strömen sind kurze Kabel empfehlenswert.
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

- Die zwei Massepads neben den Führungslöchern der USB-C-Buchse J1 sind 0,03 mm kürzer. Der Abstand zwischen Loch und Kupfer beträgt 0,205 mm statt 0,175 mm; JLCPCB verlangt 0,20 mm.
- Eine gedruckte Marke oder Linie eines Nachbarbauteils liegt nicht mehr auf einer Lötfläche (eine Stelle). <sub><sup>*1</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.
- Gehäuse: Die Öffnung umschließt die Buchse J1 rundum mit 0,2 mm Luft. Boden und Deckel sind neu.
- Firmware 1.1.0: Nach der dritten Abschaltung wegen einer warmen Steckstelle bleibt der Ausgang aus, bis er in Home Assistant neu eingeschaltet oder der Smart Plug neu eingesteckt wird.
- Firmware 1.1.2: andere Messzeiten des Messbausteins INA237. Ein Kurzschluss im Betrieb wird erst abgeschaltet, wenn der größte Teil der Ladung aus den Kondensatoren des Netzteils abgeflossen ist. Die Grenzen bei 20 V in den Hinweisen zum Betrieb bleiben gleich. Mit größeren Kondensatoren steigt die Spannung am Eingang weniger (4700 µF, ungünstigster Fall: 24 V statt 63 V). Gerechnet, nicht gemessen.

Schaltung, Bauteile, Bauteillagen und Maße sind dieselben wie bei der V1.1.0. Es gelten die [Änderungen der V1.1.0](../V1.1.0/README.md#deutsch) gegenüber der V1.0.0: Lotpaste an den Laschen von J1 und ein Watchdog in der Firmware.

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>*1 In der V1.1.0 bedeckt der Aufdruck weniger als 0,05 mm² der Lötfläche.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([PDF](schematic/USB-C-Guard-60-ECO_V1.2.0_schematic_sheets_A4.pdf)) und die Übersicht in A3 mit allen Teilen in der Anordnung der Platine ([PDF](schematic/USB-C-Guard-60-ECO_V1.2.0_schematic_overview_A3.pdf)). Die PDF sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, Stückliste und Bestückungsliste für JLCPCB und für andere Fertiger sowie die Optionen für die Bestellung, siehe [README](manufacturing/README.md#deutsch). Bestückungsplan: [PDF](manufacturing/Assembly_USB-C-Guard-60-ECO_V1.2.0_top.pdf) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien des 3D-gedruckten Gehäuses |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, eigene Komponente und fertige Firmware-Images |

<a href="enclosure/README.md#deutsch"><img src="enclosure/USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled.png" alt="3D-Ansicht: USB-C Smart Plug 60 ECO V1.2.0 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
