<a name="enclosure-for-the-led-controller-mini-v28" id="enclosure-for-the-led-controller-mini-v28"></a>

# Enclosure for the LED-Controller Mini V2.8.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Mini V2.8.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall. A plug closes the opening for pin header J11 when J11 is not used.

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `mini_base.stl` | 1 | Base. The board lies on its four spacers. |
| `mini_lid.stl` | 1 | Lid with the screw posts, the support ribs and the openings. The inner height is 22 mm above the top side of the board. |
| `mini_plug.stl` | 1 (optional) | Plug. Closes the opening for pin header J11 in the left wall when J11 is not used. |

## Properties of this board revision

The outline, the mounting holes and the positions of all connectors, switches, push buttons, the fuse holders F1, F3 and F4, the microphone headers J8 and J9 and pin header J11 are the same as on the Mini V2.6.0. The enclosure is the enclosure of the Mini V2.6.0 with the following changes:

- **Fuse F2:** the new fuse holder F2 lies behind the DC socket. With a Mini blade fuse it reaches at most 21.0 mm above the board, like the other fuse holders; 1.0 mm remains up to the lid. Like the other fuses, F2 is reachable when the lid is removed.
- **LED2:** the hole in the lid lies 1.016 mm further right (x = 72.136 mm), at the new position of the LED.
- **Push buttons SW2 and SW3:** same part (B3F-3152) at the same position, new hole pattern of the footprint. The opening in the upper wall is unchanged. According to the footprint data the plungers protrude about 1.06 mm beyond the outer side of the wall.
- **Holes for a screwdriver:** according to the body models of the terminal blocks the screws do not lie exactly above the pin row: 0.6 mm behind it on the output terminals and 1.2 mm behind it on the input terminal block. The holes in the lid are therefore slots that reach from the pin row to the screw axis.
- **USB-C socket J3:** around the opening the outer side of the wall has a recess of 13.15 × 7.3 mm and 0.5 mm depth, as on the Lite V2.8.0. The front face of the socket lies 0.08 mm behind the outer side of the wall. The overmould of a USB-C plug (up to 12.35 × 6.5 mm according to the USB-C specification) fits into this recess.
- **Light guide:** the foot of the light guide stands 1.4 mm above the board instead of 1.1 mm, so that its collar clears the parts next to the LEDs.

The plug is the same as for the Mini V2.6.0.

Further properties (unchanged from V2.6.0):

- **Connector side:** the lower wall has one opening for the two output terminals, one common opening for the input terminal and the DC socket, and one opening for the USB-C socket. The front face of the DC socket lies 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure.
- **Sound opening:** the lid has a group of seven small holes above the microphone module. The centre of the group is at x = 31.75 mm.
- **Left wall:** an opening for the cable to pin header J11 (17 mm wide, up to 18 mm above the top side of the board).
- **Upper wall:** one window for the infrared receiver in socket J4 and one opening for the slide switch SW1 and the push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET).
- **ESP32-S3 module:** the module is soldered to the board at the right edge; its antenna end lies at the upper edge of the board. The upper wall has only ventilation slots there. The upper wall tab on the right side lies about 6.5 mm below the antenna end, outside the wall. Its position is the same as on the Mini V2.6.0.
- **Walls of the base:** the base has walls below all openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the DC socket, and one rib reaches down to the USB-C socket. At nominal dimensions the clearance above the sockets is 0.15 mm.

Outer dimensions of the enclosure: 99.6 × 66.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 33.6 mm.

## Print status

| File | Print status |
|---|---|
| `mini_base.stl` | Design |
| `mini_lid.stl` | Design |
| `mini_plug.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lid and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. If a microphone module is used, it is plugged onto the socket strips J8 and J9. If an infrared receiver is used, it is plugged into socket J4.
2. The board is placed on the four spacers of the base.
3. If a cable is connected to J11, it is led out through the opening in the left wall when the lid is placed. Otherwise the plug is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the connectors pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch SW1 and the push buttons SW2 and SW3 are reached through the opening in the upper wall.
- The infrared receiver is located in a window of the upper wall.
- The lid has eight slots for a screwdriver above the screws of the output terminals and of the input terminal.
- The lid has holes above the five LEDs and a group of seven small holes above the microphone module.
- The USB-C socket is accessible from outside.
- The left wall has an opening for the cable to pin header J11.
- The fuses are reachable when the lid is removed.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`mini_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` and `mini_bauteile.scad` in the same folder. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls, plug and support ribs. `mini_bauteile.scad` contains a simplified body model of all components of the V2.8.0 board. It is created from the layout data and is used only for the previews and the collision checks. The comments, the names of the modules and variables and the values of the variables are in English. The source file also contains the settings for the earlier board revisions of the Mini (V2.1.0 to V2.6.0). With `board = "V2.6"` it generates the same geometry as the print files for V2.6.0.

Two variables at the top of `mini_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `part` | `"base"`, `"lid"`, `"plug"`, `"light_pipe"`. The default `"all"` shows an overview of the parts and is not intended for printing. |
| `board` | board revision. For this revision `"V2.8"` (default) is used. |

