<img src="../../images/banner/thread-border-router.jpg" width="100%" alt="Thread Border Router V1.1.0">

<a name="thread-border-router-v11" id="thread-border-router-v11"></a>

# Thread Border Router V1.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.1.0 is a revision of the [Thread Border Router](../README.md). It is based on [V1.0.0](../V1.0.0/README.md) and has the same functions. Date of the revision: 2026-12-17.

> [!WARNING]
> **Status: alpha, in development.** This board is a design. The firmware in [`firmware/`](firmware/README.md) is built, but it has not run on this board or on any other hardware. The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">2026‑12‑17</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../images/Thread-Border-Router_V1.1.0_3d.png" alt="3D view of the Thread Border Router V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_3d_top.png" width="100%" alt="Top side of the Thread Border Router V1.1.0, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_3d_bottom.png" width="100%" alt="Bottom side of the Thread Border Router V1.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_top.png" width="100%" alt="Top side of the bare board Thread Border Router V1.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_bottom.png" width="100%" alt="Bottom side of the bare board Thread Border Router V1.1.0, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Two solder pads in the Ethernet part are connected only at the edge of a trace: the termination resistor R37 of the receive pair overlaps its trace only at one corner of the pad (about 0.02 mm), and pin 4 of the Ethernet controller U8, one of its 3.3 V supply pins, overlaps its trace by about 0.016 mm. After etching these connections can be missing or unreliable. Ethernet may then not work or work with errors; Wi-Fi, Thread and the power supply are not affected. This was found in the manufacturing data and has not been tested on a board. It is corrected in [V1.2.0](../V1.2.0/README.md).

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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *3</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked; the capacitance at the USB input (22 µF) exceeds the USB limit of 10 µF and is still open.</sub><br>
<sub>*2 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. All messages have been evaluated. The note on manufacturing at the top of this page applies. The reported gaps below 0.09 mm are between copper of the same net. The printed text and outlines partly reach into openings of the solder mask and may be incomplete there.</sub><br>
<sub>*3 Calculated; several ceramic capacitors and the PoE module exceed the temperature limit used in the calculation with 45 °C air inside.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Main processor | ESP32-S3-WROOM-1-N8R2 (U5): border router software, Wi-Fi and Ethernet |
| Thread radio | ESP32-H2-MINI-1U-H4S (U9) as radio co-processor, connected to the ESP32-S3 through a UART; MHF III antenna connector on the module (pigtail MHF III to RP-SMA), external antenna |
| Network | Ethernet with the W5500 (U8) at the RJ45 socket J3 with Power over Ethernet (PoE module U2); Wi-Fi of the ESP32-S3 |
| Power supply | USB-C (J1, 5 V, at least 1 A) or PoE; each input with an electronic fuse TPS259470 (U1, U3); 3.3 V from the buck converter SY8089 (U4) |
| Controls | push button SW1 (BOOT), dimmable status LED LED1, six test pads for the emergency flash path |
| PCB | 60 × 64 mm, 4 copper layers, all parts on the top side; 3 mounting holes M3 |
| Number of parts | 114 parts (113 for machine assembly, RJ45 socket J3 through-hole) and 6 test pads |

## Details

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (8)</b></summary>

- Firmware: the board follows the hardware reference of Espressif for a Thread border router (ESP32-S3 with ESP32-H2). The firmware in [`firmware/`](firmware/README.md) (Espressif esp-thread-br, Ethernet through the W5500 or Wi-Fi) is built, but not tested on hardware.
- The minimum load of the PoE module is estimated, not measured.
- Risks of this revision, to be measured on the first build: the effect of the board on the antennas, the minimal clearances at the limit of the manufacturer, and the restart when changing from PoE to USB-C.
- The ESP32-H2 variant with a PCB antenna fits the same footprint according to the datasheet; this has not been checked on this board.
- Requirements for the firmware (described in the [README of the firmware](firmware/README.md), not tested): (1) with Ethernet as the backbone, Wi-Fi is switched off; (2) with Wi-Fi as the backbone, an external coexistence between Wi-Fi and the Thread radio is needed; (3) the Thread channel is chosen away from the Wi-Fi channels in use; (4) the transmit power is set explicitly; (5) the LEDs are dimmed, and the LEDs of the RJ45 socket never stay permanently low; (6) updates through Wi-Fi (OTA) and a neutral image without personal data; (7) the restart when changing from PoE to USB-C is mentioned in the README of the firmware.
- None of these points is tested on hardware.
- Enclosure: new for this revision; the enclosure of V1.0.0 does not fit. The enclosure in [`enclosure/`](enclosure/README.md) is a design and is not verified by a print.
- Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.1.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.1.0_top.pdf).

