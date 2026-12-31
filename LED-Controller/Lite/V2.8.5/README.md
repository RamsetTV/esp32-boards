<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.5">

# LED-Controller Lite V2.8.5

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.5 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.4](../V2.8.4/README.md). Date of the revision: 2026-12-24.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26):** several solder mask bridges at the parts added or moved in this revision are narrower than the 0.20 mm that JLCPCB states for 2 oz copper. The smallest one is 0.132 mm (between R103 and R104). The manufacturer may omit these bridges or send a question about them. The copper of the pads concerned is at least 0.23 mm apart, and the circuit is not affected. [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.5</td><td align="center">2026‑12‑24</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.5_3d.png" alt="3D view of the LED-Controller Lite V2.8.5" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.5, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.5, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.5, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.5, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26):** several solder mask bridges at the parts added or moved in this revision are narrower than the 0.20 mm that JLCPCB states for 2 oz copper. The smallest one is 0.132 mm (between R103 and R104). The manufacturer may omit these bridges or send a question about them. The copper of the pads concerned is at least 0.23 mm apart, and the circuit is not affected. This is corrected in [V2.8.6](../V2.8.6/README.md).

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
<sub>*1 The parts taken over from V2.8.4 were checked for V2.8.2; the diodes D5 to D8 are the same part as D13 to D16. The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked without deviation. The semiconductors, the fuse and the resistor R87 added in this revision were checked against their datasheets.</sub><br>
<sub>*2 Checked on 2026-12-26 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. All messages have been evaluated. The note on manufacturing at the top of this page applies. The DFM page of JLCPCB has no setting for the copper weight, so its result does not cover 2 oz copper; the limits for 2 oz were checked only with my own calculation. JLCPCB states no value for the annular ring of vias in 2 oz copper; the smallest ring on this board is 0.10 mm. The reported gaps below 0.09 mm are between copper of the same net. The printed text and outlines partly reach into openings of the solder mask and may be incomplete there.</sub><br>
<sub>*3 Calculated for V2.8.2, not measured; the current paths are the same: 8 A in total and 5 A per output in a closed enclosure with 45 °C air inside. The electronic fuse U22 replaces the diode D12; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors of V2.8.5 are the same, and the parts added since then are at most 2.7 mm high.</sub><br>
<sub>*5 Images of V2.8.8 with the file names of this revision (same content, same pins), checked for private data; not installed on a board. The fan monitoring has been tested with a model on a computer.</sub>

</details>
<!-- /checks -->

## Ratings

Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 8 A total, 5 A per output, with and without a fan (a higher value printed on the board does not apply). Main fuse F1: 10 A, not 15 A. With a fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured). Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A. J11 pin 6 (5 V) supplies at most 0.4 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it to 8 A by reducing the brightness. This value applies with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan".

**USB-C port J3:** it is intended only for installing the firmware. The capacitance at the port is about 57 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

<details>
<summary><b>Ratings: Notes</b></summary>

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it to 8 A by reducing the brightness. This value applies with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware. It does not replace the fuses.

</details>

## Technical data

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281). The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (6)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the protection of the 5 V rail, the protection stage and the entry into the download mode.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosure is the one of V2.8.1 (outline, mounting holes and connectors are unchanged; the parts added since then are at most 2.7 mm high). It is in [`enclosure/`](enclosure/README.md) as a copy. It is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

<a name="changes-from-v284" id="changes-from-v284"></a>

<details>
<summary><b>Changes from V2.8.4</b></summary>

