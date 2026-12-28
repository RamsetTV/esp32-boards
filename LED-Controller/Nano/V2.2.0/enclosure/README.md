<a name="enclosure-for-the-led-controller-nano-v22" id="enclosure-for-the-led-controller-nano-v22"></a>

# Enclosure for the LED-Controller Nano V2.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Nano V2.2.0](../README.md). The enclosure consists of a base, a lid and a button extension. The board lies between the base and the lid. The board has two mounting holes in opposite corners. Two screws hold the base, the board and the lid together. In the other two corners the board rests on support posts of the base. The base has two tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `nano_boden_platine_V2.1.0.stl` | 1 | Base. The board lies on its two spacers and two support posts. |
| `nano_deckel_platine_V2.1.0.stl` | 1 | Lid with the screw posts, the support ribs and the openings. |
| `nano_stoessel.stl` | 1 | Button extension. A pin through a hole in the lid that presses the push button SW1. |

The file names are German: `boden` is the base, `deckel` is the lid and `stoessel` is the button extension. The files carry the name `platine_V2.1.0`, because the manufacturing data of this revision have the same positions of all connectors as those of V2.1.0, so that the same files apply.

## Properties of this board revision

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button SW1 (BOOT, also the button for WLED) when the lid is mounted. A collar on the inside prevents it from falling out. The pin protrudes 1 mm from the lid.
- **USB-C socket:** this revision has the shorter USB-C socket (7.35 mm long). Its front face lies 0.16 mm behind the edge of the board and 2.96 mm behind the outer side of the wall. The opening for the USB-C socket is therefore 13.3 mm wide. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification), and the plug reaches into the wall. The overmould of the plug reaches below the top side of the board and touches the edge of the board 0.16 mm before its end position. This is within the tolerance of ±0.2 mm of the specification and is a property of the board, not of the enclosure. The wall of the base below this opening is lower.
- **DC socket:** its front face lies 0.12 mm behind the edge of the board and 2.92 mm behind the outer side of the wall. A round pocket with a diameter of 13 mm passes through the wall in front of the socket. On the inside the lid forms the floor of the pocket. This floor is level with the front face of the socket and has an opening for the socket. The plug can therefore be inserted completely, and it enters the pocket by 2.92 mm. A common DC plug 5.5/2.1 mm with a round grip of up to 12.5 mm diameter seats fully on the socket. Angular adapters with screw terminals do not fit into the pocket. The top of the block that carries the pocket inside the lid is bevelled at 45°, so that it prints without support structures.
- **Walls of the base:** the base has walls below the openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance above the sockets is 0.15 mm.
- **Support posts:** the post next to the DC socket keeps a distance of at least 3.5 mm from the copper of the solder pads of the socket. The socket of this revision lies further inside the board, so that the pads are farther from the post.
- **Ventilation:** the lid has slots above the transistor of the reverse polarity protection. The upper wall and the right wall have further slots.
- **Fuse:** the tallest part is the fuse holder XF-506P with a Mini blade fuse. No drawing of the XF-506P was found; the enclosure assumes the same height as for the XF-505P, whose drawing gives 8.70 mm. With the common length of a Mini blade fuse (16.3 mm) the fuse reaches at most 21.0 mm above the board, so that at least 1.0 mm remains up to the lid.

Outer dimensions of the enclosure: 51.3 × 42.4 mm without the wall tabs and 75.3 mm in width with the wall tabs. The height is 33.6 mm. The inner height is 22 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `nano_boden_platine_V2.1.0.stl` | Design |
| `nano_deckel_platine_V2.1.0.stl` | Design |
| `nano_stoessel.stl` | Design |

