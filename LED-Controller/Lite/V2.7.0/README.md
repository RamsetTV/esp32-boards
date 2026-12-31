<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.7.0">

<a name="led-controller-lite-v27" id="led-controller-lite-v27"></a>

# LED-Controller Lite V2.7.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.0 is the first published revision of the [LED-Controller Lite](../README.md). It is based on the [Lite Dev V2.5.0](../../Lite-Dev/V2.5.0/README.md) and has a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). Date of the revision: 2026-12-08.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.0</td><td align="center">2026‑12‑08</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.7.0_3d.png" alt="3D view of the LED-Controller Lite V2.7.0" width="640">

<table>
<tr>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.7.0, 3D view"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.7.0, seen from below, 3D view"></td>
<td width="20%"><img src="manufacturing/Assembly_LED-Controller-Lite_V2.7.0_top.png" width="100%" alt="Assembly drawing of the LED-Controller Lite, revision V2.7.0, top side"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.7.0, rendered from the Gerber files"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.7.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the earlier name "Lite S3". The name of this variant is now Lite.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Assembly drawing of the design, top side. All parts are on the top side.*

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ❌ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ❌ | Firmware test | ❌ |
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

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8R2 (8 MB flash, 2 MB PSRAM), soldered; onboard USB-C port J3 for the firmware |
| PCB | 4 copper layers, 93.98 × 93.98 mm (corner at the top right: radius 1.016 mm), all parts on the top side |
| Power supply | 12 to 24 V at the XT60 connector J1 or at the DC socket J2; reverse polarity protection with two LM74700 controllers and MOSFETs; TVS diode SMCJ26A; fuses: F1 7.5 A for J1, F2 5 A for J2; through J2 at most 4 A continuous |
| Outputs | four outputs for LED strips at the screw terminals J12 to J15 (+, data, −); each output has a fuse F3 to F6 (printed: 7.5 A); at most 5 A per output and 6 A in total (calculated, not measured; a higher value printed on the board does not apply) |
| Level shifter | SN74HCT245 (U13) with 330 Ω series resistors in the data lines |
| 5 V supply | LMR36520 (U10), 5 V for the control electronics; the control electronics can also be supplied through USB (diode D4) |
| Current measurement | INA226 (U5) with a 1 mΩ measuring resistor (RS1); separate measuring lines to the resistor |
| Fan | connector J10 (4 pins, 12 V, PWM, tacho); jumper JP3 selects a 4-pin or a 3-pin fan |
| Sensors | temperature sensor DS18B20U (U17), infrared receiver TSOP4838 (U16), connectors for an INMP441 microphone module (J8, J9) and a PIR sensor (J11) |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | XT60 connector | Power supply 12 to 24 V |
| J2 | DC socket | Power supply 12 to 24 V (alternative to J1) |
| J3 | USB-C | Firmware; supplies the control electronics only |
| J8, J9 | socket strips, 3 pins each | INMP441 microphone module |
| J10 | connector, 4 pins | Fan, 12 V |
| J11 | pin header, 6 pins | Expansion: 3.3 V, GND, SDA, SCL, IO15, 5 V (printed for a PIR sensor: 5 V, IO15, GND) |
| J12 to J15 | screw terminals, 3 pins | LED outputs 1 to 4 |
| JP3 | pin header, 3 pins, with jumper | Fan type (printed 4PIN and 3PIN). The jumper is set before the lid is mounted (printed: "Set JP3 before lid"). |
| SW1 | slide switch | Status LEDs on or off |
| SW2 | push button | BOOT button, also the button for WLED |
| SW3 | push button | RESET |
| F1, F2 | fuse holders | Input fuses (J1 and J2) |
| F3 to F6 | fuse holders | Output fuses 1 to 4 |

Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.7.0_top.pdf) shows all designators.

## Details

<a name="gpio-assignment" id="gpio-assignment"></a>

<details>
<summary><b>GPIO assignment</b></summary>

The assignment of the pins is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as a PDF: [sheets (A4)](schematic/LED-Controller-Lite_V2.7.0_schematic_sheets_A4.pdf) and [overview of all parts (A3)](schematic/LED-Controller-Lite_V2.7.0_schematic_overview_A3.pdf). The netlist of the schematic was compared with the netlist of the board.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (6)</b></summary>

