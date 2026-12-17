# Enclosure for the DMX Mini LAN V1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [DMX Mini LAN V1.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. 4 screws M3 × 16 hold the three parts together, and two further screws of the same kind fasten the XLR sockets to the front wall. The base has wall tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print.

<img src="DMX-Mini-LAN_V1.0_enclosure_3d.png" alt="Exploded view: base, board and lid of the enclosure for the DMX Mini LAN V1.0" width="640">

*Exploded view: base, board with parts, lid. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="DMX-Mini-LAN_V1.0_enclosure_open.png" alt="Assembled enclosure of the DMX Mini LAN V1.0 with a semi-transparent lid" width="49%">
  <img src="DMX-Mini-LAN_V1.0_enclosure_front.png" alt="Closed enclosure of the DMX Mini LAN V1.0, seen from the front" width="49%">
</p>

*Assembled with a semi-transparent lid (left) and closed, seen from the front (right).*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `dmx_mini_lan_base.stl` | 1 | Base. The board lies on its 4 spacers and 5 support posts. |
| `dmx_mini_lan_lid.stl` | 1 | Lid with the screw posts, the flange blocks of the XLR sockets, the supports above and behind the connectors, the light wells, the shaft above JP1 and the openings. |
| `dmx_plunger.stl` | 1 | Button extension for the push button SW1 (BOOT). A pin through a hole in the lid. |
| `dmx_light_pipe.stl` | 2 (optional) | Light guide for the light wells above the two LEDs, printed from clear filament. Without it the LEDs are seen through the open wells. |

Further parts: 6 socket head cap screws M3 × 16 (ISO 4762), 4 of them for the board and 2 for the XLR sockets; screws for the wall tabs.

## Properties of this board revision

- **Front wall:** the XLR5 socket J3, the XLR3 socket J2 and the RJ45 socket J4. The rear wall carries the USB-C port J1.
- **XLR sockets J3 (XLR5) and J2 (XLR3):** the flange of each socket lies 4.885 mm behind the edge of the board and therefore inside the enclosure. The lid replaces the front panel: a flange block (the front wall thickened on the inside up to 0.2 mm in front of the flange) takes the pull on the plug, a stop plate 4.2 mm thick behind the socket takes the insertion force (gap 0.3 mm), and a rib on the top of the socket takes lever forces upwards (gap 0.3 mm). The slot around the front of the socket has a diameter of 22.6 mm (Neutrik panel cutout: at least 22 mm); it is open downwards, because the lid is put on from above. The plug passes through a round opening of 24 mm in the wall.
- **Screw for each XLR socket:** the flange has two ears with holes of 3.2 mm on a diagonal (19.8 × 19.8 mm). The upper left ear (seen from the front) is screwed to the front wall: a screw M3 × 16 goes from the front through the wall, the flange block and the ear into a screw post of the lid behind the ear (core hole 2.7 mm, the screw cuts its own thread). The screw head lies in a recess of 5.8 mm in the wall. The post is joined over the top of the flange to the flange block, so the ear is clamped between the two. The lower right ear sits directly on the board (centre 2.6 mm above the board, outer radius 2.6 mm). A nut (M3, 5.5 mm across flats) or a screw post behind it would reach into the board, a post from the lid cannot pass the body of the socket, and directly behind the ear lie vias and, on the NC5FAH, a contact pin of the socket. A second screw would need a cut-out in the board; the lower right ear therefore stays free.
- **Release lever (PUSH):** the wall and the top of the lid are open above the lever from 6.2 mm left to 9 mm right of the socket axis, so that a finger reaches the lever.
- **USB-C port J1:** in the rear wall. The opening is only as large as the metal shell of the socket (9.7 mm wide, up to 3.7 mm above the board). A rib from the lid lies on the shell (gap 0.29 mm at the datasheet height), and stepped blocks from the lid behind the socket take the insertion force (gap 0.25 mm; 0.8 mm above the pin pads, 1.8 mm above the small parts behind them). Rib and blocks form one frame with the wall.
- **RJ45 socket J4:** the opening leaves the whole front face of the socket free, with both LEDs visible (up to 14.3 mm above the board). Below the latch of the plug the wall of the base is lowered to 4 mm below the top side of the board over a width of 8 mm. Two ribs from the lid lie on the top of the socket (gap 0.25 mm; near the front they stay above the shield springs and are joined to the wall above the opening), and a block 3 mm thick behind the socket takes the insertion force (gap 0.25 mm, 2.8 mm above the board, clear of the parts behind it). Ribs, block and wall form one frame.
- **Push button SW1 (BOOT):** pressed with the button extension through a hole of 5.4 mm in the lid.
- **LEDs LED1 (STAT) and LED2 (CH1):** a light well (tube with an outer diameter of 5.2 mm, bore 3.2 mm) reaches from the lid down to 1.5 mm above each LED. The tubes keep the light of the two LEDs apart.
- **Jumper JP1 (termination):** the lid has a shaft above JP1. The printed wall of the shaft (1.6 mm) reaches from the lid down to 1.5 mm above the board, so a jumper can only fall back onto its header. The shaft leaves about 2 mm of space for pliers on each side.
- **Ventilation:** 13 slots of 2 mm in the lid and 26 slots of 2 × 12 mm in the walls, together about 1010 mm².