No file in this folder is verified by a print.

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

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`nano_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls and support ribs. The comments in both files are in English; the part names are German. The source file also contains the settings for the other board revisions of the Nano. They are not needed for this revision.

The variable `teil` at the top of `nano_gehaeuse.scad` selects the part: `"boden"` (base), `"deckel"` (lid) or `"stoessel"` (button extension). The default `"alles"` shows an overview of the parts and is not intended for printing. The variable `platine` selects the board revision. For this revision `"V2.2"` is used (the parts are the same as for `"V2.1"`, which is why the files carry the name `platine_V2.1.0`).

Commands for the command line, one for each print file:

```
openscad -o nano_boden_platine_V2.1.0.stl -D "teil=\"boden\"" -D "platine=\"V2.2\"" nano_gehaeuse.scad
openscad -o nano_deckel_platine_V2.1.0.stl -D "teil=\"deckel\"" -D "platine=\"V2.2\"" nano_gehaeuse.scad
openscad -o nano_stoessel.stl -D "teil=\"stoessel\"" nano_gehaeuse.scad
```

The lid is generated in the orientation for printing.

</details>

## Known limitations

- No file in this folder is verified by a print. All files have the status design (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board.
- The plug of the DC socket enters the pocket in the wall by 2.92 mm. Plugs with a grip wider than 12.5 mm do not fit into the pocket. This also applies to square adapters with screw terminals (about 13.3 × 11.6 mm).
- The USB-C plug reaches 2.96 mm into the opening of the wall. The opening (13.3 mm) takes plugs with an overmould of up to 12.35 × 6.5 mm. The overmould touches the edge of the board 0.16 mm before its end position.
- The fuse holder XF-506P is assumed to have the same height as the XF-505P. The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). Neither was measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

<a name="overview-of-the-board-family" id="overview-of-the-board-family"></a>

<details>
<summary><b>Overview of the board family</b></summary>

The page [`enclosure/`](../../enclosure/README.md) of the board family lists the enclosures of all revisions of the LED-Controller Nano with a link to the folder of each revision.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-led-controller-nano-v22" id="gehäuse-für-den-led-controller-nano-v22"></a>

# Gehäuse für den LED-Controller Nano V2.2.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [LED-Controller Nano V2.2.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einem Deckel und einer Tasterverlängerung. Die Platine liegt zwischen Boden und Deckel. Die Platine hat zwei Befestigungslöcher in gegenüberliegenden Ecken. Zwei Schrauben halten Boden, Platine und Deckel zusammen. In den beiden anderen Ecken liegt die Platine auf Stützpfosten des Bodens auf. Der Boden hat zwei Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `nano_boden_platine_V2.1.0.stl` | 1 | Boden. Die Platine liegt auf seinen zwei Abstandshaltern und zwei Stützpfosten. |
| `nano_deckel_platine_V2.1.0.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. |
| `nano_stoessel.stl` | 1 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel, der den Taster SW1 drückt. |

In den Dateinamen bedeutet `boden` den Boden, `deckel` den Deckel und `stoessel` die Tasterverlängerung. Die Dateien tragen den Namen `platine_V2.1.0`, weil die Fertigungsdaten dieser Fassung dieselbe Lage aller Anschlüsse haben wie die der V2.1.0; es gelten deshalb dieselben Dateien.

