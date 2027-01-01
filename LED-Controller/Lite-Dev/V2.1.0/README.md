<img src="../../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev V2.1.0">

<a name="led-controller-lite-dev-v21" id="led-controller-lite-dev-v21"></a>

# LED-Controller Lite Dev V2.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.1.0 is a revision of the [LED-Controller Lite Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-08.

> [!WARNING]
> **Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite Dev with a plug-in ESP32 DevKit are not developed further and are not recommended for new builds. The successor is the [Lite](../../Lite/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.1.0</td><td align="center">2026‑11‑08</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d.png" alt="3D view of the LED-Controller Lite Dev V2.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Lite Dev V2.1.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Lite Dev V2.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Lite Dev V2.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Lite Dev V2.1.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

<details>
<summary><b>Full description</b></summary>

The text printed on the board, the schematic PDFs and the manufacturing files carry the earlier name "Light". The name of this variant is now Lite Dev.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (11)</b></summary>

- **U12 (LM66100) does not block reverse current** when the 12 to 24 V supply is switched off while the ESP32 is still connected to USB. USB must be disconnected before the supply is switched off. Corrected from V2.3.0.
- **The inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter. This is only relevant during an overload or a short circuit of the 5 V supply. Corrected from V2.3.0.
- **The diode D8** carries the complete current of the 5 V supply and becomes too hot at about 0.8 A. At most about 0.3 A may be taken additionally from J11 pin 6. The voltage at this pin is 4.7 to 4.9 V instead of 5.0 V. Corrected from V2.3.0.
- **Fan jumper JP3 in position 2–3:** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. JP3 stays in position 1–2. WLED controls a 4-pin fan through its PWM line. This result is derived from the schematic and was not measured. Corrected from V2.3.0.
- **The microphone connectors are too close to the ESP32 module.** A round INMP441 module (diameter 14 to 15 mm) would overlap the ESP32 module by 1.4 to 1.9 mm. This is calculated from the board data of V2.2.0 and V2.4.0. A photo of a board V2.0.0 shows the same arrangement. Remedy: the microphone module is mounted higher with an additional socket strip or connected with wires. Corrected from V2.5.0.
- **Temperature sensor:** the DS18B20-compatible sensor on the tested boards of V2.0.0 reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) do not protect the board if a data line touches the supply voltage of the LED strip. The voltage reaches the 5 V supply of the board through the protection device U15. U15 and other parts of the 5 V supply can be damaged. This is derived from the circuit, not tested.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The continuous total current is at most 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1. The continuous current is then at most 4 A.
- **Buck converter LMR36520 (U10):** the bootstrap capacitor C36, the VCC capacitor C35 and the feedback resistor R24 are connected through longer tracks than the layout guidelines of the datasheet specify. Measured in the manufacturing data of all revisions from V2.0.0 to V2.6.2, the tracks are 24 to 30 mm (C36, switch node), 12 mm (C35) and 19 to 20 mm (R24) long. On the [Lite](../../Lite/README.md) these parts are placed directly at the converter.
- **Name of the fuse holders in the placement file.** The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by CL31B475KBHNNNE (LCSC C51205) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured.

All values in this section are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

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

<a name="changes-from-v20" id="changes-from-v20"></a>

## Changes from V2.0.0

