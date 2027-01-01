# Enclosure for the LED-Controller Mini V2.8.7

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**The openings of this enclosure enclose the connectors.** The base is the base of [V2.8.6](../../V2.8.6/enclosure/README.md), unchanged; the lid has new rails for the plug of J11. The enclosure is based on the enclosure of [V2.8.1](../../V2.8.1/enclosure/README.md). Outline, mounting holes and connectors of V2.8.7 are the same as in V2.8.1, and the new parts are at most 2.7 mm high. The text below describes the board with the name V2.8.1.

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Mini V2.8.1](../../V2.8.1/README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall. A plug closes the opening for pin header J11; a second plug has a notch for a cable.

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

<p>
  <img src="LED-Controller-Mini_V2.8.7_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Mini V2.8.7, lid semi-transparent" width="49%">
  <img src="LED-Controller-Mini_V2.8.7_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Mini V2.8.7, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `mini_base.stl` | 1 | Base. The board lies on its four spacers. |
| `mini_lid.stl` | 1 | Lid with the screw posts, the support ribs and the openings. The inner height is 25 mm above the top side of the board. |
| `mini_plug.stl` | 1 (alternative to the other plug) | Plug. Closes the opening for pin header J11 in the left wall when J11 is not used. |
| `mini_cable_plug.stl` | 1 (alternative to the other plug) | Plug with a notch of 5.6 × 4 mm for the sensor cable of pin header J11. The notch is open downwards. |
| `mini_ir_plug.stl` | 1 (optional) | Cover for the window of the infrared receiver when no receiver is used. |

## Properties of this board revision

**This enclosure is 3 mm higher than the enclosure for V2.8.0, and the enclosures for earlier revisions do not fit V2.8.1.** The outline and the mounting holes are the same as on the Mini V2.8.0. The enclosure is the enclosure of the Mini V2.8.0 with the following changes:

- **Input terminal block J1:** V2.8.1 carries a larger screw terminal (DEGSON DG636-7.62-02P, pitch 7.62 mm). It is 21.5 mm high, 21.57 mm with the screw heads. The inner height of the enclosure is therefore 25 mm instead of 22 mm; 3.43 mm remain above the screw heads. The front face of the terminal block (wire entry) lies 1.26 mm beyond the edge of the board up to 11.5 mm above the board; above this height the body is set back according to the drawing of the manufacturer. The wall covers the edge of the front face; behind it a pocket receives the body of the terminal block. The wires enter horizontally through the cutout.
- **Screwdriver access to J1:** the lid has two holes with a diameter of 5.0 mm above the two screws of J1. The screws lie 1.2 mm in front of the pin row. Each hole continues as a tube (inner diameter 5.0 mm, wall 1.2 mm) from the lid down to 22.0 mm above the board, 0.43 mm above the screw heads. The tube guides the screwdriver onto the screw. The two slots of the earlier input terminal block are omitted.
- **RESET button removed:** V2.8.1 has no RESET button (SW3). The upper wall has a slot for the lever of the slide switch SW1 and a round hole for the push button SW2. A restart is done by switching the supply off and on.
- **Push button SW2 (BOOT, also the button for WLED):** 1.5 mm further left than on V2.8.0 (centre x = 54.38 mm). The clearance around its plunger is 0.2 mm.
- **USB-C socket J3:** the recess that V2.8.0 has around this opening is omitted; the outer side of the wall is flat. The front face of the socket lies 0.08 mm behind the outer side of the wall. According to the USB-C specification and the datasheet of the socket, the overmould of a fully inserted plug stays about 1 mm in front of the socket. This value is calculated, not measured.

The following properties were introduced with V2.8.0 and are unchanged:

- **Fuse F2:** the new fuse holder F2 lies behind the DC socket. With a Mini blade fuse it reaches at most 21.0 mm above the board, like the other fuse holders; 4.0 mm remain up to the lid. Like the other fuses, F2 is reachable when the lid is removed.
- **LED2:** the hole in the lid lies 1.016 mm further right (x = 72.136 mm), at the new position of the LED.
- **Push button SW2:** part B3F-3152. According to the footprint data the plunger protrudes about 1.06 mm beyond the outer side of the wall.
- **Holes for a screwdriver:** according to the body models of the output terminals their screws lie 0.6 mm behind the pin row. The holes in the lid are therefore slots that reach from the pin row to the screw axis.
- **Light guide:** the foot of the light guide stands 1.4 mm above the board instead of 1.1 mm, so that its collar clears the parts next to the LEDs.

The lid and the plugs differ from those of V2.8.6 and of the earlier revisions: the plug is held in rails of the lid.

Further properties (unchanged from V2.6.0):

- **Connector side:** the lower half of each opening is in the base and the upper half is in the lid. The clearance around the input terminal, the DC socket and the USB-C socket is 0.2 mm (0.1 mm below the DC socket). Below the output terminals the base has a sill that ends 0.6 mm above the top side of the board, below the wires and below the collar of a 1.5 mm² wire ferrule (until 2026-12-31: 1.0 mm; only `mini_base.stl` has changed, the lid is unchanged). The openings of the lid are open downwards: the lid can be removed while the wires and plugs of this side are connected. The front face of the DC socket lies 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure.
- **Sound opening:** the lid has a group of seven small holes above the microphone module. The centre of the group is at x = 31.75 mm.
- **Left wall:** an opening for the cable to pin header J11 (17 mm wide, up to 18 mm above the top side of the board).
- **Plug at J11:** one of the two plugs is always fitted. It slides from below into two rails on the inner side of the lid, up to a stop, and a snap hook holds it. The plug stays in the lid when the lid is removed. When the lid is mounted, the wall of the base closes the way down. The outer face of the plug is flush with the wall. The joint around the plug is 0.2 mm wide at nominal dimensions, and the collar of the plug covers it from behind. The plugs of this folder fit only the lid of this folder.
- **Upper wall:** one window for the infrared receiver in socket J4 with 0.3 mm clearance around the receiver, one slot for the slide switch SW1 and one hole for the push button SW2.
- **ESP32-S3 module:** the module is soldered to the board at the right edge; its antenna end lies at the upper edge of the board. The upper wall has only ventilation slots there. The upper wall tab on the right side lies about 6.5 mm below the antenna end, outside the wall. Its position is the same as on the Mini V2.6.0.
- **Walls of the base:** the walls of the base below the connectors reach up to the joint with the lid. They cover the edge and the bottom side of the board and the solder joints. The board is placed into the base straight from above.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. At nominal dimensions the clearance above the sockets is 0.15 mm.

Outer dimensions of the enclosure: 99.6 × 66.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 36.6 mm.

<a name="views" id="views"></a>

<details>
<summary><b>Views</b></summary>

![Enclosure, closed](images/mini_closed.png)

![Base with the board, without the lid](images/mini_open.png)

![Connector side (lower wall)](images/mini_connector_side.png)

![Section through a screw of J1: terminal block, screwdriver tube and wall](images/mini_section_j1.png)

The views are rendered from the print files and from the manufacturing data of the board.

</details>

## Print status

| File | Print status |
|---|---|
| `mini_base.stl` | Design |
| `mini_lid.stl` | Design |
| `mini_plug.stl` | Design |
| `mini_cable_plug.stl` | Design |
| `mini_ir_plug.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The plugs and the cover for the infrared window are printed with their outer face on the print bed. The STL files are already in this orientation.
- All parts are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. If a microphone module is used, it is plugged onto the socket strips J8 and J9. If an infrared receiver is used, it is plugged into socket J4. Otherwise the cover is pressed from outside into the window of the lid.
2. The board is placed on the four spacers of the base.
3. The lid is turned over. One of the two plugs is pushed from the open side, with its flat outer face outwards, into the two rails beside the opening for J11 until the snap hook holds it: the plug with the notch if a sensor cable is connected to J11, otherwise the closed plug. To remove the plug, the lower end of the snap hook is bent slightly away from the wall and the plug is pulled out downwards.
4. The lid is placed over the board from above. A sensor cable of J11 lies on the wall of the base, and the notch of the plug is lowered over it.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the connectors pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

![Lid seen from inside: the plug of J11 is pushed into the rails](images/mini_plug_rails.png)

## Operation with the lid mounted

- The slide switch SW1 and the push button SW2 are reached through the upper wall. A restart is done by switching the supply off and on.
- The infrared receiver is located in a window of the upper wall.
- The lid has six slots for a screwdriver above the screws of the output terminals and two holes with guide tubes above the screws of the input terminal.
- The lid has holes above the five LEDs and a group of seven small holes above the microphone module.
- The USB-C socket is accessible from outside.
- The cable of pin header J11 leaves through the notch of the plug in the left wall. It can stay connected when the lid is removed.
- The fuses are reachable when the lid is removed. The wires and plugs of the connector side can stay connected.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`mini_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad`, `rahmen_lib.scad` and `mini_bauteile.scad` in the same folder. The library `rahmen_lib.scad` contains the closed frames around the connectors and the plug with its rails. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and support ribs. `mini_bauteile.scad` contains a simplified body model of all components of the V2.8.1 board. It is created from the layout data of V2.8.0; the changed parts of V2.8.1 are entered at their new positions (J1 as a stepped body after the side view of the manufacturer drawing, SW2, D7, D8, C1, C120; SW3 removed). It is used only for the previews and the collision checks. The comments, the names of the modules and variables and the values of the variables are in English. The source file also contains the settings for the earlier board revisions of the Mini (V2.1.0 to V2.6.0 and V2.8.0). With `board = "V2.8"` it generates the same geometry as the print files for V2.8.0, with `board = "V2.6"` the same geometry as the print files for V2.6.0.

Two variables at the top of `mini_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `part` | `"base"`, `"lid"`, `"plug"`, `"cable_plug"`, `"ir_plug"`, `"light_pipe"`. The default `"all"` shows an overview of the parts and is not intended for printing. |
| `board` | board revision. For this revision `"V2.8.1"` (default) is used. |

Commands for the command line, one for each print file:

```
openscad -o mini_base.stl -D "part=\"base\"" mini_gehaeuse.scad
openscad -o mini_lid.stl -D "part=\"lid\"" mini_gehaeuse.scad
openscad -o mini_plug.stl -D "part=\"plug\"" mini_gehaeuse.scad
openscad -o mini_cable_plug.stl -D "part=\"cable_plug\"" mini_gehaeuse.scad
openscad -o mini_ir_plug.stl -D "part=\"ir_plug\"" mini_gehaeuse.scad
```

The lid is generated in the orientation for printing. The source file also contains a light guide for the holes above the LEDs (`"light_pipe"`: stem 2.7 mm in the hole of 2.6 mm) and the collision checks (`"check_..."`). This folder contains no print file for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on a board.
- The clearance of 0.2 mm around the connectors is a nominal value. It was not tried with a print.
- The rails, the snap hook and the movement of the plug were checked in the model. They were not tried with a print.
- Between the input terminal and the DC socket the wall is 1.64 mm thick at the front and 0.95 mm behind it.
- The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). It was not measured.
- The side profile of the terminal block J1 is taken from the drawing of the manufacturer. It was not measured on a part.
- The positions of the parts that are new or moved on V2.8.1 are taken in `mini_bauteile.scad` from the layout plan of this revision. In the final layout the capacitor C120 (0.95 mm high) lies 2.54 mm further up than in the body model. The enclosure was checked against the manufacturing data of V2.8.6 (Gerber, BOM and placement file); the check found no collision. Parts and part positions of V2.8.7 are the same.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

