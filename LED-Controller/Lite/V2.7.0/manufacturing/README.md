# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.7.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Lite_V2.7.0.zip`, the bill of materials `BOM_LED-Controller-Lite_V2.7.0.csv` and the placement file `CPL_LED-Controller-Lite_V2.7.0.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 133 parts for machine assembly: 132 surface-mounted parts and the USB-C connector J3. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 154 parts, including the 21 through-hole parts. The CPL lists 154 positions. The export from EasyEDA Pro did not contain the reset button SW3; its line was added afterwards, with the position and the rotation taken from the drill holes in the Gerber files. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1 to F6, XT60 connector J1, DC socket J2, socket strips J8 and J9, fan connector J10, pin header J11, screw terminals J12 to J15, jumper header JP3, slide switch SW1, push buttons SW2 and SW3 and infrared receiver U16.

## Assembly drawing

The assembly drawing [`Assembly_LED-Controller-Lite_V2.7.0_top.pdf`](Assembly_LED-Controller-Lite_V2.7.0_top.pdf) shows all 154 designators, pin 1 and the polarity marks. Page 1 shows the whole board, pages 2 and 3 show the upper and the lower half at a larger scale. Page 1 is also available as an image: [`Assembly_LED-Controller-Lite_V2.7.0_top.png`](Assembly_LED-Controller-Lite_V2.7.0_top.png).

## Notes for the order

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Mixed assembly:** the USB-C connector J3 has through-hole shield pins. In the files for JLCPCB it is listed together with the surface-mounted parts.
- **Solder mask at J3:** in the Gerber archive, the solder mask expansion at the 12 surface-mounted pads of J3 is reduced to 0.038 mm (1.5 mil), so that the solder mask bridges between these pads are at least 0.12 mm wide. The design check of JLCPCB (JLCDFM) still marks these bridges.
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors and inductors are not printed.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.7.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Lite_V2.7.0.zip`, die Stückliste `BOM_LED-Controller-Lite_V2.7.0.csv` und die Bestückungsdatei `CPL_LED-Controller-Lite_V2.7.0.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 133 Bauteile für die maschinelle Bestückung: 132 oberflächenmontierte Bauteile und die USB-C-Buchse J3. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 154 Bauteile einschließlich der 21 bedrahteten Bauteile. Die CPL enthält 154 Positionen. Im Export aus EasyEDA Pro fehlte der RESET-Taster SW3; seine Zeile wurde nachträglich ergänzt, Lage und Drehung stammen aus den Bohrungen in den Gerber-Dateien. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1 bis F6, XT60-Anschluss J1, DC-Buchse J2, Buchsenleisten J8 und J9, Lüfteranschluss J10, Stiftleiste J11, Schraubklemmen J12 bis J15, Stiftleiste JP3, Schiebeschalter SW1, Taster SW2 und SW3 und Infrarot-Empfänger U16.

## Bestückungsplan

Der Bestückungsplan [`Assembly_LED-Controller-Lite_V2.7.0_top.pdf`](Assembly_LED-Controller-Lite_V2.7.0_top.pdf) zeigt alle 154 Bezeichner, Pin 1 und die Polungsmarken. Seite 1 zeigt die ganze Platine, die Seiten 2 und 3 zeigen die obere und die untere Hälfte in größerem Maßstab. Seite 1 gibt es auch als Bild: [`Assembly_LED-Controller-Lite_V2.7.0_top.png`](Assembly_LED-Controller-Lite_V2.7.0_top.png).

## Hinweise für die Bestellung

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Gemischte Bestückung:** Die USB-C-Buchse J3 hat bedrahtete Schirmpins. In den Dateien für JLCPCB steht sie zusammen mit den oberflächenmontierten Bauteilen.
- **Lötstopplack an J3:** Im Gerber-Archiv ist die Lötstopplack-Erweiterung an den 12 oberflächenmontierten Pads von J3 auf 0,038 mm (1,5 mil) verkleinert, sodass die Lötstopplack-Stege zwischen diesen Pads mindestens 0,12 mm breit sind. Die Entwurfsprüfung von JLCPCB (JLCDFM) markiert diese Stege weiterhin.
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen fehlen auf der Platine.

</details>
