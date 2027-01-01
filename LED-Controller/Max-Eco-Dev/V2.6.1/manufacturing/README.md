# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.6.1 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Max-Eco-Dev_V2.6.1.zip`, the bill of materials `BOM_LED-Controller-Max-Eco-Dev_V2.6.1.csv` and the placement file `CPL_LED-Controller-Max-Eco-Dev_V2.6.1.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 152 parts for machine assembly: the surface-mounted parts. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 183 parts, including the 31 through-hole parts. The CPL lists the same 183 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Assembly drawing of the top side: `Assembly_LED-Controller-Max-Eco-Dev_V2.6.1_top.pdf` (page 1 the whole board, pages 2 and 3 the left and the right half, enlarged) and `Assembly_LED-Controller-Max-Eco-Dev_V2.6.1_top.png` (page 1 as image). It shows every designator, the part outlines and pin 1 or the cathode of every polarised part.

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1 and F3 to F10, XT60 connector J1, DC socket J2, socket strips J5, J6 and J7 for the DevKit, socket strips J8 and J9, fan connector J10, pin header J11, screw terminals J12 to J19, jumper headers JP2 and JP3, slide switch SW1, push button SW2 and infrared receiver U16.

## Notes for the order

- **Copper weight: 1 oz on the outer layers, 0.5 oz on the inner layers** (at JLCPCB: "Outer Copper Weight" 1 oz and "Inner Copper Weight" 0.5 oz). **Maximum continuous current: 6 A in total.** The current is calculated, not measured.
- **Solder mask:** the colours black and white are not suitable, because the narrowest web of the solder mask is 0.118 mm wide.
- **Fuse inserts:** the holders take blade fuses of the type Mini (32 V). F1 and F3 to F10: 7.5 A; if the board is supplied through the DC socket J2, F1 has 5 A or less. The inserts are listed at the end of the BOM in `Other/`; they are not part of the assembly.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.6.1, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Max-Eco-Dev_V2.6.1.zip`, die Stückliste `BOM_LED-Controller-Max-Eco-Dev_V2.6.1.csv` und die Bestückungsdatei `CPL_LED-Controller-Max-Eco-Dev_V2.6.1.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 152 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 183 Bauteile einschließlich der 31 bedrahteten Bauteile. Die CPL enthält dieselben 183 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Bestückungsplan der Oberseite: `Assembly_LED-Controller-Max-Eco-Dev_V2.6.1_top.pdf` (Seite 1 die ganze Platine, Seiten 2 und 3 die linke und die rechte Hälfte vergrößert) und `Assembly_LED-Controller-Max-Eco-Dev_V2.6.1_top.png` (Seite 1 als Bild). Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode jedes gepolten Bauteils.

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1 und F3 bis F10, XT60-Anschluss J1, DC-Buchse J2, Buchsenleisten J5, J6 und J7 für das DevKit, Buchsenleisten J8 und J9, Lüfteranschluss J10, Stiftleiste J11, Schraubklemmen J12 bis J19, Stiftleisten JP2 und JP3, Schiebeschalter SW1, Taster SW2 und Infrarot-Empfänger U16.

## Hinweise für die Bestellung

- **Kupferstärke: 1 oz auf den Außenlagen, 0,5 oz auf den Innenlagen** (bei JLCPCB: „Outer Copper Weight“ 1 oz und „Inner Copper Weight“ 0,5 oz). **Höchster Dauerstrom: 6 A gesamt.** Der Strom ist gerechnet, nicht gemessen.
- **Lötstopplack:** Die Farben Schwarz und Weiß sind nicht geeignet, weil der schmalste Steg des Lötstopplacks 0,118 mm breit ist.
- **Sicherungseinsätze:** Die Halter nehmen Flachsicherungen des Typs Mini (32 V) auf. F1 und F3 bis F10: 7,5 A; wird die Platine über die DC-Buchse J2 versorgt, hat F1 höchstens 5 A. Die Einsätze stehen am Ende der Stückliste in `Other/`; sie gehören nicht zur Bestückung.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine.

</details>
