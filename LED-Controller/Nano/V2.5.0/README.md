<img src="../../../images/banner/led-controller-nano.jpg" width="100%" alt="LED-Controller Nano V2.5.0">

<a name="led-controller-nano-v25" id="led-controller-nano-v25"></a>

# LED-Controller Nano V2.5.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.5.0 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.5.0</td><td align="center">2026‑11‑22</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.5.0_3d.png" alt="3D view of the LED-Controller Nano V2.5.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Nano V2.5.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Nano V2.5.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Nano V2.5.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Nano V2.5.0, seen from below, rendered from the Gerber files"></td>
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

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (9)</b></summary>

- **USB and the supply voltage of the LED strip must not be connected at the same time.** If the step-down converter U2 fails with a short circuit, the supply voltage reaches the USB data lines and can damage the connected computer (derived from the circuit, not tested).
- **Capacitor C7 is very close to U2.** The distance between the two parts is about 0.3 mm. The distance between their solder pads is 19.5 mil (0.5 mm). This is not a fault, but it leaves little room for soldering by hand.
- **Name of U2 in the placement file.** The step-down converter U2 is the LMR51610YDBVR. The BOM and the schematic PDFs name this part. In the column "Device" of the placement file (CPL), U2 still has the name TPS560430XDBVR. This is the part of the first state of 2026-11-09. Both parts have the same pin assignment.
- **Inductor L1:** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.
- **Fuse:** the fuse holder F1 is made for blade fuses of the type Mini. A fuse of 4 A is used. The DC socket is the only input. It is designed for 5 A according to its part number (DC-005K-5A-2.0). Its datasheet does not state a current value.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **Operation with 5 V:** with a 5 V power supply, the level shifter receives about 4.5 V. This is the lower limit of its supply range (4.5 to 5.5 V).
- **No buffer capacitor:** the board has no electrolytic capacitor at the input. For a long LED strip, a capacitor of 470 to 1000 µF is recommended directly at the start of the strip.
- **Connecting to a 24 V supply that is already switched on:** when the plug is inserted, the voltage behind the diode D2 can rise for a short time above 45 V, the limit of the 5 V regulator U3. At 24 V, insert the plug first and then switch on the supply, or fit an aluminium electrolytic capacitor of 470 µF (at least 35 V) at the start of the strip, with a cable of at most 0.5 m from the board and with the fuse F1 inserted. A 12 V supply is not affected. Calculated, not measured.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

</details>

<a name="what-has-been-tested" id="what-has-been-tested"></a>

<details>
<summary><b>What has been checked on this revision</b></summary>

- Automatic checks of revision V2.5.0 (last run on 2026-11-23): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (43 parts, 150 pins). A separate connection check found no open connection in the 24 nets that it checks (all nets except ground). There are no track ends without a connection, no vias in solder pads and no copper in the antenna zone.
- The pin assignment of the integrated circuits and of the ESP32-C3 module was compared with the datasheets of the manufacturers on 2026-11-23. No wiring error was found.
- Not checked: the current-carrying capacity of the copper areas was not recalculated. Heating and electromagnetic compatibility were not examined.
- These checks do not prove that the board works.

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ❌ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ❌ | Firmware test | ❌ |
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3.0](../V2.3.0/README.md), with the parts of another type listed below. Apart from the connections of these parts, the netlist in the manufacturing data agrees with that of V2.3.0. Schematic of V2.3.0: [`../V2.3.0/schematic/`](../V2.3.0/schematic/)

| Designator | V2.3.0 | V2.5.0 | Note |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |

</details>

<a name="changes-from-v24" id="changes-from-v24"></a>

## Changes from V2.4.0

