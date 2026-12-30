# Enclosure for the DMX Duo LAN V1.2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [DMX Duo LAN V1.2.1](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. 5 screws M3 × 16 hold the three parts together. Seven further screws Neutrik A-SCREW-1-8 fasten the XLR sockets to the front wall: two each for J3, J5 and J4, one for J2. The base has wall tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print.

<p>
  <img src="DMX-Duo-LAN_V1.2.1_enclosure_open.png" alt="Assembled enclosure of the DMX Duo LAN V1.2.1 with a semi-transparent lid" width="49%">
  <img src="DMX-Duo-LAN_V1.2.1_enclosure_front.png" alt="Closed enclosure of the DMX Duo LAN V1.2.1, seen from the front" width="49%">
</p>

*3D view of the design, not a photo: assembled with a semi-transparent lid (left) and closed, seen from the front (right).*

<img src="DMX-Duo-LAN_V1.2.1_enclosure_3d.png" alt="Exploded view: base, board and lid of the enclosure for the DMX Duo LAN V1.2.1" width="640">

*Exploded view: base, board with parts, lid. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `dmx_duo_lan_v121_base.stl` | 1 | Base. The board lies on its 5 spacers and 9 support posts. It carries the lower half of the frames around the connectors. |
| `dmx_duo_lan_v121_lid.stl` | 1 | Lid with the screw posts, the upper half of the frames around the connectors, the supports above and behind the connectors, the light wells, the common shaft above JP1 and JP2 and the openings. |
| `dmx_duo_plunger.stl` | 1 | Button extension for the push button SW1 (BOOT). A pin through a hole in the lid. |
| `dmx_duo_light_pipe.stl` | 3 (optional) | Light guide for the light wells above the three LEDs, printed from clear filament. Without it the LEDs are seen through the open wells. |
| `dmx_duo_lan_v121_lid_high.stl` | 1 (optional) | High lid instead of the standard lid, see [High lid](#high-lid-optional). |
| `dmx_duo_plunger_high.stl` | 1 (optional) | Button extension for the high lid. |
| `dmx_duo_light_pipe_high.stl` | 3 (optional) | Light guide for the high lid. |

Further parts: 5 socket head cap screws M3 × 16 (ISO 4762) for the board; 7 screws Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, pan head) for the XLR sockets, two each for J3, J5 and J4 and one for J2, alternatively 7 tapping screws DIN 7981 ST2.9 × 9.5 with pan head; screws for the wall tabs.

## Properties of this board revision

