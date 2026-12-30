<a name="enclosure-for-the-usb-c-guard-100-v10" id="enclosure-for-the-usb-c-guard-100-v10"></a>

# Enclosure for the USB-C Guard 100 V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [USB-C Guard 100 V1.0.0](../README.md). The enclosure consists of a base, a lid and 3 clips. The board lies between the base and the lid. The parts snap together and the clips hold the heatsink; no screws are needed.

**Status: design.** The enclosure was only checked on the computer, with the 3D model.

<img src="USB-C-Guard-100_V1.0.0_enclosure_3d.png" alt="Exploded view of the enclosure for the USB-C Guard 100 V1.0.0" width="640">

*Exploded view: lid, board, base, thermal pad, heatsink and clips. Rendered from the STL files of this folder; board and parts are shown as simple bodies.*

<p>
  <img src="USB-C-Guard-100_V1.0.0_enclosure_top.png" alt="Assembled enclosure of the USB-C Guard 100 V1.0.0, lid side with the plug" width="49%">
  <img src="USB-C-Guard-100_V1.0.0_enclosure_rear.png" alt="Assembled enclosure of the USB-C Guard 100 V1.0.0, side of the antenna and the receptacle" width="49%">
</p>

*Assembled: lid side with the plug J2 (left), side of the antenna and the receptacle J1 (right).*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `guard100_base.stl` | 1 | Base with the collar for the plug J2 and the opening for the heatsink. |
| `guard100_lid.stl` | 1 | Lid with the snap ridges, the pins that hold the board down, the light shaft, the openings at the programming pads and the ventilation slots. |
| `guard100_clip.stl` | 3 | Spring clip. It reaches around the heatsink, the base and the lid and presses the heatsink against the thermal pad. |

Further parts: 1 heatsink 25 × 80 × 20 mm with cutout and pockets (see below); thermal pad, 1.0 mm thick, soft, at least 3 W/mK.

## Properties of this board revision

**Change of 2026-12-29:** some of the pins of the lid that hold the board down were moved or made thinner, because they stood too close to parts of the board. The base is unchanged. It has been checked in the 3D model and has not been printed yet.

- **Plug J2 (XUNPU TYPE-C-978-WFRP24):** a closed collar in one piece with the base surrounds the metal shell of the plug. It takes forces from the cable into the enclosure and relieves the solder joints. The collar alone withstands about 4 N at the cable end (calculated). 7.5 mm of the plug are free; at least 6.55 mm are required (GCT drawing USB4155).
- **Receptacle J1 (Hirose CX90B2-24P):** the face of the receptacle lies 0.7 mm behind the end face of the enclosure (permitted: 1.85 mm, GCT drawing USB4105). The housing of the cable plug stays completely outside, so its size is not limited.
- **Antenna:** the antenna of the ESP module lies in a nose on the long side that consists only of plastic. The air gap is 1.5 mm at the sides and in front, 1.2 mm above and 2.8 mm below.
- **Programming pads TP1 to TP6:** 6 holes with a diameter of 1.7 mm in the lid, pitch 2.54 mm, for spring contacts up to about 1.5 mm. An engraved arrow marks the first hole (GND); then follow 3V3, EN, IO9, RX and TX.
- **LED1:** a light shaft with a bore of 1.8 mm reaches from the lid down to 0.4 mm above the LED.
- **Ventilation:** 14 slots with a width of 1.4 mm in the lid.
- **Markings (engraved, 0.6 mm deep):** `GUARD 100` / `MAX 20V` on the lid.

Outer dimensions: 84.9 × 40.2 × 31.1 mm (length × width × height) without the plug, with heatsink and clips. Beside the antenna nose the enclosure is 34.1 mm wide (38.6 mm at the clips). The board measures 80 × 30 × 1.0 mm.

## Heatsink and thermal pad

The heatsink lies against the bottom side of the board and stays free on the outside. It is not a stock part; the cutout and the pockets have to be milled. Coordinates in mm, board seen from above, origin at the corner of the board at the receptacle J1 (x along the board, y across it, the antenna is at y = 30).

| Feature | x | y | Note |
|---|---|---|---|
| Outline | 0 to 80 | 0 to 25 | height 20 mm |
| Cutout | 28.9 to 72.1 | 15 to 25 | full height; keeps the metal 15 mm away from the antenna |
| Pocket at J1 | 0 to 8.6 | 9.5 to 20.5 | at least 0.5 mm deep, for the shell tabs of the receptacle |
| Pocket at J2 | 76.5 to 80 | 9.8 to 20.2 | at least 1.0 mm deep, for the shell tabs of the plug |
| Slot in the thermal pad | 8.6 to 76.9 | 11.3 to 19.4 | no thermal pad above the USB pairs, it would change their impedance |