Commands for the command line, one for each print file:

```
openscad -o mini_base.stl -D "part=\"base\"" mini_gehaeuse.scad
openscad -o mini_lid.stl -D "part=\"lid\"" mini_gehaeuse.scad
openscad -o mini_plug.stl -D "part=\"plug\"" mini_gehaeuse.scad
```

The lid is generated in the orientation for printing. The source file also contains a light guide for the holes above the LEDs (`"light_pipe"`: stem 2.7 mm in the hole of 2.6 mm) and the collision checks (`"check_..."`). This folder contains no print file for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on a board.
- The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). It was not measured.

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

<a name="gehäuse-für-den-led-controller-mini-v28" id="gehäuse-für-den-led-controller-mini-v28"></a>

# Gehäuse für den LED-Controller Mini V2.8.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [LED-Controller Mini V2.8.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand. Ein Blindstopfen verschließt die Öffnung für die Stiftleiste J11, wenn J11 nicht benutzt wird.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `mini_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `mini_lid.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. Die Innenhöhe beträgt 22 mm über der Oberseite der Platine. |
| `mini_plug.stl` | 1 (wahlweise) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J11 in der linken Wand, wenn J11 nicht benutzt wird. |

## Eigenschaften dieser Fassung der Platine

Der Umriss, die Befestigungslöcher und die Lage aller Anschlüsse, Schalter, Taster, der Sicherungshalter F1, F3 und F4, der Mikrofonanschlüsse J8 und J9 und der Stiftleiste J11 sind dieselben wie auf der Mini V2.6.0. Das Gehäuse ist das Gehäuse der Mini V2.6.0 mit diesen Änderungen:

- **Sicherung F2:** Der neue Sicherungshalter F2 liegt hinter der DC-Buchse. Mit einer Mini-Flachsicherung reicht er wie die anderen Sicherungshalter höchstens 21,0 mm über die Platine; bis zum Deckel bleiben 1,0 mm. Wie die anderen Sicherungen ist F2 bei abgenommenem Deckel erreichbar.
- **LED2:** Das Loch im Deckel liegt 1,016 mm weiter rechts (x = 72,136 mm), an der neuen Stelle der LED.
- **Taster SW2 und SW3:** Dasselbe Bauteil (B3F-3152) an derselben Stelle, neues Lochbild des Footprints. Die Öffnung in der oberen Wand ist unverändert. Nach den Daten des Footprints ragen die Stößel etwa 1,06 mm über die Außenseite der Wand hinaus.
- **Löcher für einen Schraubendreher:** Nach den Körpermodellen der Klemmen liegen die Schrauben nicht genau über der Pinreihe: bei den Ausgangsklemmen 0,6 mm dahinter, bei der Eingangsklemme 1,2 mm dahinter. Die Löcher im Deckel sind deshalb Langlöcher von der Pinreihe bis zur Schraubenachse.
- **USB-C-Buchse J3:** Um die Öffnung hat die Außenseite der Wand eine Mulde von 13,15 × 7,3 mm und 0,5 mm Tiefe, wie bei der Lite V2.8.0. Die Vorderseite der Buchse liegt 0,08 mm hinter der Außenseite der Wand. Die Umspritzung eines USB-C-Steckers (nach der USB-C-Spezifikation bis 12,35 × 6,5 mm) passt in diese Mulde.
- **Lichtleiter:** Der Fuß des Lichtleiters steht 1,4 mm statt 1,1 mm über der Platine, damit sein Kragen die Bauteile neben den LEDs nicht berührt.

Der Blindstopfen ist derselbe wie bei der Mini V2.6.0.

Weitere Eigenschaften (unverändert gegenüber V2.6.0):

