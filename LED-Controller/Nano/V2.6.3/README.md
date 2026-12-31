<img src="../../../images/banner/led-controller-nano.jpg" width="100%" alt="LED-Controller Nano V2.6.3">

# LED-Controller Nano V2.6.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.3 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1-H4X). It is based on [V2.6.2](../V2.6.2/README.md). Date of the revision: 2026-12-27.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.3</td><td align="center">2026‑12‑27</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.6.3_3d.png" alt="3D view of the LED-Controller Nano V2.6.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_3d_top.png" width="100%" alt="Top side of the LED-Controller Nano V2.6.3, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Nano V2.6.3, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_top.png" width="100%" alt="Top side of the bare board LED-Controller Nano V2.6.3, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Nano V2.6.3, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (5)</b></summary>

- **Inductor L1:** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.
- **Fuse:** the fuse holder F1 is made for blade fuses of the type Mini. A fuse of 4 A is used, also where this page or the text printed on the board names 5 A. The DC socket is the only input. It is designed for 5 A according to its part number (DC-005K-5A-2.0). Its datasheet does not state a current value.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **No buffer capacitor:** the board has no electrolytic capacitor at the input. For a long LED strip, a capacitor of 470 to 1000 µF is recommended directly at the start of the strip.
- **Connecting to a 24 V supply that is already switched on:** when the plug is inserted, the voltage behind the diode D2 can rise for a short time above 45 V, the limit of the 5 V regulator U3. At 24 V, insert the plug first and then switch on the supply, or fit an aluminium electrolytic capacitor of 470 µF (at least 35 V) at the start of the strip, with a cable of at most 0.5 m from the board and with the fuse F1 inserted. A 12 V supply is not affected. Calculated, not measured.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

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
| Thermal calculation <sub><sup>*3</sup></sub> | ✅ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked on the final state without deviation.</sub><br>
<sub>*2 Pending for this revision. The check last ran with the Gerber files of V2.6.2; its results led to this revision. Since then the following has changed: the guide holes of the USB-C connector J3, four additional copper areas and the printed mark for pin 1 of U2.</sub><br>
<sub>*3 Calculated, not measured: 3 A continuous in a closed enclosure with 45 °C air inside.</sub><br>
<sub>*4 Checked on an earlier design state; outline, mounting holes and connectors are the same, some small parts were moved slightly afterwards.</sub><br>
<sub>*5 Image of V2.6.0 with the same pin assignment; the start on the newer chip revision of the module has not been tested.</sub>

</details>
<!-- /checks -->

## Ratings

