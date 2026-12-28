<a name="enclosure-for-the-ir-rf-controller-dev-v22" id="enclosure-for-the-ir-rf-controller-dev-v22"></a>

# Enclosure for the IR-RF-Controller Dev V2.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [IR-RF-Controller Dev V2.2.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design, like the board revision they belong to. They are not verified by a print in their current state.

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `irrf_boden_platine_V2.1.0.stl` | 1 | Base. The board lies on its four spacers. |
| `irrf_deckel_platine_V2.1.0.stl` | 1 | Lid with the screw posts, the support ribs and the openings. |
| `irrf_stoessel.stl` | 1 | Button extension. A pin through a hole in the lid that presses the push button of the board. |
| `irrf_stopfen.stl` | 1 (optional) | Plug. Closes the opening for pin header J4 in the wall when J4 is not used. |

The file names are German: `boden` is the base, `deckel` is the lid, `stoessel` is the button extension and `stopfen` is the plug. The files carry the name `platine_V2.1.0`, because the manufacturing data of this revision have the same positions of all parts as those of V2.1.0, so that the same files apply.

## Properties of this board revision

- **Infrared LEDs and receiver:** the four infrared LEDs lie flat in one row. Each of them has its own hole with a diameter of 6.0 mm in the upper wall. Half of each hole is in the base and the other half is in the lid. The infrared receiver has its own window.
- **Antenna connectors:** this revision has short antenna connectors (threaded part 8.5 mm). The thread protrudes only 0.57 mm beyond the outer side of the wall, so the nut of the antenna reaches through the wall into the enclosure. The holes therefore have the size of 14.4 mm and 15.0 mm and are centred on the axis 6.5 mm above the board that was measured on a board V1.1.0.
- **3.5 mm socket:** the collar of the socket ends 0.52 mm inside the wall. The hole has a diameter of 5.6 mm. Around the hole the wall has a recess with a diameter of 9.5 mm and a depth of 0.6 mm, so that the plug can be inserted completely. The grip of the plug must therefore not be wider than 9.5 mm.
- **USB-C port:** the socket ends 2.30 mm behind the outer side of the wall. The opening is 13.5 mm wide. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification).
- **Pin header J4:** the wall has an opening for a cable to pin header J4. The plug closes the opening when J4 is not used.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_boden_platine_V2.1.0.stl` | Design |
| `irrf_deckel_platine_V2.1.0.stl` | Design |
| `irrf_stoessel.stl` | Design |
| `irrf_stopfen.stl` | Design. A test print of an earlier state in PLA was not used. |

No file in this folder is verified by a print.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The check on a board V1.1.0 confirmed them. That check was made on V1.1.0 and not on a board of this revision. According to the manufacturing data, the position and the footprint of the XLR connectors on this revision are the same as on V1.1.0.
- **Release lever of DMX OUT:** the wall and the top of the lid are open above the lever over a width of 18 mm.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL file of the lid is already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The button extension is printed standing upright.
- The base, the lid and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The button extension is inserted from the inside into its hole in the lid. Its collar prevents it from falling out.
3. If the plug is used, it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

## Operation with the lid mounted

- The push button is pressed with the button extension.
- The lid has three holes for a screwdriver above the screws of the relay terminal.
- The lid has holes above the LEDs PWR, S1 and S2.
- One wall has an opening for a cable to pin header J4.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German. The source file also contains the parts for the other board revisions of the IR-RF-Controller. They are not needed for this revision.

The variable `teil` at the top of the file selects the part. The variable `fassung` selects the board revision. For this revision it is set to `"V2.2"` (the parts are the same as for `"V2.1"`, which is why the files carry the name `platine_V2.1.0`).

| Value of `teil` | Part | File |
|---|---|---|
| `"boden_v21"` | base | `irrf_boden_platine_V2.1.0.stl` |
| `"deckel_v21"` | lid | `irrf_deckel_platine_V2.1.0.stl` |
| `"stoessel"` | button extension | `irrf_stoessel.stl` |
| `"stopfen"` | plug | `irrf_stopfen.stl` |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o irrf_boden_platine_V2.1.0.stl -D "teil=\"boden_v21\"" -D "fassung=\"V2.2\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V2.1.0.stl -D "teil=\"deckel_v21\"" -D "fassung=\"V2.2\"" irrf_gehaeuse.scad
openscad -o irrf_stoessel.stl -D "teil=\"stoessel\"" irrf_gehaeuse.scad
openscad -o irrf_stopfen.stl -D "teil=\"stopfen\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board. The axis of the antenna connectors was measured on a board V1.1.0.
- The grip of the 3.5 mm plug must not be wider than 9.5 mm (recess in the wall, see above).
- One wall tab of the base is located directly below the antenna connectors.
- The screws cut their own thread in the screw posts of the lid.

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

<a name="gehäuse-für-den-ir-rf-controller-dev-v22" id="gehäuse-für-den-ir-rf-controller-dev-v22"></a>

# Gehäuse für den IR-RF-Controller Dev V2.2.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [IR-RF-Controller Dev V2.2.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben wie die Fassung der Platine, zu der sie gehören, den Status Entwurf. Sie sind in ihrem jetzigen Stand nicht durch einen Druck geprüft.

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `irrf_boden_platine_V2.1.0.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `irrf_deckel_platine_V2.1.0.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. |
| `irrf_stoessel.stl` | 1 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel, der den Taster der Platine drückt. |
| `irrf_stopfen.stl` | 1 (wahlweise) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. |

Die Dateinamen sind deutsch: `boden` bedeutet Boden, `deckel` Deckel, `stoessel` Tasterverlängerung und `stopfen` Blindstopfen. Die Dateien tragen den Namen `platine_V2.1.0`, weil die Fertigungsdaten dieser Fassung dieselbe Lage aller Bauteile haben wie die der V2.1.0; es gelten deshalb dieselben Dateien.

## Eigenschaften dieser Fassung der Platine

- **Infrarot-LEDs und Empfänger:** Die vier Infrarot-LEDs liegen in einer Reihe. Jede hat in der oberen Wand ein eigenes Loch mit 6,0 mm Durchmesser. Jedes Loch liegt zur Hälfte im Boden und zur Hälfte im Deckel. Der Infrarot-Empfänger hat ein eigenes Fenster.
- **Antennenanschlüsse:** Diese Fassung hat kurze Antennenanschlüsse (Gewindeteil 8,5 mm). Das Gewinde ragt nur 0,57 mm über die Außenseite der Wand hinaus, die Mutter der Antenne reicht deshalb durch die Wand ins Gehäuse. Die Löcher haben deshalb die Größe von 14,4 mm und 15,0 mm und liegen auf der Achse 6,5 mm über der Platine, die an einer Platine V1.1.0 gemessen wurde.
- **3,5-mm-Buchse:** Der Kragen der Buchse endet 0,52 mm innerhalb der Wand. Das Loch hat einen Durchmesser von 5,6 mm. Um das Loch hat die Wand eine Mulde mit 9,5 mm Durchmesser und 0,6 mm Tiefe, damit der Stecker ganz eingesteckt werden kann. Der Griff des Steckers darf deshalb nicht breiter als 9,5 mm sein.
- **USB-C-Buchse:** Die Buchse endet 2,30 mm hinter der Außenseite der Wand. Die Öffnung ist 13,5 mm breit. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation).
- **Stiftleiste J4:** Die Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4. Der Blindstopfen verschließt die Öffnung, wenn J4 nicht benutzt wird.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_boden_platine_V2.1.0.stl` | Entwurf |
| `irrf_deckel_platine_V2.1.0.stl` | Entwurf |
| `irrf_stoessel.stl` | Entwurf |
| `irrf_stopfen.stl` | Entwurf. Ein Testdruck eines früheren Stands in PLA wurde nicht verwendet. |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Die Prüfung an einer Platine V1.1.0 hat sie bestätigt. Diese Prüfung wurde an der V1.1.0 und nicht an einer Platine dieser Fassung gemacht. Laut Fertigungsdaten sind Lage und Bauform der XLR-Anschlüsse bei dieser Fassung dieselben wie bei der V1.1.0.
- **Entriegelungshebel von DMX OUT:** Die Wand und die Deckelfläche sind über dem Hebel auf einer Breite von 18 mm offen.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Datei des Deckels liegt bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Die Tasterverlängerung wird stehend gedruckt.
- Der Boden, der Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Die Tasterverlängerung wird von innen in ihr Loch im Deckel gesteckt. Ihr Kragen verhindert, dass sie herausfällt.
3. Wenn der Blindstopfen verwendet wird, wird er von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

