<a name="enclosure-for-the-usb-c-smart-plug-60-eco-v12" id="enclosure-for-the-usb-c-smart-plug-60-eco-v12"></a>

# Enclosure for the USB-C Smart Plug 60 ECO V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [USB-C Smart Plug 60 ECO V1.2.0](../README.md). The enclosure consists of a base and a lid. The board lies between the base and the lid. The parts snap together; no screws are needed.

**Status: design.** The enclosure was only checked on the computer, with the 3D model.

<p>
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled.png" alt="Board in the enclosure of the USB-C Smart Plug 60 ECO V1.2.0, lid semi-transparent" width="49%">
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled_closed.png" alt="Closed enclosure of the USB-C Smart Plug 60 ECO V1.2.0, seen from the side of the plug" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, seen from the side of the plug (right). Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_3d.png" alt="Exploded view of the enclosure for the USB-C Smart Plug 60 ECO V1.2.0" width="640">

*Exploded view: lid, board with parts and base. Rendered from the STL files of this folder; board and parts are shown as simple bodies.*

<p>
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_top.png" alt="Assembled enclosure of the USB-C Smart Plug 60 ECO V1.2.0, lid side with the plug" width="49%">
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_rear.png" alt="Assembled enclosure of the USB-C Smart Plug 60 ECO V1.2.0, side of the antenna and the receptacle" width="49%">
</p>

*Assembled: lid side with the plug J2 (left), side of the antenna and the receptacle J1 (right).*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `smart_plug_60_eco_base.stl` | 1 | Base with the collar for the plug J2, the support ribs and the openings at the programming pads. |
| `smart_plug_60_eco_lid.stl` | 1 | Lid with the snap ridges, the pins that hold the board down, the light shaft and the ventilation slots. |

No further parts are needed.

## Properties of this board revision

**The opening for the receptacle encloses its metal shell.** The lower half of the oval is in the base and the upper half is in the lid; the clearance is 0.2 mm all round. The joint between base and lid lies at the middle of the shell. The enclosure was checked in the 3D model and has not been printed yet.

- **Plug J2 (XUNPU TYPE-C-978-WFRP24):** a closed collar in one piece with the base surrounds the metal shell of the plug. It takes forces from the cable into the enclosure and relieves the solder joints. The collar alone withstands about 5 N at the cable end (calculated). 7.5 mm of the plug are free; at least 6.55 mm are required (GCT drawing USB4155).
- **Receptacle J1 (GCT USB4105-GF-A-120):** the receptacle lies in the middle of a recess in the end face. The recess is a rectangle with rounded corners, 12.8 × 6.8 mm and 0.3 mm deep, with a chamfered edge. At the top it is open towards the face of the lid, because the enclosure is not high enough for a closed edge. The face of the receptacle lies 0.9 mm behind the bottom of the recess and 1.2 mm behind the end face (permitted: 1.85 mm, GCT drawing USB4105). A cable plug with the largest housing according to the USB Type-C specification (12.35 × 6.5 mm) fits into the recess. A larger housing stays in front of the end face and can still be plugged in completely.
- **Antenna:** the antenna of the ESP module lies in a nose on the long side that consists only of plastic. Around the nose a tongue of the base reaches 0.8 mm into the lid, so that the joint is closed. The air gap is at least 1.5 mm at the sides and in front, 1.3 mm above and 1.6 mm below.
- **Programming pads TP1 to TP6:** 6 holes with a diameter of 1.7 mm in the base, pitch 2.54 mm, for spring contacts up to about 1.5 mm. An engraved arrow marks the first hole (GND); then follow 3V3, EN, IO9, RX and TX.
- **LED1:** a light shaft with a bore of 1.8 mm reaches from the lid down to 0.4 mm above the LED.
- **Ventilation:** 11 slots with a width of 1.4 mm in the lid.
- **Markings (engraved, 0.6 mm deep):** `PLUG 60 ECO` / `MAX 20V 3A` on the lid.

Outer dimensions: 78.9 × 29.5 × 7.8 mm (length × width × height) without the plug. Beside the antenna nose the enclosure is 22.1 mm wide. The board measures 74 × 18 × 1.0 mm.

## Print status

| File | Print status |
|---|---|
| `smart_plug_60_eco_base.stl` | Design |
| `smart_plug_60_eco_lid.stl` | Design |

