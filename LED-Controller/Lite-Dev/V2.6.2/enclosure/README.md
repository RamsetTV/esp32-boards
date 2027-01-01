# Enclosure for the LED-Controller Lite Dev V2.6.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Lite Dev V2.6.2](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall. Until 2026-11-25 the name of the board was "Light".

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print.

<p>
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Lite Dev V2.6.2, lid semi-transparent" width="49%">
  <img src="LED-Controller-Lite-Dev_V2.6.2_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Lite Dev V2.6.2, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). The plug-in ESP32 module is not shown. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `lite_dev_base.stl` | 1 | Base. The board lies on its four spacers. |
| `lite_dev_lid_flat.stl` | 1 (alternative to the other lid) | Flat lid. The inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots. |
| `lite_dev_lid_fan.stl` | 1 (alternative to the other lid) | Lid for a fan. 10 mm higher than the flat lid, with a frame for a fan of 40 × 40 × 10 mm on its inner side. The fan is fastened with four screws through the lid and blows air into the enclosure. |
| `lite_dev_plug.stl` | 1 (alternative to the other plug) | Plug. Closes the opening for pin header J11 in the right wall when J11 is not used. |
| `lite_dev_plug_cable.stl` | 1 (alternative to the other plug) | Plug with a notch of 5 × 5 mm for the sensor cable of pin header J11. The notch is open downwards. |

**The files of this folder fit the board revisions V2.5.0 to V2.6.2.** The connectors, the push buttons and the mounting holes of these revisions are at the same positions (the push button SW2 is 0.02 mm higher on the board from V2.6.0 on). The base and the lids of this folder belong together: they do not fit the base or the lids of the enclosure in the folders of the other revisions.

## Properties of this board revision

- **Closed frames:** the walls reach directly up to the connectors, with a nominal clearance of 0.2 mm. The lower half of each opening is in the base and the upper half is in the lid.
- **Output terminals:** below the terminals the base has a sill that ends 0.6 mm above the top side of the board, below the wires and below the collar of a 1.5 mm² wire ferrule (until 2026-12-31: 1.0 mm; only `lite_dev_base.stl` has changed, the lids are unchanged). Above it the lid has one opening per terminal, open downwards and 0.3 mm smaller than the terminal at the sides and at the top.
- **Removing the lid:** the lid is removed straight upwards. The wires and plugs of the walls can stay connected. Only the cable of a fan at J10 has to be unplugged.
- **XT60 connector and DC socket:** their front faces lie 2.65 mm beyond the edge of the board. This is 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure.
- **Plug at J11:** one of the two plugs is always fitted. It slides from below into two rails on the inner side of the lid, up to a stop, and a snap hook holds it. The plug stays in the lid when the lid is removed. When the lid is mounted, the wall of the base closes the way down. The outer face of the plug is flush with the wall. The joint around the plug is 0.2 mm wide at nominal dimensions, and the collar of the plug covers it from behind. The plugs of this folder fit only the lids of this folder.
- **Sound opening:** the microphone connectors J8 and J9 of the board are at x = 55.12 mm. The sound opening of the flat lid is above them. The sound opening of the lid for a fan is at x = 59.2 mm, because the frame of the fan would lie directly below an opening at x = 55.12 mm. The microphone lies more than 20 mm below the lid, so that this offset does not matter for the sound.
- **Screw post at J11:** in both lids the screw post next to pin header J11 is flattened by 0.5 mm. In the model this increases the distance between the screw post and a plug on pin 1 of J11 from 0.30 mm to 0.80 mm.
- **Wall of the base at J11:** the base has a wall below the opening for J11. It ends 0.3 mm below the top side of the board and covers the solder joints.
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
| `lite_dev_plug_cable.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The base, the lids and the plugs are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. The board is placed on the four spacers of the base.
2. The lid is turned over. One of the two plugs is pushed from the open side, with its flat outer face outwards, into the two rails beside the opening for J11 until the snap hook holds it: the plug with the notch if a sensor cable is connected to J11, otherwise the closed plug. To remove the plug, the lower end of the snap hook is bent slightly away from the wall and the plug is pulled out downwards.
3. The lid is placed over the board from above. This is also possible with the wires connected. A sensor cable of J11 lies on the wall of the base, and the notch of the plug is lowered over it.
4. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts are the columns in the lid above the four mounting holes of the board. They have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
5. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

![Lid seen from inside: the plug of J11 is pushed into the rails](images/lite_dev_plug_rails.png)

## Operation with the lid mounted

- The slide switch, the push button and the infrared receiver are located in the upper wall, each in an opening of its own. The lever of the slide switch lies in a recess.
- The lid has twelve holes for a screwdriver above the screws of the output terminals.
- The lid has holes above the seven LEDs and a group of small holes above the microphone.
- The cable of pin header J11 leaves through the notch of the plug in the right wall. It can stay connected when the lid is removed.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`lite_dev_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` and `rahmen_lib.scad` in the same folder. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls and support ribs. The library `rahmen_lib.scad` contains the closed frames around the connectors and the plug with its rails. The comments, the names of the modules and variables and the values of the variables are in English. The source file is valid for the board revisions V2.4.0 and later.

Two variables at the top of `lite_dev_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `board` | board revision. For this revision `"V2.6"` is used; it gives the same parts as `"V2.5"`. |
| `part` | part: `"base"` (base), `"lid_flat"` (flat lid), `"lid_fan"` (lid for a fan), `"plug"` (plug), `"plug_cable"` (plug with notch). The default `"all"` shows an overview of the parts and is not intended for printing. |

