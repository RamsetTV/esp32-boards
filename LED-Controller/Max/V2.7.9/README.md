<img src="../../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max V2.7.9">

# LED-Controller Max V2.7.9

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.9 is a revision of the [LED-Controller Max](../README.md). It is based on [V2.7.8](../V2.7.8/README.md). Date of the revision: 2027-01-01.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.9</td><td align="center">2027‑01‑01</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.9_3d.png" alt="3D view of the LED-Controller Max V2.7.9" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_3d_top.png" width="100%" alt="Top side of the LED-Controller Max V2.7.9, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max V2.7.9, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_top.png" width="100%" alt="Top side of the bare board LED-Controller Max V2.7.9, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max V2.7.9, seen from below, rendered from the Gerber files"></td>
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
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts taken over from V2.7.3 were checked without deviation. The semiconductors, the fuse and the resistor R87 added in V2.7.4 were checked against their datasheets.</sub><br>
<sub>*2 Checked on 2027-01-01 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The check page always calculates with 1 oz copper outside and 0.5 oz inside. This board has 2 oz on all layers; the values for it were checked in the Gerber files. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. Reported smaller distances are between copper of the same net. At two places the check page reports a distance although there is no copper at the measuring point; the limits are met there. For the copper ring of vias at 2 oz JLCPCB states no value; the smallest one here is 0.10 mm. To be selected for the order: 2 oz copper on all layers, see the [manufacturing page](manufacturing/README.md).</sub><br>
<sub>*3 Calculated for V2.7.1 and carried over; the influence of the changes is only estimated. The electronic fuse U24 replaces the diode D13; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked in the 3D model with all part bodies, not with a printed enclosure. The enclosures up to V2.7.7 do not fit, because the LAN socket J22 is 2.80 mm further out. Outline, mounting holes and parts are the same as in V2.7.8; the check of V2.7.8 applies.</sub><br>
<sub>*5 Images built on 2026-12-31, the same content for V2.7.3 to V2.7.9 (same pins), checked for private data; not installed on a board. The fan monitoring has been tested with a model on a computer.</sub>

</details>
<!-- /checks -->

## Currents

**Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuses of the board, so a power supply with overcurrent protection is to be used.

Current limits: each group of four outputs at most 4 A continuous with a fuse of 5 A, in total at most 8 A, pin 6 of J11 at most 0.3 A, DC socket J2 4 A continuous (its fuse F11 has 5 A). The values apply to 2 oz copper on all layers. They are calculated and have not been measured. Output fuses F3 to F10: 7.5 A each.

**Fan monitoring and current limit:** the firmware of this revision measures the current and limits it to 8 A in total and to 4 A per input group (outputs 1 to 4 and 5 to 8) by reducing the brightness of all outputs. These values apply with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan".

**USB-C port J20:** it is intended only for installing the firmware. The capacitance at the port is about 45 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

<details>
<summary><b>Currents: Notes</b></summary>

**Fan monitoring and current limit:** the firmware of this revision measures the current and limits it to 8 A in total and to 4 A per input group (outputs 1 to 4 and 5 to 8) by reducing the brightness of all outputs. These values apply with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware. It does not replace the fuses.

</details>