## Bedienung bei montiertem Deckel

- Der Taster wird mit der Tasterverlängerung gedrückt.
- Der Deckel hat drei Löcher für einen Schraubendreher über den Schrauben der Relaisklemme.
- Der Deckel hat Löcher über den LEDs PWR, S1 und S2.
- Eine Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch. Die Quelldatei enthält auch die Teile für die anderen Fassungen des IR-RF-Controllers. Sie werden für diese Fassung nicht gebraucht.

Die Variable `teil` am Anfang der Datei wählt das Teil. Die Variable `fassung` wählt die Fassung der Platine. Für diese Fassung wird sie auf `"V2.2"` gesetzt (die Teile sind dieselben wie bei `"V2.1"`; deshalb tragen die Dateien den Namen `platine_V2.1.0`).

| Wert von `teil` | Teil | Datei |
|---|---|---|
| `"boden_v21"` | Boden | `irrf_boden_platine_V2.1.0.stl` |
| `"deckel_v21"` | Deckel | `irrf_deckel_platine_V2.1.0.stl` |
| `"stoessel"` | Tasterverlängerung | `irrf_stoessel.stl` |
| `"stopfen"` | Blindstopfen | `irrf_stopfen.stl` |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o irrf_boden_platine_V2.1.0.stl -D "teil=\"boden_v21\"" -D "fassung=\"V2.2\"" irrf_gehaeuse.scad
openscad -o irrf_deckel_platine_V2.1.0.stl -D "teil=\"deckel_v21\"" -D "fassung=\"V2.2\"" irrf_gehaeuse.scad
openscad -o irrf_stoessel.stl -D "teil=\"stoessel\"" irrf_gehaeuse.scad
openscad -o irrf_stopfen.stl -D "teil=\"stopfen\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Maße der Teile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen. Die Achse der Antennenanschlüsse wurde an einer Platine V1.1.0 gemessen.
- Der Griff des 3,5-mm-Steckers darf nicht breiter als 9,5 mm sein (Mulde in der Wand, siehe oben).
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels.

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
