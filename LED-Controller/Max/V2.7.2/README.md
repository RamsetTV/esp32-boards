<img src="../../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max V2.7.2">

# LED-Controller Max V2.7.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.2 is a revision of the [LED-Controller Max](../README.md). It is based on [V2.7.1](../V2.7.1/README.md). Date of the revision: 2026-12-21.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Newer revision: [V2.7.3](../V2.7.3/README.md).** [Details](#notes-on-this-revision)
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.2</td><td align="center">2026‑12‑21</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.2_3d.png" alt="3D view of the LED-Controller Max V2.7.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_3d_top.png" width="100%" alt="Top side of the LED-Controller Max V2.7.2, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max V2.7.2, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_top.png" width="100%" alt="Top side of the bare board LED-Controller Max V2.7.2, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max V2.7.2, seen from below, rendered from the Gerber files"></td>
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

**Newer revision: [V2.7.3](../V2.7.3/README.md).** It contains a diode with lower losses in the USB supply. On V2.7.2 no device should be connected to pin 6 of J11 while the board is supplied over USB only, because the diode D12 then has no thermal reserve. The firmware of this folder does not limit the measured current and does not react to a stopped fan. The firmware of V2.7.3 limits the current to 8 A in total and 4 A per group, monitors the fan and also fits V2.7.2 (same pins). The current revision is [V2.7.4](../V2.7.4/README.md).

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
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ✅ | | |
| Firmware built <sub><sup>*4</sup></sub> | ⚠️ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 The DC socket is still open: its current and voltage ratings (5 A, 24 V) are given only in the distributor data, not in the manufacturer drawing. All other parts were checked on the final state without deviation.</sub><br>
<sub>*2 All messages of the check have been evaluated; none of them requires a change to the board.</sub><br>
<sub>*3 Calculated for V2.7.1 and carried over; the influence of the changes is only estimated.</sub><br>
<sub>*4 Image of V2.7.1; the pin assignment of V2.7.2 is the same.</sub>

</details>
<!-- /checks -->

## Currents