Commands for the command line, one for each print file:

```
openscad -o lite_dev_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_flat.stl -D "part=\"lid_flat\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_fan.stl -D "part=\"lid_fan\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug.stl -D "part=\"plug\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug_cable.stl -D "part=\"plug_cable\"" lite_dev_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains further parts. This folder contains no print files for them:

- **Light guides** for the holes above the LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`). In the current model the stem of the light guide has a diameter of 2.7 mm and the holes in the lid have a diameter of 2.6 mm.
- **Base variant for mounting behind the cover frame of a flush-mounted socket outlet** (`"base_socket"`). Its dimensions apply to one specific cover frame.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on a board.
- No test results have been recorded for the lid for a fan with a fan installed.
- The enclosure was checked against the manufacturing data of V2.6.2 (Gerber, BOM and placement file) with the flat lid and with the lid for a fan; the check found no collision (calculated).
- The clearance of 0.2 mm around the connectors is a nominal value. It was not tried with a print.
- The rails, the snap hook and the movement of the plug were checked in the model. They were not tried with a print.
- The web between the XT60 connector and the DC socket is 0.8 mm thick, because the two connectors are only 1.17 mm apart. The clearance to the two connectors is 0.185 mm there.
- The openings for the output terminals were checked with wires of 3.4 mm outer diameter.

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

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `lite_dev_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern. |
| `lite_dev_lid_flat.stl` | 1 (alternativ zum anderen Deckel) | Flacher Deckel. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze. |
| `lite_dev_lid_fan.stl` | 1 (alternativ zum anderen Deckel) | Deckel für einen Lüfter. 10 mm höher als der flache Deckel, mit einem Rahmen für einen Lüfter von 40 × 40 × 10 mm auf der Innenseite. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt und bläst Luft in das Gehäuse. |
| `lite_dev_plug.stl` | 1 (alternativ zum anderen Stopfen) | Blindstopfen. Verschließt die Öffnung für die Stiftleiste J11 in der rechten Wand, wenn J11 nicht benutzt wird. |
| `lite_dev_plug_cable.stl` | 1 (alternativ zum anderen Stopfen) | Stopfen mit einer Kerbe von 5 × 5 mm für das Sensorkabel der Stiftleiste J11. Die Kerbe ist nach unten offen. |

**Die Dateien dieses Ordners passen auf die Platinen V2.5.0 bis V2.6.2.** Die Anschlüsse, die Taster und die Befestigungslöcher dieser Fassungen liegen an denselben Stellen (der Taster SW2 liegt ab der V2.6.0 0,02 mm höher auf der Platine). Der Boden und die Deckel dieses Ordners gehören zusammen: Sie passen nicht zum Boden oder zu den Deckeln der Gehäuse in den Ordnern der anderen Fassungen.

## Eigenschaften dieser Fassung der Platine

- **Geschlossene Rahmen:** Die Wände reichen direkt bis an die Anschlüsse, mit 0,2 mm Luft beim Nennmaß. Die untere Hälfte jeder Öffnung liegt im Boden, die obere im Deckel.
- **Ausgangsklemmen:** Unter den Klemmen hat der Boden eine Schwelle, die 0,6 mm über der Oberseite der Platine endet, unter den Leitungen und unter dem Kragen einer Aderendhülse 1,5 mm² (bis 31.12.2026: 1,0 mm; geändert ist nur `lite_dev_base.stl`, die Deckel sind unverändert). Darüber hat der Deckel je Klemme eine Öffnung, nach unten offen und an den Seiten und oben 0,3 mm kleiner als die Klemme.
- **Deckel abnehmen:** Der Deckel wird gerade nach oben abgenommen. Die Leitungen und Stecker der Wände können angeschlossen bleiben. Nur das Kabel eines Lüfters an J10 muss abgezogen werden.
- **XT60-Anschluss und DC-Buchse:** Ihre Vorderseiten liegen 2,65 mm vor dem Rand der Platine. Das sind 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses.
- **Stopfen an J11:** Einer der beiden Stopfen ist immer eingesetzt. Er wird von unten in zwei Schienen an der Innenseite des Deckels geschoben, bis zu einem Anschlag, und ein Rasthaken hält ihn. Beim Abnehmen des Deckels bleibt der Stopfen im Deckel. Bei montiertem Deckel verschließt die Mauer des Bodens den Weg nach unten. Die Außenfläche des Stopfens ist bündig mit der Wand. Die Fuge um den Stopfen ist beim Nennmaß 0,2 mm breit, und der Kragen des Stopfens verdeckt sie von hinten. Die Stopfen dieses Ordners passen nur zu den Deckeln dieses Ordners.
- **Schallöffnung:** Die Mikrofonanschlüsse J8 und J9 der Platine liegen bei x = 55,12 mm. Die Schallöffnung des flachen Deckels liegt über ihnen. Die Schallöffnung des Deckels für einen Lüfter liegt bei x = 59,2 mm, weil der Rahmen des Lüfters bei x = 55,12 mm direkt unter der Öffnung läge. Das Mikrofon liegt mehr als 20 mm unter dem Deckel, sodass diese Verschiebung für den Schall keine Rolle spielt.
- **Schraubdom an J11:** In beiden Deckeln ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht. Im Modell vergrößert das den Abstand zwischen dem Schraubdom und einem Stecker auf Pin 1 von J11 von 0,30 mm auf 0,80 mm.
- **Mauer des Bodens an J11:** Der Boden hat eine Mauer unter der Öffnung für J11. Sie endet 0,3 mm unter der Oberseite der Platine und verdeckt die Lötstellen.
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
| `lite_dev_plug_cable.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Der Boden, die Deckel und die Stopfen sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Die Platine wird auf die vier Abstandshalter des Bodens gelegt.
2. Der Deckel wird umgedreht. Einer der beiden Stopfen wird von der offenen Seite mit der glatten Außenfläche nach außen in die zwei Schienen neben der Öffnung für J11 geschoben, bis der Rasthaken ihn hält: der Stopfen mit der Kerbe, wenn ein Sensorkabel an J11 angeschlossen ist, sonst der Blindstopfen. Zum Herausnehmen wird das untere Ende des Rasthakens leicht von der Wand weggebogen und der Stopfen nach unten herausgezogen.
3. Der Deckel wird von oben über die Platine gesetzt. Das geht auch mit angeschlossenen Leitungen. Ein Sensorkabel an J11 liegt auf der Mauer des Bodens, und die Kerbe des Stopfens wird darüber gesetzt.
4. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome sind die Säulen im Deckel über den vier Befestigungslöchern der Platine. Sie haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
5. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

