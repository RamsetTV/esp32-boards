# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.7.9 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_LED-Controller-Max_V2.7.9.zip`, the bill of materials `BOM_LED-Controller-Max_V2.7.9.csv` and the placement file `CPL_LED-Controller-Max_V2.7.9.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain the 296 parts for machine assembly: the surface-mounted parts and the USB-C connector J20. The Gerber archive is the unchanged export from EasyEDA Pro. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists 328 parts, including the 32 through-hole parts. Two further lines list the eleven blade fuses that are inserted into the fuse holders (type Mini, 32 V, Littelfuse): 5 A for F1, F1b and F11, 7.5 A for F3 to F10. The CPL lists all 337 positions, including the 9 test points. The Gerber archive contains the same layer and drill files as in `JLCPCB/`, without the two additional files for the order at JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Assembly drawing of the top side: `Assembly_LED-Controller-Max_V2.7.9_top.pdf` (page 1 the whole board, pages 2 and 3 the upper and the lower half, enlarged) and `Assembly_LED-Controller-Max_V2.7.9_top.png` (page 1 as image). It shows every designator, the part outlines and pin 1 or the cathode of every polarised part. The file `SHA256SUMS` lists the SHA-256 checksums of all files in this folder and its subfolders.

The board has four copper layers. All parts are on the top side. The through-hole parts are listed only in the BOM in `Other/` and are not intended for machine assembly: fuse holders F1, F1b and F11 (fuse 5 A) and F3 to F10 (fuse 7.5 A), XT60 connector J1, DC socket J2, socket strips J8 and J9, fan connector J10, pin header J11, screw terminals J12 to J19, input terminal J21, RJ45 socket J22, jumper header JP3, slide switch SW1, push buttons SW2 and SW3 and infrared receiver U16.

## Notes for the order

