<img src="../../images/banner/led-controller-max-dev.jpg" width="100%" alt="LED-Controller Max Dev">

# LED-Controller Max Dev

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Max Dev has four outputs with the supply voltage (12 to 24 V) and four outputs with 5 V, a plug-in ESP32 DevKitC and an additional input for an external 5 V supply. The board size is 139.7 × 94 mm.

> [!WARNING]
> **Do not build this board any more. The current version is the [Max](../Max/README.md).** [Details](#more-about-this-variant)
>
> **Discontinued, replaced by the [Max](../Max/README.md).** This variant is not developed further. The files stay online for reference; they are not recommended for new builds.
>
> **Prototype, work in progress.** All revisions have the status design and have not been tested in hardware.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6/README.md">V2.6</a></td><td align="center">2026‑12‑12</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.6/schematic/">Schematic</a> · <a href="V2.6/manufacturing/README.md">Manufacturing data</a> · <a href="V2.6/firmware/README.md">Firmware</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<img src="../images/LED-Controller-Max-Dev_V2.6_3d.png" alt="3D view of the LED-Controller Max Dev V2.6" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

Until 2026-12-10 the name of this variant was "Max". The schematic PDFs of V2.1 to V2.3 and the text printed on the boards of V2.1 to V2.5 use the earlier name or no variant name.

> **⚠️ Do not build this board any more. The current version is the [Max](../Max/README.md).** On revision V2.6 the thermal pads of the voltage regulators are poorly connected to the ground copper. According to a calculation, the regulators can become too hot under load. This has been calculated, not measured. The older revisions have not been checked for this fault.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.6 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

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
| Input for an external 5 V supply <sub><sup>*10</sup></sub> | ✅ |

Not available: Data outputs protected against overvoltage · Bluetooth (\*11) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery (\*12).

<details>
<summary><b>Notes *1 to *12</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the plug-in ESP32 DevKitC.</sub><br>
<sub>*2 Eight outputs, each with its own blade fuse (type Mini): outputs 1 to 4 with the supply voltage, outputs 5 to 8 with 5 V; the data lines are driven by a level shifter.</sub><br>
<sub>*3 Two measuring circuits for current, voltage and power: one at the input, one in the 5 V supply of the outputs 5 to 8; the ESP32 also measures the input voltage through a voltage divider.</sub><br>
<sub>*4 Fan connector with PWM speed control and speed signal.</sub><br>
<sub>*5 Socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11.</sub><br>
<sub>*7 Pin header J11 with I2C, one GPIO, 3.3 V and 5 V.</sub><br>
<sub>*8 The slide switch SW1 switches the status LEDs on or off; the firmware does not dim them.</sub><br>
<sub>*9 XT60 connector and DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5), both with reverse polarity protection.</sub><br>
<sub>*10 Terminal J4 for an external 5 V supply of the outputs 5 to 8, with reverse polarity and overvoltage protection.</sub><br>
<sub>*11 The ESP32 module has Bluetooth; WLED does not use it.</sub><br>
<sub>*12 V2.6 has no input for USB-C Power Delivery. V2.1 to V2.5 had one (20 V, or 12 V with the jumper JP1 closed). The USB port of the DevKit is used for firmware updates only.</sub>

</details>