![Deckel von innen: Der Stopfen von J11 wird in die Schienen geschoben](images/lite_dev_plug_rails.png)

## Bedienung bei montiertem Deckel

- Der Schiebeschalter, der Taster und der Infrarot-Empfänger befinden sich in der oberen Wand, jeder in einer eigenen Öffnung. Der Hebel des Schiebeschalters liegt in einer Mulde.
- Der Deckel hat zwölf Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen.
- Der Deckel hat Löcher über den sieben LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Das Kabel der Stiftleiste J11 tritt durch die Kerbe des Stopfens in der rechten Wand aus. Es kann beim Abnehmen des Deckels angeschlossen bleiben.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`lite_dev_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` und `rahmen_lib.scad` im selben Ordner. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern und Stützrippen. Die Bibliothek `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse und den Stopfen mit seinen Schienen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch. Die Quelldatei gilt für die Platinen ab V2.4.0.

Zwei Variablen am Anfang von `lite_dev_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `board` | Fassung der Platine. Für diese Fassung wird `"V2.6"` verwendet; es ergibt dieselben Teile wie `"V2.5"`. |
| `part` | Teil: `"base"`, `"lid_flat"`, `"lid_fan"`, `"plug"`, `"plug_cable"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o lite_dev_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_flat.stl -D "part=\"lid_flat\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_lid_fan.stl -D "part=\"lid_fan\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug.stl -D "part=\"plug\"" lite_dev_gehaeuse.scad
openscad -o lite_dev_plug_cable.stl -D "part=\"plug_cable\"" lite_dev_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält weitere Teile. Für sie enthält dieser Ordner keine Druckdateien:

- **Lichtleiter** für die Löcher über den LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm, und die Löcher im Deckel haben einen Durchmesser von 2,6 mm.
- **Boden-Variante für die Montage hinter dem Abdeckrahmen einer Unterputz-Steckdose** (`"base_socket"`). Ihre Maße gelten für einen bestimmten Abdeckrahmen.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.
- Das Gehäuse wurde gegen die Fertigungsdaten der V2.6.2 (Gerber, Stückliste und Bestückungsdatei) mit dem flachen Deckel und mit dem Deckel für einen Lüfter geprüft; die Prüfung fand keine Kollision (gerechnet).
- Die 0,2 mm Luft um die Anschlüsse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Die Schienen, der Rasthaken und die Bewegung des Stopfens wurden im Modell geprüft. Sie wurden nicht mit einem Druck erprobt.
- Der Steg zwischen dem XT60-Anschluss und der DC-Buchse ist 0,8 mm dick, weil die beiden Anschlüsse nur 1,17 mm auseinander liegen. Die Luft zu den beiden Anschlüssen beträgt dort 0,185 mm.
- Die Öffnungen für die Ausgangsklemmen wurden mit Leitungen von 3,4 mm Außendurchmesser geprüft.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

<a name="überblick-der-platinenfamilie" id="überblick-der-platinenfamilie"></a>

<details>
<summary><b>Überblick der Platinenfamilie</b></summary>

Die Seite [`enclosure/`](../../enclosure/README.md#deutsch) der Platinenfamilie listet die Gehäuse aller Fassungen des LED-Controllers Lite Dev mit einem Verweis auf den Ordner jeder Fassung auf.

</details>

</details>