- **Copper weight: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight (current-carrying capacity, track widths and spacing). It is selected for the order (at JLCPCB: "Outer Copper Weight" 2 oz and "Inner Copper Weight" 2 oz). The current values on the page of the board apply to this copper weight.
- **Solder mask bridges:** the smallest solder mask bridge between pads of different nets is 0.1998 mm (between the pads 5 and 6 of the electronic fuse U24), measured in the Gerber files; the nominal value is 0.20 mm. This includes the bridges between the surface-mounted pads of J20. For 2 oz copper, JLCPCB states a minimum solder mask bridge of 0.20 mm.
- **ESP module:** the module U18 must be an ESP32-S3-WROOM-1 with quad PSRAM (N8R2, as in the BOM). A module with octal PSRAM (for example N8R8) uses GPIO 35 internally; on this board GPIO 35 drives LED output 8.
- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked (diodes, LEDs, integrated circuits, transistors).
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB). The only vias in a pad are the 9 vias in the ground pad of the ESP module U18.
- **Designators:** not every designator is printed on the board. The designators of resistors, capacitors, diodes, transistors, inductors and ferrite beads are not printed, and neither are the designators of the test points TP_FAN12V, TP_GND1, TP_GND2 and TP_VINF (no free space next to them). The assembly drawing shows all designators.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdaten sind ein Export der Fassung V2.7.9, wie sie entworfen ist. **Die Dateien sind nicht durch eine Fertigung geprüft.** Die automatischen Prüfungen (Entwurfsregeln, Vergleich der Netzliste mit dem Schaltplan) sind bestanden. Das beweist aber nicht, dass die Platine funktioniert. Für eine Bestellung gilt die Seite der Fassung ([README.md](../README.md#deutsch)). Die Bestellung erfolgt auf eigene Verantwortung.

## Ordner

Beide Ordner enthalten Dateien mit gleichen Namen: das Gerber-Archiv `Gerber_LED-Controller-Max_V2.7.9.zip`, die Stückliste `BOM_LED-Controller-Max_V2.7.9.csv` und die Bestückungsdatei `CPL_LED-Controller-Max_V2.7.9.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien für das Hochladen bei JLCPCB. Die BOM hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (LCSC-Teilenummer). Die CPL hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. BOM und CPL enthalten die 296 Bauteile für die maschinelle Bestückung: die oberflächenmontierten Bauteile und die USB-C-Buchse J20. Das Gerber-Archiv ist der unveränderte Export aus EasyEDA Pro. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. BOM und CPL sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Teilenummern der Hersteller. Die BOM enthält 328 Bauteile einschließlich der 32 bedrahteten Bauteile. Zwei weitere Zeilen nennen die elf Flachsicherungen, die in die Sicherungshalter gesteckt werden (Typ Mini, 32 V, Littelfuse): 5 A für F1, F1b und F11, 7,5 A für F3 bis F10. Die CPL enthält alle 337 Positionen einschließlich der 9 Testpunkte. Das Gerber-Archiv enthält dieselben Lagen- und Bohrdateien wie in `JLCPCB/`, ohne die zwei zusätzlichen Dateien für die Bestellung bei JLCPCB (`How-to-order-PCB.txt`, `FlyingProbeTesting.json`). |

Bestückungsplan der Oberseite: `Assembly_LED-Controller-Max_V2.7.9_top.pdf` (Seite 1 die ganze Platine, Seiten 2 und 3 die obere und die untere Hälfte vergrößert) und `Assembly_LED-Controller-Max_V2.7.9_top.png` (Seite 1 als Bild). Er zeigt alle Bezeichner, die Bauteilumrisse und Pin 1 bzw. die Kathode jedes gepolten Bauteils. Die Datei `SHA256SUMS` enthält die SHA-256-Prüfsummen aller Dateien dieses Ordners und seiner Unterordner.

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die bedrahteten Bauteile stehen nur in der BOM in `Other/` und sind nicht für die maschinelle Bestückung vorgesehen: Sicherungshalter F1, F1b und F11 (Sicherung 5 A) sowie F3 bis F10 (Sicherung 7,5 A), XT60-Anschluss J1, DC-Buchse J2, Buchsenleisten J8 und J9, Lüfteranschluss J10, Stiftleiste J11, Schraubklemmen J12 bis J19, Eingangsklemme J21, RJ45-Buchse J22, Stiftleiste JP3, Schiebeschalter SW1, Taster SW2 und SW3 und Infrarot-Empfänger U16.

## Hinweise für die Bestellung

- **Kupferstärke: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt (Strombelastbarkeit, Leiterbahnbreiten und Abstände). Sie wird bei der Bestellung gewählt (bei JLCPCB: „Outer Copper Weight“ 2 oz und „Inner Copper Weight“ 2 oz). Die Stromwerte auf der Seite der Platine gelten für diese Kupferstärke.
- **Lötstopplack-Stege:** Der kleinste Lötstopplack-Steg zwischen Pads verschiedener Netze ist 0,1998 mm breit (zwischen den Pads 5 und 6 der elektronischen Sicherung U24), gemessen an den Gerber-Dateien; das Nennmaß ist 0,20 mm. Die Stege zwischen den oberflächenmontierten Pads von J20 sind eingeschlossen. Für 2 oz Kupfer nennt JLCPCB einen Mindeststeg von 0,20 mm.
- **ESP-Modul:** Das Modul U18 muss ein ESP32-S3-WROOM-1 mit Quad-PSRAM sein (N8R2, wie in der BOM). Ein Modul mit Octal-PSRAM (zum Beispiel N8R8) benutzt GPIO 35 intern; auf dieser Platine steuert GPIO 35 den LED-Ausgang 8.
- **Drehung:** Die Drehwerte in beiden CPL-Dateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht eingetragen. In der Bestückungsvorschau des Bestückungsdienstes muss bei jedem gepolten Bauteil Pin 1 bzw. die Kathodenmarke geprüft werden (Dioden, LEDs, integrierte Schaltungen, Transistoren).
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (Vias mit Lötstopplack überdeckt, Option „Tented vias“ bei JLCPCB). Vias in einem Pad gibt es nur im Masse-Pad des ESP-Moduls U18 (9 Stück).
- **Bezeichner:** Nicht alle Bezeichner sind auf der Platine gedruckt. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren, Spulen und Ferriten fehlen auf der Platine, ebenso die Bezeichner der Testpunkte TP_FAN12V, TP_GND1, TP_GND2 und TP_VINF (daneben ist kein Platz frei). Der Bestückungsplan zeigt alle Bezeichner.

</details>
