# Enclosure for the LED-Controller Max V2.7.7

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Copy of the enclosure folder of [V2.7.2](../../V2.7.2/enclosure/README.md).** Outline, mounting holes and connectors of V2.7.7 are the same as in V2.7.2. The parts added since then are at most 2.7 mm high; the diodes D45 and D46 inside the shaft of J11 are about 0.5 mm high. The enclosure therefore applies unchanged; the text below describes V2.7.2.

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Max V2.7.2](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

<p>
  <img src="LED-Controller-Max_V2.7.7_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Max V2.7.7, lid semi-transparent" width="49%">
  <img src="LED-Controller-Max_V2.7.7_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Max V2.7.7, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `max_base.stl` | 1 | Base. The board lies on its four spacers and on three support posts with locating pins. |
| `max_lid_flat.stl` | 1 (alternative to the other lid) | Flat lid. The inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots. |
| `max_lid_fan.stl` | 1 (alternative to the other lid) | Lid for a fan. 10 mm higher than the flat lid, with a frame for a fan of 40 × 40 × 10 mm on its inner side. The fan is fastened with four screws through the lid and blows air into the enclosure. |

## Properties of this board revision

The outline, the mounting holes and the positions of all connectors, switches and push buttons are the same as on the Max V2.7.0. The fuse holders F7 to F10 lie 1.143 mm further left; they are not near an opening, and the clearance to the lid is unchanged. The base is the same as for V2.7.0. The lids have one change: capacitor C93 lies under the lower wall of the shaft over jumper JP3 on V2.7.1, and the wall has a recess there. **The lids of this folder also fit V2.7.0; the lids for V2.7.0 do not fit V2.7.1.**

On V2.7.2 the outline, the mounting holes and the connectors stay the same; some small parts move by up to 0.7 mm and the terminal blocks J16 to J19 by 0.05 mm. The base is unchanged. The lids have three changes, each of which also covers the position on V2.7.1: the recesses for D17 and C32 in the wall of the shaft over J11 are slightly larger, and the screwdriver slots over J16 to J19 follow the new pin row. **The lids of this folder therefore fit V2.7.2, V2.7.1 and V2.7.0.**

- **Board:** 100 × 100 mm. Four mounting holes carry the screws of the enclosure. Three further holes of the board receive the locating pins of the base (pin diameter 3.0 mm, 1.4 mm above the board); there is no screw in these holes.
- **Left wall:** one common opening for the DC socket J2, the screw terminal J21 and the XT60 connector J1. The front faces of J1 and J2 lie behind the outer side of the wall; the plugs remain outside the enclosure. The wires of J21 enter horizontally through the wall.
- **Lower wall:** opening for the output terminals J12 to J15.
- **Right wall:** one opening for the output terminals J16 to J19 and one opening for the RJ45 socket J22. Below the latch of the RJ45 socket the wall of the base is 4 mm lower, so that a finger can press the latch.
- **Upper wall:** opening for the USB-C socket J20 and the infrared receiver U16 (one common opening) and one opening for the slide switch SW1 and the push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET). The front face of the USB-C socket lies 0.08 mm behind the outer side of the wall. Around the opening the outer side of the wall has a recess of 13.15 × 7.3 mm and 0.5 mm depth, as on the Lite V2.8.0; the overmould of a USB-C plug (up to 12.35 × 6.5 mm according to the USB-C specification) fits into it. The window for the infrared receiver is 10.8 mm high, so that the receiver fits standing upright (10.34 mm) and bent towards the wall.
- **Holes for a screwdriver:** 24 slots above the screws of the output terminals and two holes above the screws of J21. According to the body models the screws of the output terminals lie 0.6 mm behind the pin row; the slots reach from the pin row to the screw axis. The screws of J21 lie 1.2 mm in front of the pin row.
- **Shaft over jumper JP3:** JP3 selects the operating mode of the fan. The lid has an opening above JP3 with a shaft down to 1.2 mm above the board, so that the jumper can be reached with pliers and cannot fall into the enclosure. The body of the RJ45 socket is one wall of the shaft. Above capacitor C93 (1.8 mm high) the lower wall of the shaft ends 2.1 mm above the board.
- **Shaft over pin header J11:** the cable of a sensor leaves the enclosure through a shaft in the lid above J11 (inner opening 6.0 × 17.4 mm). The shaft ends 1.2 mm above the board.
- **Fan:** the fan header J10 supplies 12 V. The lid for a fan is intended for a fan of 40 × 40 × 10 mm with 12 V. Its frame has a notch for the fan cable towards J10. The flat lid leaves room for the plug on J10 with its cable bend (17 mm above the board).
- **ESP32-S3 module:** the module is soldered to the board at the upper left; its antenna end lies at the left edge of the board. There is no wall tab and no screw near the antenna; the upper wall has only ventilation slots beside the module.
- **Sound opening:** the lid has a group of seven small holes above the microphone module on J8 and J9 (centre x = 34.925 mm, y = 33.147 mm).
- **Walls of the base:** the base has walls below all openings of the lid. They end 0.3 mm below the top side of the board and cover the bottom side of the board and the solder joints.
- **Support ribs:** two ribs reach from the lid down to the XT60 connector, two to the DC socket, one to the USB-C socket and two to the shield springs of the RJ45 socket. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and the RJ45 socket and 0.15 mm above the DC socket and the USB-C socket.
- **Fuses:** the tallest parts are the screw terminal J21 (21.57 mm with the screw heads) and the fuse holders with a Mini blade fuse (at most 21.0 mm). Up to the flat lid at least 3.4 mm remain. The fuses are reachable when the lid is removed.

