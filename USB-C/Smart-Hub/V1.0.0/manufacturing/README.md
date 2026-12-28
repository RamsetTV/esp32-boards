# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.0.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic, orientation of the parts) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

| Folder | Content |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Files for the upload at JLCPCB: Gerber archive, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) and CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) with the 370 parts for machine assembly, including the USB-C connectors. |
| [`Other/`](Other/) | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro. The BOM lists 371 parts, including the through-hole part J4 as the last line. The CPL lists 404 positions including the test pads TP1, TP2, TP3, TP4, TP5, TP6, TP8, TP9, TP10, TP11, TP12, TP13, TP14, TP703, TP714, TP803, TP814, which are bare copper without a part, and the positions C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510, which are not populated in the variant with the data hub. The Gerber archive does not contain the two additional files for the order at JLCPCB. |

The board has four copper layers. All parts are on the top side.

## Part soldered by hand

The through-hole part is listed only in the BOM in `Other/` and is soldered by hand:

| Designator | Part | Manufacturer part number | LCSC |
|---|---|---|---|
| J4 | pin header, 3 pins, 2.54 mm (fan) | 2.54-1*3P | C49257 |

## Assembly variants and empty positions (DNP)

The files in `JLCPCB/` and `Other/` describe the variant **with the data hub** (371 parts). 16 positions stay empty in this variant (DNP, do not populate): C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510. In the schematic their values carry the note DNP, in the assembly drawing they are shown in magenta with the note DNP.

**With the data hub, R510 and R110, R210, R310 and R410 must never be fitted.** R510 (0 Ω) would short the 3.3 V supply of the data hub to ground. R110, R210, R310 and R410 (0 Ω) would connect D+ with D− of a port.

The board can also be assembled for **power only**, without the data hub (302 parts). There are no ready-made BOM and CPL files for this variant. Compared with the files in this folder, the following changes apply:

| Change | Positions |
|---|---|
| Omitted, 74 parts | C106 to C108, C206 to C208, C306 to C308, C406 to C408, C500 to C518, C520, C521, C600 to C606, D6 to D8, D101, D102, D201, D202, D301, D302, D401, D402, J2, L4, R70, R72, R501, R502, R505, R520, R521, R600 to R604, U13 to U15, U18, U102, U202, U302, U402, Y1 |
| Added, 5 parts (0 Ω, LCSC C21189) | R110, R210, R310, R410, R510 |
| Empty in both variants, 11 positions | C20, C40, C519, C740, C840, Q1, Q2, R111, R211, R311, R411 |

In the firmware, `data: "false"` has to be entered for this variant, see the [page of the firmware](../firmware/README.md). The list of all positions with both variants: [`Variants_Smart-Hub_V1.0.0.csv`](Variants_Smart-Hub_V1.0.0.csv).

## Notes for the order

| Option | Value |
|---|---|
| Layers | 4 |
| Dimensions | 100 x 100 mm |
| PCB thickness | 1.6 mm |
| Outer copper weight | 1 oz |
| Inner copper weight | 0.5 oz |
| Impedance control | yes, layer stackup JLC04161H-3313 (90 ohm pairs on outer layer 1 with reference to layer 2: width 0.14 mm, spacing 0.13 mm; 90 ohm pairs on inner layer 3 with reference to layer 4: width 0.13 mm, spacing 0.20 mm) |
| Solder mask | green (the smallest web between two openings is 0.13 mm) |
| Via covering | Tented (necessary, because heatsinks can be attached to the bottom side) |
| Minimum via hole | 0.25 mm (the option that covers this drill is to be chosen) |
| Surface finish | ENIG is recommended (packages with a pitch of 0.4 mm) |
| PCB assembly | top side, files from `JLCPCB/` |

