# Enclosure for the IR-RF-Controller V2.9.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the print files and the source file for the 3D-printed enclosure for the [IR-RF-Controller V2.9.0](../README.md). The board lies between a base and a lid. Four screws hold the parts together. Outer dimensions: 62 × 56 × 25 mm, without the antenna connectors.

**Status: design.** The files are checked in the model and not verified by a print.

<p>
  <img src="IR-RF-Controller_V2.9.0_enclosure_open.png" alt="Board in the enclosure of the IR-RF-Controller V2.9.0, lid semi-transparent" width="49%">
  <img src="IR-RF-Controller_V2.9.0_enclosure_front.png" alt="Closed enclosure of the IR-RF-Controller V2.9.0, seen from the side with the infrared LEDs" width="49%">
</p>

<p>
  <img src="IR-RF-Controller_V2.9.0_enclosure_rear.png" alt="Closed enclosure of the IR-RF-Controller V2.9.0, seen from the side with the connectors" width="49%">
  <img src="IR-RF-Controller_V2.9.0_enclosure_3d.png" alt="Exploded view of the enclosure parts for the IR-RF-Controller V2.9.0" width="49%">
</p>

*3D views of the design, not photos. Rendered from the print files of this folder and from the Gerber, BOM and placement files of the board. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Parts

| File | Quantity | Purpose |
|---|---|---|
| `ir-rf-controller_base_V2.9.0.stl` | 1 | Base with the four spacers for the board |
| `ir-rf-controller_lid_V2.9.0.stl` | 1 | Lid with the screw posts and the guides for the buttons and the light guides |
| `ir-rf-controller_button_V2.9.0.stl` | 1 | Plunger for the push button SW1, 0.8 mm above the lid |
| `ir-rf-controller_boot_button_V2.9.0.stl` | 1 | Plunger for BOOT (SW2), 0.8 mm below the surface of the lid; it is pressed with a pen |
| `ir-rf-controller_light_pipe_V2.9.0.stl` | 2 | Light guides for the power LED and the status LED, printed in transparent material |

In addition: four countersunk screws M3 × 12 and four threaded inserts M3 for melting in (outer diameter 4.6 mm, length 5.7 mm).

## Properties

