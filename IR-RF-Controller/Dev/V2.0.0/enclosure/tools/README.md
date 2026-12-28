<a name="bending-block-and-soldering-jig-for-the-infrared-leds-ir-rf-controller-dev-v20" id="bending-block-and-soldering-jig-for-the-infrared-leds-ir-rf-controller-dev-v20"></a>

# Bending block and soldering jig for the infrared LEDs (IR-RF-Controller Dev V2.0.0)

This folder contains two 3D-printed aids for the infrared LEDs that lie flat on the [IR-RF-Controller Dev V2.0.0](../../README.md) and point outwards over the top edge of the board. The bending block forms the leads of every LED with the same distance between the LED and the bend. The soldering jig holds all horizontal infrared LEDs of the board at the same height and in the same direction while they are soldered.

**Design.** Both parts are derived from the fabrication data and the datasheets. They are not verified by a print.

## Files

| File | Purpose |
|---|---|
| `irrf_ir_led_jig.scad` | OpenSCAD source file for both parts (parameters at the top of the file). |
| `irrf_ir_led_bend_block.stl` | Bending block for one 5 mm infrared LED at a time. The same block applies to all revisions from Dev V2.0.0 onwards. |
| `irrf_ir_led_solder_jig_v20.stl` | Soldering jig for the three horizontal LEDs LED2, LED3 and LED4 of this revision; the jig has a recess for the infrared receiver U5 between LED3 and LED4. |
| `bend_block.png`, `view_bend.png` | Bending block alone and with a bent LED. |
| `solder_jig_v20.png` | Soldering jig alone. |
| `view_board_v20_inside.png`, `view_board_v20_outside.png` | Soldering jig on the board with the LEDs, seen from the board and from outside. |

The soldering jig `irrf_ir_led_solder_jig_v20.stl` is generated with `-D "part=\"solder_jig\"" -D "group=\"V2.0\""`, the bending block with `-D "part=\"bend_block\""`.

## Dimensions and derivation

- **LEDs:** LED2 and LED3 are Everlight IR333-A, LED4 is a Vishay TSAL6400. LED7 (TSAL6400) stands upright on this revision and is not covered by the jig. Both types have a body diameter of 5.0 mm, a flange of 5.8 mm (TSAL6400) or 5.9 mm (IR333-A), a length of 8.6 to 8.7 mm from the rear face of the flange to the tip and square leads of 0.5 mm with a pitch of 2.54 mm.
- **Position on the board:** the pad rows of these LEDs lie at y = 86.36 mm, 7.62 mm from the top edge of the board. The LEDs are at x = 33.02 (LED2), 39.62 (LED3) and 54.36 (LED4) mm (fabrication data, placement file).
- **Bend:** the straight part of the lead between the rear face of the flange and the start of the bend is 3.0 mm long. Everlight specifies at least 3 mm between a bend and the epoxy body for its LED lamps; Vishay specifies soldering at 2 mm from the case for the TSAL6400. The inner radius of the bend is 0.5 mm. The distance from the rear face of the flange to the centre line of the vertical lead is therefore 3.75 mm.
- **Result on the board:** the flange rests on the board, so that the axis of the LED lies 2.9 mm (TSAL6400) or 2.95 mm (IR333-A) above the board. The rear face of the flange lies 3.75 mm in front of the pad row (y = 90.11 mm). The tip of the LED lies at y = 98.7 mm, 1.9 mm beyond the outer face of the top wall of the enclosure (y = 96.78 mm).
- **Enclosure:** the lid of this revision has a window in the top wall for the horizontal LEDs and the receiver. The bent LEDs were checked in the model against the base and the lid: no overlap.
- **Soldering jig:** each LED lies in a slot of 5.4 mm width with a round top. The top of the slot is 5.72 mm above the board. An LED with nominal dimensions has 0.27 mm of play upwards; an LED with the largest datasheet dimensions (flange 6.2 mm, body 5.2 mm) touches the top of the slot. The jig reaches no closer than 0.79 mm to the front face of the flange and touches neither the leads nor the board in the area of the solder joints. The tips of the LEDs protrude about 1.2 mm beyond the outer face of the jig.

## Bending

1. The LED is placed in the groove of the bending block with its flange in the pocket and the rear face of the flange against the stop. The long lead (anode) lies in the channel marked "A", the flat side of the flange is on the side marked "K".
2. While the LED is held in the groove, both leads are pressed over the edge and down into the two channels of the front face. The front face leans back by 3 degrees, so that the leads can be bent slightly past the right angle and spring back to approximately 90 degrees.
3. The leads are not shortened before soldering.

## Soldering

1. The bent LEDs are inserted from the top side, with the anode in the square pad. The flange rests on the board, and the LED points over the top edge of the board.
2. The soldering jig is placed from above over the LEDs. Its two bosses sit on the two upper mounting holes (x = 26.54 mm and 62.48 mm, y = 90.17 mm). Two screws M3 × 8 from the bottom side of the board hold the jig. The screws cut their own thread in the bosses, as in the lid of the enclosure (core hole 2.7 mm). Screws from M3 × 6 to M3 × 10 can be used.
3. All LED tips protrude equally from the outer face of the jig if all LEDs are bent alike.
4. The board is turned over. The LEDs then rest against the tops of the slots. The leads are soldered on the bottom side and shortened.
5. The screws are removed and the jig is lifted off.