- The current measurement has separate measuring lines from the INA226 to the measuring resistor.
- The capacitor C34 (100 nF) is moved directly to the input of the 5 V converter U10.
- The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610) instead of XF-505P. Both types have the same pin pattern. In the placement file (CPL), the columns "Device" and "Footprint" still show the name XF-505P.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diode D8, the fan jumper JP3 and the position of the microphone connectors. Details: [Known issues](#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Lite-Dev_V2.1.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Lite-Dev_V2.1.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.1.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-lite-dev-v21-1" id="led-controller-lite-dev-v21-1"></a>

# LED-Controller Lite Dev V2.1.0

Die V2.1.0 ist eine Fassung des [LED-Controllers Lite Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 08.11.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite Dev mit gestecktem ESP32 DevKit werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Lite](../../Lite/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.1.0</td><td align="center">08.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Lite Dev V2.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Lite Dev V2.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Lite Dev V2.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Lite-Dev_V2.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Lite Dev V2.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

<details>
<summary><b>Vollständige Beschreibung</b></summary>

Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien tragen den früheren Namen „Light“. Der Name dieser Variante lautet jetzt Lite Dev.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (11)</b></summary>

- **U12 (LM66100) sperrt keinen Rückstrom**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während der ESP32 noch mit USB verbunden ist. Vor dem Abschalten der Versorgung muss USB getrennt werden. Ab V2.3.0 korrigiert.
- **Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers. Das ist nur bei Überlast oder bei einem Kurzschluss der 5-V-Versorgung von Bedeutung. Ab V2.3.0 korrigiert.
- **Über die Diode D8** fließt der gesamte Strom der 5-V-Versorgung. Sie wird bei etwa 0,8 A zu heiß. An J11 Pin 6 dürfen höchstens etwa 0,3 A zusätzlich entnommen werden. Die Spannung an diesem Pin beträgt 4,7 bis 4,9 V statt 5,0 V. Ab V2.3.0 korrigiert.
- **Lüfter-Jumper JP3 in Stellung 2–3:** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 bleibt in Stellung 1–2. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Dieses Ergebnis ist aus dem Schaltplan hergeleitet und wurde nicht gemessen. Ab V2.3.0 korrigiert.
- **Die Mikrofonanschlüsse liegen zu nah am ESP32-Modul.** Ein rundes INMP441-Modul (Durchmesser 14 bis 15 mm) würde das ESP32-Modul um 1,4 bis 1,9 mm überdecken. Das ist aus den Platinendaten der V2.2.0 und der V2.4.0 berechnet. Ein Foto einer Platine V2.0.0 zeigt dieselbe Anordnung. Abhilfe: Das Mikrofonmodul wird mit einer zusätzlichen Buchsenleiste höher gesetzt oder mit Leitungen angeschlossen. Ab V2.5.0 korrigiert.
- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den getesteten Platinen der V2.0.0 meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) schützen die Platine nicht, wenn eine Datenleitung die Versorgungsspannung des LED-Streifens berührt. Die Spannung gelangt über den Schutzbaustein U15 in die 5-V-Versorgung der Platine. U15 und weitere Bauteile der 5-V-Versorgung können beschädigt werden. Das ist aus der Schaltung abgeleitet, nicht geprüft.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Der dauerhafte Gesamtstrom beträgt höchstens 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt. Der Dauerstrom beträgt dann höchstens 4 A.
- **Schaltregler LMR36520 (U10):** Der Bootstrap-Kondensator C36, der VCC-Kondensator C35 und der Rückführwiderstand R24 sind über längere Leitungswege angeschlossen, als die Layoutvorgabe des Datenblatts verlangt. In den Fertigungsdaten aller Fassungen von V2.0.0 bis V2.6.2 gemessen, sind die Wege 24 bis 30 mm (C36, Schaltknoten), 12 mm (C35) und 19 bis 20 mm (R24) lang. Beim [Lite](../../Lite/README.md#deutsch) sitzen diese Bauteile direkt am Schaltregler.
- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch CL31B475KBHNNNE (LCSC C51205) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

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

<a name="änderungen-gegenüber-der-v20" id="änderungen-gegenüber-der-v20"></a>

## Änderungen gegenüber der V2.0.0

- Die Strommessung hat eigene Messleitungen vom INA226 zum Messwiderstand.
- Der Kondensator C34 (100 nF) ist direkt an den Eingang des 5-V-Wandlers U10 versetzt.
- Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610) statt XF-505P. Beide Typen haben dasselbe Anschlussbild. In der Bestückungsdatei (CPL) zeigen die Spalten „Device“ und „Footprint“ weiterhin den Namen XF-505P.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Diode D8, den Lüfter-Jumper JP3 und die Lage der Mikrofonanschlüsse. Einzelheiten: [Bekannte Fehler](#bekannte-fehler).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Lite-Dev_V2.1.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite-Dev_V2.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Lite-Dev_V2.1.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite-Dev_V2.1.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
