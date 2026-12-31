<img src="../../../images/banner/usb-c-smart-plug-240.jpg" width="100%" alt="USB-C Guard 240 V1.0.0">

<a name="usb-c-guard-240-v10" id="usb-c-guard-240-v10"></a>

# USB-C Guard 240 V1.0.0

This board is now called [USB-C Smart Plug 240](../README.md). The files and texts of this revision keep the former name USB-C Guard 240.

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the first revision of the [USB-C Guard 240](../README.md). The USB-C Guard 240 is plugged in between a USB-C power supply and a device. It switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 48 V and 5 A (240 W), the Extended Power Range (EPR). The USB data lines including the USB 3 pairs are passed through. The board needs a heatsink.

> [!WARNING]
> **Newer revision:** [V1.1.0](../V1.1.0/README.md) is cooled with stock parts, seven small heatsinks and a fan. V1.0.0 needs a milled heatsink with a cutout and pockets.
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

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

<img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d.png" alt="3D view of the USB-C Guard 240 V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d_top.png" width="100%" alt="Top side of the USB-C Guard 240 V1.0.0, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the USB-C Guard 240 V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_top.png" width="100%" alt="Top side of the bare board USB-C Guard 240 V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board USB-C Guard 240 V1.0.0, seen from below, rendered from the Gerber files"></td>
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
> - **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Guard no longer switches off (calculated, not measured). Recommendation: switch on only at 5 V; for this, set `v_on_max: 6.0` in the board file of the firmware, then build and install the firmware again. A revision with a changed board is in preparation. [Details](#notes-on-operation)
> - **Voltage change to 28 V or 48 V while the output is on:** under load or with large capacitors at the output it can overload the switching transistor in the same way (calculated, not measured). The recommendation above does not prevent this; a power supply with at most 20 V does. [Details](#notes-on-operation)
> - **Unplugging:** at voltages up to 48 V it is recommended to switch the Guard off in Home Assistant before unplugging. [Details](#notes-on-operation)
> - **Heatsink:** it must not touch the copper of the board. [Details](#notes-on-operation)

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision. No parts are shown.*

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
| Enclosure fit check <sub><sup>*3</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*4</sup></sub> | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The circuit and the pin assignment of the semiconductors and connectors are checked against the datasheets. Not all resistors and capacitors have been checked individually.</sub><br>
<sub>*2 Calculated with a simplified model, not measured. A continuous current of 5 A is not assured: according to the calculation the firmware switches off at about 4.0 to 4.4 A at 25 °C ambient temperature.</sub><br>
<sub>*3 Checked with the 3D model: no contact between the enclosure and the parts. The part bodies are taken from the design data, not from the 3D export of the finished board.</sub><br>
<sub>*4 Compiled and simulated on a computer, not checked on hardware.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Voltage | up to 48 V (EPR), negotiated by the power supply and the device |
| Largest current | 5 A (design value, not measured) |
| Continuous current | 4.0 to 4.4 A, calculated, not measured; the conditions are in the section "Current and temperature" |
| USB data | 5 Gbit/s (USB 3.2 Gen 1), design target, not measured; all USB 3 pairs, D+/D− and SBU are passed through |
| Additional voltage drop | about 0.26 V at 5 A (calculated) |
| Switch | two MOSFETs BSC040N10NS5 (100 V) in series with opposite directions, isolated gate driver VOM1271T, additional fast turn-off |
| Measurement | INA237 with a measuring resistor of 2 mΩ; voltage on both sides |
| ESP module | ESP32-C3-MINI-1-H4X (4 MB flash, −40 to 105 °C), soldered |
| Supply of the electronics | from the side that carries voltage; converter LMR36506 for 3.3 V |
| PCB | 80 × 30 mm, 1.0 mm thick, 4 copper layers, controlled impedance with the stackup JLC04101H-3313, filled and capped vias under the two MOSFETs, all parts on the top side; the bottom side carries the heatsink; the antenna of the ESP module extends beyond the long edge |
| Number of parts | 72 surface-mounted parts and 9 bare copper pads (6 for programming, 3 for measuring) |
| Enclosure | 86.4 × 40.2 × 31.1 mm without the plug, with heatsink |
| Heatsink | 25 × 80 × 20 mm with a cutout at the antenna, on the bottom side, with a soft thermal pad of 1.0 mm; it must be insulated from the board |

## Current and temperature

The board with its heatsink of 25 × 80 × 20 mm is designed for 5 A, but a continuous current of 5 A is not assured. The temperature limits of the firmware are strict until the connectors have been measured on a real board. According to the calculation the output switches off at a continuous current of about 4.0 to 4.4 A at an ambient temperature of 25 °C; in a warm room, with a hot device or a hot power supply at the connector the limit is lower. The thermal calculation of the board alone, without this limit of the firmware, gives 5 A up to about 34 °C in the enclosure and up to about 24 °C under unfavourable conditions; it assumes that the other side takes half of the heat of the contacts.

A temperature sensor at the plug J2 and the chip temperature of the measuring device next to the receptacle J1 monitor the two connectors. The firmware is designed to switch off before 70 °C is reached at a connector.

<details>
<summary><b>Current and temperature: Notes</b></summary>

The board with its heatsink of 25 × 80 × 20 mm is designed for 5 A, but a continuous current of 5 A is not assured. The temperature limits of the firmware are strict until the connectors have been measured on a real board. According to the calculation the output switches off at a continuous current of about 4.0 to 4.4 A at an ambient temperature of 25 °C; in a warm room, with a hot device or a hot power supply at the connector the limit is lower. The thermal calculation of the board alone, without this limit of the firmware, gives 5 A up to about 34 °C in the enclosure and up to about 24 °C under unfavourable conditions; it assumes that the other side takes half of the heat of the contacts. The board is not intended for operation without the heatsink. **These values are calculated, not measured.** More than 3 A also requires a USB-C cable rated for 5 A (with an e-marker).

</details>

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C receptacle Hirose CX90B2-24P | side A, input or output |
| J2 | USB-C plug GCT USB4155-03-C | side B, input or output |
| LED1 | LED | status |
| TP1 to TP6 | programming pads | GND, 3V3, EN, IO9, RX, TX, pitch 2.54 mm, on the top side |
| TP7 to TP9 | measuring pads | gate, common source of the MOSFETs, supply of the converter |

Only the designators of connectors, integrated circuits, measuring pads and the LED are printed on the board, as far as there is space. The programming pads carry their function. The assembly drawing contains all designators.

## Details

<a name="protective-functions" id="protective-functions"></a>

<details>
<summary><b>Protective functions</b></summary>

| Event | Reaction (design values, not measured) |
|---|---|
| Overcurrent | more than 5.25 A for longer than 1 s: shutdown by the firmware |
| Short circuit | from 8 A in either direction: the INA237 switches off through a hardware line and stores the fault; the firmware sets the limit at the start. This does not protect the switching transistor, see the notes on operation |
| Overvoltage, first stage | 52.0 V: INA237, through the same hardware line |
| Overvoltage, second stage | 52.35 to 56.04 V (calculated, including tolerances): TPS3700, independent of the firmware |
| Overheating | shutdown by the firmware before 70 °C at a connector |
| Restart or failure of the firmware | the output is off |

The Guard does not limit the current; it switches off. The power supply has to limit its current itself, as USB Power Delivery supplies do. Before the shutdown, the capacitors in the power supply discharge through the switch. A short circuit can therefore damage the switch, which may then no longer disconnect; see the notes on operation. The shutdown disconnects the device from the power supply. It does not limit voltage spikes. After a stored fault the output stays off until it is switched on again in Home Assistant or the connection is unplugged and plugged in again.

</details>

<a name="notes-on-operation" id="notes-on-operation"></a>

<details>
<summary><b>Notes on operation</b></summary>

- **Switching on:** The firmware is designed to switch on only when exactly one side carries voltage and this voltage is at most 22 V. After that the devices can negotiate a higher voltage up to 48 V.
- **Switching on above 5 V:** while the output voltage rises, the switching transistor carries voltage and current at the same time. From about 12 V a short circuit or an overload can overload it. At 20 V a load of more than about 5 A or capacitors of more than about 200 µF at the output are already critical. The transistor can then conduct permanently, and the Guard no longer switches off. The values are calculated for a warm board and a power supply that does not limit its current; nothing has been measured. At 5 V all these cases stay within the limits of the transistor. Recommendation: switch on only at 5 V; for this, set `v_on_max: 6.0` in the board file of the firmware, then build and install the firmware again. If the power supply keeps a higher voltage after switching off, the Guard then has to be unplugged and plugged in again before switching on. A revision with a changed board is in preparation.
- **Voltage change up to 21 V while the output is on:** in usual operation the load on the switching transistor stays far below its limit. A higher load is possible if a device keeps drawing its full current while the voltage rises. This is allowed within a PPS range; between fixed voltages the USB PD specification requires the device to reduce its current to 0.5 A first. If full current, large capacitors (1000 µF), a warm board (80 °C) and the most unfavourable tolerances come together, up to about 95 % of the limit curve of the transistor can be reached; about 60 % is recommended for a warm board. Calculated, not measured.
- **Short circuit while the output is on:** the Guard does not protect against this. The capacitors at the output of the power supply discharge through the switching transistor before the Guard can switch off. By calculation, the transistor stays within its limits in usual operation with a power supply of up to about 4700 µF at 20 V, up to about 1000 µF at 28 V and up to about 47 µF at 48 V; this applies up to 60 °C on the board and with a cable of about 1 m, where the cable and the power supply together have at least 0.12 Ω. With a shorter or thicker cable the limit is lower. On a hot board and with unfavourable component tolerances it is much lower. Above the limit, a short circuit can destroy the transistor. The transistor can then conduct permanently, and the Guard no longer switches off. All values are calculated, not measured.
- **Voltage change to 28 V or 48 V while the output is on:** the output follows the power supply more slowly than the voltage can rise. A change from 20 V to 48 V stays within the limits with 0.5 A and 100 µF, but not with 3 A. A change from 5 V directly to 48 V can exceed them even with 0.5 A. All values are calculated for the fastest rise that USB Power Delivery permits; nothing has been measured. The setting for 5 V does not prevent this. With a power supply that supplies at most 20 V the case does not occur.
- **Unplugging:** at voltages up to 48 V it is recommended to switch the Guard off in Home Assistant before unplugging. The contacts are then separated without load current, which reduces their wear. The Guard can nevertheless be unplugged at any time, like any other USB-C connection.
- **Heatsink:** the board needs the heatsink. The heatsink must not touch the copper of the board; the thermal pad has a slot above the USB pairs. The Guard with its heatsink should rest on a surface, so that its weight does not hang on the plug.
- **Adapter from receptacle to plug:** the USB Type-C specification does not define this kind of adapter. The Guard adds a voltage drop to that of the cable, about 0.26 V at 5 A (calculated). Short cables are recommended for high currents.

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
<summary><b>Open points (5)</b></summary>

- No value on this page has been measured. On the first build the temperatures of both connectors under load, the shutdown times, the accuracy of the measurement, the USB data rate and the Wi-Fi range are to be checked.
- Firmware: compiled and simulated on a computer; it has not run on a board yet. The functions described here require it.
- Enclosure: 3D-printed, status design, not verified by a print.
- The heatsink with its cutout and pockets is not a stock part; it has to be milled.
- At the time of the design JLCPCB had no stock of the plug J2. Its availability is to be checked before an order is placed.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([PDF](schematic/USB-C-Guard-240_V1.0.0_schematic_sheets_A4.pdf)) and the overview in A3 with all parts arranged as on the board ([PDF](schematic/USB-C-Guard-240_V1.0.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: [PDF](manufacturing/Assembly_USB-C-Guard-240_V1.0.0_top.pdf) |
| [`enclosure/`](enclosure/README.md) | Print files and source files of the 3D-printed enclosure |
| [`firmware/`](firmware/README.md) | ESPHome configuration, own component and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="usb-c-guard-240-v10-1" id="usb-c-guard-240-v10-1"></a>

# USB-C Guard 240 V1.0.0

Diese Platine heißt jetzt [USB-C Smart Plug 240](../README.md#deutsch). Dateien und Texte dieser Fassung behalten den früheren Namen USB-C Guard 240.

Die V1.0.0 ist die erste Fassung des [USB-C Guard 240](../README.md#deutsch). Der USB-C Guard 240 wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt. Er schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet.

> **⚠️ Warnung**
>
> **Neuere Fassung:** Die [V1.1.0](../V1.1.0/README.md#deutsch) wird mit handelsüblichen Teilen gekühlt, sieben kleinen Kühlkörpern und einem Lüfter. Die V1.0.0 braucht einen gefrästen Kühlkörper mit Aussparung und Taschen.
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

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

<img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d.png" alt="3D-Ansicht des USB-C Guard 240 V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d_top.png" width="100%" alt="Oberseite des USB-C Guard 240 V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des USB-C Guard 240 V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine USB-C Guard 240 V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/USB-C-Smart-Plug-240_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine USB-C Guard 240 V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Guard schaltet nicht mehr ab (gerechnet, nicht gemessen). Empfehlung: nur bei 5 V einschalten; dafür in der Board-Datei der Firmware `v_on_max: 6.0` eintragen, die Firmware neu erstellen und aufspielen. Eine Fassung mit geänderter Platine ist in Arbeit. [Einzelheiten](#hinweise-zum-betrieb)
> - **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Unter Last oder mit großen Kondensatoren am Ausgang kann er den Schalttransistor ebenso überlasten (gerechnet, nicht gemessen). Die Empfehlung oben verhindert das nicht, ein Netzteil mit höchstens 20 V schon. [Einzelheiten](#hinweise-zum-betrieb)
> - **Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Guard vor dem Abziehen in Home Assistant auszuschalten. [Einzelheiten](#hinweise-zum-betrieb)
> - **Kühlkörper:** Er darf das Kupfer der Platine nicht berühren. [Einzelheiten](#hinweise-zum-betrieb)

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Die V1.0.0 ist die erste Fassung des [USB-C Guard 240](../README.md#deutsch). Der USB-C Guard 240 wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt. Er schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet. Die Platine braucht einen Kühlkörper.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung. Bauteile sind nicht dargestellt.*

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
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*4</sup></sub> | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Schaltung und Pinbelegung der Halbleiter und Steckverbinder sind gegen die Datenblätter geprüft. Widerstände und Kondensatoren sind nicht alle einzeln geprüft.</sub><br>
<sub>*2 Mit einem vereinfachten Modell gerechnet, nicht gemessen. Ein Dauerstrom von 5 A ist nicht zugesichert: Die Firmware schaltet rechnerisch bei etwa 4,0 bis 4,4 A und 25 °C Umgebungstemperatur ab.</sub><br>
<sub>*3 Am 3D-Modell geprüft: keine Berührung zwischen Gehäuse und Bauteilen. Die Bauteilkörper stammen aus den Entwurfsdaten, nicht aus dem 3D-Export der fertigen Platine.</sub><br>
<sub>*4 Übersetzt und am Rechner simuliert, nicht auf Hardware geprüft.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| Spannung | bis 48 V (EPR), ausgehandelt von Netzteil und Gerät |
| Größter Strom | 5 A (Entwurfswert, nicht gemessen) |
| Dauerstrom | 4,0 bis 4,4 A, gerechnet, nicht gemessen; die Bedingungen stehen im Abschnitt „Strom und Temperatur“ |
| USB-Daten | 5 Gbit/s (USB 3.2 Gen 1), Entwurfsziel, nicht gemessen; alle USB-3-Paare, D+/D− und SBU werden durchgeleitet |
| Zusätzlicher Spannungsabfall | etwa 0,26 V bei 5 A (gerechnet) |
| Schalter | zwei gegensinnig in Reihe geschaltete MOSFETs BSC040N10NS5 (100 V), getrennter Gate-Treiber VOM1271T, zusätzliche schnelle Abschaltung |
| Messung | INA237 mit einem Messwiderstand von 2 mΩ; Spannung auf beiden Seiten |
| ESP-Modul | ESP32-C3-MINI-1-H4X (4 MB Flash, −40 bis 105 °C), aufgelötet |
| Versorgung der Elektronik | aus der Seite, die Spannung führt; Wandler LMR36506 für 3,3 V |
| Leiterplatte | 80 × 30 mm, 1,0 mm dick, 4 Kupferlagen, kontrollierte Impedanz mit dem Lagenaufbau JLC04101H-3313, gefüllte und verschlossene Vias unter den beiden MOSFETs, alle Bauteile auf der Oberseite; die Unterseite trägt den Kühlkörper; die Antenne des ESP-Moduls steht über die Längskante hinaus |
| Anzahl der Bauteile | 72 oberflächenmontierte Bauteile und 9 blanke Kupferflächen (6 zum Programmieren, 3 zum Messen) |
| Gehäuse | 86,4 × 40,2 × 31,1 mm ohne den Stecker, mit Kühlkörper |
| Kühlkörper | 25 × 80 × 20 mm mit einer Aussparung an der Antenne, auf der Unterseite, mit einem weichen Wärmeleitpad von 1,0 mm; er muss von der Platine isoliert sein |

## Strom und Temperatur

Die Platine ist mit ihrem Kühlkörper von 25 × 80 × 20 mm für 5 A ausgelegt; ein Dauerstrom von 5 A ist aber nicht zugesichert. Die Temperaturgrenzen der Firmware sind streng, bis die Steckverbinder an einer echten Platine gemessen sind. Nach der Rechnung schaltet der Ausgang bei einem Dauerstrom von etwa 4,0 bis 4,4 A und einer Umgebungstemperatur von 25 °C ab; in einem warmen Raum, mit einem heißen Gerät oder einem heißen Netzteil am Steckverbinder liegt die Grenze niedriger. Die Wärmerechnung der Platine allein, ohne diese Grenze der Firmware, ergibt 5 A bis etwa 34 °C im Gehäuse und bis etwa 24 °C unter ungünstigen Bedingungen; sie nimmt an, dass die Gegenseite die Hälfte der Kontaktwärme abführt.

Ein Temperatursensor am Stecker J2 und die Chiptemperatur des Messbausteins neben der Buchse J1 überwachen die beiden Steckverbinder. Die Firmware soll abschalten, bevor an einem Steckverbinder 70 °C erreicht sind.

<details>
<summary><b>Strom und Temperatur: Anmerkungen</b></summary>

Die Platine ist mit ihrem Kühlkörper von 25 × 80 × 20 mm für 5 A ausgelegt; ein Dauerstrom von 5 A ist aber nicht zugesichert. Die Temperaturgrenzen der Firmware sind streng, bis die Steckverbinder an einer echten Platine gemessen sind. Nach der Rechnung schaltet der Ausgang bei einem Dauerstrom von etwa 4,0 bis 4,4 A und einer Umgebungstemperatur von 25 °C ab; in einem warmen Raum, mit einem heißen Gerät oder einem heißen Netzteil am Steckverbinder liegt die Grenze niedriger. Die Wärmerechnung der Platine allein, ohne diese Grenze der Firmware, ergibt 5 A bis etwa 34 °C im Gehäuse und bis etwa 24 °C unter ungünstigen Bedingungen; sie nimmt an, dass die Gegenseite die Hälfte der Kontaktwärme abführt. Die Platine ist nicht für den Betrieb ohne Kühlkörper vorgesehen. **Diese Werte sind gerechnet, nicht gemessen.** Mehr als 3 A erfordern außerdem ein USB-C-Kabel für 5 A (mit E-Marker).

</details>

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C-Buchse Hirose CX90B2-24P | Seite A, Ein- oder Ausgang |
| J2 | USB-C-Stecker GCT USB4155-03-C | Seite B, Ein- oder Ausgang |
| LED1 | LED | Status |
| TP1 bis TP6 | Programmierflächen | GND, 3V3, EN, IO9, RX, TX, Raster 2,54 mm, auf der Oberseite |
| TP7 bis TP9 | Messflächen | Gate, gemeinsame Source der MOSFETs, Versorgung des Wandlers |

Auf der Platine sind nur die Bezeichner der Steckverbinder, der integrierten Schaltungen, der Messflächen und der LED gedruckt, soweit Platz vorhanden ist. Die Programmierflächen tragen ihre Funktion. Der Bestückungsplan enthält alle Bezeichner.

## Einzelheiten

<a name="schutzfunktionen" id="schutzfunktionen"></a>

<details>
<summary><b>Schutzfunktionen</b></summary>

| Ereignis | Reaktion (Entwurfswerte, nicht gemessen) |
|---|---|
| Überstrom | mehr als 5,25 A länger als 1 s: Abschaltung durch die Firmware |
| Kurzschluss | ab 8 A in beiden Richtungen: Der INA237 schaltet über eine Hardware-Leitung ab und speichert die Störung; die Firmware stellt den Grenzwert beim Start ein. Das schützt den Schalttransistor nicht, siehe die Hinweise zum Betrieb |
| Überspannung, erste Stufe | 52,0 V: INA237, über dieselbe Hardware-Leitung |
| Überspannung, zweite Stufe | 52,35 bis 56,04 V (gerechnet, mit Toleranzen): TPS3700, unabhängig von der Firmware |
| Übertemperatur | Abschaltung durch die Firmware vor 70 °C an einem Steckverbinder |
| Neustart oder Ausfall der Firmware | der Ausgang ist aus |

Der Guard begrenzt den Strom nicht, er schaltet ab. Das Netzteil muss seinen Strom selbst begrenzen, wie es Netzteile mit USB Power Delivery tun. Vor der Abschaltung entladen sich die Kondensatoren im Netzteil über den Schalter. Ein Kurzschluss kann den Schalter deshalb beschädigen, der dann möglicherweise nicht mehr trennt; siehe die Hinweise zum Betrieb. Die Abschaltung trennt das Gerät vom Netzteil. Sie begrenzt keine Spannungsspitzen. Nach einer gespeicherten Störung bleibt der Ausgang aus, bis er in Home Assistant wieder eingeschaltet oder die Verbindung aus- und wieder eingesteckt wird.

</details>

<a name="hinweise-zum-betrieb" id="hinweise-zum-betrieb"></a>

<details>
<summary><b>Hinweise zum Betrieb</b></summary>

- **Einschalten:** Die Firmware soll nur einschalten, wenn genau eine Seite Spannung führt und diese höchstens 22 V beträgt. Danach können die Geräte eine höhere Spannung bis 48 V aushandeln.
- **Einschalten über 5 V:** Während die Ausgangsspannung steigt, liegen am Schalttransistor Spannung und Strom gleichzeitig an. Ab etwa 12 V kann ihn ein Kurzschluss oder eine Überlast überlasten. Bei 20 V sind schon eine Last über etwa 5 A oder Kondensatoren über etwa 200 µF am Ausgang kritisch. Der Transistor kann danach dauerhaft leiten, und der Guard schaltet nicht mehr ab. Die Werte sind für eine warme Platine und ein Netzteil ohne Strombegrenzung gerechnet, gemessen ist nichts. Bei 5 V bleiben alle diese Fälle innerhalb der Grenzen des Transistors. Empfehlung: nur bei 5 V einschalten; dafür in der Board-Datei der Firmware `v_on_max: 6.0` eintragen, die Firmware neu erstellen und aufspielen. Hält das Netzteil nach dem Ausschalten eine höhere Spannung, muss der Guard dann vor dem Einschalten aus- und wieder eingesteckt werden. Eine Fassung mit geänderter Platine ist in Arbeit.
- **Spannungswechsel bis 21 V bei eingeschaltetem Ausgang:** Im üblichen Betrieb bleibt die Belastung des Schalttransistors weit unter seiner Grenze. Höher wird sie, wenn ein Gerät seinen vollen Strom weiter zieht, während die Spannung steigt. Innerhalb eines PPS-Bereichs ist das erlaubt; zwischen festen Spannungen muss das Gerät nach der USB-PD-Norm seinen Strom vorher auf 0,5 A senken. Kommen voller Strom, große Kondensatoren (1000 µF), eine warme Platine (80 °C) und die ungünstigsten Toleranzen zusammen, sind bis zu etwa 95 % der Grenzkurve des Transistors möglich; für eine warme Platine sind etwa 60 % empfohlen. Gerechnet, nicht gemessen.
- **Kurzschluss bei eingeschaltetem Ausgang:** Davor schützt der Guard nicht. Die Kondensatoren am Ausgang des Netzteils entladen sich über den Schalttransistor, bevor der Guard abschalten kann. Nach der Rechnung bleibt der Transistor im üblichen Betrieb mit einem Netzteil bis etwa 4700 µF bei 20 V, bis etwa 1000 µF bei 28 V und bis etwa 47 µF bei 48 V innerhalb seiner Grenzen; das gilt bis 60 °C auf der Platine und mit einem Kabel von etwa 1 m, wobei Kabel und Netzteil zusammen mindestens 0,12 Ω haben. Bei kürzerem oder dickerem Kabel liegt die Grenze niedriger. Auf einer heißen Platine und bei ungünstigen Bauteiltoleranzen liegt sie deutlich niedriger. Oberhalb der Grenze kann ein Kurzschluss den Transistor zerstören. Der Transistor kann danach dauerhaft leiten, und der Guard schaltet nicht mehr ab. Alle Werte sind gerechnet, nicht gemessen.
- **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Der Ausgang folgt dem Netzteil langsamer, als dessen Spannung steigen kann. Ein Sprung von 20 V auf 48 V bleibt mit 0,5 A und 100 µF innerhalb der Grenzen, mit 3 A nicht. Ein Sprung von 5 V direkt auf 48 V kann sie schon mit 0,5 A überschreiten. Alle Werte sind für den schnellsten Anstieg gerechnet, den USB Power Delivery erlaubt, gemessen ist nichts. Das Einschalten nur bei 5 V verhindert das nicht. Mit einem Netzteil, das höchstens 20 V liefert, tritt der Fall nicht auf.
- **Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Guard vor dem Abziehen in Home Assistant auszuschalten. Die Kontakte werden dann ohne Laststrom getrennt; das schont sie. Der Guard kann trotzdem jederzeit abgezogen werden, wie jede andere USB-C-Verbindung.
- **Kühlkörper:** Die Platine braucht den Kühlkörper. Der Kühlkörper darf das Kupfer der Platine nicht berühren; das Wärmeleitpad hat einen Schlitz über den USB-Paaren. Der Guard mit seinem Kühlkörper sollte auf einer Fläche aufliegen, damit sein Gewicht nicht am Stecker hängt.
- **Zwischenstück von Buchse auf Stecker:** Die USB-Type-C-Spezifikation sieht ein solches Zwischenstück nicht vor. Der Guard verursacht einen Spannungsabfall zusätzlich zu dem des Kabels, etwa 0,26 V bei 5 A (gerechnet). Bei hohen Strömen sind kurze Kabel empfehlenswert.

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
<summary><b>Offene Punkte (5)</b></summary>

- Kein Wert auf dieser Seite ist gemessen. Am ersten Aufbau sind die Temperaturen beider Steckverbinder unter Last, die Abschaltzeiten, die Genauigkeit der Messung, die USB-Datenrate und die WLAN-Reichweite zu prüfen.
- Firmware: übersetzt und am Rechner simuliert; sie lief noch auf keiner Platine. Die hier beschriebenen Funktionen setzen sie voraus.
- Gehäuse: 3D-Druck, Status Entwurf, nicht durch einen Druck bestätigt.
- Der Kühlkörper mit Aussparung und Taschen ist kein Lagerteil; er muss gefräst werden.
- Der Stecker J2 war zum Zeitpunkt des Entwurfs bei JLCPCB nicht auf Lager. Die Verfügbarkeit ist vor einer Bestellung zu prüfen.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4 ([PDF](schematic/USB-C-Guard-240_V1.0.0_schematic_sheets_A4.pdf)) und die Übersicht in A3 mit allen Teilen in der Anordnung der Platine ([PDF](schematic/USB-C-Guard-240_V1.0.0_schematic_overview_A3.pdf)). Die PDF sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, Stückliste und Bestückungsliste für JLCPCB und für andere Fertiger sowie die Optionen für die Bestellung, siehe [README](manufacturing/README.md#deutsch). Bestückungsplan: [PDF](manufacturing/Assembly_USB-C-Guard-240_V1.0.0_top.pdf) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien des 3D-gedruckten Gehäuses |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, eigene Komponente und fertige Firmware-Images |

</details>
