# Enclosure for the IR-RF-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the files for a 3D-printed enclosure for the [IR-RF-Controller](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** The base and the lid for revision V1.1 are verified by a print in ASA on a board of this revision. They fit this board revision. Several test prints with corrections preceded this state. They are listed below. All other files in this folder are not verified by a print in their current state, and their board revisions have the status design.

## Files for each board revision

| Board revision | Base | Lid | Further parts |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.1, V2.2, V2.3, V2.4 | no print files | | |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; optional: `irrf_stopfen.stl` |
| V2.6, V3 Pro | no print files | | |

The file names are German: `boden` is the base, `deckel` is the lid, `stoessel` is the button extension, `stopfen` is the plug, and `led_huelse` is the spacer sleeve for an infrared LED.

- **Button extension:** a pin that passes through a hole in the lid. It is used to press the push button of the board when the lid is mounted.
- **Plug:** the plug closes the opening for pin header J4 in the wall when J4 is not used. This opening has the same dimensions in all lids.
- **V1.1:** only this combination is verified by a print on a board.
- **V1.2 and V1.3:** these revisions have the status design. The files are assigned to them because the recorded changes from V1.1 to V1.3 do not concern the position of a connector. This assignment was not checked with a board.
- **V2.0:** the lid is the lid for V1.1 with one additional hole. The hole is located above the infrared LED LED7, which stands upright on this revision. The LED is mounted on the spacer sleeve (length 21.5 mm), so that its tip ends 0.8 mm below the outer side of the lid. The base for V2.0 is the same file as for V1.1. This assignment follows from the source file: the lid for V2.0 uses the same wall openings as the lid for V1.1.
- **V2.1 to V2.4:** in these revisions the infrared LEDs, the 3.5 mm socket and the USB-C port were changed step by step. The antenna connectors were changed in V2.5. For this reason neither the files for V1.1 nor the files for V2.5 match these revisions. This folder contains no print files for them.
- **V2.5:** the openings match the connectors of this revision. The opening for the USB-C port is only as large as the metal shell of the socket. The hole for the 3.5 mm socket has a diameter of 5.6 mm. The two holes for the antenna connectors have a diameter of 7.0 mm. One half of each of these three holes is in the base and the other half is in the lid. Each of the four infrared LEDs, which lie flat on this revision, has its own hole with a diameter of 6.0 mm.
- **V2.6 and V3 Pro:** this folder contains no print files for these revisions.

Outer dimensions of the enclosure: 99.6 × 99.6 mm without the wall tabs and 123.6 mm in width with the wall tabs. The height is 40.6 mm. The inner height is 29 mm above the top side of the board.

## Print status

| File | Print status |
|---|---|
| `irrf_boden.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_deckel.stl` | Verified by one print in ASA on a board of revision V1.1. Result: it fits this board revision. |
| `irrf_stopfen.stl` | One test print in PLA. No result of the fitting has been recorded. |
| `irrf_stoessel.stl` | No print result has been recorded. |
| `irrf_deckel_v2.stl` | Not printed in its current state. One test print in PLA of an earlier state was checked on a board V1.1. Revision V2.0 has the status design. |
| `irrf_led_huelse.stl` | Not printed. |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Not printed. |

The parts for V1.1 fit a board of this revision. This does not mean that they are free of faults. The files for V2.0 and V2.5 contain the later improvements, but they are not proven by a print.

## Test prints and corrections for V1.1