- The main fuse F1 has a value of 7.5 A, not 15 A as printed on the board. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured). No copper weight is specified for this revision; the values are therefore calculated for 1 oz on the outer layers.
- The revision has not been tested in hardware. This includes the firmware, the dimming of the status LEDs, the switching of the fan supply and the entry into the download mode.
- At the USB-C socket J3, the solder mask bridges between the pads are 0.12 mm wide in the Gerber archive. The automatic check of JLCPCB (JLCDFM) marks these bridges.
- At the pad of the converter U10 (pin 9), a via lies inside the pad. This is intended for the thermal connection.
- The Coilcraft inductor L2 (XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

<a name="changes-from-the-lite-dev-v25" id="changes-from-the-lite-dev-v25"></a>

## Changes from the Lite Dev V2.5.0

- ESP32-S3 module soldered onto the board instead of the plug-in ESP32 DevKitC. The onboard USB-C port J3 connects to the USB interface of the module and is used for the firmware.
- Switching regulator LMR51610 (U21) with a 3.3 µH inductor for the 3.3 V supply instead of a linear regulator. It is the same circuit as on the [IR-RF-Controller Dev V2.6.0](../../../IR-RF-Controller/Dev/V2.6.0/README.md).
- Own 12 V supply for the fan (LMR51606, U20). The firmware can switch it off through GPIO 46. Without firmware it is on.
- Status LEDs with a common switching transistor that the firmware can dim through GPIO 16. Without firmware the status LEDs are off. The slide switch SW1 switches them off in any case. The two reverse polarity indicators LED1 and LED2 are not dimmed.
- Measurement of the input voltage by the ESP32-S3 (GPIO 1, voltage divider R88, R8, R9), in addition to the INA226.
- Filter (100 Ω and 22 µF) in the 3.3 V line of the microphone connector J9.
- The DC socket J2 has its own fuse F2.
- The corner at the top right of the board has a radius of 1.016 mm (the other three corners: 3.048 mm), so that the ESP32-S3 module stays inside the board outline.
- The routing has been cleaned up (leftover track pieces removed). The circuit is unchanged.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as PDF (A4 sheets and A3 overview) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, assembly drawing, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and a ready-made firmware image (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-lite-v27-1" id="led-controller-lite-v27-1"></a>

# LED-Controller Lite V2.7.0

Die V2.7.0 ist die erste veröffentlichte Fassung des [LED-Controllers Lite](../README.md#deutsch). Sie baut auf der [Lite Dev V2.5.0](../../Lite-Dev/V2.5.0/README.md#deutsch) auf und hat ein aufgelötetes ESP32-S3-Modul (ESP32-S3-WROOM-1-N8R2). Datum der Fassung: 08.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.0</td><td align="center">08.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.7.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.7.0" width="640">

<table>
<tr>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.7.0, 3D-Ansicht"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.7.0, von unten gesehen, 3D-Ansicht"></td>
<td width="20%"><img src="manufacturing/Assembly_LED-Controller-Lite_V2.7.0_top.png" width="100%" alt="Bestückungsplan des LED-Controllers Lite, Fassung V2.7.0, Oberseite"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.7.0, erzeugt aus den Gerber-Dateien"></td>
<td width="20%"><img src="../../images/LED-Controller-Lite_V2.7.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.7.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den früheren Namen „Lite S3“. Der Name dieser Variante lautet jetzt Lite.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Bestückungsplan des Entwurfs, Oberseite. Alle Bauteile liegen auf der Oberseite.*

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ❌ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ❌ | Firmwaretest | ❌ |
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

| Punkt | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8R2 (8 MB Flash, 2 MB PSRAM), aufgelötet; Onboard-USB-C-Anschluss J3 für die Firmware |
| Platine | 4 Kupferlagen, 93,98 × 93,98 mm (Ecke oben rechts: Radius 1,016 mm), alle Bauteile auf der Oberseite |
| Stromversorgung | 12 bis 24 V am XT60-Anschluss J1 oder an der DC-Buchse J2; Verpolungsschutz mit zwei LM74700-Controllern und MOSFETs; TVS-Diode SMCJ26A; Sicherungen: F1 7,5 A für J1, F2 5 A für J2; über J2 höchstens 4 A dauerhaft |
| Ausgänge | vier Ausgänge für LED-Streifen an den Schraubklemmen J12 bis J15 (+, Daten, −); jeder Ausgang hat eine Sicherung F3 bis F6 (aufgedruckt: 7,5 A); höchstens 5 A je Ausgang und 6 A insgesamt (gerechnet, nicht gemessen; ein höherer Aufdruck auf der Platine gilt nicht) |
| Pegelwandler | SN74HCT245 (U13) mit 330-Ω-Vorwiderständen in den Datenleitungen |
| 5-V-Versorgung | LMR36520 (U10), 5 V für die Steuerelektronik; die Steuerelektronik kann auch über USB versorgt werden (Diode D4) |
| Strommessung | INA226 (U5) mit einem 1-mΩ-Messwiderstand (RS1); eigene Messleitungen zum Widerstand |
| Lüfter | Anschluss J10 (4 Pin, 12 V, PWM, Tacho); der Jumper JP3 wählt einen 4-poligen oder einen 3-poligen Lüfter |
| Sensoren | Temperatursensor DS18B20U (U17), Infrarot-Empfänger TSOP4838 (U16), Anschlüsse für ein INMP441-Mikrofonmodul (J8, J9) und einen PIR-Sensor (J11) |

## Anschlüsse und Bedienelemente

| Bezeichner | Typ | Funktion |
|---|---|---|
| J1 | XT60-Anschluss | Stromversorgung 12 bis 24 V |
| J2 | DC-Buchse | Stromversorgung 12 bis 24 V (alternativ zu J1) |
| J3 | USB-C | Firmware; versorgt nur die Steuerelektronik |
| J8, J9 | Buchsenleisten, je 3 Pin | INMP441-Mikrofonmodul |
| J10 | Steckverbinder, 4 Pin | Lüfter, 12 V |
| J11 | Stiftleiste, 6 Pin | Erweiterung: 3,3 V, GND, SDA, SCL, IO15, 5 V (aufgedruckt für einen PIR-Sensor: 5 V, IO15, GND) |
| J12 bis J15 | Schraubklemmen, 3 Pin | LED-Ausgänge 1 bis 4 |
| JP3 | Stiftleiste, 3 Pin, mit Jumper | Lüftertyp (aufgedruckt 4PIN und 3PIN). Der Jumper wird vor dem Aufsetzen des Deckels gesetzt (aufgedruckt: „Set JP3 before lid“). |
| SW1 | Schiebeschalter | Status-LEDs ein oder aus |
| SW2 | Taster | BOOT-Taster, auch der Taster für WLED |
| SW3 | Taster | RESET |
| F1, F2 | Sicherungshalter | Eingangssicherungen (J1 und J2) |
| F3 bis F6 | Sicherungshalter | Ausgangssicherungen 1 bis 4 |

Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.7.0_top.pdf) zeigt alle Bezeichner.

## Einzelheiten

<a name="gpio-belegung" id="gpio-belegung"></a>

<details>
<summary><b>GPIO-Belegung</b></summary>

Die Belegung der Pins ist auf der Platine gedruckt und in der [README der Firmware](firmware/README.md#deutsch) aufgelistet.

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF vor: [Blätter (A4)](schematic/LED-Controller-Lite_V2.7.0_schematic_sheets_A4.pdf) und [Übersicht aller Bauteile (A3)](schematic/LED-Controller-Lite_V2.7.0_schematic_overview_A3.pdf). Die Netzliste des Schaltplans wurde mit der Netzliste der Platine verglichen.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (6)</b></summary>

- Die Hauptsicherung F1 hat einen Wert von 7,5 A, nicht 15 A wie auf der Platine aufgedruckt. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen). Für diese Fassung ist keine Kupferstärke festgelegt; die Werte sind deshalb für 1 oz auf den Außenlagen gerechnet.
- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, das Dimmen der Status-LEDs, das Schalten der Lüfterversorgung und den Übergang in den Download-Modus.
- An der USB-C-Buchse J3 sind die Lötstopplack-Stege zwischen den Pads im Gerber-Archiv 0,12 mm breit. Die automatische Prüfung von JLCPCB (JLCDFM) markiert diese Stege.
- Am Pad des Wandlers U10 (Pin 9) liegt ein Via im Pad. Das ist für die thermische Anbindung vorgesehen.
- Die Coilcraft-Spule L2 (XAL5050-103MEC) und das ESP32-S3-Modul haben jeweils nur eine Bezugsquelle.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

<a name="änderungen-gegenüber-der-lite-dev-v25" id="änderungen-gegenüber-der-lite-dev-v25"></a>

## Änderungen gegenüber der Lite Dev V2.5.0

- ESP32-S3-Modul auf die Platine gelötet anstelle des gesteckten ESP32 DevKitC. Der Onboard-USB-C-Anschluss J3 ist mit der USB-Schnittstelle des Moduls verbunden und dient für die Firmware.
- Schaltregler LMR51610 (U21) mit einer 3,3-µH-Spule für die 3,3-V-Versorgung anstelle eines Linearreglers. Es ist dieselbe Schaltung wie beim [IR-RF-Controller Dev V2.6.0](../../../IR-RF-Controller/Dev/V2.6.0/README.md#deutsch).
- Eigene 12-V-Versorgung für den Lüfter (LMR51606, U20). Die Firmware kann sie über GPIO 46 abschalten. Ohne Firmware ist sie an.
- Status-LEDs mit einem gemeinsamen Schalttransistor, den die Firmware über GPIO 16 dimmen kann. Ohne Firmware sind die Status-LEDs aus. Der Schiebeschalter SW1 schaltet sie in jedem Fall aus. Die beiden Verpolungsanzeigen LED1 und LED2 werden nicht gedimmt.
- Messung der Eingangsspannung durch den ESP32-S3 (GPIO 1, Spannungsteiler R88, R8, R9), zusätzlich zum INA226.
- Filter (100 Ω und 22 µF) in der 3,3-V-Leitung des Mikrofonanschlusses J9.
- Die DC-Buchse J2 hat eine eigene Sicherung F2.
- Die Ecke oben rechts der Platine hat den Radius 1,016 mm (die anderen drei Ecken: 3,048 mm), damit das ESP32-S3-Modul innerhalb des Platinenumrisses bleibt.
- Die Leiterbahnführung wurde bereinigt (übrig gebliebene Leiterbahnstücke entfernt). Der Schaltplan ist unverändert.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als PDF (A4-Blätter und A3-Übersicht) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, Bestückungsplan, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und ein fertiges Firmware-Image (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
