# LED-Controller Nano

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED-Controller Nano controls one addressable LED strip with a supply voltage of 5 to 24 V. The firmware is WLED. The ESP32-C3 module (ESP32-C3-MINI-1) is soldered onto the board. The firmware is installed through the onboard USB-C port. The Nano is the smallest LED controller. It has no measurement of voltage, current or temperature and no status LEDs.

<img src="../images/LED-Controller-Nano_V2.5_3d.png" alt="3D view of the LED-Controller Nano, revision V2.5" width="480">

*3D view of revision V2.5 (design).*

**Prototype, work in progress.** No revision of the Nano has been tested in hardware. All revisions have the status design.

## Features

| Feature | | Note |
|---|:---:|---|
| Wi-Fi | ✅ | provided by the soldered ESP32-C3 module |
| Outputs for addressable LED strips | ✅ | 1 output with a Mini blade fuse; data line with level shifter |
| Push button | ✅ | BOOT button, also used as the button for WLED; the board has no reset button |
| Power supply 5–24 V | ✅ | DC socket (5.5 × 2.1 mm, according to the part number) with reverse polarity protection |
| Voltage, current and power measurement | ❌ | |
| Temperature sensor | ❌ | |
| Fan connector | ❌ | |
| Microphone connector | ❌ | |
| Motion sensor connector | ❌ | |
| Infrared receiver | ❌ | |
| Expansion header | ❌ | |
| Bluetooth | ❌ | WLED does not use it |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Radio 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrared transmitter | ❌ | |
| Relay output | ❌ | |
| Power supply via USB-C | ❌ | the onboard USB-C port is for firmware updates; it supplies only the control electronics and not the LED strip |

Board size: 45.7 × 36.8 mm.

A comparison with the other LED controllers (Mini, Lite, Max Eco and Max) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1](V2.1/README.md) | 2026-11-10 | design | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | first revision: first state of 2026-11-09 with the changes after a review on 2026-11-10 (step-down converter LMR51610 for an input voltage of up to 65 V; push button moved away from the antenna; vias added in the power areas) |
| [V2.2](V2.2/README.md) | 2026-11-21 | design | schematic, manufacturing data, firmware settings and firmware images | correction after a check against the datasheets: inductor L1 with a higher saturation current |
| [V2.3](V2.3/README.md) | 2026-11-22 | design | schematic, manufacturing data, firmware settings and firmware images | text printed on the board changed to the scheme of the Lite: output terminal labelled "+ D −"; output and fuse value printed on the bottom side; title on the bottom side was printed mirrored and is corrected; three ground vias moved and one removed, so that all ground vias have a distance of at least 10 mil (0.25 mm) to other copper |
| [V2.4](V2.4/README.md) | 2026-11-22 | design | manufacturing data, firmware settings and firmware images | DC socket moved outward by 2.77 mm, so that its front face is level with the outer side of the enclosure wall |
| [V2.5](V2.5/README.md) | 2026-11-22 | design | manufacturing data, firmware settings and firmware images | longer onboard USB-C socket (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall |

V2.5 is the current revision.

## Known issues

No revision has been tested in hardware. The points below come from the checks of the design and not from operation.

Open points of the current revision V2.5:

- **Capacitor C7 is very close to U2.** The distance between the two parts is about 0.3 mm. The distance between their solder pads is 19.5 mil (0.5 mm). This is not a fault, but it leaves little room for soldering by hand.
- **Name of U2 in the placement file.** The step-down converter U2 is the LMR51610YDBVR. The BOM and the schematic PDFs name this part. In the column "Device" of the placement file (CPL), U2 still has the name TPS560430XDBVR. This is the part of the first state of 2026-11-09. Both parts have the same pin assignment.
- **Inductor L1 (from V2.2):** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.

Faults of older revisions that are corrected in a later revision:

- **V2.1: the inductor L1** has a saturation current of 1.3 to 1.6 A. This is lower than the current limit of the step-down converter (up to 1.95 A). Corrected from V2.2.
- **V2.1 and V2.2: the title on the bottom side** of the board is printed mirrored. Corrected from V2.3.

Limits that apply to all revisions:

- **Fuse:** the fuse holder F1 is made for blade fuses of the type Mini. A fuse of 5 A or less is used. The DC socket is the only input. The value of 5 A comes from the part number of the DC socket (DC-005K-5A-2.0). Its datasheet does not state a current value.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V.
- **Operation with 5 V:** with a 5 V power supply, the level shifter receives about 4.5 V. This is the lower limit of its supply range (4.5 to 5.5 V).
- **No buffer capacitor:** the board has no electrolytic capacitor at the input. For a long LED strip, a capacitor of 470 to 1000 µF is recommended directly at the start of the strip.

All values in this section are calculated from the board data, the schematic and the datasheets. Nothing was measured on a board.

## What has been tested

- Nothing has been tested in hardware. All revisions have the status design.
- Automatic checks of the current revision V2.5 (last run on 2026-11-23): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (43 parts, 150 pins). A separate connection check found no open connection in the 24 nets that it checks (all nets except ground). There are no track ends without a connection, no vias in solder pads and no copper in the antenna zone.
- The pin assignment of the integrated circuits and of the ESP32-C3 module was compared with the datasheets of the manufacturers on 2026-11-23. No wiring error was found.
- Not checked: the current-carrying capacity of the copper areas was not recalculated. Heating and electromagnetic compatibility were not examined.
- These checks do not prove that the board works.

## Firmware

The firmware is WLED. Every revision folder contains a `firmware` folder with the WLED build settings for this revision. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The pin assignment is the same for all revisions. For this reason one pair of ready-made firmware images serves all revisions: one image for the first installation through the onboard USB-C port and one for updates through the WLED web interface. The images have been compiled and have not been installed on a board yet. They are stored in the `firmware` folder of [V2.5](V2.5/firmware/README.md); the README of every other `firmware` folder links to them and lists their SHA256 values. Details are in the README of each `firmware` folder.

## Notes on the files

- The manufacturing data are exports of the design from EasyEDA Pro. They have not been verified by a production run. Each of these folders states this in a README.
- The BOM and the placement file (CPL) contain all 43 parts.
- Schematics as PDF exist for V2.1, V2.2 and V2.3. No schematic has been drawn yet for V2.4 and V2.5. V2.4 does not change the circuit; it moves the DC socket on the board. V2.5 uses a different USB-C socket (HX TYPE-C 16P L10.0 instead of TYPE-C-31-M-12).
- The documents are currently in German.
- Technical documentation: (coming soon)
- 3D-printed enclosure: (coming soon)
- Soldering and commissioning guide: (coming soon)
