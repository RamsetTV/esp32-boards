<img src="../../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max V2.7.4">

# LED-Controller Max V2.7.4

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.4 is a revision of the [LED-Controller Max](../README.md). It is based on [V2.7.3](../V2.7.3/README.md). Date of the revision: 2026-12-24.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26):** several solder mask bridges at the parts added or moved in this revision are narrower than the 0.20 mm that JLCPCB states for 2 oz copper. The smallest one is 0.132 mm (between R137 and R138). The manufacturer may omit these bridges or send a question about them. The copper of the pads concerned is at least 0.23 mm apart, and the circuit is not affected. [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.4</td><td align="center">2026‑12‑24</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.4_3d.png" alt="3D view of the LED-Controller Max V2.7.4" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_3d_top.png" width="100%" alt="Top side of the LED-Controller Max V2.7.4, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max V2.7.4, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_top.png" width="100%" alt="Top side of the bare board LED-Controller Max V2.7.4, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max V2.7.4, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26):** several solder mask bridges at the parts added or moved in this revision are narrower than the 0.20 mm that JLCPCB states for 2 oz copper. The smallest one is 0.132 mm (between R137 and R138). The manufacturer may omit these bridges or send a question about them. The copper of the pads concerned is at least 0.23 mm apart, and the circuit is not affected. This is corrected in [V2.7.5](../V2.7.5/README.md).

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
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts taken over from V2.7.3 were checked without deviation. The semiconductors, the fuse and the resistor R87 added in this revision were checked against their datasheets.</sub><br>
<sub>*2 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. All messages have been evaluated. The note on manufacturing at the top of this page applies. The DFM page of JLCPCB has no setting for the copper weight, so its result does not cover 2 oz copper; the limits for 2 oz were checked only with my own calculation. JLCPCB states no value for the annular ring of vias in 2 oz copper; the smallest ring on this board is 0.10 mm. The reported gaps below 0.09 mm are between copper of the same net. The printed text and outlines partly reach into openings of the solder mask and may be incomplete there.</sub><br>
<sub>*3 Calculated for V2.7.1 and carried over; the influence of the changes is only estimated. The electronic fuse U24 replaces the diode D13; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked with the data of V2.7.2; outline, mounting holes and connectors are the same, and the new parts are at most 2.7 mm high.</sub><br>
<sub>*5 Images built on 2026-12-31, the same content for V2.7.3 to V2.7.8 (same pins), checked for private data; not installed on a board. The fan monitoring has been tested with a model on a computer.</sub>

</details>
<!-- /checks -->

## Currents

Current limits as in [V2.7.1](../V2.7.1/README.md#currents): each group of four outputs at most 4 A continuous with a fuse of 5 A (F1, F1b; not 15 A), in total at most 8 A, with and without a fan (a higher value printed on the board does not apply), pin 6 of J11 at most 0.3 A, DC socket J2 4 A continuous (its fuse F11 has 5 A). The values apply to 2 oz copper on all layers. They are calculated and have not been measured. With a group fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistors Q1 and Q1b and the output terminals above their limits (calculated, not measured).

**Fan monitoring and current limit:** the firmware of this revision measures the current and limits it to 8 A in total and to 4 A per input group (outputs 1 to 4 and 5 to 8) by reducing the brightness of all outputs. These values apply with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan".

**USB-C port J20:** it is intended only for installing the firmware. The capacitance at the port is about 45 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

<details>
<summary><b>Currents: Notes</b></summary>

**Fan monitoring and current limit:** the firmware of this revision measures the current and limits it to 8 A in total and to 4 A per input group (outputs 1 to 4 and 5 to 8) by reducing the brightness of all outputs. These values apply with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware. It does not replace the fuses.

</details>

## Technical data

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the [changes of V2.7.2](../V2.7.2/README.md#changes-from-v271), the [changes of V2.7.3](../V2.7.3/README.md#changes-from-v272) and the changes listed above. The pin assignment is the same as in V2.7.1.

<details>
<summary><b>Technical data: Notes</b></summary>

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the [changes of V2.7.2](../V2.7.2/README.md#changes-from-v271), the [changes of V2.7.3](../V2.7.3/README.md#changes-from-v272) and the changes listed above. The pin assignment is the same as in V2.7.1. It is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8. For this reason the module must have quad PSRAM (N8R2); a module with octal PSRAM (for example N8R8) does not fit this board.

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
- Isolation of the network cable: the pins 9 and 10 of the RJ45 socket J22 are connected to the cable side inside the socket. On the board they are not used, but other copper is only about 0.64 mm away on all layers. By calculation, the isolation of 1500 V between network cable and board that the socket is specified for needs about 1.4 mm. The board therefore does not reach this value. The distance is taken from the Gerber files, not measured on a board. This is corrected in [V2.7.6](../V2.7.6/README.md).
- The board size of 100 × 100 mm is the largest size in the lowest price class of JLCPCB.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter, the turn-on of the reverse-polarity protection, the crosstalk into the microphone and the temperatures of the board at the current limits. Without a cable at J20 the voltage at VBUS falls to 0 V within a few milliseconds.
- One fuse holder should be test-fitted before soldering.
- The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

<a name="changes-from-v273" id="changes-from-v273"></a>

<details>
<summary><b>Changes from V2.7.3</b></summary>

- An electronic fuse (U24, TPS259474L) between the regulator U10 and the 5 V rail replaces the diode D13. It separates the 5 V rail from the regulator when the voltage or the current is too high. <sub><sup>*1</sup></sub>
- A fuse of 2 A (F20) in the supply of the regulator U10 and a protection diode (D43, SMF4L6.0A) at its output. <sub><sup>*2</sup></sub>
- ESD protection diodes (D44 to D46, PESD5V0S1BL) at the pins 3 to 5 of the pin header J11 (I2C_SDA, I2C_SCL and IO15) as basic protection: there are no series resistors, so a part of a discharge still reaches the ESP32-S3.
- The damping resistor R87 of the 5 V rail is a pulse-resistant type with the same value and size (CRCW06031R00FKEAHP).
- Moved parts with the same function: C61 by 1.8 mm, C74 by 3.9 mm and R87 by 7.6 mm.
- The common supply contact of the protection component U19 at the USB data lines is connected to 3.3 V instead of the USB supply. <sub><sup>*3</sup></sub>
- The new revision number is printed on the board.

All other parts, the current paths of the LED outputs, the holes for parts and the outline are the same as in V2.7.3. The [changes of V2.7.3](../V2.7.3/README.md#changes-from-v272) apply. The board has 328 parts.

<sub>*1 Up to V2.7.3 a single fault (U10 with a short circuit between input and output, or an open resistor at its feedback pin) could raise the 5 V rail to the supply voltage of the board and destroy the parts connected to it. According to the calculation the electronic fuse switches off between 5.9 and 6.2 V and switches on again below 5.4 V; the regulator delivers at most 5.3 V. It also switches off at a short circuit and at a load above about 1.85 A (1.6 to 2.0 A) that lasts longer than 10 to 35 ms. The 5 V rail then stays off, even after the cause has been removed. To reset the electronic fuse, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes, because the capacitors on the board keep the fuse supplied for some time (calculated for 24 V with the typical consumption of the converter, not measured). If USB is connected as well, the ESP32-S3 keeps running from USB and the switched-off 5 V rail is not noticeable at first. With supply over USB only, the electronic fuse is not in the current path; the 5 V pin of J11 is then protected only by the USB port. Devices should be connected to J11 only while the board is switched off, because the charging current of a large capacitor can trip the electronic fuse. The 5 V rail is at 4.8 to 5.3 V, close to the value with the diode; for this the resistor R24 of the regulator is 52.3 kΩ instead of 56 kΩ. If the board is supplied with 12–24 V and over USB at the same time, the USB port can carry part of the load at a USB voltage above about 5.1 V; no current flows back into the USB port. This has not been tested.</sub><br>
<sub>*2 The fuse F20 is a soldered part (size 1206). If it has blown, the regulator U10 is usually defective as well; replacing the fuse alone is not sufficient.</sub><br>
<sub>*3 Up to V2.7.3 the pull-up resistor of the USB data line raises the supply contact of the USB port while the board is supplied with 12–24 V. A USB-C port that follows the standard then does not switch on its supply.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max_V2.7.4_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.4_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max_V2.7.4_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.4_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Max_V2.7.4_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings, patches and ready-made firmware images with fan monitoring and current limit (as in V2.7.3) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max V2.7.4

Die V2.7.4 ist eine Fassung des [LED-Controllers Max](../README.md#deutsch). Sie baut auf der [V2.7.3](../V2.7.3/README.md#deutsch) auf. Datum der Fassung: 24.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026):** Mehrere Lötstopplack-Stege an den in dieser Fassung ergänzten oder versetzten Teilen sind schmaler als die 0,20 mm, die JLCPCB für 2 oz Kupfer nennt. Der kleinste ist 0,132 mm breit (zwischen R137 und R138). Der Hersteller kann diese Stege weglassen oder dazu nachfragen. Das Kupfer der betroffenen Pads liegt mindestens 0,23 mm auseinander, und die Schaltung ist nicht betroffen. [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.4</td><td align="center">24.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.4_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.4" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max V2.7.4, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max V2.7.4, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max V2.7.4, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.4_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max V2.7.4, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026):** Mehrere Lötstopplack-Stege an den in dieser Fassung ergänzten oder versetzten Teilen sind schmaler als die 0,20 mm, die JLCPCB für 2 oz Kupfer nennt. Der kleinste ist 0,132 mm breit (zwischen R137 und R138). Der Hersteller kann diese Stege weglassen oder dazu nachfragen. Das Kupfer der betroffenen Pads liegt mindestens 0,23 mm auseinander, und die Schaltung ist nicht betroffen. Das ist in der [V2.7.5](../V2.7.5/README.md#deutsch) behoben.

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
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen aus der V2.7.3 übernommenen Teile sind ohne Abweichung geprüft. Die in dieser Fassung neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Alle Meldungen sind ausgewertet. Es gilt der Hinweis zur Fertigung oben auf dieser Seite. Auf der DFM-Seite von JLCPCB lässt sich die Kupferstärke nicht einstellen, ihr Ergebnis gilt deshalb nicht für 2 oz; die Grenzwerte für 2 oz sind nur mit der eigenen Rechnung geprüft. Für den Restring von Vias bei 2 oz nennt JLCPCB keinen Wert; der kleinste Ring auf dieser Platine beträgt 0,10 mm. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Der Aufdruck reicht an einigen Stellen in Öffnungen des Lötstopplacks und kann dort unvollständig sein.</sub><br>
<sub>*3 Gerechnet für die V2.7.1 und übernommen; der Einfluss der Änderungen ist nur abgeschätzt. Die elektronische Sicherung U24 ersetzt die Diode D13; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.7.2; Umriss, Befestigungslöcher und Anschlüsse sind gleich, und die neuen Bauteile sind höchstens 2,7 mm hoch.</sub><br>
<sub>*5 Images vom 31.12.2026, gleicher Inhalt für die V2.7.3 bis V2.7.8 (gleiche Pins), auf private Angaben geprüft; auf keiner Platine installiert. Die Lüfterüberwachung ist mit einem Modell am Computer getestet.</sub>

</details>
<!-- /checks -->

## Ströme

Stromgrenzen wie bei der [V2.7.1](../V2.7.1/README.md#deutsch): jede Gruppe aus vier Ausgängen höchstens 4 A Dauerstrom mit einer Sicherung mit 5 A (F1, F1b; nicht 15 A), insgesamt höchstens 8 A, mit und ohne Lüfter (ein höherer Aufdruck auf der Platine gilt nicht), Pin 6 von J11 höchstens 0,3 A, DC-Buchse J2 4 A dauerhaft (ihre Sicherung F11 hat 5 A). Die Werte gelten für 2 oz Kupfer auf allen Lagen. Sie sind gerechnet und nicht gemessen. Mit Gruppensicherungen von 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, die Transistoren Q1 und Q1b und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen).

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Strom und begrenzt ihn auf 8 A insgesamt und auf 4 A je Eingangsgruppe (Ausgänge 1 bis 4 und 5 bis 8), indem sie alle Ausgänge dunkler stellt. Diese Werte gelten mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt.

**USB-C-Anschluss J20:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 45 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

<details>
<summary><b>Ströme: Anmerkungen</b></summary>

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Strom und begrenzt ihn auf 8 A insgesamt und auf 4 A je Eingangsgruppe (Ausgänge 1 bis 4 und 5 bis 8), indem sie alle Ausgänge dunkler stellt. Diese Werte gelten mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch). Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware. Sie ersetzt die Sicherungen nicht.

</details>

## Technische Daten

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den Änderungen der [V2.7.2](../V2.7.2/README.md#deutsch) und der [V2.7.3](../V2.7.3/README.md#deutsch) und den oben genannten Änderungen. Die Pin-Belegung ist dieselbe wie in der V2.7.1.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den Änderungen der [V2.7.2](../V2.7.2/README.md#deutsch) und der [V2.7.3](../V2.7.3/README.md#deutsch) und den oben genannten Änderungen. Die Pin-Belegung ist dieselbe wie in der V2.7.1. Sie ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8. Das Modul muss deshalb Quad-PSRAM haben (N8R2); ein Modul mit Octal-PSRAM (zum Beispiel N8R8) passt nicht zu dieser Platine.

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
- Isolation des Netzwerkkabels: Die Stifte 9 und 10 der RJ45-Buchse J22 sind in der Buchse mit der Kabelseite verbunden. Auf der Platine sind sie nicht benutzt, anderes Kupfer liegt aber auf allen Lagen nur etwa 0,64 mm entfernt. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine, für die die Buchse angegeben ist, sind rechnerisch etwa 1,4 mm nötig. Die Platine erreicht diesen Wert deshalb nicht. Der Abstand stammt aus den Gerber-Dateien, nicht aus einer Messung an einer Platine. Das ist in der [V2.7.6](../V2.7.6/README.md#deutsch) berichtigt.
- Die Größe von 100 × 100 mm ist die größte Größe in der günstigsten Preisklasse von JLCPCB.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter, das Einschalten des Verpolschutzes, das Übersprechen ins Mikrofon und die Temperaturen der Platine an den Stromgrenzen. Ohne Kabel an J20 fällt die Spannung an VBUS innerhalb weniger Millisekunden auf 0 V.
- Ein Sicherungshalter sollte vor dem Löten probegesteckt werden.
- Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

<a name="änderungen-gegenüber-der-v273" id="änderungen-gegenüber-der-v273"></a>

<details>
<summary><b>Änderungen gegenüber der V2.7.3</b></summary>

- Eine elektronische Sicherung (U24, TPS259474L) zwischen dem Regler U10 und der 5-V-Schiene ersetzt die Diode D13. Sie trennt die 5-V-Schiene bei zu hoher Spannung oder zu hohem Strom vom Regler. <sub><sup>*1</sup></sub>
- Eine Sicherung mit 2 A (F20) in der Versorgung des Reglers U10 und eine Schutzdiode (D43, SMF4L6.0A) an seinem Ausgang. <sub><sup>*2</sup></sub>
- ESD-Schutzdioden (D44 bis D46, PESD5V0S1BL) an den Pins 3 bis 5 der Stiftleiste J11 (I2C_SDA, I2C_SCL und IO15) als Grundschutz: Reihenwiderstände gibt es nicht, ein Teil einer Entladung erreicht deshalb weiterhin den ESP32-S3.
- Der Dämpfungswiderstand R87 der 5-V-Schiene ist eine pulsfeste Ausführung mit gleichem Wert und gleicher Baugröße (CRCW06031R00FKEAHP).
- Versetzte Bauteile mit gleicher Aufgabe: C61 um 1,8 mm, C74 um 3,9 mm und R87 um 7,6 mm.
- Der gemeinsame Versorgungsanschluss des Schutzbausteins U19 an den USB-Datenleitungen liegt an 3,3 V statt an der USB-Versorgung. <sub><sup>*3</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Alle übrigen Bauteile, die Strompfade der LED-Ausgänge, die Löcher für Bauteile und der Umriss sind dieselben wie bei der V2.7.3. Es gelten die [Änderungen der V2.7.3](../V2.7.3/README.md#deutsch). Die Platine hat 328 Bauteile.

<sub>*1 Bis zur V2.7.3 konnte ein einzelner Fehler (U10 mit Kurzschluss zwischen Eingang und Ausgang oder ein unterbrochener Widerstand an seinem Rückführungseingang) die 5-V-Schiene auf die Versorgungsspannung der Platine anheben und die angeschlossenen Teile zerstören. Nach der Rechnung schaltet die elektronische Sicherung zwischen 5,9 und 6,2 V ab und unter 5,4 V wieder ein; der Regler liefert höchstens 5,3 V. Sie schaltet auch bei einem Kurzschluss ab und bei einer Last über etwa 1,85 A (1,6 bis 2,0 A), die länger als 10 bis 35 ms anliegt. Die 5-V-Schiene bleibt dann aus, auch wenn die Ursache beseitigt ist. Zum Zurücksetzen müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein, weil die Kondensatoren der Platine die elektronische Sicherung noch eine Zeit lang versorgen (gerechnet für 24 V mit der typischen Stromaufnahme des Wandlers, nicht gemessen). Ist zugleich USB angeschlossen, läuft der ESP32-S3 über USB weiter, und die abgeschaltete 5-V-Versorgung fällt zunächst nicht auf. Bei Versorgung nur über USB liegt die elektronische Sicherung nicht im Stromweg; der 5-V-Pin von J11 ist dann nur durch den USB-Anschluss geschützt. Geräte sollten nur bei ausgeschalteter Platine an J11 angeschlossen werden, weil der Ladestrom eines großen Kondensators die elektronische Sicherung auslösen kann. Die 5-V-Schiene liegt bei 4,8 bis 5,3 V, nahe am Wert mit der Diode; dafür hat der Widerstand R24 des Reglers 52,3 kΩ statt 56 kΩ. Ist die Platine zugleich mit 12–24 V und über USB versorgt, kann der USB-Anschluss ab etwa 5,1 V USB-Spannung einen Teil der Last übernehmen; in den USB-Anschluss fließt kein Strom zurück. Das ist nicht getestet.</sub><br>
<sub>*2 Die Sicherung F20 ist ein aufgelötetes Teil (Baugröße 1206). Hat sie ausgelöst, ist in der Regel auch der Regler U10 defekt; ein Tausch der Sicherung allein genügt nicht.</sub><br>
<sub>*3 Bis zur V2.7.3 hebt der Pull-up-Widerstand der USB-Datenleitung den Versorgungskontakt des USB-Anschlusses an, solange die Platine mit 12–24 V versorgt wird. Ein USB-C-Anschluss, der sich an die Norm hält, schaltet seine Versorgung dann nicht ein.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max_V2.7.4_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.4_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max_V2.7.4_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.4_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Max_V2.7.4_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen, Patches und fertige Firmware-Images mit Lüfterüberwachung und Strombegrenzung (wie V2.7.3) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
