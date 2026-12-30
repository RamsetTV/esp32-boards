<img src="../../images/banner/led-controller-lite-dev.jpg" width="100%" alt="LED-Controller Lite Dev">

# LED-Controller Lite Dev

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Lite Dev controls up to four addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32 DevKitC module (38 pins) is a plug-in module on socket strips. The board measures the supply voltage, the current and the temperature.

> [!WARNING]
> **Do not build this board any more. The current version is the [Lite](../Lite/README.md).** [Details](#more-about-this-variant)
>
> **Prototype, work in progress.** Only revision V2.0.0 is verified in hardware (partly). V2.0.0 has faults. They are listed below and are corrected in the newer revisions. All newer revisions have the status design and have not been tested in hardware.
>
> **Discontinued.** The Lite Dev with a plug-in ESP32 DevKit is replaced by the [Lite](../Lite/README.md). The Lite has a soldered ESP32-S3 module with an onboard USB-C port, a switching regulator for the 3.3 V supply, a 12 V supply for the fan and status LEDs that the firmware can dim. [Details](#more-about-this-variant)

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.2/README.md">V2.6.2</a></td><td align="center">2026‑12‑29</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.6.2/schematic/">Schematic</a> · <a href="V2.6.2/manufacturing/README.md">Manufacturing data</a> · <a href="V2.6.2/firmware/README.md">Firmware</a> · <a href="V2.6.2/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/LED-Controller-Lite-Dev_V2.6.2_3d.png" alt="3D view of the LED-Controller Lite Dev V2.6.2" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

Until 2026-11-25 the name of the board was "Light", and until 2026-12-10 it was "Lite". Since 2026-12-10 the addition "Dev" marks the variant with a plug-in ESP32 DevKit; the variant with a soldered ESP32-S3 module is the [Lite](../Lite/README.md) (formerly "Lite S3"). Older files, the schematics, the manufacturing data and the text printed on the board still use the earlier names: "Light" up to V2.4.0 and "Lite" on V2.5.0.

> **⚠️ Do not build this board any more. The current version is the [Lite](../Lite/README.md).** The last revision of the Lite Dev is [V2.6.2](V2.6.2/README.md). It corrects the faults that checks found in V2.6.0 and V2.6.1: poorly connected thermal pads of the voltage regulators, wrong solder pads at the measuring resistor and a track too close to a pad of U5. The older revisions have not been checked for these faults.

**Discontinued.** The Lite Dev with a plug-in ESP32 DevKit is replaced by the [Lite](../Lite/README.md). The Lite has a soldered ESP32-S3 module with an onboard USB-C port, a switching regulator for the 3.3 V supply, a 12 V supply for the fan and status LEDs that the firmware can dim. The revisions V2.0.0 to V2.6.2 stay online, but they are not recommended for new builds.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.6.2 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Features

| Feature | |
|---|:---:|
| Wi-Fi <sub><sup>*1</sup></sub> | ✅ |
| Outputs for addressable LED strips <sub><sup>*2</sup></sub> | ✅ |
| Voltage, current and power measurement <sub><sup>*3</sup></sub> | ✅ |
| Temperature sensor | ✅ |
| Fan connector <sub><sup>*4</sup></sub> | ✅ |
| Microphone connector <sub><sup>*5</sup></sub> | ✅ |
| Motion sensor connector <sub><sup>*6</sup></sub> | ✅ |
| Infrared receiver | ✅ |
| Push button | ✅ |
| Expansion header <sub><sup>*7</sup></sub> | ✅ |
| Status LEDs that can be switched off <sub><sup>*8</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*9</sup></sub> | ✅ |

Not available: Data outputs protected against overvoltage · Bluetooth (\*10) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery (\*11).

<details>
<summary><b>Notes *1 to *11</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the plug-in ESP32 DevKitC.</sub><br>
<sub>*2 Four outputs, each with its own blade fuse (type Mini); the data lines are driven by a level shifter with a 330 Ω protective resistor in each line.</sub><br>
<sub>*3 Supply voltage and total current at the input, measured with a measuring resistor and a measuring circuit that also reports the power; on V2.0.0 the displayed current is too high (see "Known Issues", V2.0.0).</sub><br>
<sub>*4 Fan connector with PWM speed control and speed signal.</sub><br>
<sub>*5 Socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11.</sub><br>
<sub>*7 Pin header J11 with I2C, one GPIO, 3.3 V and 5 V.</sub><br>
<sub>*8 The slide switch SW1 switches the status LEDs on or off; the firmware does not dim them.</sub><br>
<sub>*9 XT60 connector and DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5), both with reverse polarity protection; with the DC socket a fuse of 5 A or less is used in F1. The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.</sub><br>
<sub>*10 The ESP32 module has Bluetooth; WLED does not use it.</sub><br>
<sub>*11 The USB port of the DevKit is used for firmware updates only; it does not supply the board.</sub>

</details>

Board size: 94 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Lite, Max, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

Revision V2.6.0 is named V2.6 on the board, in the schematics and in older links; the same applies to V2.0.0 to V2.5.0.

| Revision | Date | &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Available here | Changes |
|---|---|---|---|---|
| [**V2.0.0**](V2.0.0/README.md) | 2026‑11‑02 | <img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images, enclosure | first revision; see "Known issues of V2.0.0" |
| [V2.1.0](V2.1.0/README.md) | 2026‑11‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware settings and firmware images, enclosure | current measurement: separate measuring lines from the INA226 to the measuring resistor; capacitor C34 moved directly to the input of the 5 V converter U10; fuse holders XF-506P instead of XF-505P |
| [V2.2.0](V2.2.0/README.md) | 2026‑11‑18 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware settings and firmware images, enclosure | larger text printed on the board; outputs also labelled on the bottom side |
| [V2.3.0](V2.3.0/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware settings and firmware images, enclosure | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current; Schottky diode D8 for 3 A (PMEG4030ER); diode D11 in the speed signal line of the fan; fuse values printed for both inputs; in the manufacturing data in this repository, the XT60 connector and the DC socket are already at the positions of V2.4.0 |
| [V2.4.0](V2.4.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware settings and firmware images, enclosure | XT60 connector and DC socket moved outward, so that their front faces are nearly level with the outer side of the enclosure wall (0.15 mm behind it, already contained in the manufacturing data of V2.3.0 in this repository) |
| [V2.5.0](V2.5.0/README.md) | 2026‑11‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware settings and firmware images, enclosure | microphone connectors and fan connector moved away from the ESP32 module, so that a round microphone module fits next to the module |
| [V2.6.0](V2.6.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure, schematic; assembly drawing (coming soon) | larger copper-free zone below the antenna, also for a DevKitC with the wide module; footprint of the push button SW2 with the pins 3 and 4 at GND; larger pads at the DC socket J2; text printed on the board in English |
| [V2.6.1](V2.6.1/README.md) | 2026‑12‑28 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure, schematic | thermal pads of the regulators U10 and U11 connected over an area, solder pads and measuring lines of the measuring resistor RS1 according to the datasheet; values printed on the board: 6 A in total, main fuse 7.5 A |
| [V2.6.2](V2.6.2/README.md) | 2026‑12‑29 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (openings enclose the connectors; fits V2.5.0 to V2.6.2), schematic | last revision; larger distance between the 3.3 V track and the pad at U5, no print in the solder mask opening at U17; circuit, parts and firmware as in V2.6.1 |
| [Lite V2.7.0](../Lite/V2.7.0/README.md) | 2026‑12‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | see the page [Lite](../Lite/README.md) | successor with a soldered ESP32-S3 module instead of the plug-in DevKit; newest revision: [V2.8.8](../Lite/V2.8.8/README.md) |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

The revisions V2.0.0 to V2.6.2 with a plug-in ESP32 DevKit are discontinued and replaced by the [Lite](../Lite/README.md). They are not developed further and are not recommended for new builds.

## Known Issues

<a name="v20" id="v20"></a><a name="v200" id="v200"></a>

<details>
<summary><b>V2.0.0 (11)</b></summary>

Faults that are corrected in a later revision:

- **The current measurement shows values that are too high.** The INA226 has no separate measuring lines to the measuring resistor. For this reason a part of the copper track is included in the measurement. One board was compared with a multimeter. On this board a resistor value of 1.66 mΩ instead of 1.0 mΩ corrects the displayed value. Other boards can need a different value, and the displayed value changes by a few percent with the temperature. Corrected from V2.1.0.
- **U12 (LM66100) does not block reverse current** when the 12 to 24 V supply is switched off while the ESP32 is still connected to USB. USB must be disconnected before the supply is switched off. Corrected from V2.3.0.
- **The inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter. This is only relevant during an overload or a short circuit of the 5 V supply. Corrected from V2.3.0.
- **The diode D8** carries the complete current of the 5 V supply and becomes too hot at about 0.8 A. At most about 0.3 A may be taken additionally from J11 pin 6. The voltage at this pin is 4.7 to 4.9 V instead of 5.0 V. Corrected from V2.3.0.
- **Fan jumper JP3 in position 2–3:** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. JP3 stays in position 1–2. WLED controls a 4-pin fan through its PWM line. This result is derived from the schematic and was not measured. Corrected from V2.3.0.
- **The microphone connectors are too close to the ESP32 module.** A round INMP441 module (diameter 14 to 15 mm) would overlap the ESP32 module by 1.4 to 1.9 mm. This is calculated from the board data of V2.2.0 and V2.4.0. A photo of a board V2.0.0 shows the same arrangement. Remedy: the microphone module is mounted higher with an additional socket strip or connected with wires. Corrected from V2.5.0.

Limits that apply to all revisions:

- **Temperature sensor:** the DS18B20-compatible sensor on the tested boards of V2.0.0 reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **R47 to R50** (330 Ω in the data lines) are protective resistors. If a data line touches the supply voltage, the resistor is destroyed and the other parts remain intact. The resistor must then be replaced.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The continuous total current is at most 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1.
- **Buck converter LMR36520 (U10):** the bootstrap capacitor C36, the VCC capacitor C35 and the feedback resistor R24 are connected through longer tracks than the layout guidelines of the datasheet specify. Measured in the manufacturing data of all revisions from V2.0.0 to V2.6.2, the tracks are 24 to 30 mm (C36, switch node), 12 mm (C35) and 19 to 20 mm (R24) long. On the [Lite](../Lite/README.md) these parts are placed directly at the converter.

With the exception of the current measurement, all values above are calculated from the schematic and the datasheets. They were not measured on the board.

Note on the revisions V2.1.0 to V2.5.0:

- **Name of the fuse holders in the placement file.** The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.

</details>

<a name="what-has-been-tested-on-v20" id="what-has-been-tested-on-v20"></a>

## What has been tested on V2.0.0

- The revision has been operated with WLED 16.0.1 and one 24 V LED strip at output 1.
- The current measurement was compared with a multimeter at two operating points (see above).
- The temperature sensor works with the firmware patch.
- The base, the flat lid and the plug of the enclosure for V2.0.0 were printed in ASA. They fit the board.
- No test results have been recorded yet for outputs 2 to 4, the fan connector, the microphone connector and the connector for the motion sensor.

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The ready-made firmware images are distributed under the GPLv3; the file `THIRD_PARTY_NOTICES.md` next to the images lists the components, their licences and the source code. Each `firmware` folder also contains two ready-made firmware images: one for the first installation through USB and one for updates through the WLED web interface. They have been compiled and have not been installed on a board yet. Details are in the README of each `firmware` folder.

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The manufacturing data of V2.0.0 are the files from which the tested boards were manufactured. They contain two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro: the CPL lists all 126 parts, the BOM the 104 surface-mounted parts. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their BOM and CPL list the 105 parts for the assembly by the manufacturer: the 104 surface-mounted parts and the XT60 connector J1.
- The manufacturing data of the revisions with the status design are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The documents are currently in German.
- The 3D-printed enclosure is in the folder [`enclosure/`](enclosure/).
- The technical documentation in the folder [`docs/`](docs/) describes revision V2.3.0 (design). It is written in German.
- Soldering and commissioning guide: (coming soon)

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite Dev

Der LED-Controller Lite Dev steuert bis zu vier adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../Lite/README.md#deutsch).** [Einzelheiten](#weiteres-zu-dieser-variante)
>
> **Prototyp, Work in Progress.** Nur die Fassung V2.0.0 ist in Hardware geprüft (teilweise). Die V2.0.0 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.
>
> **Eingestellt.** Die Lite Dev mit gestecktem ESP32 DevKit wird durch die [Lite](../Lite/README.md#deutsch) ersetzt. Die Lite hat ein aufgelötetes ESP32-S3-Modul mit Onboard-USB-C-Anschluss, einen Schaltregler für die 3,3-V-Versorgung, eine 12-V-Versorgung für den Lüfter und Status-LEDs, die die Firmware dimmen kann. [Einzelheiten](#weiteres-zu-dieser-variante)

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.2/README.md#deutsch">V2.6.2</a></td><td align="center">29.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.6.2/schematic/">Schaltplan</a> · <a href="V2.6.2/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.6.2/firmware/README.md#deutsch">Firmware</a> · <a href="V2.6.2/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/LED-Controller-Lite-Dev_V2.6.2_3d.png" alt="3D-Ansicht des LED-Controllers Lite Dev V2.6.2" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Bis zum 25.11.2026 hieß die Platine „Light“, bis zum 10.12.2026 „Lite“. Seit dem 10.12.2026 kennzeichnet der Zusatz „Dev“ die Variante mit gestecktem ESP32 DevKit; die Variante mit aufgelötetem ESP32-S3-Modul ist die [Lite](../Lite/README.md#deutsch) (früher „Lite S3“). Ältere Dateien, die Schaltpläne, die Fertigungsdaten und der Aufdruck auf der Platine verwenden noch die früheren Namen: „Light“ bis V2.4.0 und „Lite“ auf der V2.5.0.

> **⚠️ Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Lite](../Lite/README.md#deutsch).** Die letzte Fassung der Lite Dev ist die [V2.6.2](V2.6.2/README.md#deutsch). Sie berichtigt die Fehler, die Prüfungen an der V2.6.0 und der V2.6.1 gefunden haben: schlecht angebundene Wärmepads der Spannungsregler, falsche Lötpads am Messwiderstand und eine Bahn zu nah an einem Pad von U5. Die älteren Fassungen sind auf diese Fehler nicht geprüft.

**Eingestellt.** Die Lite Dev mit gestecktem ESP32 DevKit wird durch die [Lite](../Lite/README.md#deutsch) ersetzt. Die Lite hat ein aufgelötetes ESP32-S3-Modul mit Onboard-USB-C-Anschluss, einen Schaltregler für die 3,3-V-Versorgung, eine 12-V-Versorgung für den Lüfter und Status-LEDs, die die Firmware dimmen kann. Die Fassungen V2.0.0 bis V2.6.2 bleiben online, werden aber für Neubauten nicht empfohlen.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.6.2 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| WLAN <sub><sup>*1</sup></sub> | ✅ |
| Ausgänge für adressierbare LED-Streifen <sub><sup>*2</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*3</sup></sub> | ✅ |
| Temperatursensor | ✅ |
| Lüfteranschluss <sub><sup>*4</sup></sub> | ✅ |
| Mikrofonanschluss <sub><sup>*5</sup></sub> | ✅ |
| Anschluss für Bewegungsmelder <sub><sup>*6</sup></sub> | ✅ |
| Infrarot-Empfänger | ✅ |
| Taster | ✅ |
| Erweiterungsanschluss <sub><sup>*7</sup></sub> | ✅ |
| Abschaltbare Status-LEDs <sub><sup>*8</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*9</sup></sub> | ✅ |

Nicht vorhanden: Datenausgänge gegen Überspannung geschützt · Bluetooth (\*10) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery (\*11).

<details>
<summary><b>Anmerkungen *1 bis *11</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das gesteckte ESP32 DevKitC.</sub><br>
<sub>*2 Vier Ausgänge, jeder mit eigener Flachsicherung (Typ Mini); die Datenleitungen werden über einen Pegelwandler getrieben, mit einem Schutzwiderstand von 330 Ω in jeder Leitung.</sub><br>
<sub>*3 Versorgungsspannung und Gesamtstrom am Eingang, gemessen mit einem Messwiderstand und einer Messschaltung, die auch die Leistung meldet; bei der V2.0.0 ist der angezeigte Strom zu hoch (siehe „Bekannte Fehler“, V2.0.0).</sub><br>
<sub>*4 Lüfteranschluss mit PWM-Drehzahlregelung und Drehzahlsignal.</sub><br>
<sub>*5 Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*7 Stiftleiste J11 mit I2C, einem GPIO, 3,3 V und 5 V.</sub><br>
<sub>*8 Der Schiebeschalter SW1 schaltet die Status-LEDs ein oder aus; die Firmware dimmt sie nicht.</sub><br>
<sub>*9 XT60-Anschluss und DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5), beide mit Verpolungsschutz; bei Versorgung über die DC-Buchse wird in F1 eine Sicherung mit 5 A oder weniger verwendet. Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.</sub><br>
<sub>*10 Das ESP32-Modul hat Bluetooth; WLED nutzt es nicht.</sub><br>
<sub>*11 Der USB-Anschluss des DevKits dient nur für Firmware-Updates; er versorgt die Platine nicht.</sub>

</details>

Größe der Platine: 94 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Lite, Max, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

Die Fassung V2.6.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.6 bezeichnet; das gilt entsprechend für die Fassungen V2.0.0 bis V2.5.0.

| Fassung | Datum | &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [**V2.0.0**](V2.0.0/README.md#deutsch) | 02.11.2026 | <img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images, Gehäuse | erste Fassung; siehe „Bekannte Fehler der V2.0.0“ |
| [V2.1.0](V2.1.0/README.md#deutsch) | 08.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Strommessung: eigene Messleitungen vom INA226 zum Messwiderstand; Kondensator C34 direkt an den Eingang des 5-V-Wandlers U10 versetzt; Sicherungshalter XF-506P statt XF-505P |
| [V2.2.0](V2.2.0/README.md#deutsch) | 18.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | größere Beschriftung auf der Platine; Ausgänge zusätzlich auf der Unterseite beschriftet |
| [V2.3.0](V2.3.0/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom; Schottky-Diode D8 für 3 A (PMEG4030ER); Diode D11 in der Leitung des Drehzahlsignals des Lüfters; Sicherungswerte für beide Eingänge aufgedruckt; in den Fertigungsdaten in diesem Repository liegen XT60-Anschluss und DC-Buchse bereits an den Stellen der V2.4.0 |
| [V2.4.0](V2.4.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | XT60-Anschluss und DC-Buchse nach außen versetzt, sodass ihre Vorderseiten nahezu bündig mit der Außenseite der Gehäusewand sind (0,15 mm dahinter, bereits in den Fertigungsdaten der V2.3.0 in diesem Repository enthalten) |
| [V2.5.0](V2.5.0/README.md#deutsch) | 26.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Mikrofonanschlüsse und Lüfteranschluss vom ESP32-Modul weg versetzt, sodass ein rundes Mikrofonmodul neben das Modul passt |
| [V2.6.0](V2.6.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan; Bestückungsplan (folgt) | größere kupferfreie Zone unter der Antenne, auch für ein DevKitC mit dem breiten Modul; Footprint des Tasters SW2 mit den Pins 3 und 4 an GND; größere Pads an der DC-Buchse J2; Aufdruck auf der Platine englisch |
| [V2.6.1](V2.6.1/README.md#deutsch) | 28.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan | Wärmepads der Regler U10 und U11 flächig angebunden, Lötpads und Messleitungen des Messwiderstands RS1 nach Datenblatt; Werte auf der Platine: 6 A gesamt, Hauptsicherung 7,5 A |
| [V2.6.2](V2.6.2/README.md#deutsch) | 29.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (Öffnungen umschließen die Anschlüsse; passt auf V2.5.0 bis V2.6.2), Schaltplan | letzte Fassung; größerer Abstand zwischen der 3,3-V-Bahn und dem Pad an U5, kein Aufdruck in der Lötstopp-Öffnung an U17; Schaltung, Bauteile und Firmware wie bei der V2.6.1 |
| [Lite V2.7.0](../Lite/V2.7.0/README.md#deutsch) | 08.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | siehe die Seite [Lite](../Lite/README.md#deutsch) | Nachfolger mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits; neueste Fassung: [V2.8.8](../Lite/V2.8.8/README.md#deutsch) |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Fassungen V2.0.0 bis V2.6.2 mit gestecktem ESP32 DevKit sind eingestellt und werden durch die [Lite](../Lite/README.md#deutsch) ersetzt. Sie werden nicht weiterentwickelt und für Neubauten nicht empfohlen.

## Bekannte Fehler

<a name="v20-1" id="v20-1"></a><a name="v200-1" id="v200-1"></a>

<details>
<summary><b>V2.0.0 (11)</b></summary>

Fehler, die in einer späteren Fassung korrigiert sind:

- **Die Strommessung zeigt zu hohe Werte an.** Der INA226 hat keine eigenen Messleitungen zum Messwiderstand. Deshalb wird ein Teil der Leiterbahn mitgemessen. Eine Platine wurde mit einem Multimeter verglichen. Bei dieser Platine korrigiert ein Widerstandswert von 1,66 mΩ anstelle von 1,0 mΩ den angezeigten Wert. Andere Platinen können einen anderen Wert benötigen, und der angezeigte Wert ändert sich mit der Temperatur um einige Prozent. Ab V2.1.0 korrigiert.
- **U12 (LM66100) sperrt keinen Rückstrom**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während der ESP32 noch mit USB verbunden ist. Vor dem Abschalten der Versorgung muss USB getrennt werden. Ab V2.3.0 korrigiert.
- **Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers. Das ist nur bei Überlast oder bei einem Kurzschluss der 5-V-Versorgung von Bedeutung. Ab V2.3.0 korrigiert.
- **Über die Diode D8** fließt der gesamte Strom der 5-V-Versorgung. Sie wird bei etwa 0,8 A zu heiß. An J11 Pin 6 dürfen höchstens etwa 0,3 A zusätzlich entnommen werden. Die Spannung an diesem Pin beträgt 4,7 bis 4,9 V statt 5,0 V. Ab V2.3.0 korrigiert.
- **Lüfter-Jumper JP3 in Stellung 2–3:** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 bleibt in Stellung 1–2. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Dieses Ergebnis ist aus dem Schaltplan hergeleitet und wurde nicht gemessen. Ab V2.3.0 korrigiert.
- **Die Mikrofonanschlüsse liegen zu nah am ESP32-Modul.** Ein rundes INMP441-Modul (Durchmesser 14 bis 15 mm) würde das ESP32-Modul um 1,4 bis 1,9 mm überdecken. Das ist aus den Platinendaten der V2.2.0 und der V2.4.0 berechnet. Ein Foto einer Platine V2.0.0 zeigt dieselbe Anordnung. Abhilfe: Das Mikrofonmodul wird mit einer zusätzlichen Buchsenleiste höher gesetzt oder mit Leitungen angeschlossen. Ab V2.5.0 korrigiert.

Grenzen, die für alle Fassungen gelten:

- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den getesteten Platinen der V2.0.0 meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) sind Schutzwiderstände. Wenn eine Datenleitung die Versorgungsspannung berührt, wird der Widerstand zerstört und die übrigen Bauteile bleiben unbeschädigt. Der Widerstand muss danach ersetzt werden.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Der dauerhafte Gesamtstrom beträgt höchstens 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt.
- **Schaltregler LMR36520 (U10):** Der Bootstrap-Kondensator C36, der VCC-Kondensator C35 und der Rückführwiderstand R24 sind über längere Leitungswege angeschlossen, als die Layoutvorgabe des Datenblatts verlangt. In den Fertigungsdaten aller Fassungen von V2.0.0 bis V2.6.2 gemessen, sind die Wege 24 bis 30 mm (C36, Schaltknoten), 12 mm (C35) und 19 bis 20 mm (R24) lang. Beim [Lite](../Lite/README.md#deutsch) sitzen diese Bauteile direkt am Schaltregler.

Mit Ausnahme der Strommessung sind alle oben genannten Werte aus dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an der Platine gemessen.

Hinweis zu den Fassungen V2.1.0 bis V2.5.0:

- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.

</details>

<a name="was-auf-der-v20-getestet-ist" id="was-auf-der-v20-getestet-ist"></a>

## Was auf der V2.0.0 getestet ist

- Die Fassung wurde mit WLED 16.0.1 und einem 24-V-LED-Streifen an Ausgang 1 betrieben.
- Die Strommessung wurde an zwei Betriebspunkten mit einem Multimeter verglichen (siehe oben).
- Der Temperatursensor funktioniert mit dem Firmware-Patch.
- Der Boden, der flache Deckel und der Blindstopfen des Gehäuses für V2.0.0 wurden in ASA gedruckt. Sie passen zur Platine.
- Für die Ausgänge 2 bis 4, den Lüfteranschluss, den Mikrofonanschluss und den Anschluss für den Bewegungsmelder sind noch keine Testergebnisse festgehalten.

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben; die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt die Komponenten, ihre Lizenzen und den Quellcode. Jeder Ordner `firmware` enthält außerdem zwei fertige Firmware-Images: eines für die erste Installation über USB und eines für Updates über die WLED-Oberfläche. Sie sind übersetzt und noch auf keiner Platine installiert worden. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Die Fertigungsdaten der V2.0.0 sind die Dateien, nach denen die getesteten Platinen gefertigt wurden. Sie enthalten BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro: Die CPL nennt alle 126 Bauteile, die BOM die 104 oberflächenmontierten Bauteile. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre BOM und CPL nennen die 105 Bauteile für die Bestückung durch den Hersteller: die 104 oberflächenmontierten Bauteile und den XT60-Anschluss J1.
- Die Fertigungsdaten der Fassungen mit dem Status Entwurf sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die Dokumente sind derzeit in deutscher Sprache.
- Das 3D-gedruckte Gehäuse liegt im Ordner [`enclosure/`](enclosure/README.md#deutsch).
- Die technische Dokumentation im Ordner [`docs/`](docs/) beschreibt die Fassung V2.3.0 (Entwurf).
- Löt- und Inbetriebnahme-Anleitung: (folgt)

</details>

</details>
