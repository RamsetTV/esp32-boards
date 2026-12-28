# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.0.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_DMX-Nano-LAN_V1.0.0.zip`, the bill of materials `BOM_DMX-Nano-LAN_V1.0.0.csv` and the placement file `CPL_DMX-Nano-LAN_V1.0.0.csv`.

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 126 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 130 parts, including the 4 through-hole parts as the last lines. The CPL lists all 140 positions, including the 10 test points TP1 to TP12 (without TP4 and TP8), which are bare copper pads without a part. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side.

## Parts soldered by hand

The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly. They are ordered together with the other parts (LCSC part numbers below) and soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J2 | XLR3 socket, female | NC3FAH1 | C368476 |
| J4 | RJ45 socket with PoE transformer | HY931147C | C91754 |
| JP1 | pin header, 2 pins (termination 120 ohm) | 254PZ-1x2P-V | C53055672 |
| U12 | isolated DC/DC converter | B0505S-1WR3 | C2992394 |

## Notes for the order

The order needs no request to the manufacturer; only the following options are set. The option names are those of the order form at JLCPCB.

| Option | Value |
|---|---|
| Layers | 4 |
| PCB thickness | 1.6 mm |
| Material | FR-4, TG 135 to 140 (standard) |
| Outer copper weight | 2 oz |
| Inner copper weight | 0.5 oz (standard) is sufficient. On inner layer 2 the 5 V line from the electronic fuse U1 and the 5 V line from the PoE module to the electronic fuse U2 have narrow points of about 0.5 mm; the PoE line also runs in parallel on both outer layers (0.6 mm each, 2 oz). In operation these lines carry at most about 0.45 A. A calculation of the current distribution in the copper gives a temperature rise below 1 K in operation and below about 10 K at the current limit of the electronic fuses (2.2 A). The values are calculated, not measured on a board. |
| Impedance control | No. The LAN pairs (top layer over the ground plane of inner layer 1) and the USB pair (bottom layer over a ground area of inner layer 2) are designed by approximation. |
| Via covering | Tented |
| Minimum via hole / diameter | 0.3 mm / (0.4 / 0.45 mm), the standard option |
| Surface finish | ENIG is recommended (W5500 with a pitch of 0.5 mm, module pads); lead-free HASL can also be ordered |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors, crystal Y1), and also the plus pin of the capacitors C8 and C13.
- **Vias:** tented vias are required. One via of the BOOT net lies under the push button SW1. All vias are covered with solder mask in the Gerber files.
- **Vias with 0.3 / 0.50 mm:** all 359 vias have a drill of 0.3 mm and a diameter of 0.50 mm.
- **Mounting holes:** the three mounting holes (M3) are plated vias of 3.2 / 6.0 mm and are listed in the via drill file. With tented vias their copper ring is covered by solder mask. All three are connected to GND of the logic side; none of them is on the DMX side.
- **Silkscreen outlines:** the outlines of the connectors J1 and J2 extend beyond the board edge, because the connectors protrude. Silkscreen outside the board outline is not printed.
- **Designators:** only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. Assembly drawing with all designators: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](Assembly_DMX-Nano-LAN_V1.0.0_top.pdf).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.0.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_DMX-Nano-LAN_V1.0.0.zip`, die Stückliste `BOM_DMX-Nano-LAN_V1.0.0.csv` und die Bestückungsdatei `CPL_DMX-Nano-LAN_V1.0.0.csv`.

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 126 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 130 Bauteile, die 4 bedrahteten Bauteile stehen in den letzten Zeilen. Die CPL enthält alle 140 Positionen einschließlich der 10 Testpunkte TP1 bis TP12 (ohne TP4 und TP8); das sind blanke Kupferflächen ohne Bauteil. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand zu lötende Bauteile

Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen. Sie werden mit den übrigen Bauteilen bestellt (LCSC-Nummern unten) und von Hand gelötet:

| Bezeichner | Bauteil | Teilenummer des Herstellers | LCSC |
|---|---|---|---|
| J2 | XLR3-Buchse, weiblich | NC3FAH1 | C368476 |
| J4 | RJ45-Buchse mit PoE-Übertrager | HY931147C | C91754 |
| JP1 | Stiftleiste, 2 Pin (Abschluss 120 Ohm) | 254PZ-1x2P-V | C53055672 |
| U12 | getrennter DC/DC-Wandler | B0505S-1WR3 | C2992394 |

## Hinweise für die Bestellung

Die Bestellung braucht keine Anfrage beim Hersteller; es werden nur die folgenden Optionen gesetzt. Die Namen der Optionen sind die des Bestellformulars bei JLCPCB.

| Option | Wert |
|---|---|
| Layers | 4 |
| PCB Thickness | 1,6 mm |
| Material | FR-4, TG 135 bis 140 (Standard) |
| Outer Copper Weight | 2 oz |
| Inner Copper Weight | 0,5 oz (Standard) reicht. Auf der Innenlage 2 haben die 5-V-Leitung von der elektronischen Sicherung U1 und die 5-V-Leitung vom PoE-Modul zur elektronischen Sicherung U2 Engstellen von etwa 0,5 mm; die PoE-Leitung läuft zusätzlich parallel auf beiden Außenlagen (je 0,6 mm, 2 oz). Im Betrieb führen diese Leitungen höchstens etwa 0,45 A. Eine Rechnung der Stromverteilung im Kupfer ergibt eine Erwärmung unter 1 K im Betrieb und unter etwa 10 K an der Strombegrenzung der elektronischen Sicherungen (2,2 A). Die Werte sind gerechnet, nicht an einer Platine gemessen. |
| Impedance Control | No. Die LAN-Paare (Oberseite über der Masseebene der Innenlage 1) und das USB-Paar (Unterseite über einer Massefläche der Innenlage 2) sind nach Näherung ausgelegt. |
| Via Covering | Tented |
| Min via hole/diameter | 0,3 mm / (0,4 / 0,45 mm), die Standardoption |
| Surface Finish | ENIG wird empfohlen (W5500 mit 0,5 mm Rastermaß, Modul-Pads); bleifreies HASL ist ebenfalls bestellbar |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren, Quarz Y1), dazu der Pluspol der Kondensatoren C8 und C13.
- **Vias:** Abgedeckte Vias sind nötig. Unter dem Taster SW1 liegt ein Via des Netzes BOOT. Alle Vias sind in den Gerber-Dateien mit Lötstopplack abgedeckt.
- **Vias mit 0,3 / 0,50 mm:** Alle 359 Vias haben eine Bohrung von 0,3 mm und einen Durchmesser von 0,50 mm.
- **Befestigungslöcher:** Die drei Befestigungslöcher (M3) sind durchkontaktierte Vias mit 3,2 / 6,0 mm und stehen in der Bohrdatei der Vias. Mit abgedeckten Vias liegt ihr Kupferring unter Lötstopplack. Alle drei sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite.
- **Umrisse im Bestückungsdruck:** Die Umrisse der Anschlüsse J1 und J2 reichen über den Platinenrand, weil die Anschlüsse überstehen. Bestückungsdruck außerhalb der Platinenkontur wird nicht gedruckt.
- **Bezeichner:** Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-LAN_V1.0.0_top.pdf`](Assembly_DMX-Nano-LAN_V1.0.0_top.pdf).

</details>
