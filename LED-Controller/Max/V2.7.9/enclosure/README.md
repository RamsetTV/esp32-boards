# Enclosure for the LED-Controller Max V2.7.9

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**The openings of this enclosure enclose the connectors.** It is based on the enclosure of [V2.7.2](../../V2.7.2/enclosure/README.md).

**The files of this folder fit only the board revisions V2.7.8 and V2.7.9.** The enclosure is the one of V2.7.8, unchanged: outline, mounting holes, connectors and parts of the board are the same. The pictures and the collision check were made with the board V2.7.8. On these revisions the LAN socket J22 is 2.80 mm further out than on V2.7.0 to V2.7.7, and its front ends flush with the outer side of the wall. The base and the lids in the folders of V2.7.0 to V2.7.7 do not fit V2.7.8 or V2.7.9, and the base and the lids of this folder do not fit the older revisions.

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [LED-Controller Max V2.7.9](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. Four screws hold the three parts together. The base has four tabs for mounting on a wall.

**Prototype, work in progress.** All files in this folder have the status design. No file in this folder is verified by a print. Their dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

<p>
  <img src="LED-Controller-Max_V2.7.9_enclosure_assembled.png" alt="Board in the enclosure of the LED-Controller Max V2.7.9, lid semi-transparent" width="49%">
  <img src="LED-Controller-Max_V2.7.9_enclosure_assembled_closed.png" alt="Closed enclosure of the LED-Controller Max V2.7.9, seen from the side with the connectors" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side with the connectors (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `max_base.stl` | 1 | Base. The board lies on its four spacers and on three support posts with locating pins. |
| `max_lid_flat.stl` | 1 (alternative to the other lid) | Flat lid. The inner height is 25 mm above the top side of the board. The lid and the walls have ventilation slots. |
| `max_lid_fan.stl` | 1 (alternative to the other lid) | Lid for a fan. 10 mm higher than the flat lid, with a frame for a fan of 40 × 40 × 10 mm on its inner side. The fan is fastened with four screws through the lid and blows air into the enclosure. |

## Properties of this board revision

Compared with the enclosure of V2.7.2 the walls around the connectors, the switches, the push buttons and the infrared receiver are new. Where a connector reaches over the edge of the board, the lower half of its opening is in the base and the upper half is in the lid. The nominal clearance around these connectors is 0.2 mm. The lid is removed straight upwards; the wires and plugs of all walls can stay connected. Only a sensor cable at J11, which runs through the lid, and the cable of a fan at J10 have to be unplugged. Outline, height, mounting tabs, screws, ventilation slots in the lid and the shaft over J11 are unchanged.

The parts added since V2.7.2 are at most 2.7 mm high; the diodes D45 and D46 inside the shaft of J11 are about 0.5 mm high. The shaft walls end higher next to small soldered parts; the nominal distance to these parts is at least 0.4 mm.

- **Board:** 100 × 100 mm. Four mounting holes carry the screws of the enclosure. Three further holes of the board receive the locating pins of the base (pin diameter 3.0 mm, 1.4 mm above the board); there is no screw in these holes.
- **Left wall:** one frame each for the DC socket J2, the screw terminal J21 and the XT60 connector J1. The base wall rises to 4.2 mm above the board, the middle of the XT60 connector. The front faces of J1 and J2 lie up to 0.14 mm behind the outer side of the wall; the plugs remain outside the enclosure. The opening for J21 is smaller than its body, so the body closes it. The wires of J21 enter horizontally.
- **Lower wall:** output terminals J12 to J15. Below the terminals the base has a sill that ends 0.6 mm above the top side of the board, below the wire openings of the terminals. Above it the lid has one opening per terminal, open downwards and 0.3 mm smaller than the terminal at the sides and at the top. The front faces of the terminals lie about 4 mm behind the outer side of the wall.
- **Right wall:** output terminals J16 to J19 with the same sill and the same openings, and the RJ45 socket J22. The front face of the socket is flush with the outer side of the wall. The latch of the plug lies in front of the wall, where a finger can press it. The lower edge of the opening is in the base, the rest is in the lid and open downwards, so the lid is also removed with the LAN plug connected. Behind the outer edge the opening is wider, to leave room for the shield springs of the socket.
- **Upper wall:** USB-C socket J20 (lower half of the oval in the base, upper half in the lid), a round window for the infrared receiver U16, round holes for the push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET) and a slot for the lever of the slide switch SW1. The front face of the USB-C socket lies 0.08 mm behind the outer side of the wall, so the plug goes in completely. The window for the infrared receiver is 4.7 mm wide, smaller than the lens, and is widened outwards. The receiver must stand upright with its leads fully inserted (axis of the lens 5.55 mm above the board, datasheet value).
- **Holes for a screwdriver:** 24 slots above the screws of the output terminals and two holes above the screws of J21. According to the body models the screws of the output terminals lie 0.6 mm behind the pin row; the slots reach from the pin row to the screw axis. The screws of J21 lie 1.2 mm in front of the pin row.
- **Shaft over jumper JP3:** JP3 selects the operating mode of the fan. The lid has an opening above JP3 with a shaft down to 1.4 mm above the board, so that the jumper can be reached with pliers and cannot fall into the enclosure. The shaft has four walls of its own. Above capacitor C93 (1.8 mm high) the lower wall of the shaft ends 2.35 mm above the board.
- **Shaft over pin header J11:** the cable of a sensor leaves the enclosure through a shaft in the lid above J11 (inner opening 6.0 × 17.4 mm). The shaft ends 1.4 mm above the board.
- **Fan:** the fan header J10 supplies 12 V. The lid for a fan is intended for a fan of 40 × 40 × 10 mm with 12 V. Its frame has a notch for the fan cable towards J10. The flat lid leaves room for the plug on J10 with its cable bend (17 mm above the board).
- **ESP32-S3 module:** the module is soldered to the board at the upper left; its antenna end lies at the left edge of the board. There is no wall tab and no screw near the antenna; the upper wall has only ventilation slots beside the module.
- **Sound opening:** the lid has a group of seven small holes above the microphone module on J8 and J9 (centre x = 34.925 mm, y = 33.147 mm).
- **Walls of the base:** the walls of the base below the connectors reach up to the joint with the lid. They cover the edge and the bottom side of the board and the solder joints. The board is placed into the base straight from above.
- **Support ribs:** two ribs reach from the lid down to the XT60 connector, two to the DC socket, one to the USB-C socket and two to the shield springs of the RJ45 socket. At nominal dimensions the clearance is 0.2 mm above the XT60 connector and the RJ45 socket and 0.15 mm above the DC socket and the USB-C socket.
- **Fuses:** the tallest parts are the screw terminal J21 (21.57 mm with the screw heads) and the fuse holders with a Mini blade fuse (at most 21.0 mm). Up to the flat lid at least 3.4 mm remain. The fuses are reachable when the lid is removed.

Outer dimensions of the enclosure: 105.6 × 105.6 mm without the wall tabs; with the wall tabs 129.6 mm in width and 119.8 mm in height. The height is 36.6 mm with the flat lid and 46.6 mm with the lid for a fan.

<a name="views" id="views"></a>

<details>
<summary><b>Views</b></summary>

![Enclosure with the flat lid](images/max_closed.png)

![Enclosure with the lid for a fan](images/max_fan_lid.png)

![Base with the board, without the lid](images/max_open.png)

The views are rendered from the print files and from the manufacturing data of the board.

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
4. The lid is placed over the board from above. This is also possible with the wires connected.
5. Four socket head cap screws M3 × 16 (ISO 4762) are screwed from below through the base and the board into the screw posts of the lid. The screw posts have a core hole of 2.7 mm, and the screws cut their own thread. The screw heads lie in the recesses of the base.
6. The assembled enclosure is fastened to the wall with the four tabs of the base. The holes in the tabs have a diameter of 4.5 mm. They have countersinks for countersunk screws with a diameter of 4 mm.

The enclosure is designed for wall mounting with the output terminals J12 to J15 pointing downward. In this position the air enters at the bottom and leaves through the slots at the top.

## Operation with the lid mounted

- The slide switch SW1 and the push buttons SW2 and SW3 are reached through their openings in the upper wall.
- The USB-C socket J20 is accessible from outside; the infrared receiver has its own window beside it.
- The RJ45 socket J22 is in the right wall. The latch of its plug is pressed in front of the wall.
- Jumper JP3 is reached with pliers through the shaft in the lid.
- The lid has holes for a screwdriver above the screws of all output terminals and of J21.
- The lid has holes above the eleven LEDs and a group of small holes above the microphone.
- The fuses are reachable when the lid is removed. The wires and plugs can stay connected.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`max_gehaeuse.scad` contains all parts of this enclosure as a parametric model. It requires `gehaeuse_lib.scad`, `rahmen_lib.scad` and `max_bauteile.scad` in the same folder. The library `gehaeuse_lib.scad` contains the common elements: base, lid, openings, walls, shafts and support ribs. The library `rahmen_lib.scad` contains the closed frames around the connectors. `max_bauteile.scad` contains a simplified body model of the board: the parts at their V2.7.2 positions, the socket J22 and the resistors R53, R103 and R104 at their V2.7.8 positions, and the pin ends of the fuse holders. It is used only for the previews and the collision checks. The comments, the names of the modules and variables and the values of the variables are in English.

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
- The positions of the parts in `max_bauteile.scad` are taken from the board file of V2.7.2, those of the socket J22 and of the resistors R53, R103 and R104 from V2.7.8. The enclosure was checked against the manufacturing data of V2.7.8 (Gerber, BOM and placement file) with the flat lid and with the lid for a fan; the check found no collision (calculated).
- The clearance of 0.2 mm around the connectors is a nominal value. It was not tried with a print.
- According to the drawing, the shield springs of the RJ45 socket just touch the sides of the opening at their largest tolerance. Their force was not calculated.
- The openings for the output terminals were checked with an outer diameter of 4.0 mm, the plastic collar of a ferrule for 1.5 mm². The wires enter straight.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den LED-Controller Max V2.7.9

**Die Öffnungen dieses Gehäuses umschließen die Anschlüsse.** Grundlage ist das Gehäuse der [V2.7.2](../../V2.7.2/enclosure/README.md#deutsch).

**Die Dateien dieses Ordners passen nur auf die Fassungen V2.7.8 und V2.7.9 der Platine.** Es ist das unveränderte Gehäuse der V2.7.8: Umriss, Befestigungslöcher, Anschlüsse und Bauteile der Platine sind dieselben. Die Bilder und die Kollisionsprüfung sind mit der Platine V2.7.8 erzeugt. Bei diesen Fassungen sitzt die LAN-Buchse J22 2,80 mm weiter außen als bei der V2.7.0 bis V2.7.7, und ihre Vorderseite schließt bündig mit der Außenseite der Wand ab. Der Boden und die Deckel in den Ordnern der V2.7.0 bis V2.7.7 passen nicht auf die V2.7.8 und die V2.7.9, und der Boden und die Deckel dieses Ordners passen nicht auf die älteren Fassungen.

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [LED-Controller Max V2.7.9](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Vier Schrauben halten die drei Teile zusammen. Der Boden hat vier Laschen für die Befestigung an einer Wand.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Keine Datei in diesem Ordner ist durch einen Druck geprüft. Ihre Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

<p>
  <img src="LED-Controller-Max_V2.7.9_enclosure_assembled.png" alt="Platine im Gehäuse, LED-Controller Max V2.7.9, Deckel halb durchsichtig" width="49%">
  <img src="LED-Controller-Max_V2.7.9_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, LED-Controller Max V2.7.9, von der Anschlussseite" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Anschlussseite (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `max_base.stl` | 1 | Boden. Die Platine liegt auf seinen vier Abstandshaltern und auf drei Stützen mit Passstiften. |
| `max_lid_flat.stl` | 1 (alternativ zum anderen Deckel) | Flacher Deckel. Die Innenhöhe beträgt 25 mm über der Oberseite der Platine. Der Deckel und die Wände haben Lüftungsschlitze. |
| `max_lid_fan.stl` | 1 (alternativ zum anderen Deckel) | Deckel für einen Lüfter. 10 mm höher als der flache Deckel, mit einem Rahmen für einen Lüfter von 40 × 40 × 10 mm auf der Innenseite. Der Lüfter wird mit vier Schrauben durch den Deckel befestigt und bläst Luft in das Gehäuse. |

## Eigenschaften dieser Fassung der Platine

Gegenüber dem Gehäuse der V2.7.2 sind die Wände um die Anschlüsse, die Schalter, die Taster und den Infrarot-Empfänger neu. Wo ein Anschluss über den Rand der Platine reicht, liegt die untere Hälfte seiner Öffnung im Boden und die obere Hälfte im Deckel. Um diese Anschlüsse bleiben beim Nennmaß 0,2 mm Luft. Der Deckel wird gerade nach oben abgenommen; die Leitungen und Stecker aller Wände können angeschlossen bleiben. Nur ein Sensorkabel an J11, das durch den Deckel führt, und das Kabel eines Lüfters an J10 müssen abgezogen werden. Umriss, Höhe, Wandlaschen, Schrauben, Lüftungsschlitze im Deckel und der Schacht über J11 sind unverändert.

Die seit der V2.7.2 neuen Bauteile sind höchstens 2,7 mm hoch; die Dioden D45 und D46 im Schacht von J11 sind etwa 0,5 mm hoch. Neben kleinen gelöteten Bauteilen enden die Schachtwände höher; der Abstand zu diesen Bauteilen beträgt beim Nennmaß mindestens 0,4 mm.

- **Platine:** 100 × 100 mm. Vier Befestigungslöcher tragen die Schrauben des Gehäuses. Drei weitere Löcher der Platine nehmen die Passstifte des Bodens auf (Durchmesser 3,0 mm, 1,4 mm über der Platine); in diesen Löchern sitzt keine Schraube.
- **Linke Wand:** je ein Rahmen für die DC-Buchse J2, die Schraubklemme J21 und den XT60-Anschluss J1. Die Wand des Bodens reicht bis 4,2 mm über die Platine, bis zur Mitte des XT60-Anschlusses. Die Vorderseiten von J1 und J2 liegen bis zu 0,14 mm hinter der Außenseite der Wand; die Stecker bleiben außerhalb des Gehäuses. Die Öffnung für J21 ist kleiner als sein Körper, der Körper verschließt sie. Die Leitungen von J21 treten waagerecht ein.
- **Untere Wand:** Ausgangsklemmen J12 bis J15. Unter den Klemmen hat der Boden eine Schwelle; sie endet 0,6 mm über der Oberseite der Platine, unter den Leitungsöffnungen der Klemmen. Darüber hat der Deckel je Klemme eine Öffnung, die nach unten offen und an den Seiten und oben 0,3 mm kleiner als die Klemme ist. Die Vorderseiten der Klemmen liegen etwa 4 mm hinter der Außenseite der Wand.
- **Rechte Wand:** Ausgangsklemmen J16 bis J19 mit derselben Schwelle und denselben Öffnungen und die RJ45-Buchse J22. Die Vorderseite der Buchse liegt bündig mit der Außenseite der Wand. Die Rastnase des Steckers liegt vor der Wand, dort kann ein Finger sie drücken. Der untere Rand der Öffnung liegt im Boden, der Rest im Deckel und ist nach unten offen; der Deckel lässt sich deshalb auch mit angeschlossenem LAN-Stecker abnehmen. Hinter der Außenkante ist die Öffnung weiter, damit die Schirmfedern der Buchse Platz haben.
- **Obere Wand:** USB-C-Buchse J20 (untere Hälfte des Ovals im Boden, obere Hälfte im Deckel), ein rundes Fenster für den Infrarot-Empfänger U16, runde Löcher für die Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET) und ein Schlitz für den Hebel des Schiebeschalters SW1. Die Vorderseite der USB-C-Buchse liegt 0,08 mm hinter der Außenseite der Wand, der Stecker geht deshalb vollständig hinein. Das Fenster für den Infrarot-Empfänger ist 4,7 mm weit, kleiner als die Linse, und nach außen aufgeweitet. Der Empfänger muss gerade und bis zum Anschlag eingesteckt stehen (Achse der Linse 5,55 mm über der Platine, Wert aus dem Datenblatt).
- **Löcher für einen Schraubendreher:** 24 Langlöcher über den Schrauben der Ausgangsklemmen und zwei Löcher über den Schrauben von J21. Nach den Körpermodellen liegen die Schrauben der Ausgangsklemmen 0,6 mm hinter der Pinreihe; die Langlöcher reichen von der Pinreihe bis zur Schraubenachse. Die Schrauben von J21 liegen 1,2 mm vor der Pinreihe.
- **Schacht über dem Jumper JP3:** JP3 wählt die Betriebsart des Lüfters. Der Deckel hat über JP3 eine Öffnung mit einem Schacht bis 1,4 mm über der Platine, damit der Jumper mit einer Zange erreichbar ist und nicht in das Gehäuse fallen kann. Der Schacht hat vier eigene Wände. Über dem Kondensator C93 (1,8 mm hoch) endet die untere Wand des Schachts 2,35 mm über der Platine.
- **Schacht über der Stiftleiste J11:** Das Kabel eines Sensors verlässt das Gehäuse durch einen Schacht im Deckel über J11 (Innenöffnung 6,0 × 17,4 mm). Der Schacht endet 1,4 mm über der Platine.
- **Lüfter:** Der Lüfteranschluss J10 liefert 12 V. Der Deckel für einen Lüfter ist für einen Lüfter von 40 × 40 × 10 mm mit 12 V gedacht. Sein Rahmen hat eine Kerbe für das Lüfterkabel zu J10. Der flache Deckel lässt Platz für den Stecker auf J10 mit seinem Kabelbogen (17 mm über der Platine).
- **ESP32-S3-Modul:** Das Modul ist oben links auf die Platine gelötet; sein Antennenende liegt am linken Rand der Platine. In der Nähe der Antenne liegt keine Wandlasche und keine Schraube; die obere Wand hat neben dem Modul nur Lüftungsschlitze.
- **Schallöffnung:** Der Deckel hat über dem Mikrofonmodul auf J8 und J9 eine Gruppe von sieben kleinen Löchern (Mitte x = 34,925 mm, y = 33,147 mm).
- **Mauern des Bodens:** Die Mauern des Bodens unter den Anschlüssen reichen bis zur Fuge mit dem Deckel. Sie verdecken den Rand und die Unterseite der Platine und die Lötstellen. Die Platine wird gerade von oben in den Boden gelegt.
- **Stützrippen:** Zwei Rippen reichen vom Deckel bis auf den XT60-Anschluss, zwei bis auf die DC-Buchse, eine bis auf die USB-C-Buchse und zwei bis auf die Schirmfedern der RJ45-Buchse. Beim Nennmaß beträgt der Abstand 0,2 mm über dem XT60-Anschluss und der RJ45-Buchse und 0,15 mm über der DC-Buchse und der USB-C-Buchse.
- **Sicherungen:** Die höchsten Bauteile sind die Schraubklemme J21 (21,57 mm mit den Schraubenköpfen) und die Sicherungshalter mit einer Mini-Flachsicherung (höchstens 21,0 mm). Bis zum flachen Deckel bleiben mindestens 3,4 mm. Die Sicherungen sind bei abgenommenem Deckel erreichbar.

Außenmaße des Gehäuses: 105,6 × 105,6 mm ohne die Wandlaschen; mit den Wandlaschen 129,6 mm breit und 119,8 mm hoch. Die Höhe beträgt 36,6 mm mit dem flachen Deckel und 46,6 mm mit dem Deckel für einen Lüfter.

<a name="ansichten" id="ansichten"></a>

<details>
<summary><b>Ansichten</b></summary>

![Gehäuse mit dem flachen Deckel](images/max_closed.png)

![Gehäuse mit dem Deckel für einen Lüfter](images/max_fan_lid.png)

![Boden mit der Platine, ohne Deckel](images/max_open.png)

Die Ansichten sind aus den Druckdateien und den Fertigungsdaten der Platine erzeugt.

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
4. Der Deckel wird von oben über die Platine gesetzt. Das ist auch mit angeschlossenen Leitungen möglich.
5. Vier Zylinderkopfschrauben M3 × 16 mit Innensechskant (ISO 4762) werden von unten durch den Boden und die Platine in die Schraubdome des Deckels gedreht. Die Schraubdome haben ein Kernloch von 2,7 mm, und die Schrauben schneiden ihr Gewinde selbst. Die Schraubenköpfe liegen in den Senkungen des Bodens.
6. Das zusammengebaute Gehäuse wird mit den vier Laschen des Bodens an der Wand befestigt. Die Löcher in den Laschen haben einen Durchmesser von 4,5 mm. Sie sind für Senkkopfschrauben mit 4 mm Durchmesser angesenkt.

Das Gehäuse ist für die Wandmontage mit den Ausgangsklemmen J12 bis J15 nach unten ausgelegt. In dieser Lage tritt die Luft unten ein und durch die Schlitze oben aus.

## Bedienung bei montiertem Deckel

- Der Schiebeschalter SW1 und die Taster SW2 und SW3 werden durch ihre Öffnungen in der oberen Wand erreicht.
- Die USB-C-Buchse J20 ist von außen erreichbar; der Infrarot-Empfänger hat daneben ein eigenes Fenster.
- Die RJ45-Buchse J22 liegt in der rechten Wand. Die Rastnase ihres Steckers wird vor der Wand gedrückt.
- Der Jumper JP3 wird mit einer Zange durch den Schacht im Deckel erreicht.
- Der Deckel hat Löcher für einen Schraubendreher über den Schrauben aller Ausgangsklemmen und von J21.
- Der Deckel hat Löcher über den elf LEDs und eine Gruppe kleiner Löcher über dem Mikrofon.
- Die Sicherungen sind bei abgenommenem Deckel erreichbar. Die Leitungen und Stecker können angeschlossen bleiben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`max_gehaeuse.scad` enthält alle Teile dieses Gehäuses als parametrisches Modell. Die Datei benötigt `gehaeuse_lib.scad`, `rahmen_lib.scad` und `max_bauteile.scad` im selben Ordner. Die Bibliothek `gehaeuse_lib.scad` enthält die gemeinsamen Elemente: Boden, Deckel, Öffnungen, Mauern, Schächte und Stützrippen. Die Bibliothek `rahmen_lib.scad` enthält die geschlossenen Rahmen um die Anschlüsse. `max_bauteile.scad` enthält ein vereinfachtes Körpermodell der Platine: die Bauteile an ihrer Lage auf der V2.7.2, die Buchse J22 und die Widerstände R53, R103 und R104 an ihrer Lage auf der V2.7.8 und die Pinenden der Sicherungshalter. Es dient nur den Vorschaubildern und den Kollisionsprüfungen. Die Kommentare, die Namen der Module und Variablen und die Werte der Variablen sind englisch.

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
- Die Lage der Bauteile in `max_bauteile.scad` stammt aus der Platinendatei der V2.7.2, die der Buchse J22 und der Widerstände R53, R103 und R104 von der V2.7.8. Das Gehäuse wurde gegen die Fertigungsdaten der V2.7.8 (Gerber, Stückliste und Bestückungsdatei) mit dem flachen Deckel und mit dem Deckel für einen Lüfter geprüft; die Prüfung fand keine Kollision (gerechnet).
- Die 0,2 mm Luft um die Anschlüsse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Nach der Zeichnung berühren die Schirmfedern der RJ45-Buchse bei der größten Toleranz gerade die Seiten der Öffnung. Ihre Kraft wurde nicht berechnet.
- Die Öffnungen für die Ausgangsklemmen wurden mit 4,0 mm Außendurchmesser geprüft, dem Kunststoffkragen einer Aderendhülse für 1,5 mm². Die Leitungen treten gerade ein.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
