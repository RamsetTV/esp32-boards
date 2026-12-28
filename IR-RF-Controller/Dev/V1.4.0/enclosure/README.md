<a name="enclosure-for-the-ir-rf-controller-dev-v14" id="enclosure-for-the-ir-rf-controller-dev-v14"></a>

# Enclosure for the IR-RF-Controller Dev V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [IR-RF-Controller Dev V1.4.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** The files are the files for V1.1.0. The base and the lid are verified by a print in ASA on a board of revision V1.1.0, not on a board of this revision. This revision has the status design. Its manufacturing data have the same positions of all parts and the same component holes as the manufacturing data of V1.1.0. The button extension and the plug have the status design.

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `irrf_base.stl` | 1 | Base. The board lies on its four spacers. |
| `irrf_lid.stl` | 1 | Lid with the screw posts, the support ribs and the openings. |
| `irrf_plunger.stl` | 1 | Button extension. A pin through a hole in the lid that presses the push button of the board. |
| `irrf_plug.stl` | 1 (optional) | Plug. Closes the opening for pin header J4 in the wall when J4 is not used. |

## Properties of this board revision

- **Assignment:** the manufacturing data of this revision have the same positions of all parts and the same component holes as the manufacturing data of V1.1.0. The files for V1.1.0 therefore apply.
- **Infrared LEDs:** the lid has a window in the upper wall for the infrared LEDs and the infrared receiver. It has no holes for infrared LEDs in its top. The lid is designed for infrared LEDs that are soldered lying flat and point outward over the upper edge of the board. They were mounted in this way for the check on the board V1.1.0.
- **Antenna connectors:** this revision has short antenna connectors (threaded part 8.5 mm). The thread protrudes only 0.57 mm beyond the outer side of the wall, so the nut of the antenna reaches through the wall into the enclosure. The holes therefore have the size of 14.4 mm and 15.0 mm and are centred on the axis 6.5 mm above the board that was measured on a board V1.1.0.
- **USB-C port:** the socket ends 2.30 mm behind the outer side of the wall. The opening is 13.5 mm wide. It takes USB-C plugs with an overmould of up to 12.35 × 6.5 mm (the maximum of the USB-C specification).
- **Pin header J4:** the wall has an opening for a cable to pin header J4. The plug closes the opening when J4 is not used.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_base.stl` | Design. Same geometry as the file for V1.1.0, which is verified by one print in ASA on a board of revision V1.1.0. Not verified on a board of this revision. |
| `irrf_lid.stl` | Design. Same geometry as the file for V1.1.0, which is verified by one print in ASA on a board of revision V1.1.0. Not verified on a board of this revision. |
| `irrf_plunger.stl` | Design |
| `irrf_plug.stl` | Design. A test print of an earlier state in PLA was not used. |

The files have the same geometry as the files for V1.1.0. The print was made on a board V1.1.0. The files are not checked on a board of this revision. The button extension and the plug are not verified by a print.

## Test prints and corrections

The test prints were made on a board of revision V1.1.0.

1. **State of 2026-11-02, print in ASA, checked on a board V1.1.0.** The bar between the two antenna openings broke when the board was inserted. The release lever (PUSH) of the XLR connector DMX OUT could not be pressed. There were no openings for infrared LEDs that are soldered lying flat. The bottom side of the board was visible through the openings. Corrections: one common opening for the 3.5 mm socket and the two antenna connectors; a gap in the wall above the release lever; a window in the upper wall for the infrared LEDs and the infrared receiver; walls on the base below all openings; a plug for the opening of J4.
2. **Test print in PLA.** The bases of the antennas touched the enclosure. The lid still covered the release lever. Corrections: the openings for the antennas were enlarged by 2 mm of clearance on all sides; the gap above the release lever now also extends into the top of the lid.
3. **Test print of the lid in PLA.** The gap above the release lever was about 0.5 mm too shallow. The base lifted at one corner when the screws were tightened. Corrections: the gap was deepened; the screw posts of the lid now rest on the board, and the wall of the lid ends 0.2 mm above the base; the lower half of the opening for the 3.5 mm socket and the antenna connectors is now formed by a wall of the base; the wall of the base below the infrared LEDs now ends level with the top side of the board; support ribs were added in the lid.
4. **Test print of the lid in PLA, with the support ribs.** The screw posts broke when the screws were inserted. The filament of this print was of poor quality. The lid was placed loosely on the board. In this position it fitted, including the supports at the XLR connectors, the USB-C port and the 3.5 mm socket.
5. **Measurement on a board V1.1.0.** The axis of the antenna connectors is 6.5 mm above the board. The model had assumed 4.2 mm. The holes for the antennas were centred on the measured height.
6. **Print of the base and the lid in ASA.** These are the current files. They fit a board of revision V1.1.0.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The check on a board V1.1.0 confirmed them.
- **Release lever of DMX OUT:** the wall and the top of the lid are open above the lever over a width of 18 mm.

## Printing

- The enclosure is designed for ASA. Material of the verified parts: ASA. Material of the test prints: PLA.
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

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments, the names of the modules and variables and the values of the variables are in English. The print files of this folder were generated again from these source files with the English values. Their geometry is the same as the geometry of the print files for V1.3.0. The source file also contains the parts for the other board revisions of the IR-RF-Controller. They are not needed for this revision.

The variable `part` at the top of the file selects the part.

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `irrf_base.stl` |
| `"lid"` | lid | `irrf_lid.stl` |
| `"plunger"` | button extension | `irrf_plunger.stl` |
| `"plug"` | plug | `irrf_plug.stl` |

The default `"all"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o irrf_base.stl -D "part=\"base\"" irrf_gehaeuse.scad
openscad -o irrf_lid.stl -D "part=\"lid\"" irrf_gehaeuse.scad
openscad -o irrf_plunger.stl -D "part=\"plunger\"" irrf_gehaeuse.scad
openscad -o irrf_plug.stl -D "part=\"plug\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`"light_pipe"`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

