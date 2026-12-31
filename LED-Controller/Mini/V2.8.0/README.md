<img src="../../../images/banner/led-controller-mini.jpg" width="100%" alt="LED-Controller Mini V2.8.0">

<a name="led-controller-mini-v28" id="led-controller-mini-v28"></a>

# LED-Controller Mini V2.8.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.0 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It follows V2.6.0; the number V2.7.0 was not published. Date of the revision: 2026-12-12.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)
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

<img src="../../images/LED-Controller-Mini_V2.8.0_3d.png" alt="3D view of the LED-Controller Mini V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Mini V2.8.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Mini V2.8.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Mini V2.8.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Mini V2.8.0, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Several copper areas that carry the supply only touch at their edges and do not overlap: between the main fuse F1 and the current measurement, at both LED outputs, and on an inner layer in the connection to the 5 V regulator. The areas probably merge during manufacturing, but this is not proven. Without these connections the LED outputs and the control electronics are not supplied from the 12–24 V input. This was found in the manufacturing data and has not been tested on a board. It is corrected in [V2.8.3](../V2.8.3/README.md); V2.8.2 has the same fault.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (4)</b></summary>

- **Main fuse F1:** a fuse of 7.5 A is used, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the transistor Q1 and the terminals above their limits (calculated for V2.8.4, not measured).
- **Temperature sensor:** the Mini uses the same sensor type as the Lite Dev (DS18B20U(MY), LCSC C22360666). On the Lite Dev V2.0.0, a sensor of this type reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. Whether every sensor of this type behaves in this way is not known.
- **Only USB connected:** the level shifter is then supplied and drives the data line of an LED strip that has no supply.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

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

## Currents

- Design value: 6 A in total through the input terminal J1, 5 A per output (a higher value printed on the board does not apply); main fuse F1 7.5 A, output fuses F3 and F4 7.5 A each. Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A.
- In a closed enclosure the heating limits the continuous current, not the copper. According to an estimate, 6 A are still possible at a room temperature of 35 °C. This has not been measured.

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (5)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the dimming of the status LEDs and the protection stage.
- At the USB-C socket J3 the solder mask bridges between the pads are 0.149 mm wide. For 2 oz copper, JLCPCB states a minimum of 0.20 mm.
- 22 places with a distance of 6.70 to 7.46 mil (0.17 to 0.19 mm) between copper of different nets. The design rule check with the rules for 2 oz copper reports no error.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The enclosure of V2.6.0 does not fit this revision without changes, because parts have moved and the fuse holder F2 is new. The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.

</details>

<a name="changes-from-v26" id="changes-from-v26"></a><a name="changes-from-v260" id="changes-from-v260"></a>

<details>
<summary><b>Changes from V2.6.0</b></summary>

- **Supply voltage 12 to 24 V.** Operation with 5 V is no longer intended. The text printed at the inputs reads "12-24V".
- Switching regulator LMR51610 (U21) with a 3.3 µH inductor for the 3.3 V supply, as on the [Lite](../../Lite/README.md). The linear regulator U11 (TLV76733) and the part U12 (LM66100) are removed.
- The DC socket J2 has its own fuse F2.
- Level shifter SN74AHCT540 (U13). Protection stage in each data output (150 Ω 2512 resistor, transistors 2N7002K and BSS84DW, diode 1N4148WS, resettable fuse 0603L002 with 47 nF in parallel, TVS diode SD36C). According to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips; all data outputs at the same time withstand it only for a short time. This has not been tested. U13 and the output stage both invert, so the signal at the terminal has the same polarity as the GPIO. The resistors R47 and R48 are 0 Ω.
- Status LEDs with a common switching transistor (Q11) that the firmware dims through GPIO 16. Without firmware the status LEDs are off. The slide switch SW1 switches them off in any case. Series resistors R7, R64 and R65: 15 kΩ; the diodes D9 and D10 protect the output LEDs against reverse voltage.
- Filter in the 3.3 V line of the microphone connector, as on the Lite.
- Input capacitors C32 and C33: 10 µF, 50 V, X7R, size 1210.
- The push buttons SW2 and SW3 (Omron B3F-3152) have a new footprint. Their pins 3 and 4 are connected to GND.
- Copper weight 2 oz on all layers; vias with 0.30 mm drill and 0.61 mm diameter. Larger pads at the plated holes and slots of F1 to F4 and J2, so that the annular ring is at least 0.254 mm. The 12 signal pads of the USB-C socket J3 are 0.025 mm narrower.
- The text printed on the board is in English. The designators of resistors, capacitors, diodes, transistors and inductors are no longer printed, except C8 and C9.
- Board: 129 parts instead of 94.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Mini_V2.8.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Mini_V2.8.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-mini-v28-1" id="led-controller-mini-v28-1"></a>

# LED-Controller Mini V2.8.0

Die V2.8.0 ist eine Fassung des [LED-Controllers Mini](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie folgt auf die V2.6.0; die Nummer V2.7.0 wurde nicht veröffentlicht. Datum der Fassung: 12.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)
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

