<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V2.6.0">

<a name="ir-rf-controller-dev-v26" id="ir-rf-controller-dev-v26"></a>

# IR-RF-Controller Dev V2.6.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.0 is the revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. It has two separate DMX ports: DMX IN and DMX OUT. A switch connects both ports to one loop-through line, or separates them and terminates the input.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">2026‑12‑06</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d.png" alt="3D view of the IR-RF-Controller Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V2.6.0, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V2.6.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V2.6.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V2.6.0, seen from below, rendered from the Gerber files"></td>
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
> - **Expansion header J4:** 3.3 V only. No pin may receive 5 V or a higher voltage. [Details](#expansion-header-j4)
> - **DMX switch in the position THRU:** the board must not send; the switch “DMX OUT transmitter” must stay off. [Details](#switch-sw2)
> - **Relay:** max 30 V DC / 2 A. [Details](#technical-data)
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. The fuse at the input does not react. [Details and what to do](#ir-fault)

**Radio modules after a restart:** if the ESP32 restarts while a radio module transmits, the module can continue to send a carrier until it is reset. Firmware published before 31 December 2026 does not reset the modules in the safe mode of ESPHome; the current firmware resets them first after every start. In the download mode no firmware runs: there the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at the data line GDO0 of each module would prevent it in every case; this revision does not have these resistors. All of this is derived from the datasheets, the circuit and the program. It has not been observed or measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)

**Infrared transmitter:** firmware published before 31 December 2026 transmits with a duty cycle of 50 %. By calculation, the infrared LEDs can then exceed the limits of their datasheets at a supply voltage near 5.5 V: the pulses of LED4 and LED7 reach about 210 mA (permitted at 50 %: 200 mA), and the average current of LED2 and LED3 reaches about 115 mA (permitted: 100 mA). The current firmware uses 33 %. The average current then stays below 80 mA, and the calculated range is about 93 % of the previous one. Current and range have not been measured on a board.

<a name="ir-fault" id="ir-fault"></a>

<details>
<summary><b>Infrared transmitter: continuous current after a fault</b></summary>

All values in this section are calculated, not measured.

- **What happens:** all infrared LEDs are switched by the transistor Q1. If Q1 fails with a short circuit between drain and source, the LEDs carry current continuously, about 0.6 A in total and about 3 W. The same happens when a switched contact of the 3.5 mm socket J7 is connected to ground. The time limit of the firmware has no effect in this case, and the fuse at the input does not react, because the current is below its limit. A control signal that stays on does not cause this fault: the capacitor C19 separates it from the gate.
- **Effect:** the resistors R6, R19 and R21 to R23 carry up to about 1.4 to 2.8 times their rated load and reach about 120 °C, up to about 160 °C in the unfavourable case (5.25 V, room temperature 35 °C). The infrared LEDs carry about 0.2 A continuously, twice their rated current, and reach about 115 °C to 135 °C, up to about 160 °C; their limit is 100 °C. The enclosure reaches about 85 °C at the screws next to the LEDs and at the LED openings, up to about 110 °C in the unfavourable case. This is above the softening temperature of ASA and ABS (about 100 °C, data sheet values). PETG (about 78 °C) and PLA soften earlier and are not suitable.
- **How to recognise it:** the infrared LEDs light continuously. The camera of many phones shows this as a weak light. The board has to be disconnected from the supply in this case.

What can be done on a board of this revision:

- **Without the infrared transmitter:** R6, R19, R22 and R7 are not fitted, or are removed. Then no current can flow through the infrared LEDs and the socket J7. The infrared receiver and all other functions are not affected.
- **With a reduced range:** R6 is fitted with 39 Ω and R19, R21, R22 and R23 with 27 Ω (size 1206, 0.5 W), and R7 with 150 Ω (size 0603, 0.25 W). In case of the fault the current is then about 0.2 A, the LEDs carry less than 80 mA, and the resistors stay at or below about 105 °C. The range of the infrared transmitter falls to about 60 %.
- **A fuse cannot be added afterwards** without cutting tracks: the resistors are connected to the 5 V track at separate points.

</details>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the current [firmware of this revision](firmware/README.md). Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

</details>

<details>
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the name "IR-RF-Controller" without the addition "Dev". The name of this variant is now IR-RF-Controller Dev.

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
| ESP module | ESP32 DevKitC (38 pins), plugged into socket strips; two socket strips for the right-hand row allow row spacings of 22.86 mm and 25.4 mm |
| PCB | 2 copper layers, 93.98 × 93.98 mm, all parts on the top side |
| Power supply | 5 V through USB-C; a supply of at least 5 V is a prerequisite; printed on the board: "Min. Supply: V:5 A:1.5" |
| Radio | two modules E07-400MM10S (433 MHz) and E07-900MM10S (868 MHz) with CC1101, one SMA antenna connector each |
| Infrared | four infrared LEDs on the board (two IR333-A, two TSAL6400), 3.5 mm socket for an external infrared transmitter, receiver TSOP4838 |
| DMX512 | two ISO3088 transceivers, galvanically isolated through the DC/DC converter B0505S-1WR3 |
| Relay | SRD-05VDC-SL-C, changeover contact on a 3-pin terminal; printed on the board: "Relay: max 30 V DC / 2 A" |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V. The connector carries no data. |
| J2, J3, J11 | socket strips, 19 pins each | Slot for the ESP32 DevKitC. J3 and J11 are parallel for the two row spacings. |
| J4 | pin header, 5 pins | Expansion header, see below |
| J5 | SMA | Antenna 433 MHz |
| J6 | SMA | Antenna 868 MHz |
| J7 | 3.5 mm socket | External infrared transmitter, with ESD protection diode |
| J8 | terminal, 3 pins | Relay contact: COM, NO, NC |
| J9 | XLR, 3 pins, male | DMX IN (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J10 | XLR, 3 pins, female | DMX OUT (same assignment) |
| JP1 | pin header, 3 pins, with jumper | Selection for GPIO36, see below |
| SW1 | push button | Push button for the firmware (printed "Button") |
| SW2 | slide switch | DMX: TERM or THRU, see below |
| LED1 | LED | Power LED (PWR), can be switched off through GPIO2 |
| LED5, LED6 | LED | Status LEDs S1 and S2 |
| TP1 to TP17 | test points | Measuring points for signals and supplies |

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf) shows all designators.

### Expansion header J4

| Pin | Printed | Signal | Circuit |
|---|---|---|---|
| 1 | 3V3 | 3.3 V | resettable fuse SMD0805P020TF (200 mA hold current), ESD protection diode |
| 2 | GND | Ground | |
| 3 | TX | GPIO1 (TXD0), output only | 220 Ω in series, ESD protection diode |
| 4 | IO36 | Input to GPIO36, only when JP1 is set to EXT | 220 Ω in series, ESD protection diode |
| 5 | GND | Ground | |

**J4 is a 3.3 V connector.** No pin may receive 5 V or a higher voltage. An accessory that is supplied from pin 1 may draw at most about 0.1 A, because the hold current of the fuse decreases with the temperature (0.14 A at 50 °C, 0.12 A at 60 °C).

GPIO1 is also connected to the USB-to-serial converter of the DevKit. Pin 3 therefore outputs the same data as the serial port of the DevKit. Installing the firmware through the USB port of the DevKit remains possible. Notes on the start-up behaviour are in the section "Notes for the firmware".

### Jumper JP1 (GPIO36)

| Position | Printed | Effect |
|---|---|---|
| pins 2 and 3 | 5V | GPIO36 measures the 5 V supply through a voltage divider 150 kΩ / 100 kΩ. At 5.0 V the pin receives 2.0 V (factor 2.5). The measuring point is behind the fuse F1. |
| pins 1 and 2 | EXT | GPIO36 is connected to J4 pin 4. The voltage divider is disconnected. |
| no jumper | | GPIO36 is open. |

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied with 5 V through USB-C (J1). The connector identifies itself as a sink with 5.1 kΩ on CC1 and CC2.
- Behind the connector there are a resettable fuse (1812L200/16GR, 2 A hold current) and a protection diode SMF5.0A.
- A synchronous buck converter LMR51610YDBVR (U10, switching frequency 1.1 MHz) with a 3.3 µH inductor (L1) generates the 3.3 V of the board. A divider of 15 kΩ and 4.7 kΩ with a feed-forward capacitor of 3.3 nF (C0G) sets the output voltage. The calculated output voltage is 3.353 V nominal and between 3.204 V and 3.542 V with all tolerances. At the full load of 0.47 A the calculated power loss of U10 is 0.24 W.
- A supply of at least 5 V is a prerequisite for the board. If the voltage at the converter falls below about 4.7 V to 4.9 V at a load of 0.47 A, the converter lowers its switching frequency. This is the intended behaviour of the component.
- The DevKit is supplied through its 3.3 V pin. A LM66100 switch between them blocks reverse current from the DevKit to the board. The 5 V pin of the DevKit is not connected. If only the USB port of the DevKit is connected, the other parts of the board are not supplied.
- The DMX transceivers are supplied with galvanic isolation through the DC/DC converter B0505S-1WR3 and the voltage regulator TLV76750.

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- **J9 DMX IN** (male XLR) is connected to transceiver U8. **J10 DMX OUT** (female XLR) is connected to transceiver U7.
- Both transceivers are supplied through the DC/DC converter B0505S-1WR3 and the voltage regulator TLV76750, and are galvanically isolated from the rest of the board (printed "DMX galvanically isolated").
- Each data line has a 10 Ω resistor in series to the transceiver. Each port has a PSM712 protection diode.
- The transceivers have built-in fail-safe inputs. There are no external bias resistors.
- At start-up, resistors to GND hold the DE lines of both transceivers low. Both transceivers then receive and do not send.

### Switch SW2

| Position | Printed | Effect |
|---|---|---|
| TERM | "&lt;TERM" | The ports are separate. DMX IN is terminated with 120 Ω (two 240 Ω resistors in parallel). DMX OUT is a separate output. |
| THRU | "THRU>" | A and B of DMX IN are connected directly to A and B of DMX OUT. There is no termination resistor. The path from connector to connector passes through no resistor. |

In the THRU position both transceivers are connected to the same line. There is no hardware lock that prevents sending in this position. The firmware cannot read the position of the switch. In the THRU position the board must not send: in the published firmware the switch "DMX OUT transmitter" must stay off.

</details>

<a name="pin-assignment-esp32-devkitc" id="pin-assignment-esp32-devkitc"></a>

<details>
<summary><b>Pin assignment (ESP32 DevKitC)</b></summary>

This assignment is also printed on the board ("GPIO (ESPHome)").

| GPIO | Function | Note |
|---|---|---|
| 1 | J4 pin 3 (TX) | TXD0, also connected to the USB-to-serial converter of the DevKit |
| 2 | Power LED (PWR) | strapping pin, 100 kΩ to GND |
| 3 | RXD0 | connected to the USB-to-serial converter of the DevKit; the published firmware uses it only as the receive line of UART0 (see the [README of the firmware](firmware/README.md)) |
| 4 | DMX IN DE (U8) | 10 kΩ to GND |
| 5 | CS 433 MHz | strapping pin, 10 kΩ to 3.3 V |
| 12 | DMX OUT DE (U7) | strapping pin (MTDI), 10 kΩ to GND; the firmware keeps it low until the transmitter is switched on |
| 13 | Infrared transmitter | |
| 14 | Status LED S1 | |
| 15 | Status LED S2 | strapping pin (MTDO), controls the start-up messages |
| 16 | DMX OUT RX (U7) | 10 kΩ to 3.3 V; not used by the firmware |
| 17 | DMX IN TX (U8) | not used by the firmware, DMX IN only receives |
| 18 | SPI SCK | both radio modules |
| 19 | SPI MISO | both radio modules |
| 21 | CS 868 MHz | 10 kΩ to 3.3 V |
| 22 | DMX OUT TX (U7) | |
| 23 | SPI MOSI | both radio modules |
| 25 | GDO0 868 MHz | |
| 26 | GDO2 868 MHz | |
| 27 | Relay | |
| 32 | GDO0 433 MHz | |
| 33 | GDO2 433 MHz | |
| 34 | DMX IN RX (U8) | input only, 10 kΩ to 3.3 V |
| 35 | Infrared receiver | input only |
| 36 | 5 V measurement or input J4 pin 4 (through JP1) | input only, errata, see below |
| 39 | Push button SW1 | input only, 10 kΩ to 3.3 V, 100 nF, errata, see below |
| 0 | not used | strapping pin |

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Start-up messages on J4 pin 3:** after every reset the ROM loader of the ESP32 outputs text on GPIO1 (115200 baud, 8N1, idle level high). This happens as long as GPIO15 is high at start-up. GPIO15 drives status LED S2, and its level at start-up is not certain, so the messages must be expected. The bootloader also writes its messages to GPIO1, and after a crash the error report appears there. A device on J4 pin 3 must tolerate these characters. For the firmware to use the pin itself during operation, the serial output of the logger must be switched off (in ESPHome `logger:` with `baud_rate: 0`, as in the published configuration). The messages at start-up remain.
- **GPIO36 and GPIO39 (ESP32 errata):** according to the ESP32 errata (version 3.1, section GPIO-3.11) the inputs GPIO36 and GPIO39 are pulled low for about 80 ns when certain internal blocks are switched on (SAR ADC, also by Wi-Fi). Workaround according to Espressif: the SAR ADC is kept switched on permanently. An ADC sensor in ESPHome keeps the SAR ADC switched on from start-up.
  - **Push button on GPIO39:** the input is read without an interrupt (`use_interrupt: false`) and debounced (`delayed_on_off: 30ms`). A pulse of 80 ns then does not trigger a button press.
  - **GPIO36 in position EXT:** if J4 pin 4 is used as a digital input, the firmware must keep the SAR ADC switched on permanently.
  - On this revision DMX is not connected to GPIO36 or GPIO39.
- **Measurement of the 5 V supply (JP1 set to 5V):** ADC sensor on GPIO36 with the measuring range up to about 2.45 V (in ESPHome `attenuation: 12db`) and the factor 2.5. The value includes the errors of the ESP32 ADC and the tolerance of the resistors (1 %).
- **GPIO34 to GPIO39** are inputs only and have no internal pull-up or pull-down resistors.
- **DMX:** reception on DMX IN through GPIO34, sending on DMX OUT through GPIO22 with DE on GPIO12. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after every start and is switched on with the switch "DMX OUT transmitter" (see the [README of the firmware](firmware/README.md)).

</details>

<a name="changes-from-v25" id="changes-from-v25"></a>

## Changes from V2.5.0

- Separate DMX ports for input and output, each with its own ISO3088 transceiver. Before, both XLR connectors shared one transceiver.
- Switch for DMX with the positions TERM and THRU.
- Voltage regulator TLV76750 for the isolated 5 V supply of both DMX transceivers.
- Synchronous buck converter LMR51610 with a 3.3 µH inductor for the 3.3 V supply, instead of a linear regulator AMS1117-3.3.
- Fuse (2 A hold current) and protection diode at the USB-C input.
- Measurement of the 5 V supply on GPIO36. Jumper JP1 selects between this measurement and an input on the expansion header J4.
- Expansion header J4 with a new pin assignment: 3.3 V, GND, TX (GPIO1), IO36 (through JP1), GND. Each signal pin and the 3.3 V pin have an ESD protection diode. The 3.3 V pin is supplied through a resettable fuse (200 mA hold current).
- ESD protection diode at the 3.5 mm socket for an external infrared transmitter.
- Changed GPIO assignment, see the table below.

**Accessories:** the axes of the antenna connector J6 and the 3.5 mm socket J7 are 8.89 mm apart. The foot of the antenna at J6 and the plug at J7 may therefore have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. The value is calculated from the drill data of this revision.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.6.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.6.0_schematic_overview_A3.pdf)) The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, assembly drawing with all designators ([`Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf)), see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration; the firmware compiles but has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="ir-rf-controller-dev-v26-1" id="ir-rf-controller-dev-v26-1"></a>

# IR-RF-Controller Dev V2.6.0

Die V2.6.0 ist die Fassung des [IR-RF-Controller Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Sie hat zwei getrennte DMX-Anschlüsse: DMX IN und DMX OUT. Ein Schalter verbindet beide Anschlüsse zu einer durchgeschleiften Leitung oder trennt sie und schließt den Eingang ab.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">06.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V2.6.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V2.6.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.6.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.6.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.6.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **Erweiterungsanschluss J4:** nur 3,3 V. An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. [Einzelheiten](#erweiterungsanschluss-j4)
> - **DMX-Schalter in Stellung THRU:** Die Platine darf nicht senden; der Schalter „DMX OUT transmitter“ muss aus bleiben. [Einzelheiten](#schalter-sw2)
> - **Relais:** max 30 V DC / 2 A. [Einzelheiten](#technische-daten)
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. Die Sicherung am Eingang reagiert nicht. [Einzelheiten und Abhilfe](#ir-fault-de)

**Funkmodule nach einem Neustart:** Startet der ESP32 neu, während ein Funkmodul sendet, kann das Modul weiter einen Träger senden, bis es zurückgesetzt wird. Firmware, die vor dem 31.12.2026 veröffentlicht wurde, setzt die Module im abgesicherten Modus von ESPHome nicht zurück; die aktuelle Firmware setzt sie nach jedem Start als Erstes zurück. Im Download-Modus läuft keine Firmware: Dort endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. In jedem Fall verhindern würde ihn nur ein Pull-down-Widerstand an der Datenleitung GDO0 jedes Moduls; diese Fassung hat keine solchen Widerstände. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet. An einer Platine wurde es weder beobachtet noch gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)

**Infrarot-Sender:** Firmware, die vor dem 31.12.2026 veröffentlicht wurde, sendet mit einem Tastgrad von 50 %. Rechnerisch können die Infrarot-LEDs dann bei einer Versorgung nahe 5,5 V die Grenzen ihrer Datenblätter überschreiten: Die Impulse von LED4 und LED7 erreichen etwa 210 mA (bei 50 % erlaubt: 200 mA), und der Mittelwert von LED2 und LED3 erreicht etwa 115 mA (erlaubt: 100 mA). Die aktuelle Firmware verwendet 33 %. Der Mittelwert bleibt dann unter 80 mA, und die gerechnete Reichweite beträgt etwa 93 % der bisherigen. Strom und Reichweite sind an keiner Platine gemessen.

<a name="ir-fault-de" id="ir-fault-de"></a>

<details>
<summary><b>Infrarot-Sender: Dauerstrom nach einem Fehler</b></summary>

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Alle Infrarot-LEDs werden vom Transistor Q1 geschaltet. Fällt Q1 mit einem Kurzschluss zwischen Drain und Source aus, führen die LEDs dauernd Strom, zusammen etwa 0,6 A bei etwa 3 W. Dasselbe geschieht, wenn ein geschalteter Kontakt der 3,5-mm-Buchse J7 mit Masse verbunden wird. Die Zeitbegrenzung der Firmware wirkt dann nicht, und die Sicherung am Eingang reagiert nicht, weil der Strom unter ihrem Grenzwert liegt. Ein dauernd eingeschaltetes Steuersignal löst diesen Fehler nicht aus: Der Kondensator C19 trennt es vom Gate.
- **Auswirkung:** Die Widerstände R6, R19 und R21 bis R23 werden mit etwa dem 1,4- bis 2,8-Fachen ihrer Nennlast belastet und erreichen etwa 120 °C, im ungünstigen Fall (5,25 V, Raumtemperatur 35 °C) bis etwa 160 °C. Die Infrarot-LEDs führen dauernd etwa 0,2 A, das Doppelte ihres Nennstroms, und erreichen etwa 115 °C bis 135 °C, im ungünstigen Fall etwa 160 °C; ihr Grenzwert ist 100 °C. Das Gehäuse erreicht an den Schrauben neben den LEDs und an den LED-Öffnungen etwa 85 °C, im ungünstigen Fall etwa 110 °C. Das liegt über der Erweichungstemperatur von ASA und ABS (etwa 100 °C, Datenblattwerte). PETG (etwa 78 °C) und PLA erweichen früher und sind nicht geeignet.
- **Erkennen:** Die Infrarot-LEDs leuchten dauernd. Die Kamera vieler Telefone zeigt das als schwaches Licht. Die Platine ist dann von der Versorgung zu trennen.

Was an einer Platine dieser Fassung getan werden kann:

- **Ohne Infrarot-Sender:** R6, R19, R22 und R7 werden nicht bestückt oder wieder entfernt. Dann kann durch die Infrarot-LEDs und die Buchse J7 kein Strom fließen. Der Infrarot-Empfänger und alle anderen Funktionen sind nicht betroffen.
- **Mit kleinerer Reichweite:** R6 wird mit 39 Ω bestückt, R19, R21, R22 und R23 mit 27 Ω (Größe 1206, 0,5 W) und R7 mit 150 Ω (Größe 0603, 0,25 W). Im Fehlerfall fließen dann etwa 0,2 A, die LEDs führen weniger als 80 mA, und die Widerstände bleiben bei höchstens etwa 105 °C. Die Reichweite des Infrarot-Senders sinkt auf etwa 60 %.
- **Eine Sicherung lässt sich nicht nachrüsten**, ohne Leiterbahnen zu trennen: Die Widerstände sind an getrennten Stellen mit der 5-V-Leitung verbunden.

</details>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der aktuellen [Firmware dieser Fassung](firmware/README.md#deutsch) geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

</details>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“. Der Name dieser Variante lautet jetzt IR-RF-Controller Dev.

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
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt auf Buchsenleisten; zwei Buchsenleisten für die rechte Reihe erlauben die Reihenabstände 22,86 mm und 25,4 mm |
| Leiterplatte | 2 Kupferlagen, 93,98 × 93,98 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C; eine Versorgung von mindestens 5 V ist Voraussetzung; Aufdruck „Min. Supply: V:5 A:1.5“ |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot | vier Infrarot-LEDs auf der Platine (zwei IR333-A, zwei TSAL6400), 3,5-mm-Buchse für einen externen Infrarot-Sender, Empfänger TSOP4838 |
| DMX512 | zwei Bausteine ISO3088, galvanisch getrennt über den DC/DC-Wandler B0505S-1WR3 |
| Relais | SRD-05VDC-SL-C, Wechselkontakt an einer 3-poligen Klemme; Aufdruck „Relay: max 30 V DC / 2 A“ |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V. Die Buchse führt keine Daten. |
| J2, J3, J11 | Buchsenleisten, je 19 Pin | Steckplatz für das ESP32 DevKitC. J3 und J11 liegen parallel für die beiden Reihenabstände. |
| J4 | Stiftleiste, 5 Pin | Erweiterungsanschluss, siehe unten |
| J5 | SMA | Antenne 433 MHz |
| J6 | SMA | Antenne 868 MHz |
| J7 | 3,5-mm-Buchse | externer Infrarot-Sender, mit ESD-Schutzdiode |
| J8 | Klemme, 3 Pin | Relaiskontakt: COM, NO, NC |
| J9 | XLR, 3 Pin, Stecker | DMX IN (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| J10 | XLR, 3 Pin, Buchse | DMX OUT (gleiche Belegung) |
| JP1 | Stiftleiste, 3 Pin, mit Jumper | Auswahl für GPIO36, siehe unten |
| SW1 | Taster | Taster für die Firmware (Aufdruck „Button“) |
| SW2 | Schiebeschalter | DMX: TERM oder THRU, siehe unten |
| LED1 | LED | Betriebs-LED (PWR), über GPIO2 abschaltbar |
| LED5, LED6 | LED | Status-LEDs S1 und S2 |
| TP1 bis TP17 | Testpunkte | Messpunkte für Signale und Versorgungen |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf) zeigt alle Bezeichner.

### Erweiterungsanschluss J4

| Stift | Aufdruck | Signal | Schaltung |
|---|---|---|---|
| 1 | 3V3 | 3,3 V | rückstellende Sicherung SMD0805P020TF (200 mA Haltestrom), ESD-Schutzdiode |
| 2 | GND | Masse | |
| 3 | TX | GPIO1 (TXD0), nur Ausgang | 220 Ω in Reihe, ESD-Schutzdiode |
| 4 | IO36 | Eingang zu GPIO36, nur wenn JP1 auf EXT steht | 220 Ω in Reihe, ESD-Schutzdiode |
| 5 | GND | Masse | |

**J4 ist ein 3,3-V-Anschluss.** An keinen Stift dürfen 5 V oder eine höhere Spannung gelegt werden. Zubehör, das aus Stift 1 versorgt wird, darf höchstens etwa 0,1 A aufnehmen, weil der Haltestrom der Sicherung mit der Temperatur sinkt (0,14 A bei 50 °C, 0,12 A bei 60 °C).

GPIO1 ist auch mit dem USB-Seriell-Wandler des DevKits verbunden. Stift 3 gibt deshalb dieselben Daten aus wie die serielle Schnittstelle des DevKits. Das Aufspielen der Firmware über den USB-Anschluss des DevKits bleibt möglich. Hinweise zum Startverhalten stehen im Abschnitt „Hinweise für die Firmware“.

### Jumper JP1 (GPIO36)

| Stellung | Aufdruck | Wirkung |
|---|---|---|
| Stifte 2 und 3 | 5V | GPIO36 misst die 5-V-Versorgung über einen Spannungsteiler 150 kΩ / 100 kΩ. Bei 5,0 V liegen 2,0 V am Pin (Faktor 2,5). Gemessen wird hinter der Sicherung F1. |
| Stifte 1 und 2 | EXT | GPIO36 ist mit J4 Stift 4 verbunden. Der Spannungsteiler ist abgetrennt. |
| ohne Jumper | | GPIO36 ist offen. |

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C (J1) mit 5 V versorgt. Die Buchse meldet sich mit 5,1 kΩ an CC1 und CC2 als Verbraucher an.
- Hinter der Buchse liegen eine rückstellende Sicherung (1812L200/16GR, 2 A Haltestrom) und eine Schutzdiode SMF5.0A.
- Ein synchroner Abwärtswandler LMR51610YDBVR (U10, Schaltfrequenz 1,1 MHz) mit einer Spule von 3,3 µH (L1) erzeugt die 3,3 V der Platine. Ein Teiler aus 15 kΩ und 4,7 kΩ mit einem Vorwärtskondensator von 3,3 nF (C0G) stellt die Ausgangsspannung ein. Die berechnete Ausgangsspannung beträgt nominal 3,353 V und liegt mit allen Toleranzen zwischen 3,204 V und 3,542 V. Bei der vollen Last von 0,47 A beträgt die berechnete Verlustleistung von U10 0,24 W.
- Eine Versorgung von mindestens 5 V ist Voraussetzung für die Platine. Fällt die Spannung am Wandler bei einer Last von 0,47 A unter etwa 4,7 V bis 4,9 V, senkt der Wandler seine Schaltfrequenz. Das ist das vorgesehene Verhalten des Bauteils.
- Das DevKit wird über seinen 3,3-V-Pin versorgt. Ein Schalter LM66100 dazwischen sperrt den Rückstrom vom DevKit zur Platine. Der 5-V-Pin des DevKits ist nicht angeschlossen. Ist nur der USB-Anschluss des DevKits verbunden, sind die übrigen Teile der Platine nicht versorgt.
- Die DMX-Bausteine werden über den DC/DC-Wandler B0505S-1WR3 und den Spannungsregler TLV76750 galvanisch getrennt versorgt.

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- **J9 DMX IN** (XLR-Stecker) ist mit dem Baustein U8 verbunden. **J10 DMX OUT** (XLR-Buchse) ist mit dem Baustein U7 verbunden.
- Beide Bausteine sind über den DC/DC-Wandler B0505S-1WR3 und den Spannungsregler TLV76750 versorgt und galvanisch von der übrigen Platine getrennt (Aufdruck „DMX galvanically isolated“).
- Jede Datenleitung hat einen Widerstand von 10 Ω in Reihe zum Baustein. An jedem Anschluss liegt eine Schutzdiode PSM712.
- Die Bausteine haben eingebaute Fail-safe-Eingänge. Externe Widerstände für die Ruhelage gibt es nicht.
- Beim Start halten Widerstände nach GND die DE-Leitungen beider Bausteine auf low. Beide Bausteine empfangen dann und senden nicht.

### Schalter SW2

| Stellung | Aufdruck | Wirkung |
|---|---|---|
| TERM | „&lt;TERM“ | Die Anschlüsse sind getrennt. DMX IN ist mit 120 Ω abgeschlossen (zwei Widerstände 240 Ω parallel). DMX OUT ist ein eigener Ausgang. |
| THRU | „THRU>“ | A und B von DMX IN sind direkt mit A und B von DMX OUT verbunden. Es gibt keinen Abschlusswiderstand. Der Weg von Buchse zu Buchse führt durch keinen Widerstand. |

In Stellung THRU sind beide Bausteine mit derselben Leitung verbunden. Eine Sperre in der Hardware, die das Senden in dieser Stellung verhindert, gibt es nicht. Die Firmware kann die Stellung des Schalters nicht lesen. In Stellung THRU darf die Platine nicht senden: In der veröffentlichten Firmware muss der Schalter „DMX OUT transmitter“ dann aus bleiben.

</details>

<a name="pin-belegung-esp32-devkitc" id="pin-belegung-esp32-devkitc"></a>

<details>
<summary><b>Pin-Belegung (ESP32 DevKitC)</b></summary>

Diese Belegung steht auch auf der Platine (Aufdruck „GPIO (ESPHome)“).

| GPIO | Funktion | Hinweis |
|---|---|---|
| 1 | J4 Stift 3 (TX) | TXD0, auch am USB-Seriell-Wandler des DevKits |
| 2 | Betriebs-LED (PWR) | Strapping-Pin, 100 kΩ nach GND |
| 3 | RXD0 | mit dem USB-Seriell-Wandler des DevKits verbunden; die veröffentlichte Firmware verwendet ihn nur als Empfangsleitung der UART0 (siehe [README der Firmware](firmware/README.md#deutsch)) |
| 4 | DMX IN DE (U8) | 10 kΩ nach GND |
| 5 | CS 433 MHz | Strapping-Pin, 10 kΩ nach 3,3 V |
| 12 | DMX OUT DE (U7) | Strapping-Pin (MTDI), 10 kΩ nach GND; die Firmware hält ihn auf low, bis der Sender eingeschaltet wird |
| 13 | Infrarot-Sender | |
| 14 | Status-LED S1 | |
| 15 | Status-LED S2 | Strapping-Pin (MTDO), steuert die Startmeldungen |
| 16 | DMX OUT RX (U7) | 10 kΩ nach 3,3 V; von der Firmware nicht verwendet |
| 17 | DMX IN TX (U8) | von der Firmware nicht verwendet, DMX IN empfängt nur |
| 18 | SPI SCK | beide Funkmodule |
| 19 | SPI MISO | beide Funkmodule |
| 21 | CS 868 MHz | 10 kΩ nach 3,3 V |
| 22 | DMX OUT TX (U7) | |
| 23 | SPI MOSI | beide Funkmodule |
| 25 | GDO0 868 MHz | |
| 26 | GDO2 868 MHz | |
| 27 | Relais | |
| 32 | GDO0 433 MHz | |
| 33 | GDO2 433 MHz | |
| 34 | DMX IN RX (U8) | nur Eingang, 10 kΩ nach 3,3 V |
| 35 | Infrarot-Empfänger | nur Eingang |
| 36 | Messung 5 V oder Eingang J4 Stift 4 (über JP1) | nur Eingang, Errata, siehe unten |
| 39 | Taster SW1 | nur Eingang, 10 kΩ nach 3,3 V, 100 nF, Errata, siehe unten |
| 0 | nicht belegt | Strapping-Pin |

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Startmeldungen an J4 Stift 3:** Nach jedem Reset gibt der ROM-Lader des ESP32 Text auf GPIO1 aus (115200 Baud, 8N1, Ruhepegel high). Das geschieht, solange GPIO15 beim Start high ist. GPIO15 steuert die Status-LED S2, und sein Pegel beim Start ist nicht sicher; mit den Meldungen ist deshalb zu rechnen. Auch der Bootloader schreibt seine Meldungen auf GPIO1, und nach einem Absturz erscheint dort der Fehlerbericht. Ein Gerät an J4 Stift 3 muss diese Zeichen dulden. Damit die Firmware den Stift im Betrieb selbst nutzen kann, muss die serielle Ausgabe des Loggers abgeschaltet sein (in ESPHome `logger:` mit `baud_rate: 0`, wie in der veröffentlichten Konfiguration). Die Meldungen beim Start bleiben trotzdem.
- **GPIO36 und GPIO39 (Errata des ESP32):** Laut Errata des ESP32 (Version 3.1, Abschnitt GPIO-3.11) werden die Eingänge GPIO36 und GPIO39 für etwa 80 ns auf low gezogen, wenn bestimmte interne Baugruppen eingeschaltet werden (SAR-ADC, auch durch das WLAN). Abhilfe laut Espressif: Der SAR-ADC bleibt dauerhaft eingeschaltet. Ein ADC-Sensor in ESPHome hält den SAR-ADC ab dem Start eingeschaltet.
  - **Taster an GPIO39:** Der Eingang wird ohne Interrupt abgefragt (`use_interrupt: false`) und entprellt (`delayed_on_off: 30ms`). Ein Impuls von 80 ns löst dann keinen Tastendruck aus.
  - **GPIO36 in Stellung EXT:** Wird J4 Stift 4 als digitaler Eingang benutzt, muss die Firmware den SAR-ADC dauerhaft eingeschaltet halten.
  - DMX ist auf dieser Fassung nicht an GPIO36 oder GPIO39 angeschlossen.
- **Messung der 5-V-Versorgung (JP1 auf 5V):** ADC-Sensor an GPIO36 mit dem Messbereich bis etwa 2,45 V (in ESPHome `attenuation: 12db`) und dem Faktor 2,5. Der Messwert enthält die Fehler des ADC des ESP32 und die Toleranz der Widerstände (1 %).
- **GPIO34 bis GPIO39** sind nur Eingänge und haben keine internen Pull-up- oder Pull-down-Widerstände.
- **DMX:** Empfang an DMX IN über GPIO34, Senden an DMX OUT über GPIO22 mit DE an GPIO12. In Stellung THRU des Schalters darf die Firmware über keinen der beiden Bausteine senden. In der veröffentlichten Konfiguration ist der Sender von DMX OUT nach jedem Start aus und wird mit dem Schalter „DMX OUT transmitter“ eingeschaltet (siehe die [README der Firmware](firmware/README.md#deutsch)).

</details>

<a name="änderungen-gegenüber-v25" id="änderungen-gegenüber-v25"></a>

## Änderungen gegenüber V2.5.0

- Getrennte DMX-Anschlüsse für Eingang und Ausgang mit je einem eigenen Baustein ISO3088. Bisher teilten sich beide XLR-Anschlüsse einen Baustein.
- Schalter für DMX mit den Stellungen TERM und THRU.
- Spannungsregler TLV76750 für die isolierte 5-V-Versorgung beider DMX-Bausteine.
- Synchroner Abwärtswandler LMR51610 mit einer Spule von 3,3 µH für die 3,3-V-Versorgung, anstelle eines Linearreglers AMS1117-3.3.
- Sicherung (2 A Haltestrom) und Schutzdiode am USB-C-Eingang.
- Messung der 5-V-Versorgung an GPIO36. Der Jumper JP1 wählt zwischen dieser Messung und einem Eingang am Erweiterungsanschluss J4.
- Erweiterungsanschluss J4 neu belegt: 3,3 V, GND, TX (GPIO1), IO36 (über JP1), GND. Jeder Signalstift und der 3,3-V-Stift haben eine ESD-Schutzdiode. Der 3,3-V-Stift wird über eine rückstellende Sicherung (200 mA Haltestrom) versorgt.
- ESD-Schutzdiode an der 3,5-mm-Buchse für einen externen Infrarot-Sender.
- Geänderte GPIO-Belegung, siehe die Tabelle unten.

**Zubehör:** Die Achsen der Antennenbuchse J6 und der 3,5-mm-Buchse J7 liegen 8,89 mm auseinander. Der Fuß der Antenne an J6 und der Stecker an J7 dürfen deshalb zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Der Wert ist aus den Bohrdaten dieser Fassung gerechnet.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Dev_V2.6.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.6.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Dev_V2.6.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.6.0_schematic_overview_A3.pdf)) Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, Bestückungsplan mit allen Bezeichnern ([`Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.6.0_top.pdf)), siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration; die Firmware lässt sich übersetzen, auf dieser Fassung der Platine wurde sie noch nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
