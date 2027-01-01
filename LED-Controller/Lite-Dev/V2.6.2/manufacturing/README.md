# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.6.2 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

**Parts list changed on 2027-01-01:** C32 and C33 are now 4.7 µF (LCSC C29823) instead of 10 µF (C13585), and C34 is 220 nF (C64705) instead of 100 nF (C14663). The change is in both BOM files. The footprints, the CPL and the Gerber files are unchanged. The schematic still shows the previous values. Details: [page of the revision](../README.md#known-limits).

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Lite-Dev_V2.6.2.zip`, the bill of materials `BOM_LED-Controller-Lite-Dev_V2.6.2.csv` and the placement file `CPL_LED-Controller-Lite-Dev_V2.6.2.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 104 surface-mounted parts for machine assembly. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 126 parts, including the 22 through-hole parts. The CPL lists the same 126 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Assembly drawing of the top side: `Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf` (page 1 the whole board, pages 2 and 3 the upper and the lower half, enlarged) and `Assembly_LED-Controller-Lite-Dev_V2.6.2_top.png` (page 1 as image). It shows every designator, the part outlines and pin 1 or the cathode of every polarised part.

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1 and F3 to F6, XT60 connector J1, DC socket J2, socket strips J5, J6 and J7 for the DevKit, socket strips J8 and J9, fan connector J10, pin header J11, screw terminals J12 to J15, jumper header JP3, slide switch SW1, push button SW2 and infrared receiver U16.

## Notes for the order

- **Copper weight: 1 oz on the outer layers, 0.5 oz on the inner layers** (at JLCPCB: "Outer Copper Weight" 1 oz and "Inner Copper Weight" 0.5 oz). **Maximum continuous current: 6 A in total.** 2 oz copper cannot be ordered with these files: copper of different nets is only 0.138 mm apart at the narrowest place, and the annular ring at the fuse holder F4 is 0.20 mm. The current is calculated, not measured.
- **Fuse inserts:** the holders take blade fuses of the type Mini (32 V). F1, F3, F4, F5 and F6: 7.5 A. The inserts are listed at the end of the BOM in `Other/`; they are not part of the assembly.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.6.2, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

**Stückliste geändert am 01.01.2027:** C32 und C33 sind jetzt 4,7 µF (LCSC C29823) statt 10 µF (C13585), C34 ist 220 nF (C64705) statt 100 nF (C14663). Die Änderung steht in beiden BOM-Dateien. Die Bauformen, die CPL und die Gerber-Dateien sind unverändert. Der Schaltplan zeigt noch die bisherigen Werte. Einzelheiten: [Seite der Fassung](../README.md#bekannte-grenzen).

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Lite-Dev_V2.6.2.zip`, die Stückliste `BOM_LED-Controller-Lite-Dev_V2.6.2.csv` und die Bestückungsdatei `CPL_LED-Controller-Lite-Dev_V2.6.2.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 104 oberflächenmontierten Bauteile für die maschinelle Bestückung. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 126 Bauteile einschließlich der 22 bedrahteten Bauteile. Die CPL enthält dieselben 126 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Bestückungsplan der Oberseite: `Assembly_LED-Controller-Lite-Dev_V2.6.2_top.pdf` (Seite 1 die ganze Platine, Seiten 2 und 3 die obere und die untere Hälfte vergrößert) und `Assembly_LED-Controller-Lite-Dev_V2.6.2_top.png` (Seite 1 als Bild). Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode jedes gepolten Bauteils.

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1 und F3 bis F6, XT60-Anschluss J1, DC-Buchse J2, Buchsenleisten J5, J6 und J7 für das DevKit, Buchsenleisten J8 und J9, Lüfteranschluss J10, Stiftleiste J11, Schraubklemmen J12 bis J15, Stiftleiste JP3, Schiebeschalter SW1, Taster SW2 und Infrarot-Empfänger U16.

## Hinweise für die Bestellung

- **Kupferstärke: 1 oz auf den Außenlagen, 0,5 oz auf den Innenlagen** (bei JLCPCB: „Outer Copper Weight“ 1 oz und „Inner Copper Weight“ 0,5 oz). **Höchster Dauerstrom: 6 A gesamt.** 2 oz Kupfer lässt sich mit diesen Dateien nicht bestellen: Kupfer verschiedener Netze liegt an der engsten Stelle nur 0,138 mm auseinander, und der Restring am Sicherungshalter F4 beträgt 0,20 mm. Der Strom ist gerechnet, nicht gemessen.
- **Sicherungseinsätze:** Die Halter nehmen Flachsicherungen des Typs Mini (32 V) auf. F1, F3, F4, F5 und F6: 7,5 A. Die Einsätze stehen am Ende der Stückliste in `Other/`; sie gehören nicht zur Bestückung.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine.

</details>
