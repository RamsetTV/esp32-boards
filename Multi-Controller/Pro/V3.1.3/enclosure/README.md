# Enclosure for the IR-RF-Controller Pro V3.1.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [IR-RF-Controller Pro V3.1.3](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. Three further screws Neutrik A-SCREW-1-8 fasten the two XLR connectors to the front wall. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print in their current state.

**Change of 2026-12-18:** the XLR connectors are now screwed to the front wall, which is their front panel. The openings of the XLR connectors were moved to the axes of the dimension drawings (0.25 mm and 0.18 mm sideways, 0.5 mm upwards).

<p>
  <img src="IR-RF-Controller-Pro_V3.1.3_enclosure_assembled.png" alt="Board in the enclosure of the IR-RF-Controller Pro V3.1.3, lid semi-transparent" width="49%">
  <img src="IR-RF-Controller-Pro_V3.1.3_enclosure_assembled_closed.png" alt="Closed enclosure of the IR-RF-Controller Pro V3.1.3, seen from the side with the XLR sockets" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the XLR sockets (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="IR-RF-Controller-Pro_V3.1.3_enclosure_3d.png" alt="Exploded view of the enclosure parts for the IR-RF-Controller Pro V3.1.3" width="640">

*Exploded view: lid, base and small parts, rendered from the print files of this folder. The board is not shown; the small parts lie next to the enclosure.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `irrf_boden_platine_V3.1.3-Pro.stl` | 1 | Base. The board lies on its four spacers. Its front wall carries the lower part of the panel of DMX IN. |
| `irrf_deckel_platine_V3.1.3-Pro.stl` | 1 | Lid with the screw posts, the XLR front panels, the support ribs and the openings. |
| `irrf_stoessel.stl` | 2 | Button extension. A pin through a hole in the lid. One piece for each of the two push buttons of the board (the second one is SW2, BOOT). |

The file names are German: `boden` is the base, `deckel` is the lid and `stoessel` is the button extension. `platine_V3.1.3-Pro` names the board revision for which the files were made.

## Properties of this board revision

- **Left, upper and lower walls:** the opening for the USB-C port is only as large as the metal shell of the socket. The hole for the 3.5 mm socket has a diameter of 5.6 mm. The two holes for the antenna connectors have a diameter of 7.0 mm. Half of each of these three holes is in the base and the other half is in the lid. Each of the four infrared LEDs, which lie flat, has its own hole with a diameter of 6.0 mm.
- **Antenna connectors:** these connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. According to the drawing of the manufacturer (Kinghelm KH-SMA-KWE17-G) the thread protrudes 9.1 mm beyond the outer side of the wall; the toothed washer (9.5 mm) and the nut (8 mm across flats) take 2.8 mm of it. In the model, the connector, the toothed washer and the nut touch neither the base nor the lid. The mounting with washer and nut has the status design.
- **RJ45 socket J12:** in the right wall. Its front face lies 2.94 mm behind the outer side of the wall. The opening (16.6 mm wide, up to 14.3 mm above the board) leaves the whole front face with both LEDs visible. The latch of the plug points downward. Below the latch the wall of the base is lowered to 4 mm below the top side of the board over a width of 8 mm, so that a fingertip reaches the latch.
- **Pin header J4:** it lies 1.78 mm from the edge of the board. The wall has no opening for it, and this revision has no plug. Instead, the lid has a shaft above J4, and the cable leaves the enclosure through the lid. The shaft leaves 2 mm of space on the left side and 1.75 mm at the lower end of the pin header. Its right side is the wall of the enclosure (1.1 mm from the pin header), and its upper side is the RJ45 socket (0.54 mm from the shield springs of the socket). The pin header is 13.2 mm long according to its datasheet.
- **Markings (engraved, 0.6 mm deep):** below the XLR connectors the front shows `DMX OUT` / `ISO` (J10) and `DMX IN` / `ISO` (J9). ISO means that the DMX ports are electrically isolated from the rest of the board. The isolation interrupts ground loops; it is not an isolation for mains voltage.
- **Slide switch SW3:** the board shows the positions `&lt;TERM ON` and `THRU>`, the lid `&lt;TERM ON | OFF>` below the shaft: TERM ON connects the termination of 120 Ω to DMX IN, THRU (OFF on the lid) leaves DMX IN without termination. The direction was taken from the drawing of the switch and is not yet confirmed on a part. The lid has a shaft above the switch.
- **Push button SW2 (BOOT):** it is pressed with a second button extension through its own hole in the lid.
- **Shafts:** a printed wall with a thickness of 1.6 mm around each of the two openings of the lid, one above the slide switch SW3 and one above pin header J4. Each shaft reaches from the top of the lid down to 1.2 mm to 1.5 mm above the board. Next to the slide switch the wall ends 0.4 mm above the chip U16, and at the shaft above J4 it ends 1.9 mm above the board. The opening and the shaft leave about 2 mm of space for a small screwdriver, a pen or pliers on each side, unless the wall of the enclosure or a tall connector forms that side.
- **PoE module U9:** maximum height 13.9 mm according to the datasheet. Its top lies 15.1 mm below the inner side of the lid.
- **Ventilation slots of the right wall:** three slots between the screw post in the lower right corner and the shaft above J4, and seven slots between the RJ45 socket and the top wall. All slots of this enclosure together have an open area of about 890 mm².

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_boden_platine_V3.1.3-Pro.stl` | Design |
| `irrf_deckel_platine_V3.1.3-Pro.stl` | Design |
| `irrf_stoessel.stl` | Design |

No file in this folder is verified by a print.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The stop plates and the ribs were confirmed on a board V1.1.0. That check was made on V1.1.0 and not on a board of this revision. According to the manufacturing data, the position and the footprint of the XLR connectors on this revision are the same as on V1.1.0. The front panels were also checked against the 3D models of the manufacturer (connectors, inserted plugs, pressed release lever, screws, screwdriver, finger on the lever): no body touches the enclosure.
- **XLR front panels:** the front wall is the front panel of both XLR connectors, as in the rear mounting of the manufacturer (Neutrik): in front of the flange the wall is 2.0 mm thick, with a gap of 0.2 mm to the flange. The slot in the panel around the front of each connector has a diameter of 22.6 mm (Neutrik panel cutout: at least 22 mm); it is open downwards, because the lid is put on from above. The axis of the connectors is 12.5 mm above the board. DMX OUT (J10, NC3FAH1): the flange lies 4.885 mm behind the edge of the board. A block from the lid fills the space between the wall and the panel, and in front of the panel the wall has a pocket of 24 mm for the plug, 5.5 mm deep. One screw goes into the upper left ear. The lower right ear lies 2.6 mm above the board below the front of the connector; a panel there would have to pass through the front of the connector when the lid is put on from above, so this ear stays free. DMX IN (J9, NC3MAAH): the flange lies at the edge of the board. The wall has a pad of 0.4 mm on the inside and a pocket of 0.6 mm on the outside. Two screws: the upper left one through the lid, the lower right one through the wall of the base, which carries the lower part of the pad. Screws: Neutrik A-SCREW-1-8 (PLASTITE 2.9 × 8 mm, the mounting screw that Neutrik names for these connectors) from the front through holes of 3.2 mm into the ears, where they cut their thread; a common alternative is a tapping screw DIN 7981 ST2.9 × 9.5 with pan head. The screws are only tightened until the head rests on the panel. Tightened further, they would pull the flange across the gap of 0.2 mm against the panel and load the solder joints of the connector.
- **Release lever of DMX OUT:** the lever lies free at the front, in the pocket in front of the panel, 1.1 mm behind the outer face of the wall. It does not protrude from the enclosure. Above the lever the pocket and the top of the lid are open from 6.2 mm left to 9 mm right of the axis of the connector, so that a finger reaches the lever from the front and from above. A gap of 11 mm in the panel leaves room for the arm of the lever.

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
5. The XLR connectors are screwed to the front wall from the front: one screw A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) into the upper left ear of DMX OUT (J10), two screws into the upper left and the lower right ear of DMX IN (J9). The screws are only tightened until the head rests on the panel.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

To open the enclosure, the three XLR screws are removed first, then the screws M3 × 16 from below.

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

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German. The source file also contains the parts for the other board revisions of the IR-RF-Controller. They are not needed for this revision.

The variable `teil` at the top of the file selects the part. The variable `fassung` keeps its default value `"V2.5"` for this revision, because the left wall of the base is the same as for the board V2.5.0.

| Value of `teil` | Part | File |
|---|---|---|
| `"boden_v3"` | base | `irrf_boden_platine_V3.1.3-Pro.stl` |
| `"deckel_v3"` | lid | `irrf_deckel_platine_V3.1.3-Pro.stl` |
| `"stoessel"` | button extension (two pieces) | `irrf_stoessel.stl` |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o irrf_boden_platine_V3.1.3-Pro.stl -D "teil=\"boden_v3\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V3.1.3-Pro.stl -D "teil=\"deckel_v3\"" irrf_gehaeuse.scad
openscad -o irrf_stoessel.stl -D "teil=\"stoessel\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board. The axis of the antenna connectors was measured on a board V1.1.0.
- On the right side the shaft above J4 leaves only 1.1 mm between the pin header and the wall of the enclosure, and at the upper end 0.54 mm up to the shield springs of the RJ45 socket. Plugs on J4 are gripped on the left side and at the lower end (1.75 mm).
- Whether a fingertip reaches the latch of an RJ45 plug through the lowered wall of the base has not been tested.
- The RJ45 socket has no support rib from the lid. The wall above its front ends 0.3 mm above the shield springs.
- The heat in the enclosure is only estimated: about 2.4 W at typical load with PoE, of which about 1.2 W come from the PoE module, its rectifier and base load, the LAN controller W5500 and the voltage regulator. No temperature was measured.
- One wall tab of the base is located directly below the antenna connectors.
- The screws M3 × 16 cut their own thread in the screw posts of the lid, the XLR screws in the ears of the connectors.
- The XLR front panels with the screws are not verified by a print. Neutrik gives no panel thickness for these connectors; the 2.0 mm are derived from the travel of the release lever and the length of the screw.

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

The page [`enclosure/`](../../../enclosure/README.md) of the board family lists the enclosures of all revisions of the IR-RF-Controller with a link to the folder of each revision.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den IR-RF-Controller Pro V3.1.3

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [IR-RF-Controller Pro V3.1.3](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Drei weitere Schrauben Neutrik A-SCREW-1-8 halten die beiden XLR-Anschlüsse an der Frontwand. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind in ihrem jetzigen Stand nicht durch einen Druck geprüft.

**Änderung vom 2026-12-18:** Die XLR-Anschlüsse sind jetzt an die Frontwand geschraubt, die ihre Frontplatte ist. Die Öffnungen der XLR-Anschlüsse wurden auf die Achsen der Maßzeichnungen verschoben (0,25 mm und 0,18 mm seitlich, 0,5 mm nach oben).

<p>
  <img src="IR-RF-Controller-Pro_V3.1.3_enclosure_assembled.png" alt="Platine im Gehäuse, IR-RF-Controller Pro V3.1.3, Deckel halb durchsichtig" width="49%">
  <img src="IR-RF-Controller-Pro_V3.1.3_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, IR-RF-Controller Pro V3.1.3, von der Seite mit den XLR-Buchsen" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Seite mit den XLR-Buchsen (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="IR-RF-Controller-Pro_V3.1.3_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für IR-RF-Controller Pro V3.1.3" width="640">

*Explosionsansicht: Deckel, Boden und Kleinteile, gerendert aus den Druckdateien dieses Ordners. Die Platine ist nicht dargestellt; die Kleinteile liegen neben dem Gehäuse.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `irrf_boden_platine_V3.1.3-Pro.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. Seine Frontwand trägt den unteren Teil der Frontplatte von DMX IN. |
| `irrf_deckel_platine_V3.1.3-Pro.stl` | 1 | Deckel mit den Schraubdomen, den XLR-Frontplatten, den Stützrippen und den Öffnungen. |
| `irrf_stoessel.stl` | 2 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel. Je ein Teil für jeden der beiden Taster der Platine (der zweite ist SW2, BOOT). |

Die Dateinamen sind deutsch: `boden` bedeutet Boden, `deckel` Deckel und `stoessel` Tasterverlängerung. `platine_V3.1.3-Pro` nennt die Fassung der Platine, für die die Dateien erstellt wurden.

## Eigenschaften dieser Fassung der Platine

- **Linke, obere und untere Wand:** Die Öffnung für die USB-C-Buchse ist nur so groß wie das Metallgehäuse der Buchse. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,6 mm. Die beiden Löcher für die Antennenanschlüsse haben einen Durchmesser von 7,0 mm. Jedes dieser drei Löcher liegt zur Hälfte im Boden und zur Hälfte im Deckel. Jede der vier Infrarot-LEDs, die liegend eingebaut sind, hat ein eigenes Loch mit einem Durchmesser von 6,0 mm.
- **Antennenanschlüsse:** Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Laut Zeichnung des Herstellers (Kinghelm KH-SMA-KWE17-G) ragt das Gewinde 9,1 mm über die Außenseite der Wand hinaus; Zahnscheibe (9,5 mm) und Mutter (8 mm Schlüsselweite) belegen davon 2,8 mm. Im Modell berühren Anschluss, Zahnscheibe und Mutter weder den Boden noch den Deckel. Die Befestigung mit Zahnscheibe und Mutter hat den Status Entwurf.
- **RJ45-Buchse J12:** in der rechten Wand. Ihre Vorderseite liegt 2,94 mm hinter der Außenseite der Wand. Die Öffnung (16,6 mm breit, bis 14,3 mm über der Platine) lässt die ganze Vorderseite mit beiden LEDs frei. Die Rastnase des Steckers zeigt nach unten. Unter der Rastnase ist die Mauer des Bodens auf 8 mm Breite bis 4 mm unter die Oberseite der Platine abgesenkt, damit eine Fingerkuppe die Rastnase erreicht.
- **Stiftleiste J4:** Sie liegt 1,78 mm vom Rand der Platine. Die Wand hat dafür keine Öffnung, und diese Fassung hat keinen Blindstopfen. Stattdessen hat der Deckel über J4 einen Schacht, und das Kabel verlässt das Gehäuse durch den Deckel. Der Schacht lässt links 2 mm und am unteren Ende der Stiftleiste 1,75 mm Platz. Seine rechte Seite ist die Wand des Gehäuses (1,1 mm von der Stiftleiste), seine obere Seite die RJ45-Buchse (0,54 mm bis zu den Schirmfedern der Buchse). Die Stiftleiste ist laut Datenblatt 13,2 mm lang.
- **Beschriftung (vertieft, 0,6 mm):** unter den XLR-Anschlüssen steht auf der Vorderseite `DMX OUT` / `ISO` (J10) und `DMX IN` / `ISO` (J9). ISO bedeutet, dass die DMX-Anschlüsse galvanisch vom Rest der Platine getrennt sind. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung.
- **Schiebeschalter SW3:** Die Platine zeigt die Stellungen `&lt;TERM ON` und `THRU>`, der Deckel unter dem Schacht `&lt;TERM ON | OFF>`: TERM ON schaltet den Abschluss von 120 Ω an DMX IN ein, THRU (auf dem Deckel OFF) lässt DMX IN ohne Abschluss. Die Richtung stammt aus der Zeichnung des Schalters und ist noch nicht an einem Bauteil bestätigt. Der Deckel hat über dem Schalter einen Schacht.
- **Taster SW2 (BOOT):** Er wird mit einer zweiten Tasterverlängerung durch ein eigenes Loch im Deckel gedrückt.
- **Schächte:** eine gedruckte, 1,6 mm dicke Wand um jede der beiden Öffnungen des Deckels, eine über dem Schiebeschalter SW3 und eine über der Stiftleiste J4. Jeder Schacht reicht von der Deckelfläche bis 1,2 mm bis 1,5 mm über die Platine. Neben dem Schiebeschalter endet die Wand 0,4 mm über dem Chip U16, am Schacht über J4 endet sie 1,9 mm über der Platine. Öffnung und Schacht lassen auf jeder Seite etwa 2 mm Platz für einen kleinen Schraubendreher, einen Stift oder eine Zange, außer wenn die Wand des Gehäuses oder ein hoher Anschluss diese Seite bildet.
- **PoE-Modul U9:** laut Datenblatt höchstens 13,9 mm hoch. Seine Oberseite liegt 15,1 mm unter der Innenseite des Deckels.
- **Lüftungsschlitze der rechten Wand:** drei Schlitze zwischen dem Schraubendom in der unteren rechten Ecke und dem Schacht über J4 sowie sieben Schlitze zwischen der RJ45-Buchse und der oberen Wand. Alle Schlitze dieses Gehäuses zusammen haben eine offene Fläche von etwa 890 mm².

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_boden_platine_V3.1.3-Pro.stl` | Entwurf |
| `irrf_deckel_platine_V3.1.3-Pro.stl` | Entwurf |
| `irrf_stoessel.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Anschlagplatten und Rippen wurden an einer Platine V1.1.0 bestätigt. Diese Prüfung wurde an der V1.1.0 und nicht an einer Platine dieser Fassung gemacht. Laut Fertigungsdaten sind Lage und Bauform der XLR-Anschlüsse bei dieser Fassung dieselben wie bei der V1.1.0. Die Frontplatten wurden zusätzlich gegen die 3D-Modelle des Herstellers geprüft (Anschlüsse, gesteckte Stecker, gedrückter Entriegelungshebel, Schrauben, Schraubendreher, Finger auf dem Hebel): kein Körper berührt das Gehäuse.
- **XLR-Frontplatten:** Die Frontwand ist die Frontplatte beider XLR-Anschlüsse, wie beim Einbau von hinten nach Hersteller (Neutrik): vor dem Flansch ist die Wand 2,0 mm dick, mit 0,2 mm Spalt zum Flansch. Der Schlitz in der Frontplatte um die Front jedes Anschlusses hat 22,6 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm); er ist nach unten offen, weil der Deckel von oben aufgesetzt wird. Die Achse der Anschlüsse liegt 12,5 mm über der Platine. DMX OUT (J10, NC3FAH1): Der Flansch liegt 4,885 mm hinter der Platinenkante. Ein Block vom Deckel füllt den Raum zwischen Wand und Frontplatte, vor der Frontplatte hat die Wand eine Tasche von 24 mm für den Stecker, 5,5 mm tief. Eine Schraube geht in das linke obere Ohr. Das rechte untere Ohr liegt 2,6 mm über der Platine unter der Front des Anschlusses; eine Frontplatte dort müsste beim Aufsetzen des Deckels von oben durch die Front des Anschlusses, dieses Ohr bleibt deshalb frei. DMX IN (J9, NC3MAAH): Der Flansch liegt an der Platinenkante. Die Wand hat innen ein Polster von 0,4 mm und außen eine Tasche von 0,6 mm. Zwei Schrauben: die linke obere durch den Deckel, die rechte untere durch die Wand des Bodens, die den unteren Teil des Polsters trägt. Schrauben: Neutrik A-SCREW-1-8 (PLASTITE 2,9 × 8 mm, die Befestigungsschraube, die Neutrik für diese Anschlüsse nennt) von vorn durch Löcher von 3,2 mm in die Ohren, wo sie ihr Gewinde schneiden; eine übliche Alternative ist eine Blechschraube DIN 7981 ST2,9 × 9,5 mit Linsenkopf. Die Schrauben werden nur angelegt, bis der Kopf auf der Frontplatte aufliegt, nicht festgezogen. Weiter angezogen, zögen sie den Flansch über den Spalt von 0,2 mm an die Frontplatte und belasteten die Lötstellen des Anschlusses.
- **Entriegelungshebel von DMX OUT:** Der Hebel liegt vorn frei in der Tasche vor der Frontplatte, 1,1 mm hinter der Außenfläche der Wand. Er steht nicht über das Gehäuse hinaus. Über dem Hebel sind Tasche und Deckel von 6,2 mm links bis 9 mm rechts der Achse des Anschlusses offen, damit ein Finger den Hebel von vorn und von oben erreicht. Ein Spalt von 11 mm in der Frontplatte lässt dem Arm des Hebels Platz.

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
5. Die XLR-Anschlüsse werden von vorn an die Frontwand geschraubt: eine Schraube A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) in das linke obere Ohr von DMX OUT (J10), zwei Schrauben in das linke obere und das rechte untere Ohr von DMX IN (J9). Die Schrauben werden nur angelegt, bis der Kopf auf der Frontplatte aufliegt, nicht festgezogen.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Zum Öffnen werden zuerst die drei XLR-Schrauben gelöst, dann die Schrauben M3 × 16 von unten.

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

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch. Die Quelldatei enthält auch die Teile für die anderen Fassungen des IR-RF-Controllers. Sie werden für diese Fassung nicht gebraucht.