</details>

<a name="changes-from-v10" id="changes-from-v10"></a><a name="changes-from-v100" id="changes-from-v100"></a>

<details>
<summary><b>Changes from V1.0.0</b></summary>

- The board is smaller: 60 × 64 mm instead of 82.6 × 58.4 mm. Both cables (RJ45 and USB-C) are at the same edge, the antennas of the two radio modules are at opposite edges of the board. <sub><sup>*1</sup></sub>
- The H2 module is populated as the variant with an antenna connector (MINI-1U, MHF III connector, pigtail MHF III to RP-SMA). The external antenna belongs on the right wall of the enclosure.
- The UART header is removed. A flash path for an emergency remains: six test pads in a 2.54 mm grid (3.3 V, enable, boot pin, ground, TX, RX). Normally the board is programmed through USB-C.
- If PoE fails while USB-C stays connected, the board is designed to continue from USB-C. In V1.0.0 the board stayed off when the USB power supply delivered more than about 5.1 V. The board restarts once during this change. <sub><sup>*2</sup></sub>
- Both LEDs can be dimmed by the firmware: the status LED and the LEDs of the RJ45 socket. The LEDs of the socket must never stay permanently low in the firmware, because they would then receive a reverse voltage. <sub><sup>*3</sup></sub>
- More stable supply for the radio: additional capacitors at the output of the USB fuse, at the input and output of the PoE fuse, at the battery pin of the H2 module, and a small capacitor at the feedback divider of the 3.3 V converter, as the converter feeds a Wi-Fi module that sends in bursts. <sub><sup>*4</sup></sub>
- Termination resistors of the Ethernet receive pair and one capacitor changed: 49.9 ohm instead of 82 ohm, and 2.2 nF instead of 1 nF. <sub><sup>*5</sup></sub>
- Ground vias along the edges and at both antenna zones (87 vias, spacing at most 3 mm).
- 3 mounting holes M3 instead of 4; all are connected to ground. The USB-C socket has rear slots of 1.40 mm instead of 1.20 mm. <sub><sup>*6</sup></sub>
- The footprint of the PoE converter is corrected; the title block on the board reads "THREAD BORDER" and "ROUTER V1.1" in upper case letters, in two lines below the H2 module.

<sub>*1 Corner radius 2 mm. The distance between the two module antennas is 48.3 mm. Around each antenna the area is free of copper, parts, vias and holes on all layers, 15 mm beyond the module; the modules sit at most 1 mm from the board edge. The area is FR-4 without copper; it is not milled out. The antenna effect of the board is not measured.</sub><br>
<sub>*2 The transistor of the PoE fuse now switches the enable input of the USB fuse and no longer the overvoltage input; the pull-up resistor R17 of the signal connects to the PoE 5 V. The USB fuse restarts with its start ramp, and the 5 V capacitors cannot bridge this time. Calculated, not measured. USB to PoE stays without interruption.</sub><br>
<sub>*3 Status LED at GPIO48 with 330 ohm; the LEDs of the socket at GPIO47.</sub><br>
<sub>*4 Capacitor values: 2.2 µF at the output of the USB fuse, 100 nF each at the input and the output of the PoE fuse, 100 nF at the VBAT pin of the H2 module and 22 pF at the upper feedback resistor of the converter. In addition, a resistor of 1 megohm pulls the gate of the switching transistor to ground when PoE fails.</sub><br>
<sub>*5 The values follow the recommendation of the reference circuit of the Ethernet controller.</sub><br>
<sub>*6 Positions (x/y in mm): 56.70/3.30, 34.45/60.70 and 56.70/30.20. No fourth hole: the free corner lies in the antenna zone of the S3 module.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`Thread-Border-Router_V1.1.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`Thread-Border-Router_V1.1.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.1.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.1.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md) | Firmware sources for the ESP32-S3 and the ESP32-H2 (esp-thread-br), ready-made images (`factory` for the first installation through USB-C, `ota_with_rcp_image` for updates), Ethernet and Wi-Fi builds, licence files |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure: STL files of base, lid and button extension, OpenSCAD sources, description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="thread-border-router-v11-1" id="thread-border-router-v11-1"></a>

