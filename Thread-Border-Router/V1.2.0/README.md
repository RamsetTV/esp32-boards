<img src="../../images/banner/thread-border-router.jpg" width="100%" alt="Thread Border Router V1.2.0">

<a name="thread-border-router-v12" id="thread-border-router-v12"></a>

# Thread Border Router V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.2.0 is a revision of the [Thread Border Router](../README.md). It is based on [V1.1.0](../V1.1.0/README.md) and has the same functions. Date of the revision: 2026-12-26.

> [!WARNING]
> **Status: alpha, in development.** This board is a design. The firmware in [`firmware/`](firmware/README.md) is built, but it has not run on this board or on any other hardware. The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">2026‑12‑26</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../images/Thread-Border-Router_V1.2.0_3d.png" alt="3D view of the Thread Border Router V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_3d_top.png" width="100%" alt="Top side of the Thread Border Router V1.2.0, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_3d_bottom.png" width="100%" alt="Bottom side of the Thread Border Router V1.2.0, seen from below, 3D view"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_top.png" width="100%" alt="Top side of the bare board Thread Border Router V1.2.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_bottom.png" width="100%" alt="Bottom side of the bare board Thread Border Router V1.2.0, seen from below, rendered from the Gerber files"></td>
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
| Datasheet check | ✅ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*1</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. All messages have been evaluated; none of them requires a change to the board. The reported gaps below 0.09 mm are between copper of the same net.</sub><br>
<sub>*2 Calculated for 45 °C air inside the enclosure. All parts stay at least 15 K below their limit when Ethernet is used and Wi-Fi is off. With Power over Ethernet and Wi-Fi at the same time, the PoE module reaches 70.7 °C and exceeds this limit of 70 °C; the Ethernet build of the firmware switches Wi-Fi off. The values are calculated, not measured.</sub>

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
- The two traces of each Ethernet pair have different lengths. Over the whole path, including the vias, the difference is 3.0 mm in the transmit pair and 1.7 mm in the receive pair, within a single section up to about 6 mm. This is 19 ps and 10 ps, less than 0.3 % of the duration of one bit (8 ns) at 100 Mbit/s. By calculation, less than 1 % of the signal voltage is converted into common mode at 100 MHz. The values are calculated, not measured. The lengths are to be matched in the next larger revision.
- Isolation of the network cable: the pins 7 and 8 of the RJ45 socket J3 are not shown in the schematic of the datasheet. They are not used on this board. The isolation between network cable and board assumes that these pins are not connected inside the socket. This has to be checked with a continuity tester on a socket. If they are connected to the cable side, only about 0.45 mm remain to other copper (pin 7 to the copper areas on the top side and on inner layer 2) instead of the about 1.4 mm that are needed by calculation for 1500 V. In [V1.3.0](../V1.3.0/README.md) the copper areas keep about 1.6 mm. The distance is taken from the Gerber files, not measured on a board.
- Enclosure: the enclosure of V1.1.0 fits this revision without changes. The enclosure in [`enclosure/`](enclosure/README.md) is a design and is not verified by a print.
- Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.2.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.2.0_top.pdf).

</details>

<a name="changes-from-v11" id="changes-from-v11"></a><a name="changes-from-v110" id="changes-from-v110"></a>

<details>
<summary><b>Changes from V1.1.0</b></summary>

- Two solder pads in the Ethernet part are now connected with a full trace: the termination resistor R37 of the receive pair and supply pin 4 of the Ethernet controller U8. In V1.1.0 both pads touched their trace only at the edge.
- The shield of the RJ45 socket has a larger distance to all other copper: at least 1.6 mm on the outer layers and 1.0 mm on the inner layers instead of about 0.17 mm at the narrowest place. It is connected to ground only through a resistor and a capacitor.
- The current limit of the USB-C and PoE inputs is reduced from 2.0 A to 1.0 A. <sub><sup>*1</sup></sub>
- Ceramic capacitors with a higher temperature rating (X7R instead of X5R). The input capacitance at the USB input is 10 µF instead of 22 µF and lies within the USB limit.
- The 3.3 V plane has more vias, so the radio modules and the Ethernet controller are supplied over the plane.
- The vias keep a distance of at least 0.10 mm to the solder pads of the parts. The thermal pads of the two modules are the exception.
- The solder mask webs at the two electronic fuses are wider, and the locating holes of the USB-C socket are moved by 0.06 mm to the position in the drawing of the manufacturer.
- The back carries the RamsetTV logo and the octopus.
- Firmware: a watchdog restarts the board after a hang, a service mode keeps the network update available if the board restarts again and again, and the board returns to the previous firmware if a new one does not run stable. <sub><sup>*2</sup></sub>

