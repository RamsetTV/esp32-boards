<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.7">

# LED-Controller Lite V2.8.7

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.7 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.6](../V2.8.6/README.md). Date of the revision: 2026-12-27.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.7</td><td align="center">2026‑12‑27</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.7_3d.png" alt="3D view of the LED-Controller Lite V2.8.7" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.7, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.7, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.7, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.7, seen from below, rendered from the Gerber files"></td>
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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The parts taken over from V2.8.4 were checked for V2.8.2; the diodes D5 to D8 are the same part as D13 to D16. The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked without deviation. The semiconductors, the fuse and the resistor R87 added in V2.8.5 were checked against their datasheets.</sub><br>
<sub>*2 Pending for this revision. The check last ran with the Gerber files of V2.8.6; its results led to this revision. Since then the following has changed: the diameter of 429 vias, the position of 28 vias and of one ground track, and the printed marks for pin 1 of Q20 to Q23 and U17.</sub><br>
<sub>*3 Calculated for V2.8.2, not measured; the current paths are the same: 8 A in total and 5 A per output in a closed enclosure with 45 °C air inside. The electronic fuse U22 replaces the diode D12; by calculation it dissipates about 0.04 W instead of 0.2 to 0.3 W.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors of V2.8.7 are the same, and the parts added since then are at most 2.7 mm high.</sub><br>
<sub>*5 Images of V2.8.5 with the file names of this revision (same content, same pins), checked for private data; not installed on a board. The fan monitoring has been tested with a model on a computer.</sub>

</details>
<!-- /checks -->

## Ratings

Calculated continuous ratings (design, not yet measured) in a closed enclosure (45 °C inside, ASA or ABS): 8 A total, 5 A per output, main fuse 10 A. The higher values that are printed on the board and set in the firmware of this revision no longer apply. J11 pin 6 (5 V) supplies at most 0.4 A, J11 pin 1 (3.3 V) at most 0.1 A for external devices. Semiconductors keep 15 K below their limit, fuses follow the manufacturer's derating.

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it by reducing the brightness: to 11 A while the fan runs at full speed and its speed signal is plausible, in all other cases to 10 A. The lower value therefore also applies without a fan, with a fan without a speed signal and after a fan failure. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan".

**USB-C port J3:** it is intended only for installing the firmware. The capacitance at the port is about 57 µF (nominal value); USB 2.0 specifies at most 10 µF. A weak USB port can switch off briefly when the cable is plugged in.

<details>
<summary><b>Ratings: Notes</b></summary>