- **Rotation:** in the CPL file in `JLCPCB/`, the rotation was adapted to the orientation of the part in the library of JLCPCB: LED1 0 to 180, LED2 0 to 180, LED3 0 to 180, LED4 0 to 180, U5 0 to 270, U6 0 to 270, U7 0 to 270, U9 0 to 90, U10 0 to 90, U14 90 to 0, U15 0 to 270, U101 270 to 180, U102 270 to 180, U201 270 to 180, U202 270 to 180, U301 270 to 180, U302 270 to 180, U401 270 to 180, U402 270 to 180, U706 0 to 270, U806 0 to 270 degrees. The CPL file in `Other/` contains the unchanged values. The orientation was compared by calculation with the library of JLCPCB. In the placement preview, pin 1 or the cathode mark of every polarised part must still be checked.
- **Vias:** 1825 vias including the 4 mounting holes (4 with a drill of 3.2 mm, 1821 with a drill of 0.25 mm). 79 vias in the thermal pads are open in the solder mask, all others are covered.
- **Mounting holes:** M3, plated, 3.2 mm, connected to GND. The screw heads must not be larger than 6 mm, because parts are placed next to the holes at the front right and rear right corners.
- **Availability, to be checked before an order:** U16, U17, U717 and U817 (TPS259474LRPWR, LCSC C2864845) were not in stock at JLCPCB in December (stock 0). Alternative with the same package and the same pin assignment: TPS259474ARPWR (LCSC C3662807); after a fault this type switches on again by itself, while the L type stays off until the supply is removed.
- **Assembly drawing** with all designators: [`Assembly_Smart-Hub_V1.0.0_top.pdf`](Assembly_Smart-Hub_V1.0.0_top.pdf). Checksums: [`SHA256SUMS`](SHA256SUMS).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.0.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Netzliste gegen den Schaltplan, Orientierung der Bauteile) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Vor einer Bestellung ist die Seite der Fassung ([README.md](../README.md#deutsch)) zu lesen. Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

| Ordner | Inhalt |
|---|---|
| [`JLCPCB/`](JLCPCB/) | Dateien für das Hochladen bei JLCPCB: Gerber-Archiv, BOM (`Comment`, `Designator`, `Footprint`, `LCSC`) und CPL (`Designator`, `Mid X`, `Mid Y`, `Layer`, `Rotation`) mit den 370 Bauteilen für die maschinelle Bestückung, einschließlich der USB-C-Buchsen. |
| [`Other/`](Other/) | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro. Die BOM enthält 371 Bauteile, das bedrahtete Bauteil J4 steht in der letzten Zeile. Die CPL enthält 404 Positionen einschließlich der Testpunkte TP1, TP2, TP3, TP4, TP5, TP6, TP8, TP9, TP10, TP11, TP12, TP13, TP14, TP703, TP714, TP803, TP814; das sind blanke Kupferflächen ohne Bauteil. Enthalten sind auch die Positionen C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510, die in der Variante mit Datenhub nicht bestückt werden. Im Gerber-Archiv fehlen die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite.

## Von Hand gelötetes Bauteil

Das bedrahtete Bauteil steht nur in der BOM in `Other/` und wird von Hand gelötet:

| Bezeichner | Bauteil | Herstellernummer | LCSC |
|---|---|---|---|
| J4 | Stiftleiste, 3 Stifte, 2,54 mm (Lüfter) | 2.54-1*3P | C49257 |

## Bestückungsvarianten und leere Positionen (DNP)

Die Dateien in `JLCPCB/` und `Other/` beschreiben die Variante **mit Datenhub** (371 Bauteile). 16 Positionen bleiben in dieser Variante leer (DNP, nicht bestücken): C20, C40, C519, C740, C840, Q1, Q2, R110, R111, R210, R211, R310, R311, R410, R411, R510. Im Schaltplan tragen ihre Werte den Hinweis DNP, im Bestückungsplan sind sie in Magenta mit dem Hinweis DNP dargestellt.

**Mit Datenhub dürfen R510 sowie R110, R210, R310 und R410 nie bestückt werden.** R510 (0 Ω) würde die 3,3-V-Versorgung des Datenhubs gegen Masse kurzschließen. R110, R210, R310 und R410 (0 Ω) würden D+ mit D− eines Ports verbinden.

Die Platine lässt sich auch **nur für Strom** bestücken, ohne Datenhub (302 Bauteile). Für diese Variante gibt es keine fertigen BOM- und CPL-Dateien. Gegenüber den Dateien in diesem Ordner gelten folgende Änderungen:

| Änderung | Positionen |
|---|---|
| Entfallen, 74 Bauteile | C106 bis C108, C206 bis C208, C306 bis C308, C406 bis C408, C500 bis C518, C520, C521, C600 bis C606, D6 bis D8, D101, D102, D201, D202, D301, D302, D401, D402, J2, L4, R70, R72, R501, R502, R505, R520, R521, R600 bis R604, U13 bis U15, U18, U102, U202, U302, U402, Y1 |
| Zusätzlich, 5 Bauteile (0 Ω, LCSC C21189) | R110, R210, R310, R410, R510 |
| In beiden Varianten leer, 11 Positionen | C20, C40, C519, C740, C840, Q1, Q2, R111, R211, R311, R411 |

In der Firmware ist für diese Variante `data: "false"` einzutragen, siehe [Seite der Firmware](../firmware/README.md#deutsch). Die Liste aller Positionen mit beiden Varianten: [`Variants_Smart-Hub_V1.0.0.csv`](Variants_Smart-Hub_V1.0.0.csv).

## Hinweise für die Bestellung

| Option | Wert |
|---|---|
| Layers | 4 |
| Dimensions | 100 x 100 mm |
| PCB Thickness | 1,6 mm |
| Outer Copper Weight | 1 oz |
| Inner Copper Weight | 0,5 oz |
| Impedance Control | ja, Lagenaufbau JLC04161H-3313 (90-Ohm-Paare auf der Außenlage 1 mit Bezug auf Lage 2: Breite 0,14 mm, Abstand 0,13 mm; 90-Ohm-Paare auf der Innenlage 3 mit Bezug auf Lage 4: Breite 0,13 mm, Abstand 0,20 mm) |
| Solder Mask | grün (der schmalste Steg zwischen zwei Öffnungen ist 0,13 mm breit) |
| Via Covering | Tented (nötig, weil auf der Unterseite Kühlkörper angebracht werden können) |
| Min via hole | 0,25 mm (gewählt wird die Option, die diese Bohrung einschließt) |
| Surface Finish | ENIG ist empfohlen (Gehäuse mit 0,4 mm Raster) |
| PCB Assembly | Oberseite, Dateien aus `JLCPCB/` |

- **Drehung:** In der CPL-Datei in `JLCPCB/` ist die Drehung an die Lage des Bauteils in der Bibliothek von JLCPCB angepasst: LED1 0 auf 180, LED2 0 auf 180, LED3 0 auf 180, LED4 0 auf 180, U5 0 auf 270, U6 0 auf 270, U7 0 auf 270, U9 0 auf 90, U10 0 auf 90, U14 90 auf 0, U15 0 auf 270, U101 270 auf 180, U102 270 auf 180, U201 270 auf 180, U202 270 auf 180, U301 270 auf 180, U302 270 auf 180, U401 270 auf 180, U402 270 auf 180, U706 0 auf 270, U806 0 auf 270 Grad. Die CPL-Datei in `Other/` enthält die unveränderten Werte. Die Orientierung ist rechnerisch mit der Bibliothek von JLCPCB verglichen. In der Bestückungsvorschau muss trotzdem bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden.
- **Vias:** 1825 Vias einschließlich der 4 Befestigungslöcher (4 mit Bohrung 3,2 mm, 1821 mit Bohrung 0,25 mm). 79 Vias in den Wärmepads sind im Lötstopplack offen, alle übrigen sind abgedeckt.
- **Befestigungslöcher:** M3, durchkontaktiert, 3,2 mm, mit GND verbunden. Der Schraubenkopf darf höchstens 6 mm groß sein, weil neben den Löchern vorne rechts und hinten rechts Bauteile sitzen.
- **Verfügbarkeit, vor einer Bestellung zu prüfen:** U16, U17, U717 und U817 (TPS259474LRPWR, LCSC C2864845) waren im Dezember bei JLCPCB nicht am Lager (Bestand 0). Ausweichteil mit demselben Gehäuse und derselben Pinbelegung: TPS259474ARPWR (LCSC C3662807); dieser Typ schaltet nach einem Fehler selbst wieder ein, der L-Typ bleibt aus, bis die Versorgung getrennt wird.
- **Bestückungsplan** mit allen Bezeichnern: [`Assembly_Smart-Hub_V1.0.0_top.pdf`](Assembly_Smart-Hub_V1.0.0_top.pdf). Prüfsummen: [`SHA256SUMS`](SHA256SUMS).

</details>
