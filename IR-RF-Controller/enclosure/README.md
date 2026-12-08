# Enclosure for the IR-RF-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the files for a 3D-printed enclosure for the [IR-RF-Controller](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** The base and the lid for revision V1.1 are verified by a print in ASA on a board of this revision. They fit this board revision. Several test prints with corrections preceded this state. They are listed below. All other files in this folder are not verified by a print in their current state, and their board revisions have the status design.

## Files for each board revision

| Board revision | Base | Lid | Further parts |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.1, V2.2 | `irrf_boden_platine_V2.1.stl` | `irrf_deckel_platine_V2.1.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.3 | `irrf_boden_platine_V2.3.stl` | `irrf_deckel_platine_V2.3.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.4 | `irrf_boden_platine_V2.4.stl` | `irrf_deckel_platine_V2.4.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.6 | `irrf_boden_v25.stl` | `irrf_deckel_platine_V2.6.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V3 Pro | `irrf_boden_platine_V3.0-Pro.stl` | `irrf_deckel_platine_V3.0-Pro.stl` | `irrf_stoessel.stl` (two pieces) |

The file names are German: `boden` is the base, `deckel` is the lid, `stoessel` is the button extension, `stopfen` is the plug, and `led_huelse` is the spacer sleeve for an infrared LED. `platine_V2.1` names the board revision for which the file was made. In the older file names `_v2` stands for V2.0 and `_v25` for V2.5. These files keep their names so that existing links remain valid; the table above shows which file belongs to which revision.

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button of the board when the lid is mounted. V3 Pro has a second push button (SW2, BOOT) of the same type. It needs a second button extension.
- **Plug:** the plug closes the opening for pin header J4 in the wall when J4 is not used. This opening has the same dimensions in all lids for V1.1 to V2.6. The lid for V3 Pro has no such opening (see V3 Pro).
- **V1.1:** only the base `irrf_boden.stl` and the lid `irrf_deckel.stl` are verified by a print on a board V1.1. The button extension and the plug have the status design.
- **V1.2 and V1.3:** these revisions have the status design. Their manufacturing data have the same positions of all parts and the same component holes as the manufacturing data of V1.1. The files for V1.1 therefore apply to them.
- **V2.0:** the lid is the lid for V1.1 with one additional hole. The hole is located above the infrared LED LED7, which stands upright on this revision. The LED is mounted on the spacer sleeve (length 21.5 mm), so that its tip ends 0.8 mm below the outer side of the lid. The base for V2.0 is the same file as for V1.1. This assignment follows from the source file: the lid for V2.0 uses the same wall openings as the lid for V1.1.
- **V2.1 to V2.4:** the infrared LEDs, the infrared receiver, the LEDs, the push button, the XLR connectors, the relay terminal and pin header J4 are at the same positions as on V2.5. The differences are at the left wall:
  - **Antenna connectors:** V2.1 to V2.4 have the short antenna connectors of V1.1 (threaded part 8.5 mm). The thread protrudes only 0.57 mm beyond the outer side of the wall, so the nut of the antenna reaches through the wall into the enclosure. The holes therefore have the same size as in the files for V1.1 (14.4 mm and 15.0 mm) and are centred on the axis 6.5 mm above the board that was measured on a board V1.1.
  - **3.5 mm socket:** on V2.1 to V2.3 the collar of the socket ends 0.52 mm inside the wall. Around the hole the wall has a recess with a diameter of 9.5 mm and a depth of 0.6 mm, so that the plug can be inserted completely. The grip of the plug must therefore not be wider than 9.5 mm. On V2.4 the collar ends flush with the outer side of the wall.
  - **USB-C port:** on V2.1 and V2.2 the socket ends 2.30 mm behind the outer side of the wall. The opening is 13.5 mm wide, as in the files for V1.1. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification). From V2.3 the longer socket ends flush with the outer side of the wall, and the opening is only as large as its metal shell.

  V2.2 has the same positions of all parts as V2.1 and uses the same files.