Die Variable `teil` am Anfang der Datei wählt das Teil. Die Variable `fassung` behält für diese Fassung ihren Vorgabewert `"V2.5"`, weil die linke Wand des Bodens dieselbe ist wie für die Platine V2.5.0.

| Wert von `teil` | Teil | Datei |
|---|---|---|
| `"boden_v3"` | Boden | `irrf_boden_platine_V3.1.3-Pro.stl` |
| `"deckel_v3"` | Deckel | `irrf_deckel_platine_V3.1.3-Pro.stl` |
| `"stoessel"` | Tasterverlängerung (zwei Stück) | `irrf_stoessel.stl` |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o irrf_boden_platine_V3.1.3-Pro.stl -D "teil=\"boden_v3\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V3.1.3-Pro.stl -D "teil=\"deckel_v3\"" irrf_gehaeuse.scad
openscad -o irrf_stoessel.stl -D "teil=\"stoessel\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen. Die Achse der Antennenanschlüsse wurde an einer Platine V1.1.0 gemessen.
- Auf der rechten Seite lässt der Schacht über J4 zwischen Stiftleiste und Gehäusewand nur 1,1 mm, am oberen Ende 0,54 mm bis zu den Schirmfedern der RJ45-Buchse. Stecker auf J4 werden links und am unteren Ende (1,75 mm) gegriffen.
- Ob eine Fingerkuppe die Rastnase eines RJ45-Steckers durch die abgesenkte Mauer des Bodens erreicht, ist nicht erprobt.
- Die RJ45-Buchse hat keine Stützrippe vom Deckel. Die Wand über ihrer Vorderseite endet 0,3 mm über den Schirmfedern.
- Die Wärme im Gehäuse ist nur abgeschätzt: etwa 2,4 W bei üblicher Last mit PoE, davon etwa 1,2 W aus dem PoE-Modul mit Gleichrichter und Grundlast, dem LAN-Controller W5500 und dem Spannungsregler. Eine Temperatur wurde nicht gemessen.
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben M3 × 16 schneiden ihr Gewinde selbst in die Schraubdome des Deckels, die XLR-Schrauben in die Ohren der Anschlüsse.
- Die XLR-Frontplatten mit den Schrauben sind nicht durch einen Druck geprüft. Neutrik nennt für diese Anschlüsse keine Frontplattenstärke; die 2,0 mm sind aus dem Weg des Entriegelungshebels und der Länge der Schraube abgeleitet.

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

Die Seite [`enclosure/`](../../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des IR-RF-Controllers mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
