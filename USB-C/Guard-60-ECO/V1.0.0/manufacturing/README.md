# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.0.0 as designed. **The files have not been verified by a production run.** The automatic checks passed, but that does not prove that the board works. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 87 parts for machine assembly. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 87 parts. The CPL lists 96 positions, including the test points TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, which are bare copper pads without a part. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has two copper layers. All parts are on the top side. Only the four shell tabs of J1 are soldered by hand, see below.

## Notes for the order

| Option | Value |
|---|---|
| Layers | 2 |
| Dimensions | 74 x 18 mm |
| PCB thickness | **1.0 mm** (not the default value; the USB-C plug J2 needs this thickness) |
| Outer copper weight | 1 oz |
| Via covering | Tented |
| Minimum via hole | 0.20 mm (the option that covers this drill is to be chosen) |
| PCB assembly | top side, files from `JLCPCB/`; whether the parts require Standard assembly is shown in the order form |

- **Rotation:** In the CPL file in `JLCPCB/`, the rotation was adapted to the orientation of the part in the library of JLCPCB: Q3 270 to 180, U2 0 to 180, U6 0 to 270 degrees. The CPL file in `Other/` contains the unchanged values. In the placement preview, pin 1 or the cathode mark of every polarised part must be checked.
- **Position:** In the CPL file in `JLCPCB/`, the position was adapted to the reference point of the part in the library of JLCPCB: Q1 from 16.671 mm / 5.300 mm to 16.885 mm / 5.300 mm, Q2 from 20.229 mm / 5.300 mm to 20.015 mm / 5.300 mm. EasyEDA Pro exports the centre of the pad positions, which for these transistors is not the centre of the package. The CPL file in `Other/` contains the unchanged values; the columns `Ref X` and `Ref Y` there contain the centre of the package. These parts must be checked in the placement preview.
- **Vias:** 308 vias (91 x 0.20 mm, 217 x 0.30 mm drill). All vias are covered with solder mask in the Gerber files.
- **Shell tabs of J1:** the four shell tabs of the USB-C receptacle J1 sit in plated slots without solder paste. They carry the forces of the cable and must be soldered by hand after the machine assembly. Revision V1.1.0 has solder paste there.
- **Assembly drawing** with all designators: [`Assembly_USB-C-Guard-60-ECO_V1.0.0_top.pdf`](Assembly_USB-C-Guard-60-ECO_V1.0.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.0.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 87 Bauteilen für die maschinelle Bestückung. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 87 Bauteile. Die CPL enthält 96 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9; das sind blanke Kupferflächen ohne Bauteil. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat zwei Kupferlagen. Alle Bauteile liegen auf der Oberseite. Von Hand gelötet werden nur die vier Laschen von J1, siehe unten.

## Hinweise für die Bestellung

| Option | Wert |
|---|---|
| Layers | 2 |
| Dimensions | 74 x 18 mm |
| PCB Thickness | **1.0 mm** (nicht der voreingestellte Wert; der USB-C-Stecker J2 braucht diese Dicke) |
| Outer Copper Weight | 1 oz |
| Via Covering | Tented |
| Min via hole | 0.20 mm (gewählt wird die Option, die diese Bohrung einschließt) |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/`; ob die Bauteile „Standard“ verlangen, zeigt das Bestellformular |

- **Drehung:** In der CPL-Datei in `JLCPCB/` ist die Drehung an die Lage des Bauteils in der Bibliothek von JLCPCB angepasst: Q3 270 auf 180, U2 0 auf 180, U6 0 auf 270 Grad. Die CPL-Datei in `Other/` enthält die unveränderten Werte. In der Bestückungsvorschau muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Lage:** In der CPL-Datei in `JLCPCB/` ist die Lage an den Bezugspunkt des Bauteils in der Bibliothek von JLCPCB angepasst: Q1 von 16.671 mm / 5.300 mm auf 16.885 mm / 5.300 mm, Q2 von 20.229 mm / 5.300 mm auf 20.015 mm / 5.300 mm. EasyEDA Pro exportiert die Mitte der Anschlusspositionen; bei diesen Transistoren ist das nicht die Gehäusemitte. Die CPL-Datei in `Other/` enthält die unveränderten Werte; dort stehen in den Spalten `Ref X` und `Ref Y` die Gehäusemitten. Diese Bauteile müssen in der Bestückungsvorschau geprüft werden.
- **Vias:** 308 Vias (Bohrungen 91 x 0.20 mm, 217 x 0.30 mm). Alle Vias sind in den Gerber-Dateien mit Lötstopplack abgedeckt.
- **Laschen von J1:** Die vier Laschen der USB-C-Buchse J1 sitzen in durchkontaktierten Schlitzen ohne Lotpaste. Sie nehmen die Kräfte des Kabels auf und müssen nach der Bestückung von Hand gelötet werden. Die Fassung V1.1.0 hat dort Lotpaste.
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_USB-C-Guard-60-ECO_V1.0.0_top.pdf`](Assembly_USB-C-Guard-60-ECO_V1.0.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
