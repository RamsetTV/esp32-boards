# Enclosure for the LED-Controller Lite

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the files for a 3D-printed enclosure for the [LED-Controller Lite](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

Until 2026-11-25 the name of the board was "Light". The file names in this folder still use this name.

**Prototype, work in progress.** No file in this folder is verified by a print in its current state. An earlier state of the base and of both lids is verified by one print in ASA with a board V2.0. The files were changed after that. The changes are listed below. They have not been checked with a new print. The files for V2.4 and V2.5 belong to revisions of the board with the status design.

## Files for each board revision

| Board revision | Base | Lid (one of the two) | Optional |
|---|---|---|---|
| V2.0, V2.1, V2.2 | `light_boden.stl` | `light_deckel_flach.stl` or `light_deckel_luefter.stl` | `light_stopfen.stl` |
| V2.3, V2.4 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.4.stl` or `light_deckel_luefter_platine_V2.4.stl` | `light_stopfen.stl` |
| V2.5 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.5.stl` or `light_deckel_luefter_platine_V2.5.stl` | `light_stopfen.stl` |
| Lite S3 | no enclosure yet | | |

The file names are German: `boden` is the base, `deckel_flach` is the flat lid, `deckel_luefter` is the lid for a fan, and `stopfen` is the plug.

- **Flat lid:** the inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots.
- **Lid for a fan:** this lid is 10 mm higher than the flat lid. A frame for a fan with the dimensions 40 × 40 × 10 mm is located on the inner side of the lid. The fan is fastened with four screws through the lid. It blows air into the enclosure.
- **Plug:** the plug closes the opening for pin header J11 in the wall when J11 is not used. This opening has the same dimensions in all lids.

The three sets of files differ in the following points:

- **V2.0 to V2.2:** the front faces of the XT60 connector and of the DC socket lie 1.6 mm and 1.4 mm beyond the edge of the board. This position is inside the wall of the enclosure. The plugs therefore enter the wall. The openings for these two connectors are larger than the connectors.
- **V2.4:** both connectors are moved outward. Their front faces lie 2.65 mm beyond the edge of the board. This is 0.15 mm behind the outer side of the wall. The plugs remain outside the enclosure. The openings are only as large as the connectors. The manufacturing data of V2.3 in this repository already have this position.
- **V2.5:** the base is the same as for V2.4. The microphone connectors of the board are moved by 3.43 mm. The sound opening of the flat lid is moved by the same distance. The sound opening of the lid for a fan is not moved, because the frame of the fan would lie directly below it. In both lids the screw post next to pin header J11 is flattened by 0.5 mm.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

## Print status

| File | Print status |
|---|---|
| `light_boden.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_deckel_flach.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_deckel_luefter.stl` | Current state: not printed. Earlier state: one print in ASA. |
| `light_stopfen.stl` | Not printed. |
| `light_boden_platine_V2.4.stl` | Not printed. |
| `light_deckel_flach_platine_V2.4.stl`, `light_deckel_luefter_platine_V2.4.stl` | Not printed. |
| `light_deckel_flach_platine_V2.5.stl`, `light_deckel_luefter_platine_V2.5.stl` | Not printed. |

The earlier state is the state of 2026-11-02. A board V2.0 was checked in the printed enclosure of this state. The following changes were made after that:

1. **Base, 2026-11-19:** walls were added on the base below all openings of the lid. They end 0.3 mm below the top side of the board. They cover the bottom side of the board and the solder joints, which were visible through the openings before. The plug for the opening of J11 was added on the same day.
2. **Base, 2026-11-20:** the base now has recesses for socket head cap screws M3 (ISO 4762). The earlier state was made for countersunk screws.
3. **Lids, 2026-11-21:** the text on the lid was removed.
4. **Lids, 2026-11-22:** support ribs were added. Two ribs reach from the lid down to the XT60 connector, and two ribs reach down to the DC socket. The ribs take up the forces that occur when a plug is inserted or when a cable is pulled. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and 0.15 mm above the DC socket.
5. **Lids, 2026-11-22:** the screw posts of the lid now rest on the board. Before, they ended 0.2 mm above the board. The wall of the lid now ends 0.2 mm above the base. The reason for this change was found on the enclosure of the IR-RF-Controller: there the base lifted at one corner when the screws were tightened.
6. **2026-11-22 and 2026-11-26:** the files for V2.4 and for V2.5 were added.

The earlier state fitted a board V2.0. This does not prove that the current files fit without rework. The current files contain the corrections, but they are not proven by a print.

## Printing

- Material of the print of the earlier state: ASA.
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

- The slide switch, the push button and the infrared receiver are located in an opening of the upper wall. On V2.0 the lever of the slide switch and the push button protrude about 2 to 4 mm beyond the wall. This value is estimated from a photo.
- The lid has twelve holes for a screwdriver above the screws of the output terminals.
- The lid has holes above the seven LEDs and a group of small holes above the microphone.
- One wall has an opening for the cable to pin header J11.
- The USB socket of the ESP32 module is not accessible when the lid is mounted.

## OpenSCAD source files

`light_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

Two variables at the top of `light_gehaeuse.scad` select what is generated:

| Variable | Values |
|---|---|
| `platine` | board revision: `"V2.0"` (default, valid for V2.0 to V2.3), `"V2.4"` or `"V2.5"` |
| `teil` | part: `"boden"` (base), `"deckel_flach"` (flat lid), `"deckel_luefter"` (lid for a fan), `"stopfen"` (plug). The default `"alles"` shows an overview of the parts and is not intended for printing. |

Example for the command line:

```
openscad -o light_boden_platine_V2.4.stl -D "teil=\"boden\"" -D "platine=\"V2.4\"" light_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains further parts. This folder contains no print files for them:

- **Light guides** for the holes above the LEDs (`lichtleiter_flach`, `lichtleiter_luefter`). In the current model the stem of the light guide has a diameter of 2.7 mm and the holes in the lid have a diameter of 2.6 mm. The light guides have not been printed.
- **Draft of a lid with a closed operating side** (`deckel_flach_v2`, `boden_v2`, `schieber`, `knopf`). A printed slider and a printed push button operate the slide switch and the push button of the board. Two dimensions of this draft are assumed and not measured. The draft has not been printed.
- **Base variant for mounting behind the cover frame of a flush-mounted socket outlet** (`boden_steckdose`). Its dimensions apply to one specific cover frame. The current state has not been printed.

## Known limitations

- No file in this folder has been printed in its current state (see "Print status").
- The heights of the components are taken from the datasheets. They were not measured on a board. This applies in particular to the files for V2.4 and V2.5, because these revisions have the status design.
- In the lids for V2.5 the screw post next to pin header J11 is flattened by 0.5 mm. In the model this increases the distance between the screw post and a plug on pin 1 of J11 from 0.30 mm to 0.80 mm. The lids for V2.0 to V2.4 do not have this change.
- No test results have been recorded for the lid for a fan with a fan installed.
- There is no enclosure for the variant Lite S3 yet.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Lite

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [LED-Controller Lite](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

Bis zum 25.11.2026 hieß die Platine „Light“. Die Dateinamen in diesem Ordner verwenden noch diesen Namen.

**Prototyp, Work in Progress.** Keine Datei in diesem Ordner ist in ihrem jetzigen Stand durch einen Druck geprüft. Ein früherer Stand des Bodens und der beiden Deckel ist durch einen Druck in ASA mit einer Platine V2.0 geprüft. Danach wurden die Dateien geändert. Die Änderungen stehen unten. Sie sind nicht durch einen neuen Druck geprüft. Die Dateien für V2.4 und V2.5 gehören zu Fassungen der Platine mit dem Status Entwurf.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel (einer von beiden) | Wahlweise |
|---|---|---|---|
| V2.0, V2.1, V2.2 | `light_boden.stl` | `light_deckel_flach.stl` oder `light_deckel_luefter.stl` | `light_stopfen.stl` |
| V2.3, V2.4 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.4.stl` oder `light_deckel_luefter_platine_V2.4.stl` | `light_stopfen.stl` |
| V2.5 | `light_boden_platine_V2.4.stl` | `light_deckel_flach_platine_V2.5.stl` oder `light_deckel_luefter_platine_V2.5.stl` | `light_stopfen.stl` |
| Lite S3 | noch kein Gehäuse | | |

In den Dateinamen bedeutet `deckel_flach` den flachen Deckel, `deckel_luefter` den Deckel für einen Lüfter und `stopfen` den Blindstopfen.

- **Flacher Deckel:** Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze.
- **Deckel für einen Lüfter:** Dieser Deckel ist 10 mm höher als der flache Deckel. An der Innenseite des Deckels befindet sich ein Rahmen für einen Lüfter mit den Maßen 40 × 40 × 10 mm. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt. Er bläst Luft in das Gehäuse.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J11 in der Wand, wenn J11 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.

Die drei Dateisätze unterscheiden sich in folgenden Punkten:

- **V2.0 bis V2.2:** Die Vorderseiten des XT60-Anschlusses und der DC-Buchse liegen 1,6 mm und 1,4 mm außerhalb der Platinenkante. Diese Stelle liegt innerhalb der Gehäusewand. Die Stecker reichen deshalb in die Wand hinein. Die Öffnungen für diese beiden Anschlüsse sind größer als die Anschlüsse.
- **V2.4:** Beide Anschlüsse sind nach außen versetzt. Ihre Vorderseiten liegen 2,65 mm außerhalb der Platinenkante. Das sind 0,15 mm hinter der Außenseite der Wand. Die Stecker bleiben außerhalb des Gehäuses. Die Öffnungen sind nur so groß wie die Anschlüsse. Die Fertigungsdaten der V2.3 in diesem Repository haben bereits diese Lage.
- **V2.5:** Der Boden ist derselbe wie für V2.4. Die Mikrofonanschlüsse der Platine sind um 3,43 mm versetzt. Die Schallöffnung des flachen Deckels ist um dieselbe Strecke versetzt. Die Schallöffnung des Deckels für einen Lüfter ist nicht versetzt, weil sonst der Rahmen des Lüfters direkt darunter läge. In beiden Deckeln ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

## Druckstand

| Datei | Druckstand |
|---|---|
| `light_boden.stl` | Jetziger Stand: nicht gedruckt. Früherer Stand: ein Druck in ASA. |
| `light_deckel_flach.stl` | Jetziger Stand: nicht gedruckt. Früherer Stand: ein Druck in ASA. |
| `light_deckel_luefter.stl` | Jetziger Stand: nicht gedruckt. Früherer Stand: ein Druck in ASA. |
| `light_stopfen.stl` | Nicht gedruckt. |
| `light_boden_platine_V2.4.stl` | Nicht gedruckt. |
| `light_deckel_flach_platine_V2.4.stl`, `light_deckel_luefter_platine_V2.4.stl` | Nicht gedruckt. |
| `light_deckel_flach_platine_V2.5.stl`, `light_deckel_luefter_platine_V2.5.stl` | Nicht gedruckt. |

Der frühere Stand ist der Stand vom 02.11.2026. Eine Platine V2.0 wurde im gedruckten Gehäuse dieses Stands geprüft. Danach wurde Folgendes geändert:

1. **Boden, 19.11.2026:** Auf dem Boden wurden Mauern unter allen Öffnungen des Deckels ergänzt. Sie enden 0,3 mm unter der Oberseite der Platine. Sie verdecken die Unterseite der Platine und die Lötstellen, die vorher durch die Öffnungen sichtbar waren. Am selben Tag wurde der Blindstopfen für die Öffnung von J11 ergänzt.
2. **Boden, 20.11.2026:** Der Boden hat jetzt Senkungen für Zylinderkopfschrauben M3 mit Innensechskant (ISO 4762). Der frühere Stand war für Senkkopfschrauben ausgelegt.
3. **Deckel, 21.11.2026:** Der Schriftzug auf dem Deckel wurde entfernt.
4. **Deckel, 22.11.2026:** Stützrippen wurden ergänzt. Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei Rippen bis auf die DC-Buchse. Die Rippen nehmen die Kräfte auf, die beim Einstecken eines Steckers oder beim Zug an einem Kabel entstehen. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und 0,15 mm über der DC-Buchse.
5. **Deckel, 22.11.2026:** Die Schraubdome des Deckels liegen jetzt auf der Platine auf. Vorher endeten sie 0,2 mm über der Platine. Die Wand des Deckels endet jetzt 0,2 mm über dem Boden. Der Grund für diese Änderung zeigte sich am Gehäuse des IR-RF-Controllers: Dort hob sich der Boden beim Anziehen der Schrauben an einer Ecke ab.
6. **22.11.2026 und 26.11.2026:** Die Dateien für V2.4 und für V2.5 wurden ergänzt.

Der frühere Stand hat zu einer Platine V2.0 gepasst. Das belegt nicht, dass die jetzigen Dateien ohne Nacharbeit passen. Die jetzigen Dateien enthalten die Korrekturen, sind aber nicht durch einen Druck belegt.

## Drucken

- Material des Drucks des früheren Stands: ASA.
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

- Der Schiebeschalter, der Taster und der Infrarot-Empfänger befinden sich in einer Öffnung der oberen Wand. Bei der V2.0 ragen der Hebel des Schiebeschalters und der Taster etwa 2 bis 4 mm aus der Wand heraus. Dieser Wert ist aus einem Foto geschätzt.
- Der Deckel hat zwölf Löcher für einen Schraubendreher über den Schrauben der Ausgangsklemmen.
- Der Deckel hat Löcher über den sieben LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Eine Wand hat eine Öffnung für das Kabel zur Stiftleiste J11.
- Die USB-Buchse des ESP32-Moduls ist bei montiertem Deckel nicht zugänglich.

## OpenSCAD-Quelldateien

`light_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Zwei Variablen am Anfang von `light_gehaeuse.scad` legen fest, was erzeugt wird:

| Variable | Werte |
|---|---|
| `platine` | Fassung der Platine: `"V2.0"` (Vorgabe, gilt für V2.0 bis V2.3), `"V2.4"` oder `"V2.5"` |
| `teil` | Teil: `"boden"`, `"deckel_flach"`, `"deckel_luefter"`, `"stopfen"`. Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht. |

Beispiel für die Kommandozeile:

```
openscad -o light_boden_platine_V2.4.stl -D "teil=\"boden\"" -D "platine=\"V2.4\"" light_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält weitere Teile. Für sie enthält dieser Ordner keine Druckdateien:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter_flach`, `lichtleiter_luefter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm, und die Löcher im Deckel haben einen Durchmesser von 2,6 mm. Die Lichtleiter sind nicht gedruckt.
- **Entwurf eines Deckels mit geschlossener Bedienseite** (`deckel_flach_v2`, `boden_v2`, `schieber`, `knopf`). Ein gedruckter Schieber und ein gedruckter Druckknopf betätigen den Schiebeschalter und den Taster der Platine. Zwei Maße dieses Entwurfs sind angenommen und nicht gemessen. Der Entwurf ist nicht gedruckt.
- **Boden-Variante für die Montage hinter dem Abdeckrahmen einer Unterputz-Steckdose** (`boden_steckdose`). Ihre Maße gelten für einen bestimmten Abdeckrahmen. Der jetzige Stand ist nicht gedruckt.

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist in ihrem jetzigen Stand gedruckt (siehe „Druckstand“).
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an einer Platine gemessen. Das gilt besonders für die Dateien für V2.4 und V2.5, weil diese Fassungen den Status Entwurf haben.
- In den Deckeln für V2.5 ist der Schraubdom neben der Stiftleiste J11 um 0,5 mm abgeflacht. Im Modell vergrößert das den Abstand zwischen dem Schraubdom und einem Stecker auf Pin 1 von J11 von 0,30 mm auf 0,80 mm. Die Deckel für V2.0 bis V2.4 haben diese Änderung nicht.
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.
- Für die Variante Lite S3 gibt es noch kein Gehäuse.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
