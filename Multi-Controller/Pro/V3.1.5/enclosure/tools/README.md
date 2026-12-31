# Bending tools and soldering jig for the infrared LEDs and the infrared receiver (Multi-Controller Pro V3.1.5)

This folder contains 3D-printed aids for the infrared receiver U5 and for the infrared LEDs that lie flat on the [Multi-Controller Pro V3.1.5](../../README.md) and point outwards over the top edge of the board. The bending block forms the leads of every LED with the same distance between the LED and the bend. The bending tool for the receiver moves its leads by 1.55 mm, so that its lens stands in the window of the enclosure. The soldering jig holds the receiver and all horizontal infrared LEDs of the board in their position while they are soldered.

**Design.** All parts are derived from the fabrication data and the datasheets. They are not verified by a print.

## Files

| File | Purpose |
|---|---|
| `ir_led_jig.scad` | OpenSCAD source file for all parts (parameters at the top of the file). |
| `ir_led_bend_block.stl` | Bending block for one 5 mm infrared LED at a time. The block is the same as for the earlier boards and still carries the text "IR-RF V2.0+". |
| `ir_receiver_bend_tool.stl` | Bending tool for the receiver TSOP4838: die, clamp and punch in one file. |
| `ir_solder_jig_v314.stl` | Soldering jig for the receiver U5 and the four horizontal LEDs LED7, LED2, LED3 and LED4. It is the same file as for V3.1.4 and carries the text V3.1.4. The jigs of the earlier revisions do not hold the receiver. |
| `bend_block.png`, `view_bend.png` | Bending block alone and with a bent LED. |
| `solder_jig_v314.png` | Soldering jig in print position. |
| `howto_*.png` | Images of the steps below. |

The soldering jig `ir_solder_jig_v314.stl` is generated with `-D "part=\"solder_jig\"" -D "group=\"V3.1.4\""`, the bending block with `-D "part=\"bend_block\""` and the bending tool for the receiver with `-D "part=\"receiver_bend\"" -D "group=\"V3.1.4\""`.

## Dimensions and derivation

- **LEDs:** LED2 and LED3 are Vishay TSAL6100, LED4 and LED7 are Vishay TSAL6400. Both types have the same package: a body diameter of 5.0 mm, a flange of 5.8 mm, a length of 8.7 mm from the rear face of the flange to the tip and square leads of 0.5 mm with a pitch of 2.54 mm. The longer lead is the anode, the flat side of the flange marks the cathode. The jig also fits the Everlight IR333-A (flange 5.9 mm, length 8.6 mm), which was used for LED2 and LED3 before. The holes of LED2 and LED3 have a diameter of 0.91 mm; a lead at the upper limit of the datasheet tolerance (0.65 mm) can be tight in them.
- **Position on the board:** the pad rows of these LEDs lie at y = 86.36 mm, 7.62 mm from the top edge of the board. The LEDs are at x = 33.02 (LED7), 40.13 (LED2), 47.24 (LED3) and 54.36 (LED4) mm (fabrication data, placement file).
- **Bend:** the straight part of the lead between the rear face of the flange and the start of the bend is 3.0 mm long. Everlight specifies at least 3 mm between a bend and the epoxy body for its LED lamps; Vishay specifies soldering at 2 mm from the case for both types. The inner radius of the bend is 0.5 mm. The distance from the rear face of the flange to the centre line of the vertical lead is therefore 3.75 mm.
- **Result on the board:** the flange rests on the board, so that the axis of the LED lies 2.9 mm above the board (IR333-A: 2.95 mm). The rear face of the flange lies 3.75 mm in front of the pad row (y = 90.11 mm). The tip of the LED lies at y = 98.7 mm, 1.9 mm beyond the outer face of the top wall of the enclosure (y = 96.78 mm).
- **Enclosure:** each LED passes through its own hole of 5.6 mm diameter (6.2 mm at the outer face) with its axis 2.95 mm above the board. The body of 5.0 mm lies in the wall, the dome protrudes beyond it.
- **Soldering jig:** each LED lies in a slot of 5.4 mm width with a round top. The top of the slot is 5.80 mm above the board. An LED with nominal dimensions has 0.35 mm of play upwards, an LED with the largest datasheet dimensions (flange 6.2 mm, body 5.2 mm) 0.10 mm. The jig reaches no closer than 0.79 mm to the front face of the flange and touches neither the leads nor the board in the area of the solder joints. The tips of the LEDs protrude about 1.2 mm beyond the outer face of the jig.
- **Receiver U5:** Vishay TSOP4838, body 6.0 × 6.95 mm, 5.6 mm deep with the lens. The leads get two bends of 45 degrees and run 1.55 mm further out above them. The bottom of the body then stands 4.70 mm above the board, the axis of the lens 8.95 mm above the board, and the tip of the lens ends flush with the outer face of the wall (y = 96.78 mm). The first bend is about 2.6 mm from the body; Vishay specifies at least 1.5 mm between the package and a bend.
- **Holder for the receiver:** a pocket at the left end of the jig, with 0.2 mm of clearance beside and behind the body. When the board is turned over, the top of the body rests on the bottom of the pocket. This sets the height of the receiver.

