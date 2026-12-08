# Enclosure for the LED-Controller Nano

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the files for a 3D-printed enclosure for the [LED-Controller Nano](../README.md). The enclosure consists of a base, a lid and a button extension. The board lies between the base and the lid. The board has two mounting holes in opposite corners. Two screws hold the base, the board and the lid together. In the other two corners the board rests on support posts of the base. The base has two tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revisions they belong to. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

## Files for each board revision

| Board revision | Base | Lid | Further parts |
|---|---|---|---|
| V2.1, V2.2, V2.3 | `nano_boden_platine_V2.1.stl` | `nano_deckel_platine_V2.1.stl` | `nano_stoessel.stl` |
| V2.4 | `nano_boden_platine_V2.1.stl` | `nano_deckel_platine_V2.4.stl` | `nano_stoessel.stl` |
| V2.5 | `nano_boden_platine_V2.5.stl` | `nano_deckel_platine_V2.5.stl` | `nano_stoessel.stl` |

The file names are German: `boden` is the base, `deckel` is the lid and `stoessel` is the button extension. `platine_V2.1` names the board revision for which the file was made.

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button SW1 (BOOT, also the button for WLED) when the lid is mounted. A collar on the inside prevents it from falling out. The pin protrudes 1 mm from the lid.
- **V2.4:** this revision has the shorter USB-C socket (7.35 mm instead of 10.0 mm). Its front face lies 0.16 mm behind the edge of the board and 2.96 mm behind the outer side of the wall. The opening for the USB-C socket is therefore 13.3 mm wide. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification), and the plug reaches into the wall. The overmould of the plug reaches below the top side of the board and touches the edge of the board 0.16 mm before its end position. This is within the tolerance of ±0.2 mm of the specification and is a property of the board, not of the enclosure. The wall of the base below this opening is lower. The DC socket is at the same position as on V2.5.
- **V2.1 to V2.3:** the USB-C socket is the same as on V2.4. The DC socket lies 2.77 mm further inside. Its front face lies 0.12 mm behind the edge of the board and 2.92 mm behind the outer side of the wall. A round pocket with a diameter of 13 mm passes through the wall in front of the socket. On the inside the lid forms the floor of the pocket. This floor is level with the front face of the socket and has an opening for the socket. The plug can therefore be inserted completely, and it enters the pocket by 2.92 mm. A common DC plug 5.5/2.1 mm with a round grip of up to 12.5 mm diameter seats fully on the socket. Angular adapters with screw terminals do not fit into the pocket. The top of the block that carries the pocket inside the lid is bevelled at 45°, so that it prints without support structures. The base is the same file as for V2.4.

The assignment follows from the manufacturing data in this repository: V2.1, V2.2 and V2.3 have the same positions of all connectors.

Properties of the files for V2.5 (the files for V2.1 to V2.4 differ only in the points listed above):

- **Connector side:** the lower wall has one common opening for the USB-C socket and the output terminal and one opening for the DC socket. The front face of the DC socket lies 0.15 mm behind the outer side of the wall, and the front face of the USB-C socket lies 0.08 mm behind it. The plugs remain outside the enclosure. In the area of the USB-C socket the opening is only as large as its metal shell.
- **Walls of the base:** the base has walls below the openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance above the sockets is 0.15 mm.
- **Support posts:** the post next to the DC socket keeps a distance of 1.6 mm from the copper of the solder pads of the socket.
- **Ventilation:** the lid has slots above the transistor of the reverse polarity protection. The upper wall and the right wall have further slots.

Outer dimensions of the enclosure: 51.3 × 42.4 mm without the wall tabs and 75.3 mm in width with the wall tabs. The height is 33.6 mm. The inner height is 22 mm above the top side of the board. The tallest part is the fuse holder XF-506P with a Mini blade fuse. No drawing of the XF-506P was found; the enclosure assumes the same height as for the XF-505P, whose drawing gives 8.70 mm. With the common length of a Mini blade fuse (16.3 mm) the fuse reaches at most 21.0 mm above the board, so that at least 1.0 mm remains up to the lid.

## Print status

| File | Print status |
|---|---|
| `nano_boden_platine_V2.1.stl` | Design |
| `nano_deckel_platine_V2.1.stl` | Design |
| `nano_deckel_platine_V2.4.stl` | Design |
| `nano_boden_platine_V2.5.stl` | Design |
| `nano_deckel_platine_V2.5.stl` | Design |
| `nano_stoessel.stl` | Design |

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The button extension is printed standing upright.
- The base and the lid are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the two spacers and the two support posts of the base.
2. The button extension is inserted from the inside into its hole in the lid. Its collar prevents it from falling out.
3. The lid is placed over the board from above.
4. Two socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the two mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
5. The assembled enclosure is fastened to the wall with the two tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

## Operation with the lid mounted

