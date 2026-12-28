# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.8.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Mini_V2.8.0.zip`, the bill of materials `BOM_LED-Controller-Mini_V2.8.0.csv` and the placement file `CPL_LED-Controller-Mini_V2.8.0.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 117 parts for machine assembly: the surface-mounted parts, the USB-C connector J3 and the through-hole parts input terminal J1, socket J4 for the infrared receiver and RESET button SW3. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 129 parts, including the 12 through-hole parts. The CPL lists the same 129 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1 to F4, DC socket J2, socket strips J8 and J9, pin header J11, screw terminals J12 and J13, slide switch SW1 and push button SW2.

## Notes for the order

- **Copper weight: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight (current-carrying capacity, track widths and spacing). It is selected for the order (at JLCPCB: "Outer Copper Weight" 2 oz and "Inner Copper Weight" 2 oz). The current values on the page of the board apply to this copper weight.
- **Solder mask at J3:** between the surface-mounted pads of J3 the solder mask bridges are 0.149 mm wide. For 2 oz copper, JLCPCB states a minimum solder mask bridge of 0.20 mm. The design check of JLCPCB (JLCDFM) marks these bridges, and a bridge below this value may be missing on the finished board. The pads of J3 are then soldered without a solder mask bridge between them.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed, except the two electrolytic capacitors C8 and C9.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.8.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Mini_V2.8.0.zip`, die Stückliste `BOM_LED-Controller-Mini_V2.8.0.csv` und die Bestückungsdatei `CPL_LED-Controller-Mini_V2.8.0.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 117 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile, die USB-C-Buchse J3 und die bedrahteten Bauteile Eingangsklemme J1, Buchse J4 für den Infrarot-Empfänger und RESET-Taster SW3. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 129 Bauteile einschließlich der 12 bedrahteten Bauteile. Die CPL enthält dieselben 129 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1 bis F4, DC-Buchse J2, Buchsenleisten J8 und J9, Stiftleiste J11, Schraubklemmen J12 und J13, Schiebeschalter SW1 und Taster SW2.

## Hinweise für die Bestellung

- **Kupferstärke: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt (Strombelastbarkeit, Leiterbahnbreiten und Abstände). Sie wird bei der Bestellung gewählt (bei JLCPCB: „Outer Copper Weight“ 2 oz und „Inner Copper Weight“ 2 oz). Die Stromwerte auf der Seite der Platine gelten für diese Kupferstärke.
- **Lötstopplack an J3:** Zwischen den oberflächenmontierten Pads von J3 sind die Lötstopplack-Stege 0,149 mm breit. Für 2 oz Kupfer nennt JLCPCB einen Mindeststeg von 0,20 mm. Die Entwurfsprüfung von JLCPCB (JLCDFM) markiert diese Stege, und ein Steg unter diesem Wert kann auf der fertigen Platine fehlen. Die Pads von J3 werden dann ohne Lötstopplack-Steg dazwischen gelötet.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine, außer bei den beiden Elektrolytkondensatoren C8 und C9.

</details>
