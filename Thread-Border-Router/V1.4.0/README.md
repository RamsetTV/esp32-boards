<img src="../../images/banner/thread-border-router.jpg" width="100%" alt="Thread Border Router V1.4.0">

# Thread Border Router V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.4.0 is a revision of the [Thread Border Router](../README.md). It is based on [V1.3.0](../V1.3.0/README.md) and has the same functions. Date of the revision: 2026-12-29.

> [!WARNING]
> **Status: alpha, in development.** This board is a design. The firmware in [`firmware/`](firmware/README.md) is built, but it has not run on this board or on any other hardware. The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.4.0</td><td align="center">2026‑12‑29</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../images/Thread-Border-Router_V1.4.0_3d.png" alt="3D view of the Thread Border Router V1.4.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_3d_top.png" width="100%" alt="Top side of the Thread Border Router V1.4.0, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_3d_bottom.png" width="100%" alt="Bottom side of the Thread Border Router V1.4.0, seen from below, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_top.png" width="100%" alt="Top side of the bare board Thread Border Router V1.4.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_bottom.png" width="100%" alt="Bottom side of the bare board Thread Border Router V1.4.0, seen from below, rendered from the Gerber files"></td>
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
| Design rules (DRC) <sub><sup>*4</sup></sub> | ⚠️ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ✅ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Done for V1.3.0. Circuit and parts are the same in this revision.</sub><br>
<sub>*2 Pending for this revision. The limits stated by JLCPCB were checked directly in the Gerber files of this revision, without findings; the DFM check on the page of JLCPCB has not been run. That check last ran with the Gerber files of V1.3.0. Since then the RJ45 socket J3 with the tracks, vias and copper areas around it and the printed revision number have changed.</sub><br>
<sub>*3 Calculated for V1.3.0; circuit and parts are the same, the calculation was not repeated for the new position of the RJ45 socket. Calculated for 45 °C air inside the enclosure. All parts stay at least 15 K below their limit when Ethernet is used and Wi-Fi is off. With Power over Ethernet and Wi-Fi at the same time, the PoE module reaches 70.7 °C and exceeds this limit of 70 °C; the Ethernet build of the firmware switches Wi-Fi off. The values are calculated, not measured.</sub><br>
<sub>*4 The design rule check in EasyEDA shows no errors. A later calculation from the layout data found one distance below the rule set for this board: on inner layer 2 the track LAN_LED is 1.05 mm away from the shield pin GND1 of the RJ45 socket J3; the rule asks for 1.6 mm. Not measured on a board.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| Main processor | ESP32-S3-WROOM-1-N8R2 (U5): border router software, Wi-Fi and Ethernet |
| Thread radio | ESP32-H2-MINI-1U-H4S (U9) as radio co-processor, connected to the ESP32-S3 through a UART; MHF III antenna connector on the module (pigtail MHF III to RP-SMA), external antenna |
| Network | Ethernet with the W5500 (U8) at the RJ45 socket J3 with Power over Ethernet (PoE module U2); Wi-Fi of the ESP32-S3 |
| Power supply | USB-C (J1, 5 V, at least 1 A) or PoE; each input with an electronic fuse TPS259470 (U1, U3), current limit 1.0 A; 3.3 V from the buck converter SY8089 (U4) |
| Controls | push button SW1 (BOOT), dimmable status LED LED1, six test pads for the emergency flash path |
| PCB | 60 × 64 mm, 4 copper layers, all parts on the top side; 3 mounting holes M3 |
| Number of parts | 114 parts (113 for machine assembly, RJ45 socket J3 through-hole) and 6 test pads |

## Details

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (11)</b></summary>