1. **State of 2026-11-02, print in ASA, checked on a board V1.1.** The bar between the two antenna openings broke when the board was inserted. The release lever (PUSH) of the XLR connector DMX OUT could not be pressed. There were no openings for infrared LEDs that are soldered lying flat. The bottom side of the board was visible through the openings. Corrections: one common opening for the 3.5 mm socket and the two antenna connectors; a gap in the wall above the release lever; a window in the upper wall for the infrared LEDs and the infrared receiver; walls on the base below all openings; a plug for the opening of J4.
2. **Test print in PLA.** The bases of the antennas touched the enclosure. The lid still covered the release lever. Corrections: the openings for the antennas were enlarged by 2 mm of clearance on all sides; the gap above the release lever now also extends into the top of the lid.
3. **Test print of the lid in PLA.** The gap above the release lever was about 0.5 mm too shallow. The base lifted at one corner when the screws were tightened. Corrections: the gap was deepened; the screw posts of the lid now rest on the board, and the wall of the lid ends 0.2 mm above the base; the lower half of the opening for the 3.5 mm socket and the antenna connectors is now formed by a wall of the base; the wall of the base below the infrared LEDs now ends level with the top side of the board; support ribs were added in the lid.
4. **Test print of the lid in PLA, with the support ribs.** The screw posts broke when the screws were inserted. The filament of this print was of poor quality. The lid was placed loosely on the board. In this position it fitted, including the supports at the XLR connectors, the USB-C port and the 3.5 mm socket.
5. **Measurement on a board V1.1.** The axis of the antenna connectors is 6.5 mm above the board. The model had assumed 4.2 mm. The holes for the antennas were centred on the measured height.
6. **Print of the base and the lid in ASA.** These are the current files. They fit a board of revision V1.1.

## Properties of the lid

- **Support ribs:** ribs reach from the lid down to the two XLR connectors, the USB-C port and the 3.5 mm socket. Behind each XLR connector there is also a stop plate with a thickness of 4.2 mm. The supports take up the forces that occur when a plug is inserted. The screw terminal of the relay and the antenna connectors have no supports.
- **XLR connectors:** their dimensions were taken from the dimension drawings of the manufacturer, with an accuracy of about ±0.2 mm. The check on a board V1.1 confirmed them.
- **Release lever of DMX OUT:** the wall and the top of the lid are open above the lever over a width of 18 mm.
- **Infrared LEDs on V1.1 to V1.3:** the lid has a window in the upper wall for the infrared LEDs and the infrared receiver. It has no holes for infrared LEDs in its top. The lid is designed for infrared LEDs that are soldered lying flat and point outward over the upper edge of the board. They were mounted in this way for the check on the board V1.1.
- **Antenna connectors on V2.5:** these connectors have a threaded part with a length of 17 mm. The thread passes through the wall and is fastened on the outside with a toothed washer and a nut. This assembly has not been tested.

## Printing

- Material of the verified parts: ASA. Material of the test prints: PLA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The plug is printed with its outer face on the print bed. The STL file is already in this orientation.
- The button extension and the spacer sleeve are printed standing upright.
- The base, the lids and the plug are designed for printing without support structures.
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

## OpenSCAD source files

`irrf_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` in the same folder. This library contains the common elements: base, lid, openings, walls, plug and support ribs. The comments in both files are in English; the part names are German.

This file has no separate switch for the board revision. The variable `teil` at the top of the file selects the part, and the name of the part determines the board revision:

| Value of `teil` | Part | Board revision |
|---|---|---|
| `"boden"`, `"deckel"` | base, lid | V1.1 to V1.3 |
| `"deckel_v2"`, `"led_huelse"` | lid, spacer sleeve | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | base, lid | V2.5. The names come from an earlier state of the file. In the current state these parts fit only V2.5. |
| `"stoessel"`, `"stopfen"` | button extension, plug | all |

The default `"alles"` shows an overview of the parts and is not intended for printing.