- **Front wall:** the four XLR sockets, from left to right J3 (XLR5) and J2 (XLR3) of port DMX 1, J5 (XLR5) and J4 (XLR3) of port DMX 2. The rear wall carries the RJ45 socket J6 and the USB-C port J1. Compared with V1.2.0 the XLR sockets stand 5.20 mm and the RJ45 socket 2.95 mm further out; the USB-C port is unchanged.
- **Frames around the connectors:** each connector is enclosed on all sides. The base carries the lower half of the frame, the lid the upper half. The gap to the connector is 0.2 mm. A sloped joint between base and lid beside the RJ45 socket blocks the direct view into the enclosure. The board is still placed into the base straight from above.
- **XLR sockets J2 to J5:** the round front of each socket protrudes 0.2 mm from the outer face of the wall. The opening around it has a diameter of 22.2 mm (Neutrik panel cutout: at least 22 mm). Base and lid meet at the middle of the socket, 12.5 mm above the board. The wall in front of the flange is 2.0 mm thick, with a gap of 0.2 mm to the flange. A stop plate 4.2 mm thick behind the socket takes the insertion force (gap 0.3 mm), and a rib on the top of the socket takes lever forces upwards (gap 0.3 mm).
- **Screws of the XLR sockets:** the flange of each socket has two ears with holes on a diagonal (19.8 × 19.8 mm). The upper left ear (seen from the front) is screwed through the lid, the lower right ear of J3, J5 and J4 through the base. The screw is a Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, the mounting screw that Neutrik names for these sockets). It goes from the front through a hole of 3.2 mm in the wall into the ear and cuts its thread there. A common alternative is a tapping screw DIN 7981 ST2.9 × 9.5 with pan head. The head of the screw lies on the outside of the wall and protrudes about 2 mm. The screw is only tightened until the head rests on the wall. Tightened further, it would pull the flange across the gap of 0.2 mm against the wall and load the solder joints of the socket.
- **No screw in the lower right ear of J2:** Neutrik leads the ground contact of the socket into this screw hole. A metal screw there is connected to the isolated ground of DMX 1 and lies only about 2.0 mm from the ground copper of DMX 2 on the board (calculated). The isolation of this project requires 3.0 mm. The enclosure therefore has no hole there, and none must be drilled for a metal screw. The upper left screw of J5 stands on the same border; it keeps about 11 mm to the ground contact of J2 and about 5 mm to a plug inserted in J2 (calculated from the 3D models of the manufacturer).
- **Release lever (PUSH):** the lever lies free in front of the wall, 3.3 mm in front of its outer face, and is pressed from above or from the front. A gap of 7 mm above the opening leaves room for the arm of the lever.
- **USB-C port J1:** in the rear wall. The opening follows the oval of the metal shell with a gap of 0.2 mm; the lower half is in the base, the upper half in the lid. A rib from the lid lies on the shell, and stepped blocks from the lid behind the socket take the insertion force (gap 0.25 mm; 1.0 mm above the pin pads, 2.0 mm above the small parts behind them).
- **RJ45 socket J6:** the front of the socket is flush with the outer face of the wall, so that the latch of the network plug is free and can be pressed. The opening encloses the socket with a gap of 0.2 mm and leaves the whole front with both LEDs visible. Inside, the opening widens for the shield springs of the socket. Above the socket, two pockets of 4 mm width with a gap of about 0.45 mm give room to the two upper springs. Two ribs from the lid lie on the top of the socket (gap 0.25 mm), and a block 3 mm thick behind the socket takes the insertion force (gap 0.25 mm, 2.8 mm above the board, clear of the parts behind it).
- **Push button SW1 (BOOT):** pressed with the button extension through a hole of 5.4 mm in the lid.
- **LEDs LED1 (STAT), LED2 (CH1) and LED3 (CH2):** a light well (tube with an outer diameter of 4.4 mm, bore 2.4 mm) reaches from the lid down to 1.5 mm above each LED. The tubes keep the light of the three LEDs apart.
- **Jumpers JP1 and JP2 (termination of port 1 and port 2):** the lid has one common shaft above both jumpers (opening 12.2 × 7.0 mm). The printed walls of the shaft reach from the lid down to 1.5 mm above the board (2.1 mm on the left, above the capacitors beside the shaft), which is less than the height of a jumper (about 2.5 mm). Behind JP1 the DC/DC converter U12 forms the lower part of the wall; the printed wall ends 0.5 mm above it. A jumper can therefore only fall back into the shaft. Beside each jumper there is about 2 mm of space for pliers. In the direction of the board edge the space is smaller (0.4 mm), because the headers stand close behind the XLR sockets.
- **Markings (engraved, 0.6 mm deep):** the front of the base carries `DMX 1 ISO` below J3 and J2 and `DMX 2 ISO` below J5 and J4. ISO means that the DMX port is electrically isolated from the rest of the board and from the other port. The isolation interrupts ground loops; it is not an isolation for mains voltage. Next to the shaft the lid shows `DMX 1` on the side of JP1 and `DMX 2` on the side of JP2, and below it `JP1/JP2`, `TERM 120R`, `JMP:ON` and `OPEN:OFF`: with the jumper fitted the termination of 120 Ω of this port is on, without the jumper it is off.
- **Ventilation:** 27 slots of 2 mm in the lid and 35 slots of 2 × 12 mm in the walls, together about 1550 mm². No slot in the lid lies above the isolation barriers of the DMX ports (U11, U12, U21, U22, C48, C68 and the gaps in the copper), so that dust or drops do not fall directly onto them.
- **Antenna:** the antenna of the ESP32-S3 module lies at the right side wall. The enclosure has no slot, no rib, no support post and no wall tab in this area. The wall there is closed and 2.2 mm thick.

Outer dimensions of the enclosure: 105.6 × 83.6 mm without the wall tabs and 129.6 × 95.6 mm with the wall tabs (two on the left, one on the right, one at the rear). The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `dmx_duo_lan_v121_base.stl` | Design |
| `dmx_duo_lan_v121_lid.stl` | Design |
| `dmx_duo_plunger.stl` | Design |
| `dmx_duo_light_pipe.stl` | Design |
| `dmx_duo_lan_v121_lid_high.stl` | Design |
| `dmx_duo_plunger_high.stl` | Design |
| `dmx_duo_light_pipe_high.stl` | Design |

No file in this folder is verified by a print.

## Heat

Power loss in the enclosure: calculated 3.3 W with DMX sent into a terminated line at both ports and an average Wi-Fi load, supply over PoE. A simple model (heat transfer through the walls, air flow through the slots, lid on top) gives an air temperature inside of about 19 K above the room, 25 K in a pessimistic case. The recommended room temperature is at most 17 °C (pessimistic case), in the normal case of the model 23 °C; the limiting part is the USB-C socket J1, see the note on the thermal calculation in the [board description](../README.md). The slots must stay free: covered slots raise the air temperature considerably. No temperature was measured.

## High lid (optional)

For warmer rooms I designed a second lid that is 10 mm higher. It fits the same base and the same screws; only the lid, the button extension and the light guides are replaced. The enclosure is then 50.6 mm high, the inner height is 39 mm above the top side of the board.

