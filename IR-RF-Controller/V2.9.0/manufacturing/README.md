# Design

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

These manufacturing files are an export of revision V2.9.0 as designed. **The files have not been verified by a production run.** The automatic checks (design rules, netlist compared with the schematic) passed, but that does not prove that the board works. The page of the revision ([README.md](../README.md)) is to be read before an order is placed. Every order is at the risk of the person who places it.

## Folders

Both folders contain files with the same names: the Gerber archive `Gerber_IR-RF-Controller_V2.9.0.zip`, the bill of materials `BOM_IR-RF-Controller_V2.9.0.csv` and the placement file `CPL_IR-RF-Controller_V2.9.0.csv`.

| Folder | Content |
|---|---|
| `JLCPCB/` | Files for the upload at JLCPCB. The BOM has the columns `Comment`, `Designator`, `Footprint` and `LCSC` (LCSC part number). The CPL has the columns `Designator`, `Mid X`, `Mid Y`, `Layer` and `Rotation`. BOM and CPL contain only the 85 parts for machine assembly. |
| `Other/` | The same board data for other manufacturers. BOM and CPL are text files in UTF-16 with tabs as separators and contain all columns of the export from EasyEDA Pro, including the manufacturer part numbers. The BOM lists all 88 parts, including the three parts that are soldered by hand. |

The board has four copper layers. All parts are on the top side. The antenna connectors J5 and J6 and the infrared receiver U5 are through-hole parts for hand soldering. They are listed only in the files in `Other/`.

## Notes for the order

- **Rotation:** the rotation values in both CPL files are taken unchanged from EasyEDA Pro. No correction for an assembly service is applied. In the placement preview of the assembly service, pin 1 or the cathode mark of every polarised part must be checked, and also the plus pin of the polymer capacitor C61.
- **Infrared LEDs LED3 to LED10:** each of the eight LEDs has its own angle. In the preview the lens of every LED must point outwards, away from the board.
- **Vias:** tented vias are selected for the order (vias covered with solder mask, option "Tented vias" at JLCPCB).
- **Layer stackup:** JLC04161H-7628 at JLCPCB (4 layers, 1.6 mm, prepreg 7628 with 0.21 mm between the outer and the inner layers, inner copper 0.5 oz). According to the [stackup page of JLCPCB](https://jlcpcb.com/impedance) the default "No requirement" uses the same prepreg, so no other setting is needed. A stackup with a thinner prepreg, for example JLC04161H-3313, is not selected.
- **Copper and solder mask:** 1 oz copper outside. The narrowest solder mask bridge is 0.12 mm wide in the manufacturing data. Green, red, yellow, blue and purple are suitable, black and white are not.
- **Designators:** the designators of most parts are not printed on the board. The assembly drawing [`Assembly_IR-RF-Controller_V2.9.0_top.pdf`](Assembly_IR-RF-Controller_V2.9.0_top.pdf) shows all 88 designators, pin 1 and the polarity marks.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Entwurf

Diese Fertigungsdateien sind ein Export der Fassung V2.9.0 nach dem Entwurf. **Die Dateien sind nicht durch eine Fertigung bestätigt.** Die automatischen Prüfungen (Entwurfsregeln, Netzliste gegen den Schaltplan) sind bestanden, das beweist aber nicht, dass die Platine funktioniert. Vor einer Bestellung ist die Seite der Fassung ([README.md](../README.md#deutsch)) zu lesen. Jede Bestellung erfolgt auf eigenes Risiko.

## Ordner

Beide Ordner enthalten Dateien mit denselben Namen: das Gerber-Archiv `Gerber_IR-RF-Controller_V2.9.0.zip`, die Stückliste `BOM_IR-RF-Controller_V2.9.0.csv` und die Bestückungsdatei `CPL_IR-RF-Controller_V2.9.0.csv`.

| Ordner | Inhalt |
|---|---|
| `JLCPCB/` | Dateien zum Hochladen bei JLCPCB. Die Stückliste hat die Spalten `Comment`, `Designator`, `Footprint` und `LCSC` (Bestellnummer bei LCSC). Die Bestückungsdatei hat die Spalten `Designator`, `Mid X`, `Mid Y`, `Layer` und `Rotation`. Beide enthalten nur die 85 Teile für die Maschinenbestückung. |
| `Other/` | Dieselben Platinendaten für andere Hersteller. Stückliste und Bestückungsdatei sind Textdateien in UTF-16 mit Tabulatoren als Trennzeichen und enthalten alle Spalten des Exports aus EasyEDA Pro, auch die Herstellernummern. Die Stückliste nennt alle 88 Teile, auch die drei von Hand gelöteten. |

Die Platine hat vier Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die Antennenbuchsen J5 und J6 und der Infrarot-Empfänger U5 sind bedrahtete Teile zum Löten von Hand. Sie stehen nur in den Dateien in `Other/`.

## Hinweise zur Bestellung

- **Drehung:** Die Drehwinkel in beiden Bestückungsdateien sind unverändert aus EasyEDA Pro übernommen. Eine Korrektur für einen Bestückungsdienst ist nicht enthalten. In der Bestückungsvorschau des Dienstes müssen Stift 1 oder die Kathodenmarkierung jedes gepolten Teils geprüft werden, dazu der Pluspol des Polymerkondensators C61.
- **Infrarot-LEDs LED3 bis LED10:** Jede der acht LEDs hat ihren eigenen Winkel. In der Vorschau muss die Linse jeder LED nach außen zeigen, von der Platine weg.
- **Vias:** Für die Bestellung werden abgedeckte Vias gewählt (mit Lötstopplack bedeckt, bei JLCPCB die Option „Tented vias“).
- **Lagenaufbau:** bei JLCPCB JLC04161H-7628 (4 Lagen, 1,6 mm, Prepreg 7628 mit 0,21 mm zwischen Außen- und Innenlagen, Innenlagen 0,5 oz). Laut der [Seite von JLCPCB zum Lagenaufbau](https://jlcpcb.com/impedance) verwendet die Voreinstellung „No requirement“ dasselbe Prepreg, eine andere Einstellung ist also nicht nötig. Ein Aufbau mit dünnerem Prepreg, zum Beispiel JLC04161H-3313, wird nicht gewählt.
- **Kupfer und Lötstopplack:** außen 1 oz Kupfer. Der schmalste Lötstoppsteg ist in den Fertigungsdaten 0,12 mm breit. Geeignet sind Grün, Rot, Gelb, Blau und Violett, nicht geeignet Schwarz und Weiß.
- **Bezeichner:** Die Bezeichner der meisten Teile sind nicht auf der Platine gedruckt. Der Bestückungsplan [`Assembly_IR-RF-Controller_V2.9.0_top.pdf`](Assembly_IR-RF-Controller_V2.9.0_top.pdf) zeigt alle 88 Bezeichner, Stift 1 und die Polungsmarken.

</details>