<a name="overview-of-the-board-family" id="overview-of-the-board-family"></a>

<details>
<summary><b>Overview of the board family</b></summary>

The page [`enclosure/`](../../enclosure/README.md) of the board family lists the enclosures of all revisions of the LED-Controller Mini with a link to the folder of each revision.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Mini V2.8.7

**Die Öffnungen dieses Gehäuses umschließen die Anschlüsse.** Der Boden ist der unveränderte Boden der [V2.8.6](../../V2.8.6/enclosure/README.md#deutsch); der Deckel hat neue Schienen für den Stopfen von J11. Grundlage ist das Gehäuse der [V2.8.1](../../V2.8.1/enclosure/README.md#deutsch). Umriss, Befestigungslöcher und Anschlüsse der V2.8.7 sind dieselben wie bei der V2.8.1, und die neuen Bauteile sind höchstens 2,7 mm hoch. Der folgende Text nennt die Platine V2.8.1.

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [LED-Controller Mini V2.8.1](../../V2.8.1/README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand. Ein Blindstopfen verschließt die Öffnung für die Stiftleiste J11; ein zweiter Stopfen hat eine Kerbe für ein Kabel.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

<p>
  <img src="LED-Controller-Mini_V2.8.7_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Mini V2.8.7, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Mini_V2.8.7_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Mini V2.8.7, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `mini_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `mini_lid.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. |
| `mini_plug.stl` | 1 (alternativ zum anderen Stopfen) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J11 in der linken Wand, wenn J11 nicht benutzt wird. |
| `mini_cable_plug.stl` | 1 (alternativ zum anderen Stopfen) | Stopfen mit einer Kerbe von 5,6 × 4 mm für das Sensorkabel der Stiftleiste J11. Die Kerbe ist nach unten offen. |
| `mini_ir_plug.stl` | 1 (wahlweise) | Abdeckung für das Fenster des Infrarot-Empfängers, wenn kein Empfänger verwendet wird. |

## Eigenschaften dieser Fassung der Platine

**Dieses Gehäuse ist 3 mm höher als das Gehäuse für V2.8.0, und die Gehäuse für frühere Fassungen passen nicht auf V2.8.1.** Der Umriss und die Befestigungslöcher sind dieselben wie auf der Mini V2.8.0. Das Gehäuse ist das Gehäuse der Mini V2.8.0 mit diesen Änderungen:

- **Eingangsklemme J1:** Die V2.8.1 trägt eine größere Schraubklemme (DEGSON DG636-7.62-02P, Raster 7,62 mm). Sie ist 21,5 mm hoch, mit den Schraubenköpfen 21,57 mm. Die Innenhöhe des Gehäuses beträgt deshalb 25 mm statt 22 mm; über den Schraubenköpfen bleiben 3,43 mm. Die Vorderseite der Klemme (Leitungseintritt) liegt bis 11,5 mm über der Platine 1,26 mm vor dem Rand der Platine; darüber springt der Körper nach der Zeichnung des Herstellers zurück. Die Wand verdeckt den Rand der Vorderseite; dahinter nimmt eine Tasche den Körper der Klemme auf. Die Leitungen treten waagerecht durch die Öffnung ein.
- **Schraubendreher an J1:** Der Deckel hat über den beiden Schrauben von J1 zwei Löcher mit 5,0 mm Durchmesser. Die Schrauben liegen 1,2 mm vor der Pinreihe. Jedes Loch setzt sich als Rohr (Innendurchmesser 5,0 mm, Wand 1,2 mm) vom Deckel bis 22,0 mm über der Platine fort, 0,43 mm über den Schraubenköpfen. Das Rohr führt den Schraubendreher auf die Schraube. Die beiden Langlöcher der bisherigen Eingangsklemme entfallen.
- **RESET-Taster entfällt:** Die V2.8.1 hat keinen RESET-Taster (SW3). Die obere Wand hat einen Schlitz für den Hebel des Schiebeschalters SW1 und ein rundes Loch für den Taster SW2. Ein Neustart erfolgt durch Aus- und Einschalten der Versorgung.
- **Taster SW2 (BOOT, zugleich Taster für WLED):** 1,5 mm weiter links als auf der V2.8.0 (Mitte x = 54,38 mm). Um seinen Stößel bleiben 0,2 mm Luft.
- **USB-C-Buchse J3:** Die Mulde, die die V2.8.0 um diese Öffnung hat, entfällt; die Außenseite der Wand ist eben. Die Vorderseite der Buchse liegt 0,08 mm hinter der Außenseite der Wand. Nach der USB-C-Spezifikation und dem Datenblatt der Buchse bleibt die Umspritzung eines ganz eingesteckten Steckers etwa 1 mm vor der Buchse. Dieser Wert ist gerechnet, nicht gemessen.

Diese Eigenschaften kamen mit der V2.8.0 und sind unverändert:

- **Sicherung F2:** Der neue Sicherungshalter F2 liegt hinter der DC-Buchse. Mit einer Mini-Flachsicherung reicht er wie die anderen Sicherungshalter höchstens 21,0 mm über die Platine; bis zum Deckel bleiben 4,0 mm. Wie die anderen Sicherungen ist F2 bei abgenommenem Deckel erreichbar.
- **LED2:** Das Loch im Deckel liegt 1,016 mm weiter rechts (x = 72,136 mm), an der neuen Stelle der LED.
- **Taster SW2:** Bauteil B3F-3152. Nach den Daten des Footprints ragt der Stößel etwa 1,06 mm über die Außenseite der Wand hinaus.
- **Löcher für einen Schraubendreher:** Nach den Körpermodellen der Ausgangsklemmen liegen ihre Schrauben 0,6 mm hinter der Pinreihe. Die Löcher im Deckel sind deshalb Langlöcher von der Pinreihe bis zur Schraubenachse.
- **Lichtleiter:** Der Fuß des Lichtleiters steht 1,4 mm statt 1,1 mm über der Platine, damit sein Kragen die Bauteile neben den LEDs nicht berührt.

Der Deckel und die Stopfen unterscheiden sich von denen der V2.8.6 und der früheren Fassungen: Der Stopfen wird in Schienen des Deckels gehalten.

Weitere Eigenschaften (unverändert gegenüber V2.6.0):

- **Anschlussseite:** Die untere Hälfte jeder Öffnung liegt im Boden, die obere Hälfte im Deckel. Um die Eingangsklemme, die DC-Buchse und die USB-C-Buchse bleiben 0,2 mm Luft (unter der DC-Buchse 0,1 mm). Unter den Ausgangsklemmen hat der Boden eine Schwelle; sie endet 0,6 mm über der Oberseite der Platine, unter den Leitungen und unter dem Kragen einer Aderendhülse 1,5 mm² (bis 31.12.2026: 1,0 mm; geändert ist nur `mini_base.stl`, der Deckel ist unverändert). Die Öffnungen des Deckels sind nach unten offen: Der Deckel lässt sich abnehmen, während die Leitungen und Stecker dieser Seite angeschlossen sind. Die Vorderseite der DC-Buchse liegt 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses.
- **Schallöffnung:** Der Deckel hat über dem Mikrofonmodul eine Gruppe von sieben kleinen Löchern. Die Mitte der Gruppe liegt bei x = 31,75 mm.
- **Linke Wand:** eine Öffnung für das Kabel zur Stiftleiste J11 (17 mm breit, bis 18 mm über der Oberseite der Platine).
- **Stopfen an J11:** Einer der beiden Stopfen ist immer eingesetzt. Er wird von unten in zwei Schienen an der Innenseite des Deckels geschoben, bis zu einem Anschlag, und ein Rasthaken hält ihn. Beim Abnehmen des Deckels bleibt der Stopfen im Deckel. Bei montiertem Deckel verschließt die Mauer des Bodens den Weg nach unten. Die Außenfläche des Stopfens ist bündig mit der Wand. Die Fuge um den Stopfen ist beim Nennmaß 0,2 mm breit, und der Kragen des Stopfens verdeckt sie von hinten. Die Stopfen dieses Ordners passen nur zu dem Deckel dieses Ordners.
- **Obere Wand:** ein Fenster für den Infrarot-Empfänger im Sockel J4 mit 0,3 mm Luft um den Empfänger, ein Schlitz für den Schiebeschalter SW1 und ein Loch für den Taster SW2.
- **ESP32-S3-Modul:** Das Modul ist am rechten Rand auf die Platine gelötet; sein Antennenende liegt am oberen Rand der Platine. Die obere Wand hat dort nur Lüftungsschlitze. Die obere Wandlasche der rechten Seite liegt außerhalb der Wand etwa 6,5 mm unterhalb des Antennenendes. Ihre Lage ist dieselbe wie bei der Mini V2.6.0.
- **Mauern des Bodens:** Die Mauern des Bodens unter den Anschlüssen reichen bis zur Fuge mit dem Deckel. Sie verdecken den Rand und die Unterseite der Platine und die Lötstellen. Die Platine wird gerade von oben in den Boden gelegt.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse und eine Rippe bis auf die USB-C-Buchse. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.

Außenmaße des Gehäuses: 99,6 × 66,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 36,6 mm.

<a name="ansichten" id="ansichten"></a>

<details>
<summary><b>Ansichten</b></summary>

![Gehäuse, geschlossen](images/mini_closed.png)

![Boden mit der Platine, ohne Deckel](images/mini_open.png)

![Anschlussseite (untere Wand)](images/mini_connector_side.png)

![Schnitt durch eine Schraube von J1: Klemme, Führungsrohr für den Schraubendreher und Wand](images/mini_section_j1.png)

Die Ansichten sind aus den Druckdateien und den Fertigungsdaten der Platine erzeugt.

</details>

## Druckstand

| Datei | Druckstand |
|---|---|
| `mini_base.stl` | Entwurf |
| `mini_lid.stl` | Entwurf |
| `mini_plug.stl` | Entwurf |
| `mini_cable_plug.stl` | Entwurf |
| `mini_ir_plug.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Blindstopfen und die Abdeckung für das Infrarot-Fenster werden mit ihrer Außenfläche auf dem Druckbett gedruckt. Die STL-Dateien liegen bereits in dieser Lage.
- Alle Teile sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Wenn ein Mikrofonmodul verwendet wird, wird es auf die Buchsenleisten J8 und J9 gesteckt. Wenn ein Infrarot-Empfänger verwendet wird, wird er in den Sockel J4 gesteckt. Sonst wird die Abdeckung von außen in das Fenster des Deckels gedrückt.
2. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
3. Der Deckel wird umgedreht. Einer der beiden Stopfen wird von der offenen Seite mit der glatten Außenfläche nach außen in die zwei Schienen neben der Öffnung für J11 geschoben, bis der Rasthaken ihn hält: der Stopfen mit der Kerbe, wenn ein Sensorkabel an J11 angeschlossen ist, sonst der Blindstopfen. Zum Herausnehmen wird das untere Ende des Rasthakens leicht von der Wand weggebogen und der Stopfen nach unten herausgezogen.
4. Der Deckel wird von oben über die Platine gesetzt. Ein Sensorkabel an J11 liegt auf der Mauer des Bodens, und die Kerbe des Stopfens wird darüber gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Anschlüssen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

![Deckel von innen: Der Stopfen von J11 wird in die Schienen geschoben](images/mini_plug_rails.png)

## Bedienung bei montiertem Deckel

- Der Schiebeschalter SW1 und der Taster SW2 werden durch die obere Wand erreicht. Ein Neustart erfolgt durch Aus- und Einschalten der Versorgung.
- Der Infrarot-Empfänger befindet sich in einem Fenster der oberen Wand.
- Der Deckel hat sechs Langlöcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen und zwei Löcher mit Führungsrohr über den Schrauben der Eingangsklemme.
- Der Deckel hat Löcher über den fünf LEDs und eine Gruppe von sieben kleinen Löchern über dem Mikrofonmodul.
- Die USB-C-Buchse ist von außen erreichbar.
- Das Kabel der Stiftleiste J11 tritt durch die Kerbe des Stopfens in der linken Wand aus. Es kann beim Abnehmen des Deckels angeschlossen bleiben.
- Die Sicherungen sind bei abgenommenem Deckel erreichbar. Die Leitungen und Stecker der Anschlussseite können angeschlossen bleiben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`mini_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad`, `rahmen_lib.scad` und `mini_bauteile.scad` im selben Ordner. Die Bibliothek `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse und den Stopfen mit seinen Schienen. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. `mini_bauteile.scad` enthält ein vereinfachtes Körpermodell aller Bauteile der Platine V2.8.1. Es ist aus den Layoutdaten der V2.8.0 erzeugt; die geänderten Bauteile der V2.8.1 sind an ihrer neuen Lage eingetragen (J1 als Stufenkörper nach der Seitenansicht der Herstellerzeichnung, SW2, D7, D8, C1, C120; SW3 entfernt). Es dient nur den Vorschaubildern und den Kollisionsprüfungen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Quelldatei enthält auch die Einstellungen für die früheren Fassungen der Mini (V2.1.0 bis V2.6.0 und V2.8.0). Mit `board = "V2.8"` entsteht dieselbe Geometrie wie die der Druckdateien für V2.8.0, mit `board = "V2.6"` dieselbe wie die der Druckdateien für V2.6.0.

Zwei Variablen am Anfang von `mini_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `part` | `"base"`, `"lid"`, `"plug"`, `"cable_plug"`, `"ir_plug"`, `"light_pipe"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |
| `board` | Fassung der Platine. Für diese Fassung wird `"V2.8.1"` (Vorgabe) verwendet. |

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o mini_base.stl -D "part=\"base\"" mini_gehaeuse.scad
openscad -o mini_lid.stl -D "part=\"lid\"" mini_gehaeuse.scad
openscad -o mini_plug.stl -D "part=\"plug\"" mini_gehaeuse.scad
openscad -o mini_cable_plug.stl -D "part=\"cable_plug\"" mini_gehaeuse.scad
openscad -o mini_ir_plug.stl -D "part=\"ir_plug\"" mini_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt. Die Quelldatei enthält außerdem einen Lichtleiter für die Löcher über den LEDs (`"light_pipe"`: Schaft 2,7 mm im Loch von 2,6 mm) und die Kollisionsprüfungen (`"check_..."`). Für den Lichtleiter enthält dieser Ordner keine Druckdatei.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die 0,2 mm Luft um die Anschlüsse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Die Schienen, der Rasthaken und die Bewegung des Stopfens wurden im Modell geprüft. Sie wurden nicht mit einem Druck erprobt.
- Zwischen der Eingangsklemme und der DC-Buchse ist die Wand vorn 1,64 mm und dahinter 0,95 mm dick.
- Die Höhe einer Mini-Flachsicherung in ihrem Halter ist aus der üblichen Länge dieser Sicherungen (16,3 mm) abgeleitet. Sie wurde nicht gemessen.
- Das Seitenprofil der Klemme J1 stammt aus der Zeichnung des Herstellers. Es wurde nicht an einem Bauteil gemessen.
- Die Lage der Bauteile, die auf der V2.8.1 neu sind oder versetzt wurden, stammt in `mini_bauteile.scad` aus dem Layoutplan dieser Fassung. Im endgültigen Layout liegt der Kondensator C120 (0,95 mm hoch) 2,54 mm weiter oben als im Körpermodell. Das Gehäuse wurde gegen die Fertigungsdaten der V2.8.6 (Gerber, Stückliste und Bestückungsdatei) geprüft; die Prüfung fand keine Kollision. Bauteile und Bauteillagen der V2.8.7 sind dieselben.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="übersicht-der-platinenfamilie" id="übersicht-der-platinenfamilie"></a>

<details>
<summary><b>Übersicht der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controller Mini mit einem Link auf den Ordner jeder Fassung.

</details>

</details>
