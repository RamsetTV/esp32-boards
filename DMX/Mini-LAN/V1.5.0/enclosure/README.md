# Enclosure for the DMX Mini LAN V1.5.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [DMX Mini LAN V1.5.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. 4 screws M3 × 16 hold the three parts together. Three further screws Neutrik A-SCREW-1-8 fasten the XLR sockets to the front wall: two for J3, one for J2. The base has wall tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print.

<p>
  <img src="DMX-Mini-LAN_V1.5.0_enclosure_open.png" alt="Assembled enclosure of the DMX Mini LAN V1.5.0 with a semi-transparent lid" width="49%">
  <img src="DMX-Mini-LAN_V1.5.0_enclosure_front.png" alt="Closed enclosure of the DMX Mini LAN V1.5.0, seen from the front" width="49%">
</p>

*3D view of the design, not a photo: assembled with a semi-transparent lid (left) and closed, seen from the front (right).*

<img src="DMX-Mini-LAN_V1.5.0_enclosure_3d.png" alt="Exploded view: base, board and lid of the enclosure for the DMX Mini LAN V1.5.0" width="640">

*Exploded view: base, board with parts, lid. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `dmx_mini_lan_v15_base.stl` | 1 | Base. The board lies on its 4 spacers and 5 support posts. It carries the lower half of the frames around the connectors. |
| `dmx_mini_lan_v15_lid.stl` | 1 | Lid with the screw posts, the upper half of the frames around the connectors, the supports above and behind the connectors, the light wells, the shaft above JP1 and the openings. |
| `dmx_plunger.stl` | 1 | Button extension for the push button SW1 (BOOT). A pin through a hole in the lid. |
| `dmx_light_pipe.stl` | 2 (optional) | Light guide for the light wells above the two LEDs, printed from clear filament. Without it the LEDs are seen through the open wells. |

Further parts: 4 socket head cap screws M3 × 16 (ISO 4762) for the board; 3 screws Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, pan head) for the XLR sockets, two for J3 and one for J2, alternatively 3 tapping screws DIN 7981 ST2.9 × 9.5 with pan head; screws for the wall tabs.

## Properties of this board revision

