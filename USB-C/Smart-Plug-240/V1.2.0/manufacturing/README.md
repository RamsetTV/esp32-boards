# Design

The board is now called USB-C Smart Plug 240. The data for the board are unchanged, only the fan in the list for hand assembly is new. The files keep the former name USB-C Guard 240; the board carries the print `USB-C GUARD 240 V1.2`.

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.2.0 as designed. **The files have not been verified by a production run.** The automatic checks passed, but that does not prove that the board works. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 88 parts for machine assembly. |
| [`Hand_Assembly_USB-C-Guard-240_V1.2.0.csv`](Hand_Assembly_USB-C-Guard-240_V1.2.0.csv) | The parts that are fitted by hand after the assembly: seven heatsinks, the thermal pads and the fan. They are not in the BOM and CPL files, so that they are not placed by the machine. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 88 parts. The CPL lists 98 positions, including the test points TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, which are bare copper pads without a part, and the holes J3 for the wires of the fan. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has four copper layers. All parts are on the top side. Only the wires of the fan are soldered by hand, into the three holes of J3; the heatsinks are fitted by hand, see the [README of the board](../README.md#heatsinks-and-fan).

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

- **Rotation:** In the CPL file in `JLCPCB/`, the rotation was adapted to the orientation of the part in the library of JLCPCB: U6 90 to 0, U7 0 to 270, U8 0 to 270 degrees. The CPL file in `Other/` contains the unchanged values. The orientation of every part with polarity was compared with the library of JLCPCB. In the placement preview, pin 1 or the cathode mark of every polarised part must be checked.
- **Position:** In the CPL file in `JLCPCB/`, the position was adapted to the reference point of the part in the library of JLCPCB: Q1 from 35.883 mm / 5.000 mm to 35.000 mm / 5.000 mm, Q2 from 41.867 mm / 5.000 mm to 42.750 mm / 5.000 mm. EasyEDA Pro exports the centre of the pad positions, which for these transistors is not the centre of the package. The CPL file in `Other/` contains the unchanged values; the columns `Ref X` and `Ref Y` there contain the centre of the package. These parts must be checked in the placement preview.
- **Impedance:** The USB pairs are designed for 90 ohms differential with this stackup: tracks 0.14 mm wide with a gap of 0.13 mm on the outer layers, at a distance of about 0.1 mm from the ground layers. A calculation gives 89 ohms. With the thicker prepreg 7628 it gives 117 ohms, so USB 3 is outside the specification with another stackup. The values are calculated, not measured.
- **Vias:** 519 vias (519 x 0.25 mm drill). 40 vias in the thermal pads of the transistors are open on the top side; all others are covered with solder mask.
- **Filled vias:** 40 vias are located in the drain pads of the transistors Q1 and Q2 and conduct their heat. They must be filled and capped; otherwise solder can flow into the holes. All vias have the same drill diameter, so the remark for the order is: `Fill and cap all 0.25 mm vias.`
- **Assembly drawing** with all designators: [`Assembly_USB-C-Guard-240_V1.2.0_top.pdf`](Assembly_USB-C-Guard-240_V1.2.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Die Platine heißt jetzt USB-C Smart Plug 240. Die Daten der Platine sind unverändert, nur der Lüfter in der Liste für die Handbestückung ist neu. Die Dateien behalten den früheren Namen USB-C Guard 240; auf der Platine steht `USB-C GUARD 240 V1.2`.

Diese Fertigungsdaten sind ein Export der Fassung V1.2.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 88 Bauteilen für die maschinelle Bestückung. |
| [`Hand_Assembly_USB-C-Guard-240_V1.2.0.csv`](Hand_Assembly_USB-C-Guard-240_V1.2.0.csv) | Die Teile, die nach der Bestückung von Hand angebracht werden: sieben Kühlkörper, die Wärmeleitpads und der Lüfter. Sie stehen nicht in den BOM- und CPL-Dateien, damit die Maschine sie nicht bestückt. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 88 Bauteile. Die CPL enthält 98 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9 (das sind blanke Kupferflächen ohne Bauteil) und der Löcher J3 für die Drähte des Lüfters. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Von Hand gelötet werden nur die Drähte des Lüfters in die drei Löcher von J3; die Kühlkörper werden von Hand angebracht, siehe das [README der Platine](../README.md#kühlkörper-und-lüfter).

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

- **Drehung:** In der CPL-Datei in `JLCPCB/` ist die Drehung an die Lage des Bauteils in der Bibliothek von JLCPCB angepasst: U6 90 auf 0, U7 0 auf 270, U8 0 auf 270 Grad. Die CPL-Datei in `Other/` enthält die unveränderten Werte. Die Lage jedes gepolten Bauteils wurde mit der Bibliothek von JLCPCB verglichen. In der Bestückungsvorschau muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Lage:** In der CPL-Datei in `JLCPCB/` ist die Lage an den Bezugspunkt des Bauteils in der Bibliothek von JLCPCB angepasst: Q1 von 35.883 mm / 5.000 mm auf 35.000 mm / 5.000 mm, Q2 von 41.867 mm / 5.000 mm auf 42.750 mm / 5.000 mm. EasyEDA Pro exportiert die Mitte der Anschlusspositionen; bei diesen Transistoren ist das nicht die Gehäusemitte. Die CPL-Datei in `Other/` enthält die unveränderten Werte; dort stehen in den Spalten `Ref X` und `Ref Y` die Gehäusemitten. Diese Bauteile müssen in der Bestückungsvorschau geprüft werden.
- **Impedanz:** Die USB-Paare sind mit diesem Lagenaufbau für 90 Ohm differentiell ausgelegt: Bahnen 0,14 mm breit mit 0,13 mm Abstand auf den Außenlagen, etwa 0,1 mm über den Masselagen. Die Rechnung ergibt 89 Ohm. Mit dem dickeren Prepreg 7628 ergibt sie 117 Ohm; mit einem anderen Lagenaufbau liegt USB 3 damit außerhalb der Vorgabe. Die Werte sind gerechnet, nicht gemessen.
- **Vias:** 519 Vias (Bohrungen 519 x 0.25 mm). 40 Vias in den Wärmepads der Transistoren sind oben offen; alle anderen sind mit Lötstopplack abgedeckt.
- **Gefüllte Vias:** 40 Vias liegen in den Drainflächen der Transistoren Q1 und Q2 und leiten deren Wärme ab. Sie müssen gefüllt und verschlossen sein; sonst kann Lot in die Bohrungen fließen. Alle Vias haben denselben Bohrdurchmesser. Die Bemerkung zur Bestellung lautet deshalb: `Fill and cap all 0.25 mm vias.`
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_USB-C-Guard-240_V1.2.0_top.pdf`](Assembly_USB-C-Guard-240_V1.2.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