The heatsink must not touch the copper of the board. The clips are designed for a pad compressed to 0.85 mm and give about 39 N together (calculated).

## Print status

| File | Print status |
|---|---|
| `guard100_base.stl` | Design |
| `guard100_lid.stl` | Design |
| `guard100_clip.stl` | Design |

No file in this folder is verified by a print.

## Heat

The heatsink stays free on the outside. With the enclosure the calculated limit for 5 A continuous is an ambient temperature of about 36 °C, under unfavourable conditions about 27 °C. These values apply to the board alone. Until the connectors have been measured, the firmware switches off at a continuous current of about 4.0 to 4.4 A at 25 °C (calculated); a continuous current of 5 A is therefore not assured. The clips cover a small part of the heatsink; this costs about 1 K and is included. The clips lose part of their pressure over time in warm operation. No temperature was measured.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable: the connectors may reach up to 70 °C, and PLA softens at that temperature.
- Nozzle 0.4 mm, layer height 0.2 mm, first layer 0.25 mm. The horizontal faces lie on layer boundaries.
- The base is printed flat on the print bed, the lid with its outer top face on the print bed, the clips lying on their side. The STL files are already in this orientation.
- The parts are designed for printing without support structures. The collar for the plug contains a bridge of about 6 mm.

## Assembly

1. The board is slid into the base from the side of the receptacle, tilted slightly. The plug J2 passes through the collar of the base. Then the end with the receptacle is lowered onto the base.
2. The lid is placed on from above and pressed down until it snaps in on both long sides.
3. The thermal pad is cut to size and placed on the heatsink. The heatsink is inserted into the opening of the base from below.
4. The 3 clips are pushed on from the side of the fins until they snap over the edges of the lid, one at each pair of recesses in the lid.

To open the enclosure, the clips are removed first. Then the lid is lifted with a fingernail or a flat tool at the recess in the lower edge of the lid.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`guard100.scad` contains the dimensions of this board. It requires `guard_lib.scad` (common elements of the Guard enclosures) and `gehaeuse_lib.scad` (basic shapes and markings) in the same folder. The variable `part` selects the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `guard100_base.stl` |
| `"lid"` | lid (in print orientation) | `guard100_lid.stl` |
| `"clip"` | clip (in print orientation) | `guard100_clip.stl` |

The default `"all"` shows an overview and is not intended for printing. In `guard_lib.scad`, `snap_h` sets the strength of the snap connection and `c_y` the clearance at the sides of the board.