- **Front wall:** the XLR5 socket J3, the XLR3 socket J2 and the RJ45 socket J4. The rear wall carries the USB-C port J1. Compared with V1.4.0 the XLR sockets stand 5.20 mm and the RJ45 socket 2.95 mm further out.
- **Frames around the connectors:** each connector is enclosed on all sides. The base carries the lower half of the frame, the lid the upper half. The gap to the connector is 0.2 mm. A sloped joint between base and lid beside the RJ45 socket blocks the direct view into the enclosure. The board is still placed into the base straight from above.
- **XLR sockets J3 (XLR5) and J2 (XLR3):** the round front of each socket protrudes 0.2 mm from the outer face of the wall. The opening around it has a diameter of 22.2 mm (Neutrik panel cutout: at least 22 mm). Base and lid meet at the middle of the socket, 12.5 mm above the board. The wall in front of the flange is 2.0 mm thick, with a gap of 0.2 mm to the flange. A stop plate 4.2 mm thick behind the socket takes the insertion force (gap 0.3 mm), and a rib on the top of the socket takes lever forces upwards (gap 0.3 mm).
- **Screws of the XLR sockets:** the flange of each socket has two ears with holes on a diagonal (19.8 × 19.8 mm). The upper left ear (seen from the front) is screwed through the lid, the lower right ear of J3 through the base. The screw is a Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, the mounting screw that Neutrik names for these sockets). It goes from the front through a hole of 3.2 mm in the wall into the ear and cuts its thread there. A common alternative is a tapping screw DIN 7981 ST2.9 × 9.5 with pan head. The head of the screw lies on the outside of the wall and protrudes about 2 mm. The screw is only tightened until the head rests on the wall. Tightened further, it would pull the flange across the gap of 0.2 mm against the wall and load the solder joints of the socket.
- **No screw in the lower right ear of J2:** Neutrik leads the ground contact of the socket into this screw hole. A metal screw there is connected to the isolated DMX ground and lies only about 2.0 mm from the ground copper of the board and about 2.1 mm from the shield of the LAN socket (calculated). The isolation of this project requires 3.0 mm. The enclosure therefore has no hole there, and none must be drilled for a metal screw. The three intended screws keep at least 20 mm to the shield of the LAN socket and to the screws M3 × 16 (calculated).
- **Release lever (PUSH):** the lever lies free in front of the wall, 3.3 mm in front of its outer face, and is pressed from above or from the front. A gap of 7 mm above the opening leaves room for the arm of the lever.
- **USB-C port J1:** in the rear wall. The opening follows the oval of the metal shell with a gap of 0.2 mm; the lower half is in the base, the upper half in the lid. A rib from the lid lies on the shell, and stepped blocks from the lid behind the socket take the insertion force (gap 0.25 mm; 0.8 mm above the pin pads, 1.8 mm above the small parts behind them).
- **RJ45 socket J4:** the front of the socket is flush with the outer face of the wall, so that the latch of the network plug is free and can be pressed. The opening encloses the socket with a gap of 0.2 mm and leaves the whole front with both LEDs visible. Beside the socket the opening widens evenly towards the inside for the shield springs of the socket. The edge is about 1 mm deep there. For the two springs on the top there are two pockets, each 4 mm wide, with a gap of 0.45 mm at the front. Two ribs from the lid lie on the top of the socket (gap 0.25 mm), and a block 3 mm thick behind the socket takes the insertion force (gap 0.25 mm, 2.8 mm above the board, clear of the parts behind it).
- **Push button SW1 (BOOT):** pressed with the button extension through a hole of 5.4 mm in the lid.
- **LEDs LED1 (STAT) and LED2 (CH1):** a light well (tube with an outer diameter of 5.2 mm, bore 3.2 mm) reaches from the lid down to 1.5 mm above each LED. The tubes keep the light of the two LEDs apart.
- **Jumper JP1 (termination):** the lid has a shaft above JP1. The printed wall of the shaft (1.6 mm) reaches from the lid down to 1.5 mm above the board, so a jumper can only fall back onto its header. The shaft leaves about 2 mm of space for pliers on each side.
- **Markings (engraved, 0.6 mm deep):** the front of the base carries `5-PIN ISO` below J3 and `3-PIN ISO` below J2. ISO means that the DMX port is electrically isolated from the rest of the board. The isolation interrupts ground loops; it is not an isolation for mains voltage. Next to the shaft above JP1 the lid shows `TERM 120R`, `JMP:ON` and `OPEN:OFF`: with the jumper fitted the termination of 120 Ω is on, without the jumper it is off.
- **Ventilation:** 14 slots of 2 mm in the lid and 26 slots of 2 × 12 mm in the walls, together about 1010 mm². No slot in the lid lies above the isolation barrier of the DMX port (U11, U12, C48 and the gap in the copper), so that dust or drops do not fall directly onto it.

Outer dimensions of the enclosure: 92.1 × 69.6 mm without the wall tabs and 116.1 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `dmx_mini_lan_v15_base.stl` | Design |
| `dmx_mini_lan_v15_lid.stl` | Design |
| `dmx_plunger.stl` | Design |
| `dmx_light_pipe.stl` | Design |

No file in this folder is verified by a print.

## Heat