- The two measuring lines of the current measurement (from the measuring resistor RS1 to U5) are 0.25 mm further away from the supply copper. <sub><sup>*1</sup></sub>
- The common supply contact of the protection component U4 at the USB data lines is connected to 3.3 V instead of the USB supply. <sub><sup>*2</sup></sub>
- An electronic fuse (U22, TPS259474L) between the regulator U10 and the 5 V rail replaces the diode D12. It separates the 5 V rail from the regulator when the voltage or the current is too high. <sub><sup>*3</sup></sub>
- A fuse of 2 A (F11) in the supply of the regulator U10 and a protection diode (D21, SMAJ6.0A) at its output. <sub><sup>*4</sup></sub>
- ESD protection diodes (D22 to D24, PESD5V0S1BL) at the pins 3 to 5 of the pin header J11 (I2C_SDA, I2C_SCL and IO15) as basic protection: there are no series resistors, so a part of a discharge still reaches the ESP32-S3.
- The damping resistor R87 of the 5 V rail is a pulse-resistant type with the same value and size (CRCW06031R00FKEAHP).
- Moved parts with the same function: C39 by 9.7 mm and C73 by 0.3 mm.
- The new revision number is printed on the board.

All other parts, the current paths of the LED outputs, the holes for parts and the outline are the same as in V2.8.4. The [changes of V2.8.4](../V2.8.4/README.md#changes-from-v283) apply. The board has 211 parts.

<sub>*1 In V2.8.2 to V2.8.4 one of the lines runs for about 5 mm at a distance of only 0.05 mm beside the supply copper of the same net. Such a gap cannot be manufactured reliably; where it closes, the displayed current is too high. The distance is now 0.30 mm.</sub><br>
<sub>*2 Up to V2.8.4 the pull-up resistor of the USB data line raises the supply contact of the USB port to about 1.0 to 1.4 V (calculated) while the board is supplied with 12–24 V. A USB-C port that follows the standard then does not switch on its supply.</sub><br>
<sub>*3 Up to V2.8.4 a single fault (U10 with a short circuit between input and output, or an open resistor at its feedback pin) could raise the 5 V rail to the supply voltage of the board and destroy the parts connected to it. According to the calculation the electronic fuse switches off between 5.9 and 6.2 V and switches on again below 5.4 V; the regulator delivers at most 5.3 V. It also switches off at a short circuit and at a load above about 1.85 A (1.6 to 2.0 A) that lasts longer than 10 to 35 ms. The 5 V rail then stays off, even after the cause has been removed. To reset the electronic fuse, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes, because the capacitors on the board keep the fuse supplied for some time (calculated for 24 V with the typical consumption of the converter, not measured). If USB is connected as well, the ESP32-S3 keeps running from USB and the switched-off 5 V rail is not noticeable at first. With supply over USB only, the electronic fuse is not in the current path; the 5 V pin of J11 is then protected only by the USB port. Devices should be connected to J11 only while the board is switched off, because the charging current of a large capacitor can trip the electronic fuse. The 5 V rail is at 4.8 to 5.3 V, close to the value with the diode; for this the resistor R24 of the regulator is 52.3 kΩ instead of 56 kΩ. If the board is supplied with 12–24 V and over USB at the same time, the USB port can carry part of the load at a USB voltage above about 5.1 V; no current flows back into the USB port. This has not been tested.</sub><br>
<sub>*4 The fuse F11 is a soldered part (size 1206). If it has blown, the regulator U10 is usually defective as well; replacing the fuse alone is not sufficient.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.5_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.5_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.5_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.5_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.5_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.5

Die V2.8.5 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.4](../V2.8.4/README.md#deutsch) auf. Datum der Fassung: 24.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026):** Mehrere Lötstopplack-Stege an den in dieser Fassung ergänzten oder versetzten Teilen sind schmaler als die 0,20 mm, die JLCPCB für 2 oz Kupfer nennt. Der kleinste ist 0,132 mm breit (zwischen R103 und R104). Der Hersteller kann diese Stege weglassen oder dazu nachfragen. Das Kupfer der betroffenen Pads liegt mindestens 0,23 mm auseinander, und die Schaltung ist nicht betroffen. [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.5</td><td align="center">24.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.5_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.5" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.5, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.5, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.5, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.5_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.5, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026):** Mehrere Lötstopplack-Stege an den in dieser Fassung ergänzten oder versetzten Teilen sind schmaler als die 0,20 mm, die JLCPCB für 2 oz Kupfer nennt. Der kleinste ist 0,132 mm breit (zwischen R103 und R104). Der Hersteller kann diese Stege weglassen oder dazu nachfragen. Das Kupfer der betroffenen Pads liegt mindestens 0,23 mm auseinander, und die Schaltung ist nicht betroffen. Das ist in der [V2.8.6](../V2.8.6/README.md#deutsch) behoben.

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
<sub>*1 Die aus der V2.8.4 übernommenen Bauteile sind für die V2.8.2 geprüft; die Dioden D5 bis D8 sind das gleiche Teil wie D13 bis D16. Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind ohne Abweichung geprüft. Die in dieser Fassung neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Stand 26.12.2026. Geprüft mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Alle Meldungen sind ausgewertet. Es gilt der Hinweis zur Fertigung oben auf dieser Seite. Auf der DFM-Seite von JLCPCB lässt sich die Kupferstärke nicht einstellen, ihr Ergebnis gilt deshalb nicht für 2 oz; die Grenzwerte für 2 oz sind nur mit der eigenen Rechnung geprüft. Für den Restring von Vias bei 2 oz nennt JLCPCB keinen Wert; der kleinste Ring auf dieser Platine beträgt 0,10 mm. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Der Aufdruck reicht an einigen Stellen in Öffnungen des Lötstopplacks und kann dort unvollständig sein.</sub><br>
<sub>*3 Gerechnet für die V2.8.2, nicht gemessen; die Strompfade sind gleich: 8 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft. Die elektronische Sicherung U22 ersetzt die Diode D12; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse der V2.8.5 sind gleich, und die seither neuen Bauteile sind höchstens 2,7 mm hoch.</sub><br>
<sub>*5 Images der V2.8.8 mit den Dateinamen dieser Fassung (gleicher Inhalt, gleiche Pins), auf private Angaben geprüft; auf keiner Platine installiert. Die Lüfterüberwachung ist mit einem Modell am Computer getestet.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 8 A gesamt, 5 A je Ausgang, mit und ohne Lüfter (ein höherer Aufdruck auf der Platine gilt nicht). Hauptsicherung F1: 10 A, nicht 15 A. Mit 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen). Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A. J11 Pin 6 (5 V) liefert höchstens 0,4 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit auf 8 A. Dieser Wert gilt mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt.