- **Ventilation:** the upper row of slots in the walls reaches from 22.5 to 37 mm above the board, together about 2840 mm² of openings instead of about 1550 mm². All slots are 2 mm wide. As in the standard lid, there is no slot above the isolation barriers of the DMX ports (U11, U12, U21, U22, C48, C68 and the gaps in the copper) and none above the RJ45 socket. No slot is closer to the cable side of the PoE supply than in the standard lid.
- **Button extension:** 10 mm longer. A sleeve below the lid guides it over the additional length.
- **Light guides:** 10 mm longer. They are slender; a slow print speed helps. The LEDs are also visible without them.
- **Jumper shaft:** 10 mm deeper, the opening is unchanged. The top of the header lies about 30 mm below the outer face of the lid; long-nose pliers are needed.
- **Release lever (PUSH):** pressed from the front as before; from above it lies 10 mm deeper.

**Calculated, not measured:** the thermal resistance falls from 5.8 to 4.9 K/W, in the pessimistic case from 7.7 to 6.6 K/W. The room temperature at which every part still has at least 5 K to its maximum rating rises from about 23 to 26 °C, in the pessimistic case from about 17 to 21 °C. The model does not count the upper row of slots as an outlet; counted, the values for the high lid would be about 28 and 23 °C. The friction in the narrow slots is not included and would lower all values by about 1 to 5 K.

```
openscad -o dmx_duo_lan_v121_lid_high.stl -D "part=\"lid\"" -D "board=\"duo_lan_v121\"" -D "extra_h=10" dmx_gehaeuse.scad
openscad -o dmx_duo_plunger_high.stl -D "part=\"plunger\"" -D "board=\"duo_lan_v121\"" -D "extra_h=10" dmx_gehaeuse.scad
openscad -o dmx_duo_light_pipe_high.stl -D "part=\"light_pipe\"" -D "board=\"duo_lan_v121\"" -D "extra_h=10" dmx_gehaeuse.scad
```

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable: single points of the board reach up to about 100 °C (calculated with 45 °C inside the enclosure), and PLA softens far below that temperature. PETG is only suitable for use at room temperature, away from sunlight and other heat sources (its softening temperature is lower).
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension and the light guides are printed standing upright.
- The shaft, the light wells, the screw posts and the connector supports stand on the inner side of the lid top. They are printed together with the lid.
- The lower faces of the connector supports lie on layer boundaries (layer height 0.2 mm, first layer 0.25 mm), counted from the screw posts. The printed gaps above the connectors therefore match the model (0.25 to 0.30 mm).
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. Two auxiliary layers of 0.2 mm above each recess for a screw head in the base allow printing without support structures.

## Assembly

1. The board is placed on the spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid above SW1. Its collar prevents it from falling out. If used, the light guides are inserted from the inside into the light wells.
3. The lid is placed over the board from above. Its half frames close around the connectors.
4. 5 socket head cap screws M3 × 16 are screwed from below through the base and the board into the screw posts of the lid. The screw heads lie 0.4 mm deep in the recesses of the base.
5. Seven screws A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) are screwed from the front into the XLR sockets: into the upper left ear of all four sockets through the lid, into the lower right ear of J3, J5 and J4 through the base. They are only tightened until the head rests on the wall. The lower right ear of J2 stays free.
6. The enclosure is fastened to the wall with the tabs of the base (holes 4.5 mm with countersinks for countersunk screws with a diameter of 4 mm).

To open the enclosure, the four upper XLR screws are removed first, then the screws M3 × 16 from below. The lid then lifts straight up; the board stays in the base and all plugs can stay connected, because every opening in the lid is open downwards. The screws M3 × 16 are only accessible when the enclosure is taken off the wall.

The plated mounting holes of the board are connected to GND, so the screws in them are connected with each other through the board. The enclosure must not be mounted on a metal plate that touches several screws (see the notes on the mounting holes in the [board description](../README.md)).

## Operation with the lid mounted

