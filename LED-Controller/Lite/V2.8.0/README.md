<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.0">

<a name="led-controller-lite-v28" id="led-controller-lite-v28"></a>

# LED-Controller Lite V2.8.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.0 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.7.0](../V2.7.0/README.md). Date of the revision: 2026-12-12.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.0</td><td align="center">2026‑12‑12</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.0_3d.png" alt="3D view of the LED-Controller Lite V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.0, seen from below, rendered from the Gerber files"></td>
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

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

## Technical data

The technical data of [V2.7.0](../V2.7.0/README.md#technical-data) apply, with the changes listed above. The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

Currents: at most 8 A in total and 5 A per output, main fuse F1 10 A, through the DC socket J2 at most 4 A continuous with the fuse F2 of 5 A (calculated for 2 oz copper on all layers, not measured; a higher value printed on the board does not apply).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (7)</b></summary>

- The main fuse F1 has a value of 10 A, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured).
- The revision has not been tested in hardware. This includes the firmware, the protection stage and the entry into the download mode.
- At the USB-C socket J3 the solder mask bridges between the pads are 0.12 mm wide. For 2 oz copper, JLCPCB states a minimum of 0.20 mm.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- The enclosure is the enclosure of V2.7.0 (see [`enclosure/`](enclosure/README.md)). The connectors, the mounting holes and the outline are unchanged; the new parts are flat surface-mounted parts.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

<a name="changes-from-v27" id="changes-from-v27"></a>

## Changes from V2.7.0

- Protection stage in each data output (150 Ω 2512 resistor, transistors 2N7002K and BSS84DW, diode 1N4148WS, resettable fuse 0603L002 with 47 nF in parallel, TVS diode SD36C). According to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips; all data outputs at the same time withstand it only for a short time. This has not been tested.
- Level shifter SN74AHCT540 (U13) instead of SN74HCT245. U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO. The pins and the polarity for the firmware are unchanged. The resistors R47 to R50 are 0 Ω. The protection diode array U15 (SRV05) and the capacitor C75 are removed.
- Transistor Q11: DMN62D0U-7 (60 V).
- The push buttons SW2 and SW3 (Omron B3F-3152) have a new footprint. Their pins 3 and 4 are connected to GND.
- Wider track for the 12 V fan supply (0.46 mm instead of 0.30 mm). The logo on the bottom side is moved by 3.12 mm.
- Larger pads at the plated holes and slots of J1, J2, J3, J10 and JP3, so that the annular ring is at least 0.254 mm.
- Copper weight 2 oz on all layers.
- The board is labelled "V2.8 Lite". The earlier name "Lite S3" is no longer printed.
- Board: 193 parts instead of 154. The connectors, the mounting holes and the outline are unchanged.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-lite-v28-1" id="led-controller-lite-v28-1"></a>

# LED-Controller Lite V2.8.0

Die V2.8.0 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.7.0](../V2.7.0/README.md#deutsch) auf. Datum der Fassung: 12.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.0</td><td align="center">12.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

## Technische Daten

Es gelten die technischen Daten der [V2.7.0](../V2.7.0/README.md#deutsch) mit den oben genannten Änderungen. Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

Ströme: höchstens 8 A gesamt und 5 A je Ausgang, Hauptsicherung F1 10 A, über die DC-Buchse J2 höchstens 4 A dauerhaft mit der Sicherung F2 von 5 A (gerechnet für 2 oz Kupfer auf allen Lagen, nicht gemessen; ein höherer Aufdruck auf der Platine gilt nicht).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (7)</b></summary>

- Die Hauptsicherung F1 hat einen Wert von 10 A, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen).
- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Schutzstufe und den Wechsel in den Download-Modus.
- An der USB-C-Buchse J3 sind die Lötstopplack-Stege zwischen den Pads 0,12 mm breit. Für 2 oz Kupfer nennt JLCPCB mindestens 0,20 mm.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Das Gehäuse ist das Gehäuse der V2.7.0 (siehe [`enclosure/`](enclosure/README.md#deutsch)). Die Anschlüsse, die Befestigungslöcher und der Umriss sind unverändert; die neuen Bauteile sind flache oberflächenmontierte Bauteile.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

<a name="änderungen-gegenüber-der-v27" id="änderungen-gegenüber-der-v27"></a>

## Änderungen gegenüber der V2.7.0

- Schutzstufe in jedem Datenausgang (Widerstand 150 Ω 2512, Transistoren 2N7002K und BSS84DW, Diode 1N4148WS, rückstellende Sicherung 0603L002 mit 47 nF parallel, TVS-Diode SD36C). Nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus; alle Datenausgänge gleichzeitig halten sie nur kurze Zeit aus. Das ist nicht getestet.
- Pegelwandler SN74AHCT540 (U13) anstelle des SN74HCT245. U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO. Die Pins und die Polarität für die Firmware sind unverändert. Die Widerstände R47 bis R50 haben 0 Ω. Das Schutzdioden-Array U15 (SRV05) und der Kondensator C75 entfallen.
- Transistor Q11: DMN62D0U-7 (60 V).
- Die Taster SW2 und SW3 (Omron B3F-3152) haben einen neuen Footprint. Ihre Pins 3 und 4 sind mit GND verbunden.
- Breitere Leiterbahn für die 12-V-Lüfterversorgung (0,46 mm statt 0,30 mm). Das Logo auf der Unterseite ist um 3,12 mm versetzt.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen von J1, J2, J3, J10 und JP3, sodass der Restring mindestens 0,254 mm beträgt.
- Kupferstärke 2 oz auf allen Lagen.
- Die Platine trägt den Aufdruck „V2.8 Lite“. Der frühere Name „Lite S3“ ist nicht mehr gedruckt.
- Platine: 193 Bauteile statt 154. Die Anschlüsse, die Befestigungslöcher und der Umriss sind unverändert.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
