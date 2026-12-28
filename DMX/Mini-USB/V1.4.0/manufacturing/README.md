# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.4.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_DMX-Mini-USB_V1.4.0.zip`, the bill of materials `BOM_DMX-Mini-USB_V1.4.0.csv` and the placement file `CPL_DMX-Mini-USB_V1.4.0.csv`.

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 64 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 68 parts, including the 4 through-hole parts as the last lines. The CPL lists all 78 positions, including the 10 test points TP1, TP2, TP4, TP5, TP6 and TP8 to TP12, which are bare copper pads without a part. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side.

## Parts soldered by hand

The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly. They are ordered together with the other parts (LCSC part numbers below) and soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J2 | XLR3 socket, female | NC3FAH1 | C368476 |
| J3 | XLR5 socket, female | NC5FAH | C368501 |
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
| Outer copper weight | 1 oz |
| Inner copper weight and layer stackup | 0.5 oz (standard) is sufficient, JLC stackup JLC04161H-7628. No power line runs on an inner layer: VBUS and the 3.3 V main line are on the top layer, the 5 V main line is on the bottom layer. Inner layer 2 carries 3.3 V only as a copper area. 1 oz inner layers can also be chosen if all DMX boards are to be ordered with the same options; the name of the stackup is then to be checked in the order form. |
| Impedance control | No. The USB pair is designed by approximation for the layer stackup named above (0.30 mm tracks with 0.20 mm gap on the top layer above the ground layer). |
| Via covering | Tented |
| Minimum via hole / diameter | The smallest drill is 0.25 mm (diameter 0.45 mm). The option that covers this drill is to be chosen; whether it costs extra is to be checked in the order form. |
| Surface finish | ENIG is recommended (module pads, VQFN with a pitch of 0.45 mm, WSON with a pitch of 0.65 mm); lead-free HASL can also be ordered |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (protection diode D4, LEDs, integrated circuits, the module U9).
- **Push button SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Second source with the same recommended land pattern, height and operating force: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** tented vias are required. Two ground vias lie under the push button SW1. All 289 vias are covered with solder mask in the Gerber files.
- **Small vias:** 12 vias have a drill of 0.3 mm and a diameter of 0.40 mm. This is the published minimum of JLCPCB. The design check of the order form can show a warning for it. 20 vias have a drill of 0.25 mm and a diameter of 0.45 mm. 255 vias have a drill of 0.3 mm and a diameter of 0.50 mm, 2 vias have 0.60 mm.
- **Mounting holes:** H1 (top left) and H2 (bottom right) for M3 are plated vias of 3.2 / 6.0 mm, are listed in the via drill file and are connected to GND. With tented vias their copper ring is covered by solder mask. H3 at the left edge above the XLR5 socket J3 is a hole of 3.2 mm without copper (NPTH drill file) and is not connected to any net.
- **Silkscreen outlines:** the outlines of the connectors J1, J2 and J3 extend beyond the board edge, because the connectors protrude. Silkscreen outside the board outline is not printed.
- **Designators:** only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. Assembly drawing with all designators: [`Assembly_DMX-Mini-USB_V1.4.0_top.pdf`](Assembly_DMX-Mini-USB_V1.4.0_top.pdf).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.4.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_DMX-Mini-USB_V1.4.0.zip`, die Stückliste `BOM_DMX-Mini-USB_V1.4.0.csv` und die Bestückungsdatei `CPL_DMX-Mini-USB_V1.4.0.csv`.

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 64 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 68 Bauteile, die 4 bedrahteten Bauteile stehen in den letzten Zeilen. Die CPL enthält alle 78 Positionen einschließlich der 10 Testpunkte TP1, TP2, TP4, TP5, TP6 und TP8 bis TP12; das sind blanke Kupferflächen ohne Bauteil. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand zu lötende Bauteile

Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen. Sie werden mit den übrigen Bauteilen bestellt (LCSC-Nummern unten) und von Hand gelötet:

| Bezeichner | Bauteil | Teilenummer des Herstellers | LCSC |
|---|---|---|---|
| J2 | XLR3-Buchse, weiblich | NC3FAH1 | C368476 |
| J3 | XLR5-Buchse, weiblich | NC5FAH | C368501 |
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
| Outer Copper Weight | 1 oz |
| Inner Copper Weight und Layer Stackup | 0,5 oz (Standard) reicht, JLC-Lagenaufbau JLC04161H-7628. Auf den Innenlagen liegt keine Leistungsleitung: VBUS und die 3,3-V-Hauptleitung liegen auf der Oberseite, die 5-V-Hauptleitung auf der Unterseite. Die Innenlage 2 trägt 3,3 V nur als Kupferfläche. Innenlagen mit 1 oz sind ebenfalls möglich, falls alle DMX-Platinen mit gleichen Optionen bestellt werden sollen; die Bezeichnung des Lagenaufbaus ist dann im Bestellformular abzulesen. |
| Impedance Control | No. Das USB-Paar ist nach Näherung für den oben genannten Lagenaufbau ausgelegt (Leiterbahnen 0,30 mm mit 0,20 mm Abstand auf der Oberseite über der Masselage). |
| Via Covering | Tented |
| Min via hole/diameter | Die kleinste Bohrung ist 0,25 mm (Durchmesser 0,45 mm). Gewählt wird die Option, die diese Bohrung einschließt; ob sie einen Aufpreis kostet, wird im Bestellformular geprüft. |
| Surface Finish | ENIG wird empfohlen (Modul-Pads, VQFN mit 0,45 mm Rastermaß, WSON mit 0,65 mm Rastermaß); bleifreies HASL ist ebenfalls bestellbar |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Schutzdiode D4, LEDs, integrierte Schaltungen, das Modul U9).
- **Taster SW1:** GT-TW084A-H015-L1 (LCSC C7425483). Zweite Quelle mit gleichem empfohlenem Landmuster, gleicher Höhe und gleicher Betätigungskraft: C&K PTS526 SM15 SMTR2 LFS (LCSC C2689538).
- **Vias:** Abgedeckte Vias sind nötig. Unter dem Taster SW1 liegen zwei Masse-Vias. Alle 289 Vias sind in den Gerber-Dateien mit Lötstopplack abgedeckt.
- **Kleine Vias:** 12 Vias haben eine Bohrung von 0,3 mm und einen Durchmesser von 0,40 mm. Das ist der veröffentlichte Mindestwert von JLCPCB. Die Entwurfsprüfung des Bestellformulars kann dazu eine Warnung zeigen. 20 Vias haben eine Bohrung von 0,25 mm und einen Durchmesser von 0,45 mm. 255 Vias haben eine Bohrung von 0,3 mm und einen Durchmesser von 0,50 mm, 2 Vias haben 0,60 mm.
- **Befestigungslöcher:** H1 (links oben) und H2 (rechts unten) für M3 sind durchkontaktierte Vias mit 3,2 / 6,0 mm, stehen in der Bohrdatei der Vias und sind mit GND verbunden. Mit abgedeckten Vias liegt ihr Kupferring unter Lötstopplack. H3 am linken Rand oberhalb der XLR5-Buchse J3 ist eine Bohrung von 3,2 mm ohne Kupfer (Bohrdatei NPTH) und mit keinem Netz verbunden.
- **Umrisse im Bestückungsdruck:** Die Umrisse der Anschlüsse J1, J2 und J3 reichen über den Platinenrand, weil die Anschlüsse überstehen. Bestückungsdruck außerhalb der Platinenkontur wird nicht gedruckt.
- **Bezeichner:** Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Mini-USB_V1.4.0_top.pdf`](Assembly_DMX-Mini-USB_V1.4.0_top.pdf).

</details>