Outer dimensions of the enclosure: 92.1 × 69.6 mm without the wall tabs and 116.1 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `dmx_mini_lan_base.stl` | Design |
| `dmx_mini_lan_lid.stl` | Design |
| `dmx_plunger.stl` | Design |
| `dmx_light_pipe.stl` | Design |

No file in this folder is verified by a print.

## Heat

Power loss in the enclosure: estimated 1.75 W at continuous worst case with PoE (PoE module, W5500, DMX sending into a terminated line). A simple model (heat transfer through the walls, air flow through the slots, lid on top) gives an air temperature inside of about 14 K above the room, 20 K in a pessimistic case; without the ventilation slots the pessimistic case would be 36 K. No temperature was measured.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PETG is only suitable for use at room temperature, away from sunlight and other heat sources (its softening temperature is lower).
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension and the light guides are printed standing upright.
- The shaft, the light wells, the flange blocks, the screw posts and the connector supports stand on the inner side of the lid top. They are printed together with the lid.
- The lower faces of the connector supports lie on layer boundaries (layer height 0.2 mm, first layer 0.25 mm), counted from the screw posts. The printed gaps above the connectors therefore match the model (0.25 to 0.30 mm).
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. Two auxiliary layers of 0.2 mm above each recess for a screw head in the base allow printing without support structures.

## Assembly

1. The board is placed on the spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid above SW1. Its collar prevents it from falling out. If used, the light guides are inserted from the inside into the light wells.
3. The lid is placed over the board from above. The flange blocks slide in front of the flanges of the XLR sockets.
4. 4 socket head cap screws M3 × 16 are screwed from below through the base and the board into the screw posts of the lid. The screw heads lie 0.4 mm deep in the recesses of the base.
5. Two screws M3 × 16 are screwed from the front through the front wall into the upper left ear of each XLR socket.
6. The enclosure is fastened to the wall with the tabs of the base (holes 4.5 mm with countersinks for countersunk screws with a diameter of 4 mm).

The screws are not connected with each other. The enclosure must not be mounted on a metal plate that touches several screws (see the notes on the mounting holes in the [board description](../README.md)).

## Operation with the lid mounted

- XLR plugs are inserted through the front wall and released with the lever PUSH.
- The USB-C port and the RJ45 socket are accessible from outside.
- The push button SW1 (BOOT) is pressed with the button extension.
- The LEDs are visible through the light wells.
- The termination jumper JP1 is set through its shaft, for example with pliers.

## OpenSCAD source files

`dmx_gehaeuse.scad` contains the enclosures of the DMX Nano USB, the DMX Mini USB and the DMX Mini LAN (revision V1.0) as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls and the supports of the connectors by connector type (XLR, RJ45, USB-C). The comments in both files are in English; some identifiers of the library are German. Each board is one data record in the source file; a further board needs one more record.

The variable `board` selects the board, the variable `part` the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `dmx_mini_lan_base.stl` |
| `"lid"` | lid (in print orientation) | `dmx_mini_lan_lid.stl` |
| `"plunger"` | button extension | `dmx_plunger.stl` |
| `"light_pipe"` | light guide | `dmx_light_pipe.stl` |

The default `"all"` shows an overview and is not intended for printing.

```
openscad -o dmx_mini_lan_base.stl -D "part=\"base\"" -D "board=\"mini_lan\"" dmx_gehaeuse.scad
openscad -o dmx_mini_lan_lid.stl -D "part=\"lid\"" -D "board=\"mini_lan\"" dmx_gehaeuse.scad
openscad -o dmx_plunger.stl -D "part=\"plunger\"" dmx_gehaeuse.scad
openscad -o dmx_light_pipe.stl -D "part=\"light_pipe\"" dmx_gehaeuse.scad
```

## Checks of the design

