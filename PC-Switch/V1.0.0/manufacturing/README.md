# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V1.0.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_PC-Switch_V1.0.0.zip`, the bill of materials `BOM_PC-Switch_V1.0.0.csv` and the placement file `CPL_PC-Switch_V1.0.0.csv`. The Gerber archive is identical in both folders.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). BOM and CPL contain the 31 parts for machine assembly: the surface-mounted parts and the USB-C connector J3. |
| `Other/` | The same board data for other manufacturers. The BOM lists all 37 parts, including the 6 through-hole parts, and also contains the manufacturer and the manufacturer part number. |

Assembly drawing of the top side: `Assembly_PC-Switch_V1.0.0_top.pdf` and the same page as image, `Assembly_PC-Switch_V1.0.0_top.png`. It shows every designator, the part outlines and pin 1 or the cathode. The file `SHA256SUMS` lists the SHA-256 checksums of all files in this folder and its subfolders.

## Order settings

| Setting | Value |
|---|---|
| Layers | 2 |
| Board size | 61.5 × 38.0 mm |
| Board thickness | 1.6 mm |
| Outer copper weight | 1 oz (35 µm) |
| Via covering | tented |
| Solder mask colour | any colour except black and white |
| Assembly side | top side |
| Edge rails | added by the assembly service |

## Notes for the order

- **Edge rails:** the push buttons SW1 and SW2, the capacitor C3 and the module U1 are close to the edge of the board. The module is only 0.5 mm away from it. Edge rails are therefore required for the assembly.
- **Rotation:** the rotation values of the CPL were compared with the pads in the Gerber files for all 31 parts. In the assembly check of JLCPCB on 2027-01-02, position and pin 1 were as intended. In the placement preview of the order, pin 1 or the cathode mark of every polarised part must be checked nevertheless (D1 to D4, K1, K2, U1 to U4).
- **Solder mask:** the narrowest solder mask bridge is 0.10 mm wide, between the pads of the USB-C connector. This is the limit of JLCPCB for the other colours. **Black and white solder mask must not be selected**, because they need 0.13 mm.
- **Stock:** the availability of the parts has not been checked.
- **Through-hole parts:** J1, J2 and J4 to J7 are only listed in the BOM in `Other/`. They are soldered by hand after the machine assembly, see [Soldering](../README.md#soldering).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V1.0.0, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_PC-Switch_V1.0.0.zip`, die Stückliste `BOM_PC-Switch_V1.0.0.csv` und die Bestückungsdatei `CPL_PC-Switch_V1.0.0.csv`. Das Gerber-Archiv ist in beiden Ordnern gleich.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). BOM und CPL enthalten die 31 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile und die USB-C-Buchse J3. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. Die BOM enthält alle 37 Bauteile einschließlich der 6 bedrahteten Bauteile und zusätzlich Hersteller und Teilenummer des Herstellers. |

Bestückungsplan der Oberseite: `Assembly_PC-Switch_V1.0.0_top.pdf` und dieselbe Seite als Bild, `Assembly_PC-Switch_V1.0.0_top.png`. Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode. Die Datei `SHA256SUMS` enthält die SHA-256-Prüfsummen aller Dateien dieses Ordners und seiner Unterordner.

## Bestellangaben

| Angabe | Wert |
|---|---|
| Lagen | 2 |
| Größe der Platine | 61,5 × 38,0 mm |
| Dicke der Platine | 1,6 mm |
| Kupferstärke außen | 1 oz (35 µm) |
| Abdeckung der Vias | mit Lötstopplack überdeckt („tented“) |
| Farbe des Lötstopplacks | jede Farbe außer Schwarz und Weiß |
| Bestückungsseite | Oberseite |
| Randstreifen | vom Bestückungsdienst ergänzt („edge rails“) |

## Hinweise für die Bestellung

- **Randstreifen:** Die Taster SW1 und SW2, der Kondensator C3 und das Modul U1 sitzen nah am Rand der Platine. Das Modul ist nur 0,5 mm davon entfernt. Für die Bestückung sind deshalb Randstreifen nötig.
- **Drehung:** Die Drehwerte der CPL sind für alle 31 Bauteile mit den Lötflächen der Gerber-Dateien verglichen. In der Bestückungsprüfung von JLCPCB am 02.01.2027 waren Lage und Pin 1 wie vorgesehen. In der Bestückungsvorschau der Bestellung muss trotzdem bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (D1 bis D4, K1, K2, U1 bis U4).
- **Lötstopplack:** Der schmalste Lötstoppsteg ist 0,10 mm breit, zwischen den Lötflächen der USB-C-Buchse. Das ist die Grenze von JLCPCB für die übrigen Farben. **Schwarzer und weißer Lötstopplack dürfen nicht gewählt werden**, weil sie 0,13 mm brauchen.
- **Bestand:** Die Verfügbarkeit der Bauteile ist nicht geprüft.
- **Bedrahtete Bauteile:** J1, J2 und J4 bis J7 stehen nur in der BOM in `Other/`. Sie werden nach der maschinellen Bestückung von Hand gelötet, siehe [Löten](../README.md#loeten).

</details>
