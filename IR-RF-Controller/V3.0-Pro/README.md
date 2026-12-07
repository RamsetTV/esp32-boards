# IR-RF-Controller Pro V3.0

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../images/IR-RF-Controller-Pro_V3.0_3d.png" alt="3D view of the IR-RF-Controller Pro, revision V3.0" width="640">

*3D view of the design.*

Pro V3.0 (V3 Pro for short) is a variant of the [IR-RF-Controller](../README.md). It has the same functions as [V2.6](../V2.6/README.md). Instead of the plug-in DevKit it carries a soldered ESP32-S3-WROOM-1-N8 module. In addition it has a network port (LAN) with Power over Ethernet (PoE). Firmware updates are possible through the USB-C port of the board.

## Differences from V2.6

| Item | V2.6 | V3 Pro |
|---|---|---|
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32-S3-WROOM-1-N8, soldered |
| LAN | no | W5500, 10/100 Mbit/s, RJ45 socket |
| Power over Ethernet | no | IEEE 802.3af |
| USB-C | supply only | supply and data (firmware through USB) |
| Supply protection | fuse (2 A hold current) and protection diode | one electronic fuse each for USB and PoE, protection diode |
| BOOT button | on the DevKit | on the board |
| Expansion header J4 | 3.3 V through a fuse (200 mA hold current), TX, input IO36 through JP1 | 3.3 V through a fuse (200 mA hold current), TX and RX (UART0) |
| Measurement of the 5 V supply | through jumper JP1 | not available |
| Copper layers | 2 | 4 |

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8 (8 MB flash, no PSRAM) |
| PCB | 4 copper layers, 94 × 94 mm, all parts on the top side |
| Power supply | 5 V through USB-C (printed on the board: "Min. Supply: V:5 A:1.5") or PoE through the RJ45 socket |
| LAN | W5500 on SPI, 10/100 Mbit/s with auto-negotiation, RJ45 socket HY931147C |
| PoE | module DP9900MTB-5V1.8A (IEEE 802.3af, output 5 V) |
| Radio | two modules E07-400MM10S (433 MHz) and E07-900MM10S (868 MHz) with CC1101, one SMA antenna connector each |
| Infrared | four infrared LEDs on the board (two IR333-A, two TSAL6400), 3.5 mm socket for an external infrared transmitter, receiver TSOP4838 |
| DMX512 | two ISO3088 transceivers, galvanically isolated through the DC/DC converter B0505S-1WR3; same design as V2.6 |
| Relay | SRD-05VDC-SL-C, changeover contact on a 3-pin terminal; printed on the board: "Relay: max 30 V DC / 2 A" |

## Power supply

- The board is supplied either through USB-C or through PoE. Both sources may be connected at the same time.
- Each source has its own electronic fuse TPS259470A. It switches off at overvoltage and blocks reverse current into the source.
- PoE has priority: as soon as the fuse of the PoE branch is switched on, it disconnects the USB branch. No firmware is needed for this.
- A buck converter SY8089 generates the 3.3 V of the board.
- The USB-C input has a protection diode SMAJ15CA, the input of the PoE module a protection diode SMBJ58CA.

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J4 | pin header, 5 pins | Expansion header, see below |
| J5 | SMA | Antenna 433 MHz |
| J6 | SMA | Antenna 868 MHz |
| J7 | 3.5 mm socket | External infrared transmitter, with ESD protection diode |
| J8 | terminal, 3 pins | Relay contact: COM, NO, NC |
| J9 | XLR, 3 pins, male | DMX IN (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| J10 | XLR, 3 pins, female | DMX OUT (same assignment) |
| J12 | RJ45 | LAN and PoE (printed "LAN / PoE") |
| SW1 | push button | Push button for the firmware (printed "Button") |
| SW2 | push button | BOOT (GPIO0) |
| SW3 | slide switch | DMX: TERM or THRU, as on V2.6 |
| LED1 | LED | Power LED (PWR), can be switched off through GPIO48 |
| LED5, LED6 | LED | Status LEDs S1 and S2 |
| TP1 to TP19 | test points | Measuring points for signals and supplies |

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller-Pro_V3.0_top.pdf) shows all designators.

### Expansion header J4

| Pin | Printed | Signal | Circuit |
|---|---|---|---|
| 1 | 3V3 | 3.3 V | resettable fuse SMD0805P020TF (200 mA hold current), ESD protection |
| 2 | GND | Ground | |
| 3 | TX | GPIO43 (TXD0) | 220 Ω in series, ESD protection |
| 4 | RX | GPIO44 (RXD0) | 220 Ω in series, ESD protection |
| 5 | GND | Ground | |

The ESD protection on J4 is an SRV05-4 device.