- Base, lid, button extension and light guides were checked against the board with all part bodies (from the manufacturing data) and against the plugs: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.2 mm (XLR flange, USB-C shell). Each support above or behind a connector was checked as a block down from the lid against the nearest part bodies.
- The dimensions of the XLR sockets come from the dimension drawings of the manufacturer (about ±0.2 mm). The holding principle (flange block, stop plate, rib) was confirmed on the printed enclosure of the IR-RF-Controller V1.1 with the same socket NC3FAH1. The screw into the flange ear is new and not verified.

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
- Only the upper left ear of each XLR socket is screwed; the lower right ear stays free.
- The gaps behind the connectors are based on the maximum lengths in the datasheets; with shorter real parts the gap is larger.
- The screws cut their own thread in the screw posts of the lid.
- The heat in the enclosure is only estimated. No temperature was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den DMX Mini LAN V1.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [DMX Mini LAN V1.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. 4 Schrauben M3 × 16 halten die drei Teile zusammen, zwei weitere Schrauben derselben Art halten die XLR-Buchsen an der Frontwand. Der Boden hat Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft.

<img src="DMX-Mini-LAN_V1.0_enclosure_3d.png" alt="Explosionsansicht: Boden, Platine und Deckel des Gehäuses für den DMX Mini LAN V1.0" width="640">

*Explosionsansicht: Boden, Platine mit Bauteilen, Deckel. Gerendert aus den STL-Dateien dieses Ordners und aus den Gerber-, Stücklisten- und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Design-Ausnahme) und einfache Körper nach den Datenblättern.*

<p>
  <img src="DMX-Mini-LAN_V1.0_enclosure_open.png" alt="Zusammengebautes Gehäuse des DMX Mini LAN V1.0 mit halb durchsichtigem Deckel" width="49%">
  <img src="DMX-Mini-LAN_V1.0_enclosure_front.png" alt="Geschlossenes Gehäuse des DMX Mini LAN V1.0 von vorn" width="49%">
</p>

*Zusammengebaut mit halb durchsichtigem Deckel (links) und geschlossen von vorn (rechts).*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `dmx_mini_lan_base.stl` | 1 | Boden. Die Platine liegt auf seinen 4 Abstandshaltern und 5 Stützen. |
| `dmx_mini_lan_lid.stl` | 1 | Deckel mit den Schraubdomen, den Flanschblöcken der XLR-Buchsen, den Stützen auf und hinter den Anschlüssen, den Lichtschächten, dem Schacht über JP1 und den Öffnungen. |
| `dmx_plunger.stl` | 1 | Tasterverlängerung für den Taster SW1 (BOOT). Ein Stift durch ein Loch im Deckel. |
| `dmx_light_pipe.stl` | 2 (optional) | Lichtleiter für die Lichtschächte über den beiden LEDs, aus durchsichtigem Filament gedruckt. Ohne ihn sieht man die LEDs durch die offenen Schächte. |

Weitere Teile: 6 Zylinderschrauben M3 × 16 (ISO 4762), davon 4 für die Platine und 2 für die XLR-Buchsen; Schrauben für die Wandlaschen.

## Eigenschaften dieser Fassung der Platine

