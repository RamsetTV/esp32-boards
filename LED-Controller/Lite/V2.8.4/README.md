<img src="../../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite V2.8.4">

# LED-Controller Lite V2.8.4

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.4 is a revision of the [LED-Controller Lite](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1-N8R2). It is based on [V2.8.3](../V2.8.3/README.md). Date of the revision: 2026-12-23.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V2.8.5](../V2.8.5/README.md).** It adds an electronic fuse in the 5 V supply. In V2.8.4 a single fault of the voltage regulator U10 can raise the 5 V supply to the supply voltage of the board and destroy the parts connected to it (derived from the circuit, not tested).
>
> **Note on the current measurement (2026-12-24): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.4</td><td align="center">2026‑12‑23</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.4_3d.png" alt="3D view of the LED-Controller Lite V2.8.4" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite V2.8.4, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite V2.8.4, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite V2.8.4, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite V2.8.4, seen from below, rendered from the Gerber files"></td>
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

**Note on the current measurement (2026-12-24): manufacturing this revision is not recommended.** One measuring line of the current measurement (from the measuring resistor RS1 to U5) runs for about 5 mm at a distance of only 0.05 mm beside the supply copper of the same net. Such a narrow gap cannot be manufactured reliably. Where it closes, the displayed current and power are up to about 12 to 17 % too high (calculated, not measured). The current limit of the firmware then already acts at about 6.8 to 7.1 A instead of 8 A. The current paths and the fuses are not affected. The fault is corrected in [V2.8.5](../V2.8.5/README.md). The design rule check does not report it, because it does not check distances within the same net.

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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *5</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The parts are the same as in V2.8.2 and were checked there; the new diodes D5 to D8 are the same part as D13 to D16. The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked without deviation.</sub><br>
<sub>*2 Checked with the Gerber files of V2.8.2. Since then the four diodes D5 to D8 with their traces and the printed text have changed. Not passed: the gap at the measuring line, see the note below.</sub><br>
<sub>*3 Calculated for V2.8.2, not measured; the current paths are the same: 8 A in total and 5 A per output in a closed enclosure with 45 °C air inside.</sub><br>
<sub>*4 Checked with the data of V2.8.1; outline, mounting holes and connectors of V2.8.4 are the same, and the new diodes D5 to D8 are about 1 mm high.</sub><br>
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

- The revision has not been tested in hardware. This includes the firmware, the protection stage and the entry into the download mode.
- The level shifter SN74AHCT540PWR had a limited stock at LCSC at the time of the design.
- The inductor L2 (Coilcraft XAL5050-103MEC) and the ESP32-S3 module each have a single source.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter and the turn-on of the reverse-polarity protection.
- The enclosure is the one of V2.8.1 (outline, mounting holes and connectors are unchanged; the parts added since then are at most 1.8 mm high). It is in [`enclosure/`](enclosure/README.md) as a copy. It is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

## Changes from V2.8.3

- Each status LED of the outputs (LED8 to LED11) has its own blocking diode (D5 to D8, 1N4148WS). <sub><sup>*1</sup></sub>
- The firmware monitors the fan and limits the total current, see "Ratings".
- All text printed on the board uses the freely licensed font Fira Sans Condensed (SIL Open Font License 1.1) in upper case letters. <sub><sup>*2</sup></sub>
- The new revision number is printed on the board.

