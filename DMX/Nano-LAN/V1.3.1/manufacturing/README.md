# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.3.1 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_DMX-Nano-LAN_V1.3.1.zip`, the bill of materials `BOM_DMX-Nano-LAN_V1.3.1.csv` and the placement file `CPL_DMX-Nano-LAN_V1.3.1.csv`.

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 133 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 137 parts, including the 4 through-hole parts as the last lines. The CPL lists all 147 positions, including the 10 test points TP1 to TP12 (without TP4 and TP8), which are bare copper pads without a part. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side.

## Parts soldered by hand

The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly. They are ordered together with the other parts (LCSC part numbers below) and soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J2 | XLR3 socket, female | NC3FAH1 | C368476 |
| J4 | RJ45 socket with PoE transformer | HY931147C | C91754 |
| JP1 | pin header, 2 pins (termination 120 ohm) | 254PZ-1x2P-V | C53055672 |
| – | jumper cap, 2 contacts, pitch 2.54 mm, for JP1 (plugged on, not soldered, not part of the BOM) | any cap for pin headers with 2.54 mm | C100114 |
| U12 | isolated DC/DC converter | B0505S-1WR3 | C2992394 |

## Notes for the order

The order needs no request to the manufacturer; only the following options are set. The option names are those of the order form at JLCPCB.