- **Frontwand:** die XLR5-Buchse J3, die XLR3-Buchse J2 und die RJ45-Buchse J4. Die Rückwand trägt die USB-C-Buchse J1.
- **XLR-Buchsen J3 (XLR5) und J2 (XLR3):** der Flansch jeder Buchse liegt 4,885 mm hinter der Platinenkante und damit im Gehäuse. Der Deckel ersetzt die Frontplatte: ein Flanschblock (die Frontwand innen bis 0,2 mm vor den Flansch verdickt) nimmt den Zug am Stecker auf, eine 4,2 mm dicke Anschlagplatte hinter der Buchse die Steckkraft (Spalt 0,3 mm) und eine Rippe auf dem Dach der Buchse Hebelkräfte nach oben (Spalt 0,3 mm). Der Schlitz um die Front der Buchse hat 22,6 mm Durchmesser (Neutrik-Frontplattenausschnitt: mindestens 22 mm); er ist nach unten offen, weil der Deckel von oben aufgesetzt wird. Der Stecker geht durch eine runde Öffnung von 24 mm in der Wand.
- **Schraube je XLR-Buchse:** der Flansch hat zwei Ohren mit Löchern von 3,2 mm auf einer Diagonale (19,8 × 19,8 mm). Das von vorn gesehen linke obere Ohr ist an die Frontwand geschraubt: eine Schraube M3 × 16 geht von vorn durch die Wand, den Flanschblock und das Ohr in einen Schraubdom des Deckels hinter dem Ohr (Kernloch 2,7 mm, die Schraube schneidet ihr Gewinde selbst). Der Schraubenkopf liegt in einer Senkung von 5,8 mm in der Wand. Der Dom ist über den Flansch hinweg mit dem Flanschblock verbunden, das Ohr ist zwischen beiden eingespannt. Das rechte untere Ohr sitzt direkt auf der Platine (Mitte 2,6 mm über der Platine, Außenradius 2,6 mm). Eine Mutter (M3, Schlüsselweite 5,5 mm) oder ein Dom dahinter würde in die Platine reichen, ein Dom vom Deckel kommt am Körper der Buchse nicht vorbei, und direkt hinter dem Ohr liegen Durchkontaktierungen und bei der NC5FAH ein Kontaktstift der Buchse. Eine zweite Schraube bräuchte einen Ausschnitt in der Platine; das rechte untere Ohr bleibt deshalb frei.
- **Entriegelung (PUSH):** Wand und Deckel sind über dem Hebel von 6,2 mm links bis 9 mm rechts der Buchsenachse offen, damit ein Finger den Hebel erreicht.
- **USB-C-Buchse J1:** in der Rückwand. Die Öffnung ist nur so groß wie das Blechgehäuse der Buchse (9,7 mm breit, bis 3,7 mm über der Platine). Eine Rippe vom Deckel liegt auf dem Blech (Spalt 0,29 mm bei Datenblatthöhe), gestufte Blöcke vom Deckel hinter der Buchse nehmen die Steckkraft auf (Spalt 0,25 mm; 0,8 mm über den Anschlusspads, 1,8 mm über den kleinen Bauteilen dahinter). Rippe und Blöcke bilden mit der Wand einen Rahmen.
- **RJ45-Buchse J4:** die Öffnung lässt die ganze Front der Buchse mit beiden LEDs frei (bis 14,3 mm über der Platine). Unter der Rastnase des Steckers ist die Wand des Bodens auf 8 mm Breite bis 4 mm unter die Platinenoberseite abgesenkt. Zwei Rippen vom Deckel liegen auf der Oberseite der Buchse (Spalt 0,25 mm; vorn bleiben sie über den Schirmfedern und sind dort mit der Wand über der Öffnung verbunden), ein 3 mm dicker Block hinter der Buchse nimmt die Steckkraft auf (Spalt 0,25 mm, 2,8 mm über der Platine, frei von den Bauteilen dahinter). Rippen, Block und Wand bilden einen Rahmen.
- **Taster SW1 (BOOT):** wird mit der Tasterverlängerung durch ein Loch von 5,4 mm im Deckel gedrückt.
- **LEDs LED1 (STAT) und LED2 (CH1):** ein Lichtschacht (Rohr mit 5,2 mm Außendurchmesser, Bohrung 3,2 mm) reicht vom Deckel bis 1,5 mm über jede LED. Die Rohre trennen das Licht der beiden LEDs.
- **Steckbrücke JP1 (Abschluss):** der Deckel hat einen Schacht über JP1. Die gedruckte Wand des Schachts (1,6 mm) reicht vom Deckel bis 1,5 mm über die Platine, eine Steckbrücke kann nur auf ihre Stiftleiste zurückfallen. Der Schacht lässt auf jeder Seite etwa 2 mm Platz für eine Zange.
- **Lüftung:** 13 Schlitze von 2 mm im Deckel und 26 Schlitze von 2 × 12 mm in den Wänden, zusammen etwa 1010 mm².

Außenmaße des Gehäuses: 92,1 × 69,6 mm ohne die Wandlaschen und 116,1 mm Breite mit den Wandlaschen. Die Höhe ist 40,6 mm. Die Innenhöhe ist 29 mm über der Platinenoberseite.

## Druckstand