- **V2.5:** the openings match the connectors of this revision. The opening for the USB-C port is only as large as the metal shell of the socket. The hole for the 3.5 mm socket has a diameter of 5.6 mm. The two holes for the antenna connectors have a diameter of 7.0 mm. One half of each of these three holes is in the base and the other half is in the lid. Each of the four infrared LEDs, which lie flat on this revision, has its own hole with a diameter of 6.0 mm.
- **V2.6:** the connectors, the LEDs and the push button are at the same positions as on V2.5. The base for V2.5 is therefore used. The lid has two shafts, one above the slide switch SW2 (positions "<TERM" and "THRU>") and one above the jumper JP1. Each shaft is a printed wall that reaches from the top of the lid down to 1.5 mm (SW2) or 1.2 mm (JP1) above the board. The SW2 shaft leaves 2 mm of space on each side of the switch body. Above the chip U8 its wall ends 0.4 mm above the chip. The JP1 shaft leaves 2 mm on the left side and at the upper end of the pin header. Its right side is the wall of the enclosure (3.2 mm from the pin header). At the lower end 0.7 mm remain; the jumper is gripped from the left and the right. The lower wall of the JP1 shaft is 1.2 mm thick and lies 0.62 mm from the end of pin header J4 (0.47 mm at the largest length of J4 according to its datasheet). The jumper cannot fall into the enclosure. The ventilation slots of the right wall start above the JP1 shaft.
- **V3 Pro:** the left, upper and lower walls are the same as for V2.5. The differences:
  - **RJ45 socket J12** in the right wall. Its front face lies 2.94 mm behind the outer side of the wall. The opening (16.6 mm wide, up to 14.3 mm above the board) leaves the whole front face with both LEDs visible. The latch of the plug points downward. Below the latch the wall of the base is lowered to 4 mm below the top side of the board over a width of 8 mm, so that a fingertip reaches the latch.
  - **Pin header J4** lies 1.78 mm from the edge of the board. The plug of the earlier lids would sit on the pin header there. Instead, the lid has a shaft above J4, and the cable leaves the enclosure through the lid. The shaft leaves 2 mm of space on the left side and 1.75 mm at the lower end of the pin header. Its right side is the wall of the enclosure (1.1 mm from the pin header), and its upper side is the RJ45 socket (0.54 mm from the shield springs of the socket). The pin header is 13.2 mm long according to its datasheet.
  - **Slide switch SW3** (positions "<TERM" and "THRU>") is at the position of SW2 on V2.6. The lid has the same shaft above it.
  - **Push button SW2 (BOOT)** is pressed with a second button extension through its own hole in the lid.
  - **PoE module U9:** maximum height 13.9 mm according to the datasheet. Its top lies 15.1 mm below the inner side of the lid.
  - **Ventilation slots of the right wall:** three slots between the screw post in the lower right corner and the shaft above J4, and seven slots between the RJ45 socket and the top wall. All slots of this enclosure together have an open area of about 890 mm² (lid for V2.6: about 930 mm²).

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_boden.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_deckel.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_stopfen.stl` | Design. A test print of an earlier state in PLA was not used. The current state has not been printed. |
| `irrf_stoessel.stl` | Design |
| `irrf_deckel_v2.stl` | Design. One test print in PLA of an earlier state was checked on a board V1.1. |
| `irrf_led_huelse.stl` | Design |
| `irrf_boden_platine_V2.1.stl`, `irrf_deckel_platine_V2.1.stl` | Design |
| `irrf_boden_platine_V2.3.stl`, `irrf_deckel_platine_V2.3.stl` | Design |
| `irrf_boden_platine_V2.4.stl`, `irrf_deckel_platine_V2.4.stl` | Design |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Design |
| `irrf_deckel_platine_V2.6.stl` | Design |
| `irrf_boden_platine_V3.0-Pro.stl`, `irrf_deckel_platine_V3.0-Pro.stl` | Design |

The base and the lid for V1.1 fit a board of this revision. This does not mean that they are free of faults. The files for V2.0 to V3 Pro contain the later improvements, but they are not proven by a print.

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
- **Antenna connectors on V2.5, V2.6 and V3 Pro:** these connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. According to the drawing of the manufacturer (Kinghelm KH-SMA-KWE17-G) the thread protrudes 9.1 mm beyond the outer side of the wall; the toothed washer (9.5 mm) and the nut (8 mm across flats) take 2.8 mm of it. In the model, the connector, the toothed washer and the nut touch neither the base nor the lid. The mounting with washer and nut has the status design.
- **Shafts on V2.6 and V3 Pro:** a printed wall with a thickness of 1.6 mm around each opening of the lid above a switch, a jumper or a pin header. The shaft reaches from the top of the lid down to 1.2 mm to 1.5 mm above the board. Where taller flat parts lie below the wall, it ends higher: next to the slide switch 0.4 mm above the chip U8 (V2.6 and V3 Pro), at the shaft above J4 of V3 Pro 1.9 mm above the board. The opening and the shaft leave about 2 mm of space for pliers or a screwdriver on each side, unless the wall of the enclosure or a tall connector forms that side.

## Printing

- The enclosure is designed for ASA. Material of the verified parts: ASA. Material of the test prints: PLA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The button extension and the spacer sleeve are printed standing upright.
- The shafts of the lids for V2.6 and V3 Pro stand on the inner side of the lid top. They are printed together with the lid.
- The base, the lids and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid. Its collar prevents it from falling out. On V3 Pro a second button extension is inserted into the hole above SW2 (BOOT).
3. If the plug is used (V1.1 to V2.6), it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above. On V3 Pro a cable to J4 is led through the shaft above J4. The cable can also be plugged onto J4 through the shaft after the lid is mounted.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

## Operation with the lid mounted

- The push button is pressed with the button extension.
- The lid has three holes for a screwdriver above the screws of the relay terminal.
- The lid has holes above the LEDs PWR, S1 and S2.
- On V1.1 to V2.6 one wall has an opening for a cable to pin header J4. On V3 Pro the cable to J4 leaves the enclosure through the shaft in the lid.
- On V2.6 the slide switch SW2 is set through its shaft with a small screwdriver or a pen. The jumper JP1 is reached through its shaft with pliers or tweezers.
- On V3 Pro the slide switch SW3 is set through its shaft. The push button SW2 (BOOT) is pressed with the second button extension. The RJ45 socket is accessible from outside.
- On V1.1 to V2.6 the USB socket of the ESP32 module is not accessible when the lid is mounted.

## OpenSCAD source files

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

The variable `teil` at the top of the file selects the part. The name of the part determines the board revision. For the parts `"boden_v21"` and `"deckel_v21"` the variable `fassung` selects the board revision:

| Value of `teil` | Part | Board revision |
|---|---|---|
| `"boden"`, `"deckel"` | base, lid | V1.1 to V1.3 |
| `"deckel_v2"`, `"led_huelse"` | lid, spacer sleeve | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | base, lid | V2.1 to V2.5, selected with `fassung`: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"` or `"V2.5"` (default). V2.2 gives the same parts as V2.1. |
| `"deckel_v26"` | lid | V2.6 (base: `"boden_v21"` with the default `fassung`) |
| `"boden_v3"`, `"deckel_v3"` | base, lid | V3 Pro (with the default `fassung`) |
| `"stoessel"`, `"stopfen"` | button extension, plug | all |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Example for the command line:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V2.3.stl -D "teil=\"deckel_v21\"" -D "fassung=\"V2.3\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

