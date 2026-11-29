# LED-Controller Lite

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED-Controller Lite controls up to four addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32 DevKitC module (38 pins) is a plug-in module on socket strips. The board measures the supply voltage, the current and the temperature.

Until 2026-11-25 the name of the board was "Light". Older files, the schematics and the text printed on the board up to V2.4 still use this name.

<img src="../images/LED-Controller-Lite_V2.5_3d.png" alt="3D view of the LED-Controller Lite, revision V2.5" width="640">

*3D view of revision V2.5 (design, shown without the ESP32 module).*

**Prototype, work in progress.** Only revision V2.0 is built and in use. V2.0 has faults. They are listed below and are corrected in the newer revisions. All newer revisions are designs and have not been built yet.

## Features

| Feature | | Note |
|---|:---:|---|
| WiFi | ✅ | 2.4 GHz, provided by the ESP32 module |
| Outputs for addressable LED strips | ✅ | 4 outputs, each with its own Mini blade fuse; data lines with level shifter |
| Voltage, current and power measurement | ✅ | INA226 |
| Temperature sensor | ✅ | on the board |
| Fan connector | ✅ | PWM speed control and tacho signal |
| Microphone connector | ✅ | for an I2S microphone module (INMP441), for audio-reactive effects |
| Motion sensor connector | ✅ | PIR sensor at pin header J11 |
| Infrared receiver | ✅ | for a remote control |
| Push button | ✅ | |
| Expansion header | ✅ | J11: I2C, one GPIO, 3.3 V and 5 V |
| Power supply 12–24 V | ✅ | XT60 connector and DC jack (5.5 × 2.1 mm, according to the part number), both with reverse polarity protection |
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
| **V2.0** | 2026-11-02 | **built & partly tested** | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and images | first revision; see "Known issues of V2.0" |
| V2.1 | 2026-11-08 | design – not tested | schematic, manufacturing data, firmware settings and images | current measurement: separate measuring lines from the INA226 to the measuring resistor; additional input capacitor at the 5 V converter |
| V2.2 | 2026-11-18 | design – not tested | manufacturing data, firmware settings and images | larger text printed on the board; outputs also labelled on the bottom side |
| V2.3 | 2026-11-21 | design – not tested | schematic, manufacturing data, firmware settings and images | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current; larger Schottky diode D8; diode D11 in the speed signal line of the fan; fuse values printed for both inputs |
| V2.4 | 2026-11-22 | design – not tested | manufacturing data, firmware settings and images | XT60 connector and DC jack moved outward, so that their front faces are level with the outer side of the enclosure wall |
| V2.5 | 2026-11-26 | design – not tested | manufacturing data, firmware settings and images | microphone connectors and fan connector moved away from the ESP32 module, so that a round microphone module fits next to the module |
| Lite S3 | 2026-11-28 | design – not tested | (coming soon) | variant with a soldered ESP32-S3 module instead of the plug-in DevKit |

## Known issues of V2.0

Faults that are corrected in a later revision:

- **The current measurement shows values that are too high.** The INA226 has no separate measuring lines to the measuring resistor. For this reason a part of the copper track is included in the measurement. One board was compared with a multimeter. On this board a resistor value of 1.66 mΩ instead of 1.0 mΩ corrects the displayed value. Other boards can need a different value, and the displayed value changes by a few percent with the temperature. Corrected from V2.1.
- **U12 (LM66100) does not block reverse current** when the 12 to 24 V supply is switched off while the ESP32 is still connected to USB. Disconnect USB before you switch off the supply. Corrected from V2.3.
- **The inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter. This is only relevant during an overload or a short circuit of the 5 V supply. Corrected from V2.3.
- **The diode D8** carries the complete current of the 5 V supply and becomes too hot at about 0.8 A. Take no more than about 0.3 A additionally from J11 pin 6. The voltage at this pin is 4.7 to 4.9 V instead of 5.0 V. Corrected from V2.3.
- **Fan jumper JP3 in position 2–3:** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. Leave JP3 in position 1–2. WLED controls a 4-pin fan through its PWM line. This result is derived from the schematic and was not measured. Corrected from V2.3.
- **The microphone connectors are too close to the ESP32 module.** A round INMP441 module (diameter 14 to 15 mm) would overlap the ESP32 module by 1.4 to 1.9 mm. This is calculated from the board data of V2.2 and V2.4. A photo of the built V2.0 shows the same arrangement. Mount the microphone module higher with an additional socket strip, or connect it with wires. Corrected from V2.5.

Limits that apply to all revisions:

- **Temperature sensor:** the DS18B20-compatible sensor on the built boards reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) are protective resistors. If a data line touches the supply voltage, the resistor is destroyed and the other parts remain intact. The resistor must then be replaced.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The holder is specified for 15 A per contact. A continuous total current of about 11 A is a reasonable limit. If the board is supplied through the DC jack, use a fuse of 5 A or less in F1.

With the exception of the current measurement, all values above are calculated from the schematic and the datasheets. They were not measured on the board.

## What has been tested on V2.0

- The board has been in use since 2026-11-20 with WLED 16.0.1 and one 24 V LED strip at output 1.
- The current measurement was compared with a multimeter at two operating points (see above).
- The temperature sensor works with the firmware patch.
- No test results have been recorded yet for outputs 2 to 4, the fan connector, the microphone connector and the connector for the motion sensor.

## Firmware

Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. Each `firmware` folder also contains two ready-made firmware images: one for the first installation through USB and one for updates through the WLED web interface. The images contain no WiFi data and no personal configuration. They have been built and have not been installed on a board yet. Details are in the README of each `firmware` folder.

## Notes on the files

- The manufacturing data of V2.0 are the files that were used to manufacture the built boards. They contain two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro with all 126 parts. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their CPL lists only the 105 parts that are placed by machine.
- The manufacturing data of revisions that were not built are exports of the design in its current state. No board was manufactured from them. Each of these folders states this in a README.
- The documents are currently in German.
- The 3D-printed enclosure is in the folder [`enclosure/`](enclosure/).
- The technical documentation in the folder [`docs/`](docs/) describes revision V2.3 (design – not tested). It is written in German.
- Soldering and commissioning guide: (coming soon)