# Thread Border Router V1.1.0

Die V1.1.0 ist eine Fassung des [Thread Border Routers](../README.md#deutsch). Sie baut auf der [V1.0.0](../V1.0.0/README.md#deutsch) auf und hat dieselben Funktionen. Datum der Fassung: 17.12.2026.

> **⚠️ Warnung**
>
> **Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf. Die Firmware in [`firmware/`](firmware/README.md#deutsch) ist gebaut, lief aber weder auf dieser Platine noch auf anderer Hardware. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.1.0</td><td align="center">17.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../images/Thread-Border-Router_V1.1.0_3d.png" alt="3D-Ansicht des Thread Border Routers V1.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_3d_top.png" width="100%" alt="Oberseite des Thread Border Routers V1.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_3d_bottom.png" width="100%" alt="Unterseite des Thread Border Routers V1.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine Thread Border Router V1.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine Thread Border Router V1.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Zwei Lötpads im Ethernet-Teil sind nur am Rand einer Leiterbahn angeschlossen: Der Abschlusswiderstand R37 des Empfangspaars überdeckt seine Bahn nur an einer Padecke (etwa 0,02 mm), und Stift 4 des Ethernet-Bausteins U8, einer seiner 3,3-V-Versorgungsstifte, überdeckt seine Bahn um etwa 0,016 mm. Nach dem Ätzen können diese Verbindungen fehlen oder unzuverlässig sein. Ethernet arbeitet dann möglicherweise nicht oder mit Fehlern; WLAN, Thread und die Stromversorgung sind nicht betroffen. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Es ist in der [V1.2.0](../V1.2.0/README.md#deutsch) behoben.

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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *3</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Geprüft; offen ist die Kapazität am USB-Eingang (22 µF), die über der USB-Vorgabe von 10 µF liegt.</sub><br>
<sub>*2 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Alle Meldungen sind ausgewertet. Es gilt der Hinweis zur Fertigung oben auf dieser Seite. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Der Aufdruck reicht an einigen Stellen in Öffnungen des Lötstopplacks und kann dort unvollständig sein.</sub><br>
<sub>*3 Gerechnet; mehrere Keramikkondensatoren und das PoE-Modul liegen bei 45 °C Innenluft über der angesetzten Temperaturgrenze.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Punkt | Wert |
|---|---|
| Hauptprozessor | ESP32-S3-WROOM-1-N8R2 (U5): Border-Router-Software, WLAN und Ethernet |
| Thread-Funk | ESP32-H2-MINI-1U-H4S (U9) als Funk-Coprozessor, über einen UART mit dem ESP32-S3 verbunden; MHF-III-Antennenanschluss am Modul (Pigtail MHF III auf RP-SMA), externe Antenne |
| Netzwerk | Ethernet mit dem W5500 (U8) an der RJ45-Buchse J3 mit Power over Ethernet (PoE-Modul U2); WLAN des ESP32-S3 |
| Versorgung | USB-C (J1, 5 V, mindestens 1 A) oder PoE; jeder Eingang mit einer elektronischen Sicherung TPS259470 (U1, U3); 3,3 V aus dem Abwärtswandler SY8089 (U4) |
| Bedienung | Taster SW1 (BOOT), dimmbare Status-LED LED1, sechs Testpads für den Not-Flash-Weg |
| Platine | 60 × 64 mm, 4 Kupferlagen, alle Bauteile auf der Oberseite; 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 114 Bauteile (113 für die maschinelle Bestückung, RJ45-Buchse J3 bedrahtet) und 6 Testpads |

## Einzelheiten

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (8)</b></summary>

- Firmware: Die Platine folgt der Hardware-Referenz von Espressif für einen Thread Border Router (ESP32-S3 mit ESP32-H2). Die Firmware in [`firmware/`](firmware/README.md#deutsch) (Espressif esp-thread-br, Ethernet über den W5500 oder WLAN) ist gebaut, aber nicht auf Hardware getestet.
- Die Mindestlast des PoE-Moduls ist geschätzt, nicht gemessen.
- Risiken dieser Fassung, am ersten Aufbau zu messen: die Wirkung der Platine auf die Antennen, die minimalen Abstände an der Grenze des Herstellers und der Neustart beim Wechsel von PoE auf USB-C.
- Die Variante des ESP32-H2 mit Leiterplattenantenne passt laut Datenblatt auf denselben Footprint; das ist an dieser Platine nicht geprüft.
- Anforderungen an die Firmware (beschrieben in der [README der Firmware](firmware/README.md#deutsch), nicht getestet): (1) Mit Ethernet als Backbone ist das WLAN ausgeschaltet; (2) mit WLAN als Backbone ist eine externe Koexistenz zwischen WLAN und Thread-Funk nötig; (3) der Thread-Kanal wird abseits der benutzten WLAN-Kanäle gewählt; (4) die Sendeleistung wird ausdrücklich gesetzt; (5) die LEDs werden gedimmt, und die LEDs der RJ45-Buchse liegen nie dauerhaft auf Low; (6) Updates über WLAN (OTA) und ein neutrales Abbild ohne persönliche Daten; (7) der Neustart beim Wechsel von PoE auf USB-C wird in der README der Firmware erwähnt.
- Keiner dieser Punkte ist auf Hardware getestet.
- Gehäuse: neu für diese Fassung; das Gehäuse der V1.0.0 passt nicht. Das Gehäuse in [`enclosure/`](enclosure/README.md#deutsch) ist ein Entwurf und nicht durch einen Druck geprüft.
- Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.1.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.1.0_top.pdf).

</details>

<a name="änderungen-gegenüber-der-v10" id="änderungen-gegenüber-der-v10"></a><a name="änderungen-gegenüber-der-v100" id="änderungen-gegenüber-der-v100"></a>

<details>
<summary><b>Änderungen gegenüber der V1.0.0</b></summary>

- Die Platine ist kleiner: 60 × 64 mm statt 82,6 × 58,4 mm. Beide Kabel (RJ45 und USB-C) liegen an derselben Kante, die Antennen der beiden Funkmodule an gegenüberliegenden Kanten der Platine. <sub><sup>*1</sup></sub>
- Das H2-Modul wird als Variante mit Antennenanschluss bestückt (MINI-1U, MHF-III-Stecker, Pigtail MHF III auf RP-SMA). Die externe Antenne gehört an die rechte Gehäusewand.
- Der UART-Anschluss entfällt. Für den Notfall bleibt ein Flash-Weg: sechs Testpads im Raster 2,54 mm (3,3 V, Enable, Boot-Pin, Masse, TX, RX). Normalerweise wird die Platine über USB-C programmiert.
- Fällt PoE aus, während USB-C angeschlossen bleibt, ist die Platine darauf ausgelegt, mit USB-C weiterzulaufen. In der V1.0.0 blieb die Platine aus, wenn das USB-Netzteil mehr als etwa 5,1 V lieferte. Die Platine startet bei diesem Wechsel einmal neu. <sub><sup>*2</sup></sub>
- Beide LEDs lassen sich von der Firmware dimmen: die Status-LED und die LEDs der RJ45-Buchse. Die LEDs der Buchse dürfen in der Firmware nie dauerhaft auf Low liegen, weil sie sonst eine Sperrspannung erhalten. <sub><sup>*3</sup></sub>
- Stabilere Versorgung für den Funk: zusätzliche Kondensatoren am Ausgang der USB-Sicherung, am Eingang und Ausgang der PoE-Sicherung, am Batteriepin des H2-Moduls und ein kleiner Kondensator am Rückkopplungsteiler des 3,3-V-Wandlers, weil der Wandler ein WLAN-Modul speist, das stoßweise sendet. <sub><sup>*4</sup></sub>
- Abschlusswiderstände des Ethernet-Empfangspaars und ein Kondensator geändert: 49,9 Ohm statt 82 Ohm und 2,2 nF statt 1 nF. <sub><sup>*5</sup></sub>
- Masse-Vias entlang der Kanten und an beiden Antennenzonen (87 Vias, Abstand höchstens 3 mm).
- 3 Befestigungslöcher M3 statt 4; alle sind mit Masse verbunden. Die USB-C-Buchse hat hintere Schlitze von 1,40 mm statt 1,20 mm. <sub><sup>*6</sup></sub>
- Der Footprint des PoE-Wandlers ist korrigiert; der Titelblock auf der Platine lautet „THREAD BORDER“ und „ROUTER V1.1“ in Großbuchstaben, in zwei Zeilen unter dem H2-Modul.

<sub>*1 Eckenradius 2 mm. Der Abstand der beiden Modulantennen beträgt 48,3 mm. Um jede Antenne ist die Fläche auf allen Lagen frei von Kupfer, Bauteilen, Vias und Löchern, 15 mm über das Modul hinaus; die Module sitzen höchstens 1 mm vom Platinenrand. Die Fläche ist FR-4 ohne Kupfer; sie ist nicht ausgefräst. Die Antennenwirkung der Platine ist nicht gemessen.</sub><br>
<sub>*2 Der Transistor der PoE-Sicherung schaltet jetzt den Freigabeeingang der USB-Sicherung und nicht mehr den Überspannungseingang; der Pull-up-Widerstand R17 des Signals liegt an den PoE-5-V. Die USB-Sicherung läuft mit ihrer Anlauframpe wieder an, und die 5-V-Kondensatoren können diese Zeit nicht überbrücken. Gerechnet, nicht gemessen. USB auf PoE bleibt ohne Unterbrechung.</sub><br>
<sub>*3 Status-LED an GPIO48 mit 330 Ohm; die LEDs der Buchse an GPIO47.</sub><br>
<sub>*4 Kapazitätswerte: 2,2 µF am Ausgang der USB-Sicherung, je 100 nF am Eingang und am Ausgang der PoE-Sicherung, 100 nF am VBAT-Pin des H2-Moduls und 22 pF am oberen Rückkopplungswiderstand des Wandlers. Dazu zieht ein Widerstand von 1 Megaohm das Gate des Schalttransistors auf Masse, wenn PoE ausfällt.</sub><br>
<sub>*5 Die Werte folgen der Empfehlung der Referenzschaltung des Ethernet-Bausteins.</sub><br>
<sub>*6 Positionen (x/y in mm): 56,70/3,30, 34,45/60,70 und 56,70/30,20. Kein viertes Loch: Die freie Ecke liegt in der Antennenzone des S3-Moduls.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`Thread-Border-Router_V1.1.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`Thread-Border-Router_V1.1.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.1.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.1.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.1.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | Firmware-Quellen für den ESP32-S3 und den ESP32-H2 (esp-thread-br), fertige Abbilder (`factory` für die erste Installation über USB-C, `ota_with_rcp_image` für Updates), Ethernet- und WLAN-Fassung, Lizenzdateien |
| [`enclosure/`](enclosure/README.md#deutsch) | 3D-gedrucktes Gehäuse: STL-Dateien von Unterteil, Deckel und Tastenverlängerung, OpenSCAD-Quellen, Beschreibung |

</details>