```
openscad -o guard100_base.stl -D "part=\"base\"" guard100.scad
openscad -o guard100_lid.stl -D "part=\"lid\"" guard100.scad
openscad -o guard100_clip.stl -D "part=\"clip\"" guard100.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base, lid and clips were checked against all part bodies with their maximum dimensions: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.40 mm, without the connectors.
- The receptacle and the plug were checked with their nominal and their maximum dimensions from the drawings of the manufacturers.
- The insertion of the board into the base was checked in 7 positions.

</details>

## Known limitations

- The fit of the snap connection and of the collar is not confirmed.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
- The part bodies are taken from the design data and the datasheets, not from the 3D export of the finished board.
- The Guard with its heatsink is heavy for a plug. It should rest on a surface. On a device with a low USB-C port it only fits with the heatsink facing upwards.
- The cable must not be pulled sideways. Forces above the value stated for the collar act on the solder joints of the plug.
- Espressif recommends 15 mm of free space around the antenna. An adapter of this size cannot provide it. The Wi-Fi range was not measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-usb-c-guard-100-v10" id="gehäuse-für-den-usb-c-guard-100-v10"></a>

# Gehäuse für den USB-C Guard 100 V1.0.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [USB-C Guard 100 V1.0.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einem Deckel und 3 Klammern. Die Platine liegt zwischen Boden und Deckel. Boden und Deckel rasten ineinander, die Klammern halten den Kühlkörper; Schrauben sind nicht nötig.

**Status: Entwurf.** Das Gehäuse ist nur am Computer geprüft, mit dem 3D-Modell.

<img src="USB-C-Guard-100_V1.0.0_enclosure_3d.png" alt="Explosionsansicht des Gehäuses für den USB-C Guard 100 V1.0.0" width="640">

*Explosionsansicht: Deckel, Platine, Boden, Wärmeleitpad, Kühlkörper und Klammern. Gerendert aus den STL-Dateien dieses Ordners; Platine und Bauteile sind als einfache Körper dargestellt.*

<p>
  <img src="USB-C-Guard-100_V1.0.0_enclosure_top.png" alt="Zusammengebautes Gehäuse des USB-C Guard 100 V1.0.0, Deckelseite mit dem Stecker" width="49%">
  <img src="USB-C-Guard-100_V1.0.0_enclosure_rear.png" alt="Zusammengebautes Gehäuse des USB-C Guard 100 V1.0.0, Seite der Antenne und der Buchse" width="49%">
</p>

*Zusammengebaut: Deckelseite mit dem Stecker J2 (links), Seite der Antenne und der Buchse J1 (rechts).*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `guard100_base.stl` | 1 | Boden mit dem Kragen für den Stecker J2 und der Öffnung für den Kühlkörper. |
| `guard100_lid.stl` | 1 | Deckel mit den Rastnasen, den Stiften zum Niederhalten der Platine, dem Lichtschacht, den Öffnungen an den Programmierpads und den Lüftungsschlitzen. |
| `guard100_clip.stl` | 3 | Federklammer. Sie greift um Kühlkörper, Boden und Deckel und drückt den Kühlkörper an das Wärmeleitpad. |

Weitere Teile: 1 Kühlkörper 25 × 80 × 20 mm mit Aussparung und Taschen (siehe unten); Wärmeleitpad, 1,0 mm dick, weich, mindestens 3 W/mK.

## Eigenschaften dieser Fassung der Platine

**Änderung vom 29.12.2026:** Einige Stifte des Deckels, die die Platine niederhalten, sind versetzt oder dünner, weil sie zu nah an Bauteilen der Platine standen. Der Boden ist unverändert. Diese Ausführung ist im 3D-Modell geprüft und noch nicht gedruckt.

- **Stecker J2 (XUNPU TYPE-C-978-WFRP24):** ein geschlossener Kragen, der mit dem Boden ein Stück bildet, umfasst die Blechhülse des Steckers. Er leitet Kräfte vom Kabel in das Gehäuse und entlastet die Lötstellen. Der Kragen allein hält etwa 4 N am Kabelende aus (berechnet). 7,5 mm des Steckers sind frei; mindestens 6,55 mm sind nötig (Zeichnung GCT USB4155).
- **Buchse J1 (Hirose CX90B2-24P):** die Vorderkante der Buchse liegt 0,7 mm hinter der Stirnfläche des Gehäuses (zulässig: 1,85 mm, Zeichnung GCT USB4105). Das Gehäuse des Kabelsteckers bleibt ganz außen, seine Größe ist deshalb nicht begrenzt.
- **Antenne:** die Antenne des ESP-Moduls liegt in einer Nase an der Längsseite, die nur aus Kunststoff besteht. Der Luftspalt ist seitlich und vorn 1,5 mm, oben 1,2 mm und unten 2,8 mm groß.
- **Programmierpads TP1 bis TP6:** 6 Löcher mit 1,7 mm Durchmesser im Deckel, Raster 2,54 mm, für Federkontakte bis etwa 1,5 mm. Ein vertiefter Pfeil markiert das erste Loch (GND); danach folgen 3V3, EN, IO9, RX und TX.
- **LED1:** ein Lichtschacht mit 1,8 mm Bohrung reicht vom Deckel bis 0,4 mm über die LED.
- **Lüftung:** 14 Schlitze mit 1,4 mm Breite im Deckel.
- **Beschriftung (vertieft, 0,6 mm):** `GUARD 100` / `MAX 20V` auf dem Deckel.

Außenmaße: 84,9 × 40,2 × 31,1 mm (Länge × Breite × Höhe) ohne den Stecker, mit Kühlkörper und Klammern. Neben der Antennennase ist das Gehäuse 34,1 mm breit (38,6 mm an den Klammern). Die Platine misst 80 × 30 × 1,0 mm.

## Kühlkörper und Wärmeleitpad

Der Kühlkörper liegt an der Unterseite der Platine und bleibt außen frei. Er ist kein Kaufteil; die Aussparung und die Taschen müssen gefräst werden. Koordinaten in mm, Platine von oben gesehen, Ursprung an der Platinenecke bei der Buchse J1 (x längs, y quer, die Antenne liegt bei y = 30).

| Merkmal | x | y | Hinweis |
|---|---|---|---|
| Umriss | 0 bis 80 | 0 bis 25 | Höhe 20 mm |
| Aussparung | 28,9 bis 72,1 | 15 bis 25 | über die ganze Höhe; hält das Metall 15 mm von der Antenne entfernt |
| Tasche an J1 | 0 bis 8,6 | 9,5 bis 20,5 | mindestens 0,5 mm tief, für die Laschen der Buchse |
| Tasche an J2 | 76,5 bis 80 | 9,8 bis 20,2 | mindestens 1,0 mm tief, für die Laschen des Steckers |
| Schlitz im Wärmeleitpad | 8,6 bis 76,9 | 11,3 bis 19,4 | kein Wärmeleitpad über den USB-Paaren, es würde deren Impedanz verändern |

Der Kühlkörper darf das Kupfer der Platine nicht berühren. Die Klammern sind für ein auf 0,85 mm gedrücktes Pad ausgelegt und bringen zusammen etwa 39 N auf (berechnet).

## Druckstand

| Datei | Druckstand |
|---|---|
| `guard100_base.stl` | Entwurf |
| `guard100_lid.stl` | Entwurf |
| `guard100_clip.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Der Kühlkörper bleibt außen frei. Mit dem Gehäuse liegt die berechnete Grenze für 5 A dauernd bei etwa 36 °C Umgebungstemperatur, unter ungünstigen Bedingungen bei etwa 27 °C. Diese Werte gelten für die Platine allein. Bis die Steckverbinder gemessen sind, schaltet die Firmware bei einem Dauerstrom von etwa 4,0 bis 4,4 A und 25 °C ab (gerechnet); ein Dauerstrom von 5 A ist deshalb nicht zugesichert. Die Klammern verdecken einen kleinen Teil des Kühlkörpers; das kostet etwa 1 K und ist eingerechnet. Im warmen Betrieb verlieren die Klammern mit der Zeit einen Teil ihres Drucks. Gemessen wurde keine Temperatur.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet: die Steckverbinder können bis 70 °C warm werden, und PLA wird bei dieser Temperatur weich.
- Düse 0,4 mm, Schichthöhe 0,2 mm, erste Schicht 0,25 mm. Die waagerechten Flächen liegen auf Schichtgrenzen.
- Der Boden wird flach auf dem Druckbett gedruckt, der Deckel mit seiner äußeren Deckfläche auf dem Druckbett, die Klammern auf der Seite liegend. Die STL-Dateien liegen bereits in dieser Lage.
- Die Teile sind für den Druck ohne Stützstrukturen ausgelegt. Der Kragen für den Stecker enthält eine Brücke von etwa 6 mm.