- **Anschlussseite:** Die untere Wand hat eine Öffnung für die beiden Ausgangsklemmen, eine gemeinsame Öffnung für die Eingangsklemme und die DC-Buchse und eine Öffnung für die USB-C-Buchse. Die Vorderseite der DC-Buchse liegt 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses.
- **Schallöffnung:** Der Deckel hat über dem Mikrofonmodul eine Gruppe von sieben kleinen Löchern. Die Mitte der Gruppe liegt bei x = 31,75 mm.
- **Linke Wand:** eine Öffnung für das Kabel zur Stiftleiste J11 (17 mm breit, bis 18 mm über der Oberseite der Platine).
- **Obere Wand:** ein Fenster für den Infrarot-Empfänger im Sockel J4 und eine Öffnung für den Schiebeschalter SW1 und die Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET).
- **ESP32-S3-Modul:** Das Modul ist am rechten Rand auf die Platine gelötet; sein Antennenende liegt am oberen Rand der Platine. Die obere Wand hat dort nur Lüftungsschlitze. Die obere Wandlasche der rechten Seite liegt außerhalb der Wand etwa 6,5 mm unterhalb des Antennenendes. Ihre Lage ist dieselbe wie bei der Mini V2.6.0.
- **Mauern des Bodens:** Der Boden hat Mauern unter allen Öffnungen des Deckels. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf die DC-Buchse und eine Rippe bis auf die USB-C-Buchse. Beim Nennmaß beträgt der Abstand über den Buchsen 0,15 mm.

Außenmaße des Gehäuses: 99,6 × 66,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 33,6 mm.

## Druckstand

| Datei | Druckstand |
|---|---|
| `mini_base.stl` | Entwurf |
| `mini_lid.stl` | Entwurf |
| `mini_plug.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, der Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Wenn ein Mikrofonmodul verwendet wird, wird es auf die Buchsenleisten J8 und J9 gesteckt. Wenn ein Infrarot-Empfänger verwendet wird, wird er in den Sockel J4 gesteckt.
2. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
3. Wenn ein Kabel an J11 angeschlossen ist, wird es beim Aufsetzen des Deckels durch die Öffnung in der linken Wand geführt. Sonst wird der Blindstopfen von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Anschlüssen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter SW1 und die Taster SW2 und SW3 werden durch die Öffnung in der oberen Wand erreicht.
- Der Infrarot-Empfänger befindet sich in einem Fenster der oberen Wand.
- Der Deckel hat acht Langlöcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen und der Eingangsklemme.
- Der Deckel hat Löcher über den fünf LEDs und eine Gruppe von sieben kleinen Löchern über dem Mikrofonmodul.
- Die USB-C-Buchse ist von außen erreichbar.
- Die linke Wand hat eine Öffnung für das Kabel zur Stiftleiste J11.
- Die Sicherungen sind bei abgenommenem Deckel erreichbar.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`mini_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` und `mini_bauteile.scad` im selben Ordner. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. `mini_bauteile.scad` enthält ein vereinfachtes Körpermodell aller Bauteile der Platine V2.8.0. Es ist aus den Layoutdaten erzeugt und dient nur den Vorschaubildern und den Kollisionsprüfungen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Quelldatei enthält auch die Einstellungen für die früheren Fassungen der Mini (V2.1.0 bis V2.6.0). Mit `board = "V2.6"` entsteht dieselbe Geometrie wie die der Druckdateien für V2.6.0.

Zwei Variablen am Anfang von `mini_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `part` | `"base"`, `"lid"`, `"plug"`, `"light_pipe"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |
| `board` | Fassung der Platine. Für diese Fassung wird `"V2.8"` (Vorgabe) verwendet. |

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o mini_base.stl -D "part=\"base\"" mini_gehaeuse.scad
openscad -o mini_lid.stl -D "part=\"lid\"" mini_gehaeuse.scad
openscad -o mini_plug.stl -D "part=\"plug\"" mini_gehaeuse.scad
```

Der Deckel wird in der Lage für den Druck erzeugt. Die Quelldatei enthält außerdem einen Lichtleiter für die Löcher über den LEDs (`"light_pipe"`: Schaft 2,7 mm im Loch von 2,6 mm) und die Kollisionsprüfungen (`"check_..."`). Für den Lichtleiter enthält dieser Ordner keine Druckdatei.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die Höhe einer Mini-Flachsicherung in ihrem Halter ist aus der üblichen Länge dieser Sicherungen (16,3 mm) abgeleitet. Sie wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="übersicht-der-platinenfamilie" id="übersicht-der-platinenfamilie"></a>

<details>
<summary><b>Übersicht der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controller Mini mit einem Link auf den Ordner jeder Fassung.

</details>

</details>