No file in this folder is verified by a print.

## Heat

The base lies 0.6 mm below the board, so that it takes over the heat of the board. A simple model gives a thermal resistance to the room that is about 20 % higher than for the board lying free, with common cables connected. The ventilation slots are not included in this value. The continuous current in the enclosure is therefore lower than for the board lying free, see the [board description](../README.md). No temperature was measured.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable: the connectors may reach up to 70 °C, and PLA softens at that temperature.
- Nozzle 0.4 mm, layer height 0.2 mm, first layer 0.25 mm. The horizontal faces lie on layer boundaries.
- The base is printed flat on the print bed, the lid with its outer top face on the print bed. The STL files are already in this orientation.
- The parts are designed for printing without support structures. The collar for the plug contains a bridge of about 6 mm.

## Assembly

1. The end of the board with the receptacle is held about 2 degrees higher, and the plug J2 is slid through the collar of the base. The receptacle passes above the end wall. Then the end with the receptacle is lowered straight into the lower half of its opening.
2. The lid is placed on from above and pressed down until it snaps in on both long sides.

To open the enclosure, the lid is lifted with a fingernail or a flat tool at the recess in the lower edge of the lid.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`smart_plug_60_eco.scad` contains the dimensions of this board. It requires `smart_plug_lib.scad` (common elements of the Smart Plug enclosures), `gehaeuse_lib.scad` (basic shapes and markings) and `rahmen_lib.scad` (closed frames around the connectors) in the same folder. The variable `part` selects the part:

| Value of `part` | Part | File |
|---|---|---|
| `"base"` | base | `smart_plug_60_eco_base.stl` |
| `"lid"` | lid (in print orientation) | `smart_plug_60_eco_lid.stl` |

The default `"all"` shows an overview and is not intended for printing. In `smart_plug_lib.scad`, `snap_h` sets the strength of the snap connection and `c_y` the clearance at the sides of the board.

