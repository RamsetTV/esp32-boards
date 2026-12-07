# IR-RF-Controller

*Deutsche Fassung: [README.de.md](README.de.md)*

The IR-RF-Controller controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. The ESP32 DevKitC module (38 pins) is plugged into socket strips on the board. The board is supplied with 5 V through USB-C. From revision V2.6 the board has separate DMX ports for input and output. The variant IR-RF-Controller Pro V3.0 (V3 Pro for short) carries a soldered ESP32-S3 module instead of the plug-in DevKit and additionally has a network port with Power over Ethernet.

<p>
  <img src="images/IR-RF-Controller_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller, revision V1.1" width="53%">
  <img src="images/IR-RF-Controller_V1.2_3d.png" alt="3D view of the IR-RF-Controller, revision V1.2" width="45%">
</p>

*Left: photo of revision V1.1 with the ESP32 module and the antennas. Right: 3D view of revision V1.2 (design revision, shown without the ESP32 module). V1.2 differs from V1.1 in the value of R7 and in the antenna tracks. 3D views of V2.6 and V3 Pro are on the pages of these revisions.*

**Prototype, work in progress.** Only revision V1.1 is verified in hardware (partly). V1.1 has faults. They are listed below and are corrected in the newer revisions. All newer revisions are design revisions.

## Features

| Feature | V1.1 to V2.5 | V2.6 | V3 Pro |
|---|:---:|:---:|:---:|
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32 DevKitC (38 pins), plug-in | ESP32-S3-WROOM-1-N8, soldered |
| Copper layers of the PCB | 2 | 2 | 4 |
| WiFi (2.4 GHz, through the ESP32 module) | ✅ | ✅ | ✅ |
| Bluetooth (through the ESP32 module; ESPHome can use it as a Bluetooth proxy) | ✅ | ✅ | ✅ |
| Radio 433 MHz (CC1101 module with its own antenna connector) | ✅ | ✅ | ✅ |
| Radio 868 MHz (second CC1101 module with its own antenna connector) | ✅ | ✅ | ✅ |
| DMX512, galvanically isolated, XLR connectors | ✅ input and output; the board either sends or receives | ✅ separate ports DMX IN and DMX OUT, each with its own transceiver | ✅ same as V2.6 |
| Switch for DMX: loop-through (THRU) or termination (TERM) | ❌ | ✅ | ✅ |
| Infrared transmitter with infrared LEDs on the board | ✅ | ✅ four LEDs | ✅ four LEDs |
| 3.5 mm socket for an external infrared transmitter | ✅ | ✅ with ESD protection diode | ✅ with ESD protection diode |
| Infrared receiver (for learning the codes of remote controls) | ✅ | ✅ | ✅ |
| Relay output: changeover contact (COM, NO, NC) on a 3-pin terminal, low voltage only | ✅ up to 24 V | ✅ printed on the board: max 30 V DC / 2 A | ✅ printed on the board: max 30 V DC / 2 A |
| Push button | ✅ | ✅ | ✅ |
| Expansion header J4 (3.3 V connector) | ✅ three GPIOs and 3.3 V | ✅ 3.3 V through a fuse, one output (TX), one input (EXT), ESD protection | ✅ 3.3 V through a fuse, UART (TX, RX), ESD protection |
| Power supply via USB-C (5 V) | ✅ supply only | ✅ supply only, with fuse and protection diode; a supply of at least 5 V is required | ✅ with electronic fuse |
| 3.3 V supply of the board | linear regulator AMS1117-3.3 | buck converter LMR51610 | buck converter SY8089 |
| Firmware updates through USB | ✅ through the USB port of the DevKit | ✅ through the USB port of the DevKit | ✅ through the USB-C port of the board |
| Measurement of the 5 V supply | ❌ | ✅ selected with jumper JP1 | ❌ |
| LAN | ❌ | ❌ | ✅ 10/100 Mbit/s |
| Power over Ethernet | ❌ | ❌ | ✅ IEEE 802.3af |
| Thread | ❌ | ❌ | ❌ |
| Outputs for addressable LED strips | ❌ | ❌ | ❌ |
| Current and power measurement | ❌ | ❌ | ❌ |
| Temperature sensor | ❌ | ❌ | ❌ |
| Fan connector | ❌ | ❌ | ❌ |
| Microphone connector | ❌ | ❌ | ❌ |
| Motion sensor connector | ❌ | ❌ | ❌ |
| Power supply 12–24 V | ❌ | ❌ | ❌ |

