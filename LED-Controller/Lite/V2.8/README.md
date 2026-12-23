# LED-Controller Lite V2.8

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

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

**Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<img src="../../images/LED-Controller-Lite_V2.8_3d.png" alt="3D view of the LED-Controller Lite V2.8" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

<p>
  <img src="../../images/LED-Controller-Lite_V2.8_3d_top.png" alt="Top side of the LED-Controller Lite V2.8, 3D view" width="49%">
  <img src="../../images/LED-Controller-Lite_V2.8_3d_bottom.png" alt="Bottom side of the LED-Controller Lite V2.8, seen from below, 3D view" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

<p>
  <img src="../../images/LED-Controller-Lite_V2.8_top.png" alt="Top side of the bare board LED-Controller Lite V2.8, rendered from the Gerber files" width="49%">
  <img src="../../images/LED-Controller-Lite_V2.8_bottom.png" alt="Bottom side of the bare board LED-Controller Lite V2.8, seen from below, rendered from the Gerber files" width="49%">
</p>

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

V2.8 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.7](../V2.7/README.md). Date of the revision: 2026-12-12.

## Changes from V2.7

- Protection stage in each data output (150 Ω 2512 resistor, transistors 2N7002K and BSS84DW, diode 1N4148WS, resettable fuse 0603L002 with 47 nF in parallel, TVS diode SD36C). According to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips; all data outputs at the same time withstand it only for a short time. This has not been tested.
- Level shifter SN74AHCT540 (U13) instead of SN74HCT245. U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO. The pins and the polarity for the firmware are unchanged. The resistors R47 to R50 are 0 Ω. The protection diode array U15 (SRV05) and the capacitor C75 are removed.
- Transistor Q11: DMN62D0U-7 (60 V).
- The push buttons SW2 and SW3 (Omron B3F-3152) have a new footprint. Their pins 3 and 4 are connected to GND.
- Wider track for the 12 V fan supply (0.46 mm instead of 0.30 mm). The logo on the bottom side is moved by 3.12 mm.
- Larger pads at the plated holes and slots of J1, J2, J3, J10 and JP3, so that the annular ring is at least 0.254 mm.
- Copper weight 2 oz on all layers.
- The board is labelled "V2.8 Lite". The earlier name "Lite S3" is no longer printed.
- Board: 193 parts instead of 154. The connectors, the mounting holes and the outline are unchanged.

## Technical data

The technical data of [V2.7](../V2.7/README.md#technical-data) apply, with the changes listed above. The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

## Circuit

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

## Open points

- The revision has not been tested in hardware. This includes the firmware, the protection stage and the entry into the download mode.
- At the USB-C socket J3 the solder mask bridges between the pads are 0.12 mm wide. For 2 oz copper, JLCPCB states a minimum of 0.20 mm.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- The enclosure is the enclosure of V2.7 (see [`enclosure/`](enclosure/README.md)). The connectors, the mounting holes and the outline are unchanged; the new parts are flat surface-mounted parts.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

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

**Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<img src="../../images/LED-Controller-Lite_V2.8_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

<p>
  <img src="../../images/LED-Controller-Lite_V2.8_3d_top.png" alt="Oberseite des LED-Controllers Lite V2.8, 3D-Ansicht" width="49%">
  <img src="../../images/LED-Controller-Lite_V2.8_3d_bottom.png" alt="Unterseite des LED-Controllers Lite V2.8, von unten gesehen, 3D-Ansicht" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

<p>
  <img src="../../images/LED-Controller-Lite_V2.8_top.png" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8, erzeugt aus den Gerber-Dateien" width="49%">
  <img src="../../images/LED-Controller-Lite_V2.8_bottom.png" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8, von unten gesehen, erzeugt aus den Gerber-Dateien" width="49%">
</p>

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

Die V2.8 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.7](../V2.7/README.md#deutsch) auf. Datum der Fassung: 12.12.2026.

## Änderungen gegenüber der V2.7

- Schutzstufe in jedem Datenausgang (Widerstand 150 Ω 2512, Transistoren 2N7002K und BSS84DW, Diode 1N4148WS, rückstellende Sicherung 0603L002 mit 47 nF parallel, TVS-Diode SD36C). Nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus; alle Datenausgänge gleichzeitig halten sie nur kurze Zeit aus. Das ist nicht getestet.
- Pegelwandler SN74AHCT540 (U13) anstelle des SN74HCT245. U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO. Die Pins und die Polarität für die Firmware sind unverändert. Die Widerstände R47 bis R50 haben 0 Ω. Das Schutzdioden-Array U15 (SRV05) und der Kondensator C75 entfallen.
- Transistor Q11: DMN62D0U-7 (60 V).
- Die Taster SW2 und SW3 (Omron B3F-3152) haben einen neuen Footprint. Ihre Pins 3 und 4 sind mit GND verbunden.
- Breitere Leiterbahn für die 12-V-Lüfterversorgung (0,46 mm statt 0,30 mm). Das Logo auf der Unterseite ist um 3,12 mm versetzt.
- Größere Pads an den durchkontaktierten Bohrungen und Schlitzen von J1, J2, J3, J10 und JP3, sodass der Restring mindestens 0,254 mm beträgt.
- Kupferstärke 2 oz auf allen Lagen.
- Die Platine trägt den Aufdruck „V2.8 Lite“. Der frühere Name „Lite S3“ ist nicht mehr gedruckt.
- Platine: 193 Bauteile statt 154. Die Anschlüsse, die Befestigungslöcher und der Umriss sind unverändert.

## Technische Daten

Es gelten die technischen Daten der [V2.7](../V2.7/README.md#deutsch) mit den oben genannten Änderungen. Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

## Schaltung

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

## Offene Punkte

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Schutzstufe und den Wechsel in den Download-Modus.
- An der USB-C-Buchse J3 sind die Lötstopplack-Stege zwischen den Pads 0,12 mm breit. Für 2 oz Kupfer nennt JLCPCB mindestens 0,20 mm.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Das Gehäuse ist das Gehäuse der V2.7 (siehe [`enclosure/`](enclosure/README.md#deutsch)). Die Anschlüsse, die Befestigungslöcher und der Umriss sind unverändert; die neuen Bauteile sind flache oberflächenmontierte Bauteile.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