Input 12–24 V. Calculated continuous output current (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 3 A, with a 4 A fuse. Semiconductors keep 15 K below their limit, the fuse follows the manufacturer's derating. Keep the data line to the first LED at most about 1.5 m long.

**USB and the 12–24 V supply must not be connected at the same time.** If the step-down converter U2 fails with a short circuit, the supply voltage reaches the USB data lines and can damage the connected computer (derived from the circuit, not tested).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the one of [V2.6.0](../V2.6.0/README.md#circuit) with the [changes of V2.6.1](../V2.6.1/README.md#changes-from-v260); V2.6.2 and V2.6.3 did not change it. The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

</details>

## Changes from V2.6.2

- Copper areas of the supply voltage that only touched each other at the edge now overlap.
- The two guide holes of the USB-C connector J3 are moved by 0.06 mm to the position in the manufacturer drawing.
- A printed mark or line of a neighbouring part no longer lies on a solder pad (one place). The mark for pin 1 is moved and smaller. <sub><sup>*1</sup></sub>
- The new revision number is printed on the board.

Circuit, parts, part positions and the outline are the same as in V2.6.2. The [changes of V2.6.2](../V2.6.2/README.md#changes-from-v261) and of [V2.6.1](../V2.6.1/README.md#changes-from-v260) apply.

<details>
<summary><b>Notes *1</b></summary>

<sub>*1 In V2.6.2, the print covers less than 0.05 mm² of the pad.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.6.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.6.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6.3_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Nano_V2.6.3_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.6.3

Die V2.6.3 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1-H4X). Sie baut auf der [V2.6.2](../V2.6.2/README.md#deutsch) auf. Datum der Fassung: 27.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.3</td><td align="center">27.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.6.3_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.6.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Nano V2.6.3, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Nano V2.6.3, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.6.3, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.3_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.6.3, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (5)</b></summary>

- **Spule L1:** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.
- **Sicherung:** Der Sicherungshalter F1 ist für Flachsicherungen des Typs Mini ausgelegt. Es wird eine Sicherung mit 4 A eingesetzt, auch wo diese Seite oder der Aufdruck der Platine 5 A nennt. Die DC-Buchse ist der einzige Eingang. Sie ist laut ihrer Typenbezeichnung für 5 A ausgelegt (DC-005K-5A-2.0). Ihr Datenblatt nennt keinen Stromwert.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Sicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Kein Pufferkondensator:** Die Platine hat keinen Elektrolytkondensator am Eingang. Für einen langen LED-Streifen wird ein Kondensator von 470 bis 1000 µF direkt am Anfang des Streifens empfohlen.
- **Anschließen an ein schon eingeschaltetes 24-V-Netzteil:** Beim Einstecken kann die Spannung hinter der Diode D2 kurz über 45 V steigen, die Grenze des 5-V-Reglers U3. Bei 24 V zuerst einstecken und danach das Netzteil einschalten, oder einen Aluminium-Elektrolytkondensator von 470 µF (mindestens 35 V) am Anfang des Streifens einsetzen, mit höchstens 0,5 m Leitung ab der Platine und mit eingesetzter Sicherung F1. Ein 12-V-Netzteil ist nicht betroffen. Gerechnet, nicht gemessen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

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
| Wärmekalkulation <sub><sup>*3</sup></sub> | ✅ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft.</sub><br>
<sub>*2 Für diese Fassung noch ausstehend. Zuletzt lief die Prüfung mit den Gerber-Dateien der V2.6.2; ihre Ergebnisse führten zu dieser Fassung. Seither geändert: die Führungslöcher der USB-C-Buchse J3, vier zusätzliche Kupferflächen und die gedruckte Marke für Stift 1 an U2.</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 3 A Dauerstrom im geschlossenen Gehäuse bei 45 °C Innenluft.</sub><br>
<sub>*4 Geprüft an einem früheren Planungsstand; Umriss, Befestigungslöcher und Anschlüsse sind gleich, einige kleine Bauteile sind danach geringfügig verschoben worden.</sub><br>
<sub>*5 Image der V2.6.0 mit gleicher Pinbelegung; der Start auf der neueren Chip-Revision des Moduls ist nicht getestet.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

Eingang 12–24 V. Gerechneter Dauerstrom am Ausgang (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 3 A, Sicherung 4 A. Halbleiter halten 15 K Abstand zu ihrer Grenze, die Sicherung folgt dem Derating des Herstellers. Die Datenleitung bis zur ersten LED höchstens etwa 1,5 m lang.

**USB und die 12–24-V-Versorgung dürfen nicht gleichzeitig angeschlossen sein.** Fällt der Abwärtswandler U2 mit einem Kurzschluss aus, liegt die Versorgungsspannung an den USB-Datenleitungen und kann den angeschlossenen Computer beschädigen (aus der Schaltung abgeleitet, nicht getestet).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist die der [V2.6.0](../V2.6.0/README.md#deutsch) mit den [Änderungen der V2.6.1](../V2.6.1/README.md#deutsch); die V2.6.2 und die V2.6.3 haben sie nicht geändert. Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

</details>

## Änderungen gegenüber der V2.6.2

- Kupferflächen der Versorgungsspannung, die nur mit der Kante aneinander lagen, überdecken sich jetzt.
- Die zwei Führungslöcher der USB-C-Buchse J3 sind um 0,06 mm an die Stelle der Herstellerzeichnung versetzt.
- Eine gedruckte Marke oder Linie eines Nachbarbauteils liegt nicht mehr auf einer Lötfläche (eine Stelle). Die Marke für Stift 1 ist versetzt und kleiner. <sub><sup>*1</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, Bauteile, Bauteillagen und der Umriss sind dieselben wie bei der V2.6.2. Es gelten die [Änderungen der V2.6.2](../V2.6.2/README.md#deutsch) und der [V2.6.1](../V2.6.1/README.md#deutsch).

<details>
<summary><b>Anmerkungen *1</b></summary>

<sub>*1 In der V2.6.2 bedeckt der Aufdruck weniger als 0,05 mm² der Lötfläche.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.6.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.6.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6.3_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Nano_V2.6.3_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
