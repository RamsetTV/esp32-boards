# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.0.0 as designed. **The files have not been verified by a production run.** The automatic checks passed, but that does not prove that the board works. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 72 parts for machine assembly. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 72 parts. The CPL lists 81 positions, including the test points TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, which are bare copper pads without a part. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has four copper layers. All parts are on the top side. No part is soldered by hand.

## Notes for the order

| Option | Value |
|---|---|
| Layers | 4 |
| Dimensions | 80 x 30 mm |
| PCB thickness | **1.0 mm** (not the default value; the USB-C plug J2 needs this thickness) |
| Outer copper weight | 1 oz |
| Impedance control | **Yes**, stackup **JLC04101H-3313** (four layers, 1.0 mm) |
| Via covering | **Epoxy Filled & Capped** (this option is subject to a surcharge for four layers) |
| Minimum via hole | 0.25 mm (the option that covers this drill is to be chosen) |
| PCB assembly | top side, files from `JLCPCB/`; whether the parts require Standard assembly is shown in the order form |

- **Rotation:** The rotation values in both CPL files are taken unchanged from EasyEDA Pro; the footprints have the same orientation as the parts in the library of JLCPCB. In the placement preview, pin 1 or the cathode mark of every polarised part must be checked.
- **Position:** In the CPL file in `JLCPCB/`, the position was adapted to the reference point of the part in the library of JLCPCB: Q1 from 35.883 mm / 5.000 mm to 35.000 mm / 5.000 mm, Q2 from 41.867 mm / 5.000 mm to 42.750 mm / 5.000 mm. EasyEDA Pro exports the centre of the pad positions, which for these transistors is not the centre of the package. The CPL file in `Other/` contains the unchanged values; the columns `Ref X` and `Ref Y` there contain the centre of the package. These parts must be checked in the placement preview.
- **Impedance:** The USB pairs are designed for 90 ohms differential with this stackup: tracks 0.14 mm wide with a gap of 0.13 mm on the outer layers, at a distance of about 0.1 mm from the ground layers. A calculation gives 89 ohms. With the thicker prepreg 7628 it gives 117 ohms, so USB 3 is outside the specification with another stackup. The values are calculated, not measured.
- **Vias:** 499 vias (499 x 0.25 mm drill). 40 vias in the thermal pads of the transistors are open on the top side; all others are covered with solder mask.
- **Filled vias:** 40 vias are located in the drain pads of the transistors Q1 and Q2 and conduct their heat. They must be filled and capped; otherwise solder can flow into the holes. All vias have the same drill diameter, so the remark for the order is: `Fill and cap all 0.25 mm vias.`
- **Assembly drawing** with all designators: [`Assembly_USB-C-Guard-100_V1.0.0_top.pdf`](Assembly_USB-C-Guard-100_V1.0.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.0.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 72 Bauteilen für die maschinelle Bestückung. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 72 Bauteile. Die CPL enthält 81 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9; das sind blanke Kupferflächen ohne Bauteil. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Kein Bauteil wird von Hand gelötet.

## Hinweise für die Bestellung

| Option | Wert |
|---|---|
| Layers | 4 |
| Dimensions | 80 x 30 mm |
| PCB Thickness | **1.0 mm** (nicht der voreingestellte Wert; der USB-C-Stecker J2 braucht diese Dicke) |
| Outer Copper Weight | 1 oz |
| Impedance Control | **Yes**, Lagenaufbau **JLC04101H-3313** (vier Lagen, 1.0 mm) |
| Via Covering | **Epoxy Filled & Capped** (bei vier Lagen kostet diese Option einen Aufpreis) |
| Min via hole | 0.25 mm (gewählt wird die Option, die diese Bohrung einschließt) |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/`; ob die Bauteile „Standard“ verlangen, zeigt das Bestellformular |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen; die Footprints liegen wie die Bauteile in der Bibliothek von JLCPCB. In der Bestückungsvorschau muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Lage:** In der CPL-Datei in `JLCPCB/` ist die Lage an den Bezugspunkt des Bauteils in der Bibliothek von JLCPCB angepasst: Q1 von 35.883 mm / 5.000 mm auf 35.000 mm / 5.000 mm, Q2 von 41.867 mm / 5.000 mm auf 42.750 mm / 5.000 mm. EasyEDA Pro exportiert die Mitte der Anschlusspositionen; bei diesen Transistoren ist das nicht die Gehäusemitte. Die CPL-Datei in `Other/` enthält die unveränderten Werte; dort stehen in den Spalten `Ref X` und `Ref Y` die Gehäusemitten. Diese Bauteile müssen in der Bestückungsvorschau geprüft werden.
- **Impedanz:** Die USB-Paare sind mit diesem Lagenaufbau für 90 Ohm differentiell ausgelegt: Bahnen 0,14 mm breit mit 0,13 mm Abstand auf den Außenlagen, etwa 0,1 mm über den Masselagen. Die Rechnung ergibt 89 Ohm. Mit dem dickeren Prepreg 7628 ergibt sie 117 Ohm; mit einem anderen Lagenaufbau liegt USB 3 damit außerhalb der Vorgabe. Die Werte sind gerechnet, nicht gemessen.
- **Vias:** 499 Vias (Bohrungen 499 x 0.25 mm). 40 Vias in den Wärmepads der Transistoren sind oben offen; alle anderen sind mit Lötstopplack abgedeckt.
- **Gefüllte Vias:** 40 Vias liegen in den Drainflächen der Transistoren Q1 und Q2 und leiten deren Wärme ab. Sie müssen gefüllt und verschlossen sein; sonst kann Lot in die Bohrungen fließen. Alle Vias haben denselben Bohrdurchmesser. Die Bemerkung zur Bestellung lautet deshalb: `Fill and cap all 0.25 mm vias.`
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_USB-C-Guard-100_V1.0.0_top.pdf`](Assembly_USB-C-Guard-100_V1.0.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