- The push button SW1 is pressed with the button extension.
- The lid has three holes for a screwdriver above the screws of the output terminal.
- The USB-C socket of the board is accessible from outside.

## OpenSCAD source files

`nano_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls and support ribs. The comments in both files are in English; the part names are German.

The variable `teil` at the top of `nano_gehaeuse.scad` selects the part: `"boden"` (base), `"deckel"` (lid) or `"stoessel"` (button extension). The default `"alles"` shows an overview of the parts and is not intended for printing. The variable `platine` selects the board revision: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"` or `"V2.5"` (default). V2.2 and V2.3 give the same parts as V2.1.

Example for the command line:

```
openscad -o nano_deckel_platine_V2.4.stl -D "teil=\"deckel\"" -D "platine=\"V2.4\"" nano_gehaeuse.scad
```

The lid is generated in the orientation for printing.

## Known limitations

- All files have the status design (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board.
- On V2.1 to V2.3 the plug of the DC socket enters the pocket in the wall by 2.92 mm. Plugs with a grip wider than 12.5 mm do not fit into the pocket. This also applies to square adapters with screw terminals (about 13.3 × 11.6 mm).
- On V2.1 to V2.4 the USB-C plug reaches 2.96 mm into the opening of the wall. The opening (13.3 mm) takes plugs with an overmould of up to 12.35 × 6.5 mm. The overmould touches the edge of the board 0.16 mm before its end position (see V2.4 above).
- The fuse holder XF-506P is assumed to have the same height as the XF-505P. The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). Neither was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Nano

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [LED-Controller Nano](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einem Deckel und einer Tasterverlängerung. Die Platine liegt zwischen Boden und Deckel. Die Platine hat zwei Befestigungslöcher in gegenüberliegenden Ecken. Zwei Schrauben halten Boden, Platine und Deckel zusammen. In den beiden anderen Ecken liegt die Platine auf Stützen des Bodens auf. Der Boden hat zwei Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die zugehörigen Fassungen der Platine den Status Entwurf. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel | Weitere Teile |
|---|---|---|---|
| V2.1, V2.2, V2.3 | `nano_boden_platine_V2.1.stl` | `nano_deckel_platine_V2.1.stl` | `nano_stoessel.stl` |
| V2.4 | `nano_boden_platine_V2.1.stl` | `nano_deckel_platine_V2.4.stl` | `nano_stoessel.stl` |
| V2.5 | `nano_boden_platine_V2.5.stl` | `nano_deckel_platine_V2.5.stl` | `nano_stoessel.stl` |

In den Dateinamen bedeutet `boden` den Boden, `deckel` den Deckel und `stoessel` die Tasterverlängerung. `platine_V2.1` nennt die Fassung der Platine, für die die Datei erstellt wurde.

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel reicht. Mit ihm wird bei montiertem Deckel der Taster SW1 (BOOT, zugleich Taster für WLED) gedrückt. Ein Kragen auf der Innenseite verhindert, dass er herausfällt. Der Stift steht 1 mm aus dem Deckel heraus.
- **V2.4:** Diese Fassung hat die kürzere USB-C-Buchse (7,35 mm statt 10,0 mm). Ihre Vorderseite liegt 0,16 mm hinter der Platinenkante und 2,96 mm hinter der Außenseite der Wand. Die Öffnung für die USB-C-Buchse ist deshalb 13,3 mm breit. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation), und der Stecker reicht in die Wand hinein. Die Umspritzung des Steckers reicht unter die Oberseite der Platine und stößt 0,16 mm vor ihrer Endlage an die Platinenkante. Das liegt innerhalb der Toleranz von ±0,2 mm der Spezifikation und ist eine Eigenschaft der Platine, nicht des Gehäuses. Die Mauer des Bodens unter dieser Öffnung ist niedriger. Die DC-Buchse liegt an derselben Stelle wie auf der V2.5.
- **V2.1 bis V2.3:** Die USB-C-Buchse ist dieselbe wie auf der V2.4. Die DC-Buchse liegt 2,77 mm weiter innen. Ihre Vorderseite liegt 0,12 mm hinter der Platinenkante und 2,92 mm hinter der Außenseite der Wand. Vor der Buchse führt eine runde Tasche mit 13 mm Durchmesser durch die Wand. Innen bildet der Deckel den Boden der Tasche. Dieser Boden liegt auf Höhe der Vorderseite der Buchse und hat eine Öffnung für die Buchse. Der Stecker kann deshalb ganz eingesteckt werden, und er taucht 2,92 mm in die Tasche ein. Ein üblicher DC-Stecker 5,5/2,1 mm mit einem runden Griff bis 12,5 mm Durchmesser sitzt ganz auf der Buchse. Eckige Adapter mit Schraubklemmen passen nicht in die Tasche. Die Oberseite des Blocks, der die Tasche im Deckel trägt, ist unter 45° abgeschrägt, damit er ohne Stützstrukturen druckbar ist. Der Boden des Gehäuses ist dieselbe Datei wie für V2.4.

