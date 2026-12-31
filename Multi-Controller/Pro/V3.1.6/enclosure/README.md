# Enclosure for the Multi-Controller Pro V3.1.6

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [Multi-Controller Pro V3.1.6](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. Four further screws Neutrik A-SCREW-1-8 fasten the two XLR connectors to the front wall. The enclosure closes around every connector with a gap of 0.2 mm. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print in their current state.

<p>
  <img src="Multi-Controller-Pro_V3.1.6_enclosure_open.png" alt="Board in the enclosure of the Multi-Controller Pro V3.1.6, lid semi-transparent" width="49%">
  <img src="Multi-Controller-Pro_V3.1.6_enclosure_front.png" alt="Closed enclosure of the Multi-Controller Pro V3.1.6, seen from the side with the XLR sockets" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the XLR sockets (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="Multi-Controller-Pro_V3.1.6_enclosure_3d.png" alt="Exploded view of the enclosure parts for the Multi-Controller Pro V3.1.6" width="640">

*Exploded view: lid with the button extensions, board and base, rendered from the print files of this folder and from the Gerber, BOM and placement files of the board.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `multi-controller-pro_base_V3.1.6.stl` | 1 | Base. The board lies on its four spacers. It carries the lower half of the frames around the connectors. |
| `multi-controller-pro_lid_V3.1.6.stl` | 1 | Lid with the screw posts, the upper half of the frames around the connectors, the support ribs and the shafts. |
| `multi-controller-pro_button.stl` | 2 | Button extension. A pin through a hole in the lid. One piece for each of the two push buttons of the board (the second one is SW2, BOOT). |

The part names in the source file are German: `boden` is the base, `deckel` is the lid and `stoessel` is the button extension.

## Properties of this board revision

- **Compared with V3.1.4 and V3.1.5:** the enclosure has the same shape. The print files of V3.1.4, V3.1.5 and of this revision are identical and fit all three revisions. The files of V3.1.3 and earlier do not fit, because the XLR socket J10 (DMX OUT) and the RJ45 socket J12 are further out since V3.1.4. Both end at the outer face of the wall.
- **Frames around the connectors:** each connector is enclosed on all sides. The base carries the lower half of the frame, the lid the upper half; they meet at the middle of the connector. The gap to the connector is 0.2 mm. The lid has an inner edge behind the joint, so that the joint gives no direct view into the enclosure. The board is still placed into the base straight from above.
- **USB-C port, 3.5 mm socket:** the opening of the USB-C port follows the oval of the metal shell. The hole for the 3.5 mm socket has a diameter of 5.4 mm.
- **Infrared LEDs:** each of the four flat LEDs has its own hole of 5.6 mm, widened to 6.2 mm at the outer face. The domes of the LEDs stand in front of the wall, so that the enclosure does not cover their light.
- **Infrared receiver U5:** the lens stands in a round window of the upper wall and ends flush with the outer face. The window is bevelled, so that infrared light also reaches the lens from the side. For this, the leads of the receiver are bent outwards by 1.55 mm; the folder [`tools/`](tools/README.md) contains a bending tool and a soldering jig. The axis of the lens is 8.95 mm above the board. The wall holds the body at the front and at the sides with a gap of 0.2 mm, a bar of the lid stands 0.2 mm behind it. When the lens is pushed, the bar takes the force. The bar is open downwards, so that the lid can be taken off straight up. A receiver with straight leads does not fit this enclosure.
- **Relay terminal J8:** the wall covers the edge of the terminal by 0.3 mm. The wires lie above the wall of the base, and the lid is open downwards there. The lid can be taken off with the wires connected.
- **Antenna connectors:** the two holes have a diameter of 6.75 mm. These connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. According to the drawing of the manufacturer (Kinghelm KH-SMA-KWE17-G) the thread protrudes 9.1 mm beyond the outer side of the wall; the toothed washer (9.5 mm) and the nut (8 mm across flats) take 2.8 mm of it. In the model, the connector, the toothed washer and the nut touch neither the base nor the lid. The mounting with washer and nut has the status design. The foot of an antenna may have a diameter of up to 11 mm. The foot at J6 and the plug at the 3.5 mm socket may have at most 17.5 mm together, because their axes are 8.89 mm apart.
- **RJ45 socket J12:** in the right wall. The front of the socket is flush with the outer face of the wall, so that the latch of the network plug is free and can be pressed. The opening encloses the socket and leaves the whole front with both LEDs visible. Inside, the opening widens for the shield springs at the sides of the socket; above the two springs on the top there are two pockets 4 mm wide with a gap of 0.45 mm at the front. With the largest dimensions of the drawing the springs just reach the enclosure (calculated, not checked on a part); they are flexible. At the joint beside the socket, the lid ends in an edge 0.3 mm wide and 0.45 mm high. The edge is connected to the wall along its whole length.
- **Pin header J4:** it lies 1.78 mm from the edge of the board. The wall has no opening for it, and this revision has no plug. Instead, the lid has a shaft above J4, and the cable leaves the enclosure through the lid. The shaft leaves 2 mm of space on the left side and 1.75 mm at the lower end of the pin header. Its right side is the wall of the enclosure (1.1 mm from the pin header), and its upper side is the RJ45 socket (0.54 mm from the shield springs of the socket). The pin header is 13.2 mm long according to its datasheet.
- **Markings (engraved, 0.6 mm deep):** below the XLR connectors the front shows `DMX OUT` / `ISO` (J10) and `DMX IN` / `ISO` (J9). ISO means that the DMX ports are electrically isolated from the rest of the board. The isolation interrupts ground loops; it is not an isolation for mains voltage.
- **Slide switch SW3:** the board shows the positions `&lt;TERM ON` and `THRU>`, the lid `&lt;TERM ON | OFF>` below the shaft: TERM ON connects the termination of 120 Ω to DMX IN, THRU (OFF on the lid) leaves DMX IN without termination. The direction was taken from the drawing of the switch and is not yet confirmed on a part. The lid has a shaft above the switch.
- **Push button SW2 (BOOT):** it is pressed with a second button extension through its own hole in the lid.
- **Shafts:** a printed wall with a thickness of 1.6 mm around each of the two openings of the lid, one above the slide switch SW3 and one above pin header J4. Each shaft reaches from the top of the lid down to 1.2 mm to 1.5 mm above the board. Next to the slide switch the wall ends 0.5 mm above the chip U16, and at the shaft above J4 it ends 1.9 mm to 2.1 mm above the board where small parts lie below or beside it. All small parts of the board keep a distance of at least 0.4 mm to the lid. The opening and the shaft leave about 2 mm of space for a small screwdriver, a pen or pliers on each side, unless the wall of the enclosure or a tall connector forms that side.
- **PoE module U9:** maximum height 13.9 mm according to the datasheet. Its top lies 15.1 mm below the inner side of the lid.
- **Ventilation slots:** three slots in the right wall between the screw post in the lower right corner and the shaft above J4, six slots between the RJ45 socket and the top wall, twelve in the upper wall, two in the lower wall and the slots in the lid. The slots of the right and the upper wall are higher than in the enclosure of V3.1.3. They replace the area of the former gaps around the connectors. All slots together have an open area of about 970 mm².

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `multi-controller-pro_base_V3.1.6.stl` | Design |
| `multi-controller-pro_lid_V3.1.6.stl` | Design |
| `multi-controller-pro_button.stl` | Design |

No file in this folder is verified by a print.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The stop plates and the ribs were confirmed on a board V1.1.0. That check was made on V1.1.0 and not on a board of this revision. On this revision DMX OUT stands 5.20 mm further out than on V1.1.0; its stop plate and its rib have moved with it.
- **XLR front panels:** the front wall is the front panel of both XLR connectors, as in the rear mounting of the manufacturer (Neutrik). In front of the flange it is 2.0 mm thick, with a gap of 0.2 mm to the flange. The opening around the round front of each connector has a diameter of 22.2 mm (Neutrik panel cutout: at least 22 mm). Base and lid meet at the axis of the connectors, 12.5 mm above the board. The flange of DMX OUT (J10, NC3FAH1) stands 0.3 mm in front of the edge of the board, the flange of DMX IN (J9, NC3MAAH) lies at the edge of the board.
- **Screws of the XLR connectors:** each connector is held by two screws, the upper left one through the lid, the lower right one through the base. The screw is a Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, the mounting screw that Neutrik names for these connectors). It goes from the front through a hole of 3.2 mm into the ear of the connector and cuts its thread there. A common alternative is a tapping screw DIN 7981 ST2.9 × 9.5 with pan head. The screws are only tightened until the head rests on the wall. Tightened further, they would pull the flange across the gap of 0.2 mm against the wall and load the solder joints of the connector.
- **Isolation of the DMX ports:** a screw in the lower right ear of DMX OUT can touch the ground contact of the connector, which is connected to the isolated DMX ground. Both DMX ports share this ground. No connector with the ground of the board or with the shield of the network cable stands beside these screws. The nearest other connector is the relay terminal, 6.6 mm beside the screw head of DMX IN (calculated). No further holes must be drilled for metal screws in the front wall.
- **Release lever of DMX OUT:** the lever lies free in front of the wall and is pressed from above or from the front. A gap of 7 mm above the opening leaves room for the arm of the lever.

## Printing

- The enclosure is designed for ASA. It has to be printed in ASA or ABS, because PETG and PLA soften at the board temperatures reached in operation.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension is printed standing upright. It is needed twice.
- The shafts stand on the inner side of the lid top. They are printed together with the lid.
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The two button extensions are inserted from the inside into their holes in the lid, one above SW1 and one above SW2 (BOOT). Their collars prevent them from falling out.
3. The lid is placed over the board from above. A cable to J4 is led through the shaft above J4. The cable can also be plugged onto J4 through the shaft after the lid is mounted.
4. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
5. The XLR connectors are screwed to the front wall from the front: two screws A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) each, into the upper left and the lower right ear of DMX OUT (J10) and of DMX IN (J9). The screws are only tightened until the head rests on the wall.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