- Firmware: the board follows the hardware reference of Espressif for a Thread border router (ESP32-S3 with ESP32-H2). The firmware in [`firmware/`](firmware/README.md) (Espressif esp-thread-br, Ethernet through the W5500 or Wi-Fi) is built, but not tested on hardware.
- The minimum load of the PoE module is estimated, not measured.
- Risks of this revision, to be measured on the first build: the effect of the board on the antennas and the restart when changing from PoE to USB-C.
- The ESP32-H2 variant with a PCB antenna fits the same footprint according to the datasheet; this has not been checked on this board.
- Requirements for the firmware (described in the [README of the firmware](firmware/README.md), not tested): (1) with Ethernet as the backbone, Wi-Fi is switched off; (2) with Wi-Fi as the backbone, an external coexistence between Wi-Fi and the Thread radio is needed; (3) the Thread channel is chosen away from the Wi-Fi channels in use; (4) the transmit power is set explicitly; (5) the LEDs are dimmed, and the LEDs of the RJ45 socket never stay permanently low; (6) updates through Wi-Fi (OTA) and a neutral image without personal data; (7) the restart when changing from PoE to USB-C is mentioned in the README of the firmware.
- None of these points is tested on hardware.
- The overvoltage protection of the USB-C input switches off between 5.51 V and 5.87 V. USB allows up to 5.5 V at the connector. With a power supply at this upper limit the margin is only 0.01 V, so the board can switch off. With common power supplies (5.0 V to 5.2 V) the margin is large enough. The values are calculated.
- The two traces of each Ethernet pair have different lengths. Over the whole path, including the vias, the difference in V1.3.0 is 3.0 mm in the transmit pair and 1.7 mm in the receive pair, within a single section up to about 6 mm. The new position of the RJ45 socket changes these differences by less than 0.3 mm. V1.3.0 has 19 ps and 10 ps, less than 0.3 % of the duration of one bit (8 ns) at 100 Mbit/s. By calculation, less than 1 % of the signal voltage is converted into common mode at 100 MHz. The values are calculated, not measured. The lengths are to be matched in the next larger revision.
- Isolation of the network cable: the pins 7 and 8 of the RJ45 socket J3 are not shown in the schematic of the datasheet. They are not used on this board. The isolation between network cable and board assumes that these pins are not connected inside the socket. This has to be checked with a continuity tester on a socket. If they are connected to the cable side, a distance of about 1.4 mm to the copper of the board side is needed by calculation for 1500 V. The copper areas keep about 1.6 mm on all copper layers, the tracks and vias of the board side at least 1.46 mm. The neighbouring contacts 5 and 6 of the socket, which belong to the board side, are about 1.0 mm away; this distance is given by the socket. The distances are taken from the layout data, not measured on a board.
- Enclosure: the enclosures of V1.1.0 to V1.3.0 do not fit this revision, because the RJ45 socket J3 is 2.95 mm further out. The enclosure in [`enclosure/`](enclosure/README.md) is a design and is not verified by a print.
- Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.4.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.4.0_top.pdf).

</details>

<a name="changes-from-v13" id="changes-from-v13"></a>

## Changes from V1.3.0

- The RJ45 socket J3 is 2.95 mm further out. Its front is now flush with the outside of the enclosure, so that the latch of the network plug can be reached.
- The tracks, vias and copper areas around the socket are adapted. The isolation distances between the Power over Ethernet input and the ground of the board are not smaller than in V1.3.0.
- The enclosure is adapted. It closes around the RJ45 socket and the USB-C port with a gap of 0.2 mm; one half of each opening is in the base, the other half in the lid.
- The new revision number is printed on the board.