</details>

## Known limitations

- The base and the lid are verified by a print only on a board V1.1.0. The assignment of the files to this revision follows from the manufacturing data and was not checked with a board.
- One wall tab of the base is located directly below the antenna connectors.
- The screws cut their own thread in the screw posts of the lid. In one test print in PLA the screw posts broke (see "Test prints and corrections").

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

<a name="gehäuse-für-den-ir-rf-controller-dev-v14" id="gehäuse-für-den-ir-rf-controller-dev-v14"></a>

# Gehäuse für den IR-RF-Controller Dev V1.4.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [IR-RF-Controller Dev V1.4.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Die Dateien sind die Dateien für V1.1.0. Der Boden und der Deckel sind durch einen Druck in ASA an einer Platine der Fassung V1.1.0 geprüft, nicht an einer Platine dieser Fassung. Diese Fassung hat den Status Entwurf. Ihre Fertigungsdaten haben dieselbe Lage aller Bauteile und dieselben Bauteillöcher wie die Fertigungsdaten der V1.1.0. Die Tasterverlängerung und der Blindstopfen haben den Status Entwurf.

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `irrf_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `irrf_lid.stl` | 1 | Deckel mit den Schraubdomen, den Stützrippen und den Öffnungen. |
| `irrf_plunger.stl` | 1 | Tasterverlängerung. Ein Stift durch ein Loch im Deckel, der den Taster der Platine drückt. |
| `irrf_plug.stl` | 1 (wahlweise) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. |

## Eigenschaften dieser Fassung der Platine

- **Zuordnung:** Die Fertigungsdaten dieser Fassung haben dieselbe Lage aller Bauteile und dieselben Bauteillöcher wie die Fertigungsdaten der V1.1.0. Die Dateien für V1.1.0 gelten deshalb auch hier.
- **Infrarot-LEDs:** Der Deckel hat in der oberen Wand ein Fenster für die Infrarot-LEDs und den Infrarot-Empfänger. In der Deckelfläche hat er keine Löcher für Infrarot-LEDs. Der Deckel ist für Infrarot-LEDs ausgelegt, die liegend eingelötet sind und über die obere Platinenkante nach außen zeigen. So waren sie bei der Prüfung an der Platine V1.1.0 eingebaut.
- **Antennenanschlüsse:** Diese Fassung hat kurze Antennenanschlüsse (Gewindeteil 8,5 mm). Das Gewinde ragt nur 0,57 mm über die Außenseite der Wand hinaus, die Mutter der Antenne reicht deshalb durch die Wand ins Gehäuse. Die Löcher haben deshalb die Größe von 14,4 mm und 15,0 mm und liegen auf der Achse 6,5 mm über der Platine, die an einer Platine V1.1.0 gemessen wurde.
- **USB-C-Buchse:** Die Buchse endet 2,30 mm hinter der Außenseite der Wand. Die Öffnung ist 13,5 mm breit. Sie nimmt USB-C-Stecker mit einer Umspritzung bis 12,35 × 6,5 mm auf (das Höchstmaß der USB-C-Spezifikation).
- **Stiftleiste J4:** Die Wand hat eine Öffnung für ein Kabel zur Stiftleiste J4. Der Blindstopfen verschließt die Öffnung, wenn J4 nicht benutzt wird.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_base.stl` | Entwurf. Dieselbe Geometrie wie die Datei für V1.1.0, die durch einen Druck in ASA auf einer Platine der Fassung V1.1.0 geprüft ist. Nicht an einer Platine dieser Fassung geprüft. |
| `irrf_lid.stl` | Entwurf. Dieselbe Geometrie wie die Datei für V1.1.0, die durch einen Druck in ASA auf einer Platine der Fassung V1.1.0 geprüft ist. Nicht an einer Platine dieser Fassung geprüft. |
| `irrf_plunger.stl` | Entwurf |
| `irrf_plug.stl` | Entwurf. Ein Testdruck eines früheren Stands in PLA wurde nicht verwendet. |

