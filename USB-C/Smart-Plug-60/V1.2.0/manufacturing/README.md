# Design

The board is now called USB-C Smart Plug 60. These files are unchanged and keep the former name USB-C Guard 60; the board carries the print `USB-C GUARD 60 V1.2`.

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.2.0 as designed. **The files have not been verified by a production run.** The automatic checks passed, but that does not prove that the board works. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 68 parts for machine assembly. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 68 parts. The CPL lists 77 positions, including the test points TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, which are bare copper pads without a part. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has four copper layers. All parts are on the top side. No part is soldered by hand.

## Notes for the order

| Option | Value |
|---|---|
| Layers | 4 |
| Dimensions | 54 x 16 mm |
| PCB thickness | **1.0 mm** (not the default value; the USB-C plug J2 needs this thickness) |
| Outer copper weight | 1 oz |
| Impedance control | **Yes**, stackup **JLC04101H-3313** (four layers, 1.0 mm) |
| Via covering | Tented |
| Minimum via hole | 0.25 mm (the option that covers this drill is to be chosen) |
| PCB assembly | top side, files from `JLCPCB/`; whether the parts require Standard assembly is shown in the order form |

- **Rotation:** The rotation values in both CPL files are taken unchanged from EasyEDA Pro; the footprints have the same orientation as the parts in the library of JLCPCB. In the placement preview, pin 1 or the cathode mark of every polarised part must be checked.
- **Impedance:** The USB pairs are designed for 90 ohms differential with this stackup: tracks 0.14 mm wide with a gap of 0.13 mm on the outer layers, at a distance of about 0.1 mm from the ground layers. A calculation gives 89 ohms. With the thicker prepreg 7628 it gives 117 ohms, so USB 3 is outside the specification with another stackup. The values are calculated, not measured.
- **Vias:** 181 vias (181 x 0.25 mm drill). 12 vias in the thermal pads of the transistors are open on the top side; all others are covered with solder mask.
- **Assembly drawing** with all designators: [`Assembly_USB-C-Guard-60_V1.2.0_top.pdf`](Assembly_USB-C-Guard-60_V1.2.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Die Platine heißt jetzt USB-C Smart Plug 60. Diese Dateien sind unverändert und behalten den früheren Namen USB-C Guard 60; auf der Platine steht `USB-C GUARD 60 V1.2`.

Diese Fertigungsdaten sind ein Export der Fassung V1.2.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 68 Bauteilen für die maschinelle Bestückung. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 68 Bauteile. Die CPL enthält 77 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9; das sind blanke Kupferflächen ohne Bauteil. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Kein Bauteil wird von Hand gelötet.

## Hinweise für die Bestellung

| Option | Wert |
|---|---|
| Layers | 4 |
| Dimensions | 54 x 16 mm |
| PCB Thickness | **1.0 mm** (nicht der voreingestellte Wert; der USB-C-Stecker J2 braucht diese Dicke) |
| Outer Copper Weight | 1 oz |
| Impedance Control | **Yes**, Lagenaufbau **JLC04101H-3313** (vier Lagen, 1.0 mm) |
| Via Covering | Tented |
| Min via hole | 0.25 mm (gewählt wird die Option, die diese Bohrung einschließt) |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/`; ob die Bauteile „Standard“ verlangen, zeigt das Bestellformular |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen; die Footprints liegen wie die Bauteile in der Bibliothek von JLCPCB. In der Bestückungsvorschau muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Impedanz:** Die USB-Paare sind mit diesem Lagenaufbau für 90 Ohm differentiell ausgelegt: Bahnen 0,14 mm breit mit 0,13 mm Abstand auf den Außenlagen, etwa 0,1 mm über den Masselagen. Die Rechnung ergibt 89 Ohm. Mit dem dickeren Prepreg 7628 ergibt sie 117 Ohm; mit einem anderen Lagenaufbau liegt USB 3 damit außerhalb der Vorgabe. Die Werte sind gerechnet, nicht gemessen.
- **Vias:** 181 Vias (Bohrungen 181 x 0.25 mm). 12 Vias in den Wärmepads der Transistoren sind oben offen; alle anderen sind mit Lötstopplack abgedeckt.
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_USB-C-Guard-60_V1.2.0_top.pdf`](Assembly_USB-C-Guard-60_V1.2.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