The values for V2.6 and V3 Pro are design values. Connectors, pin assignment and notes are on the pages [V2.6](V2.6/README.md) and [V3 Pro](V3.0-Pro/README.md).

## Revisions

| Revision | Date | Status | Available here | Changes and known issues |
|---|---|---|---|---|
| **V1.1** | 2026-11-02 | **hardware-verified revision (partly)** | schematic, manufacturing data (Gerber, BOM, CPL) | first revision; see "Known issues of V1.1" |
| V1.2 | 2026-11-08 | design revision | schematic, manufacturing data | R7 changed to 56 Ω; antenna tracks revised |
| V1.3 | 2026-11-18 | design revision | manufacturing data | larger text printed on the board; pin names of the ESP32 module printed on the board |
| V2.0 | 2026-11-20 | design revision | schematic, calculations, manufacturing data | infrared transmitter circuit redesigned; DMX transceiver changed to ISO3088; switching of the supply corrected; minimum load added for the isolated DC/DC converter |
| V2.1 | 2026-11-21 | design revision | schematic, supplement to the calculations, manufacturing data | infrared LEDs arranged in one row; infrared receiver moved; power LED can be switched off |
| V2.2 | 2026-11-22 | design revision | manufacturing data | 3.5 mm socket moved, so that its front face is level with the enclosure wall |
| V2.3 | 2026-11-22 | design revision | manufacturing data | USB-C port replaced by a longer type that reaches the enclosure wall |
| V2.4 | 2026-11-22 | design revision | manufacturing data | 3.5 mm socket replaced by another type |
| V2.5 | 2026-11-22 | design revision | manufacturing data | antenna connectors replaced by a longer type that can be fastened to the enclosure with a nut |
| [V2.6](V2.6/README.md) | 2026-12-06 | design | schematic, manufacturing data, firmware | separate DMX ports for input and output with a THRU / TERM switch; buck converter for the 3.3 V supply, minimum supply 5 V; fuse and protection diode at the USB-C input; measurement of the 5 V supply; expansion header J4 with a new pin assignment, fuse and ESD protection; ESD protection at the 3.5 mm socket; changed GPIO assignment; see the page of the revision |
| [V3 Pro](V3.0-Pro/README.md) (V3.0) | 2026-12-06 | design | schematic, manufacturing data, firmware | variant with a soldered ESP32-S3, LAN and PoE; DMX part as in V2.6; see the page of the revision |

## Known issues of V1.1

- **R7 (22 Ω) at the socket for an external infrared transmitter** is overloaded when the board transmits for a longer time. Use this socket only for short transmissions, or replace R7 with a resistor of 47 to 68 Ω (size 0603). Corrected from V1.2.
- **DMX transceiver ISO3082:** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s. In all tests so far, with short cables, it sent and received without errors. From V2.0 the design uses the ISO3088.
- **The power LED** is bright and cannot be switched off. From V2.1 it can be switched off.

## What has been tested on V1.1

- The revision has been operated with ESPHome. Radio, infrared and the DMX output have been used in this operation.
- Sending and receiving DMX512 between two boards has been tested. The test report is in the repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

## Notes on the files

- No schematic export of revision V1.1 is available. The schematic PDFs of V1.1 are derived from those of V1.2. Only the value of R7 and the version label were changed. The other changes of V1.2 affect only the PCB layout.
- `V1.1/manufacturing/` contains two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro. They list all 67 parts, including the 16 through-hole parts, with the manufacturer part numbers. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their CPL lists only the 51 SMD parts for machine assembly. For an order you need the Gerber archive, one BOM and one CPL.
- From V2.6 the folder `manufacturing/` contains two subfolders with the same file names: `JLCPCB/` with the files for the upload at JLCPCB, and `Other/` with the same board data for other manufacturers. In addition, the folder contains an assembly drawing with all designators, because not every designator is printed on the board. The README in the folder `manufacturing/` explains the differences.
- The manufacturing data of the design revisions are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The revisions V1.x and V2.x are two development lines. V1.3 continues the line of V1.1. V2.0 is a reworked design that starts from V1.3. V3 Pro is a variant of V2.6 with a soldered ESP32-S3, LAN and PoE.
- The technical documentation in `docs/` describes V1.2 and lists the differences from V1.1.
- The 3D-printed enclosure is in the folder [`enclosure/`](enclosure/). Print files for V2.6 and V3 Pro: (coming soon)
- From V2.6 the folder `firmware/` of the revision contains the ESPHome configuration and ready-made firmware images. The firmware compiles; it has not been run on these board revisions. Firmware for the older revisions and the soldering and commissioning guide: (coming soon)
- The documents are currently in German.
