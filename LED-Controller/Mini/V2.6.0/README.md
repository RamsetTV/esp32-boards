<img src="../../../images/banner/led-controller-mini.jpg" width="100%" alt="LED-Controller Mini V2.6.0">

<a name="led-controller-mini-v26" id="led-controller-mini-v26"></a>

# LED-Controller Mini V2.6.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.6.0 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1). Date of the revision: 2026-11-26.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** [Details](#notes-on-this-revision)

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">2026‑11‑26</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Mini_V2.6.0_3d.png" alt="3D view of the LED-Controller Mini V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Mini V2.6.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Mini V2.6.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Mini V2.6.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Mini V2.6.0, seen from below, rendered from the Gerber files"></td>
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

**Note on manufacturing (2026-12-26): manufacturing this revision is not recommended.** Several copper areas that carry the supply only touch at their edges and do not overlap: between the main fuse F1 and the current measurement, at both LED outputs J12 and J13, and in the connection through FB2 to the 5 V converter U10. The areas probably merge during manufacturing, but this is not proven. Without these connections the LED outputs and the control electronics are not supplied from the supply input. This was found in the manufacturing data and has not been tested on a board. It is corrected in [V2.8.3](../V2.8.3/README.md).

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (12)</b></summary>

- **Three places with a small distance between a track and a solder pad.** The distance is 4.3 to 5.0 mil (0.11 to 0.13 mm) at U11 pin 3, Q1 pin 9 and U3 pin 14. This is above the manufacturer's minimum of 3.5 mil (0.09 mm), and the design rule check reports no error.
- **Name of the fuse holders in the placement file.** The fuse holders F1, F3 and F4 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.
- **Microphone module:** the two socket strips for the microphone have a row spacing of 7.62 mm. This spacing has not been verified on an INMP441 module.
- **Text on the bottom side:** the texts "Ausgang 1 - max. 5A" and "Ausgang 2 - max. 5A" each lie over four covered vias. The print can be slightly interrupted at these places.
- **Inductor L2:** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The fuses F3 and F4 of the outputs have a value of 7.5 A each. Each output is designed for a continuous current of 5 A, and both outputs together for 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1. The continuous current is then at most 4 A.
- **R47 and R48** (330 Ω in the data lines) do not protect the board if a data line touches the supply voltage of the LED strip. The voltage reaches the 5 V supply of the board through the protection device U15. U15 and other parts of the 5 V supply can be damaged. This is derived from the circuit, not tested. From V2.8.0 on, a protection stage protects the data outputs.
- **Temperature sensor:** the Mini uses the same sensor type as the Lite Dev (DS18B20U(MY), LCSC C22360666). On the Lite Dev V2.0.0, a sensor of this type reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. Whether every sensor of this type behaves in this way is not known.
- **Operation with 5 V:** at least about 4.6 V must arrive at the input of the board. With long, thin supply lines and a high current, the supply of the level shifter otherwise falls below 4.5 V.
- **Only USB connected:** the level shifter is then supplied and drives the data line of an LED strip that has no supply. The 330 Ω resistor limits the current to about 12 mA.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by CL31B475KBHNNNE (LCSC C51205) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

</details>

<a name="what-has-been-tested" id="what-has-been-tested"></a>

<details>
<summary><b>What has been checked on this revision</b></summary>

- Automatic checks of revision V2.6.0 (run on 2026-11-26): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (94 parts, no pin differences). A separate connection check found no open connection in the 56 nets that it checks (all nets except ground). There are no track ends without a connection.
- Not checked: the voltage drop in the power path at a supply of 5 V and the heating in an enclosure. The current-carrying capacity of the copper areas was not recalculated. Electromagnetic compatibility was not examined.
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

| Designator | V2.3.0 | V2.6.0 | Note |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |

</details>

<a name="changes-from-v25" id="changes-from-v25"></a>

## Changes from V2.5.0

- The microphone connectors are moved by 3.81 mm, so that a round microphone module no longer covers the pin header J11.

