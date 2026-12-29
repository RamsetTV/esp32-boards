<a name="enclosure-for-the-smart-hub-v10" id="enclosure-for-the-smart-hub-v10"></a>

# Enclosure for the Smart Hub V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files, the source files and the description for the 3D-printed enclosure for the [Smart Hub V1.0.0](../README.md). The enclosure consists of a base, a hood with a fan and a button plunger.

**Status: design.** The enclosure was only checked on the computer, with the 3D model.

<p>
  <img src="Smart-Hub_V1.0.0_enclosure_assembled.png" alt="Board in the enclosure of the Smart Hub V1.0.0, lid semi-transparent" width="49%">
  <img src="Smart-Hub_V1.0.0_enclosure_assembled_closed.png" alt="Closed enclosure of the Smart Hub V1.0.0, front with the four ports" width="49%">
</p>

*3D view of the design, not a photo: board in the enclosure with a semi-transparent lid (left) and closed, front with the four ports (right). The fan is not shown in the left picture. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<img src="Smart-Hub_V1.0.0_enclosure_exploded.png" alt="Exploded view of the enclosure for the Smart Hub V1.0.0" width="640">

*Exploded view: hood, plunger, fan, board and base. Rendered from the STL files of this folder; the board, the parts and the fan are shown as simple bodies.*

<p>
  <img src="Smart-Hub_V1.0.0_enclosure_front.png" alt="Assembled enclosure of the Smart Hub V1.0.0, front with the four ports" width="49%">
  <img src="Smart-Hub_V1.0.0_enclosure_rear.png" alt="Assembled enclosure of the Smart Hub V1.0.0, rear with PD IN, HOST and PROG" width="49%">
</p>

*Assembled: front with the ports 1 to 4 (left), rear with PROG, HOST and PD IN (right).*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `smart_hub_base.stl` | 1 | Base with standoffs, screw holes, air slots, marks for the feet and the lower halves of the openings for the receptacles |
| `smart_hub_base_deep.stl` | 1, only with heatsinks | Base that is 8 mm deeper, instead of `smart_hub_base.stl`; see "Deep base for heatsinks" |
| `smart_hub_lid.stl` | 1 | Hood with the fan grille, the air slots, the upper halves of the openings for the receptacles and the supports above the receptacles |
| `smart_hub_plunger.stl` | 1 | Plunger for the button BOOT |

Further parts: 1 fan 60 × 60 × 15 mm, 5 V, three wires; 4 fan screws (self-tapping, thread 5 mm, 10 mm long; the holes in the hood measure 5.4 mm); 4 socket head cap screws M3 × 16; 4 adhesive feet, 10 mm in diameter, at least 5 mm high.

## Air path

The fan sits in the hood and blows onto the middle of the board, where there are no parts. The air flows outwards over the four converters. One part leaves through slots in the side walls and in the rear wall. The other part flows through the gap of 3.6 mm at the left and right edge of the board, cools the bottom side and leaves through the slots in the base.

| Value | Calculated |
|---|---|
| Air flow with the Noctua NF-A6x15 5V | about 10 m³/h |
| Heat transfer, mean value of both sides | 27 to 32 W/m²K |
| Necessary for the released 2.3 A per port | about 18 W/m²K |
| Temperature rise of the air at full load | about 3 K |

These values are a rough estimate and have not been measured. If half of the openings are blocked, 23 to 27 W/m²K remain; this is enough for the 2.3 A released by the firmware.

- **The feet are necessary.** Without them the slots in the base are closed. The enclosure must not stand on a carpet or be covered.
- The fan has to be installed so that it blows into the enclosure. The arrow on the frame of the fan points to the board.

## Deep base for heatsinks

<img src="Smart-Hub_V1.0.0_enclosure_deep_base.png" alt="Deep base of the enclosure and board with nine heatsinks on the bottom side, seen from below" width="640">