Power loss in the enclosure: calculated 2.2 W with DMX sent into a terminated line and an average Wi-Fi load, supply over PoE. A simple model (heat transfer through the walls, air flow through the slots, lid on top) gives an air temperature inside of about 18 K above the room, 26 K in a pessimistic case. The recommended room temperature is at most 19 °C (pessimistic case), in the normal case of the model 27 °C; the limiting part is the USB-C socket J1, see the note on the thermal calculation in the [board description](../README.md). The slots must stay free: covered slots raise the air temperature considerably. No temperature was measured.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable: parts of the board reach up to about 80 °C (calculated), and PLA softens at that temperature. PETG is only suitable for use at room temperature, away from sunlight and other heat sources (its softening temperature is lower).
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
4. 4 socket head cap screws M3 × 16 are screwed from below through the base and the board into the screw posts of the lid. The screw heads lie 0.4 mm deep in the recesses of the base.
5. Three screws A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) are screwed from the front into the XLR sockets: into the upper left ear of J3 and of J2 through the lid, into the lower right ear of J3 through the base. They are only tightened until the head rests on the wall. The lower right ear of J2 stays free.
6. The enclosure is fastened to the wall with the tabs of the base (holes 4.5 mm with countersinks for countersunk screws with a diameter of 4 mm).

To open the enclosure, the XLR screws are removed first, then the screws M3 × 16 from below.

The plated mounting holes of the board are connected to GND, so the screws in them are connected with each other through the board. The enclosure must not be mounted on a metal plate that touches several screws (see the notes on the mounting holes in the [board description](../README.md)).

## Operation with the lid mounted

- XLR plugs are inserted through the front wall and released with the lever PUSH.
- The USB-C port and the RJ45 socket are accessible from outside.
- The push button SW1 (BOOT) is pressed with the button extension.
- The LEDs are visible through the light wells.
- The termination jumper JP1 is set through its shaft with long-nose pliers. A fitted jumper lies about 20 mm below the outer face of the lid.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`dmx_gehaeuse.scad` contains the enclosures of the DMX Nano USB, the DMX Mini USB, the DMX Mini LAN and the DMX Nano LAN as a parametric model; the record for this revision is `mini_lan_v15`. It requires `gehaeuse_lib.scad` and `rahmen_lib.scad` in the same folder. `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and the supports of the connectors by connector type (XLR, RJ45, USB-C). `rahmen_lib.scad` contains the closed frames around the connectors. The comments in the files are in English; some identifiers of the libraries are German. Each board is one data record in the source file; a further board needs one more record.

The variable `board` selects the board, the variable `part` the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `dmx_mini_lan_v15_base.stl` |
| `"lid"` | lid (in print orientation) | `dmx_mini_lan_v15_lid.stl` |
| `"plunger"` | button extension | `dmx_plunger.stl` |
| `"light_pipe"` | light guide | `dmx_light_pipe.stl` |

The default `"all"` shows an overview and is not intended for printing.

```
openscad -o dmx_mini_lan_v15_base.stl -D "part=\"base\"" -D "board=\"mini_lan_v15\"" dmx_gehaeuse.scad
openscad -o dmx_mini_lan_v15_lid.stl -D "part=\"lid\"" -D "board=\"mini_lan_v15\"" dmx_gehaeuse.scad
openscad -o dmx_plunger.stl -D "part=\"plunger\"" dmx_gehaeuse.scad
openscad -o dmx_light_pipe.stl -D "part=\"light_pipe\"" dmx_gehaeuse.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid, button extension and light guides were checked in the model against the board with all part bodies (from the manufacturing data of V1.5.0) and against the inserted plugs: no overlap. The smallest gap between a part and the enclosure is 0.15 mm (USB-C shell), between base and lid 0.14 mm.
- The board was lowered into the base step by step and the lid over the board: no overlap in any position.
- The dimensions of the XLR sockets come from the dimension drawings (about ±0.2 mm) and from the 3D model of the manufacturer. The arm of the release lever is only a simple body in the collision check; that body reaches 0.2 mm into the lid in the check.
- Base and lid were sliced for a layer height of 0.2 mm without support structures. The slicer notes long bridges in the lid.
- The stop plate and the rib were confirmed on the printed enclosure of the IR-RF-Controller V1.1.0 with the same socket NC3FAH1. The closed frames are new and not verified by a print.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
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

