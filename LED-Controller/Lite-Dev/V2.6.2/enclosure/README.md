# Enclosure for the LED-Controller Lite Dev V2.6.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Lite Dev V2.6.2](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall. Until 2026-11-25 the name of the board was "Light".

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print.

<p>
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Lite Dev V2.6.2, lid semi-transparent" width="49%">
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Lite Dev V2.6.2, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). The plug-in ESP32 module is not shown. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_3d.png" alt="Exploded view of the enclosure parts for the LED-Controller Lite Dev V2.6.2" width="640">

*Exploded view: lid, base and small parts, rendered from the print files of this folder. The board is not shown; the small parts lie next to the enclosure.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `lite_dev_base.stl` | 1 | Base. The board lies on its four spacers. |
| `lite_dev_lid_flat.stl` | 1 (alternative to the other lid) | Flat lid. The inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots. |
| `lite_dev_lid_fan.stl` | 1 (alternative to the other lid) | Lid for a fan. 10 mm higher than the flat lid, with a frame for a fan of 40 × 40 × 10 mm on its inner side. The fan is fastened with four screws through the lid and blows air into the enclosure. |
| `lite_dev_plug.stl` | 1 (optional) | Plug. Closes the opening for pin header J11 in the wall when J11 is not used. |

The base has the same content as the base for the boards V2.4.0 and V2.5.0; the lids have the same content as the lids for V2.5.0. The connectors, the push buttons and the mounting holes of V2.6.0, V2.6.1 and V2.6.2 are at the same positions as on V2.5.0 (the push button SW2 is 0.02 mm higher on the board).

## Properties of this board revision

- **XT60 connector and DC socket:** their front faces lie 2.65 mm beyond the edge of the board. This is 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure. The openings are only as large as the connectors.
- **Plug:** the plug closes the opening for pin header J11 in the wall when J11 is not used. This opening has the same dimensions in all lids.
- **Sound opening:** the microphone connectors J8 and J9 of the board are at x = 55.12 mm. The sound opening of the flat lid is above them. The sound opening of the lid for a fan is at x = 59.2 mm, because the frame of the fan would lie directly below an opening at x = 55.12 mm. The microphone lies more than 20 mm below the lid, so that this offset does not matter for the sound.
- **Screw post at J11:** in both lids the screw post next to pin header J11 is flattened by 0.5 mm. In the model this increases the distance between the screw post and a plug on pin 1 of J11 from 0.30 mm to 0.80 mm.
- **Walls of the base:** the base has walls below all openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the XT60 connector, and two ribs reach down to the DC socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and 0.15 mm above the DC socket.
- **Screw posts:** the screw posts of the lid rest on the board. The wall of the lid ends 0.2 mm above the base.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

## Print status

| File | Print status |
|---|---|
| `lite_dev_base.stl` | Design |
| `lite_dev_lid_flat.stl` | Design |
| `lite_dev_lid_fan.stl` | Design |
| `lite_dev_plug.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lids and the plug are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. If the plug is used, it is inserted from the inside into the opening of the lid. Its collar rests against the inner side of the wall.
3. The lid is placed over the board from above.
4. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
5. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch, the push button and the infrared receiver are located in an opening of the upper wall. The lever of the slide switch and the push button protrude about 2 to 4 mm beyond the wall. This value is estimated from a photo of a built board of revision V2.0.0.
- The lid has twelve holes for a screwdriver above the screws of the output terminals.
- The lid has holes above the seven LEDs and a group of small holes above the microphone.
- One wall has an opening for the cable to pin header J11.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`lite_dev_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments, the names of the modules and variables and the values of the variables are in English. The print files of this folder were generated again from these source files with the English values. Their geometry is the same as the geometry of the print files for V2.5.0. The source file also contains the settings for the other board revisions of the Lite Dev. They are not needed for this revision.

Two variables at the top of `lite_dev_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `board` | board revision. For this revision `"V2.6"` is used; it gives the same parts as `"V2.5"`. |
| `part` | part: `"base"` (base), `"lid_flat"` (flat lid), `"lid_fan"` (lid for a fan), `"plug"` (plug). The default `"all"` shows an overview of the parts and is not intended for printing. |

Commands for the command line, one for each print file:

```
openscad -o lite_dev_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_flat.stl -D "part=\"lid_flat\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_fan.stl -D "part=\"lid_fan\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug.stl -D "part=\"plug\"" lite_dev_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains further parts. This folder contains no print files for them:

- **Light guides** for the holes above the LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`). In the current model the stem of the light guide has a diameter of 2.7 mm and the holes in the lid have a diameter of 2.6 mm.
- **Draft of a lid with a closed operating side** (`"lid_flat_v2"`, `"base_v2"`, `"slider"`, `"button"`). A printed slider and a printed push button operate the slide switch and the push button of the board. Two dimensions of this draft are assumed and not measured.
- **Base variant for mounting behind the cover frame of a flush-mounted socket outlet** (`"base_socket"`). Its dimensions apply to one specific cover frame.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on a board.
- No test results have been recorded for the lid for a fan with a fan installed.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

<a name="overview-of-the-board-family" id="overview-of-the-board-family"></a>

<details>
<summary><b>Overview of the board family</b></summary>

The page [`enclosure/`](../../enclosure/README.md) of the board family lists the enclosures of all revisions of the LED-Controller Lite Dev with a link to the folder of each revision.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Lite Dev V2.6.2

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für [LED-Controller Lite Dev V2.6.2](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand. Bis zum 25.11.2026 hieß die Platine „Light“.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft.

<p>
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Lite Dev V2.6.2, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Lite Dev V2.6.2, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Das steckbare ESP32-Modul ist nicht dargestellt. Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für LED-Controller Lite Dev V2.6.2" width="640">

*Explosionsansicht: Deckel, Boden und Kleinteile, gerendert aus den Druckdateien dieses Ordners. Die Platine ist nicht dargestellt; die Kleinteile liegen neben dem Gehäuse.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `lite_dev_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `lite_dev_lid_flat.stl` | 1 (alternativ zum anderen Deckel) | Flacher Deckel. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze. |
| `lite_dev_lid_fan.stl` | 1 (alternativ zum anderen Deckel) | Deckel für einen Lüfter. 10 mm höher als der flache Deckel, mit einem Rahmen für einen Lüfter von 40 × 40 × 10 mm auf der Innenseite. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt und bläst Luft in das Gehäuse. |
| `lite_dev_plug.stl` | 1 (wahlweise) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J11 in der Wand, wenn J11 nicht benutzt wird. |