Example for the command line:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
```

The lids are generated in the orientation for printing.

The source file contains one further part. This folder contains no print file for it:

- **Light guide** for the holes above the LEDs (`lichtleiter`). In the current model the stem of the light guide has a diameter of 2.7 mm. The hole above the LED PWR has a diameter of 2.6 mm, and the holes above the LEDs S1 and S2 have a diameter of 2.0 mm. No print result has been recorded for the light guide.

## Known limitations

- Only the base and the lid for V1.1 are verified by a print on a board in their current state.
- The assignment to V1.2 and V1.3 was not checked with a board.
- This folder contains no print files for V2.1 to V2.4, V2.6 and V3 Pro.
- The dimensions of the parts for V2.0 and V2.5 are taken from the board data and the datasheets. They were not measured on a board.
- One wall tab of the base is located directly below the antenna connectors.
- The screws cut their own thread in the screw posts of the lid. In one test print in PLA the screw posts broke (see "Test prints and corrections for V1.1").

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den IR-RF-Controller

Dieser Ordner enthält die Dateien für ein 3D-gedrucktes Gehäuse für den [IR-RF-Controller](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Der Boden und der Deckel für die Fassung V1.1 sind durch einen Druck in ASA an einer Platine dieser Fassung geprüft. Sie passen zu dieser Fassung der Platine. Diesem Stand gingen mehrere Probedrucke mit Korrekturen voraus. Sie stehen unten. Alle anderen Dateien in diesem Ordner sind in ihrem jetzigen Stand nicht durch einen Druck geprüft, und ihre Fassungen der Platine haben den Status Entwurf.

## Dateien je Fassung der Platine

| Fassung | Boden | Deckel | Weitere Teile |
|---|---|---|---|
| V1.1 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V1.2, V1.3 | `irrf_boden.stl` | `irrf_deckel.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.0 | `irrf_boden.stl` | `irrf_deckel_v2.stl` | `irrf_led_huelse.stl`, `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.1, V2.2, V2.3, V2.4 | keine Druckdateien | | |
| V2.5 | `irrf_boden_v25.stl` | `irrf_deckel_v25.stl` | `irrf_stoessel.stl`; wahlweise: `irrf_stopfen.stl` |
| V2.6, V3 Pro | keine Druckdateien | | |

In den Dateinamen bedeutet `stoessel` die Tasterverlängerung, `stopfen` den Blindstopfen und `led_huelse` die Abstandshülse für eine Infrarot-LED.

- **Tasterverlängerung:** ein Stift, der durch ein Loch im Deckel führt. Mit ihm wird der Taster der Platine bei montiertem Deckel gedrückt.
- **Blindstopfen:** Der Blindstopfen verschließt die Öffnung für die Stiftleiste J4 in der Wand, wenn J4 nicht benutzt wird. Diese Öffnung hat in allen Deckeln dieselben Maße.
- **V1.1:** Nur diese Kombination ist durch einen Druck an einer Platine geprüft.
- **V1.2 und V1.3:** Diese Fassungen haben den Status Entwurf. Die Dateien sind ihnen zugeordnet, weil die festgehaltenen Änderungen von V1.1 bis V1.3 die Lage keines Anschlusses betreffen. Diese Zuordnung wurde nicht an einer Platine geprüft.
- **V2.0:** Der Deckel ist der Deckel für V1.1 mit einem zusätzlichen Loch. Das Loch befindet sich über der Infrarot-LED LED7, die bei dieser Fassung aufrecht steht. Die LED wird auf die Abstandshülse (Länge 21,5 mm) gesetzt, sodass ihre Spitze 0,8 mm unter der Außenseite des Deckels endet. Der Boden für V2.0 ist dieselbe Datei wie für V1.1. Diese Zuordnung ergibt sich aus der Quelldatei: Der Deckel für V2.0 verwendet dieselben Wandöffnungen wie der Deckel für V1.1.
- **V2.1 bis V2.4:** In diesen Fassungen wurden die Infrarot-LEDs, die 3,5-mm-Buchse und die USB-C-Buchse schrittweise geändert. Die Antennenanschlüsse wurden in V2.5 geändert. Deshalb passen weder die Dateien für V1.1 noch die Dateien für V2.5 zu diesen Fassungen. Dieser Ordner enthält für sie keine Druckdateien.
- **V2.5:** Die Öffnungen entsprechen den Anschlüssen dieser Fassung. Die Öffnung für die USB-C-Buchse ist nur so groß wie das Metallgehäuse der Buchse. Das Loch für die 3,5-mm-Buchse hat einen Durchmesser von 5,6 mm. Die beiden Löcher für die Antennenanschlüsse haben einen Durchmesser von 7,0 mm. Jedes dieser drei Löcher liegt zur Hälfte im Boden und zur Hälfte im Deckel. Jede der vier Infrarot-LEDs, die bei dieser Fassung liegend eingebaut sind, hat ein eigenes Loch mit einem Durchmesser von 6,0 mm.
- **V2.6 und V3 Pro:** Dieser Ordner enthält für diese Fassungen keine Druckdateien.

Außenmaße des Gehäuses: 99,6 × 99,6 mm ohne die Wandlaschen und 123,6 mm Breite mit den Wandlaschen. Die Höhe beträgt 40,6 mm. Die Innenhöhe beträgt 29 mm über der Oberseite der Platine.

## Druckstand

| Datei | Druckstand |
|---|---|
| `irrf_boden.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_deckel.stl` | Durch einen Druck in ASA an einer Platine der Fassung V1.1 geprüft. Ergebnis: passt zu dieser Fassung der Platine. |
| `irrf_stopfen.stl` | Ein Probedruck in PLA. Ein Ergebnis zur Passung ist nicht festgehalten. |
| `irrf_stoessel.stl` | Ein Druckergebnis ist nicht festgehalten. |
| `irrf_deckel_v2.stl` | Im jetzigen Stand nicht gedruckt. Ein Probedruck eines früheren Stands in PLA wurde an einer Platine V1.1 geprüft. Die Fassung V2.0 hat den Status Entwurf. |
| `irrf_led_huelse.stl` | Nicht gedruckt. |
| `irrf_boden_v25.stl`, `irrf_deckel_v25.stl` | Nicht gedruckt. |

Die Teile für V1.1 passen zu einer Platine dieser Fassung. Das bedeutet nicht, dass sie fehlerfrei sind. Die Dateien für V2.0 und V2.5 enthalten die späteren Verbesserungen, sind aber nicht durch einen Druck belegt.

## Probedrucke und Korrekturen für V1.1

1. **Stand vom 02.11.2026, Druck in ASA, an einer Platine V1.1 geprüft.** Der Steg zwischen den beiden Antennenöffnungen brach beim Einsetzen der Platine ab. Der Entriegelungshebel (PUSH) des XLR-Anschlusses DMX OUT ließ sich nicht drücken. Es gab keine Öffnungen für Infrarot-LEDs, die liegend eingelötet sind. Die Unterseite der Platine war durch die Öffnungen sichtbar. Korrekturen: eine gemeinsame Öffnung für die 3,5-mm-Buchse und die beiden Antennenanschlüsse; eine Lücke in der Wand über dem Entriegelungshebel; ein Fenster in der oberen Wand für die Infrarot-LEDs und den Infrarot-Empfänger; Mauern auf dem Boden unter allen Öffnungen; ein Blindstopfen für die Öffnung von J4.
2. **Probedruck in PLA.** Die Füße der Antennen lagen am Gehäuse an. Der Deckel verdeckte den Entriegelungshebel weiterhin. Korrekturen: Die Öffnungen für die Antennen wurden ringsum um 2 mm vergrößert; die Lücke über dem Entriegelungshebel reicht jetzt auch in die Deckelfläche hinein.
3. **Probedruck des Deckels in PLA.** Die Lücke über dem Entriegelungshebel war etwa 0,5 mm zu flach. Der Boden hob sich beim Anziehen der Schrauben an einer Ecke ab. Korrekturen: Die Lücke wurde vertieft; die Schraubdome des Deckels liegen jetzt auf der Platine auf, und die Wand des Deckels endet 0,2 mm über dem Boden; die untere Hälfte der Öffnung für die 3,5-mm-Buchse und die Antennenanschlüsse wird jetzt von einer Mauer des Bodens gebildet; die Mauer des Bodens unter den Infrarot-LEDs endet jetzt auf Höhe der Oberseite der Platine; im Deckel wurden Stützrippen ergänzt.
4. **Probedruck des Deckels in PLA, mit den Stützrippen.** Die Schraubdome brachen beim Eindrehen der Schrauben. Das Filament dieses Drucks war von schlechter Qualität. Der Deckel wurde lose auf die Platine gesetzt. In dieser Lage passte er, einschließlich der Stützen an den XLR-Anschlüssen, an der USB-C-Buchse und an der 3,5-mm-Buchse.
5. **Messung an einer Platine V1.1.** Die Achse der Antennenanschlüsse liegt 6,5 mm über der Platine. Im Modell waren 4,2 mm angenommen. Die Löcher für die Antennen wurden auf die gemessene Höhe gesetzt.
6. **Druck von Boden und Deckel in ASA.** Das sind die jetzigen Dateien. Sie passen zu einer Platine der Fassung V1.1.

## Eigenschaften des Deckels

- **Stützrippen:** Rippen reichen vom Deckel bis auf die beiden XLR-Anschlüsse, die USB-C-Buchse und die 3,5-mm-Buchse. Hinter jedem XLR-Anschluss befindet sich zusätzlich eine 4,2 mm dicke Anschlagplatte. Die Stützen nehmen die Kräfte auf, die beim Einstecken eines Steckers entstehen. Die Schraubklemme des Relais und die Antennenanschlüsse haben keine Stützen.
- **XLR-Anschlüsse:** Ihre Maße stammen aus den Maßzeichnungen des Herstellers, mit einer Genauigkeit von etwa ±0,2 mm. Die Prüfung an einer Platine V1.1 hat sie bestätigt.
- **Entriegelungshebel von DMX OUT:** Die Wand und die Deckelfläche sind über dem Hebel auf einer Breite von 18 mm offen.
- **Infrarot-LEDs bei V1.1 bis V1.3:** Der Deckel hat in der oberen Wand ein Fenster für die Infrarot-LEDs und den Infrarot-Empfänger. In der Deckelfläche hat er keine Löcher für Infrarot-LEDs. Der Deckel ist für Infrarot-LEDs ausgelegt, die liegend eingelötet sind und über die obere Platinenkante nach außen zeigen. So waren sie bei der Prüfung an der Platine V1.1 eingebaut.
- **Antennenanschlüsse bei V2.5:** Diese Anschlüsse haben einen Gewindeteil mit 17 mm Länge. Das Gewinde führt durch die Wand und wird außen mit einer Zahnscheibe und einer Mutter befestigt. Dieser Zusammenbau ist nicht erprobt.

## Drucken

- Material der geprüften Teile: ASA. Material der Probedrucke: PLA.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Blindstopfen wird mit seiner Außenfläche auf dem Druckbett gedruckt. Die STL-Datei liegt bereits in dieser Lage.
- Die Tasterverlängerung und die Abstandshülse werden stehend gedruckt.
- Der Boden, die Deckel und der Blindstopfen sind für den Druck ohne Stützstrukturen ausgelegt.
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

## OpenSCAD-Quelldateien

`irrf_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` im selben Ordner. Diese Bibliothek enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Blindstopfen und Stützrippen. Die Kommentare in beiden Dateien sind englisch, die Namen der Teile deutsch.

Diese Datei hat keinen eigenen Schalter für die Fassung der Platine. Die Variable `teil` am Anfang der Datei wählt das Teil, und der Name des Teils bestimmt die Fassung:

| Wert von `teil` | Teil | Fassung |
|---|---|---|
| `"boden"`, `"deckel"` | Boden, Deckel | V1.1 bis V1.3 |
| `"deckel_v2"`, `"led_huelse"` | Deckel, Abstandshülse | V2.0 |
| `"boden_v21"`, `"deckel_v21"` | Boden, Deckel | V2.5. Die Namen stammen aus einem früheren Stand der Datei. Im jetzigen Stand passen diese Teile nur zu V2.5. |
| `"stoessel"`, `"stopfen"` | Tasterverlängerung, Blindstopfen | alle |

Die Vorgabe `"alles"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Beispiel für die Kommandozeile:

```
openscad -o irrf_deckel.stl -D "teil=\"deckel\"" irrf_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt.

Die Quelldatei enthält ein weiteres Teil. Für dieses Teil enthält dieser Ordner keine Druckdatei:

- **Lichtleiter** für die Löcher über den LEDs (`lichtleiter`). Im jetzigen Modell hat der Schaft des Lichtleiters einen Durchmesser von 2,7 mm. Das Loch über der LED PWR hat einen Durchmesser von 2,6 mm, und die Löcher über den LEDs S1 und S2 haben einen Durchmesser von 2,0 mm. Für den Lichtleiter ist kein Druckergebnis festgehalten.

## Bekannte Grenzen

- Nur der Boden und der Deckel für V1.1 sind in ihrem jetzigen Stand durch einen Druck an einer Platine geprüft.
- Die Zuordnung zu V1.2 und V1.3 wurde nicht an einer Platine geprüft.
- Dieser Ordner enthält keine Druckdateien für V2.1 bis V2.4, V2.6 und V3 Pro.
- Die Maße der Teile für V2.0 und V2.5 stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Eine Wandlasche des Bodens befindet sich direkt unter den Antennenanschlüssen.
- Die Schrauben schneiden ihr Gewinde selbst in die Schraubdome des Deckels. Bei einem Probedruck in PLA brachen die Schraubdome (siehe „Probedrucke und Korrekturen für V1.1“).

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