# Gehäuse für den DMX Mini LAN V1.5.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [DMX Mini LAN V1.5.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. 4 Schrauben M3 × 16 halten die drei Teile zusammen. Drei weitere Schrauben Neutrik A-SCREW-1-8 halten die XLR-Buchsen an der Frontwand: zwei für J3, eine für J2. Der Boden hat Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft.

<p>
  <img src="DMX-Mini-LAN_V1.5.0_enclosure_open.png" alt="Zusammengebautes Gehäuse des DMX Mini LAN V1.5.0 mit halb durchsichtigem Deckel" width="49%">
  <img src="DMX-Mini-LAN_V1.5.0_enclosure_front.png" alt="Geschlossenes Gehäuse des DMX Mini LAN V1.5.0 von vorn" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: zusammengebaut mit halb durchsichtigem Deckel (links) und geschlossen von vorn (rechts).*

<img src="DMX-Mini-LAN_V1.5.0_enclosure_3d.png" alt="Explosionsansicht: Boden, Platine und Deckel des Gehäuses für den DMX Mini LAN V1.5.0" width="640">

*Explosionsansicht: Boden, Platine mit Bauteilen, Deckel. Gerendert aus den STL-Dateien dieses Ordners und aus den Gerber-, Stücklisten- und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Design-Ausnahme) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `dmx_mini_lan_v15_base.stl` | 1 | Boden. Die Platine liegt auf seinen 4 Abstandshaltern und 5 Stützen. Er trägt die untere Hälfte der Rahmen um die Anschlüsse. |
| `dmx_mini_lan_v15_lid.stl` | 1 | Deckel mit den Schraubdomen, der oberen Hälfte der Rahmen um die Anschlüsse, den Stützen auf und hinter den Anschlüssen, den Lichtschächten, dem Schacht über JP1 und den Öffnungen. |
| `dmx_plunger.stl` | 1 | Tasterverlängerung für den Taster SW1 (BOOT). Ein Stift durch ein Loch im Deckel. |
| `dmx_light_pipe.stl` | 2 (optional) | Lichtleiter für die Lichtschächte über den beiden LEDs, aus durchsichtigem Filament gedruckt. Ohne ihn sieht man die LEDs durch die offenen Schächte. |

Weitere Teile: 4 Zylinderschrauben M3 × 16 (ISO 4762) für die Platine; 3 Schrauben Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, Linsenkopf) für die XLR-Buchsen, zwei für J3 und eine für J2, ersatzweise 3 Blechschrauben DIN 7981 ST2,9 × 9,5 mit Linsenkopf; Schrauben für die Wandlaschen.

## Eigenschaften dieser Fassung der Platine