*Deep base and board with nine heatsinks, seen from below. Rendered from the STL file; the board and the heatsinks are shown as simple bodies.*

The board has nine places for heatsinks on the bottom side, see the [page of the board](../README.md). `smart_hub_base_deep.stl` provides the space for them: 13 mm below the board instead of 5 mm, with 2.7 mm of air below heatsinks of 10 mm height. The hood and the plunger stay the same. The air enters through the gap at the left and right edge of the board, passes the heatsinks and leaves through four rows of slots in the base. Four screws M3 × 25 are needed instead of M3 × 16.

The deep base is only intended for the board with heatsinks. Without heatsinks it cools the bottom side less than the normal base. It does not release a higher current: the firmware stays at 2.3 A per port.

## Properties

- **Ports and rear receptacles:** each opening follows the outline of its receptacle with a gap of 0.2 mm. The lower half of the oval is in the base, the upper half in the hood; together they enclose the receptacle completely. The openings are made for the receptacles of this board: Hirose CX90B2-24P (ports 1 to 4, HOST and PD IN) and TYPE-C-31-M-12 (PROG). The joint between base and hood is also 0.2 mm wide, and ribs behind it largely close the view into the enclosure.
- **Plugs:** a recess around the openings, 10.3 mm high and 1.0 mm deep, and a pocket in front of each receptacle take the grip of the plug. In the 3D model a plug with a grip of 12.35 × 6.5 mm (largest size in the USB Type-C specification) can be inserted completely. Larger grips were not checked.
- **LEDs:** each LED has a round opening of 1.8 mm in the front wall, half in the base and half in the hood. A sloped face above the LED reflects the light forwards. A light material reflects more.
- **Buttons:** BOOT is pressed through the plunger in the lid, RESET with a thin pin through the hole beside it.
- **Antenna:** around the antenna of the ESP module there is only plastic. The metal hub of the fan is about 30 mm away.
- **Markings (engraved, 0.6 mm deep):** `1` to `4`, `PD IN` / `20V 5A`, `HOST`, `PROG`, `SMART HUB`, `BOOT`, `RESET`.

Outer dimensions: 111.6 × 105.6 × 38.6 mm (width × depth × height), without feet and plunger; 46.6 mm high with the deep base. The board measures 100 × 100 × 1.6 mm.

## Printing

- The enclosure is designed for ASA. ABS is also suitable. PLA is not suitable, because the board gets warm.
- Nozzle 0.4 mm, layer height 0.2 mm, first layer 0.25 mm.
- The base is printed flat, the hood with its top face on the print bed, the plunger standing on its collar. The STL files are already in this orientation.
- The parts are designed for printing without support structures.

## Assembly

1. The fan is screwed under the hood from the outside, with the cable towards the front left corner.
2. The plunger is inserted into the hood from below, with the collar towards the board.
3. The fan plug is connected to J4: ground at pin 1. This is the front end of the header, next to the markings `FAN 5V` and `-`. The cable is fixed so that it cannot touch the blades.
4. The board is placed on the standoffs of the base straight from above, so that the receptacles lie in the lower halves of the openings. The hood is then placed on top, also straight from above and without tilting.
5. The four M3 screws are screwed in from below. The feet are glued to the round marks.

<a name="openscad-source-files" id="openscad-source-files"></a>

<details>
<summary><b>OpenSCAD source files</b></summary>

`smart_hub.scad` contains the dimensions of this enclosure and requires `gehaeuse_lib.scad` and `rahmen_lib.scad` (openings around the receptacles) in the same folder. The variable `part` selects the part: `"base"`, `"base_deep"`, `"lid"` (print orientation) or `"plunger"`. The default `"all"` shows an overview and is not intended for printing.

```
openscad -o smart_hub_base.stl -D "part=\"base\"" smart_hub.scad
openscad -o smart_hub_base_deep.stl -D "part=\"base_deep\"" smart_hub.scad
openscad -o smart_hub_lid.stl -D "part=\"lid\"" smart_hub.scad
openscad -o smart_hub_plunger.stl -D "part=\"plunger\"" smart_hub.scad
```

