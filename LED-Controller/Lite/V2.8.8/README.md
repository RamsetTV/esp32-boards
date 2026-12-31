<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.8">

# LED-Controller Lite V2.8.8

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.8 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.7](../V2.8.7/README.md). Date of the revision: 2026-12-28.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.8</td><td align="center">2026‑12‑28</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.8_3d.png" alt="3D view of the LED-Controller Lite V2.8.8" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.8, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.8, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.8, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.8, seen from below, rendered from the Gerber files"></td>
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
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The parts taken over from V2.8.4 were checked for V2.8.2; the diodes D5 to D8 are the same part as D13 to D16. The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked without deviation. The semiconductors, the fuse and the resistor R87 added in V2.8.5 were checked against their datasheets.</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness and 1 oz copper. This board has 2 oz; the values for it were checked in the Gerber files. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. For the copper ring of vias at 2 oz JLCPCB states no value; the smallest one here is 0.10 mm. The reported gaps below 0.09 mm are between copper of the same net. To be selected for the order: 2 oz copper on all layers, see the [manufacturing page](manufacturing/README.md).</sub><br>
<sub>*3 Calculated for V2.8.2, not measured; the current paths are the same: 8 A in total and 5 A per output in a closed enclosure with 45 °C air inside. The electronic fuse U22 replaces the diode D12; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors of V2.8.8 are the same, and the parts added since then are at most 2.7 mm high.</sub><br>
<sub>*5 Images built for this revision, checked for private data; not installed on a board. The fan monitoring and the current limit have been tested with a model on a computer.</sub>

</details>
<!-- /checks -->

## Ratings

**Supply voltage:** The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.

Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 8 A total, 5 A per output. Fuses: main fuse F1 10 A, output fuses F3 to F6 7.5 A each. Through the DC socket J2: 4 A continuous; its fuse F2 has 5 A. J11 pin 6 (5 V) supplies at most 0.4 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it to 8 A by reducing the brightness. This value applies with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware.

**USB-C port J3:** it is intended only for installing the firmware. The capacitance at the port is about 57 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

<details>
<summary><b>Ratings: Notes</b></summary>

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it to 8 A by reducing the brightness. This value applies with and without a fan. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware. It does not replace the fuses.

</details>