- **Frontwand:** die XLR5-Buchse J3, die XLR3-Buchse J2 und die RJ45-Buchse J4. Die Rückwand trägt die USB-C-Buchse J1. Gegenüber der V1.4.0 sitzen die XLR-Buchsen 5,20 mm und die RJ45-Buchse 2,95 mm weiter außen.
- **Rahmen um die Anschlüsse:** jeder Anschluss ist ringsum eingefasst. Der Boden trägt die untere Hälfte des Rahmens, der Deckel die obere. Der Spalt zum Anschluss ist 0,2 mm. Eine schräge Fuge zwischen Boden und Deckel neben der RJ45-Buchse verhindert den direkten Blick ins Gehäuse. Die Platine wird weiterhin gerade von oben in den Boden gelegt.
- **XLR-Buchsen J3 (XLR5) und J2 (XLR3):** die runde Front jeder Buchse steht 0,2 mm über die Außenfläche der Wand hinaus. Die Öffnung darum hat 22,2 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm). Boden und Deckel treffen sich in der Mitte der Buchse, 12,5 mm über der Platine. Die Wand vor dem Flansch ist 2,0 mm dick, mit 0,2 mm Spalt zum Flansch. Eine 4,2 mm dicke Anschlagplatte hinter der Buchse nimmt die Steckkraft auf (Spalt 0,3 mm), eine Rippe auf dem Dach der Buchse Hebelkräfte nach oben (Spalt 0,3 mm).
- **Schrauben der XLR-Buchsen:** der Flansch jeder Buchse hat zwei Ohren mit Löchern auf einer Diagonale (19,8 × 19,8 mm). Das von vorn gesehen linke obere Ohr wird durch den Deckel verschraubt, das rechte untere Ohr von J3 durch den Boden. Die Schraube ist eine Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, die Befestigungsschraube, die Neutrik für diese Buchsen nennt). Sie geht von vorn durch ein Loch von 3,2 mm in der Wand in das Ohr und schneidet dort ihr Gewinde. Eine übliche Alternative ist eine Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf. Der Schraubenkopf liegt außen auf der Wand und steht etwa 2 mm vor. Die Schraube wird nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen. Weiter angezogen, zöge sie den Flansch über den Spalt von 0,2 mm an die Wand und belastete die Lötstellen der Buchse.
- **Keine Schraube im rechten unteren Ohr von J2:** Neutrik führt den Massekontakt der Buchse in dieses Schraubloch. Eine Metallschraube ist dort mit der getrennten DMX-Masse verbunden und liegt nur etwa 2,0 mm vom Massekupfer der Platine und etwa 2,1 mm vom Schirm der LAN-Buchse entfernt (gerechnet). Die Trennung in diesem Projekt verlangt 3,0 mm. Das Gehäuse hat dort deshalb kein Loch, und für eine Metallschraube darf auch keines gebohrt werden. Die drei vorgesehenen Schrauben halten mindestens 20 mm Abstand zum Schirm der LAN-Buchse und zu den Schrauben M3 × 16 (gerechnet).
- **Entriegelung (PUSH):** der Hebel liegt frei vor der Wand, 3,3 mm vor ihrer Außenfläche, und wird von oben oder von vorn gedrückt. Ein Spalt von 7 mm über der Öffnung lässt dem Arm des Hebels Platz.
- **USB-C-Buchse J1:** in der Rückwand. Die Öffnung folgt dem Oval des Blechgehäuses mit 0,2 mm Spalt; die untere Hälfte liegt im Boden, die obere im Deckel. Eine Rippe vom Deckel liegt auf dem Blech, gestufte Blöcke vom Deckel hinter der Buchse nehmen die Steckkraft auf (Spalt 0,25 mm; 0,8 mm über den Anschlusspads, 1,8 mm über den kleinen Bauteilen dahinter).
- **RJ45-Buchse J4:** die Vorderseite der Buchse schließt bündig mit der Außenfläche der Wand ab. Die Rastnase des Netzwerksteckers liegt damit frei und lässt sich drücken. Die Öffnung umschließt die Buchse mit 0,2 mm Spalt und lässt die ganze Front mit beiden LEDs frei. Neben der Buchse weitet sie sich gleichmäßig nach innen für die Schirmfedern der Buchse. Die Kante ist dort etwa 1 mm tief. Für die beiden Federn oben gibt es zwei Taschen von je 4 mm Breite mit 0,45 mm Spalt an der Vorderseite. Zwei Rippen vom Deckel liegen auf der Oberseite der Buchse (Spalt 0,25 mm), ein 3 mm dicker Block hinter der Buchse nimmt die Steckkraft auf (Spalt 0,25 mm, 2,8 mm über der Platine, frei von den Bauteilen dahinter).
- **Taster SW1 (BOOT):** wird mit der Tasterverlängerung durch ein Loch von 5,4 mm im Deckel gedrückt.
- **LEDs LED1 (STAT) und LED2 (CH1):** ein Lichtschacht (Rohr mit 5,2 mm Außendurchmesser, Bohrung 3,2 mm) reicht vom Deckel bis 1,5 mm über jede LED. Die Rohre trennen das Licht der beiden LEDs.
- **Steckbrücke JP1 (Abschluss):** der Deckel hat einen Schacht über JP1. Die gedruckte Wand des Schachts (1,6 mm) reicht vom Deckel bis 1,5 mm über die Platine, eine Steckbrücke kann nur auf ihre Stiftleiste zurückfallen. Der Schacht lässt auf jeder Seite etwa 2 mm Platz für eine Zange.
- **Beschriftung (vertieft, 0,6 mm):** die Vorderseite des Bodens trägt `5-PIN ISO` unter J3 und `3-PIN ISO` unter J2. ISO bedeutet, dass der DMX-Anschluss galvanisch vom Rest der Platine getrennt ist. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. Neben dem Schacht über JP1 steht auf dem Deckel `TERM 120R`, `JMP:ON` und `OPEN:OFF`: mit Steckbrücke ist der Abschluss von 120 Ω eingeschaltet, ohne Steckbrücke ist er aus.
- **Lüftung:** 14 Schlitze von 2 mm im Deckel und 26 Schlitze von 2 × 12 mm in den Wänden, zusammen etwa 1010 mm². Kein Schlitz im Deckel liegt über der Trennstelle des DMX-Anschlusses (U11, U12, C48 und der Spalt im Kupfer), damit Staub oder Tropfen nicht direkt darauf fallen.