| Option | Value |
|---|---|
| Layers | 4 |
| PCB thickness | 1.6 mm |
| Material | FR-4, TG 135 to 140 (standard) |
| Outer copper weight | 1 oz. 2 oz is not suitable: two solder pads of the USB-C socket J1 have an annular ring of 0.2 mm, JLCPCB requires 0.254 mm for 2 oz. |
| Inner copper weight and layer stackup | 1 oz inner layers. The default of 0.5 oz must be changed. The name of the stackup is to be checked in the order form after 1 oz has been selected. On inner layer 2 the 5 V line from the electronic fuse U1 and the 5 V line from the PoE module to the electronic fuse U2 have narrow points of about 0.5 mm; the PoE line also runs in parallel on both outer layers (0.6 mm each, 1 oz). In operation these lines carry at most about 0.45 A. A calculation of the current distribution in the copper gives a temperature rise of about 1 K in operation and up to about 20 K on these lines at the current limit of the electronic fuses (2.2 A); the short sections of 0.3 mm at the pins of the fuses reach up to about 50 K in this fault case. The values are calculated, not measured on a board. |
| Impedance control | No. The LAN pairs (top layer over the ground plane of inner layer 1) and the USB pair (bottom layer over a ground area of inner layer 2) are designed by approximation. |
| Via covering | Tented |
| Minimum via hole / diameter | The smallest drill is 0.2 mm (diameter 0.4 mm). The option that covers this drill is to be chosen; whether it costs extra is to be checked in the order form. |
| Surface finish | ENIG is recommended (W5500 with a pitch of 0.5 mm, module pads); lead-free HASL can also be ordered |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors, crystal Y1), and also the plus pin of the capacitors C8 and C13.
- **Push button SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Second source with the same recommended land pattern, height and operating force: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** tented vias are required. One via of the BOOT net lies under the push button SW1. All 369 vias are covered with solder mask in the Gerber files. 366 vias have a drill of 0.3 mm (diameter 0.50 mm); 1 via has a drill of 0.25 mm (diameter 0.45 mm); 2 vias have a drill of 0.2 mm (diameter 0.40 mm). The smallest vias use drills below the standard option, see the table above.
- **Mounting holes:** the three mounting holes (M3) are plated vias of 3.2 / 6.0 mm and are listed in the via drill file. With tented vias their copper ring is covered by solder mask. All three are connected to GND of the logic side; none of them is on the DMX side.
- **Silkscreen outlines:** the outlines of the connectors J1, J2 and J4 extend beyond the board edge, because the connectors protrude. Silkscreen outside the board outline is not printed.
- **Designators:** only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. Assembly drawing with all designators: [`Assembly_DMX-Nano-LAN_V1.3.1_top.pdf`](Assembly_DMX-Nano-LAN_V1.3.1_top.pdf).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.3.1, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_DMX-Nano-LAN_V1.3.1.zip`, die Stückliste `BOM_DMX-Nano-LAN_V1.3.1.csv` und die Bestückungsdatei `CPL_DMX-Nano-LAN_V1.3.1.csv`.

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 133 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 137 Bauteile, die 4 bedrahteten Bauteile stehen in den letzten Zeilen. Die CPL enthält alle 147 Positionen einschließlich der 10 Testpunkte TP1 bis TP12 (ohne TP4 und TP8); das sind blanke Kupferflächen ohne Bauteil. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand zu lötende Bauteile

Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen. Sie werden mit den übrigen Bauteilen bestellt (LCSC-Nummern unten) und von Hand gelötet:

| Bezeichner | Bauteil | Teilenummer des Herstellers | LCSC |
|---|---|---|---|
| J2 | XLR3-Buchse, weiblich | NC3FAH1 | C368476 |
| J4 | RJ45-Buchse mit PoE-Übertrager | HY931147C | C91754 |
| JP1 | Stiftleiste, 2 Pin (Abschluss 120 Ohm) | 254PZ-1x2P-V | C53055672 |
| – | Steckbrücke, 2 Kontakte, Raster 2,54 mm, für JP1 (gesteckt, nicht gelötet, nicht in der BOM enthalten) | beliebige Brücke für Stiftleisten mit 2,54 mm | C100114 |
| U12 | getrennter DC/DC-Wandler | B0505S-1WR3 | C2992394 |

## Hinweise für die Bestellung

Die Bestellung braucht keine Anfrage beim Hersteller; es werden nur die folgenden Optionen gesetzt. Die Namen der Optionen sind die des Bestellformulars bei JLCPCB.

| Option | Wert |
|---|---|
| Layers | 4 |
| PCB Thickness | 1,6 mm |
| Material | FR-4, TG 135 bis 140 (Standard) |
| Outer Copper Weight | 1 oz. 2 oz ist nicht geeignet: Zwei Lötpads der USB-C-Buchse J1 haben einen Restring von 0,2 mm, JLCPCB verlangt bei 2 oz 0,254 mm. |
| Inner Copper Weight und Layer Stackup | Innenlagen 1 oz. Der Standardwert 0,5 oz muss umgestellt werden. Die Bezeichnung des Lagenaufbaus ist im Bestellformular abzulesen, nachdem 1 oz gewählt ist. Auf der Innenlage 2 haben die 5-V-Leitung von der elektronischen Sicherung U1 und die 5-V-Leitung vom PoE-Modul zur elektronischen Sicherung U2 Engstellen von etwa 0,5 mm; die PoE-Leitung läuft zusätzlich parallel auf beiden Außenlagen (je 0,6 mm, 1 oz). Im Betrieb führen diese Leitungen höchstens etwa 0,45 A. Eine Rechnung der Stromverteilung im Kupfer ergibt eine Erwärmung von etwa 1 K im Betrieb und bis etwa 20 K auf diesen Leitungen an der Stromgrenze der elektronischen Sicherungen (2,2 A); die kurzen Stücke von 0,3 mm an den Anschlüssen der Sicherungen erreichen in diesem Fehlerfall bis etwa 50 K. Die Werte sind gerechnet, nicht an einer Platine gemessen. |
| Impedance Control | No. Die LAN-Paare (Oberseite über der Masseebene der Innenlage 1) und das USB-Paar (Unterseite über einer Massefläche der Innenlage 2) sind nach Näherung ausgelegt. |
| Via Covering | Tented |
| Min via hole/diameter | Die kleinste Bohrung ist 0,2 mm (Durchmesser 0,4 mm). Gewählt wird die Option, die diese Bohrung einschließt; ob sie einen Aufpreis kostet, wird im Bestellformular geprüft. |
| Surface Finish | ENIG wird empfohlen (W5500 mit 0,5 mm Rastermaß, Modul-Pads); bleifreies HASL ist ebenfalls bestellbar |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren, Quarz Y1), dazu der Pluspol der Kondensatoren C8 und C13.
- **Taster SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Zweite Quelle mit gleichem empfohlenem Landmuster, gleicher Höhe und gleicher Betätigungskraft: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** abgedeckte Vias (tented) sind erforderlich. Unter dem Taster SW1 liegt ein Via des Netzes BOOT. Alle 369 Vias sind in den Gerber-Dateien mit Lötstopplack abgedeckt. 366 Vias haben eine Bohrung von 0,3 mm (Durchmesser: 0,50 mm); 1 Via hat eine Bohrung von 0,25 mm (Durchmesser: 0,45 mm); 2 Vias haben eine Bohrung von 0,2 mm (Durchmesser: 0,40 mm). Die kleinsten Vias haben Bohrungen unterhalb der Standardoption, siehe die Tabelle oben.
- **Befestigungslöcher:** Die drei Befestigungslöcher (M3) sind durchkontaktierte Vias mit 3,2 / 6,0 mm und stehen in der Bohrdatei der Vias. Mit abgedeckten Vias liegt ihr Kupferring unter Lötstopplack. Alle drei sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite.
- **Umrisse im Bestückungsdruck:** Die Umrisse der Anschlüsse J1, J2 und J4 reichen über den Platinenrand, weil die Anschlüsse überstehen. Bestückungsdruck außerhalb der Platinenkontur wird nicht gedruckt.
- **Bezeichner:** Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-LAN_V1.3.1_top.pdf`](Assembly_DMX-Nano-LAN_V1.3.1_top.pdf).

</details>