Outer dimensions of the enclosure: 105.6 × 105.6 mm without the wall tabs; with the wall tabs 129.6 mm in width and 119.8 mm in height. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

<a name="views" id="views"></a>

<details>
<summary><b>Views</b></summary>

![Enclosure with the flat lid](images/max_closed.png)

![Enclosure with the lid for a fan](images/max_fan_lid.png)

![Base with the board, without the lid](images/max_open.png)

The views are rendered from the print files and the body model of the board.

</details>

## Print status

| File | Print status |
|---|---|
| `max_base.stl` | Design |
| `max_lid_flat.stl` | Design |
| `max_lid_fan.stl` | Design |

No file in this folder is verified by a print.

## Printing

- The enclosure is designed for ASA.
- The base is printed flat on the print bed.
- The lid is printed with its outer top face on the print bed. The STL files of the lids are already in this orientation.
- The base and the lids are designed for printing without support structures.
- The parts are designed for a layer height of 0.2 mm. The gap between the wall of the lid and the base is 0.2 mm high. Two auxiliary layers of 0.2 mm above each recess for a screw head allow printing without support structures.

## Assembly

1. If a microphone module is used, it is plugged onto the socket strips J8 and J9.
2. The board is placed on the base. The three locating pins of the base go through the three holes of the board without a screw.
3. If a cable is connected to J11, it is led out through the shaft in the lid when the lid is placed.
4. The lid is placed over the board from above.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals J12 to J15 pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch SW1 and the push buttons SW2 and SW3 are reached through the opening in the upper wall.
- The USB-C socket J20 is accessible from outside; the infrared receiver is located in the same opening.
- The RJ45 socket J22 is in the right wall.
- Jumper JP3 is reached with pliers through the shaft in the lid.
- The lid has holes for a screwdriver above the screws of all output terminals and of J21.
- The lid has holes above the eleven LEDs and a group of small holes above the microphone.
- The fuses are reachable when the lid is removed.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`max_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad` and `max_bauteile.scad` in the same folder. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls, shafts and support ribs. `max_bauteile.scad` contains a simplified body model of all components of the V2.7.2 board, with all parts at their V2.7.2 positions, including the new resistor R136 and the pin ends of the fuse holders. It is used only for the previews and the collision checks. The comments, the names of the modules and variables and the values of the variables are in English.

The variable `part` at the top of `max_gehaeuse.scad` selects the part: `"base"` (base), `"lid_flat"` (flat lid), `"lid_fan"` (lid for a fan). The default `"all"` shows an overview of the parts and is not intended for printing.

Commands for the command line, one for each print file:

```
openscad -o max_base.stl -D "part=\"base\"" max_gehaeuse.scad
openscad -o max_lid_flat.stl -D "part=\"lid_flat\"" max_gehaeuse.scad
openscad -o max_lid_fan.stl -D "part=\"lid_fan\"" max_gehaeuse.scad
```

The lids are generated in the orientation for printing. The source file also contains light guides for the holes above the LEDs (`"light_pipe_flat"`, `"light_pipe_fan"`, and for LED4 next to the microphone module the inclined light guides `"light_pipe_led4_flat"` and `"light_pipe_led4_fan"`) and the collision checks (`"check_..."`). This folder contains no print files for the light guides.

</details>

## Known limitations

