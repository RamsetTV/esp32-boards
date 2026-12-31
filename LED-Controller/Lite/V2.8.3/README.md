<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.3">

# LED-Controller Lite V2.8.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.3 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.2](../V2.8.2/README.md). Date of the revision: 2026-12-23.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V2.8.4](../V2.8.4/README.md).** It adds blocking diodes for the status LEDs of the outputs. The firmware of this folder does not limit the measured current and does not react to a stopped fan. The firmware of V2.8.4 limits the current to 8 A, monitors the fan and also fits V2.8.3 (same pins). Manufacturing V2.8.4 is not recommended either; the current revision is [V2.8.5](../V2.8.5/README.md).
>
> **Note on the current measurement (2026-12-24): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.3</td><td align="center">2026‑12‑23</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Lite_V2.8.3_3d.png" alt="3D view of the LED-Controller Lite V2.8.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.3, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.3, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.3, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.3, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<a name="notes-on-this-revision" id="notes-on-this-revision"></a>

<details>
<summary><b>Notes on this revision</b></summary>

**Note on the current measurement (2026-12-24): manufacturing this revision is not recommended.** One measuring line of the current measurement (from the measuring resistor RS1 to U5) runs for about 5 mm at a distance of only 0.05 mm beside the supply copper of the same net. Such a narrow gap cannot be manufactured reliably. Where it closes, the displayed current and power are up to about 12 to 17 % too high (calculated, not measured). The current paths and the fuses are not affected. The fault is corrected in [V2.8.5](../V2.8.5/README.md). The design rule check does not report it, because it does not check distances within the same net.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 All parts are the same as in V2.8.2 and were checked there. The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked without deviation.</sub><br>
<sub>*2 Checked with the Gerber files of V2.8.2. Copper, solder mask, solder paste, holes and outline of V2.8.3 are identical to them; only the printed text has changed. Not passed: the gap at the measuring line, see the note below.</sub><br>
<sub>*3 Calculated for V2.8.2, not measured; parts and copper are the same: 8 A in total and 5 A per output in a closed enclosure with 45 °C air inside.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors of V2.8.3 are the same.</sub><br>
<sub>*5 Image of V2.8.1; the pin assignment of V2.8.3 is the same.</sub>

</details>
<!-- /checks -->

## Ratings

Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 8 A total, 5 A per output, with and without a fan (a higher value printed on the board does not apply). Main fuse F1: 10 A, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured). Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A. J11 pin 6 (5 V) supplies at most 0.4 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.

## Technical data

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281). The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (6)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the protection stage and the entry into the download mode.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosure is the one of V2.8.1 (outline, mounting holes and connectors are unchanged; the parts added since then are at most 1.8 mm high). It is in [`enclosure/`](enclosure/README.md) as a copy. It is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

## Changes from V2.8.2

- The placement file (CPL) for JLCPCB contains the correct rotation of the input capacitors C8 and C9. <sub><sup>*1</sup></sub>
- Four corrections of the text printed on the board. <sub><sup>*2</sup></sub>
- The new revision number is printed on the board.

The circuit, the parts, the copper layers, the solder mask and the holes are the same as in V2.8.2.

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>*1 270° instead of 90°. The JLCPCB library shows this capacitor (C542207) turned by 180° compared with the footprint of the board. In the files of V2.8.1 and V2.8.2 from before 2026-12-23 the value was 90°; assembled with these files, the capacitors would probably have been placed with reversed polarity.</sub><br>
<sub>*2 The frame line at the outputs no longer runs through the text "OUTPUT 1-4". The minus sign at one output terminal, the text "J1 15A - J2 5A" and the designator J1 are moved by at most 0.5 mm and no longer touch the outlines of the parts beside them.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.3_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.3_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.3_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.3