The open points and the limits of this revision are listed on this page: [Known issues](#known-issues).

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-mini-v26-1" id="led-controller-mini-v26-1"></a>

# LED-Controller Mini V2.6.0

Die V2.6.0 ist eine Fassung des [LED-Controllers Mini](../README.md#deutsch) mit aufgelötetem Modul ESP32-S3 (ESP32-S3-WROOM-1). Datum der Fassung: 26.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** [Einzelheiten](#hinweise-zu-dieser-fassung)

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.6.0</td><td align="center">26.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Mini_V2.6.0_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.6.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Mini V2.6.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Mini V2.6.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Mini V2.6.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Mini_V2.6.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Mini V2.6.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

**Hinweis zur Fertigung (26.12.2026): Die Fertigung dieser Fassung wird nicht empfohlen.** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten und überlappen nicht: zwischen der Hauptsicherung F1 und der Strommessung, an beiden LED-Ausgängen J12 und J13 und in der Verbindung über FB2 zum 5-V-Wandler U10. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen werden die LED-Ausgänge und die Steuerelektronik nicht aus dem Versorgungseingang versorgt. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Es ist in der [V2.8.3](../V2.8.3/README.md#deutsch) behoben.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (12)</b></summary>

- **Drei Stellen mit geringem Abstand zwischen einer Leiterbahn und einer Lötfläche.** Der Abstand beträgt 4,3 bis 5,0 mil (0,11 bis 0,13 mm) an U11 Pin 3, Q1 Pin 9 und U3 Pin 14. Das liegt über dem Mindestwert des Fertigers von 3,5 mil (0,09 mm), und die Prüfung der Entwurfsregeln meldet keinen Fehler.
- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1, F3 und F4 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.
- **Mikrofonmodul:** Die beiden Buchsenleisten für das Mikrofon haben einen Reihenabstand von 7,62 mm. Dieser Abstand ist nicht an einem INMP441-Modul überprüft.
- **Beschriftung auf der Unterseite:** Die Texte „Ausgang 1 - max. 5A“ und „Ausgang 2 - max. 5A“ liegen jeweils über vier abgedeckten Durchkontaktierungen. Der Druck kann an diesen Stellen leicht unterbrochen sein.
- **Spule L2:** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Die Sicherungen F3 und F4 der Ausgänge haben einen Wert von je 7,5 A. Jeder Ausgang ist für einen Dauerstrom von 5 A ausgelegt, beide Ausgänge zusammen für 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt. Der Dauerstrom beträgt dann höchstens 4 A.
- **R47 und R48** (330 Ω in den Datenleitungen) schützen die Platine nicht, wenn eine Datenleitung die Versorgungsspannung des LED-Streifens berührt. Die Spannung gelangt über den Schutzbaustein U15 in die 5-V-Versorgung der Platine. U15 und weitere Bauteile der 5-V-Versorgung können beschädigt werden. Das ist aus der Schaltung abgeleitet, nicht geprüft. Ab V2.8.0 schützt eine Schutzstufe die Datenausgänge.
- **Temperatursensor:** Der Mini verwendet denselben Sensortyp wie die Lite Dev (DS18B20U(MY), LCSC C22360666). Auf der Lite Dev V2.0.0 meldet ein Sensor dieses Typs eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Ob sich jeder Sensor dieses Typs so verhält, ist nicht bekannt.
- **Betrieb mit 5 V:** Am Eingang der Platine müssen mindestens etwa 4,6 V ankommen. Bei langen, dünnen Zuleitungen und hohem Strom sinkt die Versorgung des Pegelwandlers sonst unter 4,5 V.
- **Nur USB angeschlossen:** Der Pegelwandler ist dann versorgt und treibt die Datenleitung eines LED-Streifens, der keine Versorgung hat. Der Widerstand von 330 Ω begrenzt den Strom auf etwa 12 mA.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch CL31B475KBHNNNE (LCSC C51205) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

</details>

<a name="was-getestet-ist" id="was-getestet-ist"></a>

<details>
<summary><b>Was an dieser Fassung geprüft ist</b></summary>

- Automatische Prüfungen der Fassung V2.6.0 (ausgeführt am 26.11.2026): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (94 Bauteile, keine Abweichung bei den Anschlüssen). Eine eigene Verbindungsprüfung hat in den 56 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung.
- Nicht geprüft: der Spannungsabfall im Leistungsweg bei einer Versorgung mit 5 V und die Erwärmung in einem Gehäuse. Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Die elektromagnetische Verträglichkeit wurde nicht untersucht.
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

| Bezeichner | V2.3.0 | V2.6.0 | Hinweis |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | längere USB-C-Buchse eines anderen Typs; dieselben Netze, nur hat der alte Typ vier Pins (1 bis 4) an GND und der neue Typ einen Pin (1) |

</details>

<a name="änderungen-gegenüber-der-v25" id="änderungen-gegenüber-der-v25"></a>

## Änderungen gegenüber der V2.5.0

- Die Mikrofonanschlüsse sind um 3,81 mm versetzt, sodass ein rundes Mikrofonmodul die Stiftleiste J11 nicht mehr überdeckt.

Die offenen Punkte und die Grenzen dieser Fassung stehen auf dieser Seite: [Bekannte Fehler](#bekannte-fehler).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
