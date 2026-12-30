<img src="../../images/banner/led-controller-mini.jpg" width="100%" alt="LED-Controller Mini">

# LED-Controller Mini

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Mini controls up to two addressable LED strips with a supply voltage of 12 to 24 V (revisions V2.1.0 to V2.6.0: 5 to 24 V). The firmware is WLED. The ESP32-S3 module (ESP32-S3-WROOM-1) is soldered onto the board. The firmware is installed through the onboard USB-C port. The board measures the supply voltage, the current and the temperature.

> [!WARNING]
> **Prototype, work in progress.** No revision of the Mini has been tested in hardware. All revisions have the status design.
>
> **Manufacturing is not recommended for V2.1.0 to V2.8.2.** The reasons are on the pages of these revisions.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.7/README.md">V2.8.7</a></td><td align="center">2026‑12‑30</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.8.7/schematic/">Schematic</a> · <a href="V2.8.7/manufacturing/README.md">Manufacturing data</a> · <a href="V2.8.7/firmware/README.md">Firmware</a> · <a href="V2.8.7/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/LED-Controller-Mini_V2.8.7_3d.png" alt="3D view of the LED-Controller Mini V2.8.7" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.8.7 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Features

| Feature | |
|---|:---:|
| Wi-Fi <sub><sup>*1</sup></sub> | ✅ |
| Outputs for addressable LED strips <sub><sup>*2</sup></sub> | ✅ |
| Voltage, current and power measurement <sub><sup>*3</sup></sub> | ✅ |
| Temperature sensor | ✅ |
| Microphone connector <sub><sup>*4</sup></sub> | ✅ |
| Motion sensor connector <sub><sup>*5</sup></sub> | ✅ |
| Infrared receiver <sub><sup>*6</sup></sub> | ✅ |
| Push buttons <sub><sup>*7</sup></sub> | ✅ |
| Expansion header <sub><sup>*8</sup></sub> | ✅ |
| Status LEDs that can be dimmed and switched off <sub><sup>*9</sup></sub> | ✅ |
| Data outputs protected against overvoltage <sub><sup>*10</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*11</sup></sub> | ✅ |
| Onboard USB-C port <sub><sup>*12</sup></sub> | ✅ |

Not available: Fan connector · Bluetooth (\*13) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *13</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the soldered ESP32-S3 module.</sub><br>
<sub>*2 Two outputs, each with its own blade fuse (type Mini); the data lines are driven by a level shifter. From V2.8.1: calculated continuous rating 6 A in total, 5 A per output; from V2.8.5 the firmware limits the measured current.</sub><br>
<sub>*3 Supply voltage and total current at the input, measured with a measuring resistor and a measuring circuit that also reports the power.</sub><br>
<sub>*4 Two socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*5 PIR motion sensor at the pin header J11.</sub><br>
<sub>*6 Socket J4 for a plug-in infrared receiver (TSOP4838), for a remote control.</sub><br>
<sub>*7 BOOT button, also used as the button for WLED, and RESET button (up to V2.8.0; from V2.8.1 there is no RESET button).</sub><br>
<sub>*8 Pin header J11 with I2C, one GPIO, 3.3 V and 5 V.</sub><br>
<sub>*9 From V2.8.0: the firmware sets the brightness; the slide switch SW1 switches the status LEDs off; without firmware they are off.</sub><br>
<sub>*10 From V2.8.0: protection stage in each data output; according to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips, all data outputs at the same time only for a short time. This has not been tested.</sub><br>
<sub>*11 12–24 V from V2.8.0 (V2.1.0 to V2.6.0: 5–24 V); screw terminal and DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5), both with reverse polarity protection; from V2.8.0 the DC socket has its own fuse.</sub><br>
<sub>*12 The onboard USB-C port is used to install the firmware; it supplies only the control electronics and not the LED strips.</sub><br>
<sub>*13 The ESP32-S3 module has Bluetooth; WLED does not use it.</sub>

</details>

Board size: 94 × 61 mm.

