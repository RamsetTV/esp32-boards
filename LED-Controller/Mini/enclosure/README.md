# Enclosure for the LED-Controller Mini

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the files for a 3D-printed enclosure for the [LED-Controller Mini](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall. A plug closes the opening for pin header J11 when J11 is not used.

**Prototype, work in progress.** All files in this folder have the status design, like the board revisions they belong to. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

## Files for each board revision

| Board revision | Base | Lid | Further parts |
|---|---|---|---|
| V2.1, V2.2, V2.3 | `mini_boden_platine_V2.1.stl` | `mini_deckel_platine_V2.1.stl` | optional: `mini_stopfen.stl` |
| V2.4 | `mini_boden_platine_V2.1.stl` | `mini_deckel_platine_V2.4.stl` | optional: `mini_stopfen.stl` |
| V2.5 | `mini_boden_platine_V2.5.stl` | `mini_deckel_platine_V2.5.stl` | optional: `mini_stopfen.stl` |
| V2.6 | `mini_boden_platine_V2.5.stl` | `mini_deckel_platine_V2.6.stl` | optional: `mini_stopfen.stl` |

The file names are German: `boden` is the base, `deckel` is the lid and `stopfen` is the plug. `platine_V2.1` names the board revision for which the file was made.

The sets of files differ in the following points:

- **Plug:** the plug closes the opening for pin header J11 in the left wall when J11 is not used. This opening has the same dimensions in all lids.
- **V2.5 and V2.6:** the base is the same file. On V2.6 the microphone connectors J8 and J9 are moved by 3.81 mm. The sound opening of the lid for V2.6 is moved by the same distance. Its centre is at x = 31.75 mm instead of 27.94 mm.
- **V2.4:** this revision has the shorter USB-C socket (7.35 mm instead of 10.0 mm). Its front face lies 2.55 mm behind the outer side of the wall. The opening for the USB-C socket is therefore 13.3 mm wide. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification), and the plug reaches into the wall. The wall of the base below this opening is lower. The DC socket is at the same position as on V2.5.
- **V2.1 to V2.3:** the USB-C socket is the same as on V2.4. The DC socket lies 1.25 mm further inside. Its front face lies 1.40 mm behind the outer side of the wall. Around the socket the wall has a round recess with a diameter of 13 mm and a depth of 1.40 mm. The floor of the recess is level with the front face of the socket, so that the plug can be inserted completely. The plug enters the recess by 1.40 mm. A common DC plug 5.5/2.1 mm with a round grip of up to 12.5 mm diameter seats fully on the socket. Angular adapters with screw terminals do not fit into the recess. The base is the same file as for V2.4.

The assignment follows from the manufacturing data in this repository: V2.1, V2.2 and V2.3 have the same positions of all connectors.

Properties of the files for V2.5 and V2.6 (the files for V2.1 to V2.4 differ only in the points listed above):

- **Connector side:** the lower wall has one opening for the two output terminals, one common opening for the input terminal and the DC socket, and one opening for the USB-C socket. The front face of the DC socket lies 0.15 mm behind the outer side of the wall, and the front face of the USB-C socket lies 0.08 mm behind it. The plugs remain outside the enclosure. The opening for the USB-C socket is only as large as its metal shell.
- **Left wall:** an opening for the cable to pin header J11 (17 mm wide, up to 18 mm above the top side of the board). According to the datasheet the pins of J11 end 8.5 mm above the board. A common jumper wire plug (housing about 14 mm long) ends about 16.5 mm above the board. Up to the lid (22 mm) 5.5 mm remain for the bend of the cable. Between J11 and the opening there are only flat SMD parts.
- **Walls of the base:** the base has walls below all openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance above the sockets is 0.15 mm.
- **Upper wall:** one window for the infrared receiver in socket J4 and one opening for the slide switch SW1 and the push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET).
- **Ventilation:** the lid has slots above the reverse polarity protection, the main fuse and the measuring resistor, above the electrolytic capacitors and above the 5 V converter. The upper wall, the left wall and the right wall have further slots.