```
openscad -o smart_plug_60_eco_base.stl -D "part=\"base\"" smart_plug_60_eco.scad
openscad -o smart_plug_60_eco_lid.stl -D "part=\"lid\"" smart_plug_60_eco.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- Base and lid were checked against all part bodies with their maximum dimensions: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.25 mm, without the connectors.
- The receptacle and the plug were checked with their nominal and their maximum dimensions from the drawings of the manufacturers.
- The recess at the receptacle was checked with a plug housing of 12.35 × 6.5 mm.
- The insertion of the board into the base was checked in 20 positions with nominal dimensions, tilted and while it is lowered.

</details>

## Known limitations

- The fit of the snap connection and of the collar is not confirmed.
- The clearance of 0.2 mm around the receptacle is a nominal value. It was not tried with a print.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
- The part bodies are taken from the design data and the datasheets, not from the 3D export of the finished board.
- The cable must not be pulled sideways. Forces above the value stated for the collar act on the solder joints of the plug.
- Espressif recommends 15 mm of free space around the antenna. An adapter of this size cannot provide it. The Wi-Fi range was not measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-usb-c-smart-plug-60-eco-v12" id="gehäuse-für-den-usb-c-smart-plug-60-eco-v12"></a>

# Gehäuse für den USB-C Smart Plug 60 ECO V1.2.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [USB-C Smart Plug 60 ECO V1.2.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden und einem Deckel. Die Platine liegt zwischen Boden und Deckel. Boden und Deckel rasten ineinander; Schrauben sind nicht nötig.

**Status: Entwurf.** Das Gehäuse ist nur am Computer geprüft, mit dem 3D-Modell.

<p>
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled.png" alt="Platine im Gehäuse, USB-C Smart Plug 60 ECO V1.2.0, Deckel halb durchsichtig" width="49%">
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, USB-C Smart Plug 60 ECO V1.2.0, von der Seite des Steckers" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, von der Seite des Steckers (rechts). Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_3d.png" alt="Explosionsansicht des Gehäuses für den USB-C Smart Plug 60 ECO V1.2.0" width="640">

*Explosionsansicht: Deckel, Platine mit Bauteilen und Boden. Gerendert aus den STL-Dateien dieses Ordners; Platine und Bauteile sind als einfache Körper dargestellt.*

<p>
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_top.png" alt="Zusammengebautes Gehäuse des USB-C Smart Plug 60 ECO V1.2.0, Deckelseite mit dem Stecker" width="49%">
  <img src="USB-C-Smart-Plug-60-ECO_V1.2.0_enclosure_rear.png" alt="Zusammengebautes Gehäuse des USB-C Smart Plug 60 ECO V1.2.0, Seite der Antenne und der Buchse" width="49%">
</p>

*Zusammengebaut: Deckelseite mit dem Stecker J2 (links), Seite der Antenne und der Buchse J1 (rechts).*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `smart_plug_60_eco_base.stl` | 1 | Boden mit dem Kragen für den Stecker J2, den Stützrippen und den Öffnungen an den Programmierpads. |
| `smart_plug_60_eco_lid.stl` | 1 | Deckel mit den Rastnasen, den Stiften zum Niederhalten der Platine, dem Lichtschacht und den Lüftungsschlitzen. |

Weitere Teile sind nicht nötig.

## Eigenschaften dieser Fassung der Platine

**Die Öffnung für die Buchse umschließt deren Blechhülse.** Die untere Hälfte des Ovals liegt im Boden, die obere im Deckel; rundum bleiben 0,2 mm Luft. Die Fuge zwischen Boden und Deckel liegt auf halber Höhe der Hülse. Das Gehäuse ist im 3D-Modell geprüft und noch nicht gedruckt.

- **Stecker J2 (XUNPU TYPE-C-978-WFRP24):** ein geschlossener Kragen, der mit dem Boden ein Stück bildet, umfasst die Blechhülse des Steckers. Er leitet Kräfte vom Kabel in das Gehäuse und entlastet die Lötstellen. Der Kragen allein hält etwa 5 N am Kabelende aus (berechnet). 7,5 mm des Steckers sind frei; mindestens 6,55 mm sind nötig (Zeichnung GCT USB4155).
- **Buchse J1 (GCT USB4105-GF-A-120):** die Buchse liegt in der Mitte einer Mulde in der Stirnfläche. Die Mulde ist ein Rechteck mit runden Ecken, 12,8 × 6,8 mm groß und 0,3 mm tief, mit gefaster Kante. Oben ist sie zur Deckfläche hin offen, weil das Gehäuse für einen geschlossenen Rand nicht hoch genug ist. Die Vorderkante der Buchse liegt 0,9 mm hinter dem Boden der Mulde und 1,2 mm hinter der Stirnfläche (zulässig: 1,85 mm, Zeichnung GCT USB4105). Ein Kabelstecker mit dem größten Griff nach der USB-Type-C-Spezifikation (12,35 × 6,5 mm) passt in die Mulde. Ein größerer Griff bleibt vor der Stirnfläche und lässt sich trotzdem ganz einstecken.
- **Antenne:** die Antenne des ESP-Moduls liegt in einer Nase an der Längsseite, die nur aus Kunststoff besteht. Rund um die Nase greift eine Zunge des Bodens 0,8 mm tief in den Deckel, so dass die Fuge geschlossen ist. Der Luftspalt ist seitlich und vorn mindestens 1,5 mm, oben 1,3 mm und unten 1,6 mm groß.
- **Programmierpads TP1 bis TP6:** 6 Löcher mit 1,7 mm Durchmesser im Boden, Raster 2,54 mm, für Federkontakte bis etwa 1,5 mm. Ein vertiefter Pfeil markiert das erste Loch (GND); danach folgen 3V3, EN, IO9, RX und TX.
- **LED1:** ein Lichtschacht mit 1,8 mm Bohrung reicht vom Deckel bis 0,4 mm über die LED.
- **Lüftung:** 11 Schlitze mit 1,4 mm Breite im Deckel.
- **Beschriftung (vertieft, 0,6 mm):** `PLUG 60 ECO` / `MAX 20V 3A` auf dem Deckel.

Außenmaße: 78,9 × 29,5 × 7,8 mm (Länge × Breite × Höhe) ohne den Stecker. Neben der Antennennase ist das Gehäuse 22,1 mm breit. Die Platine misst 74 × 18 × 1,0 mm.

## Druckstand

| Datei | Druckstand |
|---|---|
| `smart_plug_60_eco_base.stl` | Entwurf |
| `smart_plug_60_eco_lid.stl` | Entwurf |

Keine Datei in diesem Ordner ist durch einen Druck geprüft.

## Wärme

Der Boden liegt 0,6 mm unter der Platine, damit er deren Wärme aufnimmt. Ein einfaches Modell ergibt mit üblichen Kabeln einen Wärmewiderstand zum Raum, der etwa 20 % höher ist als bei der frei liegenden Platine. Die Lüftungsschlitze sind darin nicht eingerechnet. Der Dauerstrom ist im Gehäuse deshalb niedriger als bei der frei liegenden Platine, siehe die [Beschreibung der Platine](../README.md#deutsch). Gemessen wurde keine Temperatur.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet: die Steckverbinder können bis 70 °C warm werden, und PLA wird bei dieser Temperatur weich.
- Düse 0,4 mm, Schichthöhe 0,2 mm, erste Schicht 0,25 mm. Die waagerechten Flächen liegen auf Schichtgrenzen.
- Der Boden wird flach auf dem Druckbett gedruckt, der Deckel mit seiner äußeren Deckfläche auf dem Druckbett. Die STL-Dateien liegen bereits in dieser Lage.
- Die Teile sind für den Druck ohne Stützstrukturen ausgelegt. Der Kragen für den Stecker enthält eine Brücke von etwa 6 mm.

## Zusammenbau

1. Das Ende der Platine mit der Buchse wird etwa 2 Grad höher gehalten und der Stecker J2 durch den Kragen des Bodens geschoben. Die Buchse geht dabei über die Stirnwand hinweg. Danach wird das Ende mit der Buchse gerade in die untere Hälfte seiner Öffnung abgesenkt.
2. Der Deckel wird von oben aufgesetzt und angedrückt, bis er an beiden Längsseiten einrastet.

Zum Öffnen wird der Deckel mit dem Fingernagel oder einem flachen Werkzeug an der Aussparung in seiner Unterkante angehoben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`smart_plug_60_eco.scad` enthält die Maße dieser Platine. Die Datei braucht `smart_plug_lib.scad` (gemeinsame Elemente der Smart-Plug-Gehäuse), `gehaeuse_lib.scad` (Grundformen und Beschriftung) und `rahmen_lib.scad` (geschlossene Rahmen um die Anschlüsse) im selben Ordner. Die Variable `part` wählt das Teil:

| Wert von `part` | Teil | Datei |
|---|---|---|
| `"base"` | Boden | `smart_plug_60_eco_base.stl` |
| `"lid"` | Deckel (in Drucklage) | `smart_plug_60_eco_lid.stl` |

Die Vorgabe `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht. In `smart_plug_lib.scad` stellt `snap_h` die Stärke der Rastverbindung ein und `c_y` das seitliche Spiel der Platine.

