# Holder for the PC-Switch V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files and the source file for a 3D-printed holder for the [PC-Switch V1.0.0](../README.md). The holder consists of a tray and a cover. It keeps the board insulated from the metal of the computer case and covers the electronics. All connectors remain accessible.

**Prototype, work in progress.** All files in this folder have the status design. They are not verified by a print. The dimensions are taken from the manufacturing data of the board and from the datasheets of the parts.

<p>
  <img src="PC-Switch_V1.0.0_holder_assembled.png" alt="PC-Switch V1.0.0 in its holder, cover semi-transparent" width="49%">
  <img src="PC-Switch_V1.0.0_holder_closed.png" alt="PC-Switch V1.0.0 in its closed holder" width="49%">
</p>

<img src="PC-Switch_V1.0.0_holder_3d.png" alt="Exploded view of the holder for the PC-Switch V1.0.0: cover, board and tray" width="560">

*3D views of the design, not photos. Rendered from the STL files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `pc-switch_tray.stl` | 1 | Tray with supports for the board and two mounting tabs |
| `pc-switch_cover.stl` | 1 | Cover with openings for the connectors |
| `pc-switch_holder.scad` | – | Source file (OpenSCAD) of both parts |

Two socket head cap screws M3 × 12 (ISO 4762) are also required.

## Properties

- **Dimensions:** 66.5 × 43 mm, 92.5 mm wide with the mounting tabs, 18.4 mm high without cables.
- **Insulation:** the floor is 2 mm thick. The underside of the board is 4 mm above it. The soldered pins reach up to 1.9 mm below the board.
- **Connectors:** the openings for the pin headers leave about 0.65 mm of space around a plug housing of 13.1 × 5.5 mm. The terminal is open to the left and to the top. The USB-C connector ends flush with the outer side of the wall.
- **Antenna:** the cover has an opening for the antenna cable. It is open downwards, so that the cover can be put on with the cable connected.
- **Push buttons:** RESET and BOOT are pressed through two holes (3.4 mm) with a thin tool made of plastic.
- **Status LED:** visible through a hole.
- **Ventilation:** slots above the module and the voltage regulator and in the walls.

## Printing

- Material: ASA or ABS, because it is warm inside a computer. PLA is not suitable.
- Both parts are already in the print orientation: the tray on its floor, the cover with its outer side on the print bed.
- Support structures are not intended. The slots and the recesses for the screw heads are bridged. A closed layer of 0.2 mm lies above each of the two recesses; the screw pierces it.
- Layer height 0.2 mm.

## Assembly

1. The board is placed into the tray from above.
2. The antenna cable is pressed onto the antenna socket of the module and is led out at the upper edge.
3. The cover is put on.
4. The two screws are inserted from below through the tray and the board and screwed into the cover. They cut their own thread in the plastic and are tightened only lightly.
5. The holder is fastened inside the case with two screws through the tabs (holes 4.5 mm) or with double-sided adhesive tape on the flat floor. It must not touch a fan, and the cables must not reach into a fan.

## Checks

The fit was calculated: the print files were compared with the part bodies, the plugs, the cables and the screw heads. There is no intersection. Both STL files are closed bodies.

- **Assumed dimensions:** plug housings 13.1 × 5.5 mm, USB-C plug housing 12.35 × 6.5 mm, antenna plug 3.5 mm in diameter. Larger plug housings may not fit.
- The smallest space between the screw heads and their recesses is about 0.3 mm; between the underside of the USB-C connector and the tray it is 0.1 mm.

<details>
<summary><b>OpenSCAD commands</b></summary>

```
openscad -o pc-switch_tray.stl  -D "part=\"tray\""  pc-switch_holder.scad
openscad -o pc-switch_cover.stl -D "part=\"cover\"" pc-switch_holder.scad
```

</details>

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Halter für den PC-Switch V1.0.0

