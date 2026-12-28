<img src="../../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max V2.7.1">

# LED-Controller Max V2.7.1

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.7.1 is a revision of the [LED-Controller Max](../README.md). It is based on [V2.7.0](../V2.7.0/README.md). Date of the revision: 2026-12-20.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.
>
> **Copper weight for the order: 2 oz on the outer layers and on the inner layers.** The board is designed for this copper weight. Details are in the [README of the manufacturing files](manufacturing/README.md).

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.7.1</td><td align="center">2026‑12‑20</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.1_3d.png" alt="3D view of the LED-Controller Max V2.7.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_3d_top.png" width="100%" alt="Top side of the LED-Controller Max V2.7.1, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_3d_bottom.png" width="100%" alt="Bottom side of the LED-Controller Max V2.7.1, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_top.png" width="100%" alt="Top side of the bare board LED-Controller Max V2.7.1, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_bottom.png" width="100%" alt="Bottom side of the bare board LED-Controller Max V2.7.1, seen from below, rendered from the Gerber files"></td>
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
| Datasheet check | ❌ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) | ❌ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation | ❌ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check | ❌ | | |
| Firmware built | ✅ | | |

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending or no record for this older revision</sub>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-WROOM-1-N8R2 (8 MB flash, 2 MB quad PSRAM), soldered; onboard USB-C port J20 for the firmware |
| PCB | 4 copper layers, 2 oz on all layers, 100 × 100 mm, all parts on the top side |
| Power supply | 12 to 24 V at the XT60 connector J1, at the screw terminal J21 or at the DC socket J2; reverse polarity protection with two LM74700 controllers and MOSFETs; TVS diode 5.0SMDJ26A |
| Outputs | eight outputs for LED strips at the screw terminals J12 to J19 (+, data, −), all at the supply voltage; outputs 1 to 4 and 5 to 8 form two groups, each with its own fuse (F1, F1b: 15 A) and its own current measurement; each output has a fuse F3 to F10 (7.5 A); the DC socket J2 has the fuse F11 (5 A) |
| Level shifter | SN74HCT240 (U13) and a protection stage in each data output |
| 5 V supply | LMR36520 (U10) for the control electronics |
| 3.3 V supply | switching regulator LMR51610 (U21) |
| Network | Wi-Fi; Ethernet with the W5500 (U23) at the RJ45 socket J22 |
| Current measurement | two INA226 (U5 at 0x40, U9 at 0x41), one per group, each with a 1 mΩ measuring resistor (RS1, RS1b) |
| Fan | connector J10 (4 pins, 12 V from its own converter LMR51606, U20, switchable through GPIO 46, PWM, tacho); jumper JP3 for a 4-pin or a 3-pin fan |
| Sensors | temperature sensor DS18B20U (U17), infrared receiver TSOP4838 (U16), connectors for an INMP441 microphone module (J8, J9) and a motion sensor at the pin header J11 (which also carries I2C); input voltage on GPIO 3 |
| Controls | slide switch SW1 (status LEDs), push buttons SW2 (BOOT, also the button for WLED) and SW3 (RESET); status LEDs and the LEDs of the RJ45 socket dimmable by the firmware |

## Currents

- Each group of four outputs: at most 10 A continuous (group fuse F1 or F1b: 15 A). Each output: fuse 7.5 A.
- In total at most 15.5 A continuous with the flat lid (no fan) and at most 19 A with the fan lid and a running fan, with the air inside the enclosure at up to 45 °C. Both limits hold for every split between the two groups as long as each group stays at or below 10 A. The limit is the temperature of the ESP32-S3 module on the warm board. <sub><sup>*11</sup></sub>
- Planned in the firmware (not yet built): the brightness is reduced when the fan stops (no tacho signal while it should run) or when the temperature sensor U17 on the board reports overtemperature.
- DC socket J2: 5 A (fuse F11).
- The current values apply to 2 oz copper on all layers. They are calculated and have not been measured.

## Details

<a name="gpio-assignment" id="gpio-assignment"></a>

<details>
<summary><b>GPIO assignment</b></summary>

The pin assignment is printed on the board and listed in the [README of the firmware](firmware/README.md#pin-assignment). GPIO 35 drives LED output 8. For this reason the module must have quad PSRAM (N8R2); a module with octal PSRAM (for example N8R8) does not fit this board.

</details>

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). The netlist of the schematic was compared with the netlist of the board in EasyEDA Pro; the design rule check reports no errors.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (5)</b></summary>

