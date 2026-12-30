# Enclosure for the Thread Border Router V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [Thread Border Router V1.4.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. 3 screws M3 × 16 hold the three parts together. The base has three tabs for mounting on a wall. The RJ45 socket of this revision is 2.95 mm further out than on the older revisions; therefore this enclosure fits only V1.4.0, and the enclosures of V1.1.0 to V1.3.0 do not fit this revision.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print.

<p>
  <img src="Thread-Border-Router_V1.4.0_enclosure_open.png" alt="Enclosure of the Thread Border Router V1.4.0 with the board in the base and the lid lifted" width="49%">
  <img src="Thread-Border-Router_V1.4.0_enclosure_front.png" alt="Closed enclosure of the Thread Border Router V1.4.0, seen from the front" width="49%">
</p>

*3D view of the design, not a photo: board in the base with the lid lifted (left) and closed (right).*

<img src="Thread-Border-Router_V1.4.0_enclosure_3d.png" alt="Exploded view: base, board and lid of the enclosure for the Thread Border Router V1.4.0" width="640">

*Exploded view: base, board with parts, lid. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `tbr_v14_base.stl` | 1 | Base. The board lies on its 3 spacers and 5 support posts. The front wall carries the lower halves of the openings for the RJ45 socket and the USB-C port. |
| `tbr_v14_lid.stl` | 1 | Lid with the screw posts, the supports above and behind the connectors, the hole for the antenna jack and the upper halves of the openings. |
| `tbr_v14_plunger.stl` | 1 | Button extension for the push button SW1 (BOOT). A pin through a hole in the lid. |

Further parts: 3 socket head cap screws M3 × 16 (ISO 4762); screws for the wall tabs; for the external antenna of the ESP32-H2 module a pigtail cable and an antenna (see below).

## Properties of this board revision