Circuit, parts, pin assignment, firmware and the outline of the board are the same as in V1.3.0; all other parts are at the same position. The [changes of V1.3.0](../V1.3.0/README.md#changes-from-v120) apply; the return to the previous firmware needs the bootloader that is installed since V1.2.0.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`Thread-Border-Router_V1.4.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.4.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`Thread-Border-Router_V1.4.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.4.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.4.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.4.0_top.pdf) |
| [`firmware/`](firmware/README.md) | Firmware sources for the ESP32-S3 and the ESP32-H2 (esp-thread-br), ready-made images (`factory` for the first installation through USB-C, `ota_with_rcp_image` for updates), Ethernet and Wi-Fi builds, licence files |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure: STL files of base, lid and button extension, OpenSCAD sources, description |

<a href="enclosure/README.md"><img src="enclosure/Thread-Border-Router_V1.4.0_enclosure_open.png" alt="3D view of the Thread Border Router V1.4.0 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Thread Border Router V1.4.0

Die V1.4.0 ist eine Fassung des [Thread Border Routers](../README.md#deutsch). Sie baut auf der [V1.3.0](../V1.3.0/README.md#deutsch) auf und hat dieselben Funktionen. Datum der Fassung: 29.12.2026.

> **⚠️ Warnung**
>
> **Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf. Die Firmware in [`firmware/`](firmware/README.md#deutsch) ist gebaut, lief aber weder auf dieser Platine noch auf anderer Hardware. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.4.0</td><td align="center">29.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../images/Thread-Border-Router_V1.4.0_3d.png" alt="3D-Ansicht des Thread Border Routers V1.4.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_3d_top.png" width="100%" alt="Oberseite des Thread Border Routers V1.4.0, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_3d_bottom.png" width="100%" alt="Unterseite des Thread Border Routers V1.4.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_top.png" width="100%" alt="Oberseite der unbestückten Platine Thread Border Router V1.4.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.4.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine Thread Border Router V1.4.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Entwurfsregeln (DRC) <sub><sup>*4</sup></sub> | ⚠️ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ✅ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Ausgeführt für die V1.3.0. Schaltung und Bauteile sind in dieser Fassung dieselben.</sub><br>
<sub>*2 Für diese Fassung noch ausstehend. Die von JLCPCB genannten Grenzwerte sind direkt an den Gerber-Dateien dieser Fassung geprüft, ohne Befund; die DFM-Prüfung auf der Seite von JLCPCB ist nicht gelaufen. Zuletzt lief sie mit den Gerber-Dateien der V1.3.0. Seither geändert sind die RJ45-Buchse J3 mit den Leiterbahnen, Vias und Kupferflächen in ihrer Umgebung und die gedruckte Fassungsnummer.</sub><br>
<sub>*3 Gerechnet für die V1.3.0; Schaltung und Bauteile sind dieselben, für die neue Lage der RJ45-Buchse wurde die Rechnung nicht wiederholt. Gerechnet mit 45 °C Luft im Gehäuse. Alle Bauteile bleiben mindestens 15 K unter ihrer Grenze, wenn Ethernet benutzt wird und das WLAN aus ist. Mit Power over Ethernet und WLAN zugleich erreicht das PoE-Modul 70,7 °C und überschreitet diese Grenze von 70 °C; die Ethernet-Fassung der Firmware schaltet das WLAN aus. Die Werte sind gerechnet, nicht gemessen.</sub><br>
<sub>*4 Die Entwurfsregelprüfung in EasyEDA zeigt keine Fehler. Eine spätere Rechnung mit den Layoutdaten fand einen Abstand unter der für diese Platine gesetzten Regel: Auf Innenlage 2 liegt die Leiterbahn LAN_LED 1,05 mm neben dem Schirmstift GND1 der RJ45-Buchse J3; die Regel verlangt 1,6 mm. Nicht an einer Platine gemessen.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Punkt | Wert |
|---|---|
| Hauptprozessor | ESP32-S3-WROOM-1-N8R2 (U5): Border-Router-Software, WLAN und Ethernet |
| Thread-Funk | ESP32-H2-MINI-1U-H4S (U9) als Funk-Coprozessor, über einen UART mit dem ESP32-S3 verbunden; MHF-III-Antennenanschluss am Modul (Pigtail MHF III auf RP-SMA), externe Antenne |
| Netzwerk | Ethernet mit dem W5500 (U8) an der RJ45-Buchse J3 mit Power over Ethernet (PoE-Modul U2); WLAN des ESP32-S3 |
| Versorgung | USB-C (J1, 5 V, mindestens 1 A) oder PoE; jeder Eingang mit einer elektronischen Sicherung TPS259470 (U1, U3), Strombegrenzung 1,0 A; 3,3 V aus dem Abwärtswandler SY8089 (U4) |
| Bedienung | Taster SW1 (BOOT), dimmbare Status-LED LED1, sechs Testpads für den Not-Flash-Weg |
| Platine | 60 × 64 mm, 4 Kupferlagen, alle Bauteile auf der Oberseite; 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 114 Bauteile (113 für die maschinelle Bestückung, RJ45-Buchse J3 bedrahtet) und 6 Testpads |

## Einzelheiten

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (11)</b></summary>

- Firmware: Die Platine folgt der Hardware-Referenz von Espressif für einen Thread Border Router (ESP32-S3 mit ESP32-H2). Die Firmware in [`firmware/`](firmware/README.md#deutsch) (Espressif esp-thread-br, Ethernet über den W5500 oder WLAN) ist gebaut, aber nicht auf Hardware getestet.
- Die Mindestlast des PoE-Moduls ist geschätzt, nicht gemessen.
- Risiken dieser Fassung, am ersten Aufbau zu messen: die Wirkung der Platine auf die Antennen und der Neustart beim Wechsel von PoE auf USB-C.
- Die Variante des ESP32-H2 mit Leiterplattenantenne passt laut Datenblatt auf denselben Footprint; das ist an dieser Platine nicht geprüft.
- Anforderungen an die Firmware (beschrieben in der [README der Firmware](firmware/README.md#deutsch), nicht getestet): (1) Mit Ethernet als Backbone ist das WLAN ausgeschaltet; (2) mit WLAN als Backbone ist eine externe Koexistenz zwischen WLAN und Thread-Funk nötig; (3) der Thread-Kanal wird abseits der benutzten WLAN-Kanäle gewählt; (4) die Sendeleistung wird ausdrücklich gesetzt; (5) die LEDs werden gedimmt, und die LEDs der RJ45-Buchse liegen nie dauerhaft auf Low; (6) Updates über WLAN (OTA) und ein neutrales Abbild ohne persönliche Daten; (7) der Neustart beim Wechsel von PoE auf USB-C wird in der README der Firmware erwähnt.
- Keiner dieser Punkte ist auf Hardware getestet.
- Der Überspannungsschutz des USB-C-Eingangs trennt zwischen 5,51 V und 5,87 V. USB erlaubt am Stecker bis 5,5 V. Mit einem Netzteil an dieser oberen Grenze beträgt der Abstand nur 0,01 V, und die Platine kann abschalten. Mit üblichen Netzteilen (5,0 V bis 5,2 V) ist der Abstand groß genug. Die Werte sind gerechnet.
- Die beiden Leiterbahnen jedes Ethernet-Paars sind verschieden lang. Über den ganzen Weg, mit den Vias, beträgt der Unterschied bei der V1.3.0 im Sendepaar 3,0 mm und im Empfangspaar 1,7 mm, in einem einzelnen Abschnitt bis etwa 6 mm. Die neue Lage der RJ45-Buchse ändert diese Unterschiede um weniger als 0,3 mm. Bei der V1.3.0 sind es 19 ps und 10 ps, weniger als 0,3 % der Dauer eines Bits (8 ns) bei 100 Mbit/s. Rechnerisch wird bei 100 MHz weniger als 1 % der Signalspannung in Gleichtakt umgewandelt. Die Werte sind gerechnet, nicht gemessen. Bei der nächsten größeren Überarbeitung werden die Längen angeglichen.
- Isolation des Netzwerkkabels: Die Stifte 7 und 8 der RJ45-Buchse J3 sind im Schaltbild des Datenblatts nicht gezeichnet. Auf dieser Platine sind sie nicht benutzt. Die Isolation zwischen Netzwerkkabel und Platine setzt voraus, dass diese Stifte in der Buchse nicht verbunden sind. Das ist mit einem Durchgangsprüfer an einer Buchse zu klären. Sind sie mit der Kabelseite verbunden, sind zum Kupfer der Platinenseite rechnerisch etwa 1,4 mm für 1500 V nötig. Die Kupferflächen halten auf allen Kupferlagen etwa 1,6 mm Abstand, die Leiterbahnen und Vias der Platinenseite mindestens 1,46 mm. Die benachbarten Kontakte 5 und 6 der Buchse, die zur Platinenseite gehören, sind etwa 1,0 mm entfernt; diesen Abstand gibt die Buchse vor. Die Abstände stammen aus den Layoutdaten, nicht aus einer Messung an einer Platine.
- Gehäuse: Die Gehäuse der V1.1.0 bis V1.3.0 passen nicht zu dieser Fassung, weil die RJ45-Buchse J3 2,95 mm weiter außen sitzt. Das Gehäuse in [`enclosure/`](enclosure/README.md#deutsch) ist ein Entwurf und nicht durch einen Druck geprüft.
- Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.4.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.4.0_top.pdf).

</details>

<a name="änderungen-gegenüber-der-v13" id="änderungen-gegenüber-der-v13"></a>

## Änderungen gegenüber der V1.3.0

- Die RJ45-Buchse J3 sitzt 2,95 mm weiter außen. Ihre Vorderseite schließt jetzt bündig mit der Außenseite des Gehäuses ab, damit die Rastnase des Netzwerksteckers erreichbar ist.
- Die Leiterbahnen, Vias und Kupferflächen um die Buchse sind angepasst. Die Isolationsabstände zwischen dem Eingang für Power over Ethernet und der Masse der Platine sind nicht kleiner als bei der V1.3.0.
- Das Gehäuse ist angepasst. Es umschließt die RJ45-Buchse und die USB-C-Buchse mit 0,2 mm Spalt; je eine Hälfte jeder Öffnung ist im Boden, die andere im Deckel.
- Die neue Fassungsnummer ist auf der Platine aufgedruckt.

Schaltung, Bauteile, Pin-Belegung, Firmware und der Umriss der Platine sind dieselben wie bei der V1.3.0; alle anderen Bauteile sitzen an derselben Stelle. Es gelten die [Änderungen der V1.3.0](../V1.3.0/README.md#deutsch); der Rückfall auf die vorherige Firmware braucht den Bootloader, der seit der V1.2.0 aufgespielt wird.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`Thread-Border-Router_V1.4.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.4.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`Thread-Border-Router_V1.4.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.4.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.4.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.4.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | Firmware-Quellen für den ESP32-S3 und den ESP32-H2 (esp-thread-br), fertige Abbilder (`factory` für die erste Installation über USB-C, `ota_with_rcp_image` für Updates), Ethernet- und WLAN-Fassung, Lizenzdateien |
| [`enclosure/`](enclosure/README.md#deutsch) | 3D-gedrucktes Gehäuse: STL-Dateien von Unterteil, Deckel und Tastenverlängerung, OpenSCAD-Quellen, Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/Thread-Border-Router_V1.4.0_enclosure_open.png" alt="3D-Ansicht: Thread Border Router V1.4.0 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