## Bending

1. The LED is placed in the groove of the bending block with its flange in the pocket and the rear face of the flange against the stop. The long lead (anode) lies in the channel marked "A", the flat side of the flange is on the side marked "K".
2. While the LED is held in the groove, both leads are pressed over the edge and down into the two channels of the front face. The front face leans back by 3 degrees, so that the leads can be bent slightly past the right angle and spring back to approximately 90 degrees.
3. The leads are not shortened before soldering.

Receiver:

1. The receiver is placed into the die on its back, with the lens up. The bottom of its body rests against the ridge, the leads lie across the ridge.
2. The clamp is placed on the leads directly beside the body and pressed down by hand. It holds the leads while they are bent, so that the body takes no force.
3. The punch is pressed down behind the clamp. The leads are then 1.55 mm lower, towards the back of the receiver.
4. The leads are not shortened before soldering. They are only bent before soldering, never afterwards.

## Soldering

1. The bent LEDs are inserted from the top side, with the anode in the square pad. The flange rests on the board, and the LED points over the top edge of the board. The bent receiver is inserted into U5 with the lens towards the board edge. Its body stands above the edge of the board.
2. The soldering jig is placed from above over the LEDs and the receiver. Its two bosses sit on the two upper mounting holes (x = 26.54 mm and 62.48 mm, y = 90.17 mm). Two screws M3 × 8 from the bottom side of the board hold the jig. The screws cut their own thread in the bosses, as in the lid of the enclosure (core hole 2.7 mm). Screws from M3 × 6 to M3 × 10 can be used.
3. All LED tips protrude equally from the outer face of the jig if all LEDs are bent alike.
4. The board is turned over. The LEDs then rest against the tops of the slots, and the receiver rests in its pocket. The receiver must be pushed in until it touches the bottom of the pocket. The leads are soldered on the bottom side and shortened.
5. The screws are removed and the jig is lifted off.

The bosses have the same diameter and position as the screw posts of the enclosure lid. The jig was checked in the model against the socket J2 of the DevKit (Dev boards) and the parts near the top edge of the Pro boards.

## How to use

**1. The tools.** The bending block forms the leads of one LED, the bending tool those of the receiver. The soldering jig holds the receiver and all 4 horizontal LEDs while they are soldered.

![The tools](howto_1_tools.png)

**2a. Bending, inserting the LED.** The LED lies in the groove of the block with the rear face of the flange against the stop. The long lead (anode) lies on the side marked "A".

![LED in the bending block before bending](howto_2a_bend_before.png)

**2b. Bending, pressing down.** Both leads are pressed over the edge into the two channels. The bend lies 3 mm from the flange.

![LED in the bending block after bending](howto_2b_bend_after.png)

**2c. Receiver, inserting and clamping.** The receiver lies on its back in the die, the lens points up. The clamp presses the leads down directly beside the body.

![Receiver in the die with the clamp](howto_2c_receiver_clamp.png)

**2d. Receiver, bending.** The clamp stays pressed. The punch presses the leads down by 1.55 mm.

![Receiver after bending](howto_2d_receiver_bend.png)

**3. Inserting.** The bent LEDs are inserted from the top side. The anode (long lead) goes into the square pad, the flange lies flat on the board and the LED points out over the board edge. The receiver goes into U5, its lens points in the same direction.

![Bent LEDs inserted in the board](howto_3_insert.png)

**4. Placing the jig.** The soldering jig is lowered over the LEDs and the receiver from above. Its two bosses sit on the two upper mounting holes and are held by two screws M3 x 8 from the bottom side of the board.

![Soldering jig above the board](howto_4_jig.png)

**5. Soldering.** The board is turned over, so that the LEDs rest in the slots and the receiver in the pocket of the jig. All leads are soldered on the bottom side and then trimmed.

