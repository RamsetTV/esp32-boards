# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.6.6 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Nano_V2.6.6.zip`, the bill of materials `BOM_LED-Controller-Nano_V2.6.6.csv` and the placement file `CPL_LED-Controller-Nano_V2.6.6.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 41 parts for machine assembly: the surface-mounted parts and the USB-C connector J3. The Gerber archive is the export from EasyEDA Pro without the file `FlyingProbeTesting.json`, which is not needed for the production. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists all 44 parts, including the 3 through-hole parts. The CPL lists the same 44 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the additional file for the order at JLCPCB (`How-to-order-PCB.txt`). |

Assembly drawing of the top side: `Assembly_LED-Controller-Nano_V2.6.6_top.pdf` (page 1 the whole board, pages 2 and 3 the left and the right half, enlarged) and `Assembly_LED-Controller-Nano_V2.6.6_top.png` (page 1 as image). It shows every designator, the part outlines and pin 1 or the cathode of every polarised part. The file `SHA256SUMS` lists the SHA-256 checksums of all files in this folder and its subfolders.

The board has two copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holder F1, DC socket J1 and output terminal J2.

## Notes for the order

- **Copper weight: 1 oz (35 µm) on both layers.** The board is designed and checked for this copper weight, the standard option at JLCPCB ("Outer Copper Weight" 1 oz). The narrowest solder mask bridge between pads of different nets is 0.16 mm, between the capacitors C9 and C10. The current values on the page of the board apply to 1 oz.
- **Fuse inserts:** the holders take blade fuses of the type Mini (32 V). F1: 4 A. The inserts are listed at the end of the BOM in `Other/`; they are not part of the assembly.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.6.6, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Nano_V2.6.6.zip`, die Stückliste `BOM_LED-Controller-Nano_V2.6.6.csv` und die Bestückungsdatei `CPL_LED-Controller-Nano_V2.6.6.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 41 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile und die USB-C-Buchse J3. Das Gerber-Archiv ist der Export aus EasyEDA Pro ohne die Datei `FlyingProbeTesting.json`, die für die Fertigung nicht nötig ist. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält alle 44 Bauteile einschließlich der 3 bedrahteten Bauteile. Die CPL enthält dieselben 44 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zusätzliche Datei für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`). |

Bestückungsplan der Oberseite: `Assembly_LED-Controller-Nano_V2.6.6_top.pdf` (Seite 1 die ganze Platine, Seiten 2 und 3 die linke und die rechte Hälfte vergrößert) und `Assembly_LED-Controller-Nano_V2.6.6_top.png` (Seite 1 als Bild). Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode jedes gepolten Bauteils. Die Datei `SHA256SUMS` enthält die SHA-256-Prüfsummen aller Dateien dieses Ordners und seiner Unterordner.

Die Platine hat zwei Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1, DC-Buchse J1 und Ausgangsklemme J2.

## Hinweise für die Bestellung

- **Kupferstärke: 1 oz (35 µm) auf beiden Lagen.** Die Platine ist für diese Kupferstärke ausgelegt und geprüft, die Standardoption bei JLCPCB („Outer Copper Weight“ 1 oz). Der schmalste Lötstoppsteg zwischen Pads verschiedener Netze ist 0,16 mm breit, zwischen den Kondensatoren C9 und C10. Die Stromwerte auf der Seite der Platine gelten für 1 oz.
- **Sicherungseinsätze:** Die Halter nehmen Flachsicherungen des Typs Mini (32 V) auf. F1: 4 A. Die Einsätze stehen am Ende der Stückliste in `Other/`; sie gehören nicht zur Bestückung.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine.

</details>