- **Front wall (cable side):** the RJ45 socket J3 (with PoE) and the USB-C port J1.
- **Antenna clearance:** Espressif asks for at least 15 mm of free space around the PCB antenna of a module inside a housing, and for no metal near the antenna. The PCB antenna of the ESP32-S3 module lies at the left edge of the board. The enclosure is therefore 14.2 mm wider than the board alone needs: the left wall stands 15 mm in front of the antenna area, and the cavity in front of the antenna is empty. The board itself is not changed. No screw and no other metal part of the enclosure is closer than 15 mm to an antenna area (smallest distance: 22.4 mm to the S3 antenna, 15.9 mm to the antenna area of the H2 module). The board has no copper under the antennas.
- **External antenna of the ESP32-H2 module:** the module ESP32-H2-MINI-1U has no antenna of its own, only a small antenna connector of the 3rd generation (I-PEX MHF III, also sold as W.FL or AMC). The common U.FL / MHF I plugs do not fit this connector. The right wall has a round hole of 6.6 mm for a bulkhead jack (RP-SMA or SMA, thread 1/4"-36). The hole lies 41 mm behind the front edge of the board, its centre 8 mm above the top side of the board; the wall is 2.2 mm thick. Suitable is a pigtail cable "MHF III (W.FL) to RP-SMA bulkhead" with a length of 60 to 100 mm and a common 2.4 GHz antenna with an RP-SMA plug. The cable is laid in a wide loop over the right half of the board to the module and is not kinked; it stays away from the left board half with the S3 antenna. An antenna with a fixed cable instead of the jack can pass through the same hole.
- **USB-C port J1:** in the front wall, flush with its outer face. The opening follows the outline of the metal shell with a gap of 0.2 mm. The lower half of the oval is in the base, the upper half in the lid; together they enclose the socket completely. A rib from the lid lies on the shell (gap 0.29 mm at the largest datasheet height), and stepped blocks from the lid behind the socket take the insertion force (gap 0.25 mm; 0.8 mm above the pin pads, 1.8 mm above the small parts behind them). The block behind the socket ends 0.3 mm before the electrolytic capacitor C5. The spacer at H1 has a recess of 1.2 mm under the solder joint of the front shell leg of the socket.
- **RJ45 socket J3:** the front face of the socket is flush with the outer face of the front wall, so that the latch of the plug can be reached. The opening encloses the body of the socket with a gap of 0.2 mm; both LEDs are visible. The lower part of the opening (up to 7 mm above the board) is in the base, the upper part in the lid. Beside the socket the opening widens evenly towards the inside for the shield springs of the socket; the edge is about 1 mm deep there. For the two springs on the top there are two pockets, each 4 mm wide, with a gap of 0.45 mm at the front. At the largest size of the drawing the springs on the top just touch the sides of these pockets (calculated). Two ribs from the lid lie on the top of the socket (gap 0.25 mm; near the front they stay above the shield springs), and a block 3 mm thick behind the socket takes the insertion force (gap 0.25 mm, 2.8 mm above the board, clear of the parts behind it). Ribs, block and wall form one frame.
- **Push button SW1 (BOOT):** pressed with the button extension through a hole of 5.4 mm in the lid.
- **LED1:** no opening; the LED is not visible with the lid mounted.
- **Ventilation:** 9 slots of 2 mm in the lid above the PoE module and the network part, and 22 slots of 2 × 10 mm in the walls, together about 690 mm². No slot lies in front of the S3 antenna.

Outer dimensions of the enclosure: 79.8 × 69.6 mm without the wall tabs and 103.8 × 81.6 mm with the wall tabs. The height is 28.6 mm. The inner height is 17 mm above the top side of the board (PoE module up to 13.9 mm, shield springs of the RJ45 socket up to 15.7 mm).

## Print status

| File | Print status |
|---|---|
| `tbr_v14_base.stl` | Design |
| `tbr_v14_lid.stl` | Design |
| `tbr_v14_plunger.stl` | Design |

No file in this folder is verified by a print.

## Heat

Power loss in the enclosure: estimated 1.4 W with PoE and Ethernet (PoE module, W5500, both radio modules receiving), 2.2 W as a reserve case with WLAN and PoE, 0.9 W with a USB supply. A simple model (heat transfer through the walls, air flow through the slots, lid on top) gives an air temperature inside of about 16 K above the room at 1.4 W, 24 K in a pessimistic case; at 2.2 W 24 K, pessimistic 35 K. Without the ventilation slots the pessimistic case at 1.4 W would be 38 K. The model was calculated for the enclosure of V1.3.0, which has about 710 mm² of slots instead of about 690 mm²; it was not repeated. No temperature was measured. The calculation of the board allows a room temperature of up to 28 °C in the pessimistic case, with a reserve of 15 K below the limits of the parts. Wi-Fi and Power over Ethernet are not used at the same time.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PETG is only suitable for use at room temperature, away from sunlight and other heat sources (its softening temperature is lower).
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension is printed standing upright.
- The screw posts and the connector supports stand on the inner side of the lid top. They are printed together with the lid.
- The lower faces of the connector supports lie on layer boundaries (layer height 0.2 mm, first layer 0.25 mm), counted from the screw posts. The printed gaps above the connectors therefore match the model (0.25 to 0.30 mm).
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. Two auxiliary layers of 0.2 mm above each recess for a screw head in the base allow printing without support structures.

## Assembly

1. The pigtail cable is plugged onto the antenna connector of the ESP32-H2 module. The connector is small; it is pressed on straight from above.
2. The board is placed on the spacers of the base straight from above, without tilting. The two sockets then lie in the lower halves of their openings.
3. The button extension is inserted from the inside into its hole in the lid above SW1. Its collar prevents it from falling out.
4. The bulkhead jack of the pigtail cable is put from the inside through the hole in the right wall of the lid and fastened from outside with its washer and nut.
5. The lid is placed over the board straight from above. The cable is laid in a loop over the right half of the board.
6. 3 socket head cap screws M3 × 16 are screwed from below through the base and the board into the screw posts of the lid. The screw heads lie 0.4 mm deep in the recesses of the base.
7. The antenna is screwed onto the jack.
8. The enclosure is fastened to the wall with the tabs of the base (holes 4.5 mm with countersinks for countersunk screws with a diameter of 4 mm).

The enclosure should not be mounted directly on metal, and no metal objects should lie within 15 mm of the left wall (antenna of the ESP32-S3 module).

## Operation with the lid mounted

- The USB-C port and the RJ45 socket are accessible from outside.
- The push button SW1 (BOOT) is pressed with the button extension.
- The antenna of the ESP32-H2 module is mounted outside on the right wall.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`tbr_gehaeuse.scad` contains the enclosure of the Thread Border Router V1.4.0 as a parametric model. It requires `gehaeuse_lib.scad` and `rahmen_lib.scad` (closed openings around the sockets) in the same folder. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and the supports of the connectors by connector type (XLR, RJ45, USB-C). The comments in all three files are in English; some identifiers of the libraries are German. The width of the free space in front of the S3 antenna is set with the variable `s3_clear` (15 mm).

The variable `part` selects the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `tbr_v14_base.stl` |
| `"lid"` | lid (in print orientation) | `tbr_v14_lid.stl` |
| `"plunger"` | button extension | `tbr_v14_plunger.stl` |

The default `"all"` shows an overview and is not intended for printing.

```
openscad -o tbr_v14_base.stl -D "part=\"base\"" tbr_gehaeuse.scad
openscad -o tbr_v14_lid.stl -D "part=\"lid\"" tbr_gehaeuse.scad
openscad -o tbr_v14_plunger.stl -D "part=\"plunger\"" tbr_gehaeuse.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid and button extension were checked in the 3D model against the board with all part bodies: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.15 mm (USB-C shell), at the RJ45 socket 0.20 mm. The smallest gap between base and lid is 0.14 mm. The shield springs were checked with the largest size of the drawing.
- The board can be put into the base and the lid put on straight from above without a collision (checked in steps up to a height of 16 mm).
- A network plug with boot and pressed latch, a USB-C plug, and the bulkhead jack with flange, nut and antenna hinge do not touch the enclosure. The travel of the latch is assumed.
- Base and lid were sliced for a nozzle of 0.4 mm without support structures.
- The part heights are the largest values of the datasheets.
- The positions of the parts and the holes were checked against the manufacturing data of this board revision (Gerber, BOM and placement file).

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the manufacturing data and the datasheets. They were not measured on a board.
- The tongues at the joints of the base are 0.8 mm thick, and above the two spring pockets of the RJ45 socket the edge is thinner than 1.2 mm over a height of 0.6 mm. A print has to show whether they are strong enough.
- The gaps behind the connectors are based on the maximum lengths in the datasheets; with shorter real parts the gap is larger.
- The screws cut their own thread in the screw posts of the lid.
- The upper wall stands only 1.9 mm from the end of the S3 antenna area and the base plate lies below it; both are plastic. Only the wall in front of the antenna was moved away.
- The right wall stands directly at the H2 module. This matters only if the variant ESP32-H2-MINI-1 with its own PCB antenna is fitted instead of the MINI-1U; for that variant the enclosure is not designed.
- The heat in the enclosure is only estimated. No temperature was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den Thread Border Router V1.4.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [Thread Border Router V1.4.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. 3 Schrauben M3 × 16 halten die drei Teile zusammen. Der Boden hat drei Laschen für die Befestigung an einer Wand. Die RJ45-Buchse dieser Fassung sitzt 2,95 mm weiter außen als bei den älteren Fassungen; deshalb passt dieses Gehäuse nur zur V1.4.0, und die Gehäuse der V1.1.0 bis V1.3.0 passen nicht zu dieser Fassung.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft.

<p>
  <img src="Thread-Border-Router_V1.4.0_enclosure_open.png" alt="Gehäuse des Thread Border Router V1.4.0 mit der Platine im Boden und angehobenem Deckel" width="49%">
  <img src="Thread-Border-Router_V1.4.0_enclosure_front.png" alt="Geschlossenes Gehäuse des Thread Border Router V1.4.0 von vorn" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Boden mit angehobenem Deckel (links) und geschlossen (rechts).*

<img src="Thread-Border-Router_V1.4.0_enclosure_3d.png" alt="Explosionsansicht: Boden, Platine und Deckel des Gehäuses für den Thread Border Router V1.4.0" width="640">

*Explosionsansicht: Boden, Platine mit Bauteilen, Deckel. Gerendert aus den STL-Dateien dieses Ordners und aus den Gerber-, Stücklisten- und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Design-Ausnahme) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `tbr_v14_base.stl` | 1 | Boden. Die Platine liegt auf seinen 3 Abstandshaltern und 5 Stützen. Die Frontwand trägt die unteren Hälften der Öffnungen für die RJ45-Buchse und die USB-C-Buchse. |
| `tbr_v14_lid.stl` | 1 | Deckel mit den Schraubdomen, den Stützen auf und hinter den Anschlüssen, dem Loch für die Antennenbuchse und den oberen Hälften der Öffnungen. |
| `tbr_v14_plunger.stl` | 1 | Tasterverlängerung für den Taster SW1 (BOOT). Ein Stift durch ein Loch im Deckel. |

Weitere Teile: 3 Zylinderschrauben M3 × 16 (ISO 4762); Schrauben für die Wandlaschen; für die externe Antenne des ESP32-H2-Moduls ein Adapterkabel (Pigtail) und eine Antenne (siehe unten).

## Eigenschaften dieser Fassung der Platine

- **Frontwand (Kabelseite):** die RJ45-Buchse J3 (mit PoE) und die USB-C-Buchse J1.
- **Freiraum vor den Antennen:** Espressif verlangt in einem Gehäuse mindestens 15 mm freien Raum um die Leiterplattenantenne eines Moduls und kein Metall in der Nähe der Antenne. Die Leiterplattenantenne des ESP32-S3-Moduls liegt am linken Rand der Platine. Das Gehäuse ist deshalb 14,2 mm breiter, als die Platine allein bräuchte: die linke Wand steht 15 mm vor der Antennenfläche, der Raum vor der Antenne ist leer. Die Platine selbst ist unverändert. Keine Schraube und kein anderes Metallteil des Gehäuses ist näher als 15 mm an einer Antennenfläche (kleinster Abstand: 22,4 mm zur S3-Antenne, 15,9 mm zur Antennenfläche des H2-Moduls). Die Platine hat unter den Antennen kein Kupfer.
- **Externe Antenne des ESP32-H2-Moduls:** das Modul ESP32-H2-MINI-1U hat keine eigene Antenne, nur einen kleinen Antennenstecker der 3. Generation (I-PEX MHF III, auch als W.FL oder AMC verkauft). Die üblichen Stecker U.FL / MHF I passen nicht darauf. Die rechte Wand hat ein rundes Loch von 6,6 mm für eine Einbaubuchse (RP-SMA oder SMA, Gewinde 1/4"-36). Das Loch liegt 41 mm hinter der Vorderkante der Platine, seine Mitte 8 mm über der Platinenoberseite; die Wand ist 2,2 mm dick. Geeignet ist ein Adapterkabel „MHF III (W.FL) auf RP-SMA-Einbaubuchse“ mit 60 bis 100 mm Länge und eine übliche 2,4-GHz-Antenne mit RP-SMA-Stecker. Das Kabel wird in einem weiten Bogen über die rechte Hälfte der Platine zum Modul gelegt und nicht geknickt; es bleibt von der linken Platinenhälfte mit der S3-Antenne fern. Eine Antenne mit festem Kabel statt der Buchse passt durch dasselbe Loch.
- **USB-C-Buchse J1:** in der Frontwand, bündig mit deren Außenseite. Die Öffnung folgt dem Umriss des Blechgehäuses mit 0,2 mm Spalt. Die untere Hälfte des Ovals ist im Boden, die obere Hälfte im Deckel; zusammen umschließen sie die Buchse vollständig. Eine Rippe vom Deckel liegt auf dem Blech (Spalt 0,29 mm bei der größten Datenblatthöhe), gestufte Blöcke vom Deckel hinter der Buchse nehmen die Steckkraft auf (Spalt 0,25 mm; 0,8 mm über den Anschlusspads, 1,8 mm über den kleinen Bauteilen dahinter). Der Block hinter der Buchse endet 0,3 mm vor dem Elko C5. Der Abstandshalter an H1 hat unter der Lötstelle des vorderen Blechbeins der Buchse eine 1,2 mm tiefe Aussparung.
- **RJ45-Buchse J3:** die Vorderseite der Buchse schließt bündig mit der Außenseite der Frontwand ab, damit die Rastnase des Steckers erreichbar ist. Die Öffnung umschließt den Körper der Buchse mit 0,2 mm Spalt; beide LEDs sind sichtbar. Der untere Teil der Öffnung (bis 7 mm über der Platine) ist im Boden, der obere im Deckel. Neben der Buchse weitet sich die Öffnung gleichmäßig nach innen für die Schirmfedern der Buchse; die Kante ist dort etwa 1 mm tief. Für die beiden Federn oben gibt es zwei Taschen von je 4 mm Breite mit 0,45 mm Spalt an der Vorderseite. Beim Größtmaß der Zeichnung berühren die oberen Federn gerade die Seiten dieser Taschen (gerechnet). Zwei Rippen vom Deckel liegen auf der Oberseite der Buchse (Spalt 0,25 mm; vorn bleiben sie über den Schirmfedern), ein 3 mm dicker Block hinter der Buchse nimmt die Steckkraft auf (Spalt 0,25 mm, 2,8 mm über der Platine, frei von den Bauteilen dahinter). Rippen, Block und Wand bilden einen Rahmen.
- **Taster SW1 (BOOT):** wird mit der Tasterverlängerung durch ein Loch von 5,4 mm im Deckel gedrückt.
- **LED1:** keine Öffnung; bei montiertem Deckel ist die LED nicht sichtbar.
- **Lüftung:** 9 Schlitze von 2 mm im Deckel über dem PoE-Modul und dem Netzwerkteil und 22 Schlitze von 2 × 10 mm in den Wänden, zusammen etwa 690 mm². Kein Schlitz liegt vor der S3-Antenne.

Außenmaße des Gehäuses: 79,8 × 69,6 mm ohne die Wandlaschen und 103,8 × 81,6 mm mit den Wandlaschen. Die Höhe ist 28,6 mm. Die Innenhöhe ist 17 mm über der Platinenoberseite (PoE-Modul bis 13,9 mm, Schirmfedern der RJ45-Buchse bis 15,7 mm).

## Druckstand

| Datei | Druckstand |
|---|---|
| `tbr_v14_base.stl` | Entwurf |
| `tbr_v14_lid.stl` | Entwurf |
| `tbr_v14_plunger.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Verlustleistung im Gehäuse: geschätzt 1,4 W mit PoE und Ethernet (PoE-Modul, W5500, beide Funkmodule auf Empfang), 2,2 W als Reservefall mit WLAN und PoE, 0,9 W bei Versorgung über USB. Ein einfaches Modell (Wärmeübergang durch die Wände, Luftstrom durch die Schlitze, Deckel oben) ergibt innen bei 1,4 W etwa 16 K über der Raumtemperatur, im ungünstigen Fall 24 K; bei 2,2 W 24 K, im ungünstigen Fall 35 K. Ohne die Lüftungsschlitze wären es bei 1,4 W im ungünstigen Fall 38 K. Das Modell ist für das Gehäuse der V1.3.0 gerechnet, das etwa 710 mm² statt etwa 690 mm² Schlitze hat; es wurde nicht wiederholt. Gemessen wurde keine Temperatur. Die Rechnung der Platine lässt im ungünstigen Fall eine Raumtemperatur bis 28 °C zu, mit 15 K Reserve unter den Grenzen der Bauteile. WLAN und Power over Ethernet werden nicht zugleich benutzt.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PETG ist nur für den Betrieb bei Raumtemperatur geeignet, ohne Sonnenlicht und ohne andere Wärmequellen in der Nähe (es wird früher weich).
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung wird stehend gedruckt.
- Schraubdome und die Stützen der Anschlüsse stehen auf der Innenseite der Deckfläche und werden mit dem Deckel gedruckt.
- Die Unterseiten der Stützen liegen auf Schichtgrenzen (Schichthöhe 0,2 mm, erste Schicht 0,25 mm), gezählt von den Schraubdomen. Die gedruckten Spalte über den Anschlüssen entsprechen deshalb dem Modell (0,25 bis 0,30 mm).
- Boden und Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Zwei Hilfsschichten von 0,2 mm über jeder Senkung für einen Schraubenkopf im Boden erlauben den Druck ohne Stützstrukturen.

## Zusammenbau

1. Das Adapterkabel wird auf den Antennenstecker des ESP32-H2-Moduls gesteckt. Der Stecker ist klein; er wird gerade von oben aufgedrückt.
2. Die Platine wird gerade von oben auf die Abstandshalter des Bodens gelegt, ohne Kippen. Die beiden Buchsen liegen dann in den unteren Hälften ihrer Öffnungen.
3. Die Tasterverlängerung wird von innen in ihr Loch im Deckel über SW1 gesteckt. Ihr Bund verhindert, dass sie herausfällt.
4. Die Einbaubuchse des Adapterkabels wird von innen durch das Loch in der rechten Wand des Deckels gesteckt und von außen mit Scheibe und Mutter befestigt.
5. Der Deckel wird gerade von oben über die Platine gesetzt. Das Kabel liegt in einem Bogen über der rechten Hälfte der Platine.
6. 3 Zylinderschrauben M3 × 16 werden von unten durch den Boden und die Platine in die Schraubdome des Deckels geschraubt. Die Schraubenköpfe liegen 0,4 mm tief in den Senkungen des Bodens.
7. Die Antenne wird auf die Buchse geschraubt.
8. Das Gehäuse wird mit den Laschen des Bodens an der Wand befestigt (Löcher 4,5 mm mit Senkung für Senkkopfschrauben mit 4 mm Durchmesser).

Das Gehäuse sollte nicht direkt auf Metall montiert werden, und innerhalb von 15 mm vor der linken Wand (Antenne des ESP32-S3-Moduls) sollten keine Metallteile liegen.

## Bedienung bei montiertem Deckel

- Die USB-C-Buchse und die RJ45-Buchse sind von außen zugänglich.
- Der Taster SW1 (BOOT) wird mit der Tasterverlängerung gedrückt.
- Die Antenne des ESP32-H2-Moduls sitzt außen an der rechten Wand.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`tbr_gehaeuse.scad` enthält das Gehäuse des Thread Border Router V1.4.0 als parametrisches Modell. Die Datei braucht `gehaeuse_lib.scad` und `rahmen_lib.scad` (geschlossene Öffnungen um die Buchsen) im selben Ordner. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Wände und die Stützen der Anschlüsse je Anschlusstyp (XLR, RJ45, USB-C). Die Kommentare in allen drei Dateien sind englisch; einige Bezeichner der Bibliotheken sind deutsch. Die Breite des freien Raums vor der S3-Antenne wird mit der Variablen `s3_clear` eingestellt (15 mm).

Die Variable `part` wählt das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `tbr_v14_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `tbr_v14_lid.stl` |
| `"plunger"` | Tasterverlängerung | `tbr_v14_plunger.stl` |

Der Standardwert `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. Die Befehle für die Kommandozeile stehen in der englischen Fassung oben.

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel und Tasterverlängerung wurden im 3D-Modell gegen die Platine mit allen Bauteilkörpern geprüft: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse ist 0,15 mm (USB-C-Blech), an der RJ45-Buchse 0,20 mm. Der kleinste Abstand zwischen Boden und Deckel ist 0,14 mm. Die Schirmfedern sind mit dem Größtmaß der Zeichnung geprüft.
- Die Platine lässt sich gerade von oben in den Boden legen und der Deckel gerade von oben aufsetzen, ohne Berührung (in Schritten bis 16 mm Höhe geprüft).
- Ein Netzwerkstecker mit Tülle und gedrückter Rastnase, ein USB-C-Stecker und die Einbaubuchse mit Flansch, Mutter und Antennengelenk berühren das Gehäuse nicht. Der Weg der Rastnase ist angenommen.
- Boden und Deckel wurden für eine Düse von 0,4 mm ohne Stützstrukturen geslict.
- Die Bauteilhöhen sind die Größtwerte der Datenblätter.
- Die Lagen der Bauteile und der Bohrungen wurden gegen die Fertigungsdaten dieser Fassung geprüft (Gerber, Stückliste, Bestückungsdatei).

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Fertigungsdaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die Zungen an den Fugen des Bodens sind 0,8 mm dick, und über den beiden Federtaschen der RJ45-Buchse ist die Kante auf 0,6 mm Höhe dünner als 1,2 mm. Ob beides fest genug ist, muss ein Druck zeigen.
- Die Spalte hinter den Anschlüssen beruhen auf den Größtmaßen der Datenblätter; bei kürzeren echten Teilen ist der Spalt größer.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels.
- Die obere Wand steht nur 1,9 mm vom Ende der S3-Antennenfläche entfernt, und die Bodenplatte liegt darunter; beide sind aus Kunststoff. Nur die Wand vor der Antenne wurde abgerückt.
- Die rechte Wand steht direkt am H2-Modul. Das spielt nur eine Rolle, wenn statt des MINI-1U die Variante ESP32-H2-MINI-1 mit eigener Leiterplattenantenne bestückt wird; für diese Variante ist das Gehäuse nicht ausgelegt.
- Die Wärme im Gehäuse ist nur abgeschätzt. Gemessen wurde keine Temperatur.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