To open the enclosure, the two upper XLR screws and the nuts of the antenna connectors are loosened and removed first, then the screws M3 × 16 from below. The lid is lifted straight up. The wires of the relay terminal and the plugs of USB-C, LAN, DMX and the 3.5 mm socket can stay connected. A cable at J4 slides through the shaft; its free end must fit through the shaft or be disconnected.

## Operation with the lid mounted

- The push button SW1 is pressed with the first button extension and the push button SW2 (BOOT) with the second.
- The lid has three holes for a screwdriver above the screws of the relay terminal.
- The lid has holes above the LEDs PWR, S1 and S2.
- The cable to J4 leaves the enclosure through the shaft in the lid.
- The slide switch SW3 is set through its shaft.
- The USB-C port and the RJ45 socket are accessible from outside.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`multi_controller_enclosure.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` and `rahmen_lib.scad` in the same folder. `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls, plug and support ribs. `rahmen_lib.scad` contains the closed frames around the connectors. The comments in the files are in English; the part names are German. The source file also contains the parts for older boards. They are not needed for this revision.

The variable `teil` at the top of the file selects the part. The variable `fassung` keeps its default value `"V2.5"` for this revision, because the parts at the left wall are the same as on the board V2.5.0.

| Value of `teil` | Part | File |
|---|---|---|
| `"boden_v3"` | base | `multi-controller-pro_base_V3.1.6.stl` |
| `"deckel_v3"` | lid | `multi-controller-pro_lid_V3.1.6.stl` |
| `"stoessel"` | button extension (two pieces) | `multi-controller-pro_button.stl` |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o multi-controller-pro_base_V3.1.6.stl -D "teil=\"boden_v3\"" multi_controller_enclosure.scad
openscad -o multi-controller-pro_lid_V3.1.6.stl -D "teil=\"deckel_v3\"" multi_controller_enclosure.scad
openscad -o multi-controller-pro_button.stl -D "teil=\"stoessel\"" multi_controller_enclosure.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board. The axis of the antenna connectors was measured on a board V1.1.0.
- On the right side the shaft above J4 leaves only 1.1 mm between the pin header and the wall of the enclosure, and at the upper end 0.54 mm up to the shield springs of the RJ45 socket. Plugs on J4 are gripped on the left side and at the lower end (1.75 mm).
- The RJ45 socket has no support rib from the lid.
- The heat in the enclosure is only estimated: about 2.4 W at typical load with PoE, of which about 1.2 W come from the PoE module, its rectifier and base load, the LAN controller W5500 and the voltage regulator. No temperature was measured.
- Base and lid were checked in the model against the board with all part bodies (from the manufacturing data of V3.1.6) and against the inserted plugs. The board was lowered into the base step by step and the lid over the board and the connected plugs and wires. No overlap was found. The distance to the connectors is 0.15 mm at the USB-C port, 0.12 mm at the 3.5 mm socket and about 0.2 mm at the XLR and RJ45 connectors. The XLR connectors were also checked with the 3D models of the manufacturer: while the board is lowered, the ear of DMX IN needs 0.1 mm of play, so the board is pushed slightly towards the upper wall. With the lower screws of the XLR connectors in place, the lid passes the screw heads. The light path of the infrared LEDs was free within 20 degrees around the axis, that of the infrared receiver within 30 degrees. At 45 degrees, 90 % of the light still reaches the lens.
- Base and lid were sliced for a layer height of 0.2 mm without support structures.
- One wall tab of the base is located directly below the antenna connectors.
- The screws M3 × 16 cut their own thread in the screw posts of the lid, the XLR screws in the ears of the connectors.
- The closed frames and the XLR front panels with the screws are not verified by a print. Neutrik gives no panel thickness for these connectors; the 2.0 mm are derived from the travel of the release lever and the length of the screw.

<a name="tools" id="tools"></a>

<details>
<summary><b>Tools</b></summary>

The folder [`tools/`](tools/README.md) contains a bending block and a soldering jig for the horizontal infrared LEDs of this board revision. The bending block forms the leads of every LED with the same distance between the LED and the bend. The soldering jig holds all horizontal infrared LEDs at the same height and in the same direction while they are soldered.

</details>

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

<a name="overview-of-the-board-family" id="overview-of-the-board-family"></a>

<details>
<summary><b>Overview of the board family</b></summary>

The page [`enclosure/`](../../../enclosure/README.md) of the board family lists the enclosures of all revisions of the Multi-Controller with a link to the folder of each revision.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den Multi-Controller Pro V3.1.6

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [Multi-Controller Pro V3.1.6](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Vier weitere Schrauben Neutrik A-SCREW-1-8 halten die beiden XLR-Anschlüsse an der Frontwand. Das Gehäuse schließt jeden Anschluss mit 0,2 mm Spalt ein. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind in ihrem jetzigen Stand nicht durch einen Druck geprüft.

<p>
  <img src="Multi-Controller-Pro_V3.1.6_enclosure_open.png" alt="Platine im Gehäuse, Multi-Controller Pro V3.1.6, Deckel halb durchsichtig" width="49%">
  <img src="Multi-Controller-Pro_V3.1.6_enclosure_front.png" alt="Geschlossenes Gehäuse, Multi-Controller Pro V3.1.6, von der Seite mit den XLR-Buchsen" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Seite mit den XLR-Buchsen (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="Multi-Controller-Pro_V3.1.6_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für Multi-Controller Pro V3.1.6" width="640">

*Explosionsansicht: Deckel mit den Tasterverlängerungen, Platine und Boden, gerendert aus den Druckdateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `multi-controller-pro_base_V3.1.6.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. Er trägt die untere Hälfte der Rahmen um die Anschlüsse. |
| `multi-controller-pro_lid_V3.1.6.stl` | 1 | Deckel mit den Schraubdomen, der oberen Hälfte der Rahmen um die Anschlüsse, den Stützrippen und den Schächten. |
| `multi-controller-pro_button.stl` | 2 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel. Je ein Teil für jeden der beiden Taster der Platine (der zweite ist SW2, BOOT). |