Außenmaße des Gehäuses: 92,1 × 69,6 mm ohne die Wandlaschen und 116,1 mm Breite mit den Wandlaschen. Die Höhe ist 40,6 mm. Die Innenhöhe ist 29 mm über der Platinenoberseite.

## Druckstand

| Datei | Druckstand |
|---|---|
| `dmx_mini_lan_v15_base.stl` | Entwurf |
| `dmx_mini_lan_v15_lid.stl` | Entwurf |
| `dmx_plunger.stl` | Entwurf |
| `dmx_light_pipe.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Verlustleistung im Gehäuse: gerechnet 2,2 W, wenn DMX in eine abgeschlossene Leitung gesendet wird, bei mittlerer WLAN-Last, Versorgung über PoE. Ein einfaches Modell (Wärmeübergang durch die Wände, Luftstrom durch die Schlitze, Deckel oben) ergibt innen etwa 18 K über der Raumtemperatur, im ungünstigen Fall 26 K. Die empfohlene Raumtemperatur beträgt höchstens 19 °C (ungünstiger Fall), im normalen Fall des Modells 27 °C; begrenzend ist die USB-C-Buchse J1, siehe die Fußnote zur Wärmekalkulation in der [Beschreibung der Platine](../README.md#deutsch). Die Schlitze müssen frei bleiben: Verdeckte Schlitze erhöhen die Lufttemperatur deutlich. Gemessen wurde keine Temperatur.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet: Teile der Platine werden bis etwa 80 °C warm (berechnet), und PLA wird bei dieser Temperatur weich. PETG ist nur für den Betrieb bei Raumtemperatur geeignet, ohne Sonnenlicht und ohne andere Wärmequellen in der Nähe (es wird früher weich).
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
4. 4 Zylinderschrauben M3 × 16 werden von unten durch den Boden und die Platine in die Schraubdome des Deckels geschraubt. Die Schraubenköpfe liegen 0,4 mm tief in den Senkungen des Bodens.
5. Drei Schrauben A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) werden von vorn in die XLR-Buchsen geschraubt: durch den Deckel in das linke obere Ohr von J3 und von J2, durch den Boden in das rechte untere Ohr von J3. Sie werden nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen. Das rechte untere Ohr von J2 bleibt frei.
6. Das Gehäuse wird mit den Laschen des Bodens an der Wand befestigt (Löcher 4,5 mm mit Senkung für Senkkopfschrauben mit 4 mm Durchmesser).

Zum Öffnen werden zuerst die XLR-Schrauben gelöst, dann die Schrauben M3 × 16 von unten.

Die beschichteten Befestigungslöcher der Platine liegen an GND, die Schrauben darin sind also über die Platine miteinander verbunden. Das Gehäuse darf nicht auf eine Metallplatte montiert werden, die mehrere Schrauben berührt (siehe die Hinweise zu den Befestigungslöchern in der [Beschreibung der Platine](../README.md#deutsch)).

## Bedienung bei montiertem Deckel

- XLR-Stecker werden durch die Frontwand gesteckt und mit dem Hebel PUSH entriegelt.
- Die USB-C-Buchse und die RJ45-Buchse sind von außen zugänglich.
- Der Taster SW1 (BOOT) wird mit der Tasterverlängerung gedrückt.
- Die LEDs sind durch die Lichtschächte sichtbar.
- Die Steckbrücke JP1 wird mit einer Spitzzange durch ihren Schacht gesetzt. Eine gesteckte Steckbrücke liegt etwa 20 mm unter der Außenseite des Deckels.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`dmx_gehaeuse.scad` enthält die Gehäuse des DMX Nano USB, des DMX Mini USB, des DMX Mini LAN und des DMX Nano LAN als parametrisches Modell; der Datensatz für diese Fassung ist `mini_lan_v15`. Die Datei braucht `gehaeuse_lib.scad` und `rahmen_lib.scad` im selben Ordner. `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Wände und die Stützen der Anschlüsse je Anschlusstyp (XLR, RJ45, USB-C). `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse. Die Kommentare in den Dateien sind englisch; einige Bezeichner der Bibliotheken sind deutsch. Jede Platine ist ein Datensatz in der Quelldatei; eine weitere Platine braucht einen weiteren Datensatz.

Die Variable `board` wählt die Platine, die Variable `part` das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `dmx_mini_lan_v15_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `dmx_mini_lan_v15_lid.stl` |
| `"plunger"` | Tasterverlängerung | `dmx_plunger.stl` |
| `"light_pipe"` | Lichtleiter | `dmx_light_pipe.stl` |

