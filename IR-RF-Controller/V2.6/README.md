# IR-RF-Controller V2.6

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../images/IR-RF-Controller_V2.6_3d.png" alt="3D view of the IR-RF-Controller, revision V2.6" width="640">

*3D view of the design, shown without the ESP32 DevKit.*

V2.6 is the revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. It has two separate DMX ports: DMX IN and DMX OUT. A switch connects both ports to one loop-through line, or separates them and terminates the input.

## Changes from V2.5

- Separate DMX ports for input and output, each with its own ISO3088 transceiver. Before, both XLR connectors shared one transceiver.
- Switch for DMX with the positions TERM and THRU.
- Voltage regulator TLV76750 for the isolated 5 V supply of both DMX transceivers.
- Synchronous buck converter LMR51610 with a 3.3 µH inductor for the 3.3 V supply, instead of a linear regulator AMS1117-3.3.
- Fuse (2 A hold current) and protection diode at the USB-C input.
- Measurement of the 5 V supply on GPIO36. Jumper JP1 selects between this measurement and an input on the expansion header J4.
- Expansion header J4 with a new pin assignment: 3.3 V, GND, TX (GPIO1), IO36 (through JP1), GND. Each signal pin and the 3.3 V pin have an ESD protection diode. The 3.3 V pin is supplied through a resettable fuse (200 mA hold current).
- ESD protection diode at the 3.5 mm socket for an external infrared transmitter.
- Changed GPIO assignment, see the table below.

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

## Power supply

- The board is supplied with 5 V through USB-C (J1). The connector identifies itself as a sink with 5.1 kΩ on CC1 and CC2.
- Behind the connector there are a resettable fuse (1812L200/16GR, 2 A hold current) and a protection diode SMF5.0A.
- A synchronous buck converter LMR51610YDBVR (U10, switching frequency 1.1 MHz) with a 3.3 µH inductor (L1) generates the 3.3 V of the board. A divider of 15 kΩ and 4.7 kΩ with a feed-forward capacitor of 3.3 nF (C0G) sets the output voltage. The calculated output voltage is 3.353 V nominal and between 3.204 V and 3.542 V with all tolerances. At the full load of 0.47 A the calculated power loss of U10 is 0.24 W.
- A supply of at least 5 V is a prerequisite for the board. If the voltage at the converter falls below about 4.7 V to 4.9 V at a load of 0.47 A, the converter lowers its switching frequency. This is the intended behaviour of the component.
- The DevKit is supplied through its 3.3 V pin. A LM66100 switch between them blocks reverse current from the DevKit to the board. The 5 V pin of the DevKit is not connected. If only the USB port of the DevKit is connected, the other parts of the board are not supplied.
- The DMX transceivers are supplied with galvanic isolation through the DC/DC converter B0505S-1WR3 and the voltage regulator TLV76750.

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

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller_V2.6_top.pdf) shows all designators.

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

## DMX

- **J9 DMX IN** (male XLR) is connected to transceiver U8. **J10 DMX OUT** (female XLR) is connected to transceiver U7.
- Both transceivers are supplied through the DC/DC converter B0505S-1WR3 and the voltage regulator TLV76750, and are galvanically isolated from the rest of the board (printed "DMX galvanically isolated").
- Each data line has a 10 Ω resistor in series to the transceiver. Each port has a PSM712 protection diode.
- The transceivers have built-in fail-safe inputs. There are no external bias resistors.
- At start-up, resistors to GND hold the DE lines of both transceivers low. Both transceivers then receive and do not send.

### Switch SW2

| Position | Printed | Effect |
|---|---|---|
| TERM | "<TERM" | The ports are separate. DMX IN is terminated with 120 Ω (two 240 Ω resistors in parallel). DMX OUT is a separate output. |
| THRU | "THRU>" | A and B of DMX IN are connected directly to A and B of DMX OUT. There is no termination resistor. The path from connector to connector passes through no resistor. |

In the THRU position both transceivers are connected to the same line. There is no hardware lock that prevents sending in this position. The firmware cannot read the position of the switch. In the THRU position the board must not send: in the published firmware the switch "DMX OUT Sender" must stay off.

## Pin assignment (ESP32 DevKitC)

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

## Notes for the firmware

- **Start-up messages on J4 pin 3:** after every reset the ROM loader of the ESP32 outputs text on GPIO1 (115200 baud, 8N1, idle level high). This happens as long as GPIO15 is high at start-up. GPIO15 drives status LED S2, and its level at start-up is not certain, so the messages must be expected. The bootloader also writes its messages to GPIO1, and after a crash the error report appears there. A device on J4 pin 3 must tolerate these characters. For the firmware to use the pin itself during operation, the serial output of the logger must be switched off (in ESPHome `logger:` with `baud_rate: 0`, as in the published configuration). The messages at start-up remain.
- **GPIO36 and GPIO39 (ESP32 errata):** according to the ESP32 errata (version 3.1, section GPIO-3.11) the inputs GPIO36 and GPIO39 are pulled low for about 80 ns when certain internal blocks are switched on (SAR ADC, also by Wi-Fi). Workaround according to Espressif: the SAR ADC is kept switched on permanently. An ADC sensor in ESPHome keeps the SAR ADC switched on from start-up.
  - **Push button on GPIO39:** the input is read without an interrupt (`use_interrupt: false`) and debounced (`delayed_on_off: 30ms`). A pulse of 80 ns then does not trigger a button press.
  - **GPIO36 in position EXT:** if J4 pin 4 is used as a digital input, the firmware must keep the SAR ADC switched on permanently.
  - On this revision DMX is not connected to GPIO36 or GPIO39.
- **Measurement of the 5 V supply (JP1 set to 5V):** ADC sensor on GPIO36 with the measuring range up to about 2.45 V (in ESPHome `attenuation: 12db`) and the factor 2.5. The value includes the errors of the ESP32 ADC and the tolerance of the resistors (1 %).
- **GPIO34 to GPIO39** are inputs only and have no internal pull-up or pull-down resistors.
- **DMX:** reception on DMX IN through GPIO34, sending on DMX OUT through GPIO22 with DE on GPIO12. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after every start and is switched on with the switch "DMX OUT Sender" (see the [README of the firmware](firmware/README.md)).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller_V2.6_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.6_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller_V2.6_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.6_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, assembly drawing with all designators ([`Assembly_IR-RF-Controller_V2.6_top.pdf`](manufacturing/Assembly_IR-RF-Controller_V2.6_top.pdf)), see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware images; the firmware compiles but has not been run on this board revision |