Die Teilenamen in der Quelldatei sind deutsch: `boden` bedeutet Boden, `deckel` Deckel und `stoessel` Tasterverlängerung.

## Eigenschaften dieser Fassung der Platine

- **Gegenüber der V3.1.4 und der V3.1.5:** Das Gehäuse hat dieselbe Form. Die Druckdateien der V3.1.4, der V3.1.5 und dieser Fassung sind gleich und passen zu allen drei Fassungen. Die Dateien der V3.1.3 und der früheren Fassungen passen nicht, weil die XLR-Buchse J10 (DMX OUT) und die RJ45-Buchse J12 seit der V3.1.4 weiter außen sitzen. Beide enden an der Außenfläche der Wand.
- **Rahmen um die Anschlüsse:** Jeder Anschluss ist ringsum eingefasst. Der Boden trägt die untere Hälfte des Rahmens, der Deckel die obere; sie treffen sich in der Mitte des Anschlusses. Der Spalt zum Anschluss ist 0,2 mm. Der Deckel hat hinter der Fuge eine innere Kante, damit die Fuge keinen direkten Blick ins Gehäuse lässt. Die Platine wird weiterhin gerade von oben in den Boden gelegt.
- **USB-C-Buchse, 3,5-mm-Buchse:** Die Öffnung der USB-C-Buchse folgt dem Oval des Metallgehäuses. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,4 mm.
- **Infrarot-LEDs:** Jede der vier liegenden LEDs hat ein eigenes Loch von 5,6 mm, an der Außenfläche auf 6,2 mm geweitet. Die Kuppen der LEDs stehen vor der Wand, das Gehäuse verdeckt ihr Licht nicht.
- **Infrarot-Empfänger U5:** Die Linse steht in einem runden Fenster der oberen Wand und schließt bündig mit der Außenfläche ab. Das Fenster ist angeschrägt, damit Infrarotlicht die Linse auch von der Seite erreicht. Dafür werden die Beine des Empfängers um 1,55 mm nach außen gebogen; der Ordner [`tools/`](tools/README.md) enthält ein Biegewerkzeug und eine Lötlehre. Die Achse der Linse liegt 8,95 mm über der Platine. Die Wand hält den Körper vorn und an den Seiten mit 0,2 mm Spalt, ein Steg des Deckels steht 0,2 mm dahinter. Bei Druck auf die Linse nimmt der Steg die Kraft auf. Der Steg ist nach unten offen, der Deckel lässt sich gerade nach oben abnehmen. Ein Empfänger mit geraden Beinen passt nicht in dieses Gehäuse.
- **Relaisklemme J8:** Die Wand überdeckt den Rand der Klemme um 0,3 mm. Die Drähte liegen über der Wand des Bodens, und der Deckel ist dort nach unten offen. Der Deckel lässt sich mit angeschlossenen Drähten abnehmen.
- **Antennenanschlüsse:** Die beiden Löcher haben einen Durchmesser von 6,75 mm. Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Laut Zeichnung des Herstellers (Kinghelm KH-SMA-KWE17-G) ragt das Gewinde 9,1 mm über die Außenseite der Wand hinaus; Zahnscheibe (9,5 mm) und Mutter (8 mm Schlüsselweite) belegen davon 2,8 mm. Im Modell berühren Anschluss, Zahnscheibe und Mutter weder den Boden noch den Deckel. Die Befestigung mit Zahnscheibe und Mutter hat den Status Entwurf. Der Fuß einer Antenne darf bis 11 mm Durchmesser haben. Der Fuß an J6 und der Stecker an der 3,5-mm-Buchse dürfen zusammen höchstens 17,5 mm haben, weil ihre Achsen 8,89 mm auseinander liegen.
- **RJ45-Buchse J12:** in der rechten Wand. Die Vorderseite der Buchse schließt bündig mit der Außenfläche der Wand ab. Die Rastnase des Netzwerksteckers liegt damit frei und lässt sich drücken. Die Öffnung umschließt die Buchse und lässt die ganze Vorderseite mit beiden LEDs frei. Innen weitet sie sich für die seitlichen Schirmfedern der Buchse; über den beiden Federn auf der Oberseite sitzen zwei 4 mm breite Taschen mit vorn 0,45 mm Spalt. Mit den größten Maßen der Zeichnung reichen die Federn gerade bis an das Gehäuse (gerechnet, nicht am Teil geprüft); sie sind nachgiebig. An der Fuge neben der Buchse endet der Deckel in einer 0,3 mm breiten und 0,45 mm hohen Kante. Sie ist auf ganzer Länge mit der Wand verbunden.
- **Stiftleiste J4:** Sie liegt 1,78 mm vom Rand der Platine. Die Wand hat dafür keine Öffnung, und diese Fassung hat keinen Blindstopfen. Stattdessen hat der Deckel über J4 einen Schacht, und das Kabel verlässt das Gehäuse durch den Deckel. Der Schacht lässt links 2 mm und am unteren Ende der Stiftleiste 1,75 mm Platz. Seine rechte Seite ist die Wand des Gehäuses (1,1 mm von der Stiftleiste), seine obere Seite die RJ45-Buchse (0,54 mm bis zu den Schirmfedern der Buchse). Die Stiftleiste ist laut Datenblatt 13,2 mm lang.
- **Beschriftung (vertieft, 0,6 mm):** unter den XLR-Anschlüssen steht auf der Vorderseite `DMX OUT` / `ISO` (J10) und `DMX IN` / `ISO` (J9). ISO bedeutet, dass die DMX-Anschlüsse galvanisch vom Rest der Platine getrennt sind. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- **Schiebeschalter SW3:** Die Platine zeigt die Stellungen `&lt;TERM ON` und `THRU>`, der Deckel unter dem Schacht `&lt;TERM ON | OFF>`: TERM ON schaltet den Abschluss von 120 Ω an DMX IN ein, THRU (auf dem Deckel OFF) lässt DMX IN ohne Abschluss. Die Richtung stammt aus der Zeichnung des Schalters und ist noch nicht an einem Bauteil bestätigt. Der Deckel hat über dem Schalter einen Schacht.
- **Taster SW2 (BOOT):** Er wird mit einer zweiten Tasterverlängerung durch ein eigenes Loch im Deckel gedrückt.
- **Schächte:** eine gedruckte, 1,6 mm dicke Wand um jede der beiden Öffnungen des Deckels, eine über dem Schiebeschalter SW3 und eine über der Stiftleiste J4. Jeder Schacht reicht von der Deckelfläche bis 1,2 mm bis 1,5 mm über die Platine. Neben dem Schiebeschalter endet die Wand 0,5 mm über dem Chip U16, am Schacht über J4 endet sie 1,9 mm bis 2,1 mm über der Platine, wo kleine Bauteile darunter oder daneben liegen. Alle kleinen Bauteile der Platine haben mindestens 0,4 mm Abstand zum Deckel. Öffnung und Schacht lassen auf jeder Seite etwa 2 mm Platz für einen kleinen Schraubendreher, einen Stift oder eine Zange, außer wenn die Wand des Gehäuses oder ein hoher Anschluss diese Seite bildet.
- **PoE-Modul U9:** laut Datenblatt höchstens 13,9 mm hoch. Seine Oberseite liegt 15,1 mm unter der Innenseite des Deckels.
- **Lüftungsschlitze:** drei Schlitze in der rechten Wand zwischen dem Schraubendom in der unteren rechten Ecke und dem Schacht über J4, sechs Schlitze zwischen der RJ45-Buchse und der oberen Wand, zwölf in der oberen Wand, zwei in der unteren Wand und die Schlitze im Deckel. Die Schlitze der rechten und der oberen Wand sind höher als beim Gehäuse der V3.1.3. Sie ersetzen die Fläche der früheren Spalte um die Anschlüsse. Alle Schlitze zusammen haben eine offene Fläche von etwa 970 mm².

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `multi-controller-pro_base_V3.1.6.stl` | Entwurf |
| `multi-controller-pro_lid_V3.1.6.stl` | Entwurf |
| `multi-controller-pro_button.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Anschlagplatten und Rippen wurden an einer Platine V1.1.0 bestätigt. Diese Prüfung wurde an der V1.1.0 und nicht an einer Platine dieser Fassung gemacht. Bei dieser Fassung sitzt DMX OUT 5,20 mm weiter außen als bei der V1.1.0; Anschlagplatte und Rippe sind mitgewandert.
- **XLR-Frontplatten:** Die Frontwand ist die Frontplatte beider XLR-Anschlüsse, wie beim Einbau von hinten nach Hersteller (Neutrik). Vor dem Flansch ist sie 2,0 mm dick, mit 0,2 mm Spalt zum Flansch. Die Öffnung um die runde Front jedes Anschlusses hat 22,2 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm). Boden und Deckel treffen sich auf der Achse der Anschlüsse, 12,5 mm über der Platine. Der Flansch von DMX OUT (J10, NC3FAH1) steht 0,3 mm vor der Platinenkante, der Flansch von DMX IN (J9, NC3MAAH) liegt an der Platinenkante.
- **Schrauben der XLR-Anschlüsse:** Jeden Anschluss halten zwei Schrauben, die linke obere durch den Deckel, die rechte untere durch den Boden. Die Schraube ist eine Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, die Befestigungsschraube, die Neutrik für diese Anschlüsse nennt). Sie geht von vorn durch ein Loch von 3,2 mm in das Ohr des Anschlusses und schneidet dort ihr Gewinde. Eine übliche Alternative ist eine Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf. Die Schrauben werden nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen. Weiter angezogen, zögen sie den Flansch über den Spalt von 0,2 mm an die Wand und belasteten die Lötstellen des Anschlusses.
- **Trennung der DMX-Anschlüsse:** Eine Schraube im rechten unteren Ohr von DMX OUT kann den Massekontakt des Anschlusses berühren, der mit der getrennten DMX-Masse verbunden ist. Beide DMX-Anschlüsse haben diese Masse gemeinsam. Neben diesen Schrauben sitzt kein Anschluss mit der Masse der Platine oder dem Schirm des Netzwerkkabels. Der nächste andere Anschluss ist die Relaisklemme, 6,6 mm neben dem Schraubenkopf von DMX IN (gerechnet). In die Frontwand dürfen keine weiteren Löcher für Metallschrauben gebohrt werden.
- **Entriegelungshebel von DMX OUT:** Der Hebel liegt frei vor der Wand und wird von oben oder von vorn gedrückt. Ein Spalt von 7 mm über der Öffnung lässt dem Arm des Hebels Platz.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. Es ist in ASA oder ABS zu drucken, weil PETG und PLA bei den Platinentemperaturen im Betrieb weich werden.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung wird stehend gedruckt. Sie wird zweimal gebraucht.
- Die Schächte stehen auf der Innenseite der Deckelfläche. Sie werden zusammen mit dem Deckel gedruckt.
- Der Boden und der Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Die beiden Tasterverlängerungen werden von innen in ihre Löcher im Deckel gesteckt, eine über SW1 und eine über SW2 (BOOT). Ihre Kragen verhindern, dass sie herausfallen.
3. Der Deckel wird von oben über die Platine gesetzt. Ein Kabel zu J4 wird durch den Schacht über J4 geführt. Das Kabel lässt sich auch bei montiertem Deckel durch den Schacht auf J4 stecken.
4. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
5. Die XLR-Anschlüsse werden von vorn an die Frontwand geschraubt: je zwei Schrauben A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) in das linke obere und das rechte untere Ohr von DMX OUT (J10) und von DMX IN (J9). Die Schrauben werden nur angelegt, bis der Kopf auf der Wand aufliegt, nicht festgezogen.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Zum Öffnen werden zuerst die beiden oberen XLR-Schrauben und die Muttern der Antennenanschlüsse entfernt, dann die Schrauben M3 × 16 von unten. Der Deckel wird gerade nach oben abgehoben. Die Drähte der Relaisklemme und die Stecker von USB-C, LAN, DMX und der 3,5-mm-Buchse können angeschlossen bleiben. Ein Kabel an J4 gleitet durch den Schacht; sein freies Ende muss durch den Schacht passen oder abgezogen werden.

## Bedienung bei montiertem Deckel

- Der Taster SW1 wird mit der ersten Tasterverlängerung gedrückt und der Taster SW2 (BOOT) mit der zweiten.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Relaisklemme.
- Der Deckel hat Löcher über den LEDs PWR, S1 und S2.
- Das Kabel zu J4 verlässt das Gehäuse durch den Schacht im Deckel.
- Der Schiebeschalter SW3 wird durch seinen Schacht umgestellt.
- Die USB-C-Buchse und die RJ45-Buchse sind von außen zugänglich.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`multi_controller_enclosure.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` und `rahmen_lib.scad` im selben Ordner. `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse. Die Kommentare in den Dateien sind englisch, die Namen der Teile deutsch. Die Quelldatei enthält auch die Teile für ältere Platinen. Sie werden für diese Fassung nicht gebraucht.