Outer dimensions of the enclosure: 99.6 × 66.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 33.6 mm. The inner height is 22 mm above the top side of the board. The tallest parts are the fuse holders with a Mini blade fuse. According to the drawing of the fuse holder (8.70 mm high) and the common length of a Mini blade fuse (16.3 mm) they reach at most 21.0 mm above the board, so that at least 1.0 mm remains up to the lid.

## Print status

| File | Print status |
|---|---|
| `mini_boden_platine_V2.1.stl` | Design |
| `mini_deckel_platine_V2.1.stl` | Design |
| `mini_deckel_platine_V2.4.stl` | Design |
| `mini_boden_platine_V2.5.stl` | Design |
| `mini_deckel_platine_V2.5.stl` | Design |
| `mini_deckel_platine_V2.6.stl` | Design |
| `mini_stopfen.stl` | Design |

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lids and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. If a microphone module is used, it is plugged onto the socket strips J8 and J9. If an infrared receiver is used, it is plugged into socket J4.
2. The board is placed on the four spacers of the base.
3. If a cable is connected to J11, it is led out through the opening in the left wall when the lid is placed. Otherwise the plug is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the connectors pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch SW1 and the push buttons SW2 and SW3 are reached through the opening in the upper wall.
- The infrared receiver is located in a window of the upper wall.
- The lid has eight holes for a screwdriver above the screws of the output terminals and of the input terminal.
- The lid has holes above the five LEDs: output 1, output 2, input voltage and the two LEDs of the reverse polarity protection.
- The lid has a group of seven small holes (diameter 1.5 mm, bars of 0.8 mm between them) above the microphone module.
- The USB-C socket of the board is accessible from outside.
- The left wall has an opening for the cable to pin header J11.

## OpenSCAD source files

`mini_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

Two variables at the top of `mini_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `teil` | part: `"boden"` (base), `"deckel"` (lid), `"stopfen"` (plug), `"lichtleiter"` (light guide). The default `"alles"` shows an overview of the parts and is not intended for printing. |
| `platine` | board revision: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"`, `"V2.5"` or `"V2.6"` (default). V2.2 and V2.3 give the same parts as V2.1. |

Example for the command line:

```
openscad -o mini_deckel_platine_V2.4.stl -D "teil=\"deckel\"" -D "platine=\"V2.4\"" mini_gehaeuse.scad
```

The lid is generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm and the holes in the lid have a diameter of 2.6 mm.

## Known limitations