- XLR plugs are inserted through the front wall and released with the lever PUSH.
- The USB-C port and the RJ45 socket are accessible from the rear.
- The push button SW1 (BOOT) is pressed with the button extension.
- The LEDs are visible through the light wells.
- The termination jumpers JP1 (port 1) and JP2 (port 2) are set through their common shaft with long-nose pliers. A fitted jumper lies about 20 mm below the outer face of the lid, with the high lid about 30 mm.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`dmx_gehaeuse.scad` contains the enclosures of the DMX boards as a parametric model; the record for this revision is `duo_lan_v121`. The records of the other boards describe earlier revisions; their print files are in the folders of those revisions. The file requires `gehaeuse_lib.scad` and `rahmen_lib.scad` in the same folder. `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and the supports of the connectors by connector type (XLR, RJ45, USB-C). `rahmen_lib.scad` contains the closed frames around the connectors. The comments in the files are in English; some identifiers of the libraries are German. Each board is one data record in the source file; a further board needs one more record.

The variable `board` selects the board, the variable `part` the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `dmx_duo_lan_v121_base.stl` |
| `"lid"` | lid (in print orientation) | `dmx_duo_lan_v121_lid.stl` |
| `"plunger"` | button extension | `dmx_duo_plunger.stl` |
| `"light_pipe"` | light guide | `dmx_duo_light_pipe.stl` |

The default `"all"` shows an overview and is not intended for printing.

```
openscad -o dmx_duo_lan_v121_base.stl -D "part=\"base\"" -D "board=\"duo_lan_v121\"" dmx_gehaeuse.scad
openscad -o dmx_duo_lan_v121_lid.stl -D "part=\"lid\"" -D "board=\"duo_lan_v121\"" dmx_gehaeuse.scad
openscad -o dmx_duo_plunger.stl -D "part=\"plunger\"" -D "board=\"duo_lan_v121\"" dmx_gehaeuse.scad
openscad -o dmx_duo_light_pipe.stl -D "part=\"light_pipe\"" -D "board=\"duo_lan_v121\"" dmx_gehaeuse.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid, button extension and light guides were checked in the model against the board with all part bodies (from the manufacturing data of V1.2.1) and against the inserted plugs: no overlap. The smallest gap between a part and the enclosure is 0.15 mm (USB-C shell), between base and lid 0.14 mm. Small soldered parts keep at least 0.4 mm to base and lid.
- The board was lowered into the base step by step and the lid over the board: no overlap in any position. Lifting the lid straight up with all plugs connected was checked over the whole path: nothing blocks it.
- The dimensions of the XLR sockets come from the dimension drawings (about ±0.2 mm) and from the 3D model of the manufacturer (socket NC3FAH1, plug NC3MXX).
- Both lids were checked in the same way.
- Base and lids have not been sliced yet for this revision.
- The stop plate and the rib were confirmed on the printed enclosure of the IR-RF-Controller V1.1.0 with the same socket NC3FAH1. The closed frames are new and not verified by a print.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the placement data and the datasheets. They were not measured on a board.
- J2 is held by one screw only, see "No screw in the lower right ear of J2".
- The gaps behind the connectors are based on the maximum lengths in the datasheets; with shorter real parts the gap is larger.
- The screws M3 × 16 cut their own thread in the screw posts of the lid, the XLR screws in the ears of the sockets.
- Neutrik gives no panel thickness for these sockets. The 2.0 mm of the wall in front of the flange are derived from the travel of the release lever and the length of the screw.
- The heat in the enclosure is only estimated. No temperature was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den DMX Duo LAN V1.2.1

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [DMX Duo LAN V1.2.1](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. 5 Schrauben M3 × 16 halten die drei Teile zusammen. Sieben weitere Schrauben Neutrik A-SCREW-1-8 halten die XLR-Buchsen an der Frontwand: je zwei für J3, J5 und J4, eine für J2. Der Boden hat Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft.

<p>
  <img src="DMX-Duo-LAN_V1.2.1_enclosure_open.png" alt="Zusammengebautes Gehäuse des DMX Duo LAN V1.2.1 mit halb durchsichtigem Deckel" width="49%">
  <img src="DMX-Duo-LAN_V1.2.1_enclosure_front.png" alt="Geschlossenes Gehäuse des DMX Duo LAN V1.2.1 von vorn" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: zusammengebaut mit halb durchsichtigem Deckel (links) und geschlossen von vorn (rechts).*

<img src="DMX-Duo-LAN_V1.2.1_enclosure_3d.png" alt="Explosionsansicht: Boden, Platine und Deckel des Gehäuses für den DMX Duo LAN V1.2.1" width="640">

*Explosionsansicht: Boden, Platine mit Bauteilen, Deckel. Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Design-Ausnahme) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `dmx_duo_lan_v121_base.stl` | 1 | Boden. Die Platine liegt auf seinen 5 Abstandshaltern und 9 Stützen. Er trägt die untere Hälfte der Rahmen um die Anschlüsse. |
| `dmx_duo_lan_v121_lid.stl` | 1 | Deckel mit den Schraubdomen, der oberen Hälfte der Rahmen um die Anschlüsse, den Stützen auf und hinter den Anschlüssen, den Lichtschächten, dem gemeinsamen Schacht über JP1 und JP2 und den Öffnungen. |
| `dmx_duo_plunger.stl` | 1 | Tasterverlängerung für den Taster SW1 (BOOT). Ein Stift durch ein Loch im Deckel. |
| `dmx_duo_light_pipe.stl` | 3 (optional) | Lichtleiter für die Lichtschächte über den drei LEDs, aus durchsichtigem Filament gedruckt. Ohne ihn sieht man die LEDs durch die offenen Schächte. |
| `dmx_duo_lan_v121_lid_high.stl` | 1 (optional) | Hoher Deckel anstelle des Standarddeckels, siehe [Hoher Deckel](#hoher-deckel-optional). |
| `dmx_duo_plunger_high.stl` | 1 (optional) | Tasterverlängerung für den hohen Deckel. |
| `dmx_duo_light_pipe_high.stl` | 3 (optional) | Lichtleiter für den hohen Deckel. |

Weitere Teile: 5 Zylinderschrauben M3 × 16 (ISO 4762) für die Platine; 7 Schrauben Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, Linsenkopf) für die XLR-Buchsen, je zwei für J3, J5 und J4 und eine für J2, ersatzweise 7 Blechschrauben DIN 7981 ST2,9 × 9,5 mit Linsenkopf; Schrauben für die Wandlaschen.