Die Variable `teil` am Anfang der Datei wählt das Teil. Die Variable `fassung` behält für diese Fassung ihren Vorgabewert `"V2.5"`, weil die Bauteile an der linken Wand dieselben sind wie auf der Platine V2.5.0.

| Wert von `teil` | Teil | Datei |
|---|---|---|
| `"boden_v3"` | Boden | `multi-controller-pro_base_V3.1.6.stl` |
| `"deckel_v3"` | Deckel | `multi-controller-pro_lid_V3.1.6.stl` |
| `"stoessel"` | Tasterverlängerung (zwei Stück) | `multi-controller-pro_button.stl` |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o multi-controller-pro_base_V3.1.6.stl -D "teil=\"boden_v3\"" multi_controller_enclosure.scad
openscad -o multi-controller-pro_lid_V3.1.6.stl -D "teil=\"deckel_v3\"" multi_controller_enclosure.scad
openscad -o multi-controller-pro_button.stl -D "teil=\"stoessel\"" multi_controller_enclosure.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen. Die Achse der Antennenanschlüsse wurde an einer Platine V1.1.0 gemessen.
- Auf der rechten Seite lässt der Schacht über J4 zwischen Stiftleiste und Gehäusewand nur 1,1 mm, am oberen Ende 0,54 mm bis zu den Schirmfedern der RJ45-Buchse. Stecker auf J4 werden links und am unteren Ende (1,75 mm) gegriffen.
- Die RJ45-Buchse hat keine Stützrippe vom Deckel.
- Die Wärme im Gehäuse ist nur abgeschätzt: etwa 2,4 W bei üblicher Last mit PoE, davon etwa 1,2 W aus dem PoE-Modul mit Gleichrichter und Grundlast, dem LAN-Controller W5500 und dem Spannungsregler. Eine Temperatur wurde nicht gemessen.
- Boden und Deckel wurden im Modell gegen die Platine mit allen Bauteilkörpern (aus den Fertigungsdaten der V3.1.6) und gegen die gesteckten Stecker geprüft. Die Platine wurde schrittweise in den Boden abgesenkt und der Deckel über die Platine mit gesteckten Steckern und Drähten. Es wurde keine Überschneidung gefunden. Der Abstand zu den Anschlüssen beträgt 0,15 mm an der USB-C-Buchse, 0,12 mm an der 3,5-mm-Buchse und etwa 0,2 mm an den XLR-Anschlüssen und der RJ45-Buchse. Die XLR-Anschlüsse wurden zusätzlich mit den 3D-Modellen des Herstellers geprüft: Beim Absenken der Platine braucht das Ohr von DMX IN 0,1 mm Spiel, die Platine wird dazu leicht zur oberen Wand geschoben. Mit eingesetzten unteren Schrauben der XLR-Anschlüsse kommt der Deckel an den Schraubenköpfen vorbei. Der Lichtweg der Infrarot-LEDs war im Winkel von 20 Grad um die Achse frei, der des Infrarotempfängers im Winkel von 30 Grad. Bei 45 Grad erreichen noch 90 % des Lichts die Linse.
- Boden und Deckel wurden für eine Schichthöhe von 0,2 mm ohne Stützstrukturen in Schichten zerlegt.
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben M3 × 16 schneiden ihr Gewinde selbst in die Schraubdome des Deckels, die XLR-Schrauben in die Ohren der Anschlüsse.
- Die geschlossenen Rahmen und die XLR-Frontplatten mit den Schrauben sind nicht durch einen Druck geprüft. Neutrik nennt für diese Anschlüsse keine Frontplattenstärke; die 2,0 mm sind aus dem Weg des Entriegelungshebels und der Länge der Schraube abgeleitet.

<a name="werkzeuge" id="werkzeuge"></a>

<details>
<summary><b>Werkzeuge</b></summary>

Der Ordner [`tools/`](tools/README.md) enthält einen Biegeblock und eine Einlötlehre für die liegenden Infrarot-LEDs dieser Fassung der Platine. Der Biegeblock biegt die Beine jeder LED mit demselben Abstand zwischen LED und Biegung. Die Einlötlehre hält beim Löten alle liegenden Infrarot-LEDs in derselben Höhe und Richtung.

</details>

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des Multi-Controllers mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