## Known limitations

- Only the base and the lid for V1.1 are verified by a print on a board in their current state.
- The assignment to V1.2 and V1.3 was not checked with a board.
- The dimensions of the parts for V2.0 to V3 Pro are taken from the board data and the datasheets. They were not measured on a board. The axis of the antenna connectors was measured on a board V1.1.
- V3 Pro: on the right side the shaft above J4 leaves only 1.1 mm between the pin header and the wall of the enclosure, and at the upper end 0.54 mm up to the shield springs of the RJ45 socket. Plugs on J4 are gripped on the left side and at the lower end (1.75 mm).
- V3 Pro: whether a fingertip reaches the latch of an RJ45 plug through the lowered wall of the base has not been tested.
- V3 Pro: the RJ45 socket has no support rib from the lid. The wall above its front ends 0.3 mm above the shield springs.
- V3 Pro: the heat in the enclosure is only estimated: about 2.4 W at typical load with PoE, of which about 1.2 W come from the PoE module, its rectifier and base load, the LAN controller W5500 and the voltage regulator. No temperature was measured.
- V2.1 to V2.3: the grip of the 3.5 mm plug must not be wider than 9.5 mm (recess in the wall, see above).
- One wall tab of the base is located directly below the antenna connectors.
- The screws cut their own thread in the screw posts of the lid. In one test print in PLA the screw posts broke (see "Test prints and corrections for V1.1").

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den IR-RF-Controller

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [IR-RF-Controller](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Der Boden und der Deckel für die Fassung V1.1 sind durch einen Druck in ASA an einer Platine dieser Fassung geprüft. Sie passen zu dieser Fassung der Platine. Diesem Stand gingen mehrere Probedrucke mit Korrekturen voraus. Sie stehen unten. Alle anderen Dateien in diesem Ordner sind in ihrem jetzigen Stand nicht durch einen Druck geprüft, und ihre Fassungen der Platine haben den Status Entwurf.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel | Weitere Teile |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.1, V2.2 | `irrf_boden_platine_V2.1.stl` | `irrf_deckel_platine_V2.1.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.3 | `irrf_boden_platine_V2.3.stl` | `irrf_deckel_platine_V2.3.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.4 | `irrf_boden_platine_V2.4.stl` | `irrf_deckel_platine_V2.4.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.6 | `irrf_boden_v25.stl` | `irrf_deckel_platine_V2.6.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V3 Pro | `irrf_boden_platine_V3.0-Pro.stl` | `irrf_deckel_platine_V3.0-Pro.stl` | `irrf_stoessel.stl` (zwei Stück) |

In den Dateinamen bedeutet `stoessel` die Tasterverlängerung, `stopfen` den Blindstopfen und `led_huelse` die Abstandshülse für eine Infrarot-LED. `platine_V2.1` nennt die Fassung der Platine, für die die Datei erstellt wurde. In den älteren Dateinamen steht `_v2` für V2.0 und `_v25` für V2.5. Diese Dateien behalten ihre Namen, damit bestehende Verweise gültig bleiben; die Tabelle oben zeigt, welche Datei zu welcher Fassung gehört.

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel führt. Mit ihm wird der Taster der Platine bei montiertem Deckel gedrückt. Die V3 Pro hat einen zweiten Taster desselben Typs (SW2, BOOT). Für ihn wird eine zweite Tasterverlängerung gebraucht.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. Diese Öffnung hat in allen Deckeln für V1.1 bis V2.6 dieselben Maße. Der Deckel für die V3 Pro hat keine solche Öffnung (siehe V3 Pro).
- **V1.1:** Nur der Boden `irrf_boden.stl` und der Deckel `irrf_deckel.stl` sind durch einen Druck an einer Platine V1.1 geprüft. Die Tasterverlängerung und der Blindstopfen haben den Status Entwurf.
- **V1.2 und V1.3:** Diese Fassungen haben den Status Entwurf. Ihre Fertigungsdaten haben dieselbe Lage aller Bauteile und dieselben Bauteilbohrungen wie die Fertigungsdaten der V1.1. Die Dateien für V1.1 gelten deshalb auch für sie.
- **V2.0:** Der Deckel ist der Deckel für V1.1 mit einem zusätzlichen Loch. Das Loch befindet sich über der Infrarot-LED LED7, die bei dieser Fassung aufrecht steht. Die LED wird auf die Abstandshülse (Länge 21,5 mm) gesetzt, sodass ihre Spitze 0,8 mm unter der Außenseite des Deckels endet. Der Boden für V2.0 ist dieselbe Datei wie für V1.1. Diese Zuordnung ergibt sich aus der Quelldatei: Der Deckel für V2.0 verwendet dieselben Wandöffnungen wie der Deckel für V1.1.
- **V2.1 bis V2.4:** Die Infrarot-LEDs, der Infrarot-Empfänger, die LEDs, der Taster, die XLR-Anschlüsse, die Relaisklemme und die Stiftleiste J4 liegen an denselben Stellen wie auf der V2.5. Die Unterschiede liegen an der linken Wand:
  - **Antennenanschlüsse:** V2.1 bis V2.4 haben die kurzen Antennenanschlüsse der V1.1 (Gewindeteil 8,5 mm). Das Gewinde ragt nur 0,57 mm über die Außenseite der Wand hinaus, die Mutter der Antenne reicht deshalb durch die Wand ins Gehäuse. Die Löcher sind deshalb so groß wie in den Dateien für V1.1 (14,4 mm und 15,0 mm) und liegen auf der Achse 6,5 mm über der Platine, die an einer Platine V1.1 gemessen wurde.
  - **3,5-mm-Buchse:** Auf V2.1 bis V2.3 endet der Kragen der Buchse 0,52 mm innerhalb der Wand. Um das Loch hat die Wand eine Mulde mit 9,5 mm Durchmesser und 0,6 mm Tiefe, damit der Stecker ganz eingesteckt werden kann. Der Griff des Steckers darf deshalb nicht breiter als 9,5 mm sein. Auf V2.4 endet der Kragen bündig mit der Außenseite der Wand.
  - **USB-C-Buchse:** Auf V2.1 und V2.2 endet die Buchse 2,30 mm hinter der Außenseite der Wand. Die Öffnung ist 13,5 mm breit, wie in den Dateien für V1.1. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation). Ab V2.3 endet die längere Buchse bündig mit der Außenseite der Wand, und die Öffnung ist nur so groß wie ihr Metallgehäuse.

  Die V2.2 hat dieselbe Lage aller Bauteile wie die V2.1 und verwendet dieselben Dateien.
