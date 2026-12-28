# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.1.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_DMX-Nano-USB_V1.1.0.zip`, the bill of materials `BOM_DMX-Nano-USB_V1.1.0.csv` and the placement file `CPL_DMX-Nano-USB_V1.1.0.csv`.

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 61 parts for machine assembly, including the USB-C connector J1. The Gerber archive is the unchanged export from EasyEDA Pro. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 64 parts, including the 3 through-hole parts as the last lines. The CPL lists all 74 positions, including the 10 test points TP1, TP2, TP4, TP5, TP6 and TP8 to TP12, which are bare copper pads without a part. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

The board has four copper layers. All parts are on the top side.

## Parts soldered by hand

The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly. They are ordered together with the other parts (LCSC part numbers below) and soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J2 | XLR3 socket, female | NC3FAH1 | C368476 |
| JP1 | pin header, 2 pins (termination 120 ohm) | 254PZ-1x2P-V | C53055672 |
| U12 | isolated DC/DC converter | B0505S-1WR3 | C2992394 |

## Notes for the order

The order needs no request to the manufacturer; only the following options are set. The option names are those of the order form at JLCPCB.

| Option | Value |
|---|---|
| Layers | 4 |
| PCB thickness | 1.6 mm |
| Material | FR-4, TG 135 to 140 (standard) |
| Outer copper weight | 1 oz |
| Inner copper weight and layer stackup | Standard 0.5 oz inner layers (JLC04161H-7628) are sufficient. The 5 V main line runs on the bottom copper layer and VBUS on the outer layers; no power line runs on an inner layer. Inner layer 2 carries 3.3 V only as a copper area. |
| Impedance control | No. The USB pair is designed for the layer stackup named above. |
| Via covering | Tented |
| Minimum via hole / diameter | 0.3 mm / (0.4 / 0.45 mm), the standard option |
| Surface finish | ENIG is recommended (pads of the ESP32-C3 module, VQFN with a pitch of 0.45 mm); lead-free HASL can also be ordered |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (protection diode D4, LEDs, integrated circuits, the module U9).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented" at JLCPCB). All 277 vias are covered with solder mask in the Gerber files. They have a drill of 0.3 mm; 250 vias have a diameter of 0.50 mm. 23 vias have 0.55 mm: 12 in the thermal pad of the module U9 and 11 along the edge of the antenna keep-out area. 4 vias have 0.60 mm.
- **Mounting holes:** the three mounting holes (M3) are plated vias of 3.2 / 6.0 mm, all connected to GND of the logic side, and are listed in the via drill file. With tented vias their copper ring is covered by solder mask.
- **Silkscreen outlines:** the outlines of the connectors J1 and J2 extend beyond the board edge, because the connectors protrude. Silkscreen outside the board outline is not printed.
- **Designators:** only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. Assembly drawing with all designators: [`Assembly_DMX-Nano-USB_V1.1.0_top.pdf`](Assembly_DMX-Nano-USB_V1.1.0_top.pdf).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.1.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_DMX-Nano-USB_V1.1.0.zip`, die Stückliste `BOM_DMX-Nano-USB_V1.1.0.csv` und die Bestückungsdatei `CPL_DMX-Nano-USB_V1.1.0.csv`.

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten nur die 61 Bauteile für die maschinelle Bestückung, darunter die USB-C-Buchse J1. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 64 Bauteile, die 3 bedrahteten Bauteile stehen in den letzten Zeilen. Die CPL enthält alle 74 Positionen einschließlich der 10 Testpunkte TP1, TP2, TP4, TP5, TP6 und TP8 bis TP12; das sind blanke Kupferflächen ohne Bauteil. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand zu lötende Bauteile

Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen. Sie werden mit den übrigen Bauteilen bestellt (LCSC-Nummern unten) und von Hand gelötet:

| Bezeichner | Bauteil | Teilenummer des Herstellers | LCSC |
|---|---|---|---|
| J2 | XLR3-Buchse, weiblich | NC3FAH1 | C368476 |
| JP1 | Stiftleiste, 2 Pin (Abschluss 120 Ohm) | 254PZ-1x2P-V | C53055672 |
| U12 | getrennter DC/DC-Wandler | B0505S-1WR3 | C2992394 |

## Hinweise für die Bestellung

Die Bestellung braucht keine Anfrage beim Hersteller; es werden nur die folgenden Optionen gesetzt. Die Namen der Optionen sind die des Bestellformulars bei JLCPCB.

| Option | Wert |
|---|---|
| Layers | 4 |
| PCB Thickness | 1,6 mm |
| Material | FR-4, TG 135 bis 140 (Standard) |
| Outer Copper Weight | 1 oz |
| Inner Copper Weight und Layer Stackup | Innenlagen mit Standard 0,5 oz (JLC04161H-7628) reichen aus. Die 5-V-Hauptleitung liegt auf der unteren Kupferlage und VBUS auf den Außenlagen; auf den Innenlagen liegt keine Leistungsleitung. Innenlage 2 führt 3,3 V nur als Kupferfläche. |
| Impedance Control | No. Das USB-Paar ist für den oben genannten Lagenaufbau ausgelegt. |
| Via Covering | Tented |
| Min via hole/diameter | 0,3 mm / (0,4 / 0,45 mm), die Standardoption |
| Surface Finish | ENIG wird empfohlen (Pads des Moduls ESP32-C3, VQFN mit 0,45 mm Rastermaß); bleifreies HASL ist ebenfalls bestellbar |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Schutzdiode D4, LEDs, integrierte Schaltungen, das Modul U9).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented“ bei JLCPCB). Alle 277 Vias sind in den Gerber-Dateien mit Lötstopplack abgedeckt. Sie haben eine Bohrung von 0,3 mm; 250 Vias haben einen Durchmesser von 0,50 mm. 23 Vias haben 0,55 mm: 12 im Wärmepad des Moduls U9 und 11 am Rand der Antennen-Freifläche. 4 Vias haben 0,60 mm.
- **Befestigungslöcher:** Die drei Befestigungslöcher (M3) sind durchkontaktierte Vias mit 3,2 / 6,0 mm, alle mit GND der Logikseite verbunden, und stehen in der Bohrdatei der Vias. Mit abgedeckten Vias liegt ihr Kupferring unter Lötstopplack.
- **Umrisse im Bestückungsdruck:** Die Umrisse der Anschlüsse J1 und J2 reichen über den Platinenrand, weil die Anschlüsse überstehen. Bestückungsdruck außerhalb der Platinenkontur wird nicht gedruckt.
- **Bezeichner:** Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Bestückungsplan mit allen Bezeichnern: [`Assembly_DMX-Nano-USB_V1.1.0_top.pdf`](Assembly_DMX-Nano-USB_V1.1.0_top.pdf).

</details>