The bosses have the same diameter and position as the screw posts of the enclosure lid. The jig was checked in the model against the socket J2 of the DevKit (Dev boards) and the parts near the top edge of the Pro boards. It is recommended to solder the infrared LEDs before a DevKit is plugged in.

## How to use

The overview image shows the steps in sequence; the individual images follow below.

![Overview of all steps](tools_howto.png)

**1. The two tools.** The bending block forms the leads of one LED, the soldering jig holds all 3 horizontal LEDs while they are soldered. The jig of this revision has a recess for the infrared receiver U5 between two LEDs.

![The two tools](howto_1_tools.png)

**2a. Bending, inserting the LED.** The LED lies in the groove of the block with the rear face of the flange against the stop. The long lead (anode) lies on the side marked "A".

![LED in the bending block before bending](howto_2a_bend_before.png)

**2b. Bending, pressing down.** Both leads are pressed over the edge into the two channels. The bend lies 3 mm from the flange.

![LED in the bending block after bending](howto_2b_bend_after.png)

**3. Inserting.** The bent LEDs are inserted from the top side. The anode (long lead) goes into the square pad, the flange lies flat on the board and the LED points out over the board edge.

![Bent LEDs inserted in the board](howto_3_insert.png)

**4. Placing the jig.** The soldering jig is lowered over the LEDs from above. Its two bosses sit on the two upper mounting holes and are held by two screws M3 x 8 from the bottom side of the board.

![Soldering jig above the board with the two screws](howto_4_jig.png)

**5. Soldering.** The board is turned over, so that the LEDs rest in the slots of the jig. The leads are soldered on the bottom side and then trimmed.

![Board turned over, LEDs resting in the slots, soldering](howto_5_solder.png)

**6. Result.** All LEDs point in the same direction and protrude equally. The tips lie 1.9 mm beyond the outer face of the wall of the enclosure.

![Result with the enclosure wall and top view](howto_6_result.png)

The images are rendered from the 3D models. The board and the enclosure wall are simplified.

## Printing

- Material PETG or ASA, layer height 0.2 mm, no supports.
- Bending block: as in the STL file, with the bottom face on the bed and the groove open upwards.
- Soldering jig: as in the STL file, with the top face on the bed and the slots open upwards. The labels are engraved into the top face.
- Wall thickness at least 1.2 mm. The clearance between LED and jig is 0.2 mm per side.
- During soldering, the jig lies on the top side of the board and the solder joints are on the bottom side. The roof of the jig ends 5.5 mm in front of the pad row. The bosses are 3.4 mm or more from the centre of the nearest LED pad. There are no thin webs near the solder joints.

## Checks in the model

- Soldering jig against the board, the LEDs (nominal dimensions and largest datasheet dimensions, bend position ±0.3 mm), the receiver U5, the socket J2, a plugged DevKit, the parts C28, R44 and U12 of the Pro boards and the screw heads: no overlap.
- Bent LEDs (nominal and largest dimensions) against the base and the lid of the enclosure of this revision: no overlap.

## Anleitung

Das Übersichtsbild zeigt die Schritte in der Reihenfolge, die Einzelbilder folgen darunter. Die Beschriftung der Bilder ist englisch.

![Übersicht aller Schritte](tools_howto.png)

**1. Die beiden Werkzeuge.** Der Biegeblock formt die Beine einer LED, die Einlötlehre hält beim Löten alle 3 liegenden LEDs. Die Lehre dieser Fassung hat zwischen zwei LEDs eine Aussparung für den Infrarot-Empfänger U5.

**2a. Biegen, LED einlegen.** Die LED liegt mit der Rückseite des Kragens am Anschlag in der Mulde des Blocks. Das lange Bein (Anode) liegt auf der mit „A“ markierten Seite.


**2b. Biegen, herunterdrücken.** Beide Beine werden über die Kante in die zwei Rillen gedrückt. Die Biegung liegt 3 mm vom Kragen entfernt.

**3. Einsetzen.** Die gebogenen LEDs werden von der Bestückungsseite eingesteckt. Die Anode (langes Bein) kommt in das eckige Pad, der Kragen liegt flach auf der Platine und die LED zeigt über die Platinenkante hinaus.

**4. Lehre aufsetzen.** Die Einlötlehre wird von oben über die LEDs gesenkt. Ihre beiden Dome sitzen auf den zwei oberen Befestigungslöchern und werden von unten mit zwei Schrauben M3 x 8 gehalten.

**5. Löten.** Die Platine wird umgedreht, sodass die LEDs in den Schlitzen der Lehre anliegen. Die Beine werden auf der Unterseite verlötet und anschließend gekürzt.

**6. Ergebnis.** Alle LEDs zeigen in dieselbe Richtung und stehen gleich weit heraus. Die Spitzen liegen 1,9 mm außerhalb der Außenfläche der Gehäusewand.


Die Bilder sind aus den 3D-Modellen gerendert. Platine und Gehäusewand sind vereinfacht dargestellt.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.