- **V2.5:** Die Öffnungen entsprechen den Anschlüssen dieser Fassung. Die Öffnung für die USB-C-Buchse ist nur so groß wie das Metallgehäuse der Buchse. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,6 mm. Die beiden Löcher für die Antennenanschlüsse haben einen Durchmesser von 7,0 mm. Jedes dieser drei Löcher liegt zur Hälfte im Boden und zur Hälfte im Deckel. Jede der vier Infrarot-LEDs, die bei dieser Fassung liegend eingebaut sind, hat ein eigenes Loch mit einem Durchmesser von 6,0 mm.
- **V2.6:** Die Anschlüsse, die LEDs und der Taster liegen an denselben Stellen wie auf der V2.5. Deshalb wird der Boden für V2.5 verwendet. Der Deckel hat zwei Schächte, einen über dem Schiebeschalter SW2 (Stellungen „<TERM“ und „THRU>“) und einen über der Steckbrücke JP1. Jeder Schacht ist eine gedruckte Wand, die von der Deckelfläche bis 1,5 mm (SW2) bzw. 1,2 mm (JP1) über die Platine reicht. Der SW2-Schacht lässt auf jeder Seite des Schalterkörpers 2 mm Platz. Über dem Chip U8 endet seine Wand 0,4 mm über dem Chip. Der JP1-Schacht lässt links und am oberen Ende der Stiftleiste 2 mm Platz. Seine rechte Seite ist die Wand des Gehäuses (3,2 mm von der Stiftleiste). Am unteren Ende bleiben 0,7 mm; die Steckbrücke wird von links und rechts gegriffen. Die untere Wand des JP1-Schachts ist 1,2 mm dick und liegt 0,62 mm vom Ende der Stiftleiste J4 entfernt (0,47 mm bei der größten Länge von J4 laut Datenblatt). Die Steckbrücke kann nicht ins Gehäuse fallen. Die Lüftungsschlitze der rechten Wand beginnen oberhalb des JP1-Schachts.
- **V3 Pro:** Die linke, die obere und die untere Wand sind dieselben wie für V2.5. Die Unterschiede:
  - **RJ45-Buchse J12** in der rechten Wand. Ihre Vorderseite liegt 2,94 mm hinter der Außenseite der Wand. Die Öffnung (16,6 mm breit, bis 14,3 mm über der Platine) lässt die ganze Vorderseite mit beiden LEDs frei. Die Rastnase des Steckers zeigt nach unten. Unter der Rastnase ist die Mauer des Bodens auf 8 mm Breite bis 4 mm unter die Oberseite der Platine abgesenkt, damit eine Fingerkuppe die Rastnase erreicht.
  - **Stiftleiste J4** liegt 1,78 mm vom Rand der Platine. Der Blindstopfen der früheren Deckel säße dort auf der Stiftleiste. Stattdessen hat der Deckel über J4 einen Schacht, und das Kabel verlässt das Gehäuse durch den Deckel. Der Schacht lässt links 2 mm und am unteren Ende der Stiftleiste 1,75 mm Platz. Seine rechte Seite ist die Wand des Gehäuses (1,1 mm von der Stiftleiste), seine obere Seite die RJ45-Buchse (0,54 mm bis zu den Schirmfedern der Buchse). Die Stiftleiste ist laut Datenblatt 13,2 mm lang.
  - **Schiebeschalter SW3** (Stellungen „<TERM“ und „THRU>“) liegt an der Stelle von SW2 der V2.6. Der Deckel hat darüber denselben Schacht.
  - **Taster SW2 (BOOT)** wird mit einer zweiten Tasterverlängerung durch ein eigenes Loch im Deckel gedrückt.
  - **PoE-Modul U9:** laut Datenblatt höchstens 13,9 mm hoch. Seine Oberseite liegt 15,1 mm unter der Innenseite des Deckels.
  - **Lüftungsschlitze der rechten Wand:** drei Schlitze zwischen dem Schraubendom in der unteren rechten Ecke und dem Schacht über J4 sowie sieben Schlitze zwischen der RJ45-Buchse und der oberen Wand. Alle Schlitze dieses Gehäuses zusammen haben eine offene Fläche von etwa 890 mm² (Deckel für V2.6: etwa 930 mm²).

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_boden.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_deckel.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_stopfen.stl` | Entwurf. Ein Probedruck eines früheren Stands in PLA wurde nicht verwendet. Der jetzige Stand ist nicht gedruckt. |
| `irrf_stoessel.stl` | Entwurf |
| `irrf_deckel_v2.stl` | Entwurf. Ein Probedruck eines früheren Stands in PLA wurde an einer Platine V1.1 geprüft. |
| `irrf_led_huelse.stl` | Entwurf |
| `irrf_boden_platine_V2.1.stl`, `irrf_deckel_platine_V2.1.stl` | Entwurf |
| `irrf_boden_platine_V2.3.stl`, `irrf_deckel_platine_V2.3.stl` | Entwurf |
| `irrf_boden_platine_V2.4.stl`, `irrf_deckel_platine_V2.4.stl` | Entwurf |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Entwurf |
| `irrf_deckel_platine_V2.6.stl` | Entwurf |
| `irrf_boden_platine_V3.0-Pro.stl`, `irrf_deckel_platine_V3.0-Pro.stl` | Entwurf |

Der Boden und der Deckel für V1.1 passen zu einer Platine dieser Fassung. Das bedeutet nicht, dass sie fehlerfrei sind. Die Dateien für V2.0 bis V3 Pro enthalten die späteren Verbesserungen, sind aber nicht durch einen Druck belegt.

## Probedrucke und Korrekturen für V1.1

1. **Stand vom 02.11.2026, Druck in ASA, an einer Platine V1.1 geprüft.** Der Steg zwischen den beiden Antennenöffnungen brach beim Einsetzen der Platine ab. Der Entriegelungshebel (PUSH) des XLR-Anschlusses DMX OUT ließ sich nicht drücken. Es gab keine Öffnungen für Infrarot-LEDs, die liegend eingelötet sind. Die Unterseite der Platine war durch die Öffnungen sichtbar. Korrekturen: eine gemeinsame Öffnung für die 3,5-mm-Buchse und die beiden Antennenanschlüsse; eine Lücke in der Wand über dem Entriegelungshebel; ein Fenster in der oberen Wand für die Infrarot-LEDs und den Infrarot-Empfänger; Mauern auf dem Boden unter allen Öffnungen; ein Blindstopfen für die Öffnung von J4.
2. **Probedruck in PLA.** Die Füße der Antennen lagen am Gehäuse an. Der Deckel verdeckte den Entriegelungshebel weiterhin. Korrekturen: Die Öffnungen für die Antennen wurden ringsum um 2 mm vergrößert; die Lücke über dem Entriegelungshebel reicht jetzt auch in die Deckelfläche hinein.
3. **Probedruck des Deckels in PLA.** Die Lücke über dem Entriegelungshebel war etwa 0,5 mm zu flach. Der Boden hob sich beim Anziehen der Schrauben an einer Ecke ab. Korrekturen: Die Lücke wurde vertieft; die Schraubdome des Deckels liegen jetzt auf der Platine auf, und die Wand des Deckels endet 0,2 mm über dem Boden; die untere Hälfte der Öffnung für die 3,5-mm-Buchse und die Antennenanschlüsse wird jetzt von einer Mauer des Bodens gebildet; die Mauer des Bodens unter den Infrarot-LEDs endet jetzt auf Höhe der Oberseite der Platine; im Deckel wurden Stützrippen ergänzt.
4. **Probedruck des Deckels in PLA, mit den Stützrippen.** Die Schraubdome brachen beim Eindrehen der Schrauben. Das Filament dieses Drucks war von schlechter Qualität. Der Deckel wurde lose auf die Platine gesetzt. In dieser Lage passte er, einschließlich der Stützen an den XLR-Anschlüssen, an der USB-C-Buchse und an der 3,5-mm-Buchse.
5. **Messung an einer Platine V1.1.** Die Achse der Antennenanschlüsse liegt 6,5 mm über der Platine. Im Modell waren 4,2 mm angenommen. Die Löcher für die Antennen wurden auf die gemessene Höhe gesetzt.
6. **Druck von Boden und Deckel in ASA.** Das sind die jetzigen Dateien. Sie passen zu einer Platine der Fassung V1.1.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Die Prüfung an einer Platine V1.1 hat sie bestätigt.
- **Entriegelungshebel von DMX OUT:** Die Wand und die Deckelfläche sind über dem Hebel auf einer Breite von 18 mm offen.
- **Infrarot-LEDs bei V1.1 bis V1.3:** Der Deckel hat in der oberen Wand ein Fenster für die Infrarot-LEDs und den Infrarot-Empfänger. In der Deckelfläche hat er keine Löcher für Infrarot-LEDs. Der Deckel ist für Infrarot-LEDs ausgelegt, die liegend eingelötet sind und über die obere Platinenkante nach außen zeigen. So waren sie bei der Prüfung an der Platine V1.1 eingebaut.
- **Antennenanschlüsse bei V2.5, V2.6 und V3 Pro:** Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Laut Zeichnung des Herstellers (Kinghelm KH-SMA-KWE17-G) ragt das Gewinde 9,1 mm über die Außenseite der Wand hinaus; Zahnscheibe (9,5 mm) und Mutter (8 mm Schlüsselweite) belegen davon 2,8 mm. Im Modell berühren Anschluss, Zahnscheibe und Mutter weder den Boden noch den Deckel. Die Befestigung mit Zahnscheibe und Mutter hat den Status Entwurf.
- **Schächte bei V2.6 und V3 Pro:** eine gedruckte, 1,6 mm dicke Wand um jede Öffnung des Deckels über einem Schalter, einer Steckbrücke oder einer Stiftleiste. Der Schacht reicht von der Deckelfläche bis 1,2 mm bis 1,5 mm über die Platine. Wo höhere flache Bauteile unter der Wand liegen, endet er höher: neben dem Schiebeschalter 0,4 mm über dem Chip U8 (V2.6 und V3 Pro), am Schacht über J4 der V3 Pro 1,9 mm über der Platine. Öffnung und Schacht lassen auf jeder Seite etwa 2 mm Platz für eine Zange oder einen Schraubendreher, außer wenn die Wand des Gehäuses oder ein hoher Anschluss diese Seite bildet.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. Material der geprüften Teile: ASA. Material der Probedrucke: PLA.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Abstandshülse werden stehend gedruckt.
- Die Schächte der Deckel für V2.6 und V3 Pro stehen auf der Innenseite der Deckelfläche. Sie werden zusammen mit dem Deckel gedruckt.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel gesteckt. Ihr Kragen verhindert, dass sie herausfällt. Bei der V3 Pro wird eine zweite Tasterverlängerung in das Loch über SW2 (BOOT) gesteckt.
3. Wenn der Blindstopfen verwendet wird (V1.1 bis V2.6), wird er von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt. Bei der V3 Pro wird ein Kabel zu J4 durch den Schacht über J4 geführt. Das Kabel lässt sich auch bei montiertem Deckel durch den Schacht auf J4 stecken.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

## Bedienung bei montiertem Deckel

- Der Taster wird mit der Tasterverlängerung gedrückt.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Relaisklemme.
- Der Deckel hat Löcher über den LEDs PWR, S1 und S2.
- Bei V1.1 bis V2.6 hat eine Wand eine Öffnung für ein Kabel zur Stiftleiste J4. Bei der V3 Pro verlässt das Kabel zu J4 das Gehäuse durch den Schacht im Deckel.
- Bei der V2.6 wird der Schiebeschalter SW2 durch seinen Schacht mit einem kleinen Schraubendreher oder einem Stift umgestellt. Die Steckbrücke JP1 wird durch ihren Schacht mit einer Zange oder einer Pinzette erreicht.
- Bei der V3 Pro wird der Schiebeschalter SW3 durch seinen Schacht umgestellt. Der Taster SW2 (BOOT) wird mit der zweiten Tasterverlängerung gedrückt. Die RJ45-Buchse ist von außen zugänglich.
- Bei V1.1 bis V2.6 ist die USB-Buchse des ESP32-Moduls bei montiertem Deckel nicht zugänglich.

## OpenSCAD-Quelldateien

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Die Variable `teil` am Anfang der Datei wählt das Teil. Der Name des Teils bestimmt die Fassung. Für die Teile `"boden_v21"` und `"deckel_v21"` wählt die Variable `fassung` die Fassung der Platine:

| Wert von `teil` | Teil | Fassung |
|---|---|---|
| `"boden"`, `"deckel"` | Boden, Deckel | V1.1 bis V1.3 |
| `"deckel_v2"`, `"led_huelse"` | Deckel, Abstandshülse | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | Boden, Deckel | V2.1 bis V2.5, gewählt mit `fassung`: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"` oder `"V2.5"` (Vorgabe). V2.2 ergibt dieselben Teile wie V2.1. |
| `"deckel_v26"` | Deckel | V2.6 (Boden: `"boden_v21"` mit der Vorgabe für `fassung`) |
| `"boden_v3"`, `"deckel_v3"` | Boden, Deckel | V3 Pro (mit der Vorgabe für `fassung`) |
| `"stoessel"`, `"stopfen"` | Tasterverlängerung, Blindstopfen | alle |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Beispiel für die Kommandozeile:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V2.3.stl -D "teil=\"deckel_v21\"" -D "fassung=\"V2.3\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

