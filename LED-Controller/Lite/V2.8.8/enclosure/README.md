# Enclosure for the LED-Controller Lite V2.8.8

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**The files of this folder fit the board revisions V2.8.1 to V2.8.8.** Outline, mounting holes and connectors are the same on all these revisions. The base and the lids of this folder belong together: they do not fit the base or the lids of the enclosure in the folders of the other revisions. The text below describes the enclosure with the name V2.8.1.

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Lite V2.8.8](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print.

<p>
  <img src="LED-Controller-Lite_V2.8.8_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Lite V2.8.8, lid semi-transparent" width="49%">
  <img src="LED-Controller-Lite_V2.8.8_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Lite V2.8.8, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `lite_base.stl` | 1 | Base. The board lies on its four spacers. |
| `lite_lid_flat.stl` | 1 (alternative to the other lid) | Flat lid. The inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots. |
| `lite_lid_fan.stl` | 1 (alternative to the other lid) | Lid for a fan. 10 mm higher than the flat lid, with a frame for a fan of 40 × 40 × 10 mm on its inner side. The fan is fastened with four screws through the lid and blows air into the enclosure. |
| `lite_plug.stl` | 1 (alternative to the other plug) | Plug. Closes the opening for pin header J11 in the right wall when J11 is not used. |
| `lite_plug_cable.stl` | 1 (alternative to the other plug) | Plug with a notch of 5 × 5 mm for the sensor cable of pin header J11. The notch is open downwards. |

**The enclosures for V2.7.0 and V2.8.0 do not fit V2.8.1, and this enclosure does not fit V2.7.0 and V2.8.0.** One mounting hole of the board has moved: the hole at the top right of the microphone module lies at x = 64.567 mm, y = 81.636 mm on V2.8.1 instead of x = 62.48 mm, y = 90.17 mm on V2.7.0 and V2.8.0. The screw post of the lid and the spacer of the base have moved with it. The outline and the positions of all connectors, switches, push buttons and fuse holders of V2.8.1 are the same as on V2.8.0. The parts that are new or moved on V2.8.1 are flat surface-mounted parts.

## Properties of this board revision

- **Board outline and mounting holes:** the same as on the LED-Controller Lite Dev, with one exception: the corner at the top right of the board has a radius of 1.016 mm instead of 3.048 mm, so that the ESP32-S3 module does not overhang the corner. The inner side of the wall has the radius 1.616 mm at this corner, and the outer side has 3.816 mm; the other three corners are unchanged. The air between the module and the inner side of the wall at this corner is 0.725 mm at nominal dimensions and 0.525 mm with the largest tolerance of the module (+0.2 mm). The positions of the input connectors, the output terminals, the fuses F1 and F3 to F6, the slide switch, the push button, the infrared receiver, the fan header, the microphone headers and pin header J11 are also the same. The holes above the LEDs are placed at the LED positions of this board.
- **Closed frames:** the walls reach directly up to the connectors, with a nominal clearance of 0.2 mm. The lower half of each opening is in the base and the upper half is in the lid.
- **Output terminals:** below the terminals the base has a sill that ends 0.6 mm above the top side of the board, below the wires and below the collar of a 1.5 mm² wire ferrule (until 2026-12-31: 1.0 mm; only `lite_base.stl` has changed, the lids are unchanged). Above it the lid has one opening per terminal, open downwards and 0.3 mm smaller than the terminal at the sides and at the top.
- **Removing the lid:** the lid is removed straight upwards. The wires and plugs of the walls can stay connected. Only the cable of a fan at J10 has to be unplugged.
- **XT60 connector and DC socket:** their front faces lie 2.65 mm beyond the edge of the board. This is 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure.
- **USB-C socket J3:** the socket is in the right wall. Its front face lies 0.07 mm behind the outer side of the wall. The lower half of the oval opening is in the base, the upper half in the lid. The wall around the socket is flat. The grip of a fully inserted USB-C plug stands at least 1.06 mm in front of the socket (calculated from the USB-C specification and the drawing of the socket).
- **RESET button SW3:** the button is in the right wall, below the USB-C socket. Its plunger protrudes about 1.2 mm beyond the outer side of the wall according to the footprint data. It has a round opening of its own.
- **Fuse F2:** the fuse of the DC socket is located at the left edge of the board. Like the other fuses, it is reachable when the lid is removed.
- **Jumper JP3:** the jumper selects the operating mode of the fan. It is set before the lid is mounted. The lid has no opening above JP3. The board carries the text "Set JP3 before lid".
- **ESP32-S3 module:** the module is soldered to the board. Its height is 3.1 mm. The distance from the module to the inner side of the upper wall is at least 0.6 mm.
- **Fan:** the fan header J10 supplies 12 V. The lid for a fan is intended for a fan of 40 × 40 × 10 mm with 12 V.
- **Sound opening:** the microphone headers J8 and J9 are at x = 55.12 mm. The sound opening of the flat lid is above them. The sound opening of the lid for a fan is at x = 59.2 mm, because the frame of the fan would lie directly below an opening at x = 55.12 mm.
- **Mounting hole next to the microphone module (new on V2.8.1):** the screw post of the lid (diameter 6.0 mm) at x = 64.567 mm, y = 81.636 mm lies 0.4 mm beside the microphone module (taken as a circle of 15 mm diameter on its sockets). The distance to the sound holes of the lid for a fan is 2.5 mm, the distance to the sound holes of the flat lid is 5.2 mm, and the distance to the frame of the fan is 5.9 mm.
- **Screw post at J11:** in both lids the screw post next to pin header J11 is flattened by 0.5 mm. In the model this increases the distance between the screw post and a plug on pin 1 of J11 from 0.30 mm to 0.80 mm.
- **Wall of the base at J11:** the base has a wall below the opening for J11. It ends 0.3 mm below the top side of the board and covers the solder joints.
- **Plug at J11:** one of the two plugs is always fitted. It slides from below into two rails on the inner side of the lid, up to a stop, and a snap hook holds it. The plug stays in the lid when the lid is removed. When the lid is mounted, the wall of the base closes the way down. The outer face of the plug is flush with the wall. The joint around the plug is 0.2 mm wide at nominal dimensions, and the collar of the plug covers it from behind. The plugs of this folder fit only the lids of this folder.
- **Support ribs:** two ribs reach from the lid down to the XT60 connector, two ribs reach down to the DC socket, and one rib reaches down to the USB-C socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and 0.15 mm above the DC socket and the USB-C socket.
- **Screw posts:** the screw posts of the lid rest on the board. The wall of the lid ends 0.2 mm above the base.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

<a name="views" id="views"></a>

<details>
<summary><b>Views</b></summary>

![Enclosure with the flat lid](images/lite_closed.png)

![Enclosure with the lid for a fan](images/lite_fan_lid.png)

![Base with the board, without the lid](images/lite_open.png)

The views are rendered from the print files and from the manufacturing data of the board.

</details>

## Print status

| File | Print status |
|---|---|
| `lite_base.stl` | Design |
| `lite_lid_flat.stl` | Design |
| `lite_lid_fan.stl` | Design |
| `lite_plug.stl` | Design |
| `lite_plug_cable.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lids and the plugs are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. Jumper JP3 is set for the fan that is used.
2. The board is placed on the four spacers of the base.
3. The lid is turned over. One of the two plugs is pushed from the open side, with its flat outer face outwards, into the two rails beside the opening for J11 until the snap hook holds it: the plug with the notch if a sensor cable is connected to J11, otherwise the closed plug. To remove the plug, the lower end of the snap hook is bent slightly away from the wall and the plug is pulled out downwards.
4. The lid is placed over the board from above. This is also possible with the wires connected. A sensor cable of J11 lies on the wall of the base, and the notch of the plug is lowered over it.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

![Lid seen from inside: the plug of J11 is pushed into the rails](images/lite_plug_rails.png)

## Operation with the lid mounted

- The slide switch, the push button and the infrared receiver are located in the upper wall, each in an opening of its own. The lever of the slide switch lies in a recess.
- The USB-C socket and the RESET button are located in the right wall.
- The lid has twelve holes for a screwdriver above the screws of the output terminals.
- The lid has holes above the seven LEDs and a group of small holes above the microphone.
- The cable of pin header J11 leaves through the notch of the plug in the right wall. It can stay connected when the lid is removed.
- The fuses and jumper JP3 are reachable when the lid is removed. The wires and plugs of the walls can stay connected.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`lite_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad`, `rahmen_lib.scad` and `lite_bauteile.scad` in the same folder. The library `rahmen_lib.scad` contains the closed frames around the connectors and the plug with its rails. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and support ribs. `lite_bauteile.scad` contains a simplified body model of all components of the V2.8.1 board. It is created from the layout data of V2.7.0; the parts that are new or moved on V2.8.0 and V2.8.1 (D17 to D20, FB3, C120, R9, R85, C71) are added at their V2.8.1 positions. It is used only for the previews and the collision checks. The comments, the names of the modules and variables and the values of the variables are in English.

The variable `board` selects the board revision: `"V2.8.1"` (default) or `"V2.8"` and `"V2.7"`. Only the position of the fourth mounting hole depends on it.

`lite_gehaeuse.scad` redefines the library modules `cavity2d` and `outer2d` for the smaller corner radius at the top right; `gehaeuse_lib.scad` itself is unchanged. If these two module names change in the library, the override has no effect, and the check `"check_board"` is then no longer empty.

The variable `part` selects the part: `"base"` (base), `"lid_flat"` (flat lid), `"lid_fan"` (lid for a fan), `"plug"` (plug), `"plug_cable"` (plug with notch). The default `"all"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o lite_base.stl -D "part=\"base\"" lite_gehaeuse.scad
openscad -o lite_lid_flat.stl -D "part=\"lid_flat\"" lite_gehaeuse.scad
openscad -o lite_lid_fan.stl -D "part=\"lid_fan\"" lite_gehaeuse.scad
openscad -o lite_plug.stl -D "part=\"plug\"" lite_gehaeuse.scad
openscad -o lite_plug_cable.stl -D "part=\"plug_cable\"" lite_gehaeuse.scad
```

The lids are modelled in the orientation for printing. The source file also contains light guides for the holes above the LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`) and the collision checks (`"check_..."`). This folder contains no print files for the light guides.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on a board, with two exceptions, both measured on a built LED-Controller Lite Dev: the top of the plug on the fan header is 15.8 mm above the board (17 mm are reserved for the plug with its cable bend), and the tips of the solder pins on the plugged-in microphone module are 13.7 mm above the board (14 mm are reserved).
- No test results have been recorded for the lid for a fan with a fan installed.
- The enclosure was checked against the manufacturing data of V2.8.8 (Gerber, BOM and placement file) with the flat lid and with the lid for a fan; the check found no collision (calculated).
- The clearance of 0.2 mm around the connectors is a nominal value. It was not tried with a print.
- The rails, the snap hook and the movement of the plug were checked in the model. They were not tried with a print.
- The web between the XT60 connector and the DC socket is 0.8 mm thick, because the two connectors are only 1.17 mm apart. The clearance to the two connectors is 0.185 mm there.
- The openings for the output terminals were checked with wires of 3.4 mm outer diameter.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Lite V2.8.8