<sub>*1 The limit is set by the resistor of the electronic fuse and lies between 0.85 A and 1.15 A. The board draws about 0.26 A on average and up to about 0.74 A in short peaks. The values are calculated.</sub><br>
<sub>*2 See the [README of the firmware](firmware/README.md). The return to the previous firmware needs the bootloader of V1.2.0, which is only installed over USB-C. Not tested on hardware.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`Thread-Border-Router_V1.2.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.2.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`Thread-Border-Router_V1.2.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.2.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_Thread-Border-Router_V1.2.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.2.0_top.pdf) |
| [`firmware/`](firmware/README.md) | Firmware sources for the ESP32-S3 and the ESP32-H2 (esp-thread-br), ready-made images (`factory` for the first installation through USB-C, `ota_with_rcp_image` for updates), Ethernet and Wi-Fi builds, licence files |
| [`enclosure/`](enclosure/README.md) | 3D-printed enclosure: STL files of base, lid and button extension, OpenSCAD sources, description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="thread-border-router-v12-1" id="thread-border-router-v12-1"></a>

# Thread Border Router V1.2.0

Die V1.2.0 ist eine Fassung des [Thread Border Routers](../README.md#deutsch). Sie baut auf der [V1.1.0](../V1.1.0/README.md#deutsch) auf und hat dieselben Funktionen. Datum der Fassung: 26.12.2026.

> **⚠️ Warnung**
>
> **Status: Alpha, in Entwicklung.** Diese Platine ist ein Entwurf. Die Firmware in [`firmware/`](firmware/README.md#deutsch) ist gebaut, lief aber weder auf dieser Platine noch auf anderer Hardware. Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.2.0</td><td align="center">26.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../images/Thread-Border-Router_V1.2.0_3d.png" alt="3D-Ansicht des Thread Border Routers V1.2.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_3d_top.png" width="100%" alt="Oberseite des Thread Border Routers V1.2.0, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_3d_bottom.png" width="100%" alt="Unterseite des Thread Border Routers V1.2.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_top.png" width="100%" alt="Oberseite der unbestückten Platine Thread Border Router V1.2.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../images/Thread-Border-Router_V1.2.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine Thread Border Router V1.2.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Datenblattkontrolle | ✅ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*1</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Alle Meldungen sind ausgewertet; keine davon erfordert eine Änderung an der Platine. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes.</sub><br>
<sub>*2 Gerechnet mit 45 °C Luft im Gehäuse. Alle Bauteile bleiben mindestens 15 K unter ihrer Grenze, wenn Ethernet benutzt wird und das WLAN aus ist. Mit Power over Ethernet und WLAN zugleich erreicht das PoE-Modul 70,7 °C und überschreitet diese Grenze von 70 °C; die Ethernet-Fassung der Firmware schaltet das WLAN aus. Die Werte sind gerechnet, nicht gemessen.</sub>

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
- Die beiden Leiterbahnen jedes Ethernet-Paars sind verschieden lang. Über den ganzen Weg, mit den Vias, beträgt der Unterschied im Sendepaar 3,0 mm und im Empfangspaar 1,7 mm, in einem einzelnen Abschnitt bis etwa 6 mm. Das sind 19 ps und 10 ps, weniger als 0,3 % der Dauer eines Bits (8 ns) bei 100 Mbit/s. Rechnerisch wird bei 100 MHz weniger als 1 % der Signalspannung in Gleichtakt umgewandelt. Die Werte sind gerechnet, nicht gemessen. Bei der nächsten größeren Überarbeitung werden die Längen angeglichen.
- Isolation des Netzwerkkabels: Die Stifte 7 und 8 der RJ45-Buchse J3 sind im Schaltbild des Datenblatts nicht gezeichnet. Auf dieser Platine sind sie nicht benutzt. Die Isolation zwischen Netzwerkkabel und Platine setzt voraus, dass diese Stifte in der Buchse nicht verbunden sind. Das ist mit einem Durchgangsprüfer an einer Buchse zu klären. Sind sie mit der Kabelseite verbunden, bleiben zu anderem Kupfer nur etwa 0,45 mm (Stift 7 zu den Kupferflächen auf der Oberseite und auf Innenlage 2) statt der für 1500 V rechnerisch nötigen etwa 1,4 mm. In der [V1.3.0](../V1.3.0/README.md#deutsch) halten die Kupferflächen etwa 1,6 mm Abstand. Der Abstand stammt aus den Gerber-Dateien, nicht aus einer Messung an einer Platine.
- Gehäuse: Das Gehäuse der V1.1.0 passt unverändert zu dieser Fassung. Das Gehäuse in [`enclosure/`](enclosure/README.md#deutsch) ist ein Entwurf und nicht durch einen Druck geprüft.
- Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.2.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.2.0_top.pdf).

</details>

<a name="änderungen-gegenüber-der-v11" id="änderungen-gegenüber-der-v11"></a><a name="änderungen-gegenüber-der-v110" id="änderungen-gegenüber-der-v110"></a>

<details>
<summary><b>Änderungen gegenüber der V1.1.0</b></summary>

- Zwei Lötpads im Ethernet-Teil sind jetzt mit einer vollen Bahn angeschlossen: der Abschlusswiderstand R37 des Empfangspaars und der Versorgungsstift 4 des Ethernet-Bausteins U8. In der V1.1.0 berührten beide Pads ihre Bahn nur am Rand.
- Der Schirm der RJ45-Buchse hat mehr Abstand zu allem übrigen Kupfer: mindestens 1,6 mm auf den Außenlagen und 1,0 mm auf den Innenlagen statt etwa 0,17 mm an der engsten Stelle. Mit Masse ist er nur über einen Widerstand und einen Kondensator verbunden.
- Die Strombegrenzung der Eingänge USB-C und PoE ist von 2,0 A auf 1,0 A gesenkt. <sub><sup>*1</sup></sub>
- Keramikkondensatoren mit höherer Temperaturgrenze (X7R statt X5R). Die Kapazität am USB-Eingang beträgt 10 µF statt 22 µF und liegt innerhalb der USB-Vorgabe.
- Die 3,3-V-Fläche hat mehr Vias; die Funkmodule und der Ethernet-Baustein werden dadurch über die Fläche versorgt.
- Die Vias halten mindestens 0,10 mm Abstand zu den Lötpads der Bauteile. Ausgenommen sind die Wärmepads der beiden Module.
- Die Lötstoppstege an den beiden elektronischen Sicherungen sind breiter, und die Führungslöcher der USB-C-Buchse sind um 0,06 mm auf die Lage der Herstellerzeichnung verschoben.
- Die Rückseite trägt das RamsetTV-Logo und den Oktopus.
- Firmware: Ein Watchdog startet die Platine nach einem Hänger neu, ein Dienstbetrieb hält die Aktualisierung über das Netz verfügbar, wenn die Platine immer wieder neu startet, und die Platine kehrt zur vorherigen Firmware zurück, wenn eine neue nicht stabil läuft. <sub><sup>*2</sup></sub>

<sub>*1 Die Grenze wird über den Widerstand der elektronischen Sicherung eingestellt und liegt zwischen 0,85 A und 1,15 A. Die Platine zieht im Mittel etwa 0,26 A und in kurzen Spitzen bis etwa 0,74 A. Die Werte sind gerechnet.</sub><br>
<sub>*2 Siehe die [README der Firmware](firmware/README.md#deutsch). Die Rückkehr zur vorherigen Firmware braucht den Bootloader der V1.2.0, der nur über USB-C aufgespielt wird. Nicht auf Hardware getestet.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`Thread-Border-Router_V1.2.0_schematic_sheets_A4.pdf`](schematic/Thread-Border-Router_V1.2.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`Thread-Border-Router_V1.2.0_schematic_overview_A3.pdf`](schematic/Thread-Border-Router_V1.2.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_Thread-Border-Router_V1.2.0_top.pdf`](manufacturing/Assembly_Thread-Border-Router_V1.2.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | Firmware-Quellen für den ESP32-S3 und den ESP32-H2 (esp-thread-br), fertige Abbilder (`factory` für die erste Installation über USB-C, `ota_with_rcp_image` für Updates), Ethernet- und WLAN-Fassung, Lizenzdateien |
| [`enclosure/`](enclosure/README.md#deutsch) | 3D-gedrucktes Gehäuse: STL-Dateien von Unterteil, Deckel und Tastenverlängerung, OpenSCAD-Quellen, Beschreibung |

</details>
