# Enclosure for the IR-RF-Controller

*Deutsche Fassung: [README.de.md](README.de.md)*

This folder contains the files for a 3D-printed enclosure for the [IR-RF-Controller](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** The base and the lid for revision V1.1 are verified by a print in ASA on a board of this revision. They fit this board revision. Several test prints with corrections preceded this state. They are listed below. All other files in this folder are not verified by a print in their current state, and their board revisions have the status design.

## Files for each board revision

| Board revision | Base | Lid | Further parts |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.1, V2.2, V2.3, V2.4 | no print files | | |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.6, V3 Pro | no print files | | |

The file names are German: `boden` is the base, `deckel` is the lid, `stoessel` is the button extension, `stopfen` is the plug, and `led_huelse` is the spacer sleeve for an infrared LED.

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button of the board when the lid is mounted.
- **Plug:** the plug closes the opening for pin header J4 in the wall when J4 is not used. This opening has the same dimensions in all lids.
- **V1.1:** only this combination is verified by a print on a board.
- **V1.2 and V1.3:** these revisions have the status design. The files are assigned to them because the recorded changes from V1.1 to V1.3 do not concern the position of a connector. This assignment was not checked with a board.
- **V2.0:** the lid is the lid for V1.1 with one additional hole. The hole is located above the infrared LED LED7, which stands upright on this revision. The LED is mounted on the spacer sleeve (length 21.5 mm), so that its tip ends 0.8 mm below the outer side of the lid. The base for V2.0 is the same file as for V1.1. This assignment follows from the source file: the lid for V2.0 uses the same wall openings as the lid for V1.1.
- **V2.1 to V2.4:** in these revisions the infrared LEDs, the 3.5 mm socket and the USB-C port were changed step by step. The antenna connectors were changed in V2.5. For this reason neither the files for V1.1 nor the files for V2.5 match these revisions. This folder contains no print files for them.
- **V2.5:** the openings match the connectors of this revision. The opening for the USB-C port is only as large as the metal shell of the socket. The hole for the 3.5 mm socket has a diameter of 5.6 mm. The two holes for the antenna connectors have a diameter of 7.0 mm. One half of each of these three holes is in the base and the other half is in the lid. Each of the four infrared LEDs, which lie flat on this revision, has its own hole with a diameter of 6.0 mm.
- **V2.6 and V3 Pro:** this folder contains no print files for these revisions.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_boden.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_deckel.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_stopfen.stl` | One test print in PLA. No result of the fitting has been recorded. |
| `irrf_stoessel.stl` | No print result has been recorded. |
| `irrf_deckel_v2.stl` | Not printed in its current state. One test print in PLA of an earlier state was checked on a board V1.1. Revision V2.0 has the status design. |
| `irrf_led_huelse.stl` | Not printed. |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Not printed. |

The parts for V1.1 fit a board of this revision. This does not mean that they are free of faults. The files for V2.0 and V2.5 contain the later improvements, but they are not proven by a print.

## Test prints and corrections for V1.1

1. **State of 2026-11-02, print in ASA, checked on a board V1.1.** The bar between the two antenna openings broke when the board was inserted. The release lever (PUSH) of the XLR connector DMX OUT could not be pressed. There were no openings for infrared LEDs that are soldered lying flat. The bottom side of the board was visible through the openings. Corrections: one common opening for the 3.5 mm socket and the two antenna connectors; a gap in the wall above the release lever; a window in the upper wall for the infrared LEDs and the infrared receiver; walls on the base below all openings; a plug for the opening of J4.
2. **Test print in PLA.** The bases of the antennas touched the enclosure. The lid still covered the release lever. Corrections: the openings for the antennas were enlarged by 2 mm of clearance on all sides; the gap above the release lever now also extends into the top of the lid.
3. **Test print of the lid in PLA.** The gap above the release lever was about 0.5 mm too shallow. The base lifted at one corner when the screws were tightened. Corrections: the gap was deepened; the screw posts of the lid now rest on the board, and the wall of the lid ends 0.2 mm above the base; the lower half of the opening for the 3.5 mm socket and the antenna connectors is now formed by a wall of the base; the wall of the base below the infrared LEDs now ends level with the top side of the board; support ribs were added in the lid.
4. **Test print of the lid in PLA, with the support ribs.** The screw posts broke when the screws were inserted. The filament of this print was of poor quality. The lid was placed loosely on the board. In this position it fitted, including the supports at the XLR connectors, the USB-C port and the 3.5 mm socket.
5. **Measurement on a board V1.1.** The axis of the antenna connectors is 6.5 mm above the board. The model had assumed 4.2 mm. The holes for the antennas were centred on the measured height.
6. **Print of the base and the lid in ASA.** These are the current files. They fit a board of revision V1.1.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The check on a board V1.1 confirmed them.
- **Release lever of DMX OUT:** the wall and the top of the lid are open above the lever over a width of 18 mm.
- **Infrared LEDs on V1.1 to V1.3:** the lid has a window in the upper wall for the infrared LEDs and the infrared receiver. It has no holes for infrared LEDs in its top. The lid is designed for infrared LEDs that are soldered lying flat and point outward over the upper edge of the board. They were mounted in this way for the check on the board V1.1.
- **Antenna connectors on V2.5:** these connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. This assembly has not been tested.

## Printing

- Material of the verified parts: ASA. Material of the test prints: PLA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The button extension and the spacer sleeve are printed standing upright.
- The base, the lids and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid. Its collar prevents it from falling out.
3. If the plug is used, it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

## Operation with the lid mounted

- The push button is pressed with the button extension.
- The lid has three holes for a screwdriver above the screws of the relay terminal.
- The lid has holes above the LEDs PWR, S1 and S2.
- One wall has an opening for a cable to pin header J4.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

## OpenSCAD source files

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

This file has no separate switch for the board revision. The variable `teil` at the top of the file selects the part, and the name of the part determines the board revision:

| Value of `teil` | Part | Board revision |
|---|---|---|
| `"boden"`, `"deckel"` | base, lid | V1.1 to V1.3 |
| `"deckel_v2"`, `"led_huelse"` | lid, spacer sleeve | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | base, lid | V2.5. The names come from an earlier state of the file. In the current state these parts fit only V2.5. |
| `"stoessel"`, `"stopfen"` | button extension, plug | all |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Example for the command line:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

## Known limitations

- Only the base and the lid for V1.1 are verified by a print on a board in their current state.
- The assignment to V1.2 and V1.3 was not checked with a board.
- This folder contains no print files for V2.1 to V2.4, V2.6 and V3 Pro.
- The dimensions of the parts for V2.0 and V2.5 are taken from the board data and the datasheets. They were not measured on a board.
- One wall tab of the base is located directly below the antenna connectors.
- The screws cut their own thread in the screw posts of the lid. In one test print in PLA the screw posts broke (see "Test prints and corrections for V1.1").

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.