Der Boden hat denselben Inhalt wie der Boden für die Platinen V2.4.0 und V2.5.0, die Deckel denselben Inhalt wie die Deckel für V2.5.0. Die Anschlüsse, die Taster und die Befestigungslöcher der V2.6.0, der V2.6.1 und der V2.6.2 liegen an denselben Stellen wie auf der V2.5.0 (der Taster SW2 liegt 0,02 mm höher auf der Platine).

## Eigenschaften dieser Fassung der Platine

- **XT60-Anschluss und DC-Buchse:** Ihre Vorderseiten liegen 2,65 mm vor dem Rand der Platine. Das sind 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses. Die Öffnungen sind nur so groß wie die Anschlüsse.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J11 in der Wand, wenn J11 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.
- **Schallöffnung:** Die Mikrofonanschlüsse J8 und J9 der Platine liegen bei x = 55,12 mm. Die Schallöffnung des flachen Deckels liegt über ihnen. Die Schallöffnung des Deckels für einen Lüfter liegt bei x = 59,2 mm, weil der Rahmen des Lüfters bei x = 55,12 mm direkt unter der Öffnung läge. Das Mikrofon liegt mehr als 20 mm unter dem Deckel, sodass diese Verschiebung für den Schall keine Rolle spielt.
- **Schraubdom an J11:** In beiden Deckeln ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht. Im Modell vergrößert das den Abstand zwischen dem Schraubdom und einem Stecker auf Pin 1 von J11 von 0,30 mm auf 0,80 mm.
- **Mauern des Bodens:** Der Boden hat Mauern unter allen Öffnungen des Deckels. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei Rippen bis auf die DC-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und 0,15 mm über der DC-Buchse.
- **Schraubdome:** Die Schraubdome des Deckels liegen auf der Platine auf. Die Wand des Deckels endet 0,2 mm über dem Boden.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

## Druckstand

| Datei | Druckstand |
|---|---|
| `lite_dev_base.stl` | Entwurf |
| `lite_dev_lid_flat.stl` | Entwurf |
| `lite_dev_lid_fan.stl` | Entwurf |
| `lite_dev_plug.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Wenn der Blindstopfen verwendet wird, wird er von innen in die Öffnung des Deckels gesteckt. Sein Kragen liegt innen an der Wand an.
3. Der Deckel wird von oben über die Platine gesetzt.
4. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
5. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter, der Taster und der Infrarot-Empfänger befinden sich in einer Öffnung der oberen Wand. Der Hebel des Schiebeschalters und der Taster ragen etwa 2 bis 4 mm aus der Wand heraus. Dieser Wert ist aus einem Foto einer gebauten Platine der Fassung V2.0.0 geschätzt.
- Der Deckel hat zwölf Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen.
- Der Deckel hat Löcher über den sieben LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Eine Wand hat eine Öffnung für das Kabel zur Stiftleiste J11.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`lite_dev_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Druckdateien dieses Ordners wurden mit den englischen Werten neu aus diesen Quelldateien erzeugt. Ihre Geometrie ist dieselbe wie die der Druckdateien für V2.5.0. Die Quelldatei enthält auch die Einstellungen für die anderen Fassungen der Lite Dev. Sie werden für diese Fassung nicht gebraucht.

Zwei Variablen am Anfang von `lite_dev_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `board` | Fassung der Platine. Für diese Fassung wird `"V2.6"` verwendet; es ergibt dieselben Teile wie `"V2.5"`. |
| `part` | Teil: `"base"`, `"lid_flat"`, `"lid_fan"`, `"plug"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o lite_dev_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_flat.stl -D "part=\"lid_flat\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_fan.stl -D "part=\"lid_fan\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug.stl -D "part=\"plug\"" lite_dev_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält weitere Teile. Für sie enthält dieser Ordner keine Druckdateien:

- **Lichtleiter** für die Löcher über den LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm, und die Löcher im Deckel haben einen Durchmesser von 2,6 mm.
- **Entwurf eines Deckels mit geschlossener Bedienseite** (`"lid_flat_v2"`, `"base_v2"`, `"slider"`, `"button"`). Ein gedruckter Schieber und ein gedruckter Druckknopf betätigen den Schiebeschalter und den Taster der Platine. Zwei Maße dieses Entwurfs sind angenommen und nicht gemessen.
- **Boden-Variante für die Montage hinter dem Abdeckrahmen einer Unterputz-Steckdose** (`"base_socket"`). Ihre Maße gelten für einen bestimmten Abdeckrahmen.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controllers Lite Dev mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