</details>

## Known limitations

- The enclosure is a design. The fit has only been checked with the 3D model; no temperature and no noise level were measured.
- The part bodies are taken from the placement data and the datasheets, not from the 3D export of the finished board.
- The size of the fan plug is assumed.

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="gehäuse-für-den-smart-hub-v10" id="gehäuse-für-den-smart-hub-v10"></a>

# Gehäuse für den Smart Hub V1.0.0

Dieser Ordner enthält die Druckdateien, die Quelldateien und die Beschreibung für das 3D-gedruckte Gehäuse für den [Smart Hub V1.0.0](../README.md#deutsch). Das Gehäuse besteht aus einem Boden, einer Haube mit Lüfter und einem Tastenstößel.

**Status: Entwurf.** Das Gehäuse ist nur am Computer geprüft, mit dem 3D-Modell.

<p>
  <img src="Smart-Hub_V1.0.0_enclosure_assembled.png" alt="Platine im Gehäuse, Smart Hub V1.0.0, Deckel halb durchsichtig" width="49%">
  <img src="Smart-Hub_V1.0.0_enclosure_assembled_closed.png" alt="Geschlossenes Gehäuse, Smart Hub V1.0.0, Vorderseite mit den vier Ports" width="49%">
</p>

*3D-Ansicht des Entwurfs, kein Foto: Platine im Gehäuse mit halb durchsichtigem Deckel (links) und geschlossen, Vorderseite mit den vier Ports (rechts). Der Lüfter ist im linken Bild nicht dargestellt. Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Entwürfe) und einfache Körper nach den Datenblättern.*

<img src="Smart-Hub_V1.0.0_enclosure_exploded.png" alt="Explosionsansicht des Gehäuses für den Smart Hub V1.0.0" width="640">

*Explosionsansicht: Haube, Stößel, Lüfter, Platine und Boden. Gerendert aus den STL-Dateien dieses Ordners; Platine, Bauteile und Lüfter sind als einfache Körper dargestellt.*

<p>
  <img src="Smart-Hub_V1.0.0_enclosure_front.png" alt="Zusammengebautes Gehäuse des Smart Hub V1.0.0, Vorderseite mit den vier Ports" width="49%">
  <img src="Smart-Hub_V1.0.0_enclosure_rear.png" alt="Zusammengebautes Gehäuse des Smart Hub V1.0.0, Rückseite mit PD IN, HOST und PROG" width="49%">
</p>

*Zusammengebaut: Vorderseite mit den Ports 1 bis 4 (links), Rückseite mit PROG, HOST und PD IN (rechts).*

## Teile

| Datei | Anzahl | Zweck |
|---|---|---|
| `smart_hub_base.stl` | 1 | Boden mit Abstandshaltern, Schraubenlöchern, Luftschlitzen, Markierungen für die Füße und den unteren Hälften der Buchsenöffnungen |
| `smart_hub_base_deep.stl` | 1, nur mit Kühlkörpern | Boden, 8 mm tiefer, anstelle von `smart_hub_base.stl`; siehe „Tiefer Boden für Kühlkörper“ |
| `smart_hub_lid.stl` | 1 | Haube mit Lüftergitter, Luftschlitzen, den oberen Hälften der Buchsenöffnungen und Stützen über den Buchsen |
| `smart_hub_plunger.stl` | 1 | Stößel für die Taste BOOT |

Weitere Teile: 1 Lüfter 60 × 60 × 15 mm, 5 V, drei Leitungen; 4 Lüfterschrauben (selbstschneidend, Gewinde 5 mm, 10 mm lang; die Löcher in der Haube messen 5,4 mm); 4 Zylinderschrauben M3 × 16; 4 Klebefüße, 10 mm Durchmesser, mindestens 5 mm hoch.