All other parts, the current paths, the holes and the outline are the same as in V2.8.3. The [changes of V2.8.3](../V2.8.3/README.md#changes-from-v282) apply. The board has 200 parts (V2.8.3: 196).

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>*1 Up to V2.8.3 the cathodes of these LEDs are connected directly. If the status LEDs are switched off and one output has no voltage (for example with its fuse removed), the LED of this output receives a reverse voltage above its limit of 5 V; the current is at most 0.8 mA (calculated). The Mini (from V2.8.0) and the Max already have such diodes.</sub><br>
<sub>*2 In the files of earlier revisions the designators contain letter outlines of a font that is not freely licensed. Font size 59 mil, some labels are smaller. The designators LED8, LED9 and LED10 are moved.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Lite_V2.8.4_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.4_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Lite_V2.8.4_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.4_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Lite_V2.8.4_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite V2.8.4

Die V2.8.4 ist eine Fassung des [LED-Controllers Lite](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1-N8R2). Sie baut auf der [V2.8.3](../V2.8.3/README.md#deutsch) auf. Datum der Fassung: 23.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V2.8.5](../V2.8.5/README.md#deutsch).** Sie enthält zusätzlich eine elektronische Sicherung in der 5-V-Versorgung. Bei der V2.8.4 kann ein einzelner Fehler des Spannungsreglers U10 die 5-V-Versorgung auf die Versorgungsspannung der Platine anheben und die angeschlossenen Teile zerstören (aus der Schaltung abgeleitet, nicht getestet).
>
> **Hinweis zur Strommessung (24.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.4</td><td align="center">23.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Lite_V2.8.4_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.4" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite V2.8.4, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite V2.8.4, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite V2.8.4, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite_V2.8.4_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite V2.8.4, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Strommessung (24.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Eine Messleitung der Strommessung (vom Messwiderstand RS1 zu U5) läuft auf rund 5 mm Länge mit nur 0,05 mm Abstand neben dem Versorgungskupfer desselben Netzes. Ein so schmaler Spalt lässt sich nicht zuverlässig fertigen. Wo er sich schließt, werden Strom und Leistung bis zu etwa 12 bis 17 % zu hoch angezeigt (gerechnet, nicht gemessen). Die Strombegrenzung der Firmware greift dann schon bei etwa 6,8 bis 7,1 A statt bei 8 A. Die Strompfade und die Sicherungen sind nicht betroffen. Der Fehler ist in der [V2.8.5](../V2.8.5/README.md#deutsch) behoben. Die Regelprüfung meldet ihn nicht, weil sie Abstände innerhalb desselben Netzes nicht prüft.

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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt <sub><sup>*5</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *5</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die Bauteile sind dieselben wie bei der V2.8.2 und dort geprüft; die neuen Dioden D5 bis D8 sind das gleiche Teil wie D13 bis D16. Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind ohne Abweichung geprüft.</sub><br>
<sub>*2 Geprüft mit den Gerber-Dateien der V2.8.2. Seither sind die vier Dioden D5 bis D8 mit ihren Bahnen und der Aufdruck geändert. Nicht bestanden: der Spalt an der Messleitung, siehe Hinweis unten.</sub><br>
<sub>*3 Gerechnet für die V2.8.2, nicht gemessen; die Strompfade sind gleich: 8 A gesamt und 5 A je Ausgang im geschlossenen Gehäuse bei 45 °C Innenluft.</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.1; Umriss, Befestigungslöcher und Anschlüsse der V2.8.4 sind gleich, und die neuen Dioden D5 bis D8 sind etwa 1 mm hoch.</sub><br>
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

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Schutzstufe und den Wechsel in den Download-Modus.
- Der Pegelwandler SN74AHCT540PWR hatte zur Zeit des Entwurfs bei LCSC einen begrenzten Bestand.
- Die Spule L2 (Coilcraft XAL5050-103MEC) und das ESP32-S3-Modul haben je nur eine Bezugsquelle.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter und das Einschalten des Verpolschutzes.
- Das Gehäuse ist das der V2.8.1 (Umriss, Befestigungslöcher und Anschlüsse sind unverändert; die seither neuen Bauteile sind höchstens 1,8 mm hoch). Es liegt als Kopie in [`enclosure/`](enclosure/README.md#deutsch). Es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

## Änderungen gegenüber der V2.8.3

- Jede Kontroll-LED der Ausgänge (LED8 bis LED11) hat eine eigene Sperrdiode (D5 bis D8, 1N4148WS). <sub><sup>*1</sup></sub>
- Die Firmware überwacht den Lüfter und begrenzt den Gesamtstrom, siehe „Belastbarkeit“.
- Der gesamte Aufdruck verwendet die frei lizenzierte Schrift Fira Sans Condensed (SIL Open Font License 1.1) in Großbuchstaben. <sub><sup>*2</sup></sub>
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Alle übrigen Bauteile, die Strompfade, die Bohrungen und der Umriss sind dieselben wie bei der V2.8.3. Es gelten die [Änderungen der V2.8.3](../V2.8.3/README.md#deutsch). Die Platine hat 200 Bauteile (V2.8.3: 196).

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>*1 Bis zur V2.8.3 sind die Kathoden dieser LEDs unmittelbar verbunden. Sind die Kontroll-LEDs ausgeschaltet und ist ein Ausgang spannungslos (zum Beispiel bei gezogener Sicherung), liegt an der LED dieses Ausgangs eine Sperrspannung über ihrer Grenze von 5 V; der Strom beträgt höchstens 0,8 mA (gerechnet). Der Mini (ab V2.8.0) und die Max haben solche Dioden bereits.</sub><br>
<sub>*2 In den Dateien der früheren Fassungen enthalten die Bezeichner Buchstabenumrisse einer Schrift, die nicht frei lizenziert ist. Schriftgröße 59 mil, einige Beschriftungen sind kleiner. Die Bezeichner LED8, LED9 und LED10 sind versetzt.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Lite_V2.8.4_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.8.4_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Lite_V2.8.4_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.8.4_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Lite_V2.8.4_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
