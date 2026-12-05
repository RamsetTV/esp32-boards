# IR-RF-Controller

*Deutsche Fassung: [README.de.md](README.de.md)*

The IR-RF-Controller controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. The ESP32 DevKitC module (38 pins) is plugged into socket strips on the board. The board is supplied with 5 V through USB-C.

<p>
  <img src="images/IR-RF-Controller_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller, revision V1.1" width="53%">
  <img src="images/IR-RF-Controller_V1.2_3d.png" alt="3D view of the IR-RF-Controller, revision V1.2" width="45%">
</p>

*Left: photo of revision V1.1 with the ESP32 module and the antennas. Right: 3D view of revision V1.2 (design revision, shown without the ESP32 module). V1.2 differs from V1.1 in the value of R7 and in the antenna tracks.*

**Prototype, work in progress.** Only revision V1.1 is verified in hardware (partly). V1.1 has faults. They are listed below and are corrected in the newer revisions. All newer revisions are design revisions and have not been tested in hardware.

## Features

| Feature | | Note |
|---|:---:|---|
| WiFi | ✅ | 2.4 GHz, provided by the ESP32 module |
| Bluetooth | ✅ | provided by the ESP32 module; ESPHome can use it as a Bluetooth proxy |
| Radio 433 MHz | ✅ | CC1101 module with its own antenna connector |
| Radio 868 MHz | ✅ | second CC1101 module with its own antenna connector |
| DMX512 | ✅ | galvanically isolated; XLR connectors for input and output; the board either sends or receives |
| Infrared transmitter | ✅ | three infrared LEDs on the board and a 3.5 mm socket for an external infrared transmitter |
| Infrared receiver | ✅ | used to learn the codes of remote controls |
| Relay output | ✅ | changeover contact (COM, NO, NC) on a 3-pin terminal; only for low voltage up to 24 V |
| Push button | ✅ | |
| Expansion header | ✅ | J4: three GPIOs and 3.3 V |
| Power supply via USB-C | ✅ | 5 V through the onboard USB-C port (supply only); firmware updates through the USB port of the DevKit |
| LAN / PoE | ❌ | planned for the variant V3 Pro (design revision) |
| Thread | ❌ | |
| Outputs for addressable LED strips | ❌ | |
| Voltage, current and power measurement | ❌ | |
| Temperature sensor | ❌ | |
| Fan connector | ❌ | |
| Microphone connector | ❌ | |
| Motion sensor connector | ❌ | |
| Power supply 12–24 V | ❌ | |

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
| V3 Pro | 2026-11-25 | design revision | (coming soon) | variant with ESP32-S3, LAN and PoE |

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
- The manufacturing data of the design revisions are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The revisions V1.x and V2.x are two development lines. V1.3 continues the line of V1.1. V2.0 is a reworked design that starts from V1.3.
- The technical documentation in `docs/` describes V1.2 and lists the differences from V1.1.
- The 3D-printed enclosure is in the folder [`enclosure/`](enclosure/).
- Firmware (ESPHome configuration) and the soldering and commissioning guide: (coming soon)
- The documents are currently in German.
