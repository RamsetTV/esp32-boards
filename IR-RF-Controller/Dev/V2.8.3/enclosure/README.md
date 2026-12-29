# Enclosure for the IR-RF-Controller Dev V2.8.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [IR-RF-Controller Dev V2.8.3](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. Three further screws Neutrik A-SCREW-1-8 fasten the two XLR connectors to the front wall. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print in their current state.

**Revision V2.8.3:** the enclosure is the one of [V2.8.2](../../V2.8.2/enclosure/README.md), that is the enclosure of [V2.8.0](../../V2.8.0/enclosure/README.md) with additional engraved markings (see below); all other dimensions are unchanged. The changes of V2.8.1 and V2.8.2 concern only parts that lie inside the enclosure and do not move any connector, LED, switch or the push button.

**Change of 2026-12-18:** the XLR connectors are now screwed to the front wall, which is their front panel. The openings of the XLR connectors were moved to the axes of the dimension drawings (0.25 mm and 0.18 mm sideways, 0.5 mm upwards).

<p>
  <img src="IR-RF-Controller-Dev_V2.8.3_enclosure_assembled.png" alt="Board in the enclosure of the IR-RF-Controller Dev V2.8.3, lid semi-transparent" width="49%">
  <img src="IR-RF-Controller-Dev_V2.8.3_enclosure_assembled_closed.png" alt="Closed enclosure of the IR-RF-Controller Dev V2.8.3, seen from the side with the XLR sockets" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the XLR sockets (right). The plug-in ESP32 module is not shown. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="IR-RF-Controller-Dev_V2.8.3_enclosure_3d.png" alt="Exploded view of the enclosure parts for the IR-RF-Controller Dev V2.8.3" width="640">

*Exploded view: lid, base and small parts, rendered from the print files of this folder. The board is not shown; the small parts lie next to the enclosure.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `irrf_base_v25.stl` | 1 | Base. The board lies on its four spacers. Its front wall carries the lower part of the panel of DMX IN. |
| `irrf_lid.stl` | 1 | Lid with the screw posts, the XLR front panels, the support ribs and the openings. |
| `irrf_plunger.stl` | 1 | Button extension. A pin through a hole in the lid that presses the push button of the board. |
| `irrf_plug.stl` | 1 (optional) | Plug. Closes the opening for pin header J4 in the wall when J4 is not used. |

The base `irrf_base_v25.stl` is the base of the enclosure for the board V2.5.0 (`_v25`). The lid is the lid for V2.6.0 (value `"lid_v26"`). The connectors, the LEDs, the switch and the push button of V2.8.3 are at the same positions as on V2.6.0 to V2.8.2.

## Properties of this board revision