A comparison with the other LED controllers (Nano, Lite, Max, Lite Dev, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

Revision V2.8.0 is named V2.8 on the board, in the schematics and in older links; the same applies to V2.1.0 to V2.6.0.

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md) | 2026‑11‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images, enclosure | oldest revision that is available: the first state (V2.0.0) with the corrections of the same day (separate measuring lines from the INA226 to the measuring resistor; capacitor C34 directly at the input of the 5 V converter) |
| [V2.2.0](V2.2.0/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | schematic, manufacturing data, firmware settings and firmware images, enclosure | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current |
| [V2.3.0](V2.3.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | schematic, manufacturing data, firmware settings and firmware images, enclosure | resistor R25 changed from 24 kΩ to 24.9 kΩ (5 V supply of the control electronics at 5.0 V instead of 5.17 V); 240 vias removed from the power areas; text printed on the board changed to the scheme of the Lite Dev (larger text, fuse values printed, outputs also labelled on the bottom side) |
| [V2.4.0](V2.4.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data, firmware settings and firmware images, enclosure | DC socket moved outward by 1.25 mm, so that its front face is level with the outer side of the enclosure wall |
| [V2.5.0](V2.5.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data, firmware settings and firmware images, enclosure | longer onboard USB-C socket (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall |
| [V2.6.0](V2.6.0/README.md) | 2026‑11‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data, firmware settings and firmware images, enclosure | microphone connectors moved by 3.81 mm, so that a round microphone module no longer covers the pin header J11 |
| [V2.8.0](V2.8.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure, schematic; assembly drawing (coming soon) | supply voltage 12 to 24 V only; switching regulator LMR51610 for the 3.3 V supply instead of the linear regulator; own fuse for the DC socket; level shifter SN74AHCT540 and a protection stage in each data output; status LEDs dimmable by the firmware; copper weight 2 oz on all layers; text printed on the board in English |
| [V2.8.1](V2.8.1/README.md) | 2026‑12‑19 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure, schematic | ESD protection diodes directly at the output terminals; damping resistors of 33 ohm in the data outputs; input terminal J1 for 30 A; area in front of the antenna widened to 15 mm (reset button SW3 removed); more ground vias; four-wire current measurement; 5 V supply diodes with lower losses; X7R capacitors; discharge resistor at the USB supply line; new current ratings |
| [V2.8.2](V2.8.2/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.1), enclosure (as in V2.8.1), schematic | electronic fuse against overvoltage and overcurrent in the 5 V supply; basic ESD protection at the pin header J11; protection component of the USB port separated from the USB supply |
| [V2.8.3](V2.8.3/README.md) | 2026‑12‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.1), enclosure (as in V2.8.1), schematic | C73 at the 5 V regulator connected with a track of its own; overlapping copper areas; solder mask bridges of at least 0.20 mm (nominal) |
| [V2.8.4](V2.8.4/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.1), enclosure (as in V2.8.1), schematic | wider copper rings of seven vias; no print on pads; circuit and parts as in V2.8.3 |
| [V2.8.5](V2.8.5/README.md) | 2026‑12‑28 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (as in V2.8.1), schematic | main fuse 7.5 A and 6 A in total printed on the board; the firmware limits the measured current to 6 A; circuit, parts and copper as in V2.8.4 |
| [V2.8.6](V2.8.6/README.md) | 2026‑12‑29 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (as in V2.8.1), schematic | copper at the transition from track to pad as wide as the track at Q11 and C5; circuit, parts and firmware as in V2.8.5 |
| [V2.8.7](V2.8.7/README.md) | 2026‑12‑30 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (base as in V2.8.6, lid with rails for the plug of J11), schematic | connections of the infrared receiver at J4 assigned so that it looks through the window of the enclosure; parts and firmware as in V2.8.6 |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

**Electronic fuse in the 5 V supply (from V2.8.2):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed.

V2.8.7 is the current revision; the number V2.7.0 was not published. The open points of V2.8.7 are listed on the [page of V2.8.7](V2.8.7/README.md#open-points).

**V2.8.3:** use of V2.8.7 is recommended for a new order: the copper rings of seven vias are wider, and no print lies on the pads.

**V2.8.2:** the output capacitor C73 of the 5 V regulator is connected only at the corner of its pad, and the solder mask bridges at the electronic fuse are only 0.13 mm wide at the narrowest place. Manufacturing this revision is not recommended; both points are corrected in V2.8.3.

<details>
<summary><b>Notes on the revisions</b></summary>

**Electronic fuse in the 5 V supply (from V2.8.2):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed. To switch it on again, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes (calculated, not measured). With supply over USB only, it is not in the current path. Details are on the [page of V2.8.2](V2.8.2/README.md).

**V2.8.2:** the output capacitor C73 of the 5 V regulator is connected only at the corner of its pad, and the solder mask bridges at the electronic fuse are only 0.13 mm wide at the narrowest place. Manufacturing this revision is not recommended; both points are corrected in V2.8.3. The sections "Known issues" and "What has been tested" below describe V2.6.0.

</details>

## Known Issues

No revision has been tested in hardware. The points below come from the checks of the design and not from operation.

<a name="v26" id="v26"></a><a name="v260" id="v260"></a>

<details>
<summary><b>V2.6.0 (15)</b></summary>

- **Three places with a small distance between a track and a solder pad.** The distance is 4.3 to 5.0 mil (0.11 to 0.13 mm) at U11 pin 3, Q1 pin 9 and U3 pin 14. This is above the manufacturer's minimum of 3.5 mil (0.09 mm), and the design rule check reports no error.
- **Name of the fuse holders in the placement file.** The fuse holders F1, F3 and F4 are the part XF-506P (LCSC C492610). In the columns "Device" and "Footprint" of the placement file (CPL) they still have the name XF-505P. According to the datasheets, both types have the same pin pattern, and both are made for Mini blade fuses.
- **Microphone module:** the two socket strips for the microphone have a row spacing of 7.62 mm. This spacing has not been verified on an INMP441 module.
- **Text on the bottom side:** the texts "Ausgang 1 - max. 5A" and "Ausgang 2 - max. 5A" each lie over four covered vias. The print can be slightly interrupted at these places.
- **Inductor L2 (from V2.2.0):** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.

Faults of older revisions that are corrected in a later revision:

- **V2.1.0: U12 (LM66100) does not block reverse current.** The enable pin of U12 is connected to ground. According to the datasheet, the part blocks reverse current only if this pin is connected to its output. Corrected from V2.2.0.
- **V2.1.0: the inductor L2** has a saturation current of 2.35 A. This is lower than the current limit of the 5 V converter (2.4 to 3.6 A). Corrected from V2.2.0.
- **V2.1.0 to V2.5.0: the microphone connectors are too close to the pin header J11.** A round INMP441 module would cover the pin header J11 by about 2 mm. The microphone module and plugs on pins 2 to 5 of J11 could then not be used at the same time. Pins 2 and 5 are also used for the motion sensor. Corrected from V2.6.0: the distance between a module with a diameter of 15 mm and plugs on J11 is 1.90 mm.

Limits that apply to all revisions:

- **Copper areas without overlap (V2.1.0 to V2.8.2):** several copper areas of the supply only touch at their edges. Manufacturing these revisions is not recommended; the note on the page of each revision names the places. This is corrected in V2.8.3.
- **Fuses:** the fuse holders are made for blade fuses of the type Mini. The main fuse F1 has a value of 7.5 A. The fuses F3 and F4 of the outputs have a value of 7.5 A each. Each output is designed for a continuous current of 5 A, and both outputs together for 6 A. If the board is supplied through the DC socket, a fuse of 5 A or less is used in F1.
- **R47 and R48 up to V2.6.0** (330 Ω in the data lines) are protective resistors. If a data line touches a supply voltage of 24 V, the resistor is destroyed and the other parts remain intact. The resistor must then be replaced. From V2.8.0 on, a protection stage takes over this task; see the pages of these revisions.
- **Temperature sensor:** the Mini uses the same sensor type as the Lite Dev (DS18B20U(MY), LCSC C22360666). On the Lite Dev V2.0.0, a sensor of this type reports a serial number with an invalid checksum. Unmodified WLED ignores such a sensor. Whether every sensor of this type behaves in this way is not known.
- **Operation with 5 V:** at least about 4.6 V must arrive at the input of the board. With long, thin supply lines and a high current, the supply of the level shifter otherwise falls below 4.5 V.
- **Only USB connected:** the level shifter is then supplied and drives the data line of an LED strip that has no supply. Up to V2.6.0 the 330 Ω resistor limits the current to about 12 mA.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuse F1 of the board, so a power supply with overcurrent protection is to be used.

All values in this section are calculated from the board data, the schematic and the datasheets. Nothing was measured on a board.

</details>

## What has been tested

- Nothing has been tested in hardware. All revisions have the status design.
- Automatic checks of revision V2.6.0 (run on 2026-11-26): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (94 parts, no pin differences). A separate connection check found no open connection in the 56 nets that it checks (all nets except ground). There are no track ends without a connection.
- The circuit of revision V2.2.0 was compared part by part with the circuit of the Lite Dev on 2026-11-22. The parts that differ from the Lite Dev were checked against the datasheets. No circuit fault was found.
- The pin assignment of the integrated circuits and of the ESP32-S3 module was compared with the datasheets of the manufacturers on 2026-11-23 (revision V2.5.0). No wiring error was found.
- Not checked: the voltage drop in the power path at a supply of 5 V and the heating in an enclosure. The current-carrying capacity of the copper areas was not recalculated. Electromagnetic compatibility was not examined.
- These checks do not prove that the board works.

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

The firmware is WLED. Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The ready-made firmware images are distributed under the GPLv3; the file `THIRD_PARTY_NOTICES.md` next to the images lists the components, their licences and the source code. The pin assignment is the same for the revisions V2.1.0 to V2.6.0. For this reason one pair of ready-made firmware images serves these revisions: one image for the first installation through the onboard USB-C port and one for updates through the WLED web interface. They are stored in the `firmware` folder of [V2.6.0](V2.6.0/firmware/README.md); the README of the `firmware` folders of V2.1.0 to V2.5.0 links to them and lists their SHA256 values. V2.8.0 has its own pair of images in its [`firmware`](V2.8.0/firmware/README.md) folder, because the firmware of V2.8.0 also sets the brightness of the status LEDs (GPIO 16). V2.8.1 has the same pin assignment as V2.8.0 and its own pair of images in its [`firmware`](V2.8.1/firmware/README.md) folder. All images are built but have not yet been tested on real hardware. Details are in the README of each `firmware` folder.

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The manufacturing data are exports of the design from EasyEDA Pro. They have not been verified by a production run. Each of these folders states this in a README.
- V2.1.0 to V2.6.0: the placement file (CPL) lists all 94 parts. The BOM lists 83 parts. The following 11 parts are missing in the BOM: the fuse holders F1, F3 and F4, the DC socket J2, the socket strips J8 and J9 for the microphone, the pin header J11, the output terminals J12 and J13, the slide switch SW1 and the push button SW2. The CPL file names these parts. All of them are through-hole parts, which are excluded from the BOM in the design.
- Schematics as PDF exist for V2.1.0, V2.2.0, V2.3.0, V2.8.0, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 and V2.8.7. No schematic has been drawn for V2.4.0, V2.5.0 and V2.6.0. V2.4.0 and V2.6.0 do not change the circuit; they move connectors on the board. V2.5.0 uses a different USB-C socket (HX TYPE-C 16P L10.0 instead of TYPE-C-31-M-12).
- The documents of V2.1.0 to V2.6.0 are in German; the documents of V2.8.0, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 and V2.8.7 are in English.
- Technical documentation: (coming soon)
- 3D-printed enclosure: folder [`enclosure/`](enclosure/README.md) (design)
- Soldering and commissioning guide: (coming soon)

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Mini

Der LED-Controller Mini steuert bis zu zwei adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V (Fassungen V2.1.0 bis V2.6.0: 5 bis 24 V). Die Firmware ist WLED. Das Modul ESP32-S3 (ESP32-S3-WROOM-1) ist auf die Platine gelötet. Die Firmware wird über den Onboard-USB-C-Anschluss installiert. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur.

> **⚠️ Warnung**
>
> **Prototyp, Work in Progress.** Keine Fassung des Mini ist in Hardware getestet. Alle Fassungen haben den Status Entwurf.
>
> **Von der Fertigung wird abgeraten: V2.1.0 bis V2.8.2.** Die Gründe stehen auf den Seiten dieser Fassungen.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.7/README.md#deutsch">V2.8.7</a></td><td align="center">30.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.8.7/schematic/">Schaltplan</a> · <a href="V2.8.7/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.8.7/firmware/README.md#deutsch">Firmware</a> · <a href="V2.8.7/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/LED-Controller-Mini_V2.8.7_3d.png" alt="3D-Ansicht des LED-Controllers Mini V2.8.7" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.8.7 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| WLAN <sub><sup>*1</sup></sub> | ✅ |
| Ausgänge für adressierbare LED-Streifen <sub><sup>*2</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*3</sup></sub> | ✅ |
| Temperatursensor | ✅ |
| Mikrofonanschluss <sub><sup>*4</sup></sub> | ✅ |
| Anschluss für Bewegungsmelder <sub><sup>*5</sup></sub> | ✅ |
| Infrarot-Empfänger <sub><sup>*6</sup></sub> | ✅ |
| Taster <sub><sup>*7</sup></sub> | ✅ |
| Erweiterungsanschluss <sub><sup>*8</sup></sub> | ✅ |
| Status-LEDs dimmbar und abschaltbar <sub><sup>*9</sup></sub> | ✅ |
| Datenausgänge gegen Überspannung geschützt <sub><sup>*10</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*11</sup></sub> | ✅ |
| Onboard-USB-C-Anschluss <sub><sup>*12</sup></sub> | ✅ |

Nicht vorhanden: Lüfteranschluss · Bluetooth (\*13) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *13</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das aufgelötete ESP32-S3-Modul.</sub><br>
<sub>*2 Zwei Ausgänge, jeder mit eigener Flachsicherung (Typ Mini); die Datenleitungen werden über einen Pegelwandler getrieben. Ab V2.8.1: gerechneter Dauerwert 6 A gesamt, 5 A je Ausgang; ab der V2.8.5 begrenzt die Firmware den gemessenen Strom.</sub><br>
<sub>*3 Versorgungsspannung und Gesamtstrom am Eingang, gemessen mit einem Messwiderstand und einer Messschaltung, die auch die Leistung meldet.</sub><br>
<sub>*4 Zwei Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*5 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*6 Buchsenleiste J4 für einen gesteckten Infrarot-Empfänger (TSOP4838), für eine Fernbedienung.</sub><br>
<sub>*7 BOOT-Taster, zugleich Taster für WLED, und RESET-Taster (bis V2.8.0; ab der V2.8.1 gibt es keinen RESET-Taster).</sub><br>
<sub>*8 Stiftleiste J11 mit I2C, einem GPIO, 3,3 V und 5 V.</sub><br>
<sub>*9 Ab V2.8.0: Die Firmware stellt die Helligkeit ein; der Schiebeschalter SW1 schaltet die Status-LEDs ab; ohne Firmware sind sie aus.</sub><br>
<sub>*10 Ab V2.8.0: Schutzstufe in jedem Datenausgang; nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus, alle Datenausgänge gleichzeitig nur kurzzeitig. Das ist nicht getestet.</sub><br>
<sub>*11 12–24 V ab V2.8.0 (V2.1.0 bis V2.6.0: 5–24 V); Schraubklemme und DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5), beide mit Verpolungsschutz; ab V2.8.0 hat die DC-Buchse eine eigene Sicherung.</sub><br>
<sub>*12 Der Onboard-USB-C-Anschluss dient zur Installation der Firmware; er versorgt nur die Steuerelektronik und nicht die LED-Streifen.</sub><br>
<sub>*13 Das ESP32-S3-Modul hat Bluetooth; WLED nutzt es nicht.</sub>

</details>

Größe der Platine: 94 × 61 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Lite, Max, Lite Dev, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

Die Fassung V2.8.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.8 bezeichnet; das gilt entsprechend für die Fassungen V2.1.0 bis V2.6.0.

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md#deutsch) | 08.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images, Gehäuse | älteste vorhandene Fassung: der erste Stand (V2.0.0) mit den Korrekturen desselben Tages (eigene Messleitungen vom INA226 zum Messwiderstand; Kondensator C34 direkt am Eingang des 5-V-Wandlers) |
| [V2.2.0](V2.2.0/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom |
| [V2.3.0](V2.3.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Widerstand R25 von 24 kΩ auf 24,9 kΩ geändert (5-V-Versorgung der Steuerelektronik bei 5,0 V statt 5,17 V); 240 Durchkontaktierungen aus den Leistungsflächen entfernt; Beschriftung auf der Platine an das Schema der Lite Dev angepasst (größere Beschriftung, Sicherungswerte aufgedruckt, Ausgänge zusätzlich auf der Unterseite beschriftet) |
| [V2.4.0](V2.4.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | DC-Buchse um 1,25 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.5.0](V2.5.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | längere Onboard-USB-C-Buchse (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.6.0](V2.6.0/README.md#deutsch) | 26.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Mikrofonanschlüsse um 3,81 mm versetzt, sodass ein rundes Mikrofonmodul die Stiftleiste J11 nicht mehr überdeckt |
| [V2.8.0](V2.8.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan; Bestückungsplan (folgt) | Versorgungsspannung nur noch 12 bis 24 V; Schaltregler LMR51610 für die 3,3-V-Versorgung anstelle des Linearreglers; eigene Sicherung für die DC-Buchse; Pegelwandler SN74AHCT540 und eine Schutzstufe in jedem Datenausgang; Status-LEDs von der Firmware dimmbar; Kupferstärke 2 oz auf allen Lagen; Aufdruck auf der Platine englisch |
| [V2.8.1](V2.8.1/README.md#deutsch) | 19.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan | ESD-Schutzdioden unmittelbar an den Ausgangsklemmen; Dämpfungswiderstände von 33 Ohm in den Datenausgängen; Eingangsklemme J1 für 30 A; Bereich vor der Antenne auf 15 mm verbreitert (Reset-Taster SW3 entfällt); mehr Masse-Vias; Vierleiter-Strommessung; 5-V-Versorgungsdioden mit geringeren Verlusten; X7R-Kondensatoren; Ableitwiderstand an der USB-Versorgung; neue Stromwerte |
| [V2.8.2](V2.8.2/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.1), Gehäuse (wie V2.8.1), Schaltplan | elektronische Sicherung gegen Überspannung und Überstrom in der 5-V-Versorgung; ESD-Grundschutz an der Stiftleiste J11; Schutzbaustein des USB-Anschlusses von der USB-Versorgung getrennt |
| [V2.8.3](V2.8.3/README.md#deutsch) | 26.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.1), Gehäuse (wie V2.8.1), Schaltplan | C73 am 5-V-Regler mit eigener Leiterbahn angeschlossen; überdeckte Kupferflächen; Lötstopplack-Stege von mindestens 0,20 mm (Nennmaß) |
| [V2.8.4](V2.8.4/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.1), Gehäuse (wie V2.8.1), Schaltplan | breitere Kupferringe an sieben Vias; kein Aufdruck auf Pads; Schaltung und Bauteile wie bei der V2.8.3 |
| [V2.8.5](V2.8.5/README.md#deutsch) | 28.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (wie V2.8.1), Schaltplan | Hauptsicherung 7,5 A und 6 A gesamt auf der Platine aufgedruckt; die Firmware begrenzt den gemessenen Strom auf 6 A; Schaltung, Bauteile und Kupfer wie bei der V2.8.4 |
| [V2.8.6](V2.8.6/README.md#deutsch) | 29.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (wie V2.8.1), Schaltplan | Kupfer am Übergang von der Bahn zum Pad an Q11 und C5 so breit wie die Bahn; Schaltung, Bauteile und Firmware wie bei der V2.8.5 |
| [V2.8.7](V2.8.7/README.md#deutsch) | 30.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (Boden wie V2.8.6, Deckel mit Schienen für den Stopfen von J11), Schaltplan | Anschlüsse des Infrarot-Empfängers an J4 so belegt, dass er durch das Fenster des Gehäuses schaut; Bauteile und Firmware wie bei der V2.8.6 |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.8.2):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist.

V2.8.7 ist die aktuelle Fassung; die Nummer V2.7.0 wurde nicht veröffentlicht. Die offenen Punkte der V2.8.7 stehen auf der [Seite der V2.8.7](V2.8.7/README.md#deutsch).

**V2.8.3:** Für eine neue Bestellung wird die V2.8.7 empfohlen: Die Kupferringe von sieben Vias sind breiter, und auf den Pads liegt kein Aufdruck.

**V2.8.2:** Der Ausgangskondensator C73 des 5-V-Reglers ist nur an der Ecke seines Pads angeschlossen, und die Lötstopplack-Stege an der elektronischen Sicherung sind an der engsten Stelle nur 0,13 mm breit. Die Fertigung dieser Fassung wird nicht empfohlen; beide Punkte sind in der V2.8.3 behoben.

<details>
<summary><b>Hinweise zu den Fassungen</b></summary>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.8.2):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist. Zum Wiedereinschalten müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein (gerechnet, nicht gemessen). Bei Versorgung nur über USB liegt sie nicht im Stromweg. Einzelheiten stehen auf der [Seite der V2.8.2](V2.8.2/README.md#deutsch).

**V2.8.2:** Der Ausgangskondensator C73 des 5-V-Reglers ist nur an der Ecke seines Pads angeschlossen, und die Lötstopplack-Stege an der elektronischen Sicherung sind an der engsten Stelle nur 0,13 mm breit. Die Fertigung dieser Fassung wird nicht empfohlen; beide Punkte sind in der V2.8.3 behoben. Die Abschnitte „Bekannte Punkte“ und „Was getestet ist“ unten beschreiben die V2.6.0.

</details>

## Bekannte Fehler

Keine Fassung ist in Hardware getestet. Die folgenden Punkte stammen aus den Prüfungen des Entwurfs und nicht aus dem Betrieb.

<a name="v26-1" id="v26-1"></a><a name="v260-1" id="v260-1"></a>

<details>
<summary><b>V2.6.0 (15)</b></summary>

- **Drei Stellen mit geringem Abstand zwischen einer Leiterbahn und einer Lötfläche.** Der Abstand beträgt 4,3 bis 5,0 mil (0,11 bis 0,13 mm) an U11 Pin 3, Q1 Pin 9 und U3 Pin 14. Das liegt über dem Mindestwert des Fertigers von 3,5 mil (0,09 mm), und die Prüfung der Entwurfsregeln meldet keinen Fehler.
- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1, F3 und F4 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.
- **Mikrofonmodul:** Die beiden Buchsenleisten für das Mikrofon haben einen Reihenabstand von 7,62 mm. Dieser Abstand ist nicht an einem INMP441-Modul überprüft.
- **Beschriftung auf der Unterseite:** Die Texte „Ausgang 1 - max. 5A“ und „Ausgang 2 - max. 5A“ liegen jeweils über vier abgedeckten Durchkontaktierungen. Der Druck kann an diesen Stellen leicht unterbrochen sein.
- **Spule L2 (ab V2.2.0):** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.

Fehler älterer Fassungen, die in einer späteren Fassung korrigiert sind:

- **V2.1.0: U12 (LM66100) sperrt keinen Rückstrom.** Der Freigabe-Pin von U12 liegt an Masse. Laut Datenblatt sperrt das Bauteil Rückstrom nur, wenn dieser Pin mit seinem Ausgang verbunden ist. Ab V2.2.0 korrigiert.
- **V2.1.0: Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers (2,4 bis 3,6 A). Ab V2.2.0 korrigiert.
- **V2.1.0 bis V2.5.0: Die Mikrofonanschlüsse liegen zu nah an der Stiftleiste J11.** Ein rundes INMP441-Modul würde die Stiftleiste J11 um etwa 2 mm überdecken. Das Mikrofonmodul und Stecker auf den Pins 2 bis 5 von J11 ließen sich dann nicht gleichzeitig verwenden. Die Pins 2 und 5 werden auch für den Bewegungsmelder verwendet. Ab V2.6.0 korrigiert: Der Abstand zwischen einem Modul mit 15 mm Durchmesser und Steckern auf J11 beträgt 1,90 mm.

Grenzen, die für alle Fassungen gelten:

- **Kupferflächen ohne Überlappung (V2.1.0 bis V2.8.2):** Mehrere Kupferflächen der Versorgung berühren sich nur an ihren Kanten. Die Fertigung dieser Fassungen wird nicht empfohlen; der Hinweis auf der Seite der jeweiligen Fassung nennt die Stellen. Das ist in der V2.8.3 behoben.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 7,5 A. Die Sicherungen F3 und F4 der Ausgänge haben einen Wert von je 7,5 A. Jeder Ausgang ist für einen Dauerstrom von 5 A ausgelegt, beide Ausgänge zusammen für 6 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt.
- **R47 und R48 bis V2.6.0** (330 Ω in den Datenleitungen) sind Schutzwiderstände. Wenn eine Datenleitung eine Versorgungsspannung von 24 V berührt, wird der Widerstand zerstört und die übrigen Bauteile bleiben unbeschädigt. Der Widerstand muss danach ersetzt werden. Ab V2.8.0 übernimmt eine Schutzstufe diese Aufgabe; siehe die Seiten dieser Fassungen.
- **Temperatursensor:** Der Mini verwendet denselben Sensortyp wie die Lite Dev (DS18B20U(MY), LCSC C22360666). Auf der Lite Dev V2.0.0 meldet ein Sensor dieses Typs eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Ob sich jeder Sensor dieses Typs so verhält, ist nicht bekannt.
- **Betrieb mit 5 V:** Am Eingang der Platine müssen mindestens etwa 4,6 V ankommen. Bei langen, dünnen Zuleitungen und hohem Strom sinkt die Versorgung des Pegelwandlers sonst unter 4,5 V.
- **Nur USB angeschlossen:** Der Pegelwandler ist dann versorgt und treibt die Datenleitung eines LED-Streifens, der keine Versorgung hat. Bis V2.6.0 begrenzt der Widerstand von 330 Ω den Strom auf etwa 12 mA.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Hauptsicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. An einer Platine wurde nichts gemessen.

</details>

## Was getestet ist

- In Hardware ist nichts getestet. Alle Fassungen haben den Status Entwurf.
- Automatische Prüfungen der Fassung V2.6.0 (ausgeführt am 26.11.2026): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (94 Bauteile, keine Abweichung bei den Anschlüssen). Eine eigene Verbindungsprüfung hat in den 56 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung.
- Die Schaltung der Fassung V2.2.0 wurde am 22.11.2026 Bauteil für Bauteil mit der Schaltung der Lite Dev verglichen. Die Bauteile, die von der Lite Dev abweichen, wurden gegen die Datenblätter geprüft. Dabei wurde kein Schaltungsfehler gefunden.
- Die Anschlussbelegung der integrierten Schaltungen und des ESP32-S3-Moduls wurde am 23.11.2026 mit den Datenblättern der Hersteller verglichen (Fassung V2.5.0). Dabei wurde kein Verdrahtungsfehler gefunden.
- Nicht geprüft: der Spannungsabfall im Leistungsweg bei einer Versorgung mit 5 V und die Erwärmung in einem Gehäuse. Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Die elektromagnetische Verträglichkeit wurde nicht untersucht.
- Diese Prüfungen beweisen nicht, dass die Platine funktioniert.

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Die Firmware ist WLED. Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben; die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt die Komponenten, ihre Lizenzen und den Quellcode. Die Pin-Belegung ist für die Fassungen V2.1.0 bis V2.6.0 gleich. Deshalb dient ein Paar fertiger Firmware-Images diesen Fassungen: ein Image für die erste Installation über den Onboard-USB-C-Anschluss und eines für Updates über die WLED-Oberfläche. Sie liegen im Ordner `firmware` der [V2.6.0](V2.6.0/firmware/README.md#deutsch); die README der Ordner `firmware` der V2.1.0 bis V2.5.0 verweist darauf und nennt ihre SHA256-Werte. Die V2.8.0 hat ein eigenes Paar Images in ihrem Ordner [`firmware`](V2.8.0/firmware/README.md#deutsch), weil die Firmware der V2.8.0 zusätzlich die Helligkeit der Status-LEDs einstellt (GPIO 16). Die V2.8.1 hat dieselbe Pin-Belegung wie die V2.8.0 und ein eigenes Paar Images in ihrem Ordner [`firmware`](V2.8.1/firmware/README.md#deutsch). Alle Images sind gebaut, aber noch nicht auf echter Hardware getestet. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Die Fertigungsdaten sind Exporte des Entwurfs aus EasyEDA Pro. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- V2.1.0 bis V2.6.0: Die Bestückungsdatei (CPL) enthält alle 94 Bauteile. Die BOM enthält 83 Bauteile. Die folgenden 11 Bauteile fehlen in der BOM: die Sicherungshalter F1, F3 und F4, die DC-Buchse J2, die Buchsenleisten J8 und J9 für das Mikrofon, die Stiftleiste J11, die Ausgangsklemmen J12 und J13, der Schiebeschalter SW1 und der Taster SW2. Die CPL-Datei nennt diese Bauteile. Alle sind bedrahtete Bauteile, die im Entwurf von der BOM ausgenommen sind.
- Schaltpläne als PDF gibt es für V2.1.0, V2.2.0, V2.3.0, V2.8.0, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 und V2.8.7. Für V2.4.0, V2.5.0 und V2.6.0 ist kein Schaltplan gezeichnet. V2.4.0 und V2.6.0 ändern die Schaltung nicht, sondern versetzen Anschlüsse auf der Platine. V2.5.0 verwendet eine andere USB-C-Buchse (HX TYPE-C 16P L10.0 statt TYPE-C-31-M-12).
- Die Dokumente der V2.1.0 bis V2.6.0 sind in deutscher Sprache, die der V2.8.0, der V2.8.1, der V2.8.2, der V2.8.3, der V2.8.4, der V2.8.5, der V2.8.6 und der V2.8.7 in englischer Sprache.
- Technische Dokumentation: (folgt)
- 3D-gedrucktes Gehäuse: Ordner [`enclosure/`](enclosure/README.md#deutsch) (Entwurf)
- Löt- und Inbetriebnahme-Anleitung: (folgt)

</details>

</details>
