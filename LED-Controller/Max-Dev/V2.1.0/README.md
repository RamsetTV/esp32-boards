<img src="../../../images/banner/led-controller-max-dev.jpg" width="100%" alt="LED-Controller Max Dev V2.1.0">

<a name="led-controller-max-dev-v21" id="led-controller-max-dev-v21"></a>

# LED-Controller Max Dev V2.1.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.1.0 is a revision of the [LED-Controller Max Dev](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-08.

> [!WARNING]
> **The 5 V outputs carry less current than printed on the board.** The thermal pad of the 5 V converter U6 is poorly connected to the ground copper. According to a calculation, U6 can become too hot under load. This has been calculated, not measured. [Details](#known-issues)
>
> **Status: design, discontinued.** The information on this page describes the design. The automatic checks do not prove that the board works. The Max Dev with a plug-in ESP32 DevKit is not developed further and is not recommended for new builds. The successor is the [Max](../../Max/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.1.0</td><td align="center">2026‑11‑08</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d.png" alt="3D view of the LED-Controller Max Dev V2.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d_top.png" width="100%" alt="Top side of the LED-Controller Max Dev V2.1.0, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max Dev V2.1.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_top.png" width="100%" alt="Top side of the bare board LED-Controller Max Dev V2.1.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max Dev V2.1.0, seen from below, rendered from the Gerber files"></td>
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

The title printed on the board reads "LED Controller V2.1"; the schematic PDFs carry the earlier name "Max". The name of this variant is now Max Dev.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*Top side (left) and bottom side (right, seen from below), rendered in the same way.*

*Top side (left) and bottom side (right, seen from below) of the bare board, rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<a name="known-issues" id="known-issues"></a>

<details>
<summary><b>Known issues and limits of this revision (15)</b></summary>

- **Current of the 5 V outputs:** for the outputs 5 to 8 together, at most 2.5 A at a supply voltage of 12 V and at most 1 A at higher voltages up to 24 V, with an air temperature at the board of up to 45 °C. The 4 A printed on the board does not apply. The thermal pad of the converter U6 is connected to the ground copper only through one via and a short, narrow piece of copper, so its heat is not carried away well enough. At 24 V and 4 A, U6 would exceed 160 °C according to the calculation and switch off; the datasheet recommends at most 125 °C. This limit concerns only the internal supply, not an external 5 V supply at the terminal J4. Calculated, not measured.
- **Total current printed on the board:** the 12 A printed next to the outputs 1 to 4 does not apply. At most 6 A in total apply to the whole board (calculated, not measured).
- **Status LEDs switched off with SW1:** the LEDs LED7 to LED15 have no blocking diodes. When the slide switch SW1 switches the status LEDs off, LED7 and LED12 to LED15 receive up to about 17 V in reverse direction at a supply voltage of 24 V. At an output without a fuse, the LED of this output receives up to about 22 V. The datasheets allow 5 V, so the LEDs can be damaged. When SW1 is in the position “AN” (on), this does not occur. Calculated, not measured.
- **U12 (LM66100) does not block reverse current** when the 12 to 24 V supply is switched off while the ESP32 DevKit is still connected to USB. USB must be disconnected before the supply is switched off. Corrected from V2.2.0.
- **The inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter U10, which supplies the ESP32 module and the logic. This is only relevant during an overload or a short circuit of this supply. Corrected from V2.2.0.
- **The diodes D8 and D9** are of the type B5819W. D8 carries the complete current of the 5 V supply from U10 (ESP32 module, level shifter, fan connector J10 and pin 6 of J11). D9 carries the same current when the board is supplied only through the external 5 V input J4. A B5819W becomes too hot at about 0.8 A. Corrected from V2.2.0 (PMEG4030ER for 3 A).
- **Fan jumper JP3 in position 2–3:** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. JP3 stays in position 1–2. WLED controls a 4-pin fan through its PWM line. Corrected from V2.2.0.
- **Position of the microphone connectors:** a round INMP441 module with a diameter of 15 mm protrudes 0.39 mm over the top edge of the board and covers the outline of the infrared receiver U16 by 1.45 mm in the plan view. According to the heights in the datasheets, the module does not touch the receiver. Corrected from V2.5.0.
- **Input for USB-C Power Delivery:** the controller U3 (CH224Q) requests 20 V when the jumper JP1 is open and 12 V when JP1 is closed, as printed on the board. 20 V does not match the usual strip voltages: it is too low for 24 V strips and too high for 12 V strips. The outputs 1 to 4 carry the input voltage, so a 12 V strip at these outputs receives 20 V when JP1 is open. Not every USB-C power supply offers 12 V. The input is removed in V2.6.0.
- **Copper areas of the 5 V supply without overlap:** between the transistor Q8 and the measuring resistor RS2, the copper areas only touch at their edges in two places, on the top and on the bottom layer. The areas probably merge during manufacturing, but this is not proven. Without these connections the whole current of the 5 V outputs flows through a thin trace, which can become too hot. This was found in the manufacturing data and has not been tested on a board. The successor [Max](../../Max/README.md) does not have this fault.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has the following value: 7.5 A with the XT60 connector J1 (a higher value printed on the board does not apply), 5 A or less with the DC socket J2. At most 6 A in total (calculated, not measured). Through the DC socket J2: 4 A continuous. With a fuse of 15 A in F1, a continuous overload that does not yet open the fuse heats the input connector, the transistor Q1 and the output terminals above their limits (calculated, not measured). External 5 V supply at the terminal J4: 6 A continuous with a fuse of 7.5 A in F2 (higher values printed on the board do not apply; calculated, not measured).
- **Name of the fuse holders in the placement file:** the fuse holders are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.
- **Input capacitors of the 5 V converter at 24 V:** C32, C33 and C34 together have an effective capacitance of only about 2.8 µF at 24 V. The datasheet of U10 asks for at least 4.7 µF, and for 220 nF instead of 100 nF at C34. At 12 V about 6.9 µF are effective, which is sufficient. If the board is ordered with assembly, C32 and C33 can be replaced in the parts list by CL31B475KBHNNNE (LCSC C51205) and C34 by CL10B224KB8NNNC (LCSC C64705). The footprints stay the same, and about 4.7 µF are then effective at 24 V. Calculated, not measured.
- **Input capacitors of U6:** C13, C14 and C15 are connected to the input pin of U6 through long traces (C13 and C14 about 23 mm, C15 about 5.5 mm). The datasheet asks for them to be placed as close as possible. The absolute limit of this pin is 42 V, for at most 400 ms 45 V. At 24 V and 4 A, the calculated voltage peaks are between about 30 and 62 V, at 12 V and 4 A between about 16 and 45 V. The value depends on the switching speed of U6, which the datasheet does not state. Calculated, not measured.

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

<a name="changes-from-the-first-state-v20" id="changes-from-the-first-state-v20"></a>

## Changes from the first state (V2.0.0)

- The two INA226 have separate measuring lines to their measuring resistors: U5 to RS1 and U9 to RS2.
- The capacitor C34 (100 nF) sits directly at the input of the 5 V converter U10.

The first state V2.0.0 is not published.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diodes D8 and D9, the fan jumper JP3, the position of the microphone connectors and the input for USB-C Power Delivery.

<details>
<summary><b>Changes from the first state (V2.0.0): Notes</b></summary>

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diodes D8 and D9, the fan jumper JP3, the position of the microphone connectors and the input for USB-C Power Delivery. Details: [Known issues](#known-issues).

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Max-Dev_V2.1.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.1.0_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Max-Dev_V2.1.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.1.0_schematic_overview_A3.pdf)). The PDFs are in German. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="led-controller-max-dev-v21-1" id="led-controller-max-dev-v21-1"></a>

# LED-Controller Max Dev V2.1.0

Die V2.1.0 ist eine Fassung des [LED-Controllers Max Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC (38 Pins). Datum der Fassung: 08.11.2026.

> **⚠️ Warnung**
>
> **Die 5-V-Ausgänge liefern weniger Strom als aufgedruckt.** Das Wärmepad des 5-V-Wandlers U6 ist schlecht mit der Massefläche verbunden. Nach der Rechnung kann U6 unter Last zu heiß werden. Das ist gerechnet, nicht gemessen. [Einzelheiten](#bekannte-fehler)
>
> **Status: Entwurf, eingestellt.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Max Dev mit gestecktem ESP32 DevKit wird nicht weiterentwickelt und für Neubauten nicht empfohlen. Der Nachfolger ist die [Max](../../Max/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.1.0</td><td align="center">08.11.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a></td></tr>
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

<img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d.png" alt="3D-Ansicht des LED-Controllers Max Dev V2.1.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max Dev V2.1.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max Dev V2.1.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max Dev V2.1.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max-Dev_V2.1.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max Dev V2.1.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Der Titel auf der Platine lautet „LED Controller V2.1“; die Schaltplan-PDF tragen den früheren Namen „Max“. Der Name dieser Variante lautet jetzt Max Dev.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen), auf dieselbe Weise gerendert.*

*Oberseite (links) und Unterseite (rechts, von unten gesehen) der unbestückten Platine, erzeugt aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/). Bauteile sind nicht dargestellt.*

</details>

<a name="bekannte-fehler" id="bekannte-fehler"></a>

<details>
<summary><b>Bekannte Fehler und Grenzen dieser Fassung (15)</b></summary>

- **Strom der 5-V-Ausgänge:** Für die Ausgänge 5 bis 8 gelten zusammen höchstens 2,5 A bei 12 V Versorgungsspannung und höchstens 1 A bei höheren Spannungen bis 24 V, bei einer Lufttemperatur an der Platine bis 45 °C. Die aufgedruckten 4 A gelten nicht. Das Wärmepad des Wandlers U6 ist nur über eine Durchkontaktierung und ein kurzes, schmales Kupferstück mit der Massefläche verbunden und gibt seine Wärme deshalb zu schlecht ab. Bei 24 V und 4 A würde U6 nach der Rechnung 160 °C überschreiten und abschalten; das Datenblatt empfiehlt höchstens 125 °C. Diese Grenze betrifft nur die interne Versorgung, nicht eine externe 5-V-Versorgung an der Klemme J4. Gerechnet, nicht gemessen.
- **Aufgedruckter Gesamtstrom:** Die aufgedruckten 12 A an den Ausgängen 1 bis 4 gelten nicht. Für die gesamte Platine gelten höchstens 6 A (gerechnet, nicht gemessen).
- **Status-LEDs mit SW1 ausgeschaltet:** Die LEDs LED7 bis LED15 haben keine Sperrdioden. Schaltet der Schiebeschalter SW1 die Status-LEDs aus, bekommen LED7 und LED12 bis LED15 bei 24 V Versorgungsspannung bis etwa 17 V in Sperrrichtung. An einem Ausgang ohne Sicherung bekommt die LED dieses Ausgangs bis etwa 22 V. Die Datenblätter erlauben 5 V, die LEDs können also beschädigt werden. Steht SW1 auf „AN“, tritt das nicht auf. Gerechnet, nicht gemessen.
- **U12 (LM66100) sperrt keinen Rückstrom**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während das ESP32 DevKit noch mit USB verbunden ist. Vor dem Abschalten der Versorgung muss USB getrennt werden. Ab V2.2.0 korrigiert.
- **Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers U10, der das ESP32-Modul und die Logik versorgt. Das ist nur bei Überlast oder bei einem Kurzschluss dieser Versorgung von Bedeutung. Ab V2.2.0 korrigiert.
- **Die Dioden D8 und D9** sind vom Typ B5819W. Über D8 fließt der gesamte Strom der 5-V-Versorgung aus U10 (ESP32-Modul, Pegelwandler, Lüfteranschluss J10 und Pin 6 von J11). Über D9 fließt derselbe Strom, wenn die Platine nur über den externen 5-V-Eingang J4 versorgt wird. Eine B5819W wird bei etwa 0,8 A zu heiß. Ab V2.2.0 korrigiert (PMEG4030ER für 3 A).
- **Lüfter-Jumper JP3 in Stellung 2–3:** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 bleibt in Stellung 1–2. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Ab V2.2.0 korrigiert.
- **Lage der Mikrofonanschlüsse:** Ein rundes INMP441-Modul mit 15 mm Durchmesser ragt 0,39 mm über die obere Platinenkante und überdeckt in der Draufsicht den Umriss des Infrarot-Empfängers U16 um 1,45 mm. Nach den Höhen in den Datenblättern berührt das Modul den Empfänger nicht. Ab V2.5.0 korrigiert.
- **Eingang für USB-C Power Delivery:** Der Baustein U3 (CH224Q) fordert bei offenem Jumper JP1 20 V und bei geschlossenem JP1 12 V an, wie auf der Platine aufgedruckt. 20 V passen zu keiner üblichen Streifenspannung: zu wenig für 24-V-Streifen und zu viel für 12-V-Streifen. Die Ausgänge 1 bis 4 führen die Eingangsspannung; ein 12-V-Streifen an diesen Ausgängen erhält bei offenem JP1 20 V. Nicht jedes USB-C-Netzteil bietet 12 V an. Der Eingang entfällt in der V2.6.0.
- **Kupferflächen der 5-V-Versorgung ohne Überlappung:** Zwischen dem Transistor Q8 und dem Messwiderstand RS2 berühren sich die Kupferflächen an zwei Stellen nur an ihren Kanten, oben und unten. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen fließt der gesamte Strom der 5-V-Ausgänge über eine dünne Leiterbahn, die zu heiß werden kann. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Der Nachfolger [Max](../../Max/README.md#deutsch) hat diesen Fehler nicht.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat folgenden Wert: 7,5 A am XT60-Anschluss J1 (ein höherer Aufdruck auf der Platine gilt nicht), höchstens 5 A an der DC-Buchse J2. Insgesamt höchstens 6 A (gerechnet, nicht gemessen). Über die DC-Buchse J2: 4 A dauerhaft. Mit 15 A in F1 erwärmt eine dauernde Überlast, bei der die Sicherung noch nicht öffnet, den Eingangsstecker, den Transistor Q1 und die Ausgangsklemmen über ihre Grenzwerte (gerechnet, nicht gemessen). Externe 5-V-Versorgung an der Klemme J4: 6 A dauerhaft mit einer Sicherung von 7,5 A in F2 (höhere Aufdrucke auf der Platine gelten nicht; gerechnet, nicht gemessen).
- **Name der Sicherungshalter in der Bestückungsdatei:** Die Sicherungshalter sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.
- **Eingangskondensatoren des 5-V-Wandlers bei 24 V:** C32, C33 und C34 haben bei 24 V zusammen nur etwa 2,8 µF wirksame Kapazität. Das Datenblatt von U10 verlangt mindestens 4,7 µF und an C34 220 nF statt 100 nF. Bei 12 V sind etwa 6,9 µF wirksam, das reicht aus. Wird die Platine bestückt bestellt, lassen sich in der Stückliste C32 und C33 durch CL31B475KBHNNNE (LCSC C51205) und C34 durch CL10B224KB8NNNC (LCSC C64705) ersetzen. Die Bauformen bleiben gleich, und bei 24 V sind dann etwa 4,7 µF wirksam. Gerechnet, nicht gemessen.
- **Eingangskondensatoren von U6:** C13, C14 und C15 sind über lange Leiterbahnen mit dem Eingang von U6 verbunden (C13 und C14 etwa 23 mm, C15 etwa 5,5 mm). Das Datenblatt verlangt sie so nah wie möglich. Die absolute Grenze dieses Anschlusses ist 42 V, für höchstens 400 ms 45 V. Bei 24 V und 4 A liegen die gerechneten Spannungsspitzen zwischen etwa 30 und 62 V, bei 12 V und 4 A zwischen etwa 16 und 45 V. Der Wert hängt von der Schaltgeschwindigkeit von U6 ab, die das Datenblatt nicht nennt. Gerechnet, nicht gemessen.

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

<a name="änderungen-gegenüber-dem-ersten-stand-v20" id="änderungen-gegenüber-dem-ersten-stand-v20"></a>

## Änderungen gegenüber dem ersten Stand (V2.0.0)

- Die beiden INA226 haben eigene Messleitungen zu ihren Messwiderständen: U5 zu RS1 und U9 zu RS2.
- Der Kondensator C34 (100 nF) sitzt direkt am Eingang des 5-V-Wandlers U10.

Der erste Stand V2.0.0 ist nicht veröffentlicht.

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Dioden D8 und D9, den Lüfter-Jumper JP3, die Lage der Mikrofonanschlüsse und den Eingang für USB-C Power Delivery.

<details>
<summary><b>Änderungen gegenüber dem ersten Stand (V2.0.0): Anmerkungen</b></summary>

Bekannte Fehler dieser Fassung, die in einer späteren Fassung korrigiert sind, betreffen U12 (LM66100), die Spule L2, die Dioden D8 und D9, den Lüfter-Jumper JP3, die Lage der Mikrofonanschlüsse und den Eingang für USB-C Power Delivery. Einzelheiten: [Bekannte Fehler](#bekannte-fehler).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Max-Dev_V2.1.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max-Dev_V2.1.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Max-Dev_V2.1.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Max-Dev_V2.1.0_schematic_overview_A3.pdf)). Die PDF sind in deutscher Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md#deutsch) |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |

</details>