## Technical data

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281), the [changes of V2.8.3](../V2.8.3/README.md#changes-from-v282), the [changes of V2.8.4](../V2.8.4/README.md#changes-from-v283), the [changes of V2.8.5](../V2.8.5/README.md#changes-from-v284), the [changes of V2.8.6](../V2.8.6/README.md#changes-from-v285), the [changes of V2.8.7](../V2.8.7/README.md#changes-from-v286) and the changes listed above.

<details>
<summary><b>Technical data: Notes</b></summary>

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281), the [changes of V2.8.3](../V2.8.3/README.md#changes-from-v282), the [changes of V2.8.4](../V2.8.4/README.md#changes-from-v283), the [changes of V2.8.5](../V2.8.5/README.md#changes-from-v284), the [changes of V2.8.6](../V2.8.6/README.md#changes-from-v285), the [changes of V2.8.7](../V2.8.7/README.md#changes-from-v286) and the changes listed above. The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

</details>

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

## Changes from V2.8.7

The print and the firmware are changed.

- The values on the board are 10 A for the main fuse F1 ("FUSE 10 A"), 5 A for the fuse F2 of the DC socket ("FUSE 5 A") and 8 A for the continuous total current ("MAX. 8A TOTAL"). Each fuse value is printed at its fuse holder.
- The firmware limits the measured total current to 8 A, with and without a fan. The current limit of WLED, which works with an estimated current, is preset to 8 A as well, see the [README of the firmware](firmware/README.md#functions).
- The new revision number is printed on the board.

Circuit, parts, part positions, copper and the outline are the same as in V2.8.7.

<details>
<summary><b>Changes from V2.8.7: Notes</b></summary>

Circuit, parts, part positions, copper and the outline are the same as in V2.8.7. The changes of [V2.8.7](../V2.8.7/README.md#changes-from-v286), of [V2.8.6](../V2.8.6/README.md#changes-from-v285) and of [V2.8.5](../V2.8.5/README.md#changes-from-v284) apply, including the electronic fuse in the 5 V supply and its notes on operation. The board has 211 parts.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.8_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.8_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.8_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.8_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.8_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

<a href="enclosure/README.md"><img src="enclosure/LED-Controller-Lite_V2.8.8_enclosure_assembled.png" alt="3D view of the LED-Controller Lite V2.8.8 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.8

Die V2.8.8 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.7](../V2.8.7/README.md#deutsch) auf. Datum der Fassung: 28.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.8</td><td align="center">28.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.8_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.8" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.8, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.8, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.8, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.8_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.8, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die aus der V2.8.4 übernommenen Bauteile sind für die V2.8.2 geprüft; die Dioden D5 bis D8 sind das gleiche Teil wie D13 bis D16. Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind ohne Abweichung geprüft. Die mit der V2.8.5 neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke und 1 oz Kupfer. Diese Platine hat 2 oz; die Werte dafür sind an den Gerber-Dateien geprüft. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Für den Kupferring von Vias nennt JLCPCB bei 2 oz keinen Wert; der kleinste beträgt hier 0,10 mm. Die gemeldeten Spalte unter 0,09 mm liegen zwischen Kupfer desselben Netzes. Für die Bestellung zu wählen: 2 oz Kupfer auf allen Lagen, siehe [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Gerechnet für die V2.8.2, nicht gemessen; die Strompfade sind gleich: 8 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft. Die elektronische Sicherung U22 ersetzt die Diode D12; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse der V2.8.8 sind gleich, und die seither neuen Bauteile sind höchstens 2,7 mm hoch.</sub><br>
<sub>*5 Images für diese Fassung übersetzt, auf private Angaben geprüft; auf keiner Platine installiert. Die Lüfterüberwachung und die Strombegrenzung sind mit einem Modell am Computer getestet.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

**Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 8 A gesamt, 5 A je Ausgang. Sicherungen: Hauptsicherung F1 10 A, Ausgangssicherungen F3 bis F6 je 7,5 A. Über die DC-Buchse J2: 4 A dauerhaft; ihre Sicherung F2 hat 5 A. J11 Pin 6 (5 V) liefert höchstens 0,4 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit auf 8 A. Dieser Wert gilt mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch).

**USB-C-Anschluss J3:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 57 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

<details>
<summary><b>Belastbarkeit: Anmerkungen</b></summary>

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit auf 8 A. Dieser Wert gilt mit und ohne Lüfter. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch). Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware. Sie ersetzt die Sicherungen nicht.

</details>

## Technische Daten

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den Änderungen der [V2.8.2](../V2.8.2/README.md#deutsch), der [V2.8.3](../V2.8.3/README.md#deutsch), der [V2.8.4](../V2.8.4/README.md#deutsch), der [V2.8.5](../V2.8.5/README.md#deutsch), der [V2.8.6](../V2.8.6/README.md#deutsch) und der [V2.8.7](../V2.8.7/README.md#deutsch) und den oben genannten Änderungen.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den Änderungen der [V2.8.2](../V2.8.2/README.md#deutsch), der [V2.8.3](../V2.8.3/README.md#deutsch), der [V2.8.4](../V2.8.4/README.md#deutsch), der [V2.8.5](../V2.8.5/README.md#deutsch), der [V2.8.6](../V2.8.6/README.md#deutsch) und der [V2.8.7](../V2.8.7/README.md#deutsch) und den oben genannten Änderungen. Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

</details>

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

## Änderungen gegenüber der V2.8.7

Geändert sind der Aufdruck und die Firmware.

- Auf der Platine stehen 10 A für die Hauptsicherung F1 („FUSE 10 A“), 5 A für die Sicherung F2 der DC-Buchse („FUSE 5 A“) und 8 A für den dauerhaften Gesamtstrom („MAX. 8A TOTAL“). Jeder Sicherungswert steht an seinem Halter.
- Die Firmware begrenzt den gemessenen Gesamtstrom auf 8 A, mit und ohne Lüfter. Die Stromgrenze von WLED, die mit einem geschätzten Strom arbeitet, ist ebenfalls auf 8 A voreingestellt, siehe die [README der Firmware](firmware/README.md#deutsch).
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, Bauteile, Bauteillagen, Kupfer und der Umriss sind dieselben wie bei der V2.8.7.

<details>
<summary><b>Änderungen gegenüber der V2.8.7: Anmerkungen</b></summary>

Schaltung, Bauteile, Bauteillagen, Kupfer und der Umriss sind dieselben wie bei der V2.8.7. Es gelten die Änderungen der [V2.8.7](../V2.8.7/README.md#deutsch), der [V2.8.6](../V2.8.6/README.md#deutsch) und der [V2.8.5](../V2.8.5/README.md#deutsch) einschließlich der elektronischen Sicherung in der 5-V-Versorgung und der Hinweise zu ihrem Betrieb. Die Platine hat 211 Bauteile.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.8_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.8_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.8_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.8_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.8_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/LED-Controller-Lite_V2.8.8_enclosure_assembled.png" alt="3D-Ansicht: LED-Controller Lite V2.8.8 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