**Die Dateien dieses Ordners passen auf die Platinen V2.8.1 bis V2.8.8.** Umriss, Befestigungslöcher und Anschlüsse sind bei allen diesen Fassungen gleich. Der Boden und die Deckel dieses Ordners gehören zusammen: Sie passen nicht zum Boden oder zu den Deckeln der Gehäuse in den Ordnern der anderen Fassungen. Der folgende Text beschreibt das Gehäuse mit dem Namen V2.8.1.

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [LED-Controller Lite V2.8.8](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft.

<p>
  <img src="LED-Controller-Lite_V2.8.8_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Lite V2.8.8, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Lite_V2.8.8_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Lite V2.8.8, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `lite_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `lite_lid_flat.stl` | 1 (alternativ zum anderen Deckel) | Flacher Deckel. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze. |
| `lite_lid_fan.stl` | 1 (alternativ zum anderen Deckel) | Deckel für einen Lüfter. 10 mm höher als der flache Deckel, mit einem Rahmen für einen Lüfter von 40 × 40 × 10 mm auf der Innenseite. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt und bläst Luft in das Gehäuse. |
| `lite_plug.stl` | 1 (alternativ zum anderen Stopfen) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J11 in der rechten Wand, wenn J11 nicht benutzt wird. |
| `lite_plug_cable.stl` | 1 (alternativ zum anderen Stopfen) | Stopfen mit einer Kerbe von 5 × 5 mm für das Sensorkabel der Stiftleiste J11. Die Kerbe ist nach unten offen. |

**Die Gehäuse für V2.7.0 und V2.8.0 passen nicht auf V2.8.1, und dieses Gehäuse passt nicht auf V2.7.0 und V2.8.0.** Ein Befestigungsloch der Platine ist versetzt: Das Loch oben rechts neben dem Mikrofonmodul liegt auf der V2.8.1 bei x = 64,567 mm, y = 81,636 mm statt bei x = 62,48 mm, y = 90,17 mm auf der V2.7.0 und V2.8.0. Der Schraubdom des Deckels und der Abstandshalter des Bodens sind mitgewandert. Der Umriss und die Lage aller Anschlüsse, Schalter, Taster und Sicherungshalter der V2.8.1 sind dieselben wie auf der V2.8.0. Die Bauteile, die auf der V2.8.1 neu sind oder versetzt wurden, sind flache oberflächenmontierte Bauteile.

## Eigenschaften dieser Fassung der Platine

- **Umriss und Befestigungslöcher der Platine:** wie beim LED-Controller Lite Dev, mit einer Ausnahme: Die Ecke oben rechts der Platine hat den Radius 1,016 mm statt 3,048 mm, damit das ESP32-S3-Modul nicht über die Ecke hinausragt. Die Innenseite der Wand hat an dieser Ecke den Radius 1,616 mm und die Außenseite 3,816 mm; die anderen drei Ecken sind unverändert. Die Luft zwischen dem Modul und der Innenseite der Wand beträgt an dieser Ecke 0,725 mm bei den Nennmaßen und 0,525 mm bei der größten Toleranz des Moduls (+0,2 mm). Auch die Lage der Eingangsanschlüsse, der Ausgangsklemmen, der Sicherungen F1 und F3 bis F6, des Schiebeschalters, des Tasters, des Infrarot-Empfängers, des Lüfteranschlusses, der Mikrofonanschlüsse und der Stiftleiste J11 ist gleich. Die Löcher über den LEDs liegen an den LED-Positionen dieser Platine.
- **Geschlossene Rahmen:** Die Wände reichen direkt bis an die Anschlüsse, mit 0,2 mm Luft beim Nennmaß. Die untere Hälfte jeder Öffnung liegt im Boden, die obere im Deckel.
- **Ausgangsklemmen:** Unter den Klemmen hat der Boden eine Schwelle, die 0,6 mm über der Oberseite der Platine endet, unter den Leitungen und unter dem Kragen einer Aderendhülse 1,5 mm² (bis 31.12.2026: 1,0 mm; geändert ist nur `lite_base.stl`, die Deckel sind unverändert). Darüber hat der Deckel je Klemme eine Öffnung, nach unten offen und an den Seiten und oben 0,3 mm kleiner als die Klemme.
- **Deckel abnehmen:** Der Deckel wird gerade nach oben abgenommen. Die Leitungen und Stecker der Wände können angeschlossen bleiben. Nur das Kabel eines Lüfters an J10 muss abgezogen werden.
- **XT60-Anschluss und DC-Buchse:** Ihre Vorderseiten liegen 2,65 mm vor dem Rand der Platine. Das sind 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses.
- **USB-C-Buchse J3:** Die Buchse liegt in der rechten Wand. Ihre Vorderseite liegt 0,07 mm hinter der Außenseite der Wand. Die untere Hälfte der ovalen Öffnung liegt im Boden, die obere im Deckel. Die Wand um die Buchse ist flach. Der Griff eines ganz eingesteckten USB-C-Steckers steht mindestens 1,06 mm vor der Buchse (gerechnet aus der USB-C-Spezifikation und der Zeichnung der Buchse).
- **RESET-Taster SW3:** Der Taster liegt in der rechten Wand unterhalb der USB-C-Buchse. Sein Stößel ragt nach den Daten des Footprints etwa 1,2 mm über die Außenseite der Wand hinaus. Er hat eine eigene runde Öffnung.
- **Sicherung F2:** Die Sicherung der DC-Buchse liegt am linken Rand der Platine. Wie die anderen Sicherungen ist sie bei abgenommenem Deckel erreichbar.
- **Jumper JP3:** Der Jumper wählt die Betriebsart des Lüfters. Er wird gesetzt, bevor der Deckel aufgesetzt wird. Der Deckel hat über JP3 keine Öffnung. Auf der Platine steht der Hinweis „Set JP3 before lid“.
- **ESP32-S3-Modul:** Das Modul ist auf die Platine gelötet. Es ist 3,1 mm hoch. Der Abstand zwischen dem Modul und der Innenseite der oberen Wand beträgt mindestens 0,6 mm.
- **Lüfter:** Der Lüfteranschluss J10 liefert 12 V. Der Deckel für einen Lüfter ist für einen Lüfter von 40 × 40 × 10 mm mit 12 V gedacht.
- **Schallöffnung:** Die Mikrofonanschlüsse J8 und J9 liegen bei x = 55,12 mm. Die Schallöffnung des flachen Deckels liegt über ihnen. Die Schallöffnung des Deckels für einen Lüfter liegt bei x = 59,2 mm, weil der Rahmen des Lüfters bei x = 55,12 mm direkt unter der Öffnung läge.
- **Befestigungsloch neben dem Mikrofonmodul (neu auf der V2.8.1):** Der Schraubdom des Deckels (Durchmesser 6,0 mm) bei x = 64,567 mm, y = 81,636 mm liegt 0,4 mm neben dem Mikrofonmodul (angenommen als Kreis von 15 mm Durchmesser auf seinen Buchsenleisten). Der Abstand zu den Schalllöchern des Deckels für einen Lüfter beträgt 2,5 mm, zu den Schalllöchern des flachen Deckels 5,2 mm und zum Rahmen des Lüfters 5,9 mm.
- **Schraubdom an J11:** In beiden Deckeln ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht. Im Modell vergrößert das den Abstand zwischen dem Schraubdom und einem Stecker auf Pin 1 von J11 von 0,30 mm auf 0,80 mm.
- **Mauer des Bodens an J11:** Der Boden hat eine Mauer unter der Öffnung für J11. Sie endet 0,3 mm unter der Oberseite der Platine und verdeckt die Lötstellen.
- **Stopfen an J11:** Einer der beiden Stopfen ist immer eingesetzt. Er wird von unten in zwei Schienen an der Innenseite des Deckels geschoben, bis zu einem Anschlag, und ein Rasthaken hält ihn. Beim Abnehmen des Deckels bleibt der Stopfen im Deckel. Bei montiertem Deckel verschließt die Mauer des Bodens den Weg nach unten. Die Außenfläche des Stopfens ist bündig mit der Wand. Die Fuge um den Stopfen ist beim Nennmaß 0,2 mm breit, und der Kragen des Stopfens verdeckt sie von hinten. Die Stopfen dieses Ordners passen nur zu den Deckeln dieses Ordners.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei Rippen bis auf die DC-Buchse und eine Rippe bis auf die USB-C-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und 0,15 mm über der DC-Buchse und der USB-C-Buchse.
- **Schraubdome:** Die Schraubdome des Deckels liegen auf der Platine auf. Die Wand des Deckels endet 0,2 mm über dem Boden.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

<a name="ansichten" id="ansichten"></a>

<details>
<summary><b>Ansichten</b></summary>

![Gehäuse mit dem flachen Deckel](images/lite_closed.png)

![Gehäuse mit dem Deckel für einen Lüfter](images/lite_fan_lid.png)

![Boden mit der Platine, ohne Deckel](images/lite_open.png)

Die Ansichten sind aus den Druckdateien und den Fertigungsdaten der Platine erzeugt.

</details>

## Druckstand

| Datei | Druckstand |
|---|---|
| `lite_base.stl` | Entwurf |
| `lite_lid_flat.stl` | Entwurf |
| `lite_lid_fan.stl` | Entwurf |
| `lite_plug.stl` | Entwurf |
| `lite_plug_cable.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, die Deckel und die Stopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Der Jumper JP3 wird passend zum verwendeten Lüfter gesetzt.
2. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
3. Der Deckel wird umgedreht. Einer der beiden Stopfen wird von der offenen Seite mit der glatten Außenfläche nach außen in die zwei Schienen neben der Öffnung für J11 geschoben, bis der Rasthaken ihn hält: der Stopfen mit der Kerbe, wenn ein Sensorkabel an J11 angeschlossen ist, sonst der Blindstopfen. Zum Herausnehmen wird das untere Ende des Rasthakens leicht von der Wand weggebogen und der Stopfen nach unten herausgezogen.
4. Der Deckel wird von oben über die Platine gesetzt. Das geht auch mit angeschlossenen Leitungen. Ein Sensorkabel an J11 liegt auf der Mauer des Bodens, und die Kerbe des Stopfens wird darüber gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

![Deckel von innen: Der Stopfen von J11 wird in die Schienen geschoben](images/lite_plug_rails.png)

## Bedienung bei montiertem Deckel

- Der Schiebeschalter, der Taster und der Infrarot-Empfänger befinden sich in der oberen Wand, jeder in einer eigenen Öffnung. Der Hebel des Schiebeschalters liegt in einer Mulde.
- Die USB-C-Buchse und der RESET-Taster befinden sich in der rechten Wand.
- Der Deckel hat zwölf Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen.
- Der Deckel hat Löcher über den sieben LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Das Kabel der Stiftleiste J11 tritt durch die Kerbe des Stopfens in der rechten Wand aus. Es kann beim Abnehmen des Deckels angeschlossen bleiben.
- Die Sicherungen und der Jumper JP3 sind bei abgenommenem Deckel erreichbar. Die Leitungen und Stecker der Wände können angeschlossen bleiben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`lite_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad`, `rahmen_lib.scad` und `lite_bauteile.scad` im selben Ordner. Die Bibliothek `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse und den Stopfen mit seinen Schienen. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. `lite_bauteile.scad` enthält ein vereinfachtes Körpermodell aller Bauteile der Platine V2.8.1. Es ist aus den Layoutdaten der V2.7.0 erzeugt; die Bauteile, die auf der V2.8.0 und V2.8.1 neu sind oder versetzt wurden (D17 bis D20, FB3, C120, R9, R85, C71), sind an ihrer Lage auf der V2.8.1 ergänzt. Es dient nur den Vorschaubildern und den Kollisionsprüfungen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch.

Die Variable `board` wählt die Fassung der Platine: `"V2.8.1"` (Vorgabe) oder `"V2.8"` und `"V2.7"`. Davon hängt nur die Lage des vierten Befestigungslochs ab.

`lite_gehaeuse.scad` definiert die Bibliotheksmodule `cavity2d` und `outer2d` für den kleineren Eckenradius oben rechts neu; `gehaeuse_lib.scad` selbst ist unverändert. Ändern sich diese beiden Modulnamen in der Bibliothek, wirkt die Neudefinition nicht mehr, und die Prüfung `"check_board"` ist dann nicht mehr leer.

Die Variable `part` legt das Teil fest: `"base"`, `"lid_flat"`, `"lid_fan"`, `"plug"`, `"plug_cable"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o lite_base.stl -D "part=\"base\"" lite_gehaeuse.scad
openscad -o lite_lid_flat.stl -D "part=\"lid_flat\"" lite_gehaeuse.scad
openscad -o lite_lid_fan.stl -D "part=\"lid_fan\"" lite_gehaeuse.scad
openscad -o lite_plug.stl -D "part=\"plug\"" lite_gehaeuse.scad
openscad -o lite_plug_cable.stl -D "part=\"plug_cable\"" lite_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt. Die Quelldatei enthält außerdem Lichtleiter für die Löcher über den LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`) und die Kollisionsprüfungen (`"check_..."`). Für die Lichtleiter enthält dieser Ordner keine Druckdateien.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen, mit zwei Ausnahmen, beide gemessen an einer gebauten LED-Controller Lite Dev: Die Oberkante des Steckers auf dem Lüfteranschluss liegt 15,8 mm über der Platine (für den Stecker mit seinem Kabelbogen sind 17 mm vorgesehen), und die Spitzen der Lötstifte auf dem gesteckten Mikrofonmodul liegen 13,7 mm über der Platine (vorgesehen sind 14 mm).
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.
- Das Gehäuse wurde gegen die Fertigungsdaten der V2.8.8 (Gerber, Stückliste und Bestückungsdatei) mit dem flachen Deckel und mit dem Deckel für einen Lüfter geprüft; die Prüfung fand keine Kollision (gerechnet).
- Die 0,2 mm Luft um die Anschlüsse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Die Schienen, der Rasthaken und die Bewegung des Stopfens wurden im Modell geprüft. Sie wurden nicht mit einem Druck erprobt.
- Der Steg zwischen dem XT60-Anschluss und der DC-Buchse ist 0,8 mm dick, weil die beiden Anschlüsse nur 1,17 mm auseinander liegen. Die Luft zu den beiden Anschlüssen beträgt dort 0,185 mm.
- Die Öffnungen für die Ausgangsklemmen wurden mit Leitungen von 3,4 mm Außendurchmesser geprüft.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