- The revision has not been tested in hardware. This includes the firmware, the Ethernet connection, the protection stage and the entry into the download mode.
- Isolation of the network cable: the pins 9 and 10 of the RJ45 socket J22 are connected to the cable side inside the socket. On the board they are not used, but other copper is only about 0.64 mm away on all layers. By calculation, the isolation of 1500 V between network cable and board that the socket is specified for needs about 1.4 mm. The board therefore does not reach this value. The distance is taken from the Gerber files, not measured on a board. This is corrected in [V2.7.6](../V2.7.6/README.md).
- The board size of 100 × 100 mm is the largest size in the lowest price class of JLCPCB.
- Measurements on the first build: Wi-Fi signal strength with and without the build switch, the clock rate of a 400 kHz bus, the current measurement against a multimeter, the turn-on of the reverse-polarity protection, on the Max the crosstalk into the microphone, and the temperatures of the board at the current limits.
- The enclosure for this revision is in [`enclosure/`](enclosure/README.md); it is a design and not verified by a print.

</details>

<a name="changes-from-v27" id="changes-from-v27"></a><a name="changes-from-v270" id="changes-from-v270"></a>

<details>
<summary><b>Changes from V2.7.0</b></summary>

- ESD protection diodes sit directly at the output terminals. For outputs 1 to 4 the path was already short (5.95 mm) and stays. For outputs 5 to 8 the fuse column moves 1.14 mm to the left and the diodes move to the terminals. <sub><sup>*1</sup></sub>
- Damping resistors of 1 kilohm in the data lines of outputs 7 and 8, at the source end, and the two data lines that ran next to the microphone line are moved away from it. <sub><sup>*2</sup></sub>
- The 15 ground vias in the thermal pad of the 5 V regulator are replaced by 12 vias next to the pad, under the solder mask; the pad is connected to the ground copper without thermal relief and follows the land pattern of the manufacturer. By calculation the regulator runs about 1 K warmer than in V2.7.0 at a load of 1 A on the 5 V rail.
- The 9 ground vias in the exposed pad of the ESP32 module stay. They are the only vias in a pad on this board; elsewhere every via keeps at least 0.10 mm from the pads of surface-mounted parts.
- The area in front of the antenna of the ESP32 module, on the side opposite the feed point, is free of copper, parts and holes on all layers over a width of 15 mm (before: about 4.6 mm).
- Additional ground vias along the board edge and around the antenna of the ESP32 module. <sub><sup>*3</sup></sub>
- The footprint of the current-measuring shunt follows the land pattern of the manufacturer, and the sense lines of the current measurement are connected at the inner edges of the pads (four-wire measurement). The two shunts of the groups keep their tolerance of ±5 mil; the resistor R88 of the supply branch between the two shunts is turned by 90°, so that it keeps the assembly distance of JLCPCB to both shunts, and one via is moved. <sub><sup>*4</sup></sub>
- The power-good pin of the regulator is tied to ground, as the manufacturer recommends for an unused pin.
- The protection diode against overvoltage at the supply is replaced by a type with a higher pulse rating, with new pads. <sub><sup>*5</sup></sub>
- Lower on-resistance of the switching transistors and a larger capacitor at their gates. The turn-on behaviour of the transistors must be measured on the first build. <sub><sup>*6</sup></sub>
- The group fuses F1 and F1b stay 15 A. The fuse holder (XF-506P) is rated 15 A per contact, so with a 15 A fuse it runs at its limit; at the design current of 10 A per group it is loaded to 67 %.
- Firmware: the Wi-Fi transmit power stays at the default of the firmware (19.5 dBm). A build switch `WLED_TX_POWER` is added; a lower value is intended only after a measurement of the signal strength on the first build. <sub><sup>*7</sup></sub>
- Lettering on the board in upper case letters with a new font and a new title block ("LED-CONTROLLER" and "MAX V2.7.1"). <sub><sup>*8</sup></sub>
- The Schottky diode D13 between the 5 V regulator and the 5 V rail is a larger type (MBR230LSFT1G, SOD-123FL, 2 A) with copper areas at both pads. <sub><sup>*10</sup></sub>
- The 5 V pin (pin 6) of the pin header J11 may supply external devices with at most 0.3 A in total. <sub><sup>*10</sup></sub>
- The diodes D14 and D15, which supply the control part from both inputs, are now SS36 (60 V, 3 A). Their forward voltage is lower than that of the SS210 before, so they stay cooler.
- New current limits for the whole board: 15.5 A with the flat lid, 19 A with the fan lid, each group at most 10 A. <sub><sup>*11</sup></sub>
- All ceramic capacitors of type X5R are replaced by type X7R (rated up to 125 °C). Where the capacitance at the operating voltage would have become smaller, a larger case is used. The three output capacitors of the 12 V fan converter (C58 to C60) are now 1206 parts and sit closer to the inductor; the current loop at the output of the converter becomes shorter. <sub><sup>*12</sup></sub>
- Adjustments for the manufacture with 2 oz copper: between pads of different nets the solder mask bridges are now at least 0.20 mm wide on the whole board (smallest value 0.225 mm; before: 0.125 mm at the USB-C socket J20).
- RamsetTV logo and octopus on the bottom side, a small octopus on the top side.
- RJ45 shield clearance increased to 1.6 mm on all layers; C93, R108, R103 and R104 moved, LED traces near the connector re-routed, both shield legs linked again. <sub><sup>*9</sup></sub>