Die Dateien haben dieselbe Geometrie wie die Dateien für V1.1.0. Der Druck wurde an einer Platine V1.1.0 gemacht. Die Dateien sind nicht an einer Platine dieser Fassung geprüft. Die Tasterverlängerung und der Blindstopfen sind nicht durch einen Druck geprüft.

## Probedrucke und Korrekturen

Die Probedrucke wurden an einer Platine der Fassung V1.1.0 gemacht.

1. **Stand vom 02.11.2026, Druck in ASA, an einer Platine V1.1.0 geprüft.** Der Steg zwischen den beiden Antennenöffnungen brach beim Einsetzen der Platine ab. Der Entriegelungshebel (PUSH) des XLR-Anschlusses DMX OUT ließ sich nicht drücken. Es gab keine Öffnungen für Infrarot-LEDs, die liegend eingelötet sind. Die Unterseite der Platine war durch die Öffnungen sichtbar. Korrekturen: eine gemeinsame Öffnung für die 3,5-mm-Buchse und die beiden Antennenanschlüsse; eine Lücke in der Wand über dem Entriegelungshebel; ein Fenster in der oberen Wand für die Infrarot-LEDs und den Infrarot-Empfänger; Mauern auf dem Boden unter allen Öffnungen; ein Blindstopfen für die Öffnung von J4.
2. **Probedruck in PLA.** Die Füße der Antennen lagen am Gehäuse an. Der Deckel verdeckte den Entriegelungshebel weiterhin. Korrekturen: Die Öffnungen für die Antennen wurden ringsum um 2 mm vergrößert; die Lücke über dem Entriegelungshebel reicht jetzt auch in die Deckelfläche hinein.
3. **Probedruck des Deckels in PLA.** Die Lücke über dem Entriegelungshebel war etwa 0,5 mm zu flach. Der Boden hob sich beim Anziehen der Schrauben an einer Ecke ab. Korrekturen: Die Lücke wurde vertieft; die Schraubdome des Deckels liegen jetzt auf der Platine auf, und die Wand des Deckels endet 0,2 mm über dem Boden; die untere Hälfte der Öffnung für die 3,5-mm-Buchse und die Antennenanschlüsse wird jetzt von einer Mauer des Bodens gebildet; die Mauer des Bodens unter den Infrarot-LEDs endet jetzt auf Höhe der Oberseite der Platine; im Deckel wurden Stützrippen ergänzt.
4. **Probedruck des Deckels in PLA, mit den Stützrippen.** Die Schraubdome brachen beim Eindrehen der Schrauben. Das Filament dieses Drucks war von schlechter Qualität. Der Deckel wurde lose auf die Platine gesetzt. In dieser Lage passte er, einschließlich der Stützen an den XLR-Anschlüssen, an der USB-C-Buchse und an der 3,5-mm-Buchse.
5. **Messung an einer Platine V1.1.0.** Die Achse der Antennenanschlüsse liegt 6,5 mm über der Platine. Im Modell waren 4,2 mm angenommen. Die Löcher für die Antennen wurden auf die gemessene Höhe gesetzt.
6. **Druck von Boden und Deckel in ASA.** Das sind die jetzigen Dateien. Sie passen zu einer Platine der Fassung V1.1.0.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Die Prüfung an einer Platine V1.1.0 hat sie bestätigt.
- **Entriegelungshebel von DMX OUT:** Die Wand und die Deckelfläche sind über dem Hebel auf einer Breite von 18 mm offen.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. Material der geprüften Teile: ASA. Material der Probedrucke: PLA.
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

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Druckdateien dieses Ordners wurden mit den englischen Werten neu aus diesen Quelldateien erzeugt. Ihre Geometrie ist dieselbe wie die der Druckdateien für V1.3.0. Die Quelldatei enthält auch die Teile für die anderen Fassungen des IR-RF-Controllers. Sie werden für diese Fassung nicht gebraucht.

Die Variable `part` am Anfang der Datei wählt das Teil.

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `irrf_base.stl` |
| `"lid"` | Deckel | `irrf_lid.stl` |
| `"plunger"` | Tasterverlängerung | `irrf_plunger.stl` |
| `"plug"` | Blindstopfen | `irrf_plug.stl` |

Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o irrf_base.stl -D "part=\"base\"" irrf_gehaeuse.scad
openscad -o irrf_lid.stl -D "part=\"lid\"" irrf_gehaeuse.scad
openscad -o irrf_plunger.stl -D "part=\"plunger\"" irrf_gehaeuse.scad
openscad -o irrf_plug.stl -D "part=\"plug\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`"light_pipe"`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

</details>

## Bekannte Grenzen

- Der Boden und der Deckel sind nur an einer Platine V1.1.0 durch einen Druck geprüft. Die Zuordnung der Dateien zu dieser Fassung ergibt sich aus den Fertigungsdaten und wurde nicht an einer Platine geprüft.
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels. Bei einem Probedruck in PLA brachen die Schraubdome (siehe „Probedrucke und Korrekturen“).

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des IR-RF-Controllers mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
