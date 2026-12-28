# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.1.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic, orientation of the parts) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 165 parts for machine assembly, including the USB-C connector J1. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 174 parts, including the 9 through-hole parts as the last lines. The CPL lists 190 positions including the test pads TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, TP10, TP11, TP12, TP13, TP14, TP15, TP16, which are bare copper without a part. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has four copper layers. All parts are on the top side.

## Parts soldered by hand

The through-hole parts are listed only in the BOM in `Other/` and are soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J2 | DMX 1: XLR3 socket, female | NC3FAH1 | C368476 |
| J3 | DMX 1: XLR5 socket, female | NC5FAH | C368501 |
| J4 | DMX 2: XLR3 socket, female | NC3FAH1 | C368476 |
| J5 | DMX 2: XLR5 socket, female | NC5FAH | C368501 |
| J6 | RJ45 socket with PoE transformer | HY931147C | C91754 |
| JP1 | pin header, 2 pins (termination of DMX 1) | 254PZ-1x2P-V | C53055672 |
| JP2 | pin header, 2 pins (termination of DMX 2) | 254PZ-1x2P-V | C53055672 |
| – | jumper cap, 2 contacts, pitch 2.54 mm, for JP1 and JP2 (2 pieces) (plugged on, not soldered, not part of the BOM) | any cap for pin headers with 2.54 mm | C100114 |
| U12 | isolated DC/DC converter of DMX 1 | B0505S-1WR3 | C2992394 |
| U22 | isolated DC/DC converter of DMX 2 | B0505S-1WR3 | C2992394 |

## Notes for the order

| Option | Value |
|---|---|
| Layers | 4 |
| Dimensions | 100 x 78 mm |
| PCB thickness | 1.6 mm |
| Outer copper weight | 1 oz |
| Inner copper weight and layer stackup | 1 oz inner layers required (JLC stackup JLC041611-7628). The default of 0.5 oz must be changed. The name of the stackup is to be checked in the order form. |
| Via covering | Tented |
| Minimum via hole | 0.25 mm (the option that covers this drill is to be chosen) |
| Surface finish | ENIG is recommended (packages with a pitch of 0.45 and 0.5 mm) |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. The orientation was compared by calculation with the library of JLCPCB. In the placement preview, pin 1 or the cathode mark of every polarised part must still be checked.
- **Push button SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Second source with the same recommended land pattern, height and operating force: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** 374 vias including the 3 plated mounting holes (3 with a drill of 3.2 mm, 201 with a drill of 0.3 mm, 170 with a drill of 0.25 mm). 9 vias are open in the solder mask. 12 of the vias with a drill of 0.3 mm lie in the ground pad of the ESP32-S3 module and have a diameter of 0.40 mm, the published minimum of JLCPCB. The design check of the order form can show a warning for them.
- **Mounting holes:** M3, 3.2 mm. H1 and H2 have no copper (NPTH drill file) and are not connected to any net. The others are plated and connected to GND.
- **Assembly drawing** with all designators: [`Assembly_DMX-Duo-LAN_V1.1.0_top.pdf`](Assembly_DMX-Duo-LAN_V1.1.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.1.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Netzliste gegen den Schaltplan, Orientierung der Bauteile) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Vor einer Bestellung ist die Seite der Fassung ([README.md](../README.md)) zu lesen. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 165 Bauteilen für die maschinelle Bestückung, einschließlich der USB-C-Buchse J1. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 174 Bauteile, die 9 bedrahteten stehen in den letzten Zeilen. Die CPL enthält 190 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP7, TP8, TP9, TP10, TP11, TP12, TP13, TP14, TP15, TP16; das sind blanke Kupferflächen ohne Bauteil. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand gelötete Bauteile

Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und werden von Hand gelötet:

| Bezeichner | Bauteil | Herstellernummer | LCSC |
|---|---|---|---|
| J2 | DMX 1: XLR3-Buchse | NC3FAH1 | C368476 |
| J3 | DMX 1: XLR5-Buchse | NC5FAH | C368501 |
| J4 | DMX 2: XLR3-Buchse | NC3FAH1 | C368476 |
| J5 | DMX 2: XLR5-Buchse | NC5FAH | C368501 |
| J6 | RJ45-Buchse mit PoE-Übertrager | HY931147C | C91754 |
| JP1 | Stiftleiste, 2 Stifte (Abschluss DMX 1) | 254PZ-1x2P-V | C53055672 |
| JP2 | Stiftleiste, 2 Stifte (Abschluss DMX 2) | 254PZ-1x2P-V | C53055672 |
| – | Steckbrücke, 2 Kontakte, Raster 2,54 mm, für JP1 und JP2 (2 Stück) (gesteckt, nicht gelötet, nicht in der BOM enthalten) | beliebige Brücke für Stiftleisten mit 2,54 mm | C100114 |
| U12 | isolierter DC/DC-Wandler DMX 1 | B0505S-1WR3 | C2992394 |
| U22 | isolierter DC/DC-Wandler DMX 2 | B0505S-1WR3 | C2992394 |

## Hinweise für die Bestellung

| Option | Wert |
|---|---|
| Layers | 4 |
| Dimensions | 100 x 78 mm |
| PCB Thickness | 1,6 mm |
| Outer Copper Weight | 1 oz |
| Inner Copper Weight und Lagenaufbau | Innenlagen mit 1 oz sind nötig (JLC-Aufbau JLC041611-7628). Die Voreinstellung 0,5 oz ist zu ändern. Der Name des Aufbaus ist im Bestellformular zu prüfen. |
| Via Covering | Tented |
| Min via hole | 0,25 mm (gewählt wird die Option, die diese Bohrung einschließt) |
| Surface Finish | ENIG ist empfohlen (Gehäuse mit 0,45 und 0,5 mm Raster) |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Die Orientierung ist rechnerisch mit der Bibliothek von JLCPCB verglichen. In der Bestückungsvorschau muss trotzdem bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Taster SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Zweite Quelle mit gleichem empfohlenem Landmuster, gleicher Höhe und gleicher Betätigungskraft: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** 374 Vias einschließlich der 3 durchkontaktierten Befestigungslöcher (3 mit Bohrung 3,2 mm, 201 mit Bohrung 0,3 mm, 170 mit Bohrung 0,25 mm). 9 Vias sind im Lötstopplack offen. 12 der Vias mit 0,3 mm Bohrung liegen im Massepad des Moduls ESP32-S3 und haben einen Durchmesser von 0,40 mm, den veröffentlichten Mindestwert von JLCPCB. Die Entwurfsprüfung des Bestellformulars kann dazu eine Warnung zeigen.
- **Befestigungslöcher:** M3, 3,2 mm. H1 und H2 haben kein Kupfer (Bohrdatei NPTH) und sind mit keinem Netz verbunden. Die übrigen sind durchkontaktiert und mit GND verbunden.
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_DMX-Duo-LAN_V1.1.0_top.pdf`](Assembly_DMX-Duo-LAN_V1.1.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