- No file in this folder is verified by a print.
- The heights of the components are taken from the datasheets. They were not measured on this board. The room above the fan header J10 (17 mm) and above the microphone module (14 mm) is taken from measurements on a built LED-Controller Lite Dev with the same parts.
- The height of a Mini blade fuse in its holder is taken from the common length of these fuses (16.3 mm). It was not measured.
- No test results have been recorded for the lid for a fan with a fan installed.
- The positions of the parts are taken from the board file of V2.7.2. They are checked against the final manufacturing data of V2.7.2 (pick-and-place file, bill of materials and Gerber files): with the flat lid and with the lid for a fan no part touches the enclosure (calculated).

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Max V2.7.7

**Kopie des Gehäuse-Ordners der [V2.7.2](../../V2.7.2/enclosure/README.md#deutsch).** Umriss, Befestigungslöcher und Anschlüsse der V2.7.7 sind dieselben wie bei der V2.7.2. Die seither neuen Bauteile sind höchstens 2,7 mm hoch; die Dioden D45 und D46 im Schacht von J11 sind etwa 0,5 mm hoch. Das Gehäuse gilt deshalb unverändert; der folgende Text beschreibt die V2.7.2.

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [LED-Controller Max V2.7.2](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

<p>
  <img src="LED-Controller-Max_V2.7.7_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Max V2.7.7, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Max_V2.7.7_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Max V2.7.7, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `max_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern und auf drei Stützen mit Passstiften. |
| `max_lid_flat.stl` | 1 (alternativ zum anderen Deckel) | Flacher Deckel. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze. |
| `max_lid_fan.stl` | 1 (alternativ zum anderen Deckel) | Deckel für einen Lüfter. 10 mm höher als der flache Deckel, mit einem Rahmen für einen Lüfter von 40 × 40 × 10 mm auf der Innenseite. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt und bläst Luft in das Gehäuse. |

## Eigenschaften dieser Fassung der Platine

Der Umriss, die Befestigungslöcher und die Lage aller Anschlüsse, Schalter und Taster sind dieselben wie auf der Max V2.7.0. Die Sicherungshalter F7 bis F10 liegen 1,143 mm weiter links; sie liegen an keiner Öffnung, und der Abstand zum Deckel ist unverändert. Der Boden ist derselbe wie für V2.7.0. Die Deckel haben eine Änderung: Der Kondensator C93 liegt auf der V2.7.1 unter der unteren Wand des Schachts über dem Jumper JP3, und die Wand hat dort eine Aussparung. **Die Deckel dieses Ordners passen auch auf V2.7.0; die Deckel für V2.7.0 passen nicht auf V2.7.1.**

Auf der V2.7.2 bleiben Umriss, Befestigungslöcher und Anschlüsse gleich; einige kleine Bauteile rücken um bis zu 0,7 mm, die Klemmen J16 bis J19 um 0,05 mm. Der Boden ist unverändert. Die Deckel haben drei Änderungen, die jeweils auch die Lage auf der V2.7.1 abdecken: Die Aussparungen für D17 und C32 in der Wand des Schachts über J11 sind etwas größer, und die Schraubendreher-Schlitze über J16 bis J19 folgen der neuen Pinreihe. **Die Deckel dieses Ordners passen deshalb auf V2.7.2, V2.7.1 und V2.7.0.**

- **Platine:** 100 × 100 mm. Vier Befestigungslöcher tragen die Schrauben des Gehäuses. Drei weitere Löcher der Platine nehmen die Passstifte des Bodens auf (Durchmesser 3,0 mm, 1,4 mm über der Platine); in diesen Löchern sitzt keine Schraube.
- **Linke Wand:** eine gemeinsame Öffnung für die DC-Buchse J2, die Schraubklemme J21 und den XT60-Anschluss J1. Die Vorderseiten von J1 und J2 liegen hinter der Außenseite der Wand; die Stecker bleiben außerhalb des Gehäuses. Die Leitungen von J21 treten waagerecht durch die Wand ein.
- **Untere Wand:** Öffnung für die Ausgangsklemmen J12 bis J15.
- **Rechte Wand:** eine Öffnung für die Ausgangsklemmen J16 bis J19 und eine Öffnung für die RJ45-Buchse J22. Unter der Rastnase der RJ45-Buchse ist die Mauer des Bodens 4 mm niedriger, damit ein Finger die Rastnase drücken kann.
- **Obere Wand:** Öffnung für die USB-C-Buchse J20 und den Infrarot-Empfänger U16 (eine gemeinsame Öffnung) und eine Öffnung für den Schiebeschalter SW1 und die Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET). Die Vorderseite der USB-C-Buchse liegt 0,08 mm hinter der Außenseite der Wand. Um die Öffnung hat die Außenseite der Wand eine Mulde von 13,15 × 7,3 mm und 0,5 mm Tiefe, wie bei der Lite V2.8.0; die Umspritzung eines USB-C-Steckers (nach der USB-C-Spezifikation bis 12,35 × 6,5 mm) passt hinein. Das Fenster für den Infrarot-Empfänger ist 10,8 mm hoch, damit der Empfänger stehend (10,34 mm) und zur Wand geneigt passt.
- **Löcher für einen Schraubendreher:** 24 Langlöcher über den Schrauben der Ausgangsklemmen und zwei Löcher über den Schrauben von J21. Nach den Körpermodellen liegen die Schrauben der Ausgangsklemmen 0,6 mm hinter der Pinreihe; die Langlöcher reichen von der Pinreihe bis zur Schraubenachse. Die Schrauben von J21 liegen 1,2 mm vor der Pinreihe.
- **Schacht über dem Jumper JP3:** JP3 wählt die Betriebsart des Lüfters. Der Deckel hat über JP3 eine Öffnung mit einem Schacht bis 1,2 mm über der Platine, damit der Jumper mit einer Zange erreichbar ist und nicht in das Gehäuse fallen kann. Der Körper der RJ45-Buchse bildet eine Wand des Schachts. Über dem Kondensator C93 (1,8 mm hoch) endet die untere Wand des Schachts 2,1 mm über der Platine.
- **Schacht über der Stiftleiste J11:** Das Kabel eines Sensors verlässt das Gehäuse durch einen Schacht im Deckel über J11 (Innenöffnung 6,0 × 17,4 mm). Der Schacht endet 1,2 mm über der Platine.
- **Lüfter:** Der Lüfteranschluss J10 liefert 12 V. Der Deckel für einen Lüfter ist für einen Lüfter von 40 × 40 × 10 mm mit 12 V gedacht. Sein Rahmen hat eine Kerbe für das Lüfterkabel zu J10. Der flache Deckel lässt Platz für den Stecker auf J10 mit seinem Kabelbogen (17 mm über der Platine).
- **ESP32-S3-Modul:** Das Modul ist oben links auf die Platine gelötet; sein Antennenende liegt am linken Rand der Platine. In der Nähe der Antenne liegt keine Wandlasche und keine Schraube; die obere Wand hat neben dem Modul nur Lüftungsschlitze.
- **Schallöffnung:** Der Deckel hat über dem Mikrofonmodul auf J8 und J9 eine Gruppe von sieben kleinen Löchern (Mitte x = 34,925 mm, y = 33,147 mm).
- **Mauern des Bodens:** Der Boden hat Mauern unter allen Öffnungen des Deckels. Sie enden 0,3 mm unter der Oberseite der Platine und verdecken die Unterseite der Platine und die Lötstellen.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei bis auf die DC-Buchse, eine bis auf die USB-C-Buchse und zwei bis auf die Schirmfedern der RJ45-Buchse. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und der RJ45-Buchse und 0,15 mm über der DC-Buchse und der USB-C-Buchse.
- **Sicherungen:** Die höchsten Bauteile sind die Schraubklemme J21 (21,57 mm mit den Schraubenköpfen) und die Sicherungshalter mit einer Mini-Flachsicherung (höchstens 21,0 mm). Bis zum flachen Deckel bleiben mindestens 3,4 mm. Die Sicherungen sind bei abgenommenem Deckel erreichbar.

Außenmaße des Gehäuses: 105,6 × 105,6 mm ohne die Wandlaschen; mit den Wandlaschen 129,6 mm breit und 119,8 mm hoch. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

<a name="ansichten" id="ansichten"></a>

<details>
<summary><b>Ansichten</b></summary>

![Gehäuse mit dem flachen Deckel](images/max_closed.png)

![Gehäuse mit dem Deckel für einen Lüfter](images/max_fan_lid.png)

![Boden mit der Platine, ohne Deckel](images/max_open.png)

Die Ansichten sind aus den Druckdateien und dem Körpermodell der Platine erzeugt.

</details>

## Druckstand

| Datei | Druckstand |
|---|---|
| `max_base.stl` | Entwurf |
| `max_lid_flat.stl` | Entwurf |
| `max_lid_fan.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Drucken

- Das Gehäuse ist für ASA ausgelegt.
- Der Boden wird flach auf dem Druckbett gedruckt.
- Der Deckel wird mit seiner äußeren Deckelfläche auf dem Druckbett gedruckt. Die STL-Dateien der Deckel liegen bereits in dieser Lage.
- Der Boden und die Deckel sind für den Druck ohne Stützstrukturen ausgelegt.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt. Der Spalt zwischen der Wand des Deckels und dem Boden ist 0,2 mm hoch. Zwei Hilfsschichten von je 0,2 mm über jeder Senkung für einen Schraubenkopf ermöglichen den Druck ohne Stützstrukturen.

## Zusammenbau

1. Wenn ein Mikrofonmodul verwendet wird, wird es auf die Buchsenleisten J8 und J9 gesteckt.
2. Die Platine wird auf den Boden gelegt. Die drei Passstifte des Bodens greifen in die drei Löcher der Platine ohne Schraube.
3. Wenn ein Kabel an J11 angeschlossen ist, wird es beim Aufsetzen des Deckels durch den Schacht im Deckel geführt.
4. Der Deckel wird von oben über die Platine gesetzt.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen J12 bis J15 nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter SW1 und die Taster SW2 und SW3 werden durch die Öffnung in der oberen Wand erreicht.
- Die USB-C-Buchse J20 ist von außen erreichbar; der Infrarot-Empfänger liegt in derselben Öffnung.
- Die RJ45-Buchse J22 liegt in der rechten Wand.
- Der Jumper JP3 wird mit einer Zange durch den Schacht im Deckel erreicht.
- Der Deckel hat Löcher für einen Schraubendreher über den Schrauben aller Ausgangsklemmen und von J21.
- Der Deckel hat Löcher über den elf LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Die Sicherungen sind bei abgenommenem Deckel erreichbar.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`max_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad` und `max_bauteile.scad` im selben Ordner. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Schächte und Stützrippen. `max_bauteile.scad` enthält ein vereinfachtes Körpermodell aller Bauteile der Platine V2.7.2, alle Bauteile an ihrer Lage auf der V2.7.2, mit dem neuen Widerstand R136 und den Pinenden der Sicherungshalter. Es dient nur den Vorschaubildern und den Kollisionsprüfungen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch.

Die Variable `part` am Anfang von `max_gehaeuse.scad` legt das Teil fest: `"base"`, `"lid_flat"`, `"lid_fan"`. Die Vorgabe `"all"` zeigt eine Übersicht der Teile und ist nicht für den Druck gedacht.

Befehle für die Kommandozeile, einer für jede Druckdatei:

```
openscad -o max_base.stl -D "part=\"base\"" max_gehaeuse.scad
openscad -o max_lid_flat.stl -D "part=\"lid_flat\"" max_gehaeuse.scad
openscad -o max_lid_fan.stl -D "part=\"lid_fan\"" max_gehaeuse.scad
```

Die Deckel werden in der Lage für den Druck erzeugt. Die Quelldatei enthält außerdem Lichtleiter für die Löcher über den LEDs (`"light_pipe_flat"`, `"light_pipe_fan"` und für LED4 neben dem Mikrofonmodul die geneigten Lichtleiter `"light_pipe_led4_flat"` und `"light_pipe_led4_fan"`) und die Kollisionsprüfungen (`"check_..."`). Für die Lichtleiter enthält dieser Ordner keine Druckdateien.

</details>

## Bekannte Grenzen

- Keine Datei in diesem Ordner ist durch einen Druck geprüft.
- Die Höhen der Bauteile stammen aus den Datenblättern. Sie wurden nicht an dieser Platine gemessen. Der Platz über dem Lüfteranschluss J10 (17 mm) und über dem Mikrofonmodul (14 mm) ist aus Messungen an einer gebauten LED-Controller Lite Dev mit denselben Bauteilen abgeleitet.
- Die Höhe einer Mini-Flachsicherung in ihrem Halter ist aus der üblichen Länge dieser Sicherungen (16,3 mm) abgeleitet. Sie wurde nicht gemessen.
- Für den Deckel für einen Lüfter mit eingebautem Lüfter sind keine Testergebnisse festgehalten.
- Die Lage der Bauteile stammt aus der Platinendatei der V2.7.2. Sie ist gegen die endgültigen Fertigungsdaten der V2.7.2 (Bestückungsdatei, Stückliste und Gerber-Dateien) geprüft: Mit dem flachen Deckel und mit dem Deckel für einen Lüfter berührt kein Bauteil das Gehäuse (gerechnet).

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