| Datei | Druckstand |
|---|---|
| `dmx_mini_lan_base.stl` | Entwurf |
| `dmx_mini_lan_lid.stl` | Entwurf |
| `dmx_plunger.stl` | Entwurf |
| `dmx_light_pipe.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Verlustleistung im Gehäuse: geschätzt 1,75 W im Dauer-Worst-Case mit PoE (PoE-Modul, W5500, DMX senden in eine abgeschlossene Leitung). Ein einfaches Modell (Wärmeübergang durch die Wände, Luftstrom durch die Schlitze, Deckel oben) ergibt innen etwa 14 K über der Raumtemperatur, im ungünstigen Fall 20 K; ohne die Lüftungsschlitze wären es im ungünstigen Fall 36 K. Gemessen wurde keine Temperatur.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PETG ist nur für den Betrieb bei Raumtemperatur geeignet, ohne Sonnenlicht und ohne andere Wärmequellen in der Nähe (es wird früher weich).
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Lichtleiter werden stehend gedruckt.
- Schacht, Lichtschächte, Flanschblöcke, Schraubdome und die Stützen der Anschlüsse stehen auf der Innenseite der Deckfläche und werden mit dem Deckel gedruckt.
- Die Unterseiten der Stützen liegen auf Schichtgrenzen (Schichthöhe 0,2 mm, erste Schicht 0,25 mm), gezählt von den Schraubdomen. Die gedruckten Spalte über den Anschlüssen entsprechen deshalb dem Modell (0,25 bis 0,30 mm).
- Boden und Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Zwei Hilfsschichten von 0,2 mm über jeder Senkung für einen Schraubenkopf im Boden erlauben den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel über SW1 gesteckt. Ihr Bund verhindert, dass sie herausfällt. Falls verwendet, werden die Lichtleiter von innen in die Lichtschächte gesteckt.
3. Der Deckel wird von oben über die Platine gesetzt. Die Flanschblöcke gleiten vor die Flansche der XLR-Buchsen.
4. 4 Zylinderschrauben M3 × 16 werden von unten durch den Boden und die Platine in die Schraubdome des Deckels geschraubt. Die Schraubenköpfe liegen 0,4 mm tief in den Senkungen des Bodens.
5. Zwei Schrauben M3 × 16 werden von vorn durch die Frontwand in das linke obere Ohr jeder XLR-Buchse geschraubt.
6. Das Gehäuse wird mit den Laschen des Bodens an der Wand befestigt (Löcher 4,5 mm mit Senkung für Senkkopfschrauben mit 4 mm Durchmesser).

Die Schrauben sind nicht miteinander verbunden. Das Gehäuse darf nicht auf eine Metallplatte montiert werden, die mehrere Schrauben berührt (siehe die Hinweise zu den Befestigungslöchern in der [Beschreibung der Platine](../README.md#deutsch)).

## Bedienung bei montiertem Deckel

- XLR-Stecker werden durch die Frontwand gesteckt und mit dem Hebel PUSH entriegelt.
- Die USB-C-Buchse und die RJ45-Buchse sind von außen zugänglich.
- Der Taster SW1 (BOOT) wird mit der Tasterverlängerung gedrückt.
- Die LEDs sind durch die Lichtschächte sichtbar.
- Die Steckbrücke JP1 wird durch ihren Schacht gesetzt, zum Beispiel mit einer Zange.

## OpenSCAD-Quelldateien

`dmx_gehaeuse.scad` enthält die Gehäuse des DMX Nano USB, des DMX Mini USB und des DMX Mini LAN (Fassung V1.0) als parametrisches Modell. Die Datei braucht `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Wände und die Stützen der Anschlüsse je Anschlusstyp (XLR, RJ45, USB-C). Die Kommentare in beiden Dateien sind englisch; einige Bezeichner der Bibliothek sind deutsch. Jede Platine ist ein Datensatz in der Quelldatei; eine weitere Platine braucht einen weiteren Datensatz.

Die Variable `board` wählt die Platine, die Variable `part` das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `dmx_mini_lan_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `dmx_mini_lan_lid.stl` |
| `"plunger"` | Tasterverlängerung | `dmx_plunger.stl` |
| `"light_pipe"` | Lichtleiter | `dmx_light_pipe.stl` |

Der Standardwert `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

## Prüfungen des Entwurfs

- Boden, Deckel, Tasterverlängerung und Lichtleiter wurden gegen die Platine mit allen Bauteilkörpern (aus den Fertigungsdaten) und gegen die Stecker geprüft: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse ist 0,2 mm (XLR-Flansch, USB-C-Blech). Jede Stütze auf oder hinter einem Anschluss wurde als Block vom Deckel abwärts gegen die nächsten Bauteilkörper geprüft.
- Die Maße der XLR-Buchsen stammen aus den Maßzeichnungen des Herstellers (etwa ±0,2 mm). Das Halteprinzip (Flanschblock, Anschlagplatte, Rippe) wurde am gedruckten Gehäuse des IR-RF-Controllers V1.1 mit derselben Buchse NC3FAH1 bestätigt. Die Schraube in das Flanschohr ist neu und nicht geprüft.

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Je XLR-Buchse ist nur das linke obere Ohr verschraubt; das rechte untere bleibt frei.
- Die Spalte hinter den Anschlüssen beruhen auf den Größtmaßen der Datenblätter; bei kürzeren echten Teilen ist der Spalt größer.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels.
- Die Wärme im Gehäuse ist nur abgeschätzt. Gemessen wurde keine Temperatur.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
