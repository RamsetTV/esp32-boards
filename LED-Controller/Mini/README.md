# LED-Controller Mini

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED-Controller Mini controls up to two addressable LED strips with a supply voltage of 5 to 24 V. The firmware is WLED. The ESP32-S3 module (ESP32-S3-WROOM-1) is soldered onto the board. The firmware is installed through the onboard USB-C port. The board measures the supply voltage, the current and the temperature.

<img src="../images/LED-Controller-Mini_V2.6_3d.png" alt="3D view of the LED-Controller Mini, revision V2.6" width="640">

*3D view of revision V2.6 (design).*

**Prototype, work in progress.** No revision of the Mini has been tested in hardware. All revisions have the status design.

## Features

| Feature | | Note |
|---|:---:|---|
| Wi-Fi | ✅ | 2.4 GHz, provided by the soldered ESP32-S3 module |
| Outputs for addressable LED strips | ✅ | 2 outputs, each with its own Mini blade fuse; data lines with level shifter |
| Voltage, current and power measurement | ✅ | INA226 |
| Temperature sensor | ✅ | on the board |
| Microphone connector | ✅ | for an I2S microphone module (INMP441), for audio-reactive effects |
| Motion sensor connector | ✅ | PIR sensor at pin header J11 |
| Infrared receiver | ✅ | socket J4 for a plug-in receiver (TSOP4838), for a remote control |
| Push button | ✅ | BOOT button, also used as the button for WLED; additional RESET button |
| Expansion header | ✅ | J11: I2C, one GPIO, 3.3 V and 5 V |
| Power supply 5–24 V | ✅ | screw terminal and DC socket (5.5 × 2.1 mm, according to the part number), both with reverse polarity protection |
| Fan connector | ❌ | |
| Bluetooth | ❌ | WLED does not use it |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Radio 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrared transmitter | ❌ | |
| Relay output | ❌ | |
| Power supply via USB-C | ❌ | the onboard USB-C port is for firmware updates; it supplies only the control electronics and not the LED strips |

Board size: 94 × 61 mm.

