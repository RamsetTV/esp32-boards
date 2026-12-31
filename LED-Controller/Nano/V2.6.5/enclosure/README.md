# Enclosure for the LED-Controller Nano V2.6.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**The openings of this enclosure enclose the connectors.** It is based on the enclosure of [V2.6.4](../../V2.6.4/enclosure/README.md). Outline, mounting holes and connectors of the board are the same as in V2.6.4. Two details are different: the sill below the output terminal is 0.4 mm lower, and the joint between base and lid has a step in the four rounded corners. The base and the lid of this revision belong together; they are not combined with parts of earlier revisions.<br>
*Die Öffnungen dieses Gehäuses umschließen die Anschlüsse. Grundlage ist das Gehäuse der V2.6.4. Zwei Einzelheiten sind anders: Die Schwelle unter der Ausgangsklemme ist 0,4 mm niedriger, und die Fuge zwischen Boden und Deckel hat in den vier runden Ecken eine Stufe. Boden und Deckel dieser Fassung gehören zusammen und werden nicht mit Teilen früherer Fassungen kombiniert.*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Nano V2.6.5](../README.md). The enclosure consists of a base, a lid and a button extension. The board lies between the base and the lid. The board has two mounting holes in opposite corners. Two screws hold the base, the board and the lid together. In the other two corners the board rests on support posts of the base. The base has two tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

<p>
  <img src="LED-Controller-Nano_V2.6.5_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Nano V2.6.5, lid semi-transparent" width="49%">
  <img src="LED-Controller-Nano_V2.6.5_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Nano V2.6.5, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="LED-Controller-Nano_V2.6.5_enclosure_3d.png" alt="Exploded view of the enclosure parts for the LED-Controller Nano V2.6.5" width="640">

*Exploded view: lid, board and base, rendered from the print files of this folder and from the manufacturing data of the board. The button extension sits in the lid.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `nano_base.stl` | 1 | Base. The board lies on its two spacers and two support posts. |
| `nano_lid.stl` | 1 | Lid with the screw posts, the support ribs and the openings. |
| `nano_plunger.stl` | 1 | Button extension. A pin through a hole in the lid that presses the push button SW1. |

## Properties of this board revision

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button SW1 (BOOT, also the button for WLED) when the lid is mounted. A collar on the inside prevents it from falling out. The pin protrudes 1 mm from the lid.
- **Connector side:** the lower half of each opening is in the base and the upper half is in the lid. The clearance around the USB-C socket and the DC socket is 0.2 mm (0.1 mm below the DC socket). Below the output terminal the base has a sill that ends 0.6 mm above the top side of the board, just below the wires. The openings of the lid are open downwards: the lid can be removed while the wires and plugs of this side are connected. The front face of the DC socket lies 0.15 mm behind the outer side of the wall, and the front face of the USB-C socket lies 0.08 mm behind it. The plugs remain outside the enclosure.
- **Walls of the base:** the walls of the base below the connectors reach up to the joint with the lid. They cover the edge and the bottom side of the board and the solder joints. The board is placed into the base straight from above.
- **Joint between base and lid:** a rim of the base stands inside the wall of the lid. In the four rounded corners the base also has a step, 0.6 mm high with a slope of 45°, and the lid has the matching recess. The step covers the joint in the corners up to 0.6 mm from the outer side.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance above the sockets is 0.15 mm.
- **Support posts:** the post next to the DC socket keeps a distance of 1.6 mm from the copper of the solder pads of the socket.
- **Ventilation:** the lid has slots above the transistor of the reverse polarity protection. The upper wall and the right wall have further slots.
- **Fuse:** the tallest part is the fuse holder XF-506P with a Mini blade fuse. No drawing of the XF-506P was found; the enclosure assumes the same height as for the XF-505P, whose drawing gives 8.70 mm. With the common length of a Mini blade fuse (16.3 mm) the fuse reaches at most 21.0 mm above the board, so that at least 1.0 mm remains up to the lid.

Outer dimensions of the enclosure: 51.3 × 42.4 mm without the wall tabs and 75.3 mm in width with the wall tabs. The height is 33.6 mm. The inner height is 22 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `nano_base.stl` | Design |
| `nano_lid.stl` | Design |
| `nano_plunger.stl` | Design |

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
- The fuse is reachable when the lid is removed. The wires and plugs of the connector side can stay connected.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`nano_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` and `rahmen_lib.scad` in the same folder. `rahmen_lib.scad` contains the closed frames around the connectors, `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and support ribs. The comments, the names of the modules and variables and the values of the variables are in English. The source file also contains the settings for the other board revisions of the Nano. They are not needed for this revision.

The variable `part` at the top of `nano_gehaeuse.scad` selects the part: `"base"` (base), `"lid"` (lid) or `"plunger"` (button extension). The default `"all"` shows an overview of the parts and is not intended for printing. The variable `board` selects the board revision. For this revision `"V2.6"` is used; it gives the same parts as `"V2.5"`, because the positions of the connectors and of the button are unchanged.

Commands for the command line, one for each print file:

```
openscad -o nano_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" nano_gehaeuse.scad
openscad -o nano_lid.stl -D "part=\"lid\"" -D "board=\"V2.6\"" nano_gehaeuse.scad
openscad -o nano_plunger.stl -D "part=\"plunger\"" nano_gehaeuse.scad
```

The lid is generated in the orientation for printing.

</details>

## Known limitations

- No file in this folder is verified by a print. All files have the status design (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board.
- The clearance of 0.2 mm around the connectors is a nominal value. It was not tried with a print.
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

# Gehäuse für den LED-Controller Nano V2.6.5

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [LED-Controller Nano V2.6.5](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einem Deckel und einer Tasterverlängerung. Die Platine liegt zwischen Boden und Deckel. Die Platine hat zwei Befestigungslöcher in gegenüberliegenden Ecken. Zwei Schrauben halten Boden, Platine und Deckel zusammen. In den beiden anderen Ecken liegt die Platine auf Stützpfosten des Bodens auf. Der Boden hat zwei Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind nicht durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

<p>
  <img src="LED-Controller-Nano_V2.6.5_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Nano V2.6.5, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Nano_V2.6.5_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Nano V2.6.5, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="LED-Controller-Nano_V2.6.5_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für LED-Controller Nano V2.6.5" width="640">

*Explosionsansicht: Deckel, Platine und Boden, gerendert aus den Druckdateien dieses Ordners und aus den Fertigungsdaten der Platine. Die Tasterverlängerung steckt im Deckel.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `nano_base.stl` | 1 | Boden. Die Platine liegt auf seinen zwei Abstandshaltern und zwei Stützpfosten. |
| `nano_lid.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. |
| `nano_plunger.stl` | 1 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel, der den Taster SW1 drückt. |

