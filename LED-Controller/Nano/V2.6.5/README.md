<img src="../../../images/banner/led-controller-nano.jpg" width="100%" alt="LED-Controller Nano V2.6.5">

# LED-Controller Nano V2.6.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.5 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1-H4X). It is based on [V2.6.4](../V2.6.4/README.md). Date of the revision: 2026-12-31.

> [!WARNING]
> **Replaced by [V2.6.6](../V2.6.6/README.md).** In V2.6.5 the fuse F1 protects only the LED output; the 3.3 V and 5 V supply and the protection diode are connected before it.
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.5</td><td align="center">2026‑12‑31</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.6.5_3d.png" alt="3D view of the LED-Controller Nano V2.6.5" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_3d_top.png" width="100%" alt="Top side of the LED-Controller Nano V2.6.5, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Nano V2.6.5, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_top.png" width="100%" alt="Top side of the bare board LED-Controller Nano V2.6.5, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Nano V2.6.5, seen from below, rendered from the Gerber files"></td>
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
<summary><b>Known issues and limits of this revision (3)</b></summary>

- **Fuse F1:** the fuse protects only the LED output. A short circuit in the electronics is switched off only by the power supply. This is changed in [V2.6.6](../V2.6.6/README.md).
- **Inductor L1:** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.
- **No buffer capacitor:** the board has no electrolytic capacitor at the input. For a long LED strip, a capacitor of 470 to 1000 µF is recommended directly at the start of the strip.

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
| Enclosure fit check <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. The parts changed in this revision were checked against their datasheets; the other parts are the same as in V2.6.4.</sub><br>
<sub>*2 The DFM check of JLCPCB has not been done for this revision. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline were checked directly in the Gerber files and are met. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub><br>
<sub>*3 Calculated, not measured: 3 A continuous in a closed enclosure with 45 °C air inside.</sub><br>
<sub>*4 Checked by calculation on the final state of this revision: board, base and lid do not intersect, also while the lid is lifted off. Not checked with a print.</sub><br>
<sub>*5 The images have the same content as those of V2.6.4, because the pin assignment is the same. They were checked for private data and have not been installed on a board.</sub>

</details>
<!-- /checks -->

## Ratings

**Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the fuse F1 of the board, so a power supply with overcurrent protection is to be used.