<sub>*1 The path from the terminal to the diode for outputs 5 to 8 is 5.4 mm; before it was 13.1 to 15.9 mm. Neighbouring parts and the shield wiring move with it.</sub><br>
<sub>*2 Resistors R29 and R30. The coupling length between the data line of output 6 and the microphone word-select line shrinks from 22.9 to 2.7 mm. Damping at the other outputs and a series resistor at output 1 are not possible. Edge time about 33 to 51 ns (calculated); a clock line of an SPI-type LED strip should stay below about 5 MHz. The crosstalk into the microphone must be measured on the first build.</sub><br>
<sub>*3 The board has 360 ground vias, 17 more than the previous revision.</sub><br>
<sub>*4 The measurement of the current must be compared with a multimeter on the first build.</sub><br>
<sub>*5 Diode 5.0SMDJ26A (BORN, C910143) instead of the earlier one; the clamping voltage stays suitable for the 24 V supply and the rated voltage of the regulator.</sub><br>
<sub>*6 Transistor BSC028N06LS3 G (C534316); gate capacitor from 220 nF to 470 nF (C513577).</sub><br>
<sub>*7 The switch is a patch (`tx_power_default.patch`) and a line `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; without the line the default applies.</sub><br>
<sub>*8 Font Fira Sans Condensed Bold: 59 mil for the main lettering on both sides, 55 mil for BOOT, 45 mil for the current note, the labels SCK, WS and GND at J8 and the labels of the fan header. The designators of the parts stay in the font of the design software (Calibri, 49.5 mil; TP_VINBUS 40 mil).</sub><br>
<sub>*9 The shield of the RJ45 socket is connected to ground through a resistor of 1 megohm (R108) in parallel with a capacitor of 1 nF (C93). A rule for the net of the shield keeps its copper at least 1.6 mm from every other net on all four layers. Measured on the Gerber files of this revision, the smallest distance from the shield copper to other copper is 1.60 mm on each layer. The two shield legs of the socket are linked by a track on the top layer between the pin rows, so that the shield is one copper group again (in the intermediate state it was split into four groups). The resistor R108 reaches the shield through the first inner layer. The resistors R103 and R104 of the LED lines move by 1.1 mm away from the second shield leg, and the lines ETH_ACT, ETH_LINK, ETH_LED_Y and ETH_LED_G near the socket are re-routed. On the cable side of the socket (pins 7 to 10) the copper of the other nets keeps at least 0.62 mm on all layers (before: 0.51 mm on the bottom layer). The distances are taken from the Gerber files, not measured on a board. Design rule check of the design software: 0 errors.</sub><br>
<sub>*10 The diode carries the whole current of the 5 V rail, including pin 6 of J11. By calculation, at the permitted total currents (15.5 A with the flat lid, 19 A with the fan lid, 45 °C inside the enclosure, upper values from the datasheet) its junction reaches about 90 °C at 0.3 A on J11; the limit used for this board is 110 °C (maximum 125 °C). The values are calculated with a model of the copper layers and have not been measured.</sub><br>
<sub>*11 Calculated with a model of the four copper layers made from the board file: air inside the enclosure 45 °C, heat transfer 8 W/m²K per side with the flat lid and 11 W/m²K with the fan lid and a running fan, losses with the upper values of the datasheets. The limits hold for every split of the current between the two groups up to 10 A per group (worst case: one group at 10 A). Every part keeps its junction at least 15 K below its maximum temperature. For the ESP32-S3 module the data sheet gives a maximum ambient temperature of 85 °C; this value is used directly as the limit for the board under the module, without an extra margin, and the module sets the limit. The result depends strongly on the heat transfer: with 5 instead of 8 W/m²K the limit with the flat lid drops to about 6.5 A, with 8 instead of 11 W/m²K the limit with the fan lid drops to about 12 A. If the fan stands still, the values without fan apply. The values are calculated and have not been measured.</sub><br>
<sub>*12 Capacitance values from the DC bias and temperature curves of the manufacturers, at the operating voltage and at the board temperature next to each capacitor at the current limits (67 to 78 °C, calculated). Each new capacitor reaches at least the effective capacitance of the earlier part, with two exceptions: the 22 µF capacitors at the 5 V regulator give 9.8 µF each at 5.3 V instead of 10.2 µF; with the loss of the earlier X5R parts at 77 °C both are about equal. The input capacitor C39 of the 3.3 V regulator changes from 22 µF (X5R) to 10 µF (X7R) and gives about 4.9 µF at 5.3 V instead of 10.1 µF; the data sheet of the regulator asks for at least 2.2 µF at the input, and C41 is connected in parallel. At the 3.3 V regulator (C42, C43) each 22 µF capacitor gives about 15 µF at 3.3 V and 77 °C (X5R before: 13.9 µF); the manufacturer specifies X7R with ±15 % over temperature, so the lowest possible value is 13.1 µF. All output capacitances stay above the minimum values in the data sheets of the regulators. Current loop at the output of the fan converter (capacitor, ground of the converter, inductor) for the nearest capacitor: 17.5 mm instead of 18.2 mm.</sub>

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`LED-Controller-Max_V2.7.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.1_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`LED-Controller-Max_V2.7.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.1_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_LED-Controller-Max_V2.7.1_top.pdf) of the top side with all designators |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure of this revision, with the full description |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max V2.7.1

Die V2.7.1 ist eine Fassung des [LED-Controllers Max](../README.md#deutsch). Sie baut auf der [V2.7.0](../V2.7.0/README.md#deutsch) auf. Datum der Fassung: 20.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.
>
> **Kupferstärke für die Bestellung: 2 oz auf den Außenlagen und auf den Innenlagen.** Die Platine ist für diese Kupferstärke ausgelegt. Einzelheiten stehen in der [README der Fertigungsdateien](manufacturing/README.md#deutsch).

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.7.1</td><td align="center">20.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/LED-Controller-Max_V2.7.1_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.1" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_3d_top.png" width="100%" alt="Oberseite des LED-Controllers Max V2.7.1, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_3d_bottom.png" width="100%" alt="Unterseite des LED-Controllers Max V2.7.1, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_top.png" width="100%" alt="Oberseite der unbestückten Platine LED-Controller Max V2.7.1, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/LED-Controller-Max_V2.7.1_bottom.png" width="100%" alt="Unterseite der unbestückten Platine LED-Controller Max V2.7.1, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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
| Datenblattkontrolle | ❌ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) | ❌ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation | ❌ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse | ❌ | | |
| Firmware erstellt | ✅ | | |

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend oder kein Nachweis zu dieser älteren Fassung</sub>
<!-- /checks -->

## Technische Daten

| Punkt | Wert |
|---|---|
| ESP-Modul | ESP32-S3-WROOM-1-N8R2 (8 MB Flash, 2 MB Quad-PSRAM), aufgelötet; Onboard-USB-C-Anschluss J20 für die Firmware |
| Platine | 4 Kupferlagen, 2 oz auf allen Lagen, 100 × 100 mm, alle Bauteile auf der Oberseite |
| Versorgung | 12 bis 24 V am XT60-Anschluss J1, an der Schraubklemme J21 oder an der DC-Buchse J2; Verpolschutz mit zwei LM74700-Controllern und MOSFETs; TVS-Diode 5.0SMDJ26A |
| Ausgänge | acht Ausgänge für LED-Streifen an den Schraubklemmen J12 bis J19 (+, Daten, −), alle mit der Versorgungsspannung; die Ausgänge 1 bis 4 und 5 bis 8 bilden zwei Gruppen mit je eigener Sicherung (F1, F1b: 15 A) und eigener Strommessung; jeder Ausgang hat eine Sicherung F3 bis F10 (7,5 A); die DC-Buchse J2 hat die Sicherung F11 (5 A) |
| Pegelwandler | SN74HCT240 (U13) und eine Schutzstufe in jedem Datenausgang |
| 5-V-Versorgung | LMR36520 (U10) für die Steuerelektronik |
| 3,3-V-Versorgung | Schaltregler LMR51610 (U21) |
| Netzwerk | WLAN; Ethernet mit dem W5500 (U23) an der RJ45-Buchse J22 |
| Strommessung | zwei INA226 (U5 an 0x40, U9 an 0x41), einer je Gruppe, jeder mit einem 1-mΩ-Messwiderstand (RS1, RS1b) |
| Lüfter | Anschluss J10 (4 Pins, 12 V aus einem eigenen Wandler LMR51606, U20, über GPIO 46 abschaltbar, PWM, Tacho); Jumper JP3 für einen Lüfter mit 4 oder 3 Anschlüssen |
| Sensoren | Temperatursensor DS18B20U (U17), Infrarot-Empfänger TSOP4838 (U16), Anschlüsse für ein Mikrofonmodul INMP441 (J8, J9) und einen Bewegungsmelder an der Stiftleiste J11 (die auch I2C führt); Eingangsspannung an GPIO 3 |
| Bedienung | Schiebeschalter SW1 (Status-LEDs), Taster SW2 (BOOT, zugleich Taster für WLED) und SW3 (RESET); Status-LEDs und die LEDs der RJ45-Buchse von der Firmware dimmbar |

## Ströme

- Jede Gruppe aus vier Ausgängen: höchstens 10 A Dauerstrom (Gruppensicherung F1 bzw. F1b: 15 A). Jeder Ausgang: Sicherung 7,5 A.
- Insgesamt höchstens 15,5 A Dauerstrom mit flachem Deckel (ohne Lüfter) und höchstens 19 A mit Lüfterdeckel und laufendem Lüfter, bei Luft im Gehäuse bis 45 °C. Beide Grenzen gelten für jede Aufteilung auf die beiden Gruppen, solange jede Gruppe höchstens 10 A führt. Die Grenze ist die Temperatur des ESP32-S3-Moduls auf der warmen Platine. <sub><sup>*11</sup></sub>
- In der Firmware geplant (noch nicht gebaut): Die Helligkeit wird gesenkt, wenn der Lüfter steht (kein Tachosignal, obwohl er laufen soll) oder wenn der Temperatursensor U17 auf der Platine Übertemperatur meldet.
- DC-Buchse J2: 5 A (Sicherung F11).
- Die Stromwerte gelten für 2 oz Kupfer auf allen Lagen. Sie sind gerechnet und nicht gemessen.

## Einzelheiten

<a name="gpio-belegung" id="gpio-belegung"></a>

<details>
<summary><b>GPIO-Belegung</b></summary>

Die Pin-Belegung ist auf der Platine gedruckt und steht in der [README der Firmware](firmware/README.md#deutsch). GPIO 35 steuert den LED-Ausgang 8. Das Modul muss deshalb Quad-PSRAM haben (N8R2); ein Modul mit Octal-PSRAM (zum Beispiel N8R8) passt nicht zu dieser Platine.

</details>

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Die Netzliste des Schaltplans wurde in EasyEDA Pro mit der Netzliste der Platine verglichen; die Entwurfsprüfung meldet keine Fehler.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (5)</b></summary>

- Die Fassung ist nicht in Hardware getestet. Das betrifft auch die Firmware, die Ethernet-Verbindung, die Schutzstufe und den Wechsel in den Download-Modus.
- Isolation des Netzwerkkabels: Die Stifte 9 und 10 der RJ45-Buchse J22 sind in der Buchse mit der Kabelseite verbunden. Auf der Platine sind sie nicht benutzt, anderes Kupfer liegt aber auf allen Lagen nur etwa 0,64 mm entfernt. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine, für die die Buchse angegeben ist, sind rechnerisch etwa 1,4 mm nötig. Die Platine erreicht diesen Wert deshalb nicht. Der Abstand stammt aus den Gerber-Dateien, nicht aus einer Messung an einer Platine. Das ist in der [V2.7.6](../V2.7.6/README.md#deutsch) berichtigt.
- Die Größe von 100 × 100 mm ist die größte Größe in der günstigsten Preisklasse von JLCPCB.
- Messungen am ersten Aufbau: Signalstärke des WLAN mit und ohne den Build-Schalter, die Taktrate eines 400-kHz-Busses, die Strommessung gegen ein Multimeter, das Einschalten des Verpolschutzes, beim Max das Übersprechen ins Mikrofon und die Temperaturen der Platine an den Stromgrenzen.
- Das Gehäuse für diese Fassung liegt in [`enclosure/`](enclosure/README.md#deutsch); es ist ein Entwurf und nicht durch einen Druck geprüft.

</details>

<a name="änderungen-gegenüber-der-v27" id="änderungen-gegenüber-der-v27"></a><a name="änderungen-gegenüber-der-v270" id="änderungen-gegenüber-der-v270"></a>

<details>
<summary><b>Änderungen gegenüber der V2.7.0</b></summary>

- ESD-Schutzdioden sitzen unmittelbar an den Ausgangsklemmen. Bei den Ausgängen 1 bis 4 war der Weg schon kurz (5,95 mm) und bleibt. Bei den Ausgängen 5 bis 8 rückt die Sicherungsspalte 1,14 mm nach links, und die Dioden rücken an die Klemmen. <sub><sup>*1</sup></sub>
- Dämpfungswiderstände von 1 Kiloohm in den Datenleitungen der Ausgänge 7 und 8, am Quellenende, und die beiden Datenleitungen, die neben der Mikrofonleitung verliefen, sind von ihr weggerückt. <sub><sup>*2</sup></sub>
- Die 15 Masse-Vias im Wärmepad des 5-V-Reglers werden durch 12 Vias neben dem Pad unter dem Lötstopplack ersetzt; das Pad ist ohne Wärmefalle an die Massefläche angebunden und folgt dem Landmuster des Herstellers. Laut Rechnung wird der Regler bei 1 A Last an der 5-V-Schiene etwa 1 K wärmer als in der V2.7.0.
- Die 9 Masse-Vias im freiliegenden Pad des ESP32-Moduls bleiben. Sie sind die einzigen Vias in einem Pad auf dieser Platine; sonst hält jedes Via mindestens 0,10 mm Abstand zu den Pads oberflächenmontierter Bauteile.
- Der Bereich vor der Antenne des ESP32-Moduls, auf der dem Speisepunkt gegenüberliegenden Seite, ist auf allen Lagen auf 15 mm Breite frei von Kupfer, Bauteilen und Löchern (vorher: etwa 4,6 mm).
- Zusätzliche Masse-Vias am Platinenrand und rund um die Antenne des ESP32-Moduls. <sub><sup>*3</sup></sub>
- Der Footprint des Messwiderstands für die Strommessung folgt dem Landmuster des Herstellers, und die Messleitungen der Strommessung sind an den inneren Padkanten angeschlossen (Vierleitermessung). Die beiden Shunts der Gruppen behalten ihre Toleranz von ±5 mil; der Widerstand R88 des Versorgungszweigs zwischen den beiden Shunts ist um 90° gedreht, damit er zu beiden Shunts den Bestückungsabstand von JLCPCB einhält, und ein Via ist verschoben. <sub><sup>*4</sup></sub>
- Der Power-Good-Pin des Reglers liegt auf Masse, wie der Hersteller es für einen unbenutzten Pin empfiehlt.
- Die Schutzdiode gegen Überspannung an der Versorgung ist durch einen Typ mit höherer Impulsleistung ersetzt, mit neuen Pads. <sub><sup>*5</sup></sub>
- Geringerer Durchlasswiderstand der Schalttransistoren und ein größerer Kondensator an deren Gates. Das Einschaltverhalten der Transistoren ist am ersten Aufbau zu messen. <sub><sup>*6</sup></sub>
- Die Gruppensicherungen F1 und F1b bleiben bei 15 A. Der Sicherungshalter (XF-506P) ist für 15 A je Kontakt ausgelegt; mit einer 15-A-Sicherung läuft er also an seiner Grenze. Beim Auslegungsstrom von 10 A je Gruppe ist er zu 67 % belastet.
- Firmware: Die WLAN-Sendeleistung bleibt beim Standardwert der Firmware (19,5 dBm). Ein Build-Schalter `WLED_TX_POWER` kommt hinzu; ein niedrigerer Wert ist nur nach einer Messung der Signalstärke am ersten Aufbau vorgesehen. <sub><sup>*7</sup></sub>
- Beschriftung auf der Platine in Großbuchstaben mit neuer Schrift und neuem Titelblock („LED-CONTROLLER“ und „MAX V2.7.1“). <sub><sup>*8</sup></sub>
- Die Schottky-Diode D13 zwischen dem 5-V-Regler und der 5-V-Schiene ist ein größerer Typ (MBR230LSFT1G, SOD-123FL, 2 A) mit Kupferflächen an beiden Pads. <sub><sup>*10</sup></sub>
- Pin 6 (5 V) der Stiftleiste J11 darf fremde Geräte mit insgesamt höchstens 0,3 A versorgen. <sub><sup>*10</sup></sub>
- Die Dioden D14 und D15, die den Steuerteil aus beiden Eingängen versorgen, sind jetzt SS36 (60 V, 3 A). Ihre Durchlassspannung ist kleiner als die der SS210 vorher, deshalb bleiben sie kühler.
- Neue Stromgrenzen für die ganze Platine: 15,5 A mit flachem Deckel, 19 A mit Lüfterdeckel, je Gruppe höchstens 10 A. <sub><sup>*11</sup></sub>
- Alle Keramikkondensatoren vom Typ X5R sind durch den Typ X7R ersetzt (zulässig bis 125 °C). Wo die Kapazität bei Betriebsspannung kleiner geworden wäre, hat das neue Teil eine größere Bauform. Die drei Ausgangskondensatoren des 12-V-Lüfterreglers (C58 bis C60) sind jetzt Bauform 1206 und sitzen näher an der Spule; der Stromkreis am Ausgang des Reglers wird kürzer. <sub><sup>*12</sup></sub>
- Anpassungen für die Fertigung mit 2 oz Kupfer: Zwischen Pads verschiedener Netze sind die Lötstopplack-Stege jetzt auf der ganzen Platine mindestens 0,20 mm breit (kleinster Wert 0,225 mm; vorher 0,125 mm an der USB-C-Buchse J20).
- RamsetTV-Logo und Oktopus auf der Unterseite, ein kleiner Oktopus auf der Oberseite.
- Abstand des RJ45-Schirms auf 1,6 mm auf allen Lagen vergrößert; C93, R108, R103 und R104 versetzt, LED-Leitungen am Stecker neu geführt, beide Schirmbeine wieder verbunden. <sub><sup>*9</sup></sub>

<sub>*1 Der Weg von der Klemme zur Diode beträgt bei den Ausgängen 5 bis 8 jetzt 5,4 mm; vorher waren es 13,1 bis 15,9 mm. Benachbarte Bauteile und die Schirmführung rücken mit.</sub><br>
<sub>*2 Widerstände R29 und R30. Die Koppellänge zwischen der Datenleitung von Ausgang 6 und der Wortauswahl-Leitung des Mikrofons sinkt von 22,9 auf 2,7 mm. Dämpfung an den anderen Ausgängen und ein Längswiderstand an Ausgang 1 sind nicht möglich. Flankenzeit etwa 33 bis 51 ns (gerechnet); eine Taktleitung eines LED-Streifens vom SPI-Typ sollte unter etwa 5 MHz bleiben. Das Übersprechen ins Mikrofon ist am ersten Aufbau zu messen.</sub><br>
<sub>*3 Die Platine hat 360 Masse-Vias, 17 mehr als die vorige Fassung.</sub><br>
<sub>*4 Die Strommessung ist am ersten Aufbau mit einem Multimeter zu vergleichen.</sub><br>
<sub>*5 Diode 5.0SMDJ26A (BORN, C910143) statt der bisherigen; die Klemmspannung bleibt für die 24-V-Versorgung und die Nennspannung des Reglers geeignet.</sub><br>
<sub>*6 Transistor BSC028N06LS3 G (C534316); Gate-Kondensator von 220 nF auf 470 nF (C513577).</sub><br>
<sub>*7 Der Schalter besteht aus einem Patch (`tx_power_default.patch`) und einer Zeile `-D WLED_TX_POWER=WIFI_POWER_17dBm` in `platformio_override.ini`; ohne die Zeile gilt der Standardwert.</sub><br>
<sub>*8 Schrift Fira Sans Condensed Bold: 59 mil für die Hauptbeschriftung auf beiden Seiten, 55 mil für BOOT, 45 mil für den Stromhinweis, die Beschriftung SCK, WS und GND an J8 und die Beschriftung des Lüfteranschlusses. Die Bezeichner der Bauteile bleiben in der Schrift der Entwurfssoftware (Calibri, 49,5 mil; TP_VINBUS 40 mil).</sub><br>
<sub>*9 Der Schirm der RJ45-Buchse ist über einen Widerstand von 1 Megaohm (R108) parallel zu einem Kondensator von 1 nF (C93) mit Masse verbunden. Eine Regel für das Schirmnetz hält sein Kupfer auf allen vier Lagen mindestens 1,6 mm von jedem anderen Netz entfernt. An den Gerber-Dateien dieser Fassung gemessen beträgt der kleinste Abstand des Schirmkupfers zu anderem Kupfer auf jeder Lage 1,60 mm. Die beiden Schirmbeine der Buchse sind durch eine Leiterbahn auf der Oberseite zwischen den Pinreihen verbunden, sodass der Schirm wieder eine einzige Kupfergruppe ist (im Zwischenstand war er in vier Gruppen geteilt). Der Widerstand R108 erreicht den Schirm über die erste Innenlage. Die Widerstände R103 und R104 der LED-Leitungen rücken um 1,1 mm vom zweiten Schirmbein weg, und die Leitungen ETH_ACT, ETH_LINK, ETH_LED_Y und ETH_LED_G an der Buchse sind neu geführt. Auf der Kabelseite der Buchse (Pins 7 bis 10) hält das Kupfer der anderen Netze auf allen Lagen mindestens 0,62 mm Abstand (vorher: 0,51 mm auf der Unterseite). Die Abstände stammen aus den Gerber-Dateien, nicht aus einer Messung an einer Platine. Designregelprüfung der Entwurfssoftware: 0 Fehler.</sub><br>
<sub>*10 Die Diode führt den ganzen Strom der 5-V-Schiene, einschließlich Pin 6 von J11. Laut Rechnung erreicht ihre Sperrschicht bei den zulässigen Gesamtströmen (15,5 A mit flachem Deckel, 19 A mit Lüfterdeckel, 45 °C im Gehäuse, obere Datenblattwerte) bei 0,3 A an J11 etwa 90 °C; die Grenze für diese Platine ist 110 °C (höchstens 125 °C). Die Werte sind mit einem Modell der Kupferlagen gerechnet und nicht gemessen.</sub><br>
<sub>*11 Gerechnet mit einem Modell der vier Kupferlagen aus der Platinendatei: Luft im Gehäuse 45 °C, Wärmeübergang 8 W/m²K je Seite mit flachem Deckel und 11 W/m²K mit Lüfterdeckel und laufendem Lüfter, Verluste mit den oberen Datenblattwerten. Die Grenzen gelten für jede Aufteilung des Stroms auf die beiden Gruppen bis 10 A je Gruppe (ungünstigster Fall: eine Gruppe mit 10 A). Jedes Bauteil bleibt mit seiner Sperrschicht mindestens 15 K unter seiner Höchsttemperatur. Für das ESP32-S3-Modul nennt das Datenblatt eine höchste Umgebungstemperatur von 85 °C; dieser Wert gilt ohne zusätzliche Reserve als Grenze für die Platine unter dem Modul, und das Modul setzt die Grenze. Das Ergebnis hängt stark vom Wärmeübergang ab: Mit 5 statt 8 W/m²K sinkt die Grenze mit flachem Deckel auf etwa 6,5 A, mit 8 statt 11 W/m²K die Grenze mit Lüfterdeckel auf etwa 12 A. Steht der Lüfter still, gelten die Werte ohne Lüfter. Die Werte sind gerechnet und nicht gemessen.</sub><br>
<sub>*12 Kapazitätswerte aus den Kennlinien der Hersteller für Gleichspannung und Temperatur, bei Betriebsspannung und bei der Platinentemperatur neben dem jeweiligen Kondensator an den Stromgrenzen (67 bis 78 °C, gerechnet). Jeder neue Kondensator erreicht mindestens die wirksame Kapazität des alten Teils, mit zwei Ausnahmen: Die 22-µF-Kondensatoren am 5-V-Regler liefern bei 5,3 V je 9,8 µF statt 10,2 µF; mit dem Verlust der alten X5R-Teile bei 77 °C sind beide etwa gleich. Der Eingangskondensator C39 des 3,3-V-Reglers wechselt von 22 µF (X5R) auf 10 µF (X7R) und liefert bei 5,3 V etwa 4,9 µF statt 10,1 µF; das Datenblatt des Reglers verlangt am Eingang mindestens 2,2 µF, und C41 liegt parallel. Am 3,3-V-Regler (C42, C43) liefert jeder 22-µF-Kondensator bei 3,3 V und 77 °C etwa 15 µF (X5R vorher: 13,9 µF); der Hersteller gibt X7R mit ±15 % über die Temperatur an, der kleinstmögliche Wert ist deshalb 13,1 µF. Alle Ausgangskapazitäten bleiben über den Mindestwerten in den Datenblättern der Regler. Stromkreis am Ausgang des Lüfterreglers (Kondensator, Masse des Reglers, Spule) für den nächsten Kondensator: 17,5 mm statt 18,2 mm.</sub>

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`LED-Controller-Max_V2.7.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Max_V2.7.1_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`LED-Controller-Max_V2.7.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Max_V2.7.1_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_LED-Controller-Max_V2.7.1_top.pdf) der Oberseite mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung, mit vollständiger Beschreibung |

</details>