## Zusammenbau

1. Die Platine wird von der Buchsenseite leicht schräg in den Boden geschoben. Der Stecker J2 geht dabei durch den Kragen des Bodens. Danach wird das Ende mit der Buchse auf den Boden abgesenkt.
2. Der Deckel wird von oben aufgesetzt und angedrückt, bis er an beiden Längsseiten einrastet.
3. Das Wärmeleitpad wird zugeschnitten und auf den Kühlkörper gelegt. Der Kühlkörper wird von unten in die Öffnung des Bodens gesetzt.
4. Die 3 Klammern werden von der Rippenseite aufgeschoben, bis sie über die Kanten des Deckels rasten, je eine an jedem Paar Aussparungen im Deckel.

Zum Öffnen werden zuerst die Klammern abgenommen. Danach wird der Deckel mit dem Fingernagel oder einem flachen Werkzeug an der Aussparung in seiner Unterkante angehoben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`guard100.scad` enthält die Maße dieser Platine. Die Datei braucht `guard_lib.scad` (gemeinsame Elemente der Guard-Gehäuse) und `gehaeuse_lib.scad` (Grundformen und Beschriftung) im selben Ordner. Die Variable `part` wählt das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `guard100_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `guard100_lid.stl` |
| `"clip"` | Klammer (in Drucklage) | `guard100_clip.stl` |

Die Vorgabe `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. In `guard_lib.scad` stellt `snap_h` die Stärke der Rastverbindung ein und `c_y` das seitliche Spiel der Platine.

```
openscad -o guard100_base.stl -D "part=\"base\"" guard100.scad
openscad -o guard100_lid.stl -D "part=\"lid\"" guard100.scad
openscad -o guard100_clip.stl -D "part=\"clip\"" guard100.scad
```

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden, Deckel und Klammern wurden mit allen Bauteilkörpern in ihren Höchstmaßen verglichen: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse beträgt 0,40 mm, ohne die Steckverbinder.
- Buchse und Stecker wurden mit den Nennmaßen und den Höchstmaßen aus den Zeichnungen der Hersteller geprüft.
- Das Einschieben der Platine in den Boden wurde in 7 Stellungen geprüft.

</details>

## Bekannte Einschränkungen

- Der Sitz der Rastverbindung und des Kragens ist nicht bestätigt.
- Die Maße der Bauteile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die Bauteilkörper stammen aus den Plandaten und den Datenblättern, nicht aus dem 3D-Export der fertigen Platine.
- Der Guard mit Kühlkörper ist schwer für einen Stecker. Er sollte aufliegen. An einem Gerät mit niedrig liegender USB-C-Buchse passt er nur mit dem Kühlkörper nach oben.
- Am Kabel darf nicht seitlich gezogen werden. Kräfte über dem für den Kragen genannten Wert wirken auf die Lötstellen des Steckers.
- Espressif empfiehlt 15 mm Freiraum um die Antenne. Ein Zwischenstecker dieser Größe kann das nicht einhalten. Die WLAN-Reichweite wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