## Technical data

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the [changes of V2.7.2](../V2.7.2/README.md#changes-from-v271), the [changes of V2.7.3](../V2.7.3/README.md#changes-from-v272), the [changes of V2.7.4](../V2.7.4/README.md#changes-from-v273), the [changes of V2.7.5](../V2.7.5/README.md#changes-from-v274), the [changes of V2.7.6](../V2.7.6/README.md#changes-from-v275), the [changes of V2.7.7](../V2.7.7/README.md#changes-from-v276), the [changes of V2.7.8](../V2.7.8/README.md#changes-from-v277) and the changes listed above.

<details>
<summary><b>Technical data: Notes</b></summary>

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the [changes of V2.7.2](../V2.7.2/README.md#changes-from-v271), the [changes of V2.7.3](../V2.7.3/README.md#changes-from-v272), the [changes of V2.7.4](../V2.7.4/README.md#changes-from-v273), the [changes of V2.7.5](../V2.7.5/README.md#changes-from-v274), the [changes of V2.7.6](../V2.7.6/README.md#changes-from-v275), the [changes of V2.7.7](../V2.7.7/README.md#changes-from-v276), the [changes of V2.7.8](../V2.7.8/README.md#changes-from-v277) and the changes listed above. The pin assignment is the same as in V2.7.1. It is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8. For this reason the module must have quad PSRAM (N8R2); a module with octal PSRAM (for example N8R8) does not fit this board.

</details>

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (7)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the Ethernet connection, the protection of the 5 V rail, the protection stage and the entry into the download mode.
- Isolation of the network cable: the circuit diagram in the datasheet of the RJ45 socket J22 does not show the pins 7 and 8. The isolation assumes that these pins are not connected inside the socket. This has to be checked with a continuity tester on a socket. If they are connected to the cable side, only about 0.62 mm remain to other copper (pin 7 to a track on the top side, taken from the Gerber files) instead of the about 1.4 mm that are needed by calculation.
- The board size of 100 × 100 mm is the largest size in the lowest price class of JLCPCB.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter, the turn-on of the reverse-polarity protection, the crosstalk into the microphone and the temperatures of the board at the current limits. Without a cable at J20 the voltage at VBUS falls to 0 V within a few milliseconds.
- One fuse holder should be test-fitted before soldering.
- The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

## Changes from V2.7.8

- **Current values on the board:** the text "MAX 15.5 A / 19 A WITH FAN" on the top side is replaced by "MAX. 8A TOTAL" and "OUT 1-4: 4A - OUT 5-8: 4A".
- **Fuse values on the board:** the value of the blade fuse is printed at all eleven fuse holders: 5 A at F1, F1b and F11, 7.5 A at F3 to F10.
- The new revision number is printed on the board.
- The bill of materials in `manufacturing/Other/` lists the eleven blade fuses.

Copper, circuit, parts, outline, mounting holes, connectors, pin assignment and enclosure are the same as in V2.7.8. The content of the firmware images is unchanged. The files for machine assembly at JLCPCB (BOM and CPL) list the same parts.

<details>
<summary><b>Changes from V2.7.8: Notes</b></summary>

The [changes of V2.7.8](../V2.7.8/README.md#changes-from-v277), of [V2.7.7](../V2.7.7/README.md#changes-from-v276), of [V2.7.6](../V2.7.6/README.md#changes-from-v275), of [V2.7.5](../V2.7.5/README.md#changes-from-v274) and of [V2.7.4](../V2.7.4/README.md#changes-from-v273) apply, including the larger distance around the pins 9 and 10 of the RJ45 socket J22, the electronic fuse in the 5 V supply and its notes on operation. The board has 328 parts.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max_V2.7.9_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.9_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max_V2.7.9_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.9_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Max_V2.7.9_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings, patches and ready-made firmware images with fan monitoring and current limit (as in V2.7.3) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/LED-Controller-Max_V2.7.9_enclosure_assembled.png" alt="3D view of the LED-Controller Max V2.7.9 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max V2.7.9

Die V2.7.9 ist eine Fassung des [LED-Controllers Max](../README.md#deutsch). Sie baut auf der [V2.7.8](../V2.7.8/README.md#deutsch) auf. Datum der Fassung: 01.01.2027.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.9</td><td align="center">01.01.2027</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.9_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.9" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max V2.7.9, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max V2.7.9, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max V2.7.9, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.9_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max V2.7.9, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ✅ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen aus der V2.7.3 übernommenen Teile sind ohne Abweichung geprüft. Die mit der V2.7.4 neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Geprüft am 01.01.2027 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die Prüfseite rechnet immer mit 1 oz Kupfer außen und 0,5 oz innen. Diese Platine hat auf allen Lagen 2 oz; die Werte dafür sind an den Gerber-Dateien geprüft. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Gemeldete kleinere Abstände liegen zwischen Kupfer desselben Netzes. An zwei Stellen meldet die Prüfseite einen Abstand, obwohl am Messpunkt kein Kupfer liegt; die Grenzwerte sind dort eingehalten. Für den Kupferring von Vias nennt JLCPCB bei 2 oz keinen Wert; der kleinste beträgt hier 0,10 mm. Für die Bestellung zu wählen: 2 oz Kupfer auf allen Lagen, siehe [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Gerechnet für die V2.7.1 und übernommen; der Einfluss der Änderungen ist nur abgeschätzt. Die elektronische Sicherung U24 ersetzt die Diode D13; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Im 3D-Modell mit allen Bauteilkörpern geprüft, nicht an einem gedruckten Gehäuse. Die Gehäuse bis zur V2.7.7 passen nicht, weil die LAN-Buchse J22 2,80 mm weiter außen sitzt. Umriss, Befestigungslöcher und Bauteile sind dieselben wie bei der V2.7.8; deren Prüfung gilt.</sub><br>
<sub>*5 Images vom 31.12.2026, gleicher Inhalt für die V2.7.3 bis V2.7.9 (gleiche Pins), auf private Angaben geprüft; auf keiner Platine installiert. Die Lüfterüberwachung ist mit einem Modell am Computer getestet.</sub>

</details>
<!-- /checks -->

## Ströme

**Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor den Hauptsicherungen der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Stromgrenzen: jede Gruppe aus vier Ausgängen höchstens 4 A Dauerstrom mit einer Sicherung mit 5 A, insgesamt höchstens 8 A, Pin 6 von J11 höchstens 0,3 A, DC-Buchse J2 4 A dauerhaft (ihre Sicherung F11 hat 5 A). Die Werte gelten für 2 oz Kupfer auf allen Lagen. Sie sind gerechnet und nicht gemessen. Ausgangssicherungen F3 bis F10: je 7,5 A.

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Strom und begrenzt ihn auf 8 A insgesamt und auf 4 A je Eingangsgruppe (Ausgänge 1 bis 4 und 5 bis 8), indem sie alle Ausgänge dunkler stellt. Diese Werte gelten mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt.

**USB-C-Anschluss J20:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 45 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

<details>
<summary><b>Ströme: Anmerkungen</b></summary>

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Strom und begrenzt ihn auf 8 A insgesamt und auf 4 A je Eingangsgruppe (Ausgänge 1 bis 4 und 5 bis 8), indem sie alle Ausgänge dunkler stellt. Diese Werte gelten mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch). Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware. Sie ersetzt die Sicherungen nicht.

</details>

## Technische Daten

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den Änderungen der [V2.7.2](../V2.7.2/README.md#deutsch), der [V2.7.3](../V2.7.3/README.md#deutsch), der [V2.7.4](../V2.7.4/README.md#deutsch), der [V2.7.5](../V2.7.5/README.md#deutsch), der [V2.7.6](../V2.7.6/README.md#deutsch), der [V2.7.7](../V2.7.7/README.md#deutsch) und der [V2.7.8](../V2.7.8/README.md#deutsch) und den oben genannten Änderungen.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den Änderungen der [V2.7.2](../V2.7.2/README.md#deutsch), der [V2.7.3](../V2.7.3/README.md#deutsch), der [V2.7.4](../V2.7.4/README.md#deutsch), der [V2.7.5](../V2.7.5/README.md#deutsch), der [V2.7.6](../V2.7.6/README.md#deutsch), der [V2.7.7](../V2.7.7/README.md#deutsch) und der [V2.7.8](../V2.7.8/README.md#deutsch) und den oben genannten Änderungen. Die Pin-Belegung ist dieselbe wie in der V2.7.1. Sie ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8. Das Modul muss deshalb Quad-PSRAM haben (N8R2); ein Modul mit Octal-PSRAM (zum Beispiel N8R8) passt nicht zu dieser Platine.

</details>

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (7)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Ethernet-Verbindung, den Schutz der 5-V-Schiene, die Schutzstufe und den Wechsel in den Download-Modus.
- Isolation des Netzwerkkabels: Das Schaltbild im Datenblatt der RJ45-Buchse J22 zeigt die Stifte 7 und 8 nicht. Die Isolation setzt voraus, dass diese Stifte in der Buchse nicht verbunden sind. Das ist mit einem Durchgangsprüfer an einer Buchse zu klären. Sind sie mit der Kabelseite verbunden, bleiben zu anderem Kupfer nur etwa 0,62 mm (Stift 7 zu einer Leiterbahn auf der Oberseite, aus den Gerber-Dateien) statt der rechnerisch nötigen etwa 1,4 mm.
- Die Größe von 100 × 100 mm ist die größte Größe in der günstigsten Preisklasse von JLCPCB.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter, das Einschalten des Verpolschutzes, das Übersprechen ins Mikrofon und die Temperaturen der Platine an den Stromgrenzen. Ohne Kabel an J20 fällt die Spannung an VBUS innerhalb weniger Millisekunden auf 0 V.
- Ein Sicherungshalter sollte vor dem Löten probegesteckt werden.
- Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

## Änderungen gegenüber der V2.7.8

- **Stromwerte auf der Platine:** Der Text „MAX 15.5 A / 19 A WITH FAN“ auf der Oberseite ist durch „MAX. 8A TOTAL“ und „OUT 1-4: 4A - OUT 5-8: 4A“ ersetzt.
- **Sicherungswerte auf der Platine:** An allen elf Sicherungshaltern ist der Wert der Flachsicherung aufgedruckt: 5 A an F1, F1b und F11, 7,5 A an F3 bis F10.
- Die neue Fassungsnummer ist auf der Platine gedruckt.
- Die Stückliste in `manufacturing/Other/` führt die elf Flachsicherungen auf.

Kupfer, Schaltung, Bauteile, Umriss, Befestigungslöcher, Anschlüsse, Pin-Belegung und Gehäuse sind dieselben wie bei der V2.7.8. Der Inhalt der Firmware-Images ist unverändert. Die Dateien für die maschinelle Bestückung bei JLCPCB (BOM und CPL) enthalten dieselben Bauteile.

<details>
<summary><b>Änderungen gegenüber der V2.7.8: Anmerkungen</b></summary>

Es gelten die [Änderungen der V2.7.8](../V2.7.8/README.md#deutsch), der [V2.7.7](../V2.7.7/README.md#deutsch), der [V2.7.6](../V2.7.6/README.md#deutsch), der [V2.7.5](../V2.7.5/README.md#deutsch) und der [V2.7.4](../V2.7.4/README.md#deutsch) einschließlich des größeren Abstands um die Stifte 9 und 10 der RJ45-Buchse J22, der elektronischen Sicherung in der 5-V-Versorgung und der Hinweise zu ihrem Betrieb. Die Platine hat 328 Bauteile.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max_V2.7.9_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.9_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max_V2.7.9_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.9_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Max_V2.7.9_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen, Patches und fertige Firmware-Images mit Lüfterüberwachung und Strombegrenzung (wie V2.7.3) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/LED-Controller-Max_V2.7.9_enclosure_assembled.png" alt="3D-Ansicht: LED-Controller Max V2.7.9 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