```
openscad -o smart_plug_60_eco_base.stl -D "part=\"base\"" smart_plug_60_eco.scad
openscad -o smart_plug_60_eco_lid.stl -D "part=\"lid\"" smart_plug_60_eco.scad
```

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Boden und Deckel wurden mit allen Bauteilkörpern in ihren Höchstmaßen verglichen: kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse beträgt 0,25 mm, ohne die Steckverbinder.
- Buchse und Stecker wurden mit den Nennmaßen und den Höchstmaßen aus den Zeichnungen der Hersteller geprüft.
- Die Mulde an der Buchse wurde mit einem Steckergriff von 12,35 × 6,5 mm geprüft.
- Das Einsetzen der Platine in den Boden wurde in 20 Stellungen mit Nennmaßen geprüft, schräg und beim Absenken.

</details>

## Bekannte Einschränkungen

- Der Sitz der Rastverbindung und des Kragens ist nicht bestätigt.
- Die 0,2 mm Luft um die Buchse sind ein Nennmaß. Sie wurden nicht mit einem Druck erprobt.
- Die Maße der Bauteile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Die Bauteilkörper stammen aus den Plandaten und den Datenblättern, nicht aus dem 3D-Export der fertigen Platine.
- Am Kabel darf nicht seitlich gezogen werden. Kräfte über dem für den Kragen genannten Wert wirken auf die Lötstellen des Steckers.
- Espressif empfiehlt 15 mm Freiraum um die Antenne. Ein Zwischenstecker dieser Größe kann das nicht einhalten. Die WLAN-Reichweite wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