**Fan monitoring and current limit:** the firmware of this revision measures the total current and limits it by reducing the brightness: to 11 A while the fan runs at full speed and its speed signal is plausible, in all other cases to 10 A. The lower value therefore also applies without a fan, with a fan without a speed signal and after a fan failure. A failed fan is reported on the information page of WLED, in `/json/info` and over MQTT; the message clears itself when the fan runs again. The firmware remembers a fan that has been measured once and therefore also reports a fan that stands still from the start. After a fan has been removed, the setting `fan-mode` is changed to "no fan". The brightness is also reduced if the board becomes too warm. Details are in the [README of the firmware](firmware/README.md#functions). The function has been tested with a model on a computer, not on hardware. It does not replace the fuses.

</details>

## Technical data

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281), the [changes of V2.8.3](../V2.8.3/README.md#changes-from-v282), the [changes of V2.8.4](../V2.8.4/README.md#changes-from-v283), the [changes of V2.8.5](../V2.8.5/README.md#changes-from-v284), the [changes of V2.8.6](../V2.8.6/README.md#changes-from-v285) and the changes listed above.

<details>
<summary><b>Technical data: Notes</b></summary>

The technical data of [V2.8.1](../V2.8.1/README.md#technical-data) apply, with the [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281), the [changes of V2.8.3](../V2.8.3/README.md#changes-from-v282), the [changes of V2.8.4](../V2.8.4/README.md#changes-from-v283), the [changes of V2.8.5](../V2.8.5/README.md#changes-from-v284), the [changes of V2.8.6](../V2.8.6/README.md#changes-from-v285) and the changes listed above. The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment).

</details>

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (5)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the protection of the 5 V rail, the protection stage and the entry into the download mode.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosure is the one of V2.8.1 (outline, mounting holes and connectors are unchanged; the parts added since then are at most 2.7 mm high). It is in [`enclosure/`](enclosure/README.md) as a copy. It is a design and not verified by a print.

</details>

## Changes from V2.8.6

- Two copper distances are increased from 0.155 mm and 0.158 mm to at least 0.16 mm. JLCPCB names 0.15 mm on one page and 0.16 mm on another page for 2 oz copper.
- The copper rings of 429 vias are 0.155 mm wide instead of 0.10 mm. 27 of these vias are moved by less than 0.1 mm, one via by 0.46 mm. <sub><sup>*1</sup></sub>
- A printed mark or line of a neighbouring part no longer lies on a solder pad (5 places). The mark for pin 1 is moved. <sub><sup>*2</sup></sub>
- The new revision number is printed on the board.

Circuit, parts, part positions, the current paths of the LED outputs, the holes for all parts and the outline are the same as in V2.8.6.

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>*1 For 2 oz copper, JLCPCB publishes no minimum value for the ring of a via. The wider ring is a reserve and not a proof that the board can be manufactured. 14 vias keep the ring of 0.10 mm, because a wider ring would come too close to neighbouring copper or would cut off part of a copper area.</sub><br>
<sub>*2 In V2.8.6, the print covers between 0.004 mm² and 0.005 mm² per pad.</sub>

</details>

<details>
<summary><b>Changes from V2.8.6: Notes</b></summary>

Circuit, parts, part positions, the current paths of the LED outputs, the holes for all parts and the outline are the same as in V2.8.6. The [changes of V2.8.6](../V2.8.6/README.md#changes-from-v285) and of [V2.8.5](../V2.8.5/README.md#changes-from-v284) apply, including the electronic fuse in the 5 V supply and its notes on operation. The board has 211 parts.

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.7_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.7_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.7_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.7_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.7_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.7

Die V2.8.7 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.6](../V2.8.6/README.md#deutsch) auf. Datum der Fassung: 27.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.7</td><td align="center">27.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.7_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.7" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.7, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.7, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.7, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.7_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.7, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die aus der V2.8.4 übernommenen Bauteile sind für die V2.8.2 geprüft; die Dioden D5 bis D8 sind das gleiche Teil wie D13 bis D16. Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind ohne Abweichung geprüft. Die mit der V2.8.5 neuen Halbleiter, die Sicherung und der Widerstand R87 sind anhand ihrer Datenblätter geprüft.</sub><br>
<sub>*2 Für diese Fassung noch ausstehend. Zuletzt lief die Prüfung mit den Gerber-Dateien der V2.8.6; ihre Ergebnisse führten zu dieser Fassung. Seither geändert: der Durchmesser von 429 Vias, die Lage von 28 Vias und einer Masseleitung sowie die gedruckten Marken für Stift 1 an Q20 bis Q23 und U17.</sub><br>
<sub>*3 Gerechnet für die V2.8.2, nicht gemessen; die Strompfade sind gleich: 8 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft. Die elektronische Sicherung U22 ersetzt die Diode D12; nach der Rechnung setzt sie etwa 0,04 W statt 0,2 bis 0,3 W um.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse der V2.8.7 sind gleich, und die seither neuen Bauteile sind höchstens 2,7 mm hoch.</sub><br>
<sub>*5 Images der V2.8.5 mit den Dateinamen dieser Fassung (gleicher Inhalt, gleiche Pins), auf private Angaben geprüft; auf keiner Platine installiert. Die Lüfterüberwachung ist mit einem Modell am Computer getestet.</sub>

</details>
<!-- /checks -->

## Belastbarkeit

Gerechnete Dauerwerte (Entwurf, noch nicht gemessen) im geschlossenen Gehäuse (45 °C innen, ASA oder ABS): 8 A gesamt, 5 A je Ausgang, Hauptsicherung 10 A. Die höheren Werte, die auf der Platine aufgedruckt und in der Firmware dieser Fassung eingestellt sind, gelten nicht mehr. J11 Pin 6 (5 V) liefert höchstens 0,4 A, J11 Pin 1 (3,3 V) höchstens 0,1 A für fremde Geräte. Halbleiter halten 15 K Abstand zu ihrer Grenze, Sicherungen folgen dem Derating des Herstellers.

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit: auf 11 A, solange der Lüfter mit voller Drehzahl läuft und sein Drehzahlsignal plausibel ist, in allen anderen Fällen auf 10 A. Der niedrigere Wert gilt deshalb auch ohne Lüfter, bei einem Lüfter ohne Drehzahlsignal und nach einem Lüfterausfall. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt.

**USB-C-Anschluss J3:** Er dient nur dem Aufspielen der Firmware. Die Kapazität am Anschluss beträgt rund 57 µF (Nennwert); USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss kann beim Einstecken kurz abschalten.

<details>
<summary><b>Belastbarkeit: Anmerkungen</b></summary>

**Lüfterüberwachung und Strombegrenzung:** Die Firmware dieser Fassung misst den Gesamtstrom und begrenzt ihn über die Helligkeit: auf 11 A, solange der Lüfter mit voller Drehzahl läuft und sein Drehzahlsignal plausibel ist, in allen anderen Fällen auf 10 A. Der niedrigere Wert gilt deshalb auch ohne Lüfter, bei einem Lüfter ohne Drehzahlsignal und nach einem Lüfterausfall. Ein ausgefallener Lüfter wird auf der Informationsseite von WLED, in `/json/info` und über MQTT gemeldet; die Meldung hebt sich auf, wenn der Lüfter wieder läuft. Die Firmware merkt sich einen einmal gemessenen Lüfter und meldet deshalb auch einen Lüfter, der schon beim Einschalten steht. Nach dem Ausbau eines Lüfters wird die Einstellung `fan-mode` auf „no fan“ gestellt. Die Helligkeit wird auch gesenkt, wenn die Platine zu warm wird. Einzelheiten stehen in der [README der Firmware](firmware/README.md#deutsch). Die Funktion ist mit einem Modell am Computer getestet, nicht auf Hardware. Sie ersetzt die Sicherungen nicht.

</details>

## Technische Daten

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den Änderungen der [V2.8.2](../V2.8.2/README.md#deutsch), der [V2.8.3](../V2.8.3/README.md#deutsch), der [V2.8.4](../V2.8.4/README.md#deutsch), der [V2.8.5](../V2.8.5/README.md#deutsch) und der [V2.8.6](../V2.8.6/README.md#deutsch) und den oben genannten Änderungen.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Es gelten die technischen Daten der [V2.8.1](../V2.8.1/README.md#deutsch) mit den Änderungen der [V2.8.2](../V2.8.2/README.md#deutsch), der [V2.8.3](../V2.8.3/README.md#deutsch), der [V2.8.4](../V2.8.4/README.md#deutsch), der [V2.8.5](../V2.8.5/README.md#deutsch) und der [V2.8.6](../V2.8.6/README.md#deutsch) und den oben genannten Änderungen. Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch).

</details>

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (5)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, den Schutz der 5-V-Schiene, die Schutzstufe und den Wechsel in den Download-Modus.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Das Gehäuse ist das der V2.8.1 (Umriss, Befestigungslöcher und Anschlüsse sind unverändert; die seither neuen Bauteile sind höchstens 2,7 mm hoch). Es liegt als Kopie in [`enclosure/`](enclosure/README.md#deutsch). Es ist ein Entwurf und nicht durch einen Druck geprüft.

</details>

## Änderungen gegenüber der V2.8.6

- Zwei Kupferabstände sind von 0,155 mm und 0,158 mm auf mindestens 0,16 mm vergrößert. JLCPCB nennt für 2 oz Kupfer auf einer Seite 0,15 mm und auf einer anderen 0,16 mm.
- Die Kupferringe von 429 Vias sind 0,155 mm statt 0,10 mm breit. 27 dieser Vias sind um weniger als 0,1 mm versetzt, ein Via um 0,46 mm. <sub><sup>*1</sup></sub>
- Eine gedruckte Marke oder Linie eines Nachbarbauteils liegt nicht mehr auf einer Lötfläche (5 Stellen). Die Marke für Stift 1 ist versetzt. <sub><sup>*2</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, Bauteile, Bauteillagen, die Strompfade der LED-Ausgänge, die Löcher aller Bauteile und der Umriss sind dieselben wie bei der V2.8.6.

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>*1 JLCPCB veröffentlicht für 2 oz Kupfer keinen Mindestwert für den Ring eines Vias. Der breitere Ring ist eine Reserve und kein Nachweis für die Fertigung. 14 Vias behalten den Ring von 0,10 mm, weil ein breiterer Ring dem Nachbarkupfer zu nahe käme oder ein Stück einer Kupferfläche abtrennen würde.</sub><br>
<sub>*2 In der V2.8.6 bedeckt der Aufdruck je Lötfläche zwischen 0,004 mm² und 0,005 mm².</sub>

</details>

<details>
<summary><b>Änderungen gegenüber der V2.8.6: Anmerkungen</b></summary>

Schaltung, Bauteile, Bauteillagen, die Strompfade der LED-Ausgänge, die Löcher aller Bauteile und der Umriss sind dieselben wie bei der V2.8.6. Es gelten die [Änderungen der V2.8.6](../V2.8.6/README.md#deutsch) und der [V2.8.5](../V2.8.5/README.md#deutsch) einschließlich der elektronischen Sicherung in der 5-V-Versorgung und der Hinweise zu ihrem Betrieb. Die Platine hat 211 Bauteile.

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.7_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.7_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.7_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.7_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.7_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