Dieser Ordner enthält die Druckdateien und die Quelldatei für einen 3D-gedruckten Halter für den [PC-Switch V1.0.0](../README.md#deutsch). Der Halter besteht aus einer Wanne und einer Abdeckung. Er hält die Platine isoliert vom Metall des Computergehäuses und deckt die Elektronik ab. Alle Anschlüsse bleiben zugänglich.

**Prototyp, Work in Progress.** Alle Dateien in diesem Ordner haben den Status Entwurf. Sie sind nicht durch einen Druck geprüft. Die Maße stammen aus den Fertigungsdaten der Platine und aus den Datenblättern der Bauteile.

<p>
  <img src="PC-Switch_V1.0.0_holder_assembled.png" alt="PC-Switch V1.0.0 im Halter, Abdeckung halb durchsichtig" width="49%">
  <img src="PC-Switch_V1.0.0_holder_closed.png" alt="PC-Switch V1.0.0 im geschlossenen Halter" width="49%">
</p>

<img src="PC-Switch_V1.0.0_holder_3d.png" alt="Explosionsansicht des Halters für den PC-Switch V1.0.0: Abdeckung, Platine und Wanne" width="560">

*3D-Ansichten des Entwurfs, keine Fotos. Gerendert aus den STL-Dateien dieses Ordners und aus Gerber, BOM und Bestückungsdaten der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

## Teile

| Datei | Anzahl | Verwendung |
|---|---|---|
| `pc-switch_tray.stl` | 1 | Wanne mit Auflagen für die Platine und zwei Laschen zur Befestigung |
| `pc-switch_cover.stl` | 1 | Abdeckung mit Öffnungen für die Anschlüsse |
| `pc-switch_holder.scad` | – | Quelldatei (OpenSCAD) beider Teile |

Dazu kommen zwei Zylinderkopfschrauben M3 × 12 mit Innensechskant (ISO 4762).

## Eigenschaften

- **Maße:** 66,5 × 43 mm, mit den Laschen 92,5 mm breit, ohne Kabel 18,4 mm hoch.
- **Isolierung:** Der Boden ist 2 mm dick. Die Unterseite der Platine liegt 4 mm darüber. Die gelöteten Stifte reichen höchstens 1,9 mm unter die Platine.
- **Anschlüsse:** Die Öffnungen für die Stiftleisten lassen rund 0,65 mm Luft um ein Steckergehäuse von 13,1 × 5,5 mm. Die Klemme ist nach links und nach oben offen. Die USB-C-Buchse schließt bündig mit der Außenseite der Wand ab.
- **Antenne:** Die Abdeckung hat eine Öffnung für das Antennenkabel. Sie ist nach unten offen, damit sich die Abdeckung bei gestecktem Kabel aufsetzen lässt.
- **Taster:** RESET und BOOT werden durch zwei Löcher (3,4 mm) mit einem dünnen Werkzeug aus Kunststoff gedrückt.
- **Status-LED:** durch ein Loch sichtbar.
- **Lüftung:** Schlitze über dem Modul und dem Spannungsregler und in den Wänden.

## Drucken

- Material: ASA oder ABS, weil es im Computer warm wird. PLA ist nicht geeignet.
- Beide Teile liegen bereits in der Drucklage: die Wanne auf ihrem Boden, die Abdeckung mit der Außenseite auf dem Druckbett.
- Stützstrukturen sind nicht vorgesehen. Die Schlitze und die Senkungen für die Schraubenköpfe werden überbrückt. Über jeder der beiden Senkungen liegt eine geschlossene Schicht von 0,2 mm; die Schraube durchstößt sie.
- Schichthöhe 0,2 mm.

## Zusammenbau

1. Die Platine wird von oben in die Wanne gelegt.
2. Das Antennenkabel wird auf die Antennenbuchse des Moduls gedrückt und am oberen Rand herausgeführt.
3. Die Abdeckung wird aufgesetzt.
4. Die beiden Schrauben werden von unten durch die Wanne und die Platine in die Abdeckung gedreht. Sie schneiden ihr Gewinde selbst in den Kunststoff und werden nur leicht angezogen.
5. Der Halter wird im Gehäuse mit zwei Schrauben durch die Laschen (Löcher 4,5 mm) oder mit doppelseitigem Klebeband auf dem ebenen Boden befestigt. Er darf keinen Lüfter berühren, und die Kabel dürfen nicht in einen Lüfter reichen.

## Prüfungen

Die Passform ist gerechnet: Die Druckdateien wurden mit den Bauteilkörpern, den Steckern, den Kabeln und den Schraubenköpfen verglichen. Es gibt keine Überschneidung. Beide STL-Dateien sind geschlossene Körper.

- **Angenommene Maße:** Steckergehäuse 13,1 × 5,5 mm, Gehäuse des USB-C-Steckers 12,35 × 6,5 mm, Antennenstecker 3,5 mm Durchmesser. Größere Steckergehäuse passen möglicherweise nicht.
- Der kleinste Abstand zwischen den Schraubenköpfen und ihren Senkungen beträgt rund 0,3 mm; zwischen der Unterseite der USB-C-Buchse und der Wanne sind es 0,1 mm.

<details>
<summary><b>OpenSCAD-Befehle</b></summary>

```
openscad -o pc-switch_tray.stl  -D "part=\"tray\""  pc-switch_holder.scad
openscad -o pc-switch_cover.stl -D "part=\"cover\"" pc-switch_holder.scad
```

</details>

## Lizenz

Die Dateien in diesem Ordner stehen wie die Platine unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
