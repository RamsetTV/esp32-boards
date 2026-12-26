# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision Pro V3.1.2 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_IR-RF-Controller-Pro_V3.1.2.zip`, the bill of materials `BOM_IR-RF-Controller-Pro_V3.1.2.csv` and the placement file `CPL_IR-RF-Controller-Pro_V3.1.2.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 175 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 191 parts, including the through-hole parts. The CPL lists all 210 positions, including the 19 test points. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: connectors J4 to J10 and J12, relay K1, infrared LEDs LED2, LED3, LED4 and LED7, switch SW3, infrared receiver U5 and DC/DC converter U6.

## Notes for the order

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors, crystal Y1), and also the plus pin of the polymer capacitors C22 and C28.
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Copper and solder mask:** 1 oz copper; solder mask in any colour except black and white. The narrowest solder mask bridge, between the pins of the Ethernet controller U15, is 0.1298 mm wide in the manufacturing data. JLCPCB states a minimum of 0.10 mm for green, red, yellow, blue and purple, 0.13 mm for black and white, and 0.20 mm for 2 oz copper.
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed. The assembly drawing [`Assembly_IR-RF-Controller-Pro_V3.1.2_top.pdf`](Assembly_IR-RF-Controller-Pro_V3.1.2_top.pdf) shows all 210 designators, pin 1 and the polarity marks. Page 1 shows the whole board, pages 2 and 3 show the upper and the lower half at a larger scale. Page 1 is also available as an image: [`Assembly_IR-RF-Controller-Pro_V3.1.2_top.png`](Assembly_IR-RF-Controller-Pro_V3.1.2_top.png).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung Pro V3.1.2, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_IR-RF-Controller-Pro_V3.1.2.zip`, die Stückliste `BOM_IR-RF-Controller-Pro_V3.1.2.csv` und die Bestückungsdatei `CPL_IR-RF-Controller-Pro_V3.1.2.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 175 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 191 Bauteile einschließlich der bedrahteten Bauteile. Die CPL enthält alle 210 Positionen einschließlich der 19 Testpunkte. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Anschlüsse J4 bis J10 und J12, Relais K1, Infrarot-LEDs LED2, LED3, LED4 und LED7, Schalter SW3, Infrarot-Empfänger U5 und DC/DC-Wandler U6.

## Hinweise für die Bestellung

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren, Quarz Y1), dazu der Pluspol der Polymer-Kondensatoren C22 und C28.
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Kupfer und Lötstopplack:** 1 oz Kupfer; Lötstopplack in jeder Farbe außer Schwarz und Weiß. Der schmalste Lötstoppsteg liegt zwischen den Pins des Ethernet-Bausteins U15 und ist in den Fertigungsdaten 0,1298 mm breit. JLCPCB nennt als Mindestmaß 0,10 mm für Grün, Rot, Gelb, Blau und Violett, 0,13 mm für Schwarz und Weiß und 0,20 mm bei 2 oz Kupfer.
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine. Der Bestückungsplan [`Assembly_IR-RF-Controller-Pro_V3.1.2_top.pdf`](Assembly_IR-RF-Controller-Pro_V3.1.2_top.pdf) zeigt alle 210 Bezeichner, Pin 1 und die Polungsmarken. Seite 1 zeigt die ganze Platine, die Seiten 2 und 3 zeigen die obere und die untere Hälfte in größerem Maßstab. Seite 1 gibt es auch als Bild: [`Assembly_IR-RF-Controller-Pro_V3.1.2_top.png`](Assembly_IR-RF-Controller-Pro_V3.1.2_top.png).

</details>