- The onboard USB-C socket J3 is longer (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall.

The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-nano-v25-1" id="led-controller-nano-v25-1"></a>

# LED-Controller Nano V2.5.0

Die V2.5.0 ist eine Fassung des [LED-Controllers Nano](../README.md#deutsch) mit aufgelötetem Modul ESP32-C3 (ESP32-C3-MINI-1). Datum der Fassung: 22.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.5.0</td><td align="center">22.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../../images/LED-Controller-Nano_V2.5.0_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.5.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Nano V2.5.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Nano V2.5.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Nano V2.5.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Nano_V2.5.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Nano V2.5.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (9)</b></summary>

- **USB und die Versorgungsspannung des LED-Streifens dürfen nicht gleichzeitig angeschlossen sein.** Fällt der Abwärtswandler U2 mit einem Kurzschluss aus, liegt die Versorgungsspannung an den USB-Datenleitungen und kann den angeschlossenen Computer beschädigen (aus der Schaltung hergeleitet, nicht getestet).
- **Der Kondensator C7 liegt sehr nah an U2.** Der Abstand zwischen den beiden Bauteilen beträgt etwa 0,3 mm. Der Abstand zwischen ihren Lötflächen beträgt 19,5 mil (0,5 mm). Das ist kein Fehler, lässt aber wenig Platz für das Löten von Hand.
- **Name von U2 in der Bestückungsdatei.** Der Abwärtswandler U2 ist der LMR51610YDBVR. Die BOM und die Schaltplan-PDFs nennen dieses Bauteil. In der Spalte „Device“ der Bestückungsdatei (CPL) trägt U2 noch den Namen TPS560430XDBVR. Das ist das Bauteil des ersten Stands vom 09.11.2026. Beide Bauteile haben dieselbe Anschlussbelegung.
- **Spule L1:** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.
- **Sicherung:** Der Sicherungshalter F1 ist für Flachsicherungen des Typs Mini ausgelegt. Es wird eine Sicherung mit 4 A eingesetzt. Die DC-Buchse ist der einzige Eingang. Sie ist laut ihrer Typenbezeichnung für 5 A ausgelegt (DC-005K-5A-2.0). Ihr Datenblatt nennt keinen Stromwert.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Sicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Betrieb mit 5 V:** Mit einem 5-V-Netzteil erhält der Pegelwandler etwa 4,5 V. Das ist die untere Grenze seines Versorgungsbereichs (4,5 bis 5,5 V).
- **Kein Pufferkondensator:** Die Platine hat keinen Elektrolytkondensator am Eingang. Für einen langen LED-Streifen wird ein Kondensator von 470 bis 1000 µF direkt am Anfang des Streifens empfohlen.
- **Anschließen an ein schon eingeschaltetes 24-V-Netzteil:** Beim Einstecken kann die Spannung hinter der Diode D2 kurz über 45 V steigen, die Grenze des 5-V-Reglers U3. Bei 24 V zuerst einstecken und danach das Netzteil einschalten, oder einen Aluminium-Elektrolytkondensator von 470 µF (mindestens 35 V) am Anfang des Streifens einsetzen, mit höchstens 0,5 m Leitung ab der Platine und mit eingesetzter Sicherung F1. Ein 12-V-Netzteil ist nicht betroffen. Gerechnet, nicht gemessen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

</details>

<a name="was-getestet-ist" id="was-getestet-ist"></a>

<details>
<summary><b>Was an dieser Fassung geprüft ist</b></summary>

- Automatische Prüfungen der Fassung V2.5.0 (zuletzt am 23.11.2026 ausgeführt): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (43 Bauteile, 150 Anschlüsse). Eine eigene Verbindungsprüfung hat in den 24 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung, keine Durchkontaktierungen in Lötflächen und kein Kupfer in der Antennenzone.
- Die Anschlussbelegung der integrierten Schaltungen und des ESP32-C3-Moduls wurde am 23.11.2026 mit den Datenblättern der Hersteller verglichen. Dabei wurde kein Verdrahtungsfehler gefunden.
- Nicht geprüft: Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Erwärmung und elektromagnetische Verträglichkeit wurden nicht untersucht.
- Diese Prüfungen beweisen nicht, dass die Platine funktioniert.

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ❌ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ❌ | Firmwaretest | ❌ |
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Diese Fassung hat keinen eigenen Schaltplan als PDF. Die Schaltung ist dieselbe wie in der [V2.3.0](../V2.3.0/README.md#deutsch), mit den unten genannten Bauteilen eines anderen Typs. Abgesehen von den Anschlüssen dieser Bauteile stimmt die Netzliste in den Fertigungsdaten mit der der V2.3.0 überein. Schaltplan der V2.3.0: [`../V2.3.0/schematic/`](../V2.3.0/schematic/)

| Bezeichner | V2.3.0 | V2.5.0 | Hinweis |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |

</details>

<a name="änderungen-gegenüber-der-v24" id="änderungen-gegenüber-der-v24"></a>

## Änderungen gegenüber der V2.4.0

- Die Onboard-USB-C-Buchse J3 ist länger (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist.

Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