## Eigenschaften dieser Fassung der Platine

- **Frontwand:** die vier XLR-Buchsen, von links nach rechts J3 (XLR5) und J2 (XLR3) des Anschlusses DMX 1, J5 (XLR5) und J4 (XLR3) des Anschlusses DMX 2. Die Rückwand trägt die RJ45-Buchse J6 und die USB-C-Buchse J1. Gegenüber der V1.2.0 sitzen die XLR-Buchsen 5,20 mm und die RJ45-Buchse 2,95 mm weiter außen; die USB-C-Buchse ist unverändert.
- **Rahmen um die Anschlüsse:** jeder Anschluss ist ringsum eingefasst. Der Boden trägt die untere Hälfte des Rahmens, der Deckel die obere. Der Spalt zum Anschluss ist 0,2 mm. Eine schräge Fuge zwischen Boden und Deckel neben der RJ45-Buchse verhindert den direkten Blick ins Gehäuse. Die Platine wird weiterhin gerade von oben in den Boden gelegt.
- **XLR-Buchsen J2 bis J5:** die runde Front jeder Buchse steht 0,2 mm über die Außenfläche der Wand hinaus. Die Öffnung darum hat 22,2 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm). Boden und Deckel treffen sich in der Mitte der Buchse, 12,5 mm über der Platine. Die Wand vor dem Flansch ist 2,0 mm dick, mit 0,2 mm Spalt zum Flansch. Eine 4,2 mm dicke Anschlagplatte hinter der Buchse nimmt die Steckkraft auf (Spalt 0,3 mm), eine Rippe auf dem Dach der Buchse Hebelkräfte nach oben (Spalt 0,3 mm).
- **Schrauben der XLR-Buchsen:** der Flansch jeder Buchse hat zwei Ohren mit Löchern auf einer Diagonale (19,8 × 19,8 mm). Das von vorn gesehen linke obere Ohr wird durch den Deckel verschraubt, das rechte untere Ohr von J3, J5 und J4 durch den Boden. Die Schraube ist eine Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, die Befestigungsschraube, die Neutrik für diese Buchsen nennt). Sie geht von vorn durch ein Loch von 3,2 mm in der Wand in das Ohr und schneidet dort ihr Gewinde. Eine übliche Alternative ist eine Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf. Der Schraubenkopf liegt außen auf der Wand und steht etwa 2 mm vor. Die Schraube wird nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen. Weiter angezogen, zöge sie den Flansch über den Spalt von 0,2 mm an die Wand und belastete die Lötstellen der Buchse.
- **Keine Schraube im rechten unteren Ohr von J2:** Neutrik führt den Massekontakt der Buchse in dieses Schraubloch. Eine Metallschraube ist dort mit der getrennten Masse von DMX 1 verbunden und liegt nur etwa 2,0 mm vom Massekupfer von DMX 2 auf der Platine entfernt (gerechnet). Die Trennung in diesem Projekt verlangt 3,0 mm. Das Gehäuse hat dort deshalb kein Loch, und für eine Metallschraube darf auch keines gebohrt werden. Die linke obere Schraube von J5 sitzt an derselben Grenze; sie hält etwa 11 mm Abstand zum Massekontakt von J2 und etwa 5 mm zu einem Stecker in J2 (gerechnet aus den 3D-Modellen des Herstellers).
- **Entriegelung (PUSH):** der Hebel liegt frei vor der Wand, 3,3 mm vor ihrer Außenfläche, und wird von oben oder von vorn gedrückt. Ein Spalt von 7 mm über der Öffnung lässt dem Arm des Hebels Platz.
- **USB-C-Buchse J1:** in der Rückwand. Die Öffnung folgt dem Oval des Blechgehäuses mit 0,2 mm Spalt; die untere Hälfte liegt im Boden, die obere im Deckel. Eine Rippe vom Deckel liegt auf dem Blech, gestufte Blöcke vom Deckel hinter der Buchse nehmen die Steckkraft auf (Spalt 0,25 mm; 1,0 mm über den Anschlusspads, 2,0 mm über den kleinen Bauteilen dahinter).
- **RJ45-Buchse J6:** die Vorderseite der Buchse schließt bündig mit der Außenfläche der Wand ab. Die Rastnase des Netzwerksteckers liegt damit frei und lässt sich drücken. Die Öffnung umschließt die Buchse mit 0,2 mm Spalt und lässt die ganze Front mit beiden LEDs frei. Innen weitet sie sich für die Schirmfedern der Buchse. Über der Buchse geben zwei 4 mm breite Taschen mit etwa 0,45 mm Spalt den beiden oberen Federn Platz. Zwei Rippen vom Deckel liegen auf der Oberseite der Buchse (Spalt 0,25 mm), ein 3 mm dicker Block hinter der Buchse nimmt die Steckkraft auf (Spalt 0,25 mm, 2,8 mm über der Platine, frei von den Bauteilen dahinter).
- **Taster SW1 (BOOT):** wird mit der Tasterverlängerung durch ein Loch von 5,4 mm im Deckel gedrückt.
- **LEDs LED1 (STAT), LED2 (CH1) und LED3 (CH2):** ein Lichtschacht (Rohr mit 4,4 mm Außendurchmesser, Bohrung 2,4 mm) reicht vom Deckel bis 1,5 mm über jede LED. Die Rohre trennen das Licht der drei LEDs.
- **Steckbrücken JP1 und JP2 (Abschluss von Anschluss 1 und Anschluss 2):** der Deckel hat einen gemeinsamen Schacht über beiden Steckbrücken (Öffnung 12,2 × 7,0 mm). Die gedruckten Wände des Schachts reichen vom Deckel bis 1,5 mm über die Platine (links 2,1 mm, über den Kondensatoren neben dem Schacht), das ist weniger als die Höhe einer Steckbrücke (etwa 2,5 mm). Hinter JP1 bildet der DC/DC-Wandler U12 den unteren Teil der Wand; die gedruckte Wand endet 0,5 mm über ihm. Eine Steckbrücke kann deshalb nur in den Schacht zurückfallen. Seitlich neben jeder Steckbrücke sind etwa 2 mm Platz für eine Zange. Zur Platinenkante hin ist der Platz kleiner (0,4 mm), weil die Stiftleisten dicht hinter den XLR-Buchsen stehen.
- **Beschriftung (vertieft, 0,6 mm):** die Vorderseite des Bodens trägt `DMX 1 ISO` unter J3 und J2 und `DMX 2 ISO` unter J5 und J4. ISO bedeutet, dass der DMX-Anschluss galvanisch vom Rest der Platine und vom anderen Anschluss getrennt ist. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. Neben dem Schacht steht auf dem Deckel `DMX 1` auf der Seite von JP1 und `DMX 2` auf der Seite von JP2, darunter `JP1/JP2`, `TERM 120R`, `JMP:ON` und `OPEN:OFF`: mit Steckbrücke ist der Abschluss von 120 Ω dieses Anschlusses eingeschaltet, ohne Steckbrücke ist er aus.
- **Lüftung:** 27 Schlitze von 2 mm im Deckel und 35 Schlitze von 2 × 12 mm in den Wänden, zusammen etwa 1550 mm². Kein Schlitz im Deckel liegt über den Trennstellen der DMX-Anschlüsse (U11, U12, U21, U22, C48, C68 und die Spalte im Kupfer), damit Staub oder Tropfen nicht direkt darauf fallen.
- **Antenne:** die Antenne des ESP32-S3-Moduls liegt an der rechten Seitenwand. In diesem Bereich hat das Gehäuse keinen Schlitz, keine Rippe, keine Stütze und keine Wandlasche. Die Wand ist dort geschlossen und 2,2 mm dick.