Board size: 139.7 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Lite, Max, Lite Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1](V2.1/README.md) | 2026‑11‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | oldest published revision: the first state (V2.0) with separate measuring lines from both INA226 to their measuring resistors and the capacitor C34 directly at the input of the 5 V converter U10 |
| [V2.2](V2.2/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current; Schottky diodes D8 and D9 for 3 A (PMEG4030ER); diode D11 in the speed signal line of the fan; fuse values printed for the inputs |
| [V2.3](V2.3/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | larger text printed on the board; outputs also labelled on the bottom side; second row "+ D -" above the output LEDs; fuse text also names the USB-C input J3 |
| [V2.4](V2.4/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | XT60 connector and DC socket moved toward the board edge |
| [V2.5](V2.5/README.md) | 2026‑11‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | microphone connectors moved 5.08 mm away from the top edge, so that a round microphone module fits on the board |
| [V2.6](V2.6/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, schematic; assembly drawing (coming soon) | larger copper-free zone below the antenna; footprint of the push button SW2 with the pins 3 and 4 at GND; larger pads at the plated holes and slots; text printed on the board in English; input for USB-C Power Delivery removed |
| [Max V2.7](../Max/V2.7/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | see the page [Max](../Max/README.md) | successor with a soldered ESP32-S3 module instead of the plug-in DevKit |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

The revisions V2.1 to V2.6 with a plug-in ESP32 DevKit are discontinued and replaced by the [Max](../Max/README.md). They are not developed further and are not recommended for new builds. There is no enclosure for this variant.

## Known Issues

<a name="v21-to-v25" id="v21-to-v25"></a>

<details>
<summary><b>V2.1 to V2.5 (10)</b></summary>

Faults that are corrected in a later revision:

- **U12 (LM66100) does not block reverse current (V2.1)** when the 12 to 24 V supply is switched off while the ESP32 DevKit is still connected to USB. USB must be disconnected before the supply is switched off. Corrected from V2.2.
- **The inductor L2 (V2.1)** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter U10, which supplies the ESP32 module and the logic. This is only relevant during an overload or a short circuit of this supply. Corrected from V2.2.
- **The diodes D8 and D9 (V2.1)** are of the type B5819W. D8 carries the complete current of the 5 V supply from U10 (ESP32 module, level shifter, fan connector J10 and pin 6 of J11). D9 carries the same current when the board is supplied only through the external 5 V input J4. A B5819W becomes too hot at about 0.8 A. Corrected from V2.2 (PMEG4030ER for 3 A).
- **Fan jumper JP3 in position 2–3 (V2.1):** when the fan is switched off, the speed signal line can apply more than 3.6 V to GPIO 39. JP3 stays in position 1–2. WLED controls a 4-pin fan through its PWM line. Corrected from V2.2.
- **Position of the microphone connectors (V2.1 to V2.4):** a round INMP441 module with a diameter of 15 mm protrudes 0.39 mm over the top edge of the board and covers the outline of the infrared receiver U16 by 1.45 mm in the plan view. According to the heights in the datasheets, the module does not touch the receiver. Corrected from V2.5.
- **Input for USB-C Power Delivery (V2.1 to V2.5):** the controller U3 (CH224Q) requests 20 V when the jumper JP1 is open and 12 V when JP1 is closed, as printed on the board. 20 V does not match the usual strip voltages: it is too low for 24 V strips and too high for 12 V strips. The outputs 1 to 4 carry the input voltage, so a 12 V strip at these outputs receives 20 V when JP1 is open. Not every USB-C power supply offers 12 V. The input is removed in V2.6.

Limits that apply to all revisions:

- **Copper areas of the 5 V supply without overlap (V2.1 to V2.6):** between the transistor Q8 and the measuring resistor RS2, the copper areas only touch at their edges in two places, on the top and on the bottom layer. The areas probably merge during manufacturing, but this is not proven. Without these connections the whole current of the 5 V outputs flows through a thin trace, which can become too hot. This was found in the manufacturing data and has not been tested on a board. The successor [Max](../Max/README.md) does not have this fault.
- **Temperature sensor:** U17 is the same type as on the [Lite Dev](../Lite-Dev/README.md) (DS18B20U(MY)). The sensors on the tested Lite Dev boards report a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. The patch in the `firmware` folders accepts it.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The fuse values printed next to F1 (from V2.2) apply to the main fuse F1: 15 A with the XT60 connector J1, 5 A or less with the DC socket J2 (from V2.3 the text also names the USB-C input J3 for 5 A).
- **Name of the fuse holders in the placement file (V2.1 to V2.5):** the fuse holders are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.

All values above are calculated from the board data, the schematic and the datasheets. They were not measured on a board.

</details>

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The ready-made firmware images are distributed under the GPLv3; the file `THIRD_PARTY_NOTICES.md` next to the images lists the components, their licences and the source code. Each `firmware` folder also contains two ready-made firmware images: one for the first installation through USB and one for updates through the WLED web interface. They have been compiled and have not been installed on a board yet. The pin assignment is the same in all revisions. Details are in the README of each `firmware` folder.

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The manufacturing data are exports of the design. They have not been verified by a production run. Each `manufacturing` folder states this in a README.
- In V2.1 to V2.5, the BOM and the CPL list all 218 parts.
- The schematic PDFs of V2.1 to V2.3 are in German, those of V2.6 in English. V2.4 and V2.5 have no schematic PDF of their own; their circuit is the same as in V2.3.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points</b></summary>

The open points are listed on the [page of V2.6](V2.6/README.md#open-points).

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Dev

Der LED-Controller Max Dev hat vier Ausgänge mit der Versorgungsspannung (12 bis 24 V) und vier Ausgänge mit 5 V, ein gestecktes ESP32 DevKitC und einen zusätzlichen Eingang für eine externe 5-V-Versorgung. Die Platine ist 139,7 × 94 mm groß.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../Max/README.md#deutsch).** [Einzelheiten](#weiteres-zu-dieser-variante)
>
> **Eingestellt, ersetzt durch die [Max](../Max/README.md#deutsch).** Diese Variante wird nicht weiterentwickelt. Die Dateien bleiben zum Nachschlagen online; für neue Nachbauten werden sie nicht empfohlen.
>
> **Prototyp, Work in Progress.** Alle Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6/README.md#deutsch">V2.6</a></td><td align="center">12.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.6/schematic/">Schaltplan</a> · <a href="V2.6/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.6/firmware/README.md#deutsch">Firmware</a></td></tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<img src="../images/LED-Controller-Max-Dev_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Max Dev V2.6" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Bis zum 10.12.2026 hieß diese Variante „Max“. Die Schaltplan-PDF der V2.1 bis V2.3 und der Aufdruck auf den Platinen der V2.1 bis V2.5 verwenden den früheren Namen oder keinen Variantennamen.

> **⚠️ Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../Max/README.md#deutsch).** Bei der Fassung V2.6 sind die Wärmepads der Spannungsregler schlecht an die Massefläche angebunden. Laut Rechnung können die Regler unter Last zu heiß werden. Das ist gerechnet, nicht gemessen. Die älteren Fassungen sind auf diesen Fehler nicht geprüft.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.6 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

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
| Eingang für eine externe 5-V-Versorgung <sub><sup>*10</sup></sub> | ✅ |

Nicht vorhanden: Datenausgänge gegen Überspannung geschützt · Bluetooth (\*11) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery (\*12).

<details>
<summary><b>Anmerkungen *1 bis *12</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das gesteckte ESP32 DevKitC.</sub><br>
<sub>*2 Acht Ausgänge, jeder mit eigener Flachsicherung (Typ Mini): Ausgänge 1 bis 4 mit der Versorgungsspannung, Ausgänge 5 bis 8 mit 5 V; die Datenleitungen werden über einen Pegelwandler getrieben.</sub><br>
<sub>*3 Zwei Messschaltungen für Strom, Spannung und Leistung: eine am Eingang, eine in der 5-V-Versorgung der Ausgänge 5 bis 8; der ESP32 misst die Eingangsspannung zusätzlich über einen Spannungsteiler.</sub><br>
<sub>*4 Lüfteranschluss mit PWM-Drehzahlregelung und Drehzahlsignal.</sub><br>
<sub>*5 Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*7 Stiftleiste J11 mit I2C, einem GPIO, 3,3 V und 5 V.</sub><br>
<sub>*8 Der Schiebeschalter SW1 schaltet die Status-LEDs ein oder aus; die Firmware dimmt sie nicht.</sub><br>
<sub>*9 XT60-Anschluss und DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5), beide mit Verpolungsschutz.</sub><br>
<sub>*10 Klemme J4 für eine externe 5-V-Versorgung der Ausgänge 5 bis 8, mit Verpolungs- und Überspannungsschutz.</sub><br>
<sub>*11 Das ESP32-Modul hat Bluetooth; WLED nutzt es nicht.</sub><br>
<sub>*12 Die V2.6 hat keinen Eingang für USB-C Power Delivery. Die V2.1 bis V2.5 hatten einen (20 V, oder 12 V mit geschlossenem Jumper JP1). Der USB-Anschluss des DevKits dient nur für Firmware-Updates.</sub>

</details>

Größe der Platine: 139,7 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Lite, Max, Lite Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1](V2.1/README.md#deutsch) | 08.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | älteste veröffentlichte Fassung: der erste Stand (V2.0) mit eigenen Messleitungen von beiden INA226 zu ihren Messwiderständen und dem Kondensator C34 direkt am Eingang des 5-V-Wandlers U10 |
| [V2.2](V2.2/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom; Schottky-Dioden D8 und D9 für 3 A (PMEG4030ER); Diode D11 in der Leitung des Drehzahlsignals des Lüfters; Sicherungswerte für die Eingänge aufgedruckt |
| [V2.3](V2.3/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | größere Beschriftung auf der Platine; Ausgänge zusätzlich auf der Unterseite beschriftet; zweite Zeile „+ D -“ über den Ausgangs-LEDs; Sicherungstext nennt auch den USB-C-Eingang J3 |
| [V2.4](V2.4/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | XT60-Anschluss und DC-Buchse zum Platinenrand hin versetzt |
| [V2.5](V2.5/README.md#deutsch) | 26.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | Mikrofonanschlüsse um 5,08 mm von der oberen Kante weg versetzt, sodass ein rundes Mikrofonmodul auf die Platine passt |
| [V2.6](V2.6/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Schaltplan; Bestückungsplan (folgt) | größere kupferfreie Zone unter der Antenne; Footprint des Tasters SW2 mit den Pins 3 und 4 an GND; größere Pads an den durchkontaktierten Bohrungen und Schlitzen; Aufdruck auf der Platine englisch; Eingang für USB-C Power Delivery entfallen |
| [Max V2.7](../Max/V2.7/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | siehe die Seite [Max](../Max/README.md#deutsch) | Nachfolger mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Fassungen V2.1 bis V2.6 mit gestecktem ESP32 DevKit sind eingestellt und werden durch die [Max](../Max/README.md#deutsch) ersetzt. Sie werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Für diese Variante gibt es kein Gehäuse.

## Bekannte Fehler

<a name="v21-bis-v25" id="v21-bis-v25"></a>

<details>
<summary><b>V2.1 bis V2.5 (10)</b></summary>

Fehler, die in einer späteren Fassung korrigiert sind:

- **U12 (LM66100) sperrt keinen Rückstrom (V2.1)**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während das ESP32 DevKit noch mit USB verbunden ist. Vor dem Abschalten der Versorgung muss USB getrennt werden. Ab V2.2 korrigiert.
- **Die Spule L2 (V2.1)** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers U10, der das ESP32-Modul und die Logik versorgt. Das ist nur bei Überlast oder bei einem Kurzschluss dieser Versorgung von Bedeutung. Ab V2.2 korrigiert.
- **Die Dioden D8 und D9 (V2.1)** sind vom Typ B5819W. Über D8 fließt der gesamte Strom der 5-V-Versorgung aus U10 (ESP32-Modul, Pegelwandler, Lüfteranschluss J10 und Pin 6 von J11). Über D9 fließt derselbe Strom, wenn die Platine nur über den externen 5-V-Eingang J4 versorgt wird. Eine B5819W wird bei etwa 0,8 A zu heiß. Ab V2.2 korrigiert (PMEG4030ER für 3 A).
- **Lüfter-Jumper JP3 in Stellung 2–3 (V2.1):** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 bleibt in Stellung 1–2. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Ab V2.2 korrigiert.
- **Lage der Mikrofonanschlüsse (V2.1 bis V2.4):** Ein rundes INMP441-Modul mit 15 mm Durchmesser ragt 0,39 mm über die obere Platinenkante und überdeckt in der Draufsicht den Umriss des Infrarot-Empfängers U16 um 1,45 mm. Nach den Höhen in den Datenblättern berührt das Modul den Empfänger nicht. Ab V2.5 korrigiert.
- **Eingang für USB-C Power Delivery (V2.1 bis V2.5):** Der Baustein U3 (CH224Q) fordert bei offenem Jumper JP1 20 V und bei geschlossenem JP1 12 V an, wie auf der Platine aufgedruckt. 20 V passen zu keiner üblichen Streifenspannung: zu wenig für 24-V-Streifen und zu viel für 12-V-Streifen. Die Ausgänge 1 bis 4 führen die Eingangsspannung; ein 12-V-Streifen an diesen Ausgängen erhält bei offenem JP1 20 V. Nicht jedes USB-C-Netzteil bietet 12 V an. Der Eingang entfällt in der V2.6.

Grenzen, die für alle Fassungen gelten:

- **Kupferflächen der 5-V-Versorgung ohne Überlappung (V2.1 bis V2.6):** Zwischen dem Transistor Q8 und dem Messwiderstand RS2 berühren sich die Kupferflächen an zwei Stellen nur an ihren Kanten, oben und unten. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen fließt der gesamte Strom der 5-V-Ausgänge über eine dünne Leiterbahn, die zu heiß werden kann. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Der Nachfolger [Max](../Max/README.md#deutsch) hat diesen Fehler nicht.
- **Temperatursensor:** U17 ist derselbe Typ wie auf der [Lite Dev](../Lite-Dev/README.md#deutsch) (DS18B20U(MY)). Die Sensoren auf den getesteten Platinen der Lite Dev melden eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Für die Hauptsicherung F1 gelten die neben F1 aufgedruckten Werte (ab V2.2): 15 A am XT60-Anschluss J1, höchstens 5 A an der DC-Buchse J2 (ab V2.3 nennt der Text auch den USB-C-Eingang J3 mit 5 A).
- **Name der Sicherungshalter in der Bestückungsdatei (V2.1 bis V2.5):** Die Sicherungshalter sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.

Alle oben genannten Werte sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an einer Platine gemessen.

</details>

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben; die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt die Komponenten, ihre Lizenzen und den Quellcode. Jeder Ordner `firmware` enthält außerdem zwei fertige Firmware-Images: eines für die erste Installation über USB und eines für Updates über die WLED-Oberfläche. Sie sind übersetzt und noch auf keiner Platine installiert worden. Die Pin-Belegung ist in allen Fassungen dieselbe. Einzelheiten stehen in der README des jeweiligen Ordners `firmware`.

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Die Fertigungsdaten sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder Ordner `manufacturing` weist in einer README darauf hin.
- In V2.1 bis V2.5 nennen BOM und CPL alle 218 Bauteile.
- Die Schaltplan-PDF der V2.1 bis V2.3 sind in deutscher Sprache, die der V2.6 in englischer Sprache. V2.4 und V2.5 haben keinen eigenen Schaltplan als PDF; ihre Schaltung ist dieselbe wie in der V2.3.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte</b></summary>

Die offenen Punkte stehen auf der [Seite der V2.6](V2.6/README.md#deutsch).

</details>

</details>
