# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.8.1 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_IR-RF-Controller-Dev_V2.8.1.zip`, the bill of materials `BOM_IR-RF-Controller-Dev_V2.8.1.csv` and the placement file `CPL_IR-RF-Controller-Dev_V2.8.1.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 105 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 124 parts, including the 19 through-hole parts. The CPL lists all 141 positions, including the 17 test points. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has two copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: socket strips J2, J3 and J11 for the DevKit, connectors J4 to J10, jumper header JP1, relay K1, infrared LEDs LED2, LED3, LED4 and LED7, switch SW2, infrared receiver U5 and DC/DC converter U6. In addition, one jumper cap with a pitch of 2.54 mm is needed for JP1 (for example LCSC C100114); it is plugged on and is not part of the BOM.

## Notes for the order

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Copper and solder mask:** 1 oz copper; solder mask in any colour except black and white. 2 oz is not suitable, see the page of the revision.
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed. The assembly drawing [`Assembly_IR-RF-Controller-Dev_V2.8.1_top.pdf`](Assembly_IR-RF-Controller-Dev_V2.8.1_top.pdf) shows all 141 designators, pin 1 and the polarity marks. Page 1 shows the whole board, pages 2 and 3 show the upper and the lower half at a larger scale. Page 1 is also available as an image: [`Assembly_IR-RF-Controller-Dev_V2.8.1_top.png`](Assembly_IR-RF-Controller-Dev_V2.8.1_top.png).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.8.1, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_IR-RF-Controller-Dev_V2.8.1.zip`, die Stückliste `BOM_IR-RF-Controller-Dev_V2.8.1.csv` und die Bestückungsdatei `CPL_IR-RF-Controller-Dev_V2.8.1.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 105 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 124 Bauteile einschließlich der 19 bedrahteten Bauteile. Die CPL enthält alle 141 Positionen einschließlich der 17 Testpunkte. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat zwei Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Buchsenleisten J2, J3 und J11 für das DevKit, Anschlüsse J4 bis J10, Stiftleiste JP1, Relais K1, Infrarot-LEDs LED2, LED3, LED4 und LED7, Schalter SW2, Infrarot-Empfänger U5 und DC/DC-Wandler U6. Zusätzlich wird für JP1 eine Steckbrücke im Raster 2,54 mm gebraucht (zum Beispiel LCSC C100114); sie wird aufgesteckt und steht nicht in der BOM.

## Hinweise für die Bestellung

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Kupfer und Lötstopplack:** 1 oz Kupfer; Lötstopplack in jeder Farbe außer Schwarz und Weiß. 2 oz ist nicht geeignet, siehe die Seite der Fassung.
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine. Der Bestückungsplan [`Assembly_IR-RF-Controller-Dev_V2.8.1_top.pdf`](Assembly_IR-RF-Controller-Dev_V2.8.1_top.pdf) zeigt alle 141 Bezeichner, Pin 1 und die Polungsmarken. Seite 1 zeigt die ganze Platine, die Seiten 2 und 3 zeigen die obere und die untere Hälfte in größerem Maßstab. Seite 1 gibt es auch als Bild: [`Assembly_IR-RF-Controller-Dev_V2.8.1_top.png`](Assembly_IR-RF-Controller-Dev_V2.8.1_top.png).

</details>