- **Openings:** the openings match the connectors of this revision. The opening for the USB-C port is only as large as the metal shell of the socket. The hole for the 3.5 mm socket has a diameter of 5.6 mm. The two holes for the antenna connectors have a diameter of 7.0 mm. One half of each of these three holes is in the base and the other half is in the lid. Each of the four infrared LEDs, which lie flat on this revision, has its own hole with a diameter of 6.0 mm.
- **Antenna connectors:** these connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. According to the drawing of the manufacturer (Kinghelm KH-SMA-KWE17-G) the thread protrudes 9.1 mm beyond the outer side of the wall; the toothed washer (9.5 mm) and the nut (8 mm across flats) take 2.8 mm of it. In the model, the connector, the toothed washer and the nut touch neither the base nor the lid. The mounting with washer and nut has the status design.
- **Base:** the connectors, the LEDs and the push button are at the same positions as on the board V2.5.0, so that the base `irrf_base_v25.stl` is used.
- **Shafts:** The lid has two shafts, one above the slide switch SW2 (slider to the left: TERM ON, slider to the right: OFF / THRU; the direction was taken from the datasheet drawing and not measured, check it with a multimeter before the first use) and one above the jumper JP1. Each shaft is a printed wall with a thickness of 1.6 mm that reaches from the top of the lid down to 1.5 mm (SW2) or 1.2 mm (JP1) above the board. The SW2 shaft leaves 2 mm of space on each side of the switch body. Above the chip U8 its wall ends 0.4 mm above the chip. The JP1 shaft leaves 2 mm on the left side and at the upper end of the pin header. Its right side is the wall of the enclosure (3.2 mm from the pin header). At the lower end 0.7 mm remain; the jumper is gripped from the left and the right. The lower wall of the JP1 shaft is 1.2 mm thick and lies 0.62 mm from the end of pin header J4 (0.47 mm at the largest length of J4 according to its datasheet). The jumper cannot fall into the enclosure. The ventilation slots of the right wall start above the JP1 shaft.
- **Markings (engraved, 0.6 mm deep):** below the XLR connectors the front shows `DMX OUT` / `ISO` and `DMX IN` / `ISO`. ISO means that the DMX ports are electrically isolated from the rest of the board. The isolation interrupts ground loops; it is not an isolation for mains voltage. The lid shows `&lt;TERM ON | OFF>` below the shaft of the slide switch SW2.
- **Pin header J4:** the wall has an opening for a cable to pin header J4. The plug closes the opening when J4 is not used.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_base_v25.stl` | Design |
| `irrf_lid.stl` | Design |
| `irrf_plunger.stl` | Design |
| `irrf_plug.stl` | Design. A test print of an earlier state in PLA was not used. |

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
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The button extension is printed standing upright.
- The shafts stand on the inner side of the lid top. They are printed together with the lid.
- The base, the lid and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid. Its collar prevents it from falling out.
3. If the plug is used, it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The XLR connectors are screwed to the front wall from the front: one screw A-SCREW-1-8 (or DIN 7981 ST2.9 × 9.5) into the upper left ear of DMX OUT (J10), two screws into the upper left and the lower right ear of DMX IN (J9). The screws are only tightened until the head rests on the panel.
7. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

To open the enclosure, the three XLR screws are removed first, then the screws M3 × 16 from below.

## Operation with the lid mounted

- The push button is pressed with the button extension.
- The lid has three holes for a screwdriver above the screws of the relay terminal.
- The lid has holes above the LEDs PWR, S1 and S2.
- One wall has an opening for a cable to pin header J4.
- The slide switch SW2 is set through its shaft with a small screwdriver or a pen. The jumper JP1 is reached through its shaft with pliers or tweezers.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments, the names of the modules and variables and the values of the variables are in English. The print files of this folder were generated again from these source files with the English values. The source file also contains the parts for the other board revisions of the IR-RF-Controller. They are not needed for this revision.

The variable `part` at the top of the file selects the part. The variable `revision` keeps its default value `"V2.5"` for this revision, because the left wall of the base is the same as for the board V2.5.0.

| Value of `part` | Part | File |
|---|---|---|
| `"base_v21"` | base | `irrf_base_v25.stl` |
| `"lid_v26"` | lid | `irrf_lid.stl` |
| `"plunger"` | button extension | `irrf_plunger.stl` |
| `"plug"` | plug | `irrf_plug.stl` |

The default `"all"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o irrf_base_v25.stl -D "part=\"base_v21\"" irrf_gehaeuse.scad
openscad -o irrf_lid.stl -D "part=\"lid_v26\"" irrf_gehaeuse.scad
openscad -o irrf_plunger.stl -D "part=\"plunger\"" irrf_gehaeuse.scad
openscad -o irrf_plug.stl -D "part=\"plug\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`"light_pipe"`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board. The axis of the antenna connectors was measured on a board V1.1.0.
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