## Eigenschaften dieser Fassung der Platine

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel führt. Er dient dazu, bei aufgesetztem Deckel den Taster SW1 (BOOT, zugleich Taster für WLED) zu drücken. Ein Kragen auf der Innenseite verhindert, dass er herausfällt. Der Stift ragt 1 mm aus dem Deckel heraus.
- **Anschlussseite:** Die untere Hälfte jeder Öffnung liegt im Boden, die obere Hälfte im Deckel. Um die USB-C-Buchse und die DC-Buchse bleiben 0,2 mm Luft (unter der DC-Buchse 0,1 mm). Unter der Ausgangsklemme hat der Boden eine Schwelle; sie endet 0,6 mm über der Oberseite der Platine, knapp unter den Leitungen. Die Öffnungen des Deckels sind nach unten offen: Der Deckel lässt sich abnehmen, während die Leitungen und Stecker dieser Seite angeschlossen sind. Die Vorderseite der DC-Buchse liegt 0,15 mm hinter der Außenseite der Wand, die Vorderseite der USB-C-Buchse 0,08 mm. Die Stecker bleiben außerhalb des Gehäuses.
- **Mauern des Bodens:** Die Mauern des Bodens unter den Anschlüssen reichen bis zur Fuge mit dem Deckel. Sie verdecken den Rand und die Unterseite der Platine und die Lötstellen. Die Platine wird gerade von oben in den Boden gelegt.
- **Fuge zwischen Boden und Deckel:** Ein Rand des Bodens steht innen an der Wand des Deckels. In den vier runden Ecken hat der Boden zusätzlich eine Stufe, 0,6 mm hoch mit 45° Schräge, und der Deckel die passende Aussparung. Die Stufe verdeckt die Fuge in den Ecken bis 0,6 mm vor der Außenseite.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse, eine Rippe bis auf die USB-C-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.
- **Stützpfosten:** Der Pfosten neben der DC-Buchse hält 1,6 mm Abstand vom Kupfer der Lötflächen der Buchse.
- **Lüftung:** Der Deckel hat Schlitze über dem Transistor des Verpolungsschutzes. Die obere und die rechte Wand haben weitere Schlitze.
- **Sicherung:** Das höchste Bauteil ist der Sicherungshalter XF-506P mit einer Mini-Flachsicherung. Für den XF-506P wurde keine Zeichnung gefunden; das Gehäuse nimmt dieselbe Höhe an wie für den XF-505P, dessen Zeichnung 8,70 mm angibt. Mit der üblichen Länge einer Mini-Flachsicherung (16,3 mm) reicht die Sicherung höchstens 21,0 mm über die Platine, sodass bis zum Deckel mindestens 1,0 mm bleibt.

Außenmaße des Gehäuses: 51,3 × 42,4 mm ohne die Wandlaschen und 75,3 mm Breite mit den Wandlaschen. Die Höhe beträgt 33,6 mm. Die Innenhöhe beträgt 22 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `nano_base.stl` | Entwurf |
| `nano_lid.stl` | Entwurf |
| `nano_plunger.stl` | Entwurf |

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
- Die Sicherung ist bei abgenommenem Deckel erreichbar. Die Leitungen und Stecker der Anschlussseite können angeschlossen bleiben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`nano_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` und `rahmen_lib.scad` im selben Ordner. `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse, `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Quelldatei enthält auch die Einstellungen für die anderen Fassungen des Nano. Sie werden für diese Fassung nicht gebraucht.

Die Variable `part` am Anfang von `nano_gehaeuse.scad` legt das Teil fest: `"base"`, `"lid"` oder `"plunger"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. Die Variable `board` legt die Fassung der Platine fest. Für diese Fassung wird `"V2.6"` verwendet; es ergibt dieselben Teile wie `"V2.5"`, weil die Lage der Anschlüsse und des Tasters unverändert ist.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o nano_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" nano_gehaeuse.scad
openscad -o nano_lid.stl -D "part=\"lid\"" -D "board=\"V2.6\"" nano_gehaeuse.scad
openscad -o nano_plunger.stl -D "part=\"plunger\"" nano_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft. Alle Dateien haben den Status Entwurf (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die 0,2 mm Luft um die Anschlüsse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Für den Sicherungshalter XF-506P ist dieselbe Höhe wie für den XF-505P angenommen. Die Höhe einer Mini-Flachsicherung im Halter stammt aus der üblichen Länge dieser Sicherungen (16,3 mm). Beides wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controllers Nano mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
