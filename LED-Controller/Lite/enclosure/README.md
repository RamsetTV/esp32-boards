# Enclosure for the LED-Controller Lite

*Deutsche Fassung: [README.de.md](README.de.md)*

This folder contains the files for a 3D-printed enclosure for the [LED-Controller Lite](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

Until 2026-11-25 the name of the board was "Light". The file names in this folder still use this name.

**Prototype, work in progress.** No file in this folder is verified by a print in its current state. An earlier state of the base and of both lids is verified by one print in ASA with a board V2.0. The files were changed after that. The changes are listed below. They have not been checked with a new print. The files for V2.4 and V2.5 belong to revisions of the board with the status design.

## Files for each board revision

| Board revision | Base | Lid (one of the two) | Optional |
|---|---|---|---|
| V2.0, V2.1, V2.2 | `light_boden.stl` | `light_deckel_flach.stl` or `light_deckel_luefter.stl` | `light_stopfen.stl` |
| V2.3, V2.4 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.4.stl` or `light_deckel_luefter_platine_V2.4.stl` | `light_stopfen.stl` |
| V2.5 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.5.stl` or `light_deckel_luefter_platine_V2.5.stl` | `light_stopfen.stl` |
| Lite S3 | no enclosure yet | | |

The file names are German: `boden` is the base, `deckel_flach` is the flat lid, `deckel_luefter` is the lid for a fan, and `stopfen` is the plug.

- **Flat lid:** the inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots.
- **Lid for a fan:** this lid is 10 mm higher than the flat lid. A frame for a fan with the dimensions 40 × 40 × 10 mm is located on the inner side of the lid. The fan is fastened with four screws through the lid. It blows air into the enclosure.
- **Plug:** the plug closes the opening for pin header J11 in the wall when J11 is not used. This opening has the same dimensions in all lids.

The three sets of files differ in the following points:

- **V2.0 to V2.2:** the front faces of the XT60 connector and of the DC socket lie 1.6 mm and 1.4 mm beyond the edge of the board. This position is inside the wall of the enclosure. The plugs therefore enter the wall. The openings for these two connectors are larger than the connectors.
- **V2.4:** both connectors are moved outward. Their front faces lie 2.65 mm beyond the edge of the board. This is 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure. The openings are only as large as the connectors. The manufacturing data of V2.3 in this repository already have this position.
- **V2.5:** the base is the same as for V2.4. The microphone connectors of the board are moved by 3.43 mm. The sound opening of the flat lid is moved by the same distance. The sound opening of the lid for a fan is not moved, because the frame of the fan would lie directly below it. In both lids the screw post next to pin header J11 is flattened by 0.5 mm.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

## Print status

| File | Print status |
|---|---|
| `light_boden.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_deckel_flach.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_deckel_luefter.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_stopfen.stl` | Not printed. |
| `light_boden_platine_V2.4.stl` | Not printed. |
| `light_deckel_flach_platine_V2.4.stl`, `light_deckel_luefter_platine_V2.4.stl` | Not printed. |
| `light_deckel_flach_platine_V2.5.stl`, `light_deckel_luefter_platine_V2.5.stl` | Not printed. |

The earlier state is the state of 2026-11-02. A board V2.0 was checked in the printed enclosure of this state. The following changes were made after that:

1. **Base, 2026-11-19:** walls were added on the base below all openings of the lid. They end 0.3 mm below the top side of the board. They cover the bottom side of the board and the solder joints, which were visible through the openings before. The plug for the opening of J11 was added on the same day.
2. **Base, 2026-11-20:** the base now has recesses for socket head cap screws M3 (ISO 4762). The earlier state was made for countersunk screws.
3. **Lids, 2026-11-21:** the text on the lid was removed.
4. **Lids, 2026-11-22:** support ribs were added. Two ribs reach from the lid down to the XT60 connector, and two ribs reach down to the DC socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and 0.15 mm above the DC socket.
5. **Lids, 2026-11-22:** the screw posts of the lid now rest on the board. Before, they ended 0.2 mm above the board. The wall of the lid now ends 0.2 mm above the base. The reason for this change was found on the enclosure of the IR-RF-Controller: there the base lifted at one corner when the screws were tightened.
6. **2026-11-22 and 2026-11-26:** the files for V2.4 and for V2.5 were added.

The earlier state fitted a board V2.0. This does not prove that the current files fit without rework. The current files contain the corrections, but they are not proven by a print.

## Printing

- Material of the print of the earlier state: ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lids and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. If the plug is used, it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
3. The lid is placed over the board from above.
4. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
5. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch, the push button and the infrared receiver are located in an opening of the upper wall. On V2.0 the lever of the slide switch and the push button protrude about 2 to 4 mm beyond the wall. This value is estimated from a photo.
- The lid has twelve holes for a screwdriver above the screws of the output terminals.
- The lid has holes above the seven LEDs and a group of small holes above the microphone.
- One wall has an opening for the cable to pin header J11.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

## OpenSCAD source files

`light_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

Two variables at the top of `light_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `platine` | board revision: `"V2.0"` (default, valid for V2.0 to V2.3), `"V2.4"` or `"V2.5"` |
| `teil` | part: `"boden"` (base), `"deckel_flach"` (flat lid), `"deckel_luefter"` (lid for a fan), `"stopfen"` (plug). The default `"alles"` shows an overview of the parts and is not intended for printing. |

Example for the command line:

```
openscad -o light_boden_platine_V2.4.stl -D "teil=\"boden\"" -D "platine=\"V2.4\"" light_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains further parts. This folder contains no print files for them:

- **Light guides** for the holes above the LEDs (`lichtleiter_flach`, `lichtleiter_luefter`). In the current model the stem of the light guide has a diameter of 2.7 mm and the holes in the lid have a diameter of 2.6 mm. The light guides have not been printed.
- **Draft of a lid with a closed operating side** (`deckel_flach_v2`, `boden_v2`, `schieber`, `knopf`). A printed slider and a printed push button operate the slide switch and the push button of the board. Two dimensions of this draft are assumed and not measured. The draft has not been printed.
- **Base variant for mounting behind the cover frame of a flush-mounted socket outlet** (`boden_steckdose`). Its dimensions apply to one specific cover frame. The current state has not been printed.

## Known limitations

- No file in this folder has been printed in its current state (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board. This applies in particular to the files for V2.4 and V2.5, because these revisions have the status design.
- In the lids for V2.5 the screw post next to pin header J11 is flattened by 0.5 mm. In the model this increases the distance between the screw post and a plug on pin 1 of J11 from 0.30 mm to 0.80 mm. The lids for V2.0 to V2.4 do not have this change.
- No test results have been recorded for the lid for a fan with a fan installed.
- There is no enclosure for the variant Lite S3 yet.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.
