<img src="../../../images/banner/led-controller-mini.jpg" width="100%" alt="LED-Controller Mini V2.8.2">

# LED-Controller Mini V2.8.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.2 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.1](../V2.8.1/README.md). Date of the revision: 2026-12-24.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.2</td><td align="center">2026‑12‑24</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Mini_V2.8.2_3d.png" alt="3D view of the LED-Controller Mini V2.8.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_3d_top.png" width="100%" alt="Top side of the LED-Controller Mini V2.8.2, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Mini V2.8.2, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_top.png" width="100%" alt="Top side of the bare board LED-Controller Mini V2.8.2, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Mini V2.8.2, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Several copper areas that carry the supply only touch at their edges and do not overlap: between the main fuse F1 and the current measurement, at both LED outputs, and on an inner layer in the connection to the 5 V regulator U10. The areas probably merge during manufacturing, but this is not proven. Without these connections the LED outputs and the control electronics are not supplied from the 12–24 V input. In addition, the capacitor C73 at the output of this regulator is connected only at one corner of its solder pad. Two further capacitors of 22 µF each are at the same output, so the regulator probably also works without C73. Several solder mask bridges are narrower than the 0.20 mm that JLCPCB states for 2 oz copper; the smallest one is 0.126 mm (between C73 and R89). These points were found in the manufacturing data and have not been tested on a board. They are corrected in [V2.8.3](../V2.8.3/README.md).

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (5)</b></summary>

- **Main fuse F1:** a fuse of 7.5 A is used, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the transistor Q1 and the terminals above their limits (calculated for V2.8.4, which has the same current paths, not measured).
- **The output capacitor C73 of the 5 V regulator** is connected only at the corner of its pad, and the solder mask bridges at the electronic fuse are only 0.13 mm wide at the narrowest place. Corrected from V2.8.3.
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
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts taken over from V2.8.1 were checked without deviation. The semiconductors, the fuse and the resistor R87 added in this revision were checked against their datasheets.</sub><br>
<sub>*2 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. All messages have been evaluated. The note on manufacturing at the top of this page applies. The DFM page of JLCPCB has no setting for the copper weight, so its result does not cover 2 oz copper; the limits for 2 oz were checked only with my own calculation. JLCPCB states no value for the annular ring of vias in 2 oz copper; the smallest ring on this board is 0.10 mm. The reported gaps below 0.09 mm are between copper of the same net. The printed text and outlines partly reach into openings of the solder mask and may be incomplete there.</sub><br>
<sub>*3 Calculated for V2.8.1, not measured; the current paths of the outputs are the same: 6 A in total and 5 A per output in a closed enclosure with 45 °C air inside. The electronic fuse U22 replaces the diode D12; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors are the same, and the new parts are at most 2.7 mm high.</sub><br>
<sub>*5 Images of V2.8.1 with the file names of this revision (same content, same pins), checked for private data; not installed on a board.</sub>

</details>
<!-- /checks -->

## Currents

- Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 6 A total, 5 A per output (a higher value printed on the board does not apply). J11 pin 6 (5 V) supplies at most 0.3 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.
- Fuses: main fuse F1 7.5 A, output fuses F3 and F4 7.5 A each. Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A (printed on the board: "FUSE 5 A").
- The values are calculated with little reserve at two places (output fuses, ambient of the module). They are to be measured on the first build.

**USB-C port J3:** it is intended only for installing the firmware. The capacitance at the port is about 56 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (5)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the dimming of the status LEDs, the protection of the 5 V rail and the protection stage.
- Several places with a distance of 0.17 to 0.19 mm between traces and pads of different nets. The design rule check with the rules for 2 oz copper reports no error.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosures of V2.6.0 and V2.8.0 do not fit this revision: the terminal J1 is taller (inner height 25 mm instead of 22 mm, screwdriver shafts in the lid), the reset button SW3 is removed and the opening for SW2 moves. The enclosure of V2.8.1 fits this revision and is in [`enclosure/`](enclosure/README.md) as a copy; it is a design and not verified by a print.

</details>

<a name="changes-from-v281" id="changes-from-v281"></a>