![Board turned over, LEDs resting in the slots, soldering](howto_5_solder.png)

**6. Result.** All LEDs point in the same direction and protrude equally. The tips lie 1.9 mm beyond the outer face of the wall of the enclosure. The lens of the receiver ends flush with this face.

![Result with the base of the enclosure](howto_6_result.png)

The images are rendered from the 3D models. The board is simplified.

## Printing

- Material PETG or ASA, layer height 0.2 mm, no supports. With this layer height, the depth of the pocket for the receiver is exact.
- Bending tool for the receiver: as in the STL file. The three parts lie side by side: the die with its bottom on the bed, the punch upside down, the clamp flat.
- Bending block: as in the STL file, with the bottom face on the bed and the groove open upwards.
- Soldering jig: as in the STL file, with the top face on the bed and the slots open upwards. The labels are engraved into the top face.
- Wall thickness at least 1.2 mm. The clearance between LED and jig is 0.2 mm per side.
- During soldering, the jig lies on the top side of the board and the solder joints are on the bottom side. The roof of the jig ends 5.5 mm in front of the pad row. The bosses are 3.4 mm or more from the centre of the nearest LED pad. There are no thin webs near the solder joints.

## Checks in the model

- Soldering jig against the board, the LEDs (nominal dimensions and largest datasheet dimensions, bend position ±0.3 mm), the bent receiver U5, the capacitor C12, the socket J2, the parts C28, R44 and U12 of the Pro boards and the screw heads: no overlap.
- Bending tool for the receiver, closed, against the bent receiver: the parts touch, no overlap.
- Bent LEDs with nominal dimensions and the bent receiver against the base and the lid of the enclosure of this revision: no overlap. For LEDs with the largest datasheet dimensions, 0.05 mm remain between the body and the hole (calculated).

## Anleitung

Die Bilder zu den Schritten stehen oben im Abschnitt [How to use](#how-to-use). Ihre Beschriftung ist englisch.

**1. Die Werkzeuge.** Der Biegeblock formt die Beine einer LED, das Biegewerkzeug die des Infrarot-Empfängers. Die Einlötlehre hält beim Löten den Empfänger und alle 4 liegenden LEDs.

**2a. Biegen, LED einlegen.** Die LED liegt mit der Rückseite des Kragens am Anschlag in der Mulde des Blocks. Das lange Bein (Anode) liegt auf der mit „A“ markierten Seite.

**2b. Biegen, herunterdrücken.** Beide Beine werden über die Kante in die zwei Rillen gedrückt. Die Biegung liegt 3 mm vom Kragen entfernt.

**2c. Empfänger, einlegen und klemmen.** Der Empfänger liegt mit dem Rücken in der Form, die Linse zeigt nach oben. Die Unterseite des Körpers liegt am Steg an. Das Klemmstück drückt die Beine direkt neben dem Körper herunter und bleibt gedrückt, damit der Körper keine Kraft aufnimmt.

**2d. Empfänger, biegen.** Der Stempel drückt die Beine hinter dem Klemmstück um 1,55 mm nach unten, zur Rückseite des Empfängers hin. Die Beine werden vor dem Löten nicht gekürzt und nach dem Löten nicht mehr gebogen.

**3. Einsetzen.** Die gebogenen LEDs werden von der Bestückungsseite eingesteckt. Die Anode (langes Bein) kommt in das eckige Pad, der Kragen liegt flach auf der Platine und die LED zeigt über die Platinenkante hinaus. Der Empfänger kommt in U5, seine Linse zeigt in dieselbe Richtung.

**4. Lehre aufsetzen.** Die Einlötlehre wird von oben über die LEDs und den Empfänger gesenkt. Ihre beiden Dome sitzen auf den zwei oberen Befestigungslöchern und werden von unten mit zwei Schrauben M3 x 8 gehalten.

**5. Löten.** Die Platine wird umgedreht, sodass die LEDs in den Schlitzen und der Empfänger in der Tasche der Lehre anliegen. Der Empfänger muss bis zum Grund der Tasche eingeschoben sein. Alle Beine werden auf der Unterseite verlötet und anschließend gekürzt.

**6. Ergebnis.** Alle LEDs zeigen in dieselbe Richtung und stehen gleich weit heraus. Die Spitzen liegen 1,9 mm außerhalb der Außenfläche der Gehäusewand. Die Linse des Empfängers schließt bündig mit ihr ab.

Die Bilder sind aus den 3D-Modellen gerendert. Die Platine ist vereinfacht dargestellt.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.
