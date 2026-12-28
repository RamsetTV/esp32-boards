# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.8.8 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Lite_V2.8.8.zip`, the bill of materials `BOM_LED-Controller-Lite_V2.8.8.csv` and the placement file `CPL_LED-Controller-Lite_V2.8.8.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 190 parts for machine assembly: the surface-mounted parts and the USB-C connector J3. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 211 parts, including the 21 through-hole parts. The CPL lists the same 211 positions. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Assembly drawing of the top side: `Assembly_LED-Controller-Lite_V2.8.8_top.pdf` (page 1 the whole board, pages 2 and 3 the upper and the lower half, enlarged) and `Assembly_LED-Controller-Lite_V2.8.8_top.png` (page 1 as image). It shows every designator, the part outlines and pin 1 or the cathode of every polarised part. The file `SHA256SUMS` lists the SHA-256 checksums of all files in this folder and its subfolders.

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1 to F6, XT60 connector J1, DC socket J2, socket strips J8 and J9, fan connector J10, pin header J11, screw terminals J12 to J15, jumper header JP3, slide switch SW1, push buttons SW2 and SW3 and infrared receiver U16.

## Notes for the order

- **Copper weight: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight (current-carrying capacity, track widths and spacing). It is selected for the order (at JLCPCB: "Outer Copper Weight" 2 oz and "Inner Copper Weight" 2 oz). The current values on the page of the board apply to this copper weight.
- **Solder mask bridges:** the smallest solder mask bridge between pads of different nets is 0.1998 mm (between the pads 5 and 6 of the electronic fuse U22), measured in the Gerber files; the nominal value is 0.20 mm. This includes the bridges between the surface-mounted pads of J3. For 2 oz copper, JLCPCB states a minimum solder mask bridge of 0.20 mm.
- **Fuse inserts:** the holders take blade fuses of the type Mini (32 V). F1: 10 A; F3, F4, F5 and F6: 7.5 A; F2: 5 A. The inserts are listed at the end of the BOM in `Other/`; they are not part of the assembly.
- **Rotation:** the rotation values are taken from EasyEDA Pro, with one correction: in `JLCPCB/`, C8 and C9 are set to 270° instead of 90°, because the JLCPCB library shows this capacitor (C542207) turned by 180°. The CPL in `Other/` contains the unchanged values. After this correction, the rotation of all 190 parts agrees by calculation with the footprints of the JLCPCB library. On the board, the positive pole of C8 and C9 is connected to the supply input. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, electrolytic capacitors, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed, and neither is the designator of the LED LED1 (its position is labelled REVERSED).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.8.8, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Lite_V2.8.8.zip`, die Stückliste `BOM_LED-Controller-Lite_V2.8.8.csv` und die Bestückungsdatei `CPL_LED-Controller-Lite_V2.8.8.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 190 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile und die USB-C-Buchse J3. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 211 Bauteile einschließlich der 21 bedrahteten Bauteile. Die CPL enthält dieselben 211 Positionen. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Bestückungsplan der Oberseite: `Assembly_LED-Controller-Lite_V2.8.8_top.pdf` (Seite 1 die ganze Platine, Seiten 2 und 3 die obere und die untere Hälfte vergrößert) und `Assembly_LED-Controller-Lite_V2.8.8_top.png` (Seite 1 als Bild). Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode jedes gepolten Bauteils. Die Datei `SHA256SUMS` enthält die SHA-256-Prüfsummen aller Dateien dieses Ordners und seiner Unterordner.

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1 bis F6, XT60-Anschluss J1, DC-Buchse J2, Buchsenleisten J8 und J9, Lüfteranschluss J10, Stiftleiste J11, Schraubklemmen J12 bis J15, Stiftleiste JP3, Schiebeschalter SW1, Taster SW2 und SW3 und Infrarot-Empfänger U16.

## Hinweise für die Bestellung

- **Kupferstärke: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt (Strombelastbarkeit, Leiterbahnbreiten und Abstände). Sie wird bei der Bestellung gewählt (bei JLCPCB: „Outer Copper Weight“ 2 oz und „Inner Copper Weight“ 2 oz). Die Stromwerte auf der Seite der Platine gelten für diese Kupferstärke.
- **Lötstopplack-Stege:** Der kleinste Lötstopplack-Steg zwischen Pads verschiedener Netze ist 0,1998 mm breit (zwischen den Pads 5 und 6 der elektronischen Sicherung U22), gemessen an den Gerber-Dateien; das Nennmaß ist 0,20 mm. Die Stege zwischen den oberflächenmontierten Pads von J3 sind eingeschlossen. Für 2 oz Kupfer nennt JLCPCB einen Mindeststeg von 0,20 mm.
- **Sicherungseinsätze:** Die Halter nehmen Flachsicherungen des Typs Mini (32 V) auf. F1: 10 A; F3, F4, F5 und F6: 7,5 A; F2: 5 A. Die Einsätze stehen am Ende der Stückliste in `Other/`; sie gehören nicht zur Bestückung.
- **Drehung:** Die Drehwerte stammen aus EasyEDA Pro, mit einer Korrektur: In `JLCPCB/` stehen C8 und C9 auf 270° statt 90°, weil dieser Kondensator (C542207) in der Bibliothek von JLCPCB um 180° gedreht ist. Die CPL in `Other/` enthält die unveränderten Werte. Mit dieser Korrektur stimmt die Drehung aller 190 Bauteile rechnerisch mit den Footprints der JLCPCB-Bibliothek überein. Auf der Platine liegt der Pluspol von C8 und C9 am Versorgungseingang. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, Elektrolytkondensatoren, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine, ebenso der Bezeichner der LED LED1 (ihr Platz ist mit REVERSED beschriftet).

</details>