<details>
<summary><b>Changes from V2.8.1</b></summary>

- An electronic fuse (U22, TPS259474L) between the regulator U10 and the 5 V rail replaces the diode D12. It separates the 5 V rail from the regulator when the voltage or the current is too high. <sub><sup>*1</sup></sub>
- A fuse of 2 A (F7) in the supply of the regulator U10 and a protection diode (D13, SMAJ6.0A) at its output. <sub><sup>*2</sup></sub>
- ESD protection diodes (D14 to D16, PESD5V0S1BL) at the pins 3 to 5 of the pin header J11 (I2C_SDA, I2C_SCL and IO15) as basic protection: there are no series resistors, so a part of a discharge still reaches the ESP32-S3.
- The damping resistor R87 of the 5 V rail is a pulse-resistant type with the same value and size (CRCW06031R00FKEAHP).
- Moved parts with the same function: C73 by 1.5 mm.
- The common supply contact of the protection component U4 at the USB data lines is no longer connected to the USB supply. <sub><sup>*3</sup></sub>
- The new revision number is printed on the board.

All other parts, the current paths of the LED outputs, the holes for parts and the outline are the same as in V2.8.1. The [changes of V2.8.1](../V2.8.1/README.md#changes-from-v280) apply. The board has 143 parts.

<sub>*1 Up to V2.8.1 a single fault (U10 with a short circuit between input and output, or an open resistor at its feedback pin) could raise the 5 V rail to the supply voltage of the board and destroy the parts connected to it. According to the calculation the electronic fuse switches off between 5.9 and 6.2 V and switches on again below 5.4 V; the regulator delivers at most 5.3 V. It also switches off at a short circuit and at a load above about 1.85 A (1.6 to 2.0 A) that lasts longer than 10 to 35 ms. The 5 V rail then stays off, even after the cause has been removed. To reset the electronic fuse, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes, because the capacitors on the board keep the fuse supplied for some time (calculated for 24 V with the typical consumption of the converter, not measured). If USB is connected as well, the ESP32-S3 keeps running from USB and the switched-off 5 V rail is not noticeable at first. With supply over USB only, the electronic fuse is not in the current path; the 5 V pin of J11 is then protected only by the USB port. Devices should be connected to J11 only while the board is switched off, because the charging current of a large capacitor can trip the electronic fuse. The 5 V rail is at 4.8 to 5.3 V, close to the value with the diode; for this the resistor R24 of the regulator is 52.3 kΩ instead of 56 kΩ. If the board is supplied with 12–24 V and over USB at the same time, the USB port can carry part of the load at a USB voltage above about 5.1 V; no current flows back into the USB port. This has not been tested.</sub><br>
<sub>*2 The fuse F7 is a soldered part (size 1206). If it has blown, the regulator U10 is usually defective as well; replacing the fuse alone is not sufficient.</sub><br>
<sub>*3 Up to V2.8.1 the pull-up resistor of the USB data line raises the supply contact of the USB port while the board is supplied with 12–24 V. A USB-C port that follows the standard then does not switch on its supply.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Mini_V2.8.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.2_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Mini_V2.8.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.2_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Mini_V2.8.2_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Mini V2.8.2

Die V2.8.2 ist eine Fassung des [LED-Controllers Mini](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.1](../V2.8.1/README.md#deutsch) auf. Datum der Fassung: 24.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.2</td><td align="center">24.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Mini_V2.8.2_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.8.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Mini V2.8.2, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Mini V2.8.2, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.8.2, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.8.2_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.8.2, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten und überlappen nicht: zwischen der Hauptsicherung F1 und der Strommessung, an beiden LED-Ausgängen und auf einer Innenlage in der Verbindung zum 5-V-Regler U10. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen werden die LED-Ausgänge und die Steuerelektronik nicht aus dem 12–24-V-Eingang versorgt. Außerdem ist der Kondensator C73 am Ausgang dieses Reglers nur über eine Ecke seines Lötpads angeschlossen. Am selben Ausgang liegen zwei weitere Kondensatoren mit je 22 µF, deshalb arbeitet der Regler voraussichtlich auch ohne C73. Mehrere Lötstopplack-Stege sind schmaler als die 0,20 mm, die JLCPCB für 2 oz Kupfer nennt; der kleinste ist 0,126 mm breit (zwischen C73 und R89). Diese Punkte sind in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Sie sind in der [V2.8.3](../V2.8.3/README.md#deutsch) behoben.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (5)</b></summary>

- **Hauptsicherung F1:** Es wird eine Sicherung mit 7,5 A eingesetzt, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Transistor Q1 und die Klemmen über ihre Grenzwerte (gerechnet für die V2.8.4, die dieselben Strompfade hat, nicht gemessen).
- **Der Ausgangskondensator C73 des 5-V-Reglers** ist nur an der Ecke seines Pads angeschlossen, und die Lötstopplack-Stege an der elektronischen Sicherung sind an der engsten Stelle nur 0,13 mm breit. Ab V2.8.3 korrigiert.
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
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen aus der V2.8.1 übernommenen Teile sind ohne Abweichung geprüft. Die in dieser Fassung neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Alle Meldungen sind ausgewertet. Es gilt der Hinweis zur Fertigung oben auf dieser Seite. Auf der DFM-Seite von JLCPCB lässt sich die Kupferstärke nicht einstellen, ihr Ergebnis gilt deshalb nicht für 2 oz; die Grenzwerte für 2 oz sind nur mit der eigenen Rechnung geprüft. Für den Restring von Vias bei 2 oz nennt JLCPCB keinen Wert; der kleinste Ring auf dieser Platine beträgt 0,10 mm. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Der Aufdruck reicht an einigen Stellen in Öffnungen des Lötstopplacks und kann dort unvollständig sein.</sub><br>
<sub>*3 Gerechnet für die V2.8.1, nicht gemessen; die Strompfade der Ausgänge sind gleich: 6 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft. Die elektronische Sicherung U22 ersetzt die Diode D12; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse sind gleich, und die neuen Bauteile sind höchstens 2,7 mm hoch.</sub><br>
<sub>*5 Images der V2.8.1 mit den Dateinamen dieser Fassung (gleicher Inhalt, gleiche Pins), auf private Angaben geprüft; auf keiner Platine installiert.</sub>

</details>
<!-- /checks -->

## Ströme

- Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 6 A gesamt, 5 A je Ausgang (ein höherer Aufdruck auf der Platine gilt nicht). J11 Pin 6 (5 V) liefert höchstens 0,3 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.
- Sicherungen: Hauptsicherung F1 7,5 A, Ausgangssicherungen F3 und F4 je 7,5 A. Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A (Aufdruck „FUSE 5 A“).
- Die Werte sind an zwei Stellen mit wenig Reserve gerechnet (Ausgangssicherungen, Umgebung des Moduls). Sie sind am ersten Aufbau zu messen.

**USB-C-Anschluss J3:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 56 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (5)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, das Dimmen der Status-LEDs, den Schutz der 5-V-Schiene und die Schutzstufe.
- Mehrere Stellen mit 0,17 bis 0,19 mm Abstand zwischen Bahnen und Pads verschiedener Netze. Die Entwurfsprüfung mit den Regeln für 2 oz Kupfer meldet keinen Fehler.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Die Gehäuse der V2.6.0 und der V2.8.0 passen nicht zu dieser Fassung: Die Klemme J1 ist höher (Innenhöhe 25 mm statt 22 mm, Schächte für den Schraubendreher im Deckel), der Reset-Taster SW3 entfällt, und die Öffnung für SW2 rückt. Das Gehäuse der V2.8.1 passt zu dieser Fassung und liegt in [`enclosure/`](enclosure/README.md#deutsch) als Kopie; es ist ein Entwurf und nicht durch einen Druck geprüft.

</details>

<a name="änderungen-gegenüber-der-v281" id="änderungen-gegenüber-der-v281"></a>

<details>
<summary><b>Änderungen gegenüber der V2.8.1</b></summary>

- Eine elektronische Sicherung (U22, TPS259474L) zwischen dem Regler U10 und der 5-V-Schiene ersetzt die Diode D12. Sie trennt die 5-V-Schiene bei zu hoher Spannung oder zu hohem Strom vom Regler. <sub><sup>*1</sup></sub>
- Eine Sicherung mit 2 A (F7) in der Versorgung des Reglers U10 und eine Schutzdiode (D13, SMAJ6.0A) an seinem Ausgang. <sub><sup>*2</sup></sub>
- ESD-Schutzdioden (D14 bis D16, PESD5V0S1BL) an den Pins 3 bis 5 der Stiftleiste J11 (I2C_SDA, I2C_SCL und IO15) als Grundschutz: Reihenwiderstände gibt es nicht, ein Teil einer Entladung erreicht deshalb weiterhin den ESP32-S3.
- Der Dämpfungswiderstand R87 der 5-V-Schiene ist eine pulsfeste Ausführung mit gleichem Wert und gleicher Baugröße (CRCW06031R00FKEAHP).
- Versetzte Bauteile mit gleicher Aufgabe: C73 um 1,5 mm.
- Der gemeinsame Versorgungsanschluss des Schutzbausteins U4 an den USB-Datenleitungen ist nicht mehr mit der USB-Versorgung verbunden. <sub><sup>*3</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Alle übrigen Bauteile, die Strompfade der LED-Ausgänge, die Löcher für Bauteile und der Umriss sind dieselben wie bei der V2.8.1. Es gelten die [Änderungen der V2.8.1](../V2.8.1/README.md#deutsch). Die Platine hat 143 Bauteile.

<sub>*1 Bis zur V2.8.1 konnte ein einzelner Fehler (U10 mit Kurzschluss zwischen Eingang und Ausgang oder ein unterbrochener Widerstand an seinem Rückführungseingang) die 5-V-Schiene auf die Versorgungsspannung der Platine anheben und die angeschlossenen Teile zerstören. Nach der Rechnung schaltet die elektronische Sicherung zwischen 5,9 und 6,2 V ab und unter 5,4 V wieder ein; der Regler liefert höchstens 5,3 V. Sie schaltet auch bei einem Kurzschluss ab und bei einer Last über etwa 1,85 A (1,6 bis 2,0 A), die länger als 10 bis 35 ms anliegt. Die 5-V-Schiene bleibt dann aus, auch wenn die Ursache beseitigt ist. Zum Zurücksetzen müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein, weil die Kondensatoren der Platine die elektronische Sicherung noch eine Zeit lang versorgen (gerechnet für 24 V mit der typischen Stromaufnahme des Wandlers, nicht gemessen). Ist zugleich USB angeschlossen, läuft der ESP32-S3 über USB weiter, und die abgeschaltete 5-V-Versorgung fällt zunächst nicht auf. Bei Versorgung nur über USB liegt die elektronische Sicherung nicht im Stromweg; der 5-V-Pin von J11 ist dann nur durch den USB-Anschluss geschützt. Geräte sollten nur bei ausgeschalteter Platine an J11 angeschlossen werden, weil der Ladestrom eines großen Kondensators die elektronische Sicherung auslösen kann. Die 5-V-Schiene liegt bei 4,8 bis 5,3 V, nahe am Wert mit der Diode; dafür hat der Widerstand R24 des Reglers 52,3 kΩ statt 56 kΩ. Ist die Platine zugleich mit 12–24 V und über USB versorgt, kann der USB-Anschluss ab etwa 5,1 V USB-Spannung einen Teil der Last übernehmen; in den USB-Anschluss fließt kein Strom zurück. Das ist nicht getestet.</sub><br>
<sub>*2 Die Sicherung F7 ist ein aufgelötetes Teil (Baugröße 1206). Hat sie ausgelöst, ist in der Regel auch der Regler U10 defekt; ein Tausch der Sicherung allein genügt nicht.</sub><br>
<sub>*3 Bis zur V2.8.1 hebt der Pull-up-Widerstand der USB-Datenleitung den Versorgungskontakt des USB-Anschlusses an, solange die Platine mit 12–24 V versorgt wird. Ein USB-C-Anschluss, der sich an die Norm hält, schaltet seine Versorgung dann nicht ein.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Mini_V2.8.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.8.2_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Mini_V2.8.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.8.2_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Mini_V2.8.2_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