## Bekannte Grenzen

- Nur der Boden und der Deckel für V1.1 sind in ihrem jetzigen Stand durch einen Druck an einer Platine geprüft.
- Die Zuordnung zu V1.2 und V1.3 wurde nicht an einer Platine geprüft.
- Die Maße der Teile für V2.0 bis V3 Pro stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen. Die Achse der Antennenanschlüsse wurde an einer Platine V1.1 gemessen.
- V3 Pro: Auf der rechten Seite lässt der Schacht über J4 zwischen Stiftleiste und Gehäusewand nur 1,1 mm, am oberen Ende 0,54 mm bis zu den Schirmfedern der RJ45-Buchse. Stecker auf J4 werden links und am unteren Ende (1,75 mm) gegriffen.
- V3 Pro: Ob eine Fingerkuppe die Rastnase eines RJ45-Steckers durch die abgesenkte Mauer des Bodens erreicht, ist nicht erprobt.
- V3 Pro: Die RJ45-Buchse hat keine Stützrippe vom Deckel. Die Wand über ihrer Vorderseite endet 0,3 mm über den Schirmfedern.
- V3 Pro: Die Wärme im Gehäuse ist nur abgeschätzt: etwa 2,4 W bei üblicher Last mit PoE, davon etwa 1,2 W aus dem PoE-Modul mit Gleichrichter und Grundlast, dem LAN-Controller W5500 und dem Spannungsregler. Eine Temperatur wurde nicht gemessen.
- V2.1 bis V2.3: Der Griff des 3,5-mm-Steckers darf nicht breiter als 9,5 mm sein (Mulde in der Wand, siehe oben).
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels. Bei einem Probedruck in PLA brachen die Schraubdome (siehe „Probedrucke und Korrekturen für V1.1“).

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
