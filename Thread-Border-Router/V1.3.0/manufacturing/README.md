# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.3.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_Thread-Border-Router_V1.3.0.zip`, the bill of materials `BOM_Thread-Border-Router_V1.3.0.csv` and the placement file `CPL_Thread-Border-Router_V1.3.0.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 113 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 114 parts, including the through-hole part. The CPL lists 120 positions: the 114 parts and the six test pads TP1 to TP6 (copper areas, no parts). The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side. The through-hole part is listed only in the BOM in `Other/` and is not intended for machine assembly: RJ45 socket J3.

## Notes for the order

- **PCB:** 4 layers, 1.6 mm thick, stackup JLC04161H-7628. The outer layers have 1 oz copper, the inner layers 0.5 oz. The layout uses clearances of about 0.15 mm, so 2 oz outer copper is not suitable.
- **Solder mask:** the narrowest solder mask web between pads of different nets is 0.200 mm wide.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** the designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed on the board; the designators of connectors, the push button, the LED and the integrated circuits and modules are printed, except U3 and U6. The six test pads are labelled with their function (3V3, EN, IO0, GND, TX, RX). The assembly drawing [`Assembly_Thread-Border-Router_V1.3.0_top.pdf`](Assembly_Thread-Border-Router_V1.3.0_top.pdf) shows all 120 designators, pin 1 and the polarity marks. Page 1 shows the whole board, pages 2 and 3 show the upper and the lower half at a larger scale. Page 1 is also available as an image: [`Assembly_Thread-Border-Router_V1.3.0_top.png`](Assembly_Thread-Border-Router_V1.3.0_top.png).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.3.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_Thread-Border-Router_V1.3.0.zip`, die Stückliste `BOM_Thread-Border-Router_V1.3.0.csv` und die Bestückungsdatei `CPL_Thread-Border-Router_V1.3.0.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 113 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 114 Bauteile einschließlich des bedrahteten Bauteils. Die CPL enthält 120 Positionen: die 114 Bauteile und die sechs Testpads TP1 bis TP6 (Kupferflächen, keine Bauteile). Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Das bedrahtete Bauteil steht nur in der BOM in `Other/` und ist nicht für die maschinelle Bestückung vorgesehen: RJ45-Buchse J3.

## Hinweise für die Bestellung

- **Leiterplatte:** 4 Lagen, 1,6 mm dick, Lagenaufbau JLC04161H-7628. Die Außenlagen haben 1 oz Kupfer, die Innenlagen 0,5 oz. Das Layout nutzt Abstände von etwa 0,15 mm, deshalb ist 2 oz außen nicht geeignet.
- **Lötstopplack:** Der schmalste Steg zwischen Pads verschiedener Netze ist 0,200 mm breit.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten sind nicht auf der Platine gedruckt; die Bezeichner der Steckverbinder, des Tasters, der LED sowie der integrierten Schaltungen und Module sind gedruckt, außer U3 und U6. Die sechs Testpads sind mit ihrer Funktion beschriftet (3V3, EN, IO0, GND, TX, RX). Der Bestückungsplan [`Assembly_Thread-Border-Router_V1.3.0_top.pdf`](Assembly_Thread-Border-Router_V1.3.0_top.pdf) zeigt alle 120 Bezeichner, Pin 1 und die Polungsmarken. Seite 1 zeigt die ganze Platine, die Seiten 2 und 3 zeigen die obere und die untere Hälfte in größerem Maßstab. Seite 1 gibt es auch als Bild: [`Assembly_Thread-Border-Router_V1.3.0_top.png`](Assembly_Thread-Border-Router_V1.3.0_top.png).

</details>