## Luftweg

Der Lüfter sitzt in der Haube und bläst auf die Mitte der Platine, wo keine Bauteile sind. Die Luft strömt über die vier Wandler nach außen. Ein Teil tritt durch Schlitze in den Seitenwänden und in der Rückwand aus. Der andere Teil strömt durch den Spalt von 3,6 mm am linken und rechten Rand der Platine, kühlt die Unterseite und tritt durch die Schlitze im Boden aus.

| Wert | Gerechnet |
|---|---|
| Luftmenge mit dem Noctua NF-A6x15 5V | etwa 10 m³/h |
| Wärmeübergang, Mittelwert beider Seiten | 27 bis 32 W/m²K |
| Nötig für die freigegebenen 2,3 A je Port | etwa 18 W/m²K |
| Erwärmung der Luft bei Volllast | etwa 3 K |

Diese Werte sind eine grobe Rechnung und nicht gemessen. Ist die Hälfte der Öffnungen verschlossen, bleiben 23 bis 27 W/m²K; das reicht für die von der Firmware freigegebenen 2,3 A.

- **Die Füße sind nötig.** Ohne sie sind die Schlitze im Boden verschlossen. Das Gehäuse darf nicht auf einem Teppich stehen oder abgedeckt werden.
- Der Lüfter muss so eingebaut werden, dass er in das Gehäuse bläst. Der Pfeil auf dem Rahmen des Lüfters zeigt zur Platine.

## Tiefer Boden für Kühlkörper

<img src="Smart-Hub_V1.0.0_enclosure_deep_base.png" alt="Tiefer Boden des Gehäuses und Platine mit neun Kühlkörpern auf der Unterseite, von unten gesehen" width="640">

*Tiefer Boden und Platine mit neun Kühlkörpern, von unten gesehen. Gerendert aus der STL-Datei; Platine und Kühlkörper sind als einfache Körper dargestellt.*

