# LED-Controller Lite

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED-Controller Lite controls up to four addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32 DevKitC module (38 pins) is a plug-in module on socket strips. The board measures the supply voltage, the current and the temperature.

Until 2026-11-25 the name of the board was "Light". Older files, the schematics and the text printed on the board up to V2.4 still use this name.

<img src="../images/LED-Controller-Lite_V2.5_3d.png" alt="3D view of the LED-Controller Lite, revision V2.5" width="640">

*3D view of revision V2.5 (design, shown without the ESP32 module).*

**Prototype, work in progress.** Only revision V2.0 is verified in hardware (partly). V2.0 has faults. They are listed below and are corrected in the newer revisions. All newer revisions have the status design and have not been tested in hardware.

## Features

| Feature | | Note |
|---|:---:|---|
| Wi-Fi | ✅ | 2.4 GHz, provided by the ESP32 module |
| Outputs for addressable LED strips | ✅ | 4 outputs, each with its own Mini blade fuse; data lines with level shifter |
| Voltage, current and power measurement | ✅ | INA226 |
| Temperature sensor | ✅ | on the board |
| Fan connector | ✅ | PWM speed control and tacho signal |
| Microphone connector | ✅ | for an I2S microphone module (INMP441), for audio-reactive effects |
| Motion sensor connector | ✅ | PIR sensor at pin header J11 |
| Infrared receiver | ✅ | for a remote control |
| Push button | ✅ | |
| Expansion header | ✅ | J11: I2C, one GPIO, 3.3 V and 5 V |
| Power supply 12–24 V | ✅ | XT60 connector and DC socket (5.5 × 2.1 mm, according to the part number), both with reverse polarity protection |
| Bluetooth | ❌ | WLED does not use it |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Radio 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrared transmitter | ❌ | |
| Relay output | ❌ | |
| Power supply via USB-C | ❌ | the USB port of the DevKit is for firmware updates only (no supply of the board) |

Board size: 94 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Max Eco and Max) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [**V2.0**](V2.0/README.md) | 2026-11-02 | **hardware-verified revision (partly)**, deprecated | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | first revision; see "Known issues of V2.0" |
| [V2.1](V2.1/README.md) | 2026-11-08 | design, deprecated | schematic, manufacturing data, firmware settings and firmware images | current measurement: separate measuring lines from the INA226 to the measuring resistor; capacitor C34 moved directly to the input of the 5 V converter U10; fuse holders XF-506P instead of XF-505P |
| [V2.2](V2.2/README.md) | 2026-11-18 | design, deprecated | manufacturing data, firmware settings and firmware images | larger text printed on the board; outputs also labelled on the bottom side |
| [V2.3](V2.3/README.md) | 2026-11-21 | design, deprecated | schematic, manufacturing data, firmware settings and firmware images | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current; Schottky diode D8 for 3 A (PMEG4030ER); diode D11 in the speed signal line of the fan; fuse values printed for both inputs; in the manufacturing data in this repository, the XT60 connector and the DC socket are already at the positions of V2.4 |
| [V2.4](V2.4/README.md) | 2026-11-22 | design, deprecated | manufacturing data, firmware settings and firmware images | XT60 connector and DC socket moved outward, so that their front faces are nearly level with the outer side of the enclosure wall (0.15 mm behind it, already contained in the manufacturing data of V2.3 in this repository) |
| [V2.5](V2.5/README.md) | 2026-11-26 | design, deprecated | manufacturing data, firmware settings and firmware images | microphone connectors and fan connector moved away from the ESP32 module, so that a round microphone module fits next to the module |
| Lite S3 | 2026-11-28 | design | (coming soon) | variant with a soldered ESP32-S3 module instead of the plug-in DevKit |

The revisions V2.0 to V2.5 with a plug-in ESP32 DevKit are not developed further. Only the variant Lite S3 is developed further.

## Known issues of V2.0

Faults that are corrected in a later revision:

- **The current measurement shows values that are too high.** The INA226 has no separate measuring lines to the measuring resistor. For this reason a part of the copper track is included in the measurement. One board was compared with a multimeter. On this board a resistor value of 1.66 mΩ instead of 1.0 mΩ corrects the displayed value. Other boards can need a different value, and the displayed value changes by a few percent with the temperature. Corrected from V2.1.
- **U12 (LM66100) does not block reverse current** when the 12 to 24 V supply is switched off while the ESP32 is still connected to USB. USB must be disconnected before the supply is switched off. Corrected from V2.3.
- **The inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter. This is only relevant during an overload or a short circuit of the 5 V supply. Corrected from V2.3.
- **The diode D8** carries the complete current of the 5 V supply and becomes too hot at about 0.8 A. At most about 0.3 A may be taken additionally from J11 pin 6. The voltage at this pin is 4.7 to 4.9 V instead of 5.0 V. Corrected from V2.3.
- **Fan jumper JP3 in position 2–3:** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. JP3 stays in position 1–2. WLED controls a 4-pin fan through its PWM line. This result is derived from the schematic and was not measured. Corrected from V2.3.
- **The microphone connectors are too close to the ESP32 module.** A round INMP441 module (diameter 14 to 15 mm) would overlap the ESP32 module by 1.4 to 1.9 mm. This is calculated from the board data of V2.2 and V2.4. A photo of a board V2.0 shows the same arrangement. Remedy: the microphone module is mounted higher with an additional socket strip or connected with wires. Corrected from V2.5.

Limits that apply to all revisions:

- **Temperature sensor:** the DS18B20-compatible sensor on the tested boards of V2.0 reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) are protective resistors. If a data line touches the supply voltage, the resistor is destroyed and the other parts remain intact. The resistor must then be replaced.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The holder is specified for 15 A per contact. A continuous total current of about 11 A is a reasonable limit. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1.

With the exception of the current measurement, all values above are calculated from the schematic and the datasheets. They were not measured on the board.

Note on the revisions V2.1 to V2.5:

- **Name of the fuse holders in the placement file.** The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.

## What has been tested on V2.0

- The revision has been operated with WLED 16.0.1 and one 24 V LED strip at output 1.
- The current measurement was compared with a multimeter at two operating points (see above).
- The temperature sensor works with the firmware patch.
- No test results have been recorded yet for outputs 2 to 4, the fan connector, the microphone connector and the connector for the motion sensor.

## Firmware

Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. Each `firmware` folder also contains two ready-made firmware images: one for the first installation through USB and one for updates through the WLED web interface. They have been compiled and have not been installed on a board yet. Details are in the README of each `firmware` folder.

## Notes on the files

- The manufacturing data of V2.0 are the files from which the tested boards were manufactured. They contain two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro: the CPL lists all 126 parts, the BOM the 104 surface-mounted parts. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their BOM and CPL list the 105 parts for the assembly by the manufacturer: the 104 surface-mounted parts and the XT60 connector J1.
- The manufacturing data of the revisions with the status design are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The documents are currently in German.
- The 3D-printed enclosure is in the folder [`enclosure/`](enclosure/).
- The technical documentation in the folder [`docs/`](docs/) describes revision V2.3 (design). It is written in German.
- Soldering and commissioning guide: (coming soon)