**USB-C-Anschluss J3:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 57 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

<details>
<summary><b>Belastbarkeit: Anmerkungen</b></summary>

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit auf 8 A. Dieser Wert gilt mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch). Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware. Sie ersetzt die Sicherungen nicht.

</details>

## Technische Daten

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den [Änderungen der V2.8.2](../V2.8.2/README.md#deutsch). Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (6)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, den Schutz der 5-V-Schiene, die Schutzstufe und den Wechsel in den Download-Modus.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Das Gehäuse ist das der V2.8.1 (Umriss, Befestigungslöcher und Anschlüsse sind unverändert; die seither neuen Bauteile sind höchstens 2,7 mm hoch). Es liegt als Kopie in [`enclosure/`](enclosure/README.md#deutsch). Es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

<a name="änderungen-gegenüber-der-v284" id="änderungen-gegenüber-der-v284"></a>

<details>
<summary><b>Änderungen gegenüber der V2.8.4</b></summary>

- Die beiden Messleitungen der Strommessung (vom Messwiderstand RS1 zu U5) liegen 0,25 mm weiter vom Versorgungskupfer entfernt. <sub><sup>*1</sup></sub>
- Der gemeinsame Versorgungsanschluss des Schutzbausteins U4 an den USB-Datenleitungen liegt an 3,3 V statt an der USB-Versorgung. <sub><sup>*2</sup></sub>
- Eine elektronische Sicherung (U22, TPS259474L) zwischen dem Regler U10 und der 5-V-Schiene ersetzt die Diode D12. Sie trennt die 5-V-Schiene bei zu hoher Spannung oder zu hohem Strom vom Regler. <sub><sup>*3</sup></sub>
- Eine Sicherung mit 2 A (F11) in der Versorgung des Reglers U10 und eine Schutzdiode (D21, SMAJ6.0A) an seinem Ausgang. <sub><sup>*4</sup></sub>
- ESD-Schutzdioden (D22 bis D24, PESD5V0S1BL) an den Pins 3 bis 5 der Stiftleiste J11 (I2C_SDA, I2C_SCL und IO15) als Grundschutz: Reihenwiderstände gibt es nicht, ein Teil einer Entladung erreicht deshalb weiterhin den ESP32-S3.
- Der Dämpfungswiderstand R87 der 5-V-Schiene ist eine pulsfeste Ausführung mit gleichem Wert und gleicher Baugröße (CRCW06031R00FKEAHP).
- Versetzte Bauteile mit gleicher Aufgabe: C39 um 9,7 mm und C73 um 0,3 mm.
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Alle übrigen Bauteile, die Strompfade der LED-Ausgänge, die Löcher für Bauteile und der Umriss sind dieselben wie bei der V2.8.4. Es gelten die [Änderungen der V2.8.4](../V2.8.4/README.md#deutsch). Die Platine hat 211 Bauteile.

<sub>*1 Bei V2.8.2 bis V2.8.4 läuft eine der Leitungen auf rund 5 mm Länge mit nur 0,05 mm Abstand neben dem Versorgungskupfer desselben Netzes. Ein solcher Spalt lässt sich nicht zuverlässig fertigen; wo er sich schließt, wird der Strom zu hoch angezeigt. Der Abstand beträgt jetzt 0,30 mm.</sub><br>
<sub>*2 Bis zur V2.8.4 hebt der Pull-up-Widerstand der USB-Datenleitung den Versorgungskontakt des USB-Anschlusses auf etwa 1,0 bis 1,4 V an (gerechnet), solange die Platine mit 12–24 V versorgt wird. Ein USB-C-Anschluss, der sich an die Norm hält, schaltet seine Versorgung dann nicht ein.</sub><br>
<sub>*3 Bis zur V2.8.4 konnte ein einzelner Fehler (U10 mit Kurzschluss zwischen Eingang und Ausgang oder ein unterbrochener Widerstand an seinem Rückführungseingang) die 5-V-Schiene auf die Versorgungsspannung der Platine anheben und die angeschlossenen Teile zerstören. Nach der Rechnung schaltet die elektronische Sicherung zwischen 5,9 und 6,2 V ab und unter 5,4 V wieder ein; der Regler liefert höchstens 5,3 V. Sie schaltet auch bei einem Kurzschluss ab und bei einer Last über etwa 1,85 A (1,6 bis 2,0 A), die länger als 10 bis 35 ms anliegt. Die 5-V-Schiene bleibt dann aus, auch wenn die Ursache beseitigt ist. Zum Zurücksetzen müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein, weil die Kondensatoren der Platine die elektronische Sicherung noch eine Zeit lang versorgen (gerechnet für 24 V mit der typischen Stromaufnahme des Wandlers, nicht gemessen). Ist zugleich USB angeschlossen, läuft der ESP32-S3 über USB weiter, und die abgeschaltete 5-V-Versorgung fällt zunächst nicht auf. Bei Versorgung nur über USB liegt die elektronische Sicherung nicht im Stromweg; der 5-V-Pin von J11 ist dann nur durch den USB-Anschluss geschützt. Geräte sollten nur bei ausgeschalteter Platine an J11 angeschlossen werden, weil der Ladestrom eines großen Kondensators die elektronische Sicherung auslösen kann. Die 5-V-Schiene liegt bei 4,8 bis 5,3 V, nahe am Wert mit der Diode; dafür hat der Widerstand R24 des Reglers 52,3 kΩ statt 56 kΩ. Ist die Platine zugleich mit 12–24 V und über USB versorgt, kann der USB-Anschluss ab etwa 5,1 V USB-Spannung einen Teil der Last übernehmen; in den USB-Anschluss fließt kein Strom zurück. Das ist nicht getestet.</sub><br>
<sub>*4 Die Sicherung F11 ist ein aufgelötetes Teil (Baugröße 1206). Hat sie ausgelöst, ist in der Regel auch der Regler U10 defekt; ein Tausch der Sicherung allein genügt nicht.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.5_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.5_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.5_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.5_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.5_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