<img src="../../images/LED-Controller-Mini_V2.8.0_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.8.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Mini V2.8.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Mini V2.8.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.8.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.8.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten und überlappen nicht: zwischen der Hauptsicherung F1 und der Strommessung, an beiden LED-Ausgängen und auf einer Innenlage in der Verbindung zum 5-V-Regler. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen werden die LED-Ausgänge und die Steuerelektronik nicht aus dem 12–24-V-Eingang versorgt. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Es ist in der [V2.8.3](../V2.8.3/README.md#deutsch) behoben; die V2.8.2 hat denselben Fehler.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (4)</b></summary>

- **Hauptsicherung F1:** Es wird eine Sicherung mit 7,5 A eingesetzt, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Transistor Q1 und die Klemmen über ihre Grenzwerte (gerechnet für die V2.8.4, nicht gemessen).
- **Temperatursensor:** Der Mini verwendet denselben Sensortyp wie die Lite Dev (DS18B20U(MY), LCSC C22360666). Auf der Lite Dev V2.0.0 meldet ein Sensor dieses Typs eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Ob sich jeder Sensor dieses Typs so verhält, ist nicht bekannt.
- **Nur USB angeschlossen:** Der Pegelwandler ist dann versorgt und treibt die Datenleitung eines LED-Streifens, der keine Versorgung hat.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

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

## Ströme

- Auslegungswert: 6 A gesamt über die Eingangsklemme J1, 5 A je Ausgang (ein höherer Aufdruck auf der Platine gilt nicht); Hauptsicherung F1 7,5 A, Ausgangssicherungen F3 und F4 je 7,5 A. Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A.
- In einem geschlossenen Gehäuse begrenzt die Erwärmung den Dauerstrom, nicht das Kupfer. Nach einer Abschätzung sind 6 A auch bei 35 °C Raumtemperatur noch möglich. Das ist nicht gemessen.

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (5)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, das Dimmen der Status-LEDs und die Schutzstufe.
- An der USB-C-Buchse J3 sind die Lötstopplack-Stege zwischen den Pads 0,149 mm breit. Für 2 oz Kupfer nennt JLCPCB mindestens 0,20 mm.
- 22 Stellen mit 6,70 bis 7,46 mil (0,17 bis 0,19 mm) Abstand zwischen Kupfer verschiedener Netze. Die Entwurfsprüfung mit den Regeln für 2 oz Kupfer meldet keinen Fehler.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Das Gehäuse der V2.6.0 passt nicht ohne Änderungen zu dieser Fassung, weil Bauteile versetzt sind und der Sicherungshalter F2 neu ist. Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.

</details>

<a name="änderungen-gegenüber-der-v26" id="änderungen-gegenüber-der-v26"></a><a name="änderungen-gegenüber-der-v260" id="änderungen-gegenüber-der-v260"></a>

<details>
<summary><b>Änderungen gegenüber der V2.6.0</b></summary>

- **Versorgungsspannung 12 bis 24 V.** Der Betrieb mit 5 V ist nicht mehr vorgesehen. Der Aufdruck an den Eingängen lautet „12-24V“.
- Schaltregler LMR51610 (U21) mit einer 3,3-µH-Spule für die 3,3-V-Versorgung, wie bei der [Lite](../../Lite/README.md#deutsch). Der Linearregler U11 (TLV76733) und das Bauteil U12 (LM66100) entfallen.
- Die DC-Buchse J2 hat eine eigene Sicherung F2.
- Pegelwandler SN74AHCT540 (U13). Schutzstufe in jedem Datenausgang (Widerstand 150 Ω 2512, Transistoren 2N7002K und BSS84DW, Diode 1N4148WS, rückstellende Sicherung 0603L002 mit 47 nF parallel, TVS-Diode SD36C). Nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus; alle Datenausgänge gleichzeitig halten sie nur kurze Zeit aus. Das ist nicht getestet. U13 und die Ausgangsstufe invertieren beide; das Signal an der Klemme hat deshalb dieselbe Polarität wie der GPIO. Die Widerstände R47 und R48 haben 0 Ω.
- Status-LEDs mit einem gemeinsamen Schalttransistor (Q11), den die Firmware über GPIO 16 dimmt. Ohne Firmware sind die Status-LEDs aus. Der Schiebeschalter SW1 schaltet sie in jedem Fall aus. Vorwiderstände R7, R64 und R65: 15 kΩ; die Dioden D9 und D10 schützen die Ausgangs-LEDs vor Sperrspannung.
- Filter in der 3,3-V-Leitung des Mikrofonanschlusses, wie bei der Lite.
- Eingangskondensatoren C32 und C33: 10 µF, 50 V, X7R, Bauform 1210.
- Die Taster SW2 und SW3 (Omron B3F-3152) haben einen neuen Footprint. Ihre Pins 3 und 4 sind mit GND verbunden.
- Kupferstärke 2 oz auf allen Lagen; Vias mit 0,30 mm Bohrung und 0,61 mm Durchmesser. Größere Pads an den durchkontaktierten Bohrungen und Schlitzen von F1 bis F4 und J2, sodass der Restring mindestens 0,254 mm beträgt. Die 12 Signalpads der USB-C-Buchse J3 sind 0,025 mm schmaler.
- Der Aufdruck auf der Platine ist englisch. Die Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen sind nicht mehr gedruckt, außer C8 und C9.
- Platine: 129 Bauteile statt 94.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Mini_V2.8.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Mini_V2.8.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
