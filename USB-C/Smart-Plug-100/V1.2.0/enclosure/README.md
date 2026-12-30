<a name="enclosure-for-the-usb-c-guard-100-v12" id="enclosure-for-the-usb-c-guard-100-v12"></a>

# Enclosure for the USB-C Guard 100 V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [USB-C Guard 100 V1.2.0](../README.md). The enclosure consists of a base, a lid, an air duct for the heatsinks and a stand for the fan. The board lies between the base and the lid. The parts snap together; no screws are needed.

**Status: design.** The enclosure is checked on the computer, with the 3D model. All temperatures are calculated, not measured.

<p>
  <img src="USB-C-Guard-100_V1.2.0_enclosure_assembled.png" alt="Board in the enclosure of the USB-C Guard 100 V1.2.0, lid semi-transparent" width="49%">
  <img src="USB-C-Guard-100_V1.2.0_enclosure_assembled_closed.png" alt="Closed enclosure of the USB-C Guard 100 V1.2.0, seen from the side of the plug" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side of the plug (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="USB-C-Guard-100_V1.2.0_enclosure_3d.png" alt="Exploded view of the enclosure for the USB-C Guard 100 V1.2.0" width="640">

*Exploded view: lid, board, base, thermal pads, heatsinks, air duct, fan and stand. Rendered from the STL files of this folder; board and parts are shown as simple bodies.*

<p>
  <img src="USB-C-Guard-100_V1.2.0_enclosure_top.png" alt="Assembled enclosure of the USB-C Guard 100 V1.2.0, lid side with the plug" width="49%">
  <img src="USB-C-Guard-100_V1.2.0_enclosure_rear.png" alt="Assembled enclosure of the USB-C Guard 100 V1.2.0, side of the antenna and the receptacle" width="49%">
</p>

*Assembled: lid side with the plug J2 (left), side of the antenna and the receptacle J1 (right).*

<img src="USB-C-Guard-100_V1.2.0_enclosure_bottom.png" alt="Assembled enclosure of the USB-C Guard 100 V1.2.0, seen from below, with the air duct, the fan and the stand" width="49%">

*Seen from below: air duct, fan and stand.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `guard100_base.stl` | 1 | Base with the collar for the plug J2, seven windows for the thermal pads and one window for the wires of the fan. |
| `guard100_lid.stl` | 1 | Lid with the snap ridges, the pins that hold the board down, the light shaft, the openings at the programming pads and the ventilation slots. |
| `guard100_duct.stl` | 1 | Air duct. It holds the seven heatsinks against the thermal pads, leads the air through their pins to the fan and snaps over the lid with 6 arms. |
| `guard100_stand.stl` | 1 | Stand. It carries the fan, keeps the outlet 5 mm above the surface and snaps over the plate of the air duct with 4 arms. |

Further parts: 5 heatsinks 14 × 14 × 10 mm, 2 heatsinks 8.8 × 8.8 × 5 mm, a fan 40 × 40 × 10 mm and thermal pads, 1.5 mm thick, soft, at least 3 W/mK. All are stock parts, see the [list with sources](../README.md#heatsinks-and-fan).

## Properties of this board revision

**Change of 2026-12-29:** some of the pins of the lid that hold the board down were moved or made thinner, because they stood too close to parts of the board. The base is unchanged. It has been checked in the 3D model and has not been printed yet.

- **Plug J2 (XUNPU TYPE-C-978-WFRP24):** a closed collar in one piece with the base surrounds the metal shell of the plug. It takes forces from the cable into the enclosure and relieves the solder joints. The collar alone withstands about 4 N at the cable end (calculated). 7.5 mm of the plug are free; at least 6.55 mm are required (GCT drawing USB4155).
- **Receptacle J1 (Hirose CX90B2-24P):** the receptacle lies in the middle of a recess in the end face. The recess is a rectangle with rounded corners, 12.8 × 6.8 mm and 0.5 mm deep, with a chamfered edge. At the top it is open towards the face of the lid, because the enclosure is not high enough for a closed edge. The face of the receptacle lies 0.2 mm behind the bottom of the recess and 0.7 mm behind the end face (permitted: 1.85 mm, GCT drawing USB4105). A cable plug with the largest housing according to the USB Type-C specification (12.35 × 6.5 mm) fits into the recess. A larger housing stays in front of the end face and can still be plugged in completely.
- **Antenna:** the antenna of the ESP module lies in a nose on the long side that consists only of plastic. The air gap is 1.5 mm at the sides and in front, 1.2 mm above and 1.6 mm below. The heatsinks and the motor of the fan are more than 15 mm away.
- **Programming pads TP1 to TP6:** 6 holes with a diameter of 1.7 mm in the lid, pitch 2.54 mm, for spring contacts up to about 1.5 mm. An engraved arrow marks the first hole (GND); then follow 3V3, EN, IO9, RX and TX.
- **LED1:** a light shaft with a bore of 1.8 mm reaches from the lid down to 0.4 mm above the LED.
- **Ventilation of the board:** 19 slots with a width of 0.8 mm in the lid; this is narrower than the wire of a common paper clip (about 1 mm).
- **Air for the heatsinks:** inlet along the whole long side, outlet downwards through the fan, see [Air and heat](#air-and-heat). The clear width between the posts of the inlet is less than 8 mm. Behind them lie only the insulated heatsinks and the base; no part of the board can be reached through the inlet. A grille with openings of 3.3 mm protects the blades of the fan.
- **Markings (engraved, 0.6 mm deep):** `GUARD 100` / `MAX 20V` on the lid.

Outer dimensions: 84.9 × 45.3 × 36.8 mm (length × width × height) without the plug, with air duct, fan and stand. The board measures 80 × 30 × 1.0 mm.

## Heatsinks, thermal pads and fan

The five large heatsinks lie side by side below the board on the side facing away from the antenna, the two small ones next to the connectors. They touch only the thermal pads and the plastic. The shell tabs of the connectors end at least 0.5 mm before the heatsinks.

| Item | x | y |
|---|---|---|
| Large heatsinks | left edges at 0.75 / 16.88 / 32.85 / 49.13 / 65.25 | 0.75 to 14.75 |
| Their thermal pads | 0.5 to 13.5 mm from the left edge of the heatsink | 1.25 to 9.25 |
| Small heatsinks | left edges at 0.75 / 72.0 | 20.65 to 29.45 |
| Fan | 14 to 54 | -2 to 38 |

Coordinates in mm, board seen from above, origin at the corner of the board at the receptacle J1. The frames printed on the bottom side of the board show the positions of the heatsinks.

## Print status

| File | Print status |
|---|---|
| `guard100_base.stl` | Design |
| `guard100_lid.stl` | Design |
| `guard100_duct.stl` | Design |
| `guard100_stand.stl` | Design |

The status changes when a print of this revision has been checked.

## Air and heat

The fan draws the air in along the long side facing away from the antenna, through the pins of the heatsinks into a chamber and blows it out downwards. The outlet stays free on a table, because the stand keeps the fan 5 mm above it. The air flow does not depend on the position of the Guard.

The permitted continuous current for the ambient temperature is in the [table of the board](../README.md#continuous-current). All values are calculated with a coarse model, not measured. The heatsinks get only about 6 °C warmer than the ambient air with the fan running and about 65 °C at most if it stands still.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA and PETG are not suitable: the connectors may reach up to 70 °C, and the heatsinks about 65 °C if the fan stands still (calculated). PLA softens from about 55 °C, PETG from about 70 °C, and the arms would lose their tension.
- Nozzle 0.4 mm, layer height 0.2 mm, first layer 0.25 mm. The horizontal faces lie on layer boundaries.
- The base is printed flat on the print bed, the lid with its outer top face on the print bed, the air duct and the stand with their flat side on the print bed. The STL files are already in this orientation.
- The parts are designed for printing without support structures. The collar for the plug contains a bridge of about 6 mm.

## Assembly

1. The board is slid into the base from the side of the receptacle, tilted slightly. The plug J2 passes through the collar of the base. Then the end with the receptacle is lowered onto the base.
2. The wires of the fan are led through the slot in the floor of the air duct and through the window of the base from below into J3: `+` (red), `-` (black) and `T` (yellow). They are soldered on the top side while the enclosure is still open, and their ends are cut to at most 1.5 mm.
3. The lid is placed on from above and pressed down until it snaps in on both long sides.
4. The enclosure is turned over. The protective films are removed from the thermal pads. The pieces of 13 × 8 mm are placed in the five large windows of the base, the pieces of 7.8 × 7.8 mm in the two small ones; the piece at the plug is shortened to 7.2 mm.
5. One heatsink is placed on each pad with its flat side: the five large ones 0.75 mm inside the long edge of the board that faces away from the antenna, the two small ones next to the connectors. The tacky pads hold the heatsinks in place.
6. The air duct is put over the heatsinks and pressed down until its 6 arms snap over the edges of the lid. The base sets the distance of 1.25 mm between the board and the heatsinks. The pads of 1.5 mm are pressed by about 0.25 mm and cannot be crushed.
7. The fan is placed on the plate of the air duct. It has to draw the air out of the duct; the side with the struts and usually with the label, which is the outlet, faces the stand. The stand is pushed over the fan until its 4 arms snap over the plate.

To open the enclosure, the stand is removed first; then the arms of the air duct are bent outwards and the duct is taken off as far as the wires of the fan permit. Then the lid is lifted with a fingernail or a flat tool at the recess in the lower edge of the lid.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`guard100.scad` contains the dimensions of this board. It requires `guard_lib.scad` (common elements of the Guard enclosures) and `gehaeuse_lib.scad` (basic shapes and markings) in the same folder. The variable `part` selects the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `guard100_base.stl` |
| `"lid"` | lid (in print orientation) | `guard100_lid.stl` |
| `"duct"` | air duct (in print orientation) | `guard100_duct.stl` |
| `"stand"` | stand (in print orientation) | `guard100_stand.stl` |

The default `"all"` shows an overview and is not intended for printing. In `guard_lib.scad`, `snap_h` sets the strength of the snap connection and `c_y` the clearance at the sides of the board.

```
openscad -o guard100_base.stl -D "part=\"base\"" guard100.scad
openscad -o guard100_lid.stl -D "part=\"lid\"" guard100.scad
openscad -o guard100_duct.stl -D "part=\"duct\"" guard100.scad
openscad -o guard100_stand.stl -D "part=\"stand\"" guard100.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid and air duct were checked against all part bodies with their maximum dimensions: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.40 mm, without the connectors.
- The receptacle and the plug were checked with their nominal and their maximum dimensions from the drawings of the manufacturers.
- The recess at the receptacle was checked with a plug housing of 12.35 × 6.5 mm.
- The insertion of the board into the base was checked in 7 positions.
- The heatsinks were checked with their nominal and their maximum dimensions against the base and the air duct, the fan and the stand with their nominal dimensions.

</details>

## Known limitations

- The fit of the snap connections, of the arms of the air duct and of the stand and of the collar is not confirmed.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
- The part bodies are taken from the design data and the datasheets, not from the 3D export of the finished board.
- The Guard should rest on a surface, so that its weight does not hang on the plug. The stand reaches 32 mm below the centre of the plug, the hooks on the lid 5 mm above it. On a device with a low USB-C port the Guard only fits with the fan facing upwards.
- The cable must not be pulled sideways. Forces above the value stated for the collar act on the solder joints of the plug.
- Espressif recommends 15 mm of free space around the antenna. An adapter of this size cannot provide it. The Wi-Fi range was not measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-usb-c-guard-100-v12" id="gehäuse-für-den-usb-c-guard-100-v12"></a>

# Gehäuse für den USB-C Guard 100 V1.2.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [USB-C Guard 100 V1.2.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einem Deckel, einem Luftkanal für die Kühlkörper und einem Standfuß für den Lüfter. Die Platine liegt zwischen Boden und Deckel. Die Teile rasten ineinander; Schrauben sind nicht nötig.

**Status: Entwurf.** Das Gehäuse ist am Computer geprüft, mit dem 3D-Modell. Alle Temperaturen sind gerechnet, nicht gemessen.

<p>
  <img src="USB-C-Guard-100_V1.2.0_enclosure_assembled.png" alt="Platine im Gehäuse, USB-C Guard 100 V1.2.0, Deckel halb durchsichtig" width="49%">
  <img src="USB-C-Guard-100_V1.2.0_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, USB-C Guard 100 V1.2.0, von der Seite des Steckers" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Seite des Steckers (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="USB-C-Guard-100_V1.2.0_enclosure_3d.png" alt="Explosionsansicht des Gehäuses für den USB-C Guard 100 V1.2.0" width="640">

*Explosionsansicht: Deckel, Platine, Boden, Wärmeleitpads, Kühlkörper, Luftkanal, Lüfter und Standfuß. Gerendert aus den STL-Dateien dieses Ordners; Platine und Bauteile sind als einfache Körper dargestellt.*

<p>
  <img src="USB-C-Guard-100_V1.2.0_enclosure_top.png" alt="Zusammengebautes Gehäuse des USB-C Guard 100 V1.2.0, Deckelseite mit dem Stecker" width="49%">
  <img src="USB-C-Guard-100_V1.2.0_enclosure_rear.png" alt="Zusammengebautes Gehäuse des USB-C Guard 100 V1.2.0, Seite der Antenne und der Buchse" width="49%">
</p>

*Zusammengebaut: Deckelseite mit dem Stecker J2 (links), Seite der Antenne und der Buchse J1 (rechts).*

<img src="USB-C-Guard-100_V1.2.0_enclosure_bottom.png" alt="Zusammengebautes Gehäuse des USB-C Guard 100 V1.2.0, von unten gesehen, mit dem Luftkanal, dem Lüfter und dem Standfuß" width="49%">

*Von unten gesehen: Luftkanal, Lüfter und Standfuß.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `guard100_base.stl` | 1 | Boden mit dem Kragen für den Stecker J2 sieben Fenstern für die Wärmeleitpads und einem Fenster für die Drähte des Lüfters. |
| `guard100_lid.stl` | 1 | Deckel mit den Rastnasen, den Stiften zum Niederhalten der Platine, dem Lichtschacht, den Öffnungen an den Programmierpads und den Lüftungsschlitzen. |
| `guard100_duct.stl` | 1 | Luftkanal. Er hält die sieben Kühlkörper an den Wärmeleitpads, führt die Luft durch ihre Stifte zum Lüfter und rastet mit 6 Armen über dem Deckel ein. |
| `guard100_stand.stl` | 1 | Standfuß. Er trägt den Lüfter, hält den Auslass 5 mm über der Fläche und rastet mit 4 Armen über der Platte des Luftkanals ein. |

Weitere Teile: 5 Kühlkörper 14 × 14 × 10 mm, 2 Kühlkörper 8,8 × 8,8 × 5 mm, ein Lüfter 40 × 40 × 10 mm und Wärmeleitpads, 1,5 mm dick, weich, mindestens 3 W/mK. Alle sind handelsübliche Teile, siehe die [Liste mit Bezugsquellen](../README.md#kühlkörper-und-lüfter).

## Eigenschaften dieser Fassung der Platine

**Änderung vom 29.12.2026:** Einige Stifte des Deckels, die die Platine niederhalten, sind versetzt oder dünner, weil sie zu nah an Bauteilen der Platine standen. Der Boden ist unverändert. Diese Ausführung ist im 3D-Modell geprüft und noch nicht gedruckt.

- **Stecker J2 (XUNPU TYPE-C-978-WFRP24):** ein geschlossener Kragen, der mit dem Boden ein Stück bildet, umfasst die Blechhülse des Steckers. Er leitet Kräfte vom Kabel in das Gehäuse und entlastet die Lötstellen. Der Kragen allein hält etwa 4 N am Kabelende aus (berechnet). 7,5 mm des Steckers sind frei; mindestens 6,55 mm sind nötig (Zeichnung GCT USB4155).
- **Buchse J1 (Hirose CX90B2-24P):** die Buchse liegt in der Mitte einer Mulde in der Stirnfläche. Die Mulde ist ein Rechteck mit runden Ecken, 12,8 × 6,8 mm groß und 0,5 mm tief, mit gefaster Kante. Oben ist sie zur Deckfläche hin offen, weil das Gehäuse für einen geschlossenen Rand nicht hoch genug ist. Die Vorderkante der Buchse liegt 0,2 mm hinter dem Boden der Mulde und 0,7 mm hinter der Stirnfläche (zulässig: 1,85 mm, Zeichnung GCT USB4105). Ein Kabelstecker mit dem größten Griff nach der USB-Type-C-Spezifikation (12,35 × 6,5 mm) passt in die Mulde. Ein größerer Griff bleibt vor der Stirnfläche und lässt sich trotzdem ganz einstecken.
- **Antenne:** die Antenne des ESP-Moduls liegt in einer Nase an der Längsseite, die nur aus Kunststoff besteht. Der Luftspalt ist seitlich und vorn 1,5 mm, oben 1,2 mm und unten 1,6 mm groß. Die Kühlkörper und der Motor des Lüfters sind mehr als 15 mm entfernt.
- **Programmierpads TP1 bis TP6:** 6 Löcher mit 1,7 mm Durchmesser im Deckel, Raster 2,54 mm, für Federkontakte bis etwa 1,5 mm. Ein vertiefter Pfeil markiert das erste Loch (GND); danach folgen 3V3, EN, IO9, RX und TX.
- **LED1:** ein Lichtschacht mit 1,8 mm Bohrung reicht vom Deckel bis 0,4 mm über die LED.
- **Lüftung der Platine:** 19 Schlitze mit 0,8 mm Breite im Deckel; das ist schmaler als der Draht einer üblichen Büroklammer (etwa 1 mm).
- **Luft für die Kühlkörper:** Einlass über die ganze Längsseite, Auslass nach unten durch den Lüfter, siehe [Luft und Wärme](#luft-und-wärme). Die lichte Weite zwischen den Pfosten des Einlasses beträgt weniger als 8 mm. Dahinter liegen nur die isolierten Kühlkörper und der Boden; durch den Einlass ist kein Teil der Platine erreichbar. Ein Gitter mit Öffnungen von 3,3 mm schützt die Flügel des Lüfters.
- **Beschriftung (vertieft, 0,6 mm):** `GUARD 100` / `MAX 20V` auf dem Deckel.

Außenmaße: 84,9 × 45,3 × 36,8 mm (Länge × Breite × Höhe) ohne den Stecker, mit Luftkanal, Lüfter und Standfuß. Die Platine misst 80 × 30 × 1,0 mm.

## Kühlkörper, Wärmeleitpads und Lüfter

Die fünf großen Kühlkörper liegen nebeneinander unter der Platine auf der Seite, die der Antenne abgewandt ist, die beiden kleinen neben den Steckverbindern. Sie berühren nur die Wärmeleitpads und den Kunststoff. Die Laschen der Steckverbinder enden mindestens 0,5 mm vor den Kühlkörpern.

| Teil | x | y |
|---|---|---|
| Große Kühlkörper | linke Kanten bei 0,75 / 16,88 / 32,85 / 49,13 / 65,25 | 0,75 bis 14,75 |
| Ihre Wärmeleitpads | 0,5 bis 13,5 mm von der linken Kante des Kühlkörpers | 1,25 bis 9,25 |
| Kleine Kühlkörper | linke Kanten bei 0,75 / 72,0 | 20,65 bis 29,45 |
| Lüfter | 14 bis 54 | -2 bis 38 |

Koordinaten in mm, Platine von oben gesehen, Ursprung an der Platinenecke bei der Buchse J1. Die auf der Unterseite der Platine aufgedruckten Rahmen zeigen die Lage der Kühlkörper.

## Druckstand

| Datei | Druckstand |
|---|---|
| `guard100_base.stl` | Entwurf |
| `guard100_lid.stl` | Entwurf |
| `guard100_duct.stl` | Entwurf |
| `guard100_stand.stl` | Entwurf |

Der Status ändert sich, sobald ein Druck dieser Fassung geprüft ist.

## Luft und Wärme

Der Lüfter saugt die Luft über die Längsseite an, die der Antenne abgewandt ist, durch die Stifte der Kühlkörper in eine Kammer und bläst sie nach unten aus. Der Auslass bleibt auf einem Tisch frei, weil der Standfuß den Lüfter 5 mm darüber hält. Der Luftstrom hängt nicht von der Lage des Guard ab.

Den zulässigen Dauerstrom zur Umgebungstemperatur nennt die [Tabelle der Platine](../README.md#dauerstrom). Alle Werte sind mit einem groben Modell gerechnet, nicht gemessen. Die Kühlkörper werden mit laufendem Lüfter nur etwa 6 °C wärmer als die Umgebungsluft, bei stehendem Lüfter höchstens etwa 65 °C warm.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA und PETG sind nicht geeignet: Die Steckverbinder können bis 70 °C warm werden, die Kühlkörper bei stehendem Lüfter etwa 65 °C (gerechnet). PLA wird ab etwa 55 °C weich, PETG ab etwa 70 °C, und die Arme würden ihre Spannung verlieren.
- Düse 0,4 mm, Schichthöhe 0,2 mm, erste Schicht 0,25 mm. Die waagerechten Flächen liegen auf Schichtgrenzen.
- Der Boden wird flach auf dem Druckbett gedruckt, der Deckel mit seiner äußeren Deckfläche auf dem Druckbett, der Luftkanal und der Standfuß mit ihrer flachen Seite auf dem Druckbett. Die STL-Dateien liegen bereits in dieser Lage.
- Die Teile sind für den Druck ohne Stützstrukturen ausgelegt. Der Kragen für den Stecker enthält eine Brücke von etwa 6 mm.

## Zusammenbau

1. Die Platine wird von der Buchsenseite leicht schräg in den Boden geschoben. Der Stecker J2 geht dabei durch den Kragen des Bodens. Danach wird das Ende mit der Buchse auf den Boden abgesenkt.
2. Die Drähte des Lüfters werden durch den Schlitz im Boden des Luftkanals und durch das Fenster des Bodens von unten in J3 gesteckt: `+` (rot), `-` (schwarz) und `T` (gelb). Gelötet wird auf der Oberseite, solange das Gehäuse noch offen ist; die Enden werden auf höchstens 1,5 mm gekürzt.
3. Der Deckel wird von oben aufgesetzt und angedrückt, bis er an beiden Längsseiten einrastet.
4. Das Gehäuse wird umgedreht. Die Schutzfolien werden von den Wärmeleitpads abgezogen. Die Stücke von 13 × 8 mm kommen in die fünf großen Fenster des Bodens, die Stücke von 7,8 × 7,8 mm in die beiden kleinen; das Stück am Stecker wird auf 7,2 mm gekürzt.
5. Auf jedes Pad wird ein Kühlkörper mit der flachen Seite gesetzt: die fünf großen 0,75 mm innerhalb der Längskante der Platine, die der Antenne abgewandt ist, die beiden kleinen neben den Steckverbindern. Die klebrigen Pads halten die Kühlkörper in ihrer Lage.
6. Der Luftkanal wird über die Kühlkörper gesetzt und angedrückt, bis seine 6 Arme über die Kanten des Deckels rasten. Der Boden gibt den Abstand von 1,25 mm zwischen der Platine und den Kühlkörpern vor. Die Pads von 1,5 mm werden um etwa 0,25 mm gedrückt und können nicht zerdrückt werden.
7. Der Lüfter wird auf die Platte des Luftkanals gelegt. Er muss die Luft aus dem Kanal saugen; die Seite mit den Streben und meist mit dem Aufkleber, also der Auslass, zeigt zum Standfuß. Der Standfuß wird über den Lüfter geschoben, bis seine 4 Arme über die Platte rasten.

Zum Öffnen wird zuerst der Standfuß abgenommen; danach werden die Arme des Luftkanals nach außen gebogen und der Kanal so weit abgenommen, wie es die Drähte des Lüfters zulassen. Danach wird der Deckel mit dem Fingernagel oder einem flachen Werkzeug an der Aussparung in seiner Unterkante angehoben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`guard100.scad` enthält die Maße dieser Platine. Die Datei braucht `guard_lib.scad` (gemeinsame Elemente der Guard-Gehäuse) und `gehaeuse_lib.scad` (Grundformen und Beschriftung) im selben Ordner. Die Variable `part` wählt das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `guard100_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `guard100_lid.stl` |
| `"duct"` | Luftkanal (in Drucklage) | `guard100_duct.stl` |
| `"stand"` | Standfuß (in Drucklage) | `guard100_stand.stl` |

Die Vorgabe `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. In `guard_lib.scad` stellt `snap_h` die Stärke der Rastverbindung ein und `c_y` das seitliche Spiel der Platine.

```
openscad -o guard100_base.stl -D "part=\"base\"" guard100.scad
openscad -o guard100_lid.stl -D "part=\"lid\"" guard100.scad
openscad -o guard100_duct.stl -D "part=\"duct\"" guard100.scad
openscad -o guard100_stand.stl -D "part=\"stand\"" guard100.scad
```

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel und Luftkanal wurden mit allen Bauteilkörpern in ihren Höchstmaßen verglichen: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse beträgt 0,40 mm, ohne die Steckverbinder.
- Buchse und Stecker wurden mit den Nennmaßen und den Höchstmaßen aus den Zeichnungen der Hersteller geprüft.
- Die Mulde an der Buchse wurde mit einem Steckergriff von 12,35 × 6,5 mm geprüft.
- Das Einschieben der Platine in den Boden wurde in 7 Stellungen geprüft.
- Die Kühlkörper wurden mit den Nennmaßen und den Höchstmaßen gegen Boden und Luftkanal geprüft, Lüfter und Standfuß mit den Nennmaßen.

</details>

## Bekannte Einschränkungen

- Der Sitz der Rastverbindungen, der Arme von Luftkanal und Standfuß und des Kragens ist nicht bestätigt.
- Die Maße der Bauteile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die Bauteilkörper stammen aus den Plandaten und den Datenblättern, nicht aus dem 3D-Export der fertigen Platine.
- Der Guard sollte aufliegen, damit sein Gewicht nicht am Stecker hängt. Der Standfuß reicht 32 mm unter die Mitte des Steckers, die Haken am Deckel 5 mm darüber. An einem Gerät mit niedrig liegender USB-C-Buchse passt der Guard nur mit dem Lüfter nach oben.
- Am Kabel darf nicht seitlich gezogen werden. Kräfte über dem für den Kragen genannten Wert wirken auf die Lötstellen des Steckers.
- Espressif empfiehlt 15 mm Freiraum um die Antenne. Ein Zwischenstecker dieser Größe kann das nicht einhalten. Die WLAN-Reichweite wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