Außenmaße des Gehäuses: 105,6 × 83,6 mm ohne die Wandlaschen und 129,6 × 95,6 mm mit den Wandlaschen (zwei links, eine rechts, eine hinten). Die Höhe ist 40,6 mm. Die Innenhöhe ist 29 mm über der Platinenoberseite.

## Druckstand

| Datei | Druckstand |
|---|---|
| `dmx_duo_lan_v121_base.stl` | Entwurf |
| `dmx_duo_lan_v121_lid.stl` | Entwurf |
| `dmx_duo_plunger.stl` | Entwurf |
| `dmx_duo_light_pipe.stl` | Entwurf |
| `dmx_duo_lan_v121_lid_high.stl` | Entwurf |
| `dmx_duo_plunger_high.stl` | Entwurf |
| `dmx_duo_light_pipe_high.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Verlustleistung im Gehäuse: gerechnet 3,3 W, wenn DMX in eine abgeschlossene Leitung gesendet wird (beide Anschlüsse), bei mittlerer WLAN-Last, Versorgung über PoE. Ein einfaches Modell (Wärmeübergang durch die Wände, Luftstrom durch die Schlitze, Deckel oben) ergibt innen etwa 19 K über der Raumtemperatur, im ungünstigen Fall 25 K. Die empfohlene Raumtemperatur beträgt höchstens 17 °C (ungünstiger Fall), im normalen Fall des Modells 23 °C; begrenzend ist die USB-C-Buchse J1, siehe die Fußnote zur Wärmekalkulation in der [Beschreibung der Platine](../README.md#deutsch). Die Schlitze müssen frei bleiben: Verdeckte Schlitze erhöhen die Lufttemperatur deutlich. Gemessen wurde keine Temperatur.

## Hoher Deckel (optional)

Für wärmere Räume habe ich einen zweiten Deckel entworfen, der 10 mm höher ist. Er passt auf denselben Boden und nutzt dieselben Schrauben; getauscht werden nur der Deckel, die Tasterverlängerung und die Lichtleiter. Das Gehäuse ist dann 50,6 mm hoch, die Innenhöhe ist 39 mm über der Platinenoberseite.

- **Lüftung:** Die obere Schlitzreihe in den Wänden reicht von 22,5 bis 37 mm über der Platine, zusammen sind es etwa 2840 mm² Öffnungen statt etwa 1550 mm². Alle Schlitze sind 2 mm breit. Wie im Standarddeckel liegt kein Schlitz über den Trennstellen der DMX-Anschlüsse (U11, U12, U21, U22, C48, C68 und die Spalte im Kupfer) und keiner über der RJ45-Buchse. Kein Schlitz liegt näher an der Kabelseite der PoE-Versorgung als im Standarddeckel.
- **Tasterverlängerung:** 10 mm länger. Eine Hülse unter dem Deckel führt sie auf der zusätzlichen Länge.
- **Lichtleiter:** 10 mm länger. Sie sind schlank; eine langsame Druckgeschwindigkeit hilft. Die LEDs sind auch ohne sie sichtbar.
- **Schacht der Steckbrücke:** 10 mm tiefer, die Öffnung ist unverändert. Die Oberkante der Stiftleiste liegt etwa 30 mm unter der Außenseite des Deckels; nötig ist eine Spitzzange.
- **Entriegelung (PUSH):** wird wie bisher von vorn gedrückt; von oben liegt sie 10 mm tiefer.

**Gerechnet, nicht gemessen:** Der Wärmewiderstand sinkt von 5,8 auf 4,9 K/W, im ungünstigen Fall von 7,7 auf 6,6 K/W. Die Raumtemperatur, bei der jedes Bauteil noch mindestens 5 K Abstand zu seinem Höchstwert hat, steigt von etwa 23 auf 26 °C, im ungünstigen Fall von etwa 17 auf 21 °C. Das Modell zählt die obere Schlitzreihe nicht als Auslass; mitgezählt wären es mit dem hohen Deckel etwa 28 und 23 °C. Die Reibung in den schmalen Schlitzen ist nicht enthalten und würde alle Werte um etwa 1 bis 5 K senken.

Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet: einzelne Stellen der Platine werden bis etwa 100 °C warm (berechnet mit 45 °C im Gehäuse), und PLA wird schon weit darunter weich. PETG ist nur für den Betrieb bei Raumtemperatur geeignet, ohne Sonnenlicht und ohne andere Wärmequellen in der Nähe (es wird früher weich).
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Lichtleiter werden stehend gedruckt.
- Schacht, Lichtschächte, Schraubdome und die Stützen der Anschlüsse stehen auf der Innenseite der Deckfläche und werden mit dem Deckel gedruckt.
- Die Unterseiten der Stützen liegen auf Schichtgrenzen (Schichthöhe 0,2 mm, erste Schicht 0,25 mm), gezählt von den Schraubdomen. Die gedruckten Spalte über den Anschlüssen entsprechen deshalb dem Modell (0,25 bis 0,30 mm).
- Boden und Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Zwei Hilfsschichten von 0,2 mm über jeder Senkung für einen Schraubenkopf im Boden erlauben den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel über SW1 gesteckt. Ihr Bund verhindert, dass sie herausfällt. Falls verwendet, werden die Lichtleiter von innen in die Lichtschächte gesteckt.
3. Der Deckel wird von oben über die Platine gesetzt. Seine halben Rahmen schließen sich um die Anschlüsse.
4. 5 Zylinderschrauben M3 × 16 werden von unten durch den Boden und die Platine in die Schraubdome des Deckels geschraubt. Die Schraubenköpfe liegen 0,4 mm tief in den Senkungen des Bodens.
5. Sieben Schrauben A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) werden von vorn in die XLR-Buchsen geschraubt: durch den Deckel in das linke obere Ohr aller vier Buchsen, durch den Boden in das rechte untere Ohr von J3, J5 und J4. Sie werden nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen. Das rechte untere Ohr von J2 bleibt frei.
6. Das Gehäuse wird mit den Laschen des Bodens an der Wand befestigt (Löcher 4,5 mm mit Senkung für Senkkopfschrauben mit 4 mm Durchmesser).

Zum Öffnen werden zuerst die vier oberen XLR-Schrauben gelöst, dann die Schrauben M3 × 16 von unten. Danach lässt sich der Deckel gerade nach oben abheben; die Platine bleibt im Boden, und alle Stecker können gesteckt bleiben, weil jede Öffnung im Deckel nach unten offen ist. Die Schrauben M3 × 16 sind nur zugänglich, wenn das Gehäuse von der Wand genommen ist.

Die beschichteten Befestigungslöcher der Platine liegen an GND, die Schrauben darin sind also über die Platine miteinander verbunden. Das Gehäuse darf nicht auf eine Metallplatte montiert werden, die mehrere Schrauben berührt (siehe die Hinweise zu den Befestigungslöchern in der [Beschreibung der Platine](../README.md#deutsch)).

## Bedienung bei montiertem Deckel

- XLR-Stecker werden durch die Frontwand gesteckt und mit dem Hebel PUSH entriegelt.
- Die USB-C-Buchse und die RJ45-Buchse sind von hinten zugänglich.
- Der Taster SW1 (BOOT) wird mit der Tasterverlängerung gedrückt.
- Die LEDs sind durch die Lichtschächte sichtbar.
- Die Steckbrücken JP1 (Anschluss 1) und JP2 (Anschluss 2) werden mit einer Spitzzange durch ihren gemeinsamen Schacht gesetzt. Eine gesteckte Steckbrücke liegt etwa 20 mm unter der Außenseite des Deckels, beim hohen Deckel etwa 30 mm.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`dmx_gehaeuse.scad` enthält die Gehäuse der DMX-Platinen als parametrisches Modell; der Datensatz für diese Fassung ist `duo_lan_v121`. Die Datensätze der anderen Platinen beschreiben frühere Fassungen; deren Druckdateien liegen in den Ordnern jener Fassungen. Die Datei braucht `gehaeuse_lib.scad` und `rahmen_lib.scad` im selben Ordner. `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Wände und die Stützen der Anschlüsse je Anschlusstyp (XLR, RJ45, USB-C). `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse. Die Kommentare in den Dateien sind englisch; einige Bezeichner der Bibliotheken sind deutsch. Jede Platine ist ein Datensatz in der Quelldatei; eine weitere Platine braucht einen weiteren Datensatz.

Die Variable `board` wählt die Platine, die Variable `part` das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `dmx_duo_lan_v121_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `dmx_duo_lan_v121_lid.stl` |
| `"plunger"` | Tasterverlängerung | `dmx_duo_plunger.stl` |
| `"light_pipe"` | Lichtleiter | `dmx_duo_light_pipe.stl` |