A comparison with the other LED controllers (Nano, Lite, Max Eco and Max) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1](V2.1/README.md) | 2026-11-08 | design | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | oldest revision that is available: the first state (V2.0) with the corrections of the same day (separate measuring lines from the INA226 to the measuring resistor; capacitor C34 directly at the input of the 5 V converter) |
| [V2.2](V2.2/README.md) | 2026-11-21 | design | schematic, manufacturing data, firmware settings and firmware images | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current |
| [V2.3](V2.3/README.md) | 2026-11-22 | design | schematic, manufacturing data, firmware settings and firmware images | resistor R25 changed from 24 kΩ to 24.9 kΩ (5 V supply of the control electronics at 5.0 V instead of 5.17 V); 240 vias removed from the power areas; text printed on the board changed to the scheme of the Lite (larger text, fuse values printed, outputs also labelled on the bottom side) |
| [V2.4](V2.4/README.md) | 2026-11-22 | design | manufacturing data, firmware settings and firmware images | DC socket moved outward by 1.25 mm, so that its front face is level with the outer side of the enclosure wall |
| [V2.5](V2.5/README.md) | 2026-11-22 | design | manufacturing data, firmware settings and firmware images | longer onboard USB-C socket (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall |
| [V2.6](V2.6/README.md) | 2026-11-26 | design | manufacturing data, firmware settings and firmware images | microphone connectors moved by 3.81 mm, so that a round microphone module no longer covers the pin header J11 |

V2.6 is the current revision.

## Known issues

No revision has been tested in hardware. The points below come from the checks of the design and not from operation.

Open points of the current revision V2.6:

- **Three places with a small distance between a track and a solder pad.** The distance is 4.3 to 5.0 mil (0.11 to 0.13 mm) at U11 pin 3, Q1 pin 9 and U3 pin 14. This is above the manufacturer's minimum of 3.5 mil (0.09 mm), and the design rule check reports no error.
- **Name of the fuse holders in the placement file.** The fuse holders F1, F3 and F4 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.
- **Microphone module:** the two socket strips for the microphone have a row spacing of 7.62 mm. This spacing has not been verified on an INMP441 module.
- **Text on the bottom side:** the texts "Ausgang 1 - max. 5A" and "Ausgang 2 - max. 5A" each lie over four covered vias. The print can be slightly interrupted at these places.
- **Inductor L2 (from V2.2):** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.

Faults of older revisions that are corrected in a later revision:

- **V2.1: U12 (LM66100) does not block reverse current.** The enable pin of U12 is connected to ground. According to the datasheet, the part blocks reverse current only if this pin is connected to its output. Corrected from V2.2.
- **V2.1: the inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter (2.4 to 3.6 A). Corrected from V2.2.
- **V2.1 to V2.5: the microphone connectors are too close to the pin header J11.** A round INMP441 module would cover the pin header J11 by about 2 mm. The microphone module and plugs on pins 2 to 5 of J11 could then not be used at the same time. Pins 2 and 5 are also used for the motion sensor. Corrected from V2.6: the distance between a module with a diameter of 15 mm and plugs on J11 is 1.90 mm.

Limits that apply to all revisions:

- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 15 A. The fuses F3 and F4 of the outputs have a value of 7.5 A each. Each output is designed for a continuous current of 5 A, and both outputs together for 10 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1.
- **R47 and R48** (330 Ω in the data lines) are protective resistors. If a data line touches a supply voltage of 24 V, the resistor is destroyed and the other parts remain intact. The resistor must then be replaced.
- **Temperature sensor:** the Mini uses the same sensor type as the Lite (DS18B20U(MY), LCSC C22360666). On the Lite V2.0, a sensor of this type reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. Whether every sensor of this type behaves in this way is not known.
- **Operation with 5 V:** at least about 4.6 V must arrive at the input of the board. With long, thin supply lines and a high current, the supply of the level shifter otherwise falls below 4.5 V.
- **Only USB connected:** the level shifter is then supplied and drives the data line of an LED strip that has no supply. The 330 Ω resistor limits the current to about 12 mA.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V.

All values in this section are calculated from the board data, the schematic and the datasheets. Nothing was measured on a board.

## What has been tested

- Nothing has been tested in hardware. All revisions have the status design.
- Automatic checks of the current revision V2.6 (run on 2026-11-26): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (94 parts, no pin differences). A separate connection check found no open connection in the 56 nets that it checks (all nets except ground). There are no track ends without a connection.
- The circuit of revision V2.2 was compared part by part with the circuit of the Lite on 2026-11-22. The parts that differ from the Lite were checked against the datasheets. No circuit fault was found.
- The pin assignment of the integrated circuits and of the ESP32-S3 module was compared with the datasheets of the manufacturers on 2026-11-23 (revision V2.5). No wiring error was found.
- Not checked: the voltage drop in the power path at a supply of 5 V and the heating in an enclosure. The current-carrying capacity of the copper areas was not recalculated. Electromagnetic compatibility was not examined.
- These checks do not prove that the board works.

## Firmware

The firmware is WLED. Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The pin assignment is the same for all revisions. For this reason one pair of ready-made firmware images serves all revisions: one image for the first installation through the onboard USB-C port and one for updates through the WLED web interface. The images have been compiled and have not been installed on a board yet. They are stored in the `firmware` folder of [V2.6](V2.6/firmware/README.md); the README of every other `firmware` folder links to them and lists their SHA256 values. Details are in the README of each `firmware` folder.

## Notes on the files

- The manufacturing data are exports of the design from EasyEDA Pro. They have not been verified by a production run. Each of these folders states this in a README.
- The placement file (CPL) lists all 94 parts. The BOM lists 83 parts. The following 11 parts are missing in the BOM: the fuse holders F1, F3 and F4, the DC socket J2, the socket strips J8 and J9 for the microphone, the pin header J11, the output terminals J12 and J13, the slide switch SW1 and the push button SW2. The CPL file names these parts. All of them are through-hole parts, which are excluded from the BOM in the design.
- Schematics as PDF exist for V2.1, V2.2 and V2.3. No schematic has been drawn yet for V2.4, V2.5 and V2.6. V2.4 and V2.6 do not change the circuit; they move connectors on the board. V2.5 uses a different USB-C socket (HX TYPE-C 16P L10.0 instead of TYPE-C-31-M-12).
- The documents are currently in German.
- Technical documentation: (coming soon)
- 3D-printed enclosure: (coming soon)
- Soldering and commissioning guide: (coming soon)
