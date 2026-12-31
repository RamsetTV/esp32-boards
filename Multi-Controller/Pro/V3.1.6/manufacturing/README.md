# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision Pro V3.1.6 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_Multi-Controller-Pro_V3.1.6.zip`, the bill of materials `BOM_Multi-Controller-Pro_V3.1.6.csv` and the placement file `CPL_Multi-Controller-Pro_V3.1.6.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 183 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the export from EasyEDA Pro without the file `FlyingProbeTesting.json`, which is not needed for the production. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 199 parts, including the through-hole parts. The CPL lists all 218 positions, including the 19 test points. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the additional file for the order at JLCPCB (`How-to-order-PCB.txt`). |

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: connectors J4 to J10 and J12, relay K1, infrared LEDs LED2, LED3, LED4 and LED7, switch SW3, infrared receiver U5 and DC/DC converter U6.

## Notes for the order

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors, crystal Y1), and also the plus pin of the polymer capacitors C22, C28 and C67.
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Layer stackup:** JLC04161H-7628 at JLCPCB (4 layers, 1.6 mm, prepreg 7628 with 0.21 mm between the outer and the inner layers, inner copper 0.5 oz). According to the [stackup page of JLCPCB](https://jlcpcb.com/impedance) the default "No requirement" uses the same prepreg, so no other setting is needed. A stackup with a thinner prepreg, for example JLC04161H-3313, is not selected.
- **Copper and solder mask:** 1 oz copper outside; solder mask in any colour except black and white. The narrowest solder mask bridge, between the pins of the Ethernet controller U15, is 0.1298 mm wide in the manufacturing data. JLCPCB states a minimum of 0.10 mm for green, red, yellow, blue and purple, 0.13 mm for black and white, and 0.20 mm for 2 oz copper.
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed. The assembly drawing [`Assembly_Multi-Controller-Pro_V3.1.6_top.pdf`](Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) shows all 218 designators, pin 1 and the polarity marks. Page 1 shows the whole board, pages 2 and 3 show the upper and the lower half at a larger scale. Page 1 is also available as an image: [`Assembly_Multi-Controller-Pro_V3.1.6_top.png`](Assembly_Multi-Controller-Pro_V3.1.6_top.png).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung Pro V3.1.6, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_Multi-Controller-Pro_V3.1.6.zip`, die Stückliste `BOM_Multi-Controller-Pro_V3.1.6.csv` und die Bestückungsdatei `CPL_Multi-Controller-Pro_V3.1.6.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 183 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der Export aus EasyEDA Pro ohne die Datei `FlyingProbeTesting.json`, die für die Fertigung nicht nötig ist. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 199 Bauteile einschließlich der bedrahteten Bauteile. Die CPL enthält alle 218 Positionen einschließlich der 19 Testpunkte. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zusätzliche Datei für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Anschlüsse J4 bis J10 und J12, Relais K1, Infrarot-LEDs LED2, LED3, LED4 und LED7, Schalter SW3, Infrarot-Empfänger U5 und DC/DC-Wandler U6.

## Hinweise für die Bestellung

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren, Quarz Y1), dazu der Pluspol der Polymer-Kondensatoren C22, C28 und C67.
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Lagenaufbau:** bei JLCPCB JLC04161H-7628 (4 Lagen, 1,6 mm, Prepreg 7628 mit 0,21 mm zwischen Außen- und Innenlagen, Innenlagen 0,5 oz). Laut der [Seite von JLCPCB zum Lagenaufbau](https://jlcpcb.com/impedance) verwendet die Voreinstellung „No requirement“ dasselbe Prepreg, eine andere Einstellung ist also nicht nötig. Ein Aufbau mit dünnerem Prepreg, zum Beispiel JLC04161H-3313, wird nicht gewählt.
- **Kupfer und Lötstopplack:** außen 1 oz Kupfer; Lötstopplack in jeder Farbe außer Schwarz und Weiß. Der schmalste Lötstoppsteg liegt zwischen den Pins des Ethernet-Bausteins U15 und ist in den Fertigungsdaten 0,1298 mm breit. JLCPCB nennt als Mindestmaß 0,10 mm für Grün, Rot, Gelb, Blau und Violett, 0,13 mm für Schwarz und Weiß und 0,20 mm bei 2 oz Kupfer.
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine. Der Bestückungsplan [`Assembly_Multi-Controller-Pro_V3.1.6_top.pdf`](Assembly_Multi-Controller-Pro_V3.1.6_top.pdf) zeigt alle 218 Bezeichner, Pin 1 und die Polungsmarken. Seite 1 zeigt die ganze Platine, die Seiten 2 und 3 zeigen die obere und die untere Hälfte in größerem Maßstab. Seite 1 gibt es auch als Bild: [`Assembly_Multi-Controller-Pro_V3.1.6_top.png`](Assembly_Multi-Controller-Pro_V3.1.6_top.png).

</details>