- All files have the status design (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board.
- On V2.1 to V2.3 the plug of the DC socket enters the recess of the wall by 1.40 mm. Plugs with a grip wider than 12.5 mm do not fit into the recess. This also applies to square adapters with screw terminals (about 13.3 × 11.6 mm).
- On V2.1 to V2.4 the USB-C plug reaches 2.55 mm into the opening of the wall. The opening (13.3 mm) takes plugs with an overmould of up to 12.35 × 6.5 mm.
- The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). It was not measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Mini

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [LED-Controller Mini](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand. Ein Blindstopfen verschließt die Öffnung für die Stiftleiste J11, wenn J11 nicht benutzt wird.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die zugehörigen Fassungen der Platine den Status Entwurf. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel | Weitere Teile |
|---|---|---|---|
| V2.1, V2.2, V2.3 | `mini_boden_platine_V2.1.stl` | `mini_deckel_platine_V2.1.stl` | wahlweise: `mini_stopfen.stl` |
| V2.4 | `mini_boden_platine_V2.1.stl` | `mini_deckel_platine_V2.4.stl` | wahlweise: `mini_stopfen.stl` |
| V2.5 | `mini_boden_platine_V2.5.stl` | `mini_deckel_platine_V2.5.stl` | wahlweise: `mini_stopfen.stl` |
| V2.6 | `mini_boden_platine_V2.5.stl` | `mini_deckel_platine_V2.6.stl` | wahlweise: `mini_stopfen.stl` |

In den Dateinamen bedeutet `boden` den Boden, `deckel` den Deckel und `stopfen` den Blindstopfen. `platine_V2.1` nennt die Fassung der Platine, für die die Datei erstellt wurde.

Die Dateisätze unterscheiden sich in folgenden Punkten:

- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J11 in der linken Wand, wenn J11 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.
- **V2.5 und V2.6:** Der Boden ist dieselbe Datei. Auf der V2.6 sind die Mikrofonanschlüsse J8 und J9 um 3,81 mm versetzt. Die Schallöffnung des Deckels für die V2.6 ist um dieselbe Strecke versetzt. Ihre Mitte liegt bei x = 31,75 mm statt 27,94 mm.
- **V2.4:** Diese Fassung hat die kürzere USB-C-Buchse (7,35 mm statt 10,0 mm). Ihre Vorderseite liegt 2,55 mm hinter der Außenseite der Wand. Die Öffnung für die USB-C-Buchse ist deshalb 13,3 mm breit. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation), und der Stecker reicht in die Wand hinein. Die Mauer des Bodens unter dieser Öffnung ist niedriger. Die DC-Buchse liegt an derselben Stelle wie auf der V2.5.
- **V2.1 bis V2.3:** Die USB-C-Buchse ist dieselbe wie auf der V2.4. Die DC-Buchse liegt 1,25 mm weiter innen. Ihre Vorderseite liegt 1,40 mm hinter der Außenseite der Wand. Um die Buchse hat die Wand eine runde Mulde mit 13 mm Durchmesser und 1,40 mm Tiefe. Der Boden der Mulde liegt auf Höhe der Vorderseite der Buchse, sodass der Stecker ganz eingesteckt werden kann. Der Stecker taucht 1,40 mm in die Mulde ein. Ein üblicher DC-Stecker 5,5/2,1 mm mit einem runden Griff bis 12,5 mm Durchmesser sitzt ganz auf der Buchse. Eckige Adapter mit Schraubklemmen passen nicht in die Mulde. Der Boden ist dieselbe Datei wie für V2.4.

Die Zuordnung ergibt sich aus den Fertigungsdaten in diesem Repository: V2.1, V2.2 und V2.3 haben dieselbe Lage aller Anschlüsse.

Eigenschaften der Dateien für V2.5 und V2.6 (die Dateien für V2.1 bis V2.4 unterscheiden sich nur in den oben genannten Punkten):

- **Anschlussseite:** Die untere Wand hat eine Öffnung für die beiden Ausgangsklemmen, eine gemeinsame Öffnung für die Eingangsklemme und die DC-Buchse und eine Öffnung für die USB-C-Buchse. Die Vorderseite der DC-Buchse liegt 0,15 mm hinter der Außenseite der Wand, die Vorderseite der USB-C-Buchse 0,08 mm. Die Stecker bleiben außerhalb des Gehäuses. Die Öffnung für die USB-C-Buchse ist nur so groß wie ihr Blechgehäuse.
- **Linke Wand:** eine Öffnung für das Kabel zur Stiftleiste J11 (17 mm breit, bis 18 mm über der Oberseite der Platine). Laut Datenblatt enden die Stifte von J11 8,5 mm über der Platine. Ein üblicher Steckbrückenstecker (Gehäuse etwa 14 mm lang) endet etwa 16,5 mm über der Platine. Bis zum Deckel (22 mm) bleiben 5,5 mm für die Biegung des Kabels. Zwischen J11 und der Öffnung liegen nur flache SMD-Bauteile.
- **Mauern des Bodens:** Der Boden hat unter allen Öffnungen des Deckels Mauern. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse, eine Rippe bis auf die USB-C-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.
- **Obere Wand:** ein Fenster für den Infrarot-Empfänger im Sockel J4 und eine Öffnung für den Schiebeschalter SW1 und die Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET).
- **Lüftung:** Der Deckel hat Schlitze über dem Verpolungsschutz, der Hauptsicherung und dem Messwiderstand, über den Elektrolytkondensatoren und über dem 5-V-Wandler. Die obere, die linke und die rechte Wand haben weitere Schlitze.