# Gehäuse für den IR-RF-Controller Dev V2.8.3

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [IR-RF-Controller Dev V2.8.3](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Drei weitere Schrauben Neutrik A-SCREW-1-8 halten die beiden XLR-Anschlüsse an der Frontwand. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind in ihrem jetzigen Stand nicht durch einen Druck geprüft.

**Fassung V2.8.3:** Das Gehäuse ist das der [V2.8.2](../../V2.8.2/enclosure/README.md#deutsch), also das Gehäuse der [V2.8.0](../../V2.8.0/enclosure/README.md#deutsch) mit zusätzlicher vertiefter Beschriftung (siehe unten); alle übrigen Maße sind unverändert. Die Änderungen der V2.8.1 und der V2.8.2 betreffen nur Teile im Inneren des Gehäuses und verschieben keinen Anschluss, keine LED, keinen Schalter und nicht den Taster.

**Änderung vom 2026-12-18:** Die XLR-Anschlüsse sind jetzt an die Frontwand geschraubt, die ihre Frontplatte ist. Die Öffnungen der XLR-Anschlüsse wurden auf die Achsen der Maßzeichnungen verschoben (0,25 mm und 0,18 mm seitlich, 0,5 mm nach oben).

<p>
  <img src="IR-RF-Controller-Dev_V2.8.3_enclosure_assembled.png" alt="Platine im Gehäuse, IR-RF-Controller Dev V2.8.3, Deckel halb durchsichtig" width="49%">
  <img src="IR-RF-Controller-Dev_V2.8.3_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, IR-RF-Controller Dev V2.8.3, von der Seite mit den XLR-Buchsen" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Seite mit den XLR-Buchsen (rechts). Das steckbare ESP32-Modul ist nicht dargestellt. Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="IR-RF-Controller-Dev_V2.8.3_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für IR-RF-Controller Dev V2.8.3" width="640">

*Explosionsansicht: Deckel, Boden und Kleinteile, gerendert aus den Druckdateien dieses Ordners. Die Platine ist nicht dargestellt; die Kleinteile liegen neben dem Gehäuse.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `irrf_base_v25.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. Seine Frontwand trägt den unteren Teil der Frontplatte von DMX IN. |
| `irrf_lid.stl` | 1 | Deckel mit den Schraubdomen, den XLR-Frontplatten, den Stützrippen und den Öffnungen. |
| `irrf_plunger.stl` | 1 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel, der den Taster der Platine drückt. |
| `irrf_plug.stl` | 1 (wahlweise) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. |

Der Boden `irrf_base_v25.stl` ist der Boden des Gehäuses für die Platine V2.5.0 (`_v25`). Der Deckel ist der Deckel für V2.6.0 (Wert `"lid_v26"`). Die Anschlüsse, die LEDs, der Schalter und der Taster der V2.8.3 liegen an denselben Stellen wie auf der V2.6.0 bis V2.8.2.

## Eigenschaften dieser Fassung der Platine

- **Öffnungen:** Die Öffnungen entsprechen den Anschlüssen dieser Fassung. Die Öffnung für die USB-C-Buchse ist nur so groß wie das Metallgehäuse der Buchse. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,6 mm. Die beiden Löcher für die Antennenanschlüsse haben einen Durchmesser von 7,0 mm. Jedes dieser drei Löcher liegt zur Hälfte im Boden und zur Hälfte im Deckel. Jede der vier Infrarot-LEDs, die bei dieser Fassung liegend eingebaut sind, hat ein eigenes Loch mit einem Durchmesser von 6,0 mm.
- **Antennenanschlüsse:** Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Laut Zeichnung des Herstellers (Kinghelm KH-SMA-KWE17-G) ragt das Gewinde 9,1 mm über die Außenseite der Wand hinaus; Zahnscheibe (9,5 mm) und Mutter (8 mm Schlüsselweite) belegen davon 2,8 mm. Im Modell berühren Anschluss, Zahnscheibe und Mutter weder den Boden noch den Deckel. Die Befestigung mit Zahnscheibe und Mutter hat den Status Entwurf.
- **Boden:** Die Anschlüsse, die LEDs und der Taster liegen an denselben Stellen wie auf der Platine V2.5.0, deshalb wird der Boden `irrf_base_v25.stl` verwendet.
- **Schächte:** Der Deckel hat zwei Schächte, einen über dem Schiebeschalter SW2 (Schieber links: TERM ON, Schieber rechts: OFF / THRU; die Richtung stammt aus der Datenblattzeichnung und ist nicht gemessen, vor der ersten Benutzung mit einem Multimeter prüfen) und einen über der Steckbrücke JP1. Jeder Schacht ist eine gedruckte, 1,6 mm dicke Wand, die von der Deckelfläche bis 1,5 mm (SW2) bzw. 1,2 mm (JP1) über die Platine reicht. Der SW2-Schacht lässt auf jeder Seite des Schalterkörpers 2 mm Platz. Über dem Chip U8 endet seine Wand 0,4 mm über dem Chip. Der JP1-Schacht lässt links und am oberen Ende der Stiftleiste 2 mm Platz. Seine rechte Seite ist die Wand des Gehäuses (3,2 mm von der Stiftleiste). Am unteren Ende bleiben 0,7 mm; die Steckbrücke wird von links und rechts gegriffen. Die untere Wand des JP1-Schachts ist 1,2 mm dick und liegt 0,62 mm vom Ende der Stiftleiste J4 entfernt (0,47 mm bei der größten Länge von J4 laut Datenblatt). Die Steckbrücke kann nicht ins Gehäuse fallen. Die Lüftungsschlitze der rechten Wand beginnen oberhalb des JP1-Schachts.
- **Beschriftung (vertieft, 0,6 mm):** Unter den XLR-Anschlüssen steht auf der Vorderseite `DMX OUT` / `ISO` und `DMX IN` / `ISO`. ISO bedeutet, dass die DMX-Anschlüsse galvanisch vom Rest der Platine getrennt sind. Die Trennung unterbricht Masseschleifen; sie ist keine Trennung für Netzspannung. Auf dem Deckel steht unter dem Schacht des Schiebeschalters SW2 `&lt;TERM ON | OFF>`.
- **Stiftleiste J4:** Die Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4. Der Blindstopfen verschließt die Öffnung, wenn J4 nicht benutzt wird.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_base_v25.stl` | Entwurf |
| `irrf_lid.stl` | Entwurf |
| `irrf_plunger.stl` | Entwurf |
| `irrf_plug.stl` | Entwurf. Ein Testdruck eines früheren Stands in PLA wurde nicht verwendet. |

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
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Die Tasterverlängerung wird stehend gedruckt.
- Die Schächte stehen auf der Innenseite der Deckelfläche. Sie werden zusammen mit dem Deckel gedruckt.
- Der Boden, der Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel gesteckt. Ihr Kragen verhindert, dass sie herausfällt.
3. Wenn der Blindstopfen verwendet wird, wird er von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Die XLR-Anschlüsse werden von vorn an die Frontwand geschraubt: eine Schraube A-SCREW-1-8 (oder DIN 7981 ST2,9 × 9,5) in das linke obere Ohr von DMX OUT (J10), zwei Schrauben in das linke obere und das rechte untere Ohr von DMX IN (J9). Die Schrauben werden nur angelegt, bis der Kopf auf der Frontplatte aufliegt, nicht festgezogen.
7. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Zum Öffnen werden zuerst die drei XLR-Schrauben gelöst, dann die Schrauben M3 × 16 von unten.

## Bedienung bei montiertem Deckel

- Der Taster wird mit der Tasterverlängerung gedrückt.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Relaisklemme.
- Der Deckel hat Löcher über den LEDs PWR, S1 und S2.
- Eine Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4.
- Der Schiebeschalter SW2 wird durch seinen Schacht mit einem kleinen Schraubendreher oder einem Stift umgestellt. Die Steckbrücke JP1 wird durch ihren Schacht mit einer Zange oder einer Pinzette erreicht.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Druckdateien dieses Ordners wurden mit den englischen Werten neu aus diesen Quelldateien erzeugt. Die Quelldatei enthält auch die Teile für die anderen Fassungen des IR-RF-Controllers. Sie werden für diese Fassung nicht gebraucht.

Die Variable `part` am Anfang der Datei wählt das Teil. Die Variable `revision` behält für diese Fassung ihren Vorgabewert `"V2.5"`, weil die linke Wand des Bodens dieselbe ist wie für die Platine V2.5.0.

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base_v21"` | Boden | `irrf_base_v25.stl` |
| `"lid_v26"` | Deckel | `irrf_lid.stl` |
| `"plunger"` | Tasterverlängerung | `irrf_plunger.stl` |
| `"plug"` | Blindstopfen | `irrf_plug.stl` |

Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o irrf_base_v25.stl -D "part=\"base_v21\"" irrf_gehaeuse.scad
openscad -o irrf_lid.stl -D "part=\"lid_v26\"" irrf_gehaeuse.scad
openscad -o irrf_plunger.stl -D "part=\"plunger\"" irrf_gehaeuse.scad
openscad -o irrf_plug.stl -D "part=\"plug\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`"light_pipe"`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen. Die Achse der Antennenanschlüsse wurde an einer Platine V1.1.0 gemessen.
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