Current limits as in [V2.7.1](../V2.7.1/README.md#currents): each group of four outputs at most 4 A continuous with a fuse of 5 A (F1, F1b; not 15 A), in total at most 8 A, with and without a fan (a higher value printed on the board does not apply), pin 6 of J11 at most 0.3 A, DC socket J2 4 A continuous (its fuse F11 has 5 A). The values apply to 2 oz copper on all layers. They are calculated and have not been measured. With a group fuse of 15 A, a continuous overload that does not yet open the fuse heats the input connector, the transistors Q1 and Q1b and the output terminals above their limits (calculated, not measured).

## Technical data

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the changes listed above. The pin assignment is the same as in V2.7.1. It is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8.

<details>
<summary><b>Technical data: Notes</b></summary>

The technical data of [V2.7.1](../V2.7.1/README.md#technical-data) apply, with the changes listed above. The pin assignment is the same as in V2.7.1. It is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8. For this reason the module must have quad PSRAM (N8R2); a module with octal PSRAM (for example N8R8) does not fit this board.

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

- The revision has not been tested in hardware. This includes the firmware, the Ethernet connection, the protection stage and the entry into the download mode.
- Isolation of the network cable: the pins 9 and 10 of the RJ45 socket J22 are connected to the cable side inside the socket. On the board they are not used, but other copper is only about 0.64 mm away on all layers. By calculation, the isolation of 1500 V between network cable and board that the socket is specified for needs about 1.4 mm. The board therefore does not reach this value. The distance is taken from the Gerber files, not measured on a board. This is corrected in [V2.7.6](../V2.7.6/README.md).
- The board size of 100 × 100 mm is the largest size in the lowest price class of JLCPCB.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter, the turn-on of the reverse-polarity protection, the crosstalk into the microphone and the temperatures of the board at the current limits. Without a cable at J20 the voltage at VBUS falls to 0 V within a few milliseconds.
- One fuse holder should be test-fitted before soldering.
- The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.

</details>

## Changes from V2.7.1

- The footprint of the fuse holders F1, F1b and F3 to F11 has slots 0.60 mm wide instead of 0.50 mm. The hole positions are unchanged. The printed frame follows the real body of the holder, so the holder fits the frame in one direction only. The part stays the XF-506P. <sub><sup>*1</sup></sub>
- The rear slots of the USB-C socket J20 are now 1.40 mm long, as in the land pattern of the manufacturer.
- A resistor of 1 kΩ (R136) discharges the VBUS pin of the USB-C socket when no cable is plugged in.
- All traces run at 0°, 45° or 90°.
- Most empty copper areas are filled: additional ground areas on the inner layer under the module, additional vias on the outer layers. <sub><sup>*2</sup></sub>
- A current note "5V 0.3A" is printed next to pin 6 of J11.
- Several small parts moved by up to 0.7 mm to keep the assembly spacing of the manufacturer. The terminal blocks J16 to J19 moved by 0.05 mm.
- Lettering on the board: "MAX V2.7.2".

<details>
<summary><b>Notes *1 to *2</b></summary>

<sub>*1 Holder body 14.80 × 4.80 mm after the datasheet of the XF-506P (LCSC C492610); the pin row lies 2.75 mm from one long edge and 2.05 mm from the other. The side with the bracket marks is the wide side of the holder. Turned by 180°, the holder stands over the frame and can touch a neighbouring part.</sub><br>
<sub>*2 The board has 393 ground vias (V2.7.1: 360). Counted on the Gerber files of this revision.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max_V2.7.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.2_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max_V2.7.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.2_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Max_V2.7.2_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings, patches and ready-made firmware images (copy of V2.7.1, same pins) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max V2.7.2

Die V2.7.2 ist eine Fassung des [LED-Controllers Max](../README.md#deutsch). Sie baut auf der [V2.7.1](../V2.7.1/README.md#deutsch) auf. Datum der Fassung: 21.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Neuere Fassung: [V2.7.3](../V2.7.3/README.md#deutsch).** [Einzelheiten](#hinweise-zu-dieser-fassung)
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.2</td><td align="center">21.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.2_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.2" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max V2.7.2, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max V2.7.2, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max V2.7.2, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.2_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max V2.7.2, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Neuere Fassung: [V2.7.3](../V2.7.3/README.md#deutsch).** Sie enthält eine Diode mit geringeren Verlusten in der USB-Versorgung. Bei der V2.7.2 sollte kein Gerät an Pin 6 von J11 angeschlossen sein, solange die Platine nur über USB versorgt wird, weil die Diode D12 dann keine Wärmereserve hat. Die Firmware dieses Ordners begrenzt den gemessenen Strom nicht und reagiert nicht auf einen stehenden Lüfter. Die Firmware der V2.7.3 begrenzt den Strom auf 8 A insgesamt und 4 A je Gruppe, überwacht den Lüfter und passt auch zur V2.7.2 (gleiche Pins). Die aktuelle Fassung ist die [V2.7.4](../V2.7.4/README.md#deutsch).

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
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ✅ | | |
| Firmware erstellt <sub><sup>*4</sup></sub> | ⚠️ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Die DC-Buchse ist offen: Strom und Spannung (5 A, 24 V) stehen nur in den Händlerdaten, nicht in der Herstellerzeichnung. Alle übrigen Teile sind am Endstand ohne Abweichung geprüft.</sub><br>
<sub>*2 Alle Meldungen der Prüfung sind bewertet; keine erfordert eine Änderung der Platine.</sub><br>
<sub>*3 Gerechnet für die V2.7.1 und übernommen; der Einfluss der Änderungen ist nur abgeschätzt.</sub><br>
<sub>*4 Image der V2.7.1; die Pinbelegung der V2.7.2 ist gleich.</sub>

</details>
<!-- /checks -->

## Ströme

Stromgrenzen wie bei der [V2.7.1](../V2.7.1/README.md#deutsch): jede Gruppe aus vier Ausgängen höchstens 4 A Dauerstrom mit einer Sicherung mit 5 A (F1, F1b; nicht 15 A), insgesamt höchstens 8 A, mit und ohne Lüfter (ein höherer Aufdruck auf der Platine gilt nicht), Pin 6 von J11 höchstens 0,3 A, DC-Buchse J2 4 A dauerhaft (ihre Sicherung F11 hat 5 A). Die Werte gelten für 2 oz Kupfer auf allen Lagen. Sie sind gerechnet und nicht gemessen. Mit Gruppensicherungen von 15 A erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, die Transistoren Q1 und Q1b und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen).

## Technische Daten

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den oben genannten Änderungen. Die Pin-Belegung ist dieselbe wie in der V2.7.1. Sie ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Es gelten die technischen Daten der [V2.7.1](../V2.7.1/README.md#deutsch) mit den oben genannten Änderungen. Die Pin-Belegung ist dieselbe wie in der V2.7.1. Sie ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8. Das Modul muss deshalb Quad-PSRAM haben (N8R2); ein Modul mit Octal-PSRAM (zum Beispiel N8R8) passt nicht zu dieser Platine.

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

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Ethernet-Verbindung, die Schutzstufe und den Wechsel in den Download-Modus.
- Isolation des Netzwerkkabels: Die Stifte 9 und 10 der RJ45-Buchse J22 sind in der Buchse mit der Kabelseite verbunden. Auf der Platine sind sie nicht benutzt, anderes Kupfer liegt aber auf allen Lagen nur etwa 0,64 mm entfernt. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine, für die die Buchse angegeben ist, sind rechnerisch etwa 1,4 mm nötig. Die Platine erreicht diesen Wert deshalb nicht. Der Abstand stammt aus den Gerber-Dateien, nicht aus einer Messung an einer Platine. Das ist in der [V2.7.6](../V2.7.6/README.md#deutsch) berichtigt.
- Die Größe von 100 × 100 mm ist die größte Größe in der günstigsten Preisklasse von JLCPCB.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter, das Einschalten des Verpolschutzes, das Übersprechen ins Mikrofon und die Temperaturen der Platine an den Stromgrenzen. Ohne Kabel an J20 fällt die Spannung an VBUS innerhalb weniger Millisekunden auf 0 V.
- Ein Sicherungshalter sollte vor dem Löten probegesteckt werden.
- Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.

</details>

## Änderungen gegenüber der V2.7.1

- Der Footprint der Sicherungshalter F1, F1b und F3 bis F11 hat 0,60 mm breite Schlitze statt 0,50 mm. Die Lochlage bleibt gleich. Der aufgedruckte Rahmen folgt dem echten Körper des Halters; der Halter passt deshalb nur in einer Richtung in den Rahmen. Das Teil bleibt der XF-506P. <sub><sup>*1</sup></sub>
- Die hinteren Schlitze der USB-C-Buchse J20 sind jetzt 1,40 mm lang, wie im Landmuster des Herstellers.
- Ein Widerstand von 1 kΩ (R136) entlädt den VBUS-Anschluss der USB-C-Buchse, wenn kein Kabel steckt.
- Alle Leiterbahnen verlaufen unter 0°, 45° oder 90°.
- Die meisten leeren Kupferflächen sind gefüllt: zusätzliche Masseflächen auf der Innenlage unter dem Modul, zusätzliche Vias auf den Außenlagen. <sub><sup>*2</sup></sub>
- Neben Pin 6 von J11 steht die Stromangabe „5V 0.3A“.
- Mehrere kleine Bauteile sind um bis zu 0,7 mm verschoben, damit der Bestückungsabstand des Herstellers eingehalten ist. Die Klemmen J16 bis J19 sind um 0,05 mm verschoben.
- Beschriftung auf der Platine: „MAX V2.7.2“.

<details>
<summary><b>Anmerkungen *1 bis *2</b></summary>

<sub>*1 Körper des Halters 14,80 × 4,80 mm nach dem Datenblatt des XF-506P (LCSC C492610); die Stiftreihe liegt 2,75 mm von der einen und 2,05 mm von der anderen Längskante. Die Seite mit den Klammermarken ist die breite Seite des Halters. Um 180° gedreht steht der Halter über den Rahmen hinaus und kann ein Nachbarteil berühren.</sub><br>
<sub>*2 Die Platine hat 393 Masse-Vias (V2.7.1: 360). Gezählt an den Gerber-Dateien dieser Fassung.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max_V2.7.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.2_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max_V2.7.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.2_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Max_V2.7.2_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen, Patches und fertige Firmware-Images (Kopie der V2.7.1, gleiche Pins) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