**J4 is a 3.3 V connector.** No pin may receive 5 V or a higher voltage. An accessory that is supplied from pin 1 may draw at most about 0.1 A, because the hold current of the fuse decreases with the temperature (0.14 A at 50 °C, 0.12 A at 60 °C).

## DMX

The DMX part has the same design as on V2.6: separate ports DMX IN (J9, transceiver U16) and DMX OUT (J10, transceiver U7), voltage regulator TLV76750, 10 Ω series resistors, PSM712 protection diodes and switch SW3 with the positions TERM and THRU. The description is on the [page of V2.6](../V2.6/README.md#dmx).

In the THRU position both transceivers are connected to the same line. There is no hardware lock. The firmware cannot read the position of the switch. In the THRU position the board must not send: in the published firmware the switch "DMX OUT Sender" must stay off.

## Pin assignment (ESP32-S3)

This assignment is also printed on the board ("GPIO (ESPHome)").

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button (SW2) | strapping pin, 10 kΩ to 3.3 V |
| 1 | Infrared receiver | |
| 2 | GDO2 433 MHz | |
| 4 | CS 433 MHz | 10 kΩ to 3.3 V |
| 5 | SPI MOSI | both radio modules |
| 6 | Push button SW1 | 10 kΩ to 3.3 V |
| 7 | GDO0 868 MHz | |
| 8 | DMX IN TX (U16) | not used by the firmware, DMX IN only receives |
| 9 | LAN RST (W5500) | 10 kΩ to 3.3 V |
| 10 | LAN CS (W5500) | |
| 11 | LAN MOSI (W5500) | |
| 12 | LAN SCK (W5500) | |
| 13 | LAN MISO (W5500) | |
| 14 | LAN INT (W5500) | 10 kΩ to 3.3 V |
| 15 | GDO2 868 MHz | |
| 16 | CS 868 MHz | 10 kΩ to 3.3 V |
| 17 | DMX IN RX (U16) | 10 kΩ to 3.3 V |
| 18 | DMX IN DE (U16) | 10 kΩ to GND |
| 19 | USB D− | |
| 20 | USB D+ | |
| 21 | Relay | |
| 35 | DMX OUT TX (U7) | |
| 36 | DMX OUT DE (U7) | 10 kΩ to GND; the firmware keeps it low until the transmitter is switched on |
| 37 | DMX OUT RX (U7) | 10 kΩ to 3.3 V; not used by the firmware |
| 38 | Status LED S1 | |
| 39 | Status LED S2 | |
| 40 | SPI MISO | both radio modules |
| 41 | SPI SCK | both radio modules |
| 42 | GDO0 433 MHz | |
| 43 | J4 pin 3 (TX) | TXD0 |
| 44 | J4 pin 4 (RX) | RXD0 |
| 47 | Infrared transmitter | |
| 48 | Power LED (PWR) | 100 kΩ to GND |
| 3, 45, 46 | not used | strapping pins, not connected |

## Notes for the firmware

- **Module:** GPIO35, GPIO36 and GPIO37 are free only on modules with quad flash and without octal PSRAM. The board is designed for the ESP32-S3-WROOM-1-N8. Modules with octal PSRAM (for example N8R8 or N16R8) do not match this assignment.
- **Download mode through USB-C:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode. Without the button pressed it starts normally. This procedure is derived from the circuit and not yet tested on a board.
- **Start-up messages on J4 pin 3:** the strapping pins GPIO3, GPIO45 and GPIO46 are not connected. In this state the ROM loader outputs messages at every start (115200 baud). J4 pin 3 is connected to TXD0 (GPIO43). A device on J4 pin 3 must tolerate these messages at start-up. The published configuration outputs the log of the firmware through the USB-C port, not through J4.
- **LAN:** W5500 on its own SPI: CS 10, SCK 12, MOSI 11, MISO 13, INT 14, RST 9.
- **DMX:** reception on DMX IN through GPIO17, sending on DMX OUT through GPIO35 with DE on GPIO36. In the THRU position of the switch the firmware must not send through either transceiver. In the published configuration the transmitter of DMX OUT is off after every start and is switched on with the switch "DMX OUT Sender" (see the [README of the firmware](firmware/README.md)).
- The ESP32 errata on GPIO36 and GPIO39 does not apply to the ESP32-S3.
- There is no measurement of the 5 V supply on this revision. All ADC-capable pins except the strapping pin GPIO3 are in use.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Pro_V3.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Pro_V3.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Pro_V3.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Pro_V3.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, assembly drawing with all designators ([`Assembly_IR-RF-Controller-Pro_V3.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Pro_V3.0_top.pdf)), see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware images; the firmware compiles but has not been run on this board revision |