Input 12–24 V. Calculated continuous output current (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 3 A, with a 4 A fuse. The board has no current measurement; the firmware limits the brightness only by an estimate of the current (see the [README of the firmware](firmware/README.md)). Semiconductors keep 15 K below their limit, the fuse follows the manufacturer's derating. Keep the data line to the first LED at most about 1.5 m long.

**USB and the 12–24 V supply must not be connected at the same time.** If the step-down converter U2 fails with a short circuit, the supply voltage reaches the USB data lines and can damage the connected computer (derived from the circuit, not tested).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The circuit is the one of [V2.6.0](../V2.6.0/README.md#circuit) with the [changes of V2.6.1](../V2.6.1/README.md#changes-from-v260); V2.6.2 to V2.6.4 did not change it. V2.6.5 has a different 5 V regulator U3 and capacitors and diodes with higher voltage ratings, see [Changes](#changes-from-v264). The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

</details>

## Changes from V2.6.4

The parts at the supply input and at the 5 V regulator are changed, so that the board can be connected to a 24 V supply that is already switched on.

- **Voltage peak when the plug is inserted:** up to V2.6.4 the voltage behind the diode D2 can rise for a short time above 45 V, the limit of the 5 V regulator. With the new capacitors C3, C4 and C5 the calculated peak is about 43 V at 24 V. Calculated, not measured.
- **5 V regulator U3:** TPS7A1650 for input voltages of up to 60 V, instead of the TPS7B6950 with a limit of 45 V. Its enable input is connected to the same voltage. For this input the datasheet recommends up to 40 V and states 62 V as the absolute limit, so the calculated peak lies briefly above the recommended range.
- **Diodes D2 and D3:** RB160MM-60 with a reverse voltage of 60 V instead of 40 V.
- **Capacitors C1, C3, C4, C5, C6 and C10:** rated for 100 V instead of 50 V.
- **Capacitors C10 and C11** are placed closer to the regulator U3.
- **Enclosure:** lower sill below the output terminal and a stepped joint in the rounded corners, see the [README of the enclosure](enclosure/README.md).
- The new revision number is printed on the board.

Outline, mounting holes, connectors, pin assignment and firmware are the same as in V2.6.4.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.6.5_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6.5_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.6.5_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6.5_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Nano_V2.6.5_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/LED-Controller-Nano_V2.6.5_enclosure_assembled.png" alt="3D view of the LED-Controller Nano V2.6.5 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano V2.6.5

Die V2.6.5 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1-H4X). Sie baut auf der [V2.6.4](../V2.6.4/README.md#deutsch) auf. Datum der Fassung: 31.12.2026.

> **⚠️ Warnung**
>
> **Ersetzt durch die [V2.6.6](../V2.6.6/README.md#deutsch).** Bei der V2.6.5 schützt die Sicherung F1 nur den LED-Ausgang; die 3,3-V- und die 5-V-Versorgung und die Schutzdiode liegen davor.
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.5</td><td align="center">31.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.6.5_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.6.5" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Nano V2.6.5, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Nano V2.6.5, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.6.5, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.6.5_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.6.5, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (3)</b></summary>

- **Sicherung F1:** Die Sicherung schützt nur den LED-Ausgang. Einen Kurzschluss in der Elektronik schaltet nur das Netzteil ab. Das ist in der [V2.6.6](../V2.6.6/README.md#deutsch) geändert.
- **Spule L1:** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.
- **Kein Pufferkondensator:** Die Platine hat keinen Elektrolytkondensator am Eingang. Für einen langen LED-Streifen wird ein Kondensator von 470 bis 1000 µF direkt am Anfang des Streifens empfohlen.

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
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Die in dieser Fassung geänderten Teile sind gegen ihre Datenblätter geprüft; die übrigen Teile sind dieselben wie bei der V2.6.4.</sub><br>
<sub>*2 Die DFM-Prüfung von JLCPCB ist für diese Fassung noch nicht gemacht. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind direkt an den Gerber-Dateien geprüft und eingehalten. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Gerechnet, nicht gemessen: 3 A Dauerstrom im geschlossenen Gehäuse bei 45 °C Innenluft.</sub><br>
<sub>*4 Gerechnet am Endstand dieser Fassung: Platine, Boden und Deckel überschneiden sich nicht, auch nicht beim Abheben des Deckels. Nicht mit einem Druck geprüft.</sub><br>
<sub>*5 Die Images haben denselben Inhalt wie die der V2.6.4, weil die Pin-Belegung dieselbe ist. Sie sind auf private Angaben geprüft und auf keiner Platine installiert.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

**Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Sicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Eingang 12–24 V. Gerechneter Dauerstrom am Ausgang (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 3 A, Sicherung 4 A. Die Platine hat keine Strommessung; die Firmware begrenzt die Helligkeit nur nach einer Schätzung des Stroms (siehe die [README der Firmware](firmware/README.md#deutsch)). Halbleiter halten 15 K Abstand zu ihrer Grenze, die Sicherung folgt dem Derating des Herstellers. Die Datenleitung bis zur ersten LED höchstens etwa 1,5 m lang.

**USB und die 12–24-V-Versorgung dürfen nicht gleichzeitig angeschlossen sein.** Fällt der Abwärtswandler U2 mit einem Kurzschluss aus, liegt die Versorgungsspannung an den USB-Datenleitungen und kann den angeschlossenen Computer beschädigen (aus der Schaltung abgeleitet, nicht getestet).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Schaltung ist die der [V2.6.0](../V2.6.0/README.md#deutsch) mit den [Änderungen der V2.6.1](../V2.6.1/README.md#deutsch); die V2.6.2 bis V2.6.4 haben sie nicht geändert. Die V2.6.5 hat einen anderen 5-V-Regler U3 sowie Kondensatoren und Dioden für höhere Spannungen, siehe [Änderungen](#changes-from-v264-de). Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

</details>

<a name="changes-from-v264-de" id="changes-from-v264-de"></a>

## Änderungen gegenüber der V2.6.4

Geändert sind die Bauteile am Eingang der Versorgung und am 5-V-Regler, damit die Platine an ein schon eingeschaltetes 24-V-Netzteil angeschlossen werden kann.

- **Spannungsspitze beim Einstecken:** Bis zur V2.6.4 kann die Spannung hinter der Diode D2 kurz über 45 V steigen, die Grenze des 5-V-Reglers. Mit den neuen Kondensatoren C3, C4 und C5 beträgt die gerechnete Spitze bei 24 V etwa 43 V. Gerechnet, nicht gemessen.
- **5-V-Regler U3:** TPS7A1650 für Eingangsspannungen bis 60 V statt des TPS7B6950 mit der Grenze 45 V. Sein Freigabeeingang liegt an derselben Spannung. Das Datenblatt empfiehlt dort bis 40 V und nennt 62 V als absolute Grenze, die gerechnete Spitze liegt also kurz über dem empfohlenen Bereich.
- **Dioden D2 und D3:** RB160MM-60 mit 60 V Sperrspannung statt 40 V.
- **Kondensatoren C1, C3, C4, C5, C6 und C10:** für 100 V statt 50 V.
- **Kondensatoren C10 und C11** sitzen näher am Regler U3.
- **Gehäuse:** niedrigere Schwelle unter der Ausgangsklemme und eine Stufe in der Fuge an den runden Ecken, siehe die [README des Gehäuses](enclosure/README.md#deutsch).
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Umriss, Befestigungslöcher, Anschlüsse, Pin-Belegung und Firmware sind dieselben wie bei der V2.6.4.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Nano_V2.6.5_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.6.5_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Nano_V2.6.5_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.6.5_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Nano_V2.6.5_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/LED-Controller-Nano_V2.6.5_enclosure_assembled.png" alt="3D-Ansicht: LED-Controller Nano V2.6.5 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
