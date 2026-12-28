# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.6.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Nano_V2.6.0.zip`, the bill of materials `BOM_LED-Controller-Nano_V2.6.0.csv` and the placement file `CPL_LED-Controller-Nano_V2.6.0.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain all 43 parts of the board, including the through-hole parts fuse holder F1, DC socket J1 and output terminal J2. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists the same 43 parts. The CPL lists the same 43 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has two copper layers. All parts are on the top side.

## Notes for the order

- **Copper weight: 1 oz (35 µm) on both layers.** The board is designed and checked for this copper weight, the standard option at JLCPCB ("Outer Copper Weight" 1 oz). With 2 oz copper the solder mask bridge of 0.165 mm at the shield of the USB-C socket J3 would be narrower than the minimum of 0.20 mm that JLCPCB states for 2 oz. The current values on the page of the board apply to 1 oz.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.6.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Nano_V2.6.0.zip`, die Stückliste `BOM_LED-Controller-Nano_V2.6.0.csv` und die Bestückungsdatei `CPL_LED-Controller-Nano_V2.6.0.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten alle 43 Bauteile der Platine, auch die bedrahteten Bauteile Sicherungshalter F1, DC-Buchse J1 und Ausgangsklemme J2. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält dieselben 43 Bauteile. Die CPL enthält dieselben 43 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat zwei Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Hinweise für die Bestellung

- **Kupferstärke: 1 oz (35 µm) auf beiden Lagen.** Die Platine ist für diese Kupferstärke ausgelegt und geprüft, die Standardoption bei JLCPCB („Outer Copper Weight“ 1 oz). Mit 2 oz wäre der Lötstoppsteg von 0,165 mm am Schirm der USB-C-Buchse J3 schmaler als das Minimum von 0,20 mm, das JLCPCB für 2 oz angibt. Die Stromwerte auf der Seite der Platine gelten für 1 oz.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine.

</details>
