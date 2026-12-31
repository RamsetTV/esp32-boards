<a name="enclosure-for-the-usb-c-smart-plug-240-v12" id="enclosure-for-the-usb-c-smart-plug-240-v12"></a>

# Enclosure for the USB-C Smart Plug 240 V1.2.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [USB-C Smart Plug 240 V1.2.1](../README.md). The enclosure is flat and consists of a tray, a plate, a lid and a grille. The tray holds the heatsinks and the fan, the plate lies between the heatsinks and the board, and the lid closes the enclosure. The parts snap together; no screws are needed.

**A fan of 30 × 30 mm with three wires is required for the full current,** see the [list of parts](../README.md#heatsinks-and-fan).

**Status: design.** The enclosure is checked on the computer, with the 3D model. It has not been printed yet. All temperatures are calculated, not measured.

<p>
  <img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_assembled.png" alt="Closed enclosure of the USB-C Smart Plug 240 V1.2.1, seen from the plug" width="49%">
  <img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_rear.png" alt="Closed enclosure of the USB-C Smart Plug 240 V1.2.1, seen from the receptacle, with the grille of the fan" width="49%">
</p>

*3D view of the design, not a photo: seen from the plug (left) and from the receptacle (right). Rendered from the STL files of this folder; board, connectors and fan are shown as simple bodies.*

<img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_3d.png" alt="Enclosure of the USB-C Smart Plug 240 V1.2.1 with the lid and the grille lifted" width="640">

*Lid and grille lifted.*

<img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_table.png" alt="Enclosure of the USB-C Smart Plug 240 V1.2.1 on a table with a cable" width="640">

*On a table, with a cable plug above the grille.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `smart_plug_240_tray.stl` | 1 | Tray with the collar for the plug J2, the lower half of the opening for the receptacle J1, the rests for the heatsinks and the bay for the fan. |
| `smart_plug_240_plate.stl` | 1 | Plate between the heatsinks and the board, with windows for the thermal pads and for the wires of the fan. |
| `smart_plug_240_lid.stl` | 1 | Lid with the snap ridges, the pins that hold the board down, the light shaft, the openings at the programming pads and the ventilation slots. |
| `smart_plug_240_grille.stl` | 1 | Grille above the fan. |

Further parts: 5 heatsinks 14 × 14 × 10 mm, 2 heatsinks 8.8 × 8.8 × 5 mm, thermal pads with a thickness of 1.5 mm, a fan of 30 × 30 mm with a thickness of 6.5 or 7.5 mm, and soft foam below the fan (2 mm for the thinner fan, 1 mm for the thicker one). See the [list with sources](../README.md#heatsinks-and-fan).

## Properties of this board revision

- **Plug J2 (GCT USB4155-03-C):** a closed collar in one piece with the tray surrounds the metal shell of the plug. It takes forces from the cable into the enclosure and relieves the solder joints. The collar alone withstands about 15 N at the cable end (calculated). 7.5 mm of the plug are free; at least 6.55 mm are required (GCT drawing USB4155).
- **Receptacle J1 (Hirose CX90B2-24P):** the opening encloses the metal shell of the receptacle with a clearance of 0.2 mm all round. The lower half lies in the tray, the upper half in the lid. A shallow recess around it takes the housing of the cable plug.
- **Fan bay:** the fan lies in front of the receptacle, below the cable. The grille ends below cable plugs with a height of up to 8 mm.
- **Antenna:** the antenna of the ESP module lies in a nose on the long side that consists only of plastic. The heatsinks are more than 15 mm away.
- **Programming pads TP1 to TP6:** 6 holes with a diameter of 1.7 mm in the lid, pitch 2.54 mm, for spring contacts up to about 1.5 mm. Each hole continues as a shaft down to the board. An engraved arrow marks the first hole (GND); then follow 3V3, EN, IO9, RX and TX.
- **LED1:** a light shaft with a bore of 1.8 mm reaches from the lid down to the LED.
- **Ventilation of the board:** slots with a width of 0.8 mm in the lid; this is narrower than the wire of a common paper clip (about 1 mm).
- **Markings (engraved, 0.6 mm deep):** `SMART PLUG 240` / `20V 5A` on the lid. This is the range as delivered. The board of this revision still shows `MAX 48V`: this is the highest voltage it was designed for, not a release, and the print on the board can only be changed with a new revision.

Outer dimensions: 118.9 × 41.5 × 18.4 mm (length × width × height) without the plug. The board measures 80 × 30 × 1.0 mm.

## Air and heat

The fan draws the air in from above through the grille and blows it into the tray. The air flows below the board to the heatsinks, passes between their pins and leaves through 20 slots in the long side that faces away from the antenna. The warm air does not reach the connectors. The grille and these slots must stay free.

The permitted continuous current for the ambient temperature is in the [table of the board](../README.md#continuous-current). All values are calculated with a coarse model, not measured. A thick cable plug covers a part of the grille; according to the calculation this costs about 0.1 A.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA and PETG are not suitable: the connectors may reach up to 70 °C (calculated). PLA softens from about 55 °C, PETG from about 70 °C.
- Nozzle 0.4 mm, layer height 0.2 mm, first layer 0.25 mm.
- The tray, the plate and the grille are printed flat, the lid with its outer top face on the print bed. The STL files are already in this orientation.
- The parts are designed for printing without support structures. The slicer reported no warning.

| File | Print status |
|---|---|
| `smart_plug_240_tray.stl` | Design |
| `smart_plug_240_plate.stl` | Design |
| `smart_plug_240_lid.stl` | Design |
| `smart_plug_240_grille.stl` | Design |

## Assembly

1. The seven heatsinks are laid into the tray with their pins facing down: the five large ones on the side with the slots, the two small ones next to the connectors.
2. The plate is laid on top. The protective films are removed from the thermal pads. The pieces of 13 × 8 mm are placed in the five large windows of the plate, the pieces of 7.8 × 7.8 mm in the two small ones; the piece at the plug is shortened to 7.2 mm.
3. The foam and the fan are laid into the bay. The side with the struts, which is the outlet, faces the floor. The wires of the Sunon fan are extended to about 120 mm first. They are led below the end wall and through the guides in the tray to the window of the plate near J3.
4. The wires are put into J3 from below: `+` (red), `-` (black) and `T` (yellow). They are soldered on the top side, and their ends are cut to at most 1.5 mm.
5. The end of the board with the receptacle is held about 2 degrees higher, and the plug J2 is slid through the collar of the tray. Then the end with the receptacle is lowered into the lower half of its opening. The excess length of the wires is laid beside the small heatsinks, not above them.
6. The lid is placed on from above and pressed down until it snaps in on both long sides. It presses the board onto the plate, and the plate sets the distance of 1.25 mm between the board and the heatsinks. The pads of 1.5 mm are pressed by about 0.25 mm.
7. The grille is slid with its tongues below the end wall and pressed down at the outer end until it snaps in.

To open the enclosure, the lid is lifted with a fingernail or a flat tool at the recess in its lower edge.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`smart_plug_240_flat.scad` contains the dimensions of this board. It requires `smart_plug_flat_lib.scad` (tray, plate and grille), `smart_plug_lib.scad` (common elements), `gehaeuse_lib.scad` (basic shapes and markings) and `rahmen_lib.scad` (closed frames around the connectors) in the same folder. The variable `part` selects the part: `"tray"`, `"plate"`, `"lid"` or `"grille"`, each in print orientation.

```
openscad -o smart_plug_240_tray.stl -D "part=\"tray\"" smart_plug_240_flat.scad
openscad -o smart_plug_240_plate.stl -D "part=\"plate\"" smart_plug_240_flat.scad
openscad -o smart_plug_240_lid.stl -D "part=\"lid\"" smart_plug_240_flat.scad
openscad -o smart_plug_240_grille.stl -D "part=\"grille\"" smart_plug_240_flat.scad
```

</details>

<a name="checks-of-the-design" id="checks-of-the-design"></a>

<details>
<summary><b>Checks of the design</b></summary>

- All four parts were checked against all part bodies with their maximum dimensions: no part touches the enclosure. The smallest gap between a part and the enclosure is 0.38 mm, without the connectors.
- The receptacle and the plug were checked with their nominal and their maximum dimensions from the drawings of the manufacturers.
- The heatsinks and both fans were checked with their maximum dimensions.
- The insertion of the board was checked in 20 positions with nominal dimensions, tilted and while it is lowered. The lid was checked while it is put on.

</details>

## Known limitations

- The fit of the snap connections, of the collar and of the grille is not confirmed. The clearance of 0.2 mm around the receptacle is a nominal value.
- The dimensions of the parts are taken from the board data and the datasheets. They were not measured on a board.
- The enclosure should rest on a surface, so that its weight does not hang on the plug.
- The cable must not be pulled sideways. Forces above the value stated for the collar act on the solder joints of the plug.
- Espressif recommends 15 mm of free space around the antenna. An adapter of this size cannot provide it. The Wi-Fi range was not measured.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-usb-c-smart-plug-240-v12" id="gehäuse-für-den-usb-c-smart-plug-240-v12"></a>

# Gehäuse für den USB-C Smart Plug 240 V1.2.1

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [USB-C Smart Plug 240 V1.2.1](../README.md#deutsch). Das Gehäuse ist flach und besteht aus einer Wanne, einer Zwischenplatte, einem Deckel und einem Gitter. Die Wanne trägt die Kühlkörper und den Lüfter, die Zwischenplatte liegt zwischen Kühlkörpern und Platine, der Deckel schließt das Gehäuse. Die Teile rasten ineinander; Schrauben sind nicht nötig.

**Für den vollen Strom ist ein Lüfter von 30 × 30 mm mit drei Drähten nötig,** siehe die [Teileliste](../README.md#kühlkörper-und-lüfter).

**Status: Entwurf.** Das Gehäuse ist am Computer mit dem 3D-Modell geprüft. Es ist noch nicht gedruckt. Alle Temperaturen sind gerechnet, nicht gemessen.

<p>
  <img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_assembled.png" alt="Geschlossenes Gehäuse, USB-C Smart Plug 240 V1.2.1, vom Stecker aus gesehen" width="49%">
  <img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_rear.png" alt="Geschlossenes Gehäuse, USB-C Smart Plug 240 V1.2.1, von der Buchse aus gesehen, mit dem Gitter des Lüfters" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: vom Stecker aus (links) und von der Buchse aus (rechts). Gerendert aus den STL-Dateien dieses Ordners; Platine, Steckverbinder und Lüfter sind als einfache Körper dargestellt.*

<img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_3d.png" alt="Gehäuse des USB-C Smart Plug 240 V1.2.1 mit abgehobenem Deckel und Gitter" width="640">

*Deckel und Gitter abgehoben.*

<img src="USB-C-Smart-Plug-240_V1.2.1_enclosure_table.png" alt="Gehäuse des USB-C Smart Plug 240 V1.2.1 auf einem Tisch mit Kabel" width="640">

*Auf einem Tisch, mit einem Kabelstecker über dem Gitter.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `smart_plug_240_tray.stl` | 1 | Wanne mit dem Kragen für den Stecker J2, der unteren Hälfte der Öffnung für die Buchse J1, den Auflagen für die Kühlkörper und dem Fach für den Lüfter. |
| `smart_plug_240_plate.stl` | 1 | Zwischenplatte zwischen Kühlkörpern und Platine, mit Fenstern für die Wärmeleitpads und die Drähte des Lüfters. |
| `smart_plug_240_lid.stl` | 1 | Deckel mit den Rastnasen, den Stiften zum Niederhalten der Platine, dem Lichtschacht, den Öffnungen an den Programmierpads und den Lüftungsschlitzen. |
| `smart_plug_240_grille.stl` | 1 | Gitter über dem Lüfter. |

Weitere Teile: 5 Kühlkörper 14 × 14 × 10 mm, 2 Kühlkörper 8,8 × 8,8 × 5 mm, Wärmeleitpads mit 1,5 mm Dicke, ein Lüfter von 30 × 30 mm mit 6,5 oder 7,5 mm Dicke und weicher Schaumstoff unter dem Lüfter (2 mm beim dünneren, 1 mm beim dickeren). Siehe die [Liste mit Bezugsquellen](../README.md#kühlkörper-und-lüfter).

## Eigenschaften dieser Fassung der Platine

- **Stecker J2 (GCT USB4155-03-C):** Ein geschlossener Kragen, der mit der Wanne ein Stück bildet, umfasst die Blechhülse des Steckers. Er leitet Kräfte vom Kabel in das Gehäuse und entlastet die Lötstellen. Der Kragen allein hält etwa 15 N am Kabelende aus (gerechnet). 7,5 mm des Steckers sind frei; mindestens 6,55 mm sind nötig (Zeichnung GCT USB4155).
- **Buchse J1 (Hirose CX90B2-24P):** Die Öffnung umschließt die Blechhülse der Buchse rundum mit 0,2 mm Luft. Die untere Hälfte liegt in der Wanne, die obere im Deckel. Eine flache Mulde darum nimmt den Griff des Kabelsteckers auf.
- **Lüfterfach:** Der Lüfter liegt vor der Buchse, unter dem Kabel. Das Gitter endet unterhalb von Kabelsteckern mit bis zu 8 mm Höhe.
- **Antenne:** Die Antenne des ESP-Moduls liegt in einer Nase an der Längsseite, die nur aus Kunststoff besteht. Die Kühlkörper sind mehr als 15 mm entfernt.
- **Programmierpads TP1 bis TP6:** 6 Löcher mit 1,7 mm Durchmesser im Deckel, Raster 2,54 mm, für Federkontakte bis etwa 1,5 mm. Jedes Loch setzt sich als Schacht bis zur Platine fort. Ein vertiefter Pfeil markiert das erste Loch (GND); danach folgen 3V3, EN, IO9, RX und TX.
- **LED1:** Ein Lichtschacht mit 1,8 mm Bohrung reicht vom Deckel bis zur LED.
- **Lüftung der Platine:** Schlitze mit 0,8 mm Breite im Deckel; das ist schmaler als der Draht einer üblichen Büroklammer (etwa 1 mm).
- **Beschriftung (vertieft, 0,6 mm):** `SMART PLUG 240` / `20V 5A` auf dem Deckel. Das ist der Bereich im Lieferzustand. Die Platine dieser Fassung zeigt noch `MAX 48V`: Das ist die höchste Spannung, für die sie ausgelegt wurde, keine Freigabe, und der Aufdruck auf der Platine lässt sich erst mit einer neuen Fassung ändern.

Außenmaße: 118,9 × 41,5 × 18,4 mm (Länge × Breite × Höhe) ohne den Stecker. Die Platine misst 80 × 30 × 1,0 mm.

## Luft und Wärme

Der Lüfter saugt die Luft von oben durch das Gitter an und bläst sie in die Wanne. Die Luft strömt unter der Platine zu den Kühlkörpern, zwischen ihren Stiften hindurch und durch 20 Schlitze an der Längsseite hinaus, die der Antenne abgewandt ist. Die warme Luft erreicht die Steckverbinder nicht. Das Gitter und diese Schlitze müssen frei bleiben.

Den zulässigen Dauerstrom zur Umgebungstemperatur nennt die [Tabelle der Platine](../README.md#dauerstrom). Alle Werte sind mit einem groben Modell gerechnet, nicht gemessen. Ein dicker Kabelstecker verdeckt einen Teil des Gitters; nach der Rechnung kostet das etwa 0,1 A.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA und PETG sind nicht geeignet: Die Steckverbinder können bis 70 °C warm werden (gerechnet). PLA wird ab etwa 55 °C weich, PETG ab etwa 70 °C.
- Düse 0,4 mm, Schichthöhe 0,2 mm, erste Schicht 0,25 mm.
- Wanne, Zwischenplatte und Gitter werden flach gedruckt, der Deckel mit seiner äußeren Deckfläche auf dem Druckbett. Die STL-Dateien liegen bereits in dieser Lage.
- Die Teile sind für den Druck ohne Stützstrukturen ausgelegt. Der Slicer meldete keine Warnung.

| Datei | Druckstand |
|---|---|
| `smart_plug_240_tray.stl` | Entwurf |
| `smart_plug_240_plate.stl` | Entwurf |
| `smart_plug_240_lid.stl` | Entwurf |
| `smart_plug_240_grille.stl` | Entwurf |

## Zusammenbau

1. Die sieben Kühlkörper werden mit den Stiften nach unten in die Wanne gelegt: die fünf großen auf der Seite mit den Schlitzen, die beiden kleinen neben den Steckverbindern.
2. Die Zwischenplatte wird daraufgelegt. Die Schutzfolien werden von den Wärmeleitpads abgezogen. Die Stücke von 13 × 8 mm kommen in die fünf großen Fenster der Platte, die Stücke von 7,8 × 7,8 mm in die beiden kleinen; das Stück am Stecker wird auf 7,2 mm gekürzt.
3. Schaumstoff und Lüfter werden in das Fach gelegt. Die Seite mit den Streben, also der Auslass, zeigt zum Boden. Die Drähte des Lüfters von Sunon werden vorher auf etwa 120 mm verlängert. Sie laufen unter der Stirnwand hindurch und durch die Führungen in der Wanne zum Fenster der Platte bei J3.
4. Die Drähte werden von unten in J3 gesteckt: `+` (rot), `-` (schwarz) und `T` (gelb). Gelötet wird auf der Oberseite; die Enden werden auf höchstens 1,5 mm gekürzt.
5. Das Ende der Platine mit der Buchse wird etwa 2 Grad höher gehalten und der Stecker J2 durch den Kragen der Wanne geschoben. Danach wird das Ende mit der Buchse in die untere Hälfte seiner Öffnung abgesenkt. Die überzählige Länge der Drähte liegt neben den kleinen Kühlkörpern, nicht darüber.
6. Der Deckel wird von oben aufgesetzt und angedrückt, bis er an beiden Längsseiten einrastet. Er drückt die Platine auf die Zwischenplatte, und diese gibt den Abstand von 1,25 mm zwischen Platine und Kühlkörpern vor. Die Pads von 1,5 mm werden um etwa 0,25 mm gedrückt.
7. Das Gitter wird mit seinen Zungen unter die Stirnwand geschoben und am äußeren Ende angedrückt, bis es einrastet.

Zum Öffnen wird der Deckel mit dem Fingernagel oder einem flachen Werkzeug an der Aussparung in seiner Unterkante angehoben.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`smart_plug_240_flat.scad` enthält die Maße dieser Platine. Die Datei braucht `smart_plug_flat_lib.scad` (Wanne, Zwischenplatte und Gitter), `smart_plug_lib.scad` (gemeinsame Elemente), `gehaeuse_lib.scad` (Grundformen und Beschriftung) und `rahmen_lib.scad` (geschlossene Rahmen um die Anschlüsse) im selben Ordner. Die Variable `part` wählt das Teil: `"tray"`, `"plate"`, `"lid"` oder `"grille"`, jeweils in Drucklage. Die Befehle stehen im englischen Teil.

</details>

<a name="prüfungen-des-entwurfs" id="prüfungen-des-entwurfs"></a>

<details>
<summary><b>Prüfungen des Entwurfs</b></summary>

- Alle vier Teile wurden mit allen Bauteilkörpern in ihren Höchstmaßen verglichen: Kein Bauteil berührt das Gehäuse. Der kleinste Abstand zwischen einem Bauteil und dem Gehäuse beträgt 0,38 mm, ohne die Steckverbinder.
- Buchse und Stecker wurden mit den Nennmaßen und den Höchstmaßen aus den Zeichnungen der Hersteller geprüft.
- Die Kühlkörper und beide Lüfter wurden mit ihren Höchstmaßen geprüft.
- Das Einsetzen der Platine wurde in 20 Stellungen mit Nennmaßen geprüft, schräg und beim Absenken. Der Deckel wurde beim Aufsetzen geprüft.

</details>

## Bekannte Einschränkungen

- Der Sitz der Rastverbindungen, des Kragens und des Gitters ist nicht bestätigt. Die 0,2 mm Luft um die Buchse sind ein Nennmaß.
- Die Maße der Bauteile stammen aus den Platinendaten und den Datenblättern. Sie wurden nicht an einer Platine gemessen.
- Das Gehäuse sollte aufliegen, damit sein Gewicht nicht am Stecker hängt.
- Am Kabel darf nicht seitlich gezogen werden. Kräfte über dem für den Kragen genannten Wert wirken auf die Lötstellen des Steckers.
- Espressif empfiehlt 15 mm Freiraum um die Antenne. Ein Zwischenstecker dieser Größe kann das nicht einhalten. Die WLAN-Reichweite wurde nicht gemessen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