Die V2.8.3 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.2](../V2.8.2/README.md#deutsch) auf. Datum der Fassung: 23.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V2.8.4](../V2.8.4/README.md#deutsch).** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Hinweis zur Strommessung (24.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.3</td><td align="center">23.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../../images/LED-Controller-Lite_V2.8.3_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.3, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.3, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.3, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.3_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.3, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<a name="hinweise-zu-dieser-fassung" id="hinweise-zu-dieser-fassung"></a>

<details>
<summary><b>Hinweise zu dieser Fassung</b></summary>

**Neuere Fassung: [V2.8.4](../V2.8.4/README.md#deutsch).** Sie ergänzt Sperrdioden für die Kontroll-LEDs der Ausgänge. Die Firmware dieses Ordners begrenzt den gemessenen Strom nicht und reagiert nicht auf einen stehenden Lüfter. Die Firmware der V2.8.4 begrenzt den Strom auf 8 A, überwacht den Lüfter und passt auch zur V2.8.3 (gleiche Pins). Auch die Fertigung der V2.8.4 wird nicht empfohlen; die aktuelle Fassung ist die [V2.8.5](../V2.8.5/README.md#deutsch).

**Hinweis zur Strommessung (24.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Eine Messleitung der Strommessung (vom Messwiderstand RS1 zu U5) läuft auf rund 5 mm Länge mit nur 0,05 mm Abstand neben dem Versorgungskupfer desselben Netzes. Ein so schmaler Spalt lässt sich nicht zuverlässig fertigen. Wo er sich schließt, werden Strom und Leistung bis zu etwa 12 bis 17 % zu hoch angezeigt (gerechnet, nicht gemessen). Die Strompfade und die Sicherungen sind nicht betroffen. Der Fehler ist in der [V2.8.5](../V2.8.5/README.md#deutsch) behoben. Die Regelprüfung meldet ihn nicht, weil sie Abstände innerhalb desselben Netzes nicht prüft.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Alle Bauteile sind dieselben wie bei der V2.8.2 und dort geprüft. Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind ohne Abweichung geprüft.</sub><br>
<sub>*2 Geprüft mit den Gerber-Dateien der V2.8.2. Kupfer, Lötstopplack, Lotpaste, Bohrungen und Umriss der V2.8.3 sind damit identisch; nur der Aufdruck ist geändert. Nicht bestanden: der Spalt an der Messleitung, siehe Hinweis unten.</sub><br>
<sub>*3 Gerechnet für die V2.8.2, nicht gemessen; Bauteile und Kupfer sind gleich: 8 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse der V2.8.3 sind gleich.</sub><br>
<sub>*5 Image der V2.8.1; die Pinbelegung der V2.8.3 ist gleich.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 8 A gesamt, 5 A je Ausgang, mit und ohne Lüfter (ein höherer Aufdruck auf der Platine gilt nicht). Hauptsicherung F1: 10 A, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen). Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A. J11 Pin 6 (5 V) liefert höchstens 0,4 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.

## Technische Daten

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den [Änderungen der V2.8.2](../V2.8.2/README.md#deutsch). Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (6)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Schutzstufe und den Wechsel in den Download-Modus.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Das Gehäuse ist das der V2.8.1 (Umriss, Befestigungslöcher und Anschlüsse sind unverändert; die seither neuen Bauteile sind höchstens 1,8 mm hoch). Es liegt als Kopie in [`enclosure/`](enclosure/README.md#deutsch). Es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

## Änderungen gegenüber der V2.8.2

- Die Bestückungsdatei (CPL) für JLCPCB enthält die richtige Drehung der Eingangskondensatoren C8 und C9. <sub><sup>*1</sup></sub>
- Vier Korrekturen am Aufdruck der Platine. <sub><sup>*2</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, Bauteile, Kupferlagen, Lötstopplack und Bohrungen sind dieselben wie bei der V2.8.2.

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>*1 270° statt 90°. In der Bibliothek von JLCPCB ist dieser Kondensator (C542207) gegenüber dem Footprint der Platine um 180° gedreht. In den Dateien der V2.8.1 und der V2.8.2 vor dem 23.12.2026 stand 90°; mit diesen Dateien wären die Kondensatoren voraussichtlich verpolt bestückt worden.</sub><br>
<sub>*2 Die Rahmenlinie an den Ausgängen läuft nicht mehr durch den Text „OUTPUT 1-4“. Das Minuszeichen an einer Ausgangsklemme, der Text „J1 15A - J2 5A“ und der Bezeichner J1 sind um höchstens 0,5 mm versetzt und berühren die Umrisse der benachbarten Bauteile nicht mehr.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.3_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.3_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