## Eigenschaften dieser Fassung der Platine

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel führt. Er dient dazu, bei aufgesetztem Deckel den Taster SW1 (BOOT, zugleich Taster für WLED) zu drücken. Ein Kragen auf der Innenseite verhindert, dass er herausfällt. Der Stift ragt 1 mm aus dem Deckel heraus.
- **USB-C-Buchse:** Diese Fassung hat die kürzere USB-C-Buchse (7,35 mm lang). Ihre Vorderseite liegt 0,16 mm hinter dem Rand der Platine und 2,96 mm hinter der Außenseite der Wand. Die Öffnung für die USB-C-Buchse ist deshalb 13,3 mm breit. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation), und der Stecker reicht in die Wand hinein. Die Umspritzung des Steckers reicht unter die Oberseite der Platine und berührt den Rand der Platine 0,16 mm vor der Endlage. Das liegt innerhalb der Toleranz von ±0,2 mm der Spezifikation und ist eine Eigenschaft der Platine, nicht des Gehäuses. Die Mauer des Bodens unter dieser Öffnung ist niedriger.
- **DC-Buchse:** Ihre Vorderseite liegt 0,12 mm hinter dem Rand der Platine und 2,92 mm hinter der Außenseite der Wand. Eine runde Tasche mit 13 mm Durchmesser führt vor der Buchse durch die Wand. Auf der Innenseite bildet der Deckel den Boden der Tasche. Dieser Boden liegt auf Höhe der Vorderseite der Buchse und hat eine Öffnung für die Buchse. Der Stecker kann deshalb ganz eingesteckt werden, und er taucht 2,92 mm in die Tasche ein. Ein üblicher DC-Stecker 5,5/2,1 mm mit einem runden Griff bis 12,5 mm Durchmesser sitzt ganz auf der Buchse. Eckige Adapter mit Schraubklemmen passen nicht in die Tasche. Die Oberseite des Blocks, der die Tasche im Deckel trägt, ist mit 45° abgeschrägt, sodass sie ohne Stützstrukturen gedruckt werden kann.
- **Mauern des Bodens:** Der Boden hat unter den Öffnungen des Deckels Mauern. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse, eine Rippe bis auf die USB-C-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.
- **Stützpfosten:** Der Pfosten neben der DC-Buchse hält mindestens 3,5 mm Abstand vom Kupfer der Lötflächen der Buchse. Die Buchse dieser Fassung sitzt weiter innen auf der Platine, sodass die Lötflächen weiter vom Pfosten entfernt sind.
- **Lüftung:** Der Deckel hat Schlitze über dem Transistor des Verpolungsschutzes. Die obere und die rechte Wand haben weitere Schlitze.
- **Sicherung:** Das höchste Bauteil ist der Sicherungshalter XF-506P mit einer Mini-Flachsicherung. Für den XF-506P wurde keine Zeichnung gefunden; das Gehäuse nimmt dieselbe Höhe an wie für den XF-505P, dessen Zeichnung 8,70 mm angibt. Mit der üblichen Länge einer Mini-Flachsicherung (16,3 mm) reicht die Sicherung höchstens 21,0 mm über die Platine, sodass bis zum Deckel mindestens 1,0 mm bleibt.

Außenmaße des Gehäuses: 51,3 × 42,4 mm ohne die Wandlaschen und 75,3 mm Breite mit den Wandlaschen. Die Höhe beträgt 33,6 mm. Die Innenhöhe beträgt 22 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `nano_boden_platine_V2.1.0.stl` | Entwurf |
| `nano_deckel_platine_V2.1.0.stl` | Entwurf |
| `nano_stoessel.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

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

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`nano_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch. Die Quelldatei enthält auch die Einstellungen für die anderen Fassungen des Nano. Sie werden für diese Fassung nicht gebraucht.

Die Variable `teil` am Anfang von `nano_gehaeuse.scad` legt das Teil fest: `"boden"`, `"deckel"` oder `"stoessel"`. Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. Die Variable `platine` legt die Fassung der Platine fest. Für diese Fassung wird `"V2.2"` verwendet (die Teile sind dieselben wie bei `"V2.1"`; deshalb tragen die Dateien den Namen `platine_V2.1.0`).

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o nano_boden_platine_V2.1.0.stl -D "teil=\"boden\"" -D "platine=\"V2.2\"" nano_gehaeuse.scad
openscad -o nano_deckel_platine_V2.1.0.stl -D "teil=\"deckel\"" -D "platine=\"V2.2\"" nano_gehaeuse.scad
openscad -o nano_stoessel.stl -D "teil=\"stoessel\"" nano_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft. Alle Dateien haben den Status Entwurf (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Der Stecker der DC-Buchse 2,92 mm in die Tasche der Wand ein. Stecker mit einem Griff über 12,5 mm Durchmesser passen nicht in die Tasche. Das gilt auch für eckige Adapter mit Schraubklemmen (etwa 13,3 × 11,6 mm).
- Der USB-C-Stecker 2,96 mm in die Öffnung der Wand hinein. Die Öffnung (13,3 mm) nimmt Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf. Die Umspritzung stößt 0,16 mm vor ihrer Endlage an die Platinenkante.
- Für den Sicherungshalter XF-506P ist dieselbe Höhe wie für den XF-505P angenommen. Die Höhe einer Mini-Flachsicherung im Halter stammt aus der üblichen Länge dieser Sicherungen (16,3 mm). Beides wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controllers Nano mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