Die Zuordnung ergibt sich aus den Fertigungsdaten in diesem Repository: V2.1, V2.2 und V2.3 haben dieselbe Lage aller Anschlüsse.

Eigenschaften der Dateien für V2.5 (die Dateien für V2.1 bis V2.4 unterscheiden sich nur in den oben genannten Punkten):

- **Anschlussseite:** Die untere Wand hat eine gemeinsame Öffnung für die USB-C-Buchse und die Ausgangsklemme und eine Öffnung für die DC-Buchse. Die Vorderseite der DC-Buchse liegt 0,15 mm hinter der Außenseite der Wand, die Vorderseite der USB-C-Buchse 0,08 mm. Die Stecker bleiben außerhalb des Gehäuses. Im Bereich der USB-C-Buchse ist die Öffnung nur so groß wie ihr Blechgehäuse.
- **Mauern des Bodens:** Der Boden hat unter den Öffnungen des Deckels Mauern. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse, eine Rippe bis auf die USB-C-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.
- **Stützen:** Die Stütze neben der DC-Buchse hält 1,6 mm Abstand zum Kupfer der Lötflächen der Buchse.
- **Lüftung:** Der Deckel hat Schlitze über dem Transistor des Verpolungsschutzes. Die obere und die rechte Wand haben weitere Schlitze.

Außenmaße des Gehäuses: 51,3 × 42,4 mm ohne die Wandlaschen und 75,3 mm Breite mit den Wandlaschen. Die Höhe beträgt 33,6 mm. Die Innenhöhe beträgt 22 mm über der Oberseite der Platine. Das höchste Bauteil ist der Sicherungshalter XF-506P mit einer Mini-Flachsicherung. Für den XF-506P wurde keine Zeichnung gefunden; das Gehäuse nimmt dieselbe Höhe an wie für den XF-505P, dessen Zeichnung 8,70 mm nennt. Mit der üblichen Länge einer Mini-Flachsicherung (16,3 mm) reicht die Sicherung höchstens 21,0 mm über die Platine, sodass bis zum Deckel mindestens 1,0 mm bleibt.

## Druckstand

| Datei | Druckstand |
|---|---|
| `nano_boden_platine_V2.1.stl` | Entwurf |
| `nano_deckel_platine_V2.1.stl` | Entwurf |
| `nano_deckel_platine_V2.4.stl` | Entwurf |
| `nano_boden_platine_V2.5.stl` | Entwurf |
| `nano_deckel_platine_V2.5.stl` | Entwurf |
| `nano_stoessel.stl` | Entwurf |

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Die Tasterverlängerung wird stehend gedruckt.
- Der Boden und der Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die beiden Abstandshalter und die beiden Stützen des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel gesteckt. Ihr Kragen verhindert, dass sie herausfällt.
3. Der Deckel wird von oben über die Platine gesetzt.
4. Zwei Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den beiden Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
5. Das zusammengebaute Gehäuse wird mit den beiden Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

## Bedienung bei montiertem Deckel

- Der Taster SW1 wird mit der Tasterverlängerung gedrückt.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemme.
- Die USB-C-Buchse der Platine ist von außen zugänglich.

## OpenSCAD-Quelldateien

`nano_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Die Variable `teil` am Anfang von `nano_gehaeuse.scad` legt das Teil fest: `"boden"`, `"deckel"` oder `"stoessel"`. Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. Die Variable `platine` legt die Fassung der Platine fest: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"` oder `"V2.5"` (Vorgabe). V2.2 und V2.3 ergeben dieselben Teile wie V2.1.

Beispiel für die Kommandozeile:

```
openscad -o nano_deckel_platine_V2.4.stl -D "teil=\"deckel\"" -D "platine=\"V2.4\"" nano_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt.

## Bekannte Grenzen

- Alle Dateien haben den Status Entwurf (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Bei V2.1 bis V2.3 taucht der Stecker der DC-Buchse 2,92 mm in die Tasche der Wand ein. Stecker mit einem Griff über 12,5 mm Durchmesser passen nicht in die Tasche. Das gilt auch für eckige Adapter mit Schraubklemmen (etwa 13,3 × 11,6 mm).
- Bei V2.1 bis V2.4 reicht der USB-C-Stecker 2,96 mm in die Öffnung der Wand hinein. Die Öffnung (13,3 mm) nimmt Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf. Die Umspritzung stößt 0,16 mm vor ihrer Endlage an die Platinenkante (siehe V2.4 oben).
- Für den Sicherungshalter XF-506P ist dieselbe Höhe wie für den XF-505P angenommen. Die Höhe einer Mini-Flachsicherung im Halter stammt aus der üblichen Länge dieser Sicherungen (16,3 mm). Beides wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