Der Standardwert `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel, Tasterverlängerung und Lichtleiter wurden im Modell gegen die Platine mit allen Bauteilkörpern (aus den Fertigungsdaten der V1.2.1) und gegen die gesteckten Stecker geprüft: keine Überschneidung. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse ist 0,15 mm (USB-C-Blech), zwischen Boden und Deckel 0,14 mm. Kleine gelötete Bauteile halten mindestens 0,4 mm Abstand zu Boden und Deckel.
- Die Platine wurde schrittweise in den Boden abgesenkt und der Deckel über die Platine: in keiner Lage eine Überschneidung. Das gerade Abheben des Deckels mit allen gesteckten Steckern wurde über den ganzen Weg geprüft: nichts hält ihn fest.
- Die Maße der XLR-Buchsen stammen aus den Maßzeichnungen (etwa ±0,2 mm) und aus dem 3D-Modell des Herstellers (Buchse NC3FAH1, Stecker NC3MXX).
- Beide Deckel wurden auf dieselbe Weise geprüft.
- Boden und Deckel wurden für diese Fassung noch nicht in Schichten zerlegt (Slicer).
- Anschlagplatte und Rippe wurden am gedruckten Gehäuse des IR-RF-Controllers V1.1.0 mit derselben Buchse NC3FAH1 bestätigt. Die geschlossenen Rahmen sind neu und nicht durch einen Druck geprüft.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platzierungsdaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- J2 wird nur von einer Schraube gehalten, siehe „Keine Schraube im rechten unteren Ohr von J2“.
- Die Spalte hinter den Anschlüssen beruhen auf den Größtmaßen der Datenblätter; bei kürzeren echten Teilen ist der Spalt größer.
- Die Schrauben M3 × 16 schneiden ihr Gewinde selbst in die Schraubdome des Deckels, die XLR-Schrauben in die Ohren der Buchsen.
- Neutrik nennt für diese Buchsen keine Frontplattenstärke. Die 2,0 mm der Wand vor dem Flansch sind aus dem Weg des Entriegelungshebels und der Länge der Schraube abgeleitet.
- Die Wärme im Gehäuse ist nur abgeschätzt. Gemessen wurde keine Temperatur.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