Außenmaße des Gehäuses: 99,6 × 66,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 33,6 mm. Die Innenhöhe beträgt 22 mm über der Oberseite der Platine. Die höchsten Bauteile sind die Sicherungshalter mit einer Mini-Flachsicherung. Nach der Zeichnung des Sicherungshalters (8,70 mm hoch) und der üblichen Länge einer Mini-Flachsicherung (16,3 mm) reichen sie höchstens 21,0 mm über die Platine, sodass bis zum Deckel mindestens 1,0 mm bleibt.

## Druckstand

| Datei | Druckstand |
|---|---|
| `mini_boden_platine_V2.1.stl` | Entwurf |
| `mini_deckel_platine_V2.1.stl` | Entwurf |
| `mini_deckel_platine_V2.4.stl` | Entwurf |
| `mini_boden_platine_V2.5.stl` | Entwurf |
| `mini_deckel_platine_V2.5.stl` | Entwurf |
| `mini_deckel_platine_V2.6.stl` | Entwurf |
| `mini_stopfen.stl` | Entwurf |

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Wenn ein Mikrofonmodul verwendet wird, wird es auf die Buchsenleisten J8 und J9 gesteckt. Wenn ein Infrarot-Empfänger verwendet wird, wird er in den Sockel J4 gesteckt.
2. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
3. Wenn an J11 ein Kabel angeschlossen ist, wird es beim Aufsetzen des Deckels durch die Öffnung in der linken Wand nach außen geführt. Sonst wird der Blindstopfen von innen in die Öffnung des Deckels gesetzt. Sein Kragen liegt an der Innenseite der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Anschlüssen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter SW1 und die Taster SW2 und SW3 sind durch die Öffnung in der oberen Wand erreichbar.
- Der Infrarot-Empfänger liegt in einem Fenster der oberen Wand.
- Der Deckel hat acht Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen und der Eingangsklemme.
- Der Deckel hat Löcher über den fünf LEDs: Ausgang 1, Ausgang 2, Eingangsspannung und die beiden LEDs des Verpolungsschutzes.
- Der Deckel hat eine Gruppe von sieben kleinen Löchern (Durchmesser 1,5 mm, dazwischen Stege von 0,8 mm) über dem Mikrofonmodul.
- Die USB-C-Buchse der Platine ist von außen zugänglich.
- Die linke Wand hat eine Öffnung für das Kabel zur Stiftleiste J11.

## OpenSCAD-Quelldateien

`mini_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Zwei Variablen am Anfang von `mini_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `teil` | Teil: `"boden"`, `"deckel"`, `"stopfen"` (Blindstopfen), `"lichtleiter"`. Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |
| `platine` | Fassung der Platine: `"V2.1"`, `"V2.2"`, `"V2.3"`, `"V2.4"`, `"V2.5"` oder `"V2.6"` (Vorgabe). V2.2 und V2.3 ergeben dieselben Teile wie V2.1. |

Beispiel für die Kommandozeile:

```
openscad -o mini_deckel_platine_V2.4.stl -D "teil=\"deckel\"" -D "platine=\"V2.4\"" mini_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm, und die Löcher im Deckel haben einen Durchmesser von 2,6 mm.

## Bekannte Grenzen

- Alle Dateien haben den Status Entwurf (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Bei V2.1 bis V2.3 taucht der Stecker der DC-Buchse 1,40 mm in die Mulde der Wand ein. Stecker mit einem Griff über 12,5 mm Durchmesser passen nicht in die Mulde. Das gilt auch für eckige Adapter mit Schraubklemmen (etwa 13,3 × 11,6 mm).
- Bei V2.1 bis V2.4 reicht der USB-C-Stecker 2,55 mm in die Öffnung der Wand hinein. Die Öffnung (13,3 mm) nimmt Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf.
- Die Höhe einer Mini-Flachsicherung im Halter stammt aus der üblichen Länge dieser Sicherungen (16,3 mm). Sie wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