Die Platine hat auf der Unterseite neun Plätze für Kühlkörper, siehe [Seite der Platine](../README.md#deutsch). `smart_hub_base_deep.stl` schafft dafür den Platz: 13 mm unter der Platine statt 5 mm, mit 2,7 mm Luft unter 10 mm hohen Kühlkörpern. Haube und Stößel bleiben gleich. Die Luft tritt durch den Spalt am linken und rechten Rand der Platine ein, strömt an den Kühlkörpern vorbei und tritt durch vier Reihen von Schlitzen im Boden aus. Statt der Schrauben M3 × 16 sind vier Schrauben M3 × 25 nötig.

Der tiefe Boden ist nur für die Platine mit Kühlkörpern gedacht. Ohne Kühlkörper kühlt er die Unterseite schlechter als der normale Boden. Er gibt keinen höheren Strom frei: Die Firmware bleibt bei 2,3 A je Port.

## Eigenschaften

- **Ports und hintere Buchsen:** Jede Öffnung folgt dem Umriss ihrer Buchse mit 0,2 mm Spalt. Die untere Hälfte des Ovals ist im Boden, die obere Hälfte in der Haube; zusammen umschließen sie die Buchse vollständig. Die Öffnungen passen zu den Buchsen dieser Platine: Hirose CX90B2-24P (Ports 1 bis 4, HOST und PD IN) und TYPE-C-31-M-12 (PROG). Die Fuge zwischen Boden und Haube ist ebenfalls 0,2 mm breit, Rippen dahinter verschließen den Blick in das Gehäuse weitgehend.
- **Stecker:** Eine Vertiefung um die Öffnungen, 10,3 mm hoch und 1,0 mm tief, und eine Tasche vor jeder Buchse nehmen den Griff des Steckers auf. Im 3D-Modell lässt sich ein Stecker mit einem Griff von 12,35 × 6,5 mm (größtes Maß der USB-Type-C-Spezifikation) vollständig einstecken. Größere Griffe sind nicht geprüft.
- **LEDs:** Jede LED hat eine runde Öffnung von 1,8 mm in der Vorderwand, je zur Hälfte im Boden und in der Haube. Eine schräge Fläche über der LED lenkt das Licht nach vorn. Ein helles Material reflektiert mehr.
- **Tasten:** BOOT wird über den Stößel im Deckel gedrückt, RESET mit einem dünnen Stift durch das Loch daneben.
- **Antenne:** Um die Antenne des ESP-Moduls ist nur Kunststoff. Die Metallnabe des Lüfters ist etwa 30 mm entfernt.
- **Beschriftung (vertieft, 0,6 mm tief):** `1` bis `4`, `PD IN` / `20V 5A`, `HOST`, `PROG`, `SMART HUB`, `BOOT`, `RESET`.

Außenmaße: 111,6 × 105,6 × 38,6 mm (Breite × Tiefe × Höhe), ohne Füße und Stößel; mit dem tiefen Boden 46,6 mm hoch. Die Platine misst 100 × 100 × 1,6 mm.

## Drucken

- Das Gehäuse ist für ASA ausgelegt. ABS ist ebenfalls geeignet. PLA ist nicht geeignet, weil die Platine warm wird.
- Düse 0,4 mm, Schichthöhe 0,2 mm, erste Schicht 0,25 mm.
- Der Boden wird flach gedruckt, die Haube mit der Oberseite auf dem Druckbett, der Stößel stehend auf seinem Bund. Die STL-Dateien liegen schon richtig.
- Die Teile sind für den Druck ohne Stützstrukturen ausgelegt.

## Zusammenbau

1. Der Lüfter wird von außen unter die Haube geschraubt, mit dem Kabel zur linken vorderen Ecke.
2. Der Stößel wird von unten in die Haube gesteckt, mit dem Bund zur Platine.
3. Der Lüfterstecker wird auf J4 gesteckt: Masse an Pin 1. Das ist das vordere Ende der Stiftleiste, neben den Beschriftungen `FAN 5V` und `-`. Das Kabel wird so befestigt, dass es die Flügel nicht berühren kann.
4. Die Platine wird gerade von oben auf die Abstandshalter des Bodens gelegt, sodass die Buchsen in den unteren Hälften der Öffnungen liegen. Danach wird die Haube aufgesetzt, ebenfalls gerade von oben und ohne Kippen.
5. Die vier M3-Schrauben werden von unten eingeschraubt. Die Füße werden auf die runden Markierungen geklebt.

<a name="openscad-quelldateien" id="openscad-quelldateien"></a>

<details>
<summary><b>OpenSCAD-Quelldateien</b></summary>

`smart_hub.scad` enthält die Maße dieses Gehäuses und braucht `gehaeuse_lib.scad` und `rahmen_lib.scad` (Öffnungen um die Buchsen) im selben Ordner. Die Variable `part` wählt das Teil: `"base"`, `"base_deep"`, `"lid"` (Drucklage) oder `"plunger"`. Die Vorgabe `"all"` zeigt eine Übersicht und ist nicht zum Drucken gedacht.

```
openscad -o smart_hub_base.stl -D "part=\"base\"" smart_hub.scad
openscad -o smart_hub_base_deep.stl -D "part=\"base_deep\"" smart_hub.scad
openscad -o smart_hub_lid.stl -D "part=\"lid\"" smart_hub.scad
openscad -o smart_hub_plunger.stl -D "part=\"plunger\"" smart_hub.scad
```

</details>

## Bekannte Einschränkungen

- Das Gehäuse ist ein Entwurf. Die Passform ist nur am 3D-Modell geprüft; weder Temperaturen noch die Lautstärke sind gemessen.
- Die Bauteilkörper stammen aus den Platzierungsdaten und den Datenblättern, nicht aus dem 3D-Export der fertigen Platine.
- Die Größe des Lüftersteckers ist angenommen.

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