- **All plugs on the rear wall:** USB-C, the 3.5 mm socket and both antenna connectors. Each opening leaves 0.2 mm around the part. USB-C plugs up to 12.35 mm wide, 3.5 mm plugs up to 10 mm and antenna feet up to 11 mm in diameter fit side by side.
- **Infrared LEDs:** each LED has its own opening, which widens by 25° to each side.
- **Infrared receiver:** the lens looks through a round window in the front wall. The leads of the receiver stay straight.
- **Ventilation:** the enclosure has no ventilation slots and no fan. The permitted room temperature is in the [notes on the checks](../README.md#checks).

## Printing

- Material: ASA or ABS. PETG and PLA soften at the temperatures that can occur in the enclosure.
- The base is printed flat on the print bed, the lid with its outer top face on the print bed. The STL file of the lid has to be turned over for this.
- The parts are designed for a layer height of 0.2 mm.

## Assembly

1. The four threaded inserts are melted into the screw posts of the lid with a soldering iron.
2. The two plungers and the two light guides are put into the lid from the inside. A collar keeps them from falling out.
3. The board is placed on the spacers of the base.
4. The lid is placed on the base from above, and the four screws are tightened from below.
5. The nuts of the antenna connectors are tightened by hand.

## Source file

`ir-rf-controller_enclosure.scad` (OpenSCAD) contains all parts. The variable `part` selects the part, for example:

```
openscad -o ir-rf-controller_lid_V2.9.0.stl -D "part=\"lid\"" ir-rf-controller_enclosure.scad
```

The values for `part` are `base`, `lid`, `button`, `boot_button` and `light_pipe`. The lettering needs the font Fira Sans Condensed Bold (SIL Open Font License).

## Licence

The files in this folder are licensed under CC BY-NC-SA 4.0, like the board. The licence text is in the file `LICENSE` in the root folder of the repository.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Gehäuse für den IR-RF-Controller V2.9.0

Dieser Ordner enthält die Druckdateien und die Quelldatei für das 3D-gedruckte Gehäuse des [IR-RF-Controllers V2.9.0](../README.md#deutsch). Die Platine liegt zwischen einem Unterteil und einem Deckel. Vier Schrauben halten die Teile zusammen. Außenmaße: 62 × 56 × 25 mm, ohne die Antennenbuchsen.

**Status: Entwurf.** Die Dateien sind im Modell geprüft und nicht durch einen Druck bestätigt.

<p>
  <img src="IR-RF-Controller_V2.9.0_enclosure_open.png" alt="Platine im Gehäuse des IR-RF-Controllers V2.9.0, Deckel halb durchsichtig" width="49%">
  <img src="IR-RF-Controller_V2.9.0_enclosure_front.png" alt="Geschlossenes Gehäuse des IR-RF-Controllers V2.9.0, von der Seite mit den Infrarot-LEDs" width="49%">
</p>

<p>
  <img src="IR-RF-Controller_V2.9.0_enclosure_rear.png" alt="Geschlossenes Gehäuse des IR-RF-Controllers V2.9.0, von der Seite mit den Anschlüssen gesehen" width="49%">
  <img src="IR-RF-Controller_V2.9.0_enclosure_3d.png" alt="Explosionsansicht der Gehäuseteile für den IR-RF-Controller V2.9.0" width="49%">
</p>

*3D-Ansichten des Entwurfs, keine Fotos. Gerendert aus den Druckdateien dieses Ordners und aus den Gerber-, Stücklisten- und Bestückungsdateien der Platine. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

## Teile

| Datei | Anzahl | Zweck |
|---|---|---|
| `ir-rf-controller_base_V2.9.0.stl` | 1 | Unterteil mit den vier Abstandshaltern für die Platine |
| `ir-rf-controller_lid_V2.9.0.stl` | 1 | Deckel mit den Schraubsäulen und den Führungen für Tasten und Lichtleiter |
| `ir-rf-controller_button_V2.9.0.stl` | 1 | Stößel für den Taster SW1, 0,8 mm über dem Deckel |
| `ir-rf-controller_boot_button_V2.9.0.stl` | 1 | Stößel für BOOT (SW2), 0,8 mm unter der Deckelfläche; er wird mit einem Stift gedrückt |
| `ir-rf-controller_light_pipe_V2.9.0.stl` | 2 | Lichtleiter für die Betriebs-LED und die Status-LED, aus durchsichtigem Material |

Dazu kommen vier Senkschrauben M3 × 12 und vier Gewindeeinsätze M3 zum Einschmelzen (Außendurchmesser 4,6 mm, Länge 5,7 mm).

## Eigenschaften

- **Alle Stecker an der Rückwand:** USB-C, die 3,5-mm-Buchse und beide Antennenbuchsen. Jede Öffnung lässt rundum 0,2 mm Luft. USB-C-Stecker bis 12,35 mm Breite, 3,5-mm-Stecker bis 10 mm und Antennenfüße bis 11 mm Durchmesser passen nebeneinander.
- **Infrarot-LEDs:** Jede LED hat ihre eigene Öffnung, die sich zu jeder Seite um 25° weitet.
- **Infrarot-Empfänger:** Die Linse schaut durch ein rundes Fenster in der Vorderwand. Die Anschlüsse des Empfängers bleiben gerade.
- **Belüftung:** Das Gehäuse hat keine Lüftungsschlitze und keinen Lüfter. Die erlaubte Raumtemperatur steht in den [Anmerkungen zu den Prüfungen](../README.md#prüfungen).

## Drucken

- Material: ASA oder ABS. PETG und PLA werden bei den Temperaturen weich, die im Gehäuse auftreten können.
- Das Unterteil wird flach auf dem Druckbett gedruckt, der Deckel mit seiner Oberseite auf dem Druckbett. Die STL-Datei des Deckels muss dafür umgedreht werden.
- Die Teile sind für eine Schichthöhe von 0,2 mm ausgelegt.

## Zusammenbau

1. Die vier Gewindeeinsätze werden mit einem Lötkolben in die Schraubsäulen des Deckels eingeschmolzen.
2. Die beiden Stößel und die beiden Lichtleiter werden von innen in den Deckel gesteckt. Ein Bund verhindert, dass sie herausfallen.
3. Die Platine wird auf die Abstandshalter des Unterteils gelegt.
4. Der Deckel wird von oben aufgesetzt, und die vier Schrauben werden von unten angezogen.
5. Die Muttern der Antennenbuchsen werden von Hand angezogen.

## Quelldatei

`ir-rf-controller_enclosure.scad` (OpenSCAD) enthält alle Teile. Die Variable `part` wählt das Teil, zum Beispiel:

```
openscad -o ir-rf-controller_lid_V2.9.0.stl -D "part=\"lid\"" ir-rf-controller_enclosure.scad
```

Die Werte für `part` sind `base`, `lid`, `button`, `boot_button` und `light_pipe`. Die Beschriftung braucht die Schrift Fira Sans Condensed Bold (SIL Open Font License).

## Lizenz

Die Dateien in diesem Ordner stehen unter CC BY-NC-SA 4.0, wie die Platine. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys.

</details>