Der Standardwert `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel, Tasterverlängerung und Lichtleiter wurden im Modell gegen die Platine mit allen Bauteilkörpern (aus den Fertigungsdaten der V1.5.0) und gegen die gesteckten Stecker geprüft: keine Überschneidung. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse ist 0,15 mm (USB-C-Blech), zwischen Boden und Deckel 0,14 mm.
- Die Platine wurde schrittweise in den Boden abgesenkt und der Deckel über die Platine: in keiner Lage eine Überschneidung.
- Die Maße der XLR-Buchsen stammen aus den Maßzeichnungen (etwa ±0,2 mm) und aus dem 3D-Modell des Herstellers. Der Arm des Entriegelungshebels ist in der Kollisionsprüfung nur ein einfacher Körper; dieser Körper ragt in der Prüfung 0,2 mm in den Deckel.
- Boden und Deckel wurden für eine Schichthöhe von 0,2 mm ohne Stützstrukturen in Schichten zerlegt. Der Slicer weist auf lange Brücken im Deckel hin.
- Anschlagplatte und Rippe wurden am gedruckten Gehäuse des IR-RF-Controllers V1.1.0 mit derselben Buchse NC3FAH1 bestätigt. Die geschlossenen Rahmen sind neu und nicht durch einen Druck geprüft.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- J2 wird nur von einer Schraube gehalten, siehe „Keine Schraube im rechten unteren Ohr von J2“.
- Die Spalte hinter den Anschlüssen beruhen auf den Größtmaßen der Datenblätter; bei kürzeren echten Teilen ist der Spalt größer.
- Die Schrauben M3 × 16 schneiden ihr Gewinde selbst in die Schraubdome des Deckels, die XLR-Schrauben in die Ohren der Buchsen.
- Neutrik nennt für diese Buchsen keine Frontplattenstärke. Die 2,0 mm der Wand vor dem Flansch sind aus dem Weg des Entriegelungshebels und der Länge der Schraube abgeleitet.
- Die Wärme im Gehäuse ist nur abgeschätzt. Gemessen wurde keine Temperatur.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
