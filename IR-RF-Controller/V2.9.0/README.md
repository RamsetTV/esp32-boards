<img src="../../images/banner/ir-rf-controller.jpg" width="100%" alt="IR-RF-Controller V2.9.0">

# IR-RF-Controller V2.9.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.9.0 is the first revision of the small [IR-RF-Controller](../README.md). It controls devices by radio (433 and 868 MHz) and by infrared and is operated from Home Assistant. The ESP32-S3 module is soldered on the board. Eight infrared LEDs along the front edge point in different directions. The board has no DMX512, no relay and no expansion header; these functions are on the [Multi-Controller Pro](../../Multi-Controller/Pro/README.md). Date of the revision: 2026-12-31.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.9.0</td><td align="center">2026‑12‑31</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../images/IR-RF-Controller_V2.9.0_3d.png" alt="3D view of the IR-RF-Controller V2.9.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller V2.9.0, 3D view"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller V2.9.0, seen from below, 3D view"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller V2.9.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller V2.9.0, seen from below, rendered from the Gerber files"></td>
</tr>
<tr>
<td>Top side, 3D</td>
<td>Bottom side, 3D</td>
<td>Top side, bare board</td>
<td>Bottom side, bare board</td>
</tr>
</table>

## Before the first use

> [!CAUTION]
> - **3.5 mm socket J7:** no contact is ground. Only a bare infrared LED at the end of a cable may be connected, with the anode at the tip. [Details](#infrared)
> - **Own ESPHome configuration:** the infrared carrier must have a duty cycle of 19 %. With the usual 50 %, the current limiter U14 switches the infrared LEDs off. [Details](#infrared)
> - **Antennas:** both antennas are connected before the board transmits. The foot of an antenna may have a diameter of at most 11 mm; larger ones collide with the plugs of J1 and J7. [Details](#radio)

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

*The pictures of the bare board are rendered from the Gerber files of this revision in [`manufacturing/`](manufacturing/). No parts are shown.*

</details>

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test <sub><sup>*4</sup></sub> | ❌ |
| Datasheet check | ✅ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*1</sup></sub> | ⚠️ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*3</sup></sub> | ✅ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 Checked on 2027-01-01 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation. The check page always calculates with 1 oz copper outside and 0.5 oz inside, which matches this board. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. Reported smaller distances are between copper of the same net. Three solder pads of U8 are 0.249 mm wide; JLCPCB states 0.25 mm. Rounded, the value is met. JLCPCB states 0.20 mm between via holes and 0.45 mm between pad holes, but no value for a via hole next to a slot or mounting hole. The smallest such distance on this board is 0.37 mm.</sub><br>
<sub>*2 Calculated, not measured. In the closed enclosure, with the published firmware and the Bluetooth proxy on, the calculation allows a room temperature of 49 °C in the normal case of the enclosure model and 43 °C in the pessimistic case, with a margin of 15 K to the 85 °C of the ESP32-S3 module. The calculation needs the settings of the published firmware (processor clock 160 MHz, Wi-Fi power saving, limits of the infrared send time). Without them it is 44 °C and 37 °C.</sub><br>
<sub>*3 Checked in the model, not verified by a print.</sub><br>
<sub>*4 One point is measured on the first board: whether a radio module can send a carrier for a short time when the firmware restarts or crashes. If the firmware hangs, this could take up to 5 seconds, until the watchdog restarts the ESP32-S3.</sub>

</details>
<!-- /checks -->

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-S3-MINI-1-N8 (8 MB flash, no PSRAM) |
| PCB | 4 copper layers, 1 oz copper outside, 56 × 50 mm, all parts on the top side |
| Power supply | 5 V through USB-C, current demand below 1 A (calculated peak) |
| Radio | two modules E07-400MM10S (433 MHz) and E07-900MM10S (868 MHz) with CC1101, one SMA antenna connector each |
| Infrared transmitter | eight infrared LEDs VSMB2943SLX01 (940 nm) on the board, 3.5 mm socket for one external infrared LED, current limiter TPS2553-1 |
| Infrared range | about 13 m to the front, 9 m at 45° and 7 m at 90° to the side (calculated, not measured) |
| Infrared receiver | TSOP4838 (38 kHz) |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-S3 (firmware, log) |
| J5 | SMA | Antenna 433 MHz, foot up to 11 mm in diameter |
| J6 | SMA | Antenna 868 MHz, foot up to 11 mm in diameter |
| J7 | 3.5 mm socket | External infrared LED (printed "IR OUT"): tip anode, ring and sleeve cathode |
| SW1 | push button | Push button for the firmware (printed "BUTTON") |
| SW2 | push button | BOOT (GPIO0) |
| LED1 | LED, white | Power LED (printed "PWR"), dimmable through GPIO48 |
| LED2 | LED, green | Status LED (printed "STATUS"), dimmable through GPIO38 |
| TP1 to TP6 | test points on the bottom side | VBUS, 5V, 3V3, GND, TX and RX of UART0 |

The antenna connectors J5 and J6 and the infrared receiver U5 are soldered by hand. All other parts are intended for machine assembly. Not every designator is printed on the board. The [assembly drawing](manufacturing/Assembly_IR-RF-Controller_V2.9.0_top.pdf) shows all designators.

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied with 5 V through USB-C. The electronic fuse TPS259470A (U8) switches off at overvoltage. By calculation the threshold is between 5.53 V and 5.85 V, so it stays on at the permitted 5.50 V.
- A buck converter SY8089 (U11) generates the 3.3 V of the board.
- The USB-C input has a protection diode SMAJ15CA, the data lines have a protection device SRV05-4.

</details>

<a name="infrared" id="infrared"></a>

<details>
<summary><b>Infrared transmitter and receiver</b></summary>

- **Eight LEDs in four pairs.** The LEDs point to the front and to both sides in steps, so the board can stand on a shelf without being aimed at the device. The calculated pulse current is 190 to 198 mA at 5.5 V and about 138 mA at 5.0 V, with a duty cycle of 19 %.
- **Current limiter U14 (TPS2553-1).** If the transistor Q1 fails with a short circuit, U14 limits the current to 0.23 to 0.31 A and switches the infrared LEDs off after 5 to 10 ms. With a supply below 4.75 V the current can stay below this limit; then at most 77 mA flow through each LED (rated 100 mA) until the enable signal ends. U14 supplies the LEDs only while a code is sent: the enable signal IR_EN is a single hardware pulse of at most 1 s that ends without the processor, also when the program hangs. The firmware reads the fault output IR_FLT. After a fault the next code is possible after 30 s; after the fourth fault in a row the output stays off until the next start.
- **Capacitor and resistor behind U14 (C61, R17).** They supply the current pulses. The current through U14 stays below its limit while a code is sent (calculated: at most 0.21 A at 38 kHz, smallest limit 0.232 A).
- **Duty cycle.** These values apply to a duty cycle of 19 %, which the published configuration sets. An own ESPHome configuration with the usual 50 % makes U14 switch the infrared LEDs off. From about 22 % on this is possible. Codes without a carrier or with a carrier below 30 kHz are not sent by the published firmware.
- **3.5 mm socket J7.** According to the datasheet of the socket, the tip carries 5 V through the resistor R7 (56 Ω); ring and sleeve are the switched negative side of all infrared LEDs. No contact is ground. No contact may be connected to ground, to a metal enclosure or to another device.
- **Send time.** The firmware limits the infrared transmitter to 9 s within any 60 s and to 60 s within any 10 minutes, because the LEDs in the closed enclosure would otherwise become too warm. A usual remote control code takes 0.05 to 0.15 s.
- **Receiver U5.** The lens looks through the front wall of the enclosure, 15.7 mm away from the Wi-Fi antenna. The leads are not bent.

All values are calculated and have not been measured on a board.

</details>

<a name="radio" id="radio"></a>

<details>
<summary><b>Radio modules</b></summary>

- Both modules share one SPI bus. Each data line GDO0 has a pull-down resistor of 10 kΩ (R15, R16). After power-on and after a hardware reset the resistor holds the data line low, and the module sends no carrier (derived from the datasheet and the circuit, not measured).
- After a software restart or a crash, the ESP32-S3 can keep the state of its pins until the firmware sets them again. If this happens during a transmission, a carrier is possible until the firmware resets both modules, which is its first action after every start. If the firmware hangs, this can take up to 5 seconds, until the watchdog restarts the ESP32-S3. This has not been measured and is a point for the first board.
- The firmware limits the air time: 330 s per hour at 433.92 MHz and 33 s per hour at 868.30 MHz. These values stay below the limits of ETSI EN 300 220-2 V3.1.1 for these bands (10 % and 1 %).
- **Antennas:** the design leaves 0.22 mm between an antenna foot of 11 mm at J5 and a USB-C plug 12.35 mm wide, and 0.30 mm between a 3.5 mm plug of 10 mm and an antenna foot of 11 mm at J6 (calculated).
- The Wi-Fi antenna is inside the enclosure, close to the infrared LED at the left edge (5.8 mm). Espressif recommends 15 mm of free space. The effect on the range can only be measured on a board.

</details>

<a name="pin-assignment-esp32-s3" id="pin-assignment-esp32-s3"></a>

<details>
<summary><b>Pin assignment (ESP32-S3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | BOOT button (SW2) | strapping pin, 10 kΩ to 3.3 V |
| 1 | Infrared receiver | |
| 2 | GDO2 433 MHz | receive data |
| 4 | CS 433 MHz | 10 kΩ to 3.3 V |
| 5 | SPI MOSI | both radio modules |
| 6 | Push button SW1 | 10 kΩ to 3.3 V |
| 7 | GDO0 868 MHz | transmit data, 10 kΩ to GND |
| 13 | IR_FLT | fault output of U14, open drain, low = switched off |
| 14 | IR_EN | enable input of U14, 100 kΩ to GND |
| 15 | GDO2 868 MHz | receive data |
| 16 | CS 868 MHz | 10 kΩ to 3.3 V |
| 19 | USB D− | |
| 20 | USB D+ | |
| 38 | Status LED | |
| 40 | SPI MISO | both radio modules |
| 41 | SPI SCK | both radio modules |
| 42 | GDO0 433 MHz | transmit data, 10 kΩ to GND |
| 43 | TP5 (TX) | TXD0 |
| 44 | TP6 (RX) | RXD0 |
| 47 | Infrared transmitter | |
| 48 | Power LED | 100 kΩ to GND |

All other pins are not used.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **IR_FLT (GPIO13):** the pull-up is the internal one of the ESP32-S3.
- **IR_EN (GPIO14):** the published configuration generates it with an RMT channel (component `ir_tx_limit`). With a plain output that stays on, the infrared LEDs are no longer protected against a transistor that conducts only partly.
- **RMT channels:** the four transmit channels of the ESP32-S3 are all in use (infrared, 433 MHz, 868 MHz, IR_EN).
- **Download mode through USB-C:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on. This procedure is derived from the circuit and not yet tested on a board.
- **Start-up messages:** the boot ROM outputs its messages at TP5 (115200 baud). The log of the firmware goes to the USB-C port and to the network.

</details>

<a name="first-board" id="first-board"></a>

<details>
<summary><b>What is measured on the first board</b></summary>

| Measurement | Where | Expected (calculated) |
|---|---|---|
| Supplies | TP2 and TP3 against TP4 | 3.18 to 3.48 V at TP3 |
| Overvoltage cut-off | supply raised slowly to 5.9 V, TP1 and TP2 | off between 5.53 and 5.85 V |
| Peak current through U14 while sending | voltage at R17 (1 Ω) | at most 0.21 A, at 30 kHz 0.22 A; U14 does not switch off |
| Charging time at the first IR_EN | voltage at R17 and behind it | the limit ends after at most 4.3 ms |
| Peak current of the LEDs at 5.5 V | voltage at R6, R19, R21, R22 (15 Ω) | at most 200 mA |
| Bridged Q1 | current at the input, IR_FLT | off after 5 to 10 ms |
| Carrier of the radio modules at a restart, a crash and a hanging firmware during a transmission | GDO0 (R15, R16) and a receiver | no carrier after the reset of the modules; at most 5 s if the firmware hangs |
| Program stopped during a code | IR_EN | ends after the set length |
| Temperature after 2 hours | shield of the ESP32 module | at most 21 K above the room |
| Range of the infrared transmitter | 0°, 45°, 90° | 13, 9, 7 m |

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function ([`IR-RF-Controller_V2.9.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.9.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller_V2.9.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.9.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data in the subfolders `JLCPCB/` and `Other/`, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_IR-RF-Controller_V2.9.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller_V2.9.0_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware image; the firmware has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source file for the 3D-printed enclosure |

<a href="enclosure/README.md"><img src="enclosure/IR-RF-Controller_V2.9.0_enclosure_open.png" alt="3D view of the IR-RF-Controller V2.9.0 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller V2.9.0

Die V2.9.0 ist die erste Fassung des kleinen [IR-RF-Controllers](../README.md#deutsch). Er steuert Geräte über Funk (433 und 868 MHz) und über Infrarot und wird aus Home Assistant bedient. Das ESP32-S3-Modul ist auf die Platine gelötet. Acht Infrarot-LEDs an der Vorderkante zeigen in verschiedene Richtungen. Die Platine hat kein DMX512, kein Relais und keinen Erweiterungsanschluss; diese Funktionen hat der [Multi-Controller Pro](../../Multi-Controller/Pro/README.md#deutsch). Datum der Fassung: 31.12.2026.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.9.0</td><td align="center">31.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../images/IR-RF-Controller_V2.9.0_3d.png" alt="3D-Ansicht des IR-RF-Controllers V2.9.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers V2.9.0, 3D-Ansicht"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers V2.9.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller V2.9.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../images/IR-RF-Controller_V2.9.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller V2.9.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **3,5-mm-Buchse J7:** Kein Kontakt liegt an Masse. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels, mit der Anode an der Spitze. [Einzelheiten](#infrarot)
> - **Eigene ESPHome-Konfiguration:** Der Infrarot-Träger muss ein Tastverhältnis von 19 % haben. Bei den üblichen 50 % schaltet der Strombegrenzer U14 die Infrarot-LEDs ab. [Einzelheiten](#infrarot)
> - **Antennen:** Beide Antennen werden angeschlossen, bevor die Platine sendet. Der Fuß einer Antenne darf höchstens 11 mm Durchmesser haben; größere stoßen an die Stecker von J1 und J7. [Einzelheiten](#funk)

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

*Die Bilder der unbestückten Platine sind aus den Gerber-Dateien dieser Fassung in [`manufacturing/`](manufacturing/) erzeugt. Bauteile sind nicht dargestellt.*

</details>

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest <sub><sup>*4</sup></sub> | ❌ |
| Datenblattkontrolle | ✅ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*1</sup></sub> | ⚠️ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*2</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*3</sup></sub> | ✅ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Geprüft am 01.01.2027 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung. Die Prüfseite rechnet immer mit 1 oz Kupfer außen und 0,5 oz innen, das entspricht dieser Platine. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Gemeldete kleinere Abstände liegen zwischen Kupfer desselben Netzes. Drei Lötflächen von U8 sind 0,249 mm breit; JLCPCB nennt 0,25 mm. Gerundet ist der Wert eingehalten. JLCPCB nennt 0,20 mm zwischen Via-Bohrungen und 0,45 mm zwischen Lötlöchern, aber keinen Wert für eine Via-Bohrung neben einem Schlitz oder Befestigungsloch. Der kleinste solche Abstand auf dieser Platine beträgt 0,37 mm.</sub><br>
<sub>*2 Gerechnet, nicht gemessen. Im geschlossenen Gehäuse erlaubt die Rechnung mit der veröffentlichten Firmware und eingeschaltetem Bluetooth-Proxy eine Raumtemperatur von 49 °C im normalen und 43 °C im ungünstigen Fall des Gehäusemodells, mit 15 K Abstand zu den 85 °C des ESP32-S3-Moduls. Die Rechnung setzt die Einstellungen der veröffentlichten Firmware voraus (Prozessortakt 160 MHz, WLAN-Stromsparen, Grenzen der Infrarot-Sendezeit). Ohne sie sind es 44 °C und 37 °C.</sub><br>
<sub>*3 Im Modell geprüft, nicht durch einen Druck.</sub><br>
<sub>*4 Ein Punkt wird an der ersten Platine gemessen: ob ein Funkmodul beim Neustart oder Absturz der Firmware kurz einen Träger senden kann. Hängt die Firmware, könnte das bis zu 5 Sekunden dauern, bis der Watchdog den ESP32-S3 neu startet.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-S3-MINI-1-N8 (8 MB Flash, ohne PSRAM) |
| Leiterplatte | 4 Kupferlagen, außen 1 oz Kupfer, 56 × 50 mm, alle Bauteile auf der Oberseite |
| Stromversorgung | 5 V über USB-C, Strombedarf unter 1 A (gerechnete Spitze) |
| Funk | zwei Module E07-400MM10S (433 MHz) und E07-900MM10S (868 MHz) mit CC1101, je ein SMA-Antennenanschluss |
| Infrarot-Sender | acht Infrarot-LEDs VSMB2943SLX01 (940 nm) auf der Platine, 3,5-mm-Buchse für eine externe Infrarot-LED, Strombegrenzer TPS2553-1 |
| Reichweite Infrarot | etwa 13 m nach vorn, 9 m bei 45° und 7 m bei 90° zur Seite (gerechnet, nicht gemessen) |
| Infrarot-Empfänger | TSOP4838 (38 kHz) |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-S3 (Firmware, Protokoll) |
| J5 | SMA | Antenne 433 MHz, Fuß bis 11 mm Durchmesser |
| J6 | SMA | Antenne 868 MHz, Fuß bis 11 mm Durchmesser |
| J7 | 3,5-mm-Buchse | externe Infrarot-LED (Aufdruck „IR OUT“): Spitze Anode, Ring und Hülse Kathode |
| SW1 | Taster | Taster für die Firmware (Aufdruck „BUTTON“) |
| SW2 | Taster | BOOT (GPIO0) |
| LED1 | LED, weiß | Betriebs-LED (Aufdruck „PWR“), über GPIO48 dimmbar |
| LED2 | LED, grün | Status-LED (Aufdruck „STATUS“), über GPIO38 dimmbar |
| TP1 bis TP6 | Testpunkte auf der Unterseite | VBUS, 5V, 3V3, GND, TX und RX von UART0 |

Die Antennenbuchsen J5 und J6 und der Infrarot-Empfänger U5 werden von Hand gelötet. Alle übrigen Bauteile sind für die Maschinenbestückung vorgesehen. Nicht alle Bezeichner sind auf der Platine gedruckt. Der [Bestückungsplan](manufacturing/Assembly_IR-RF-Controller_V2.9.0_top.pdf) zeigt alle Bezeichner.

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C mit 5 V versorgt. Die elektronische Sicherung TPS259470A (U8) schaltet bei Überspannung ab. Rechnerisch liegt die Schwelle zwischen 5,53 V und 5,85 V, bei den erlaubten 5,50 V bleibt sie also eingeschaltet.
- Ein Abwärtswandler SY8089 (U11) erzeugt die 3,3 V der Platine.
- Der USB-C-Eingang hat eine Schutzdiode SMAJ15CA, die Datenleitungen haben einen Schutzbaustein SRV05-4.

</details>

<a name="infrarot" id="infrarot"></a>

<details>
<summary><b>Infrarot-Sender und -Empfänger</b></summary>

- **Acht LEDs in vier Paaren.** Die LEDs zeigen in Stufen nach vorn und zu beiden Seiten. So kann die Platine auf einem Regal stehen, ohne dass sie auf das Gerät gerichtet wird. Der gerechnete Impulsstrom beträgt 190 bis 198 mA bei 5,5 V und etwa 138 mA bei 5,0 V, bei einem Tastverhältnis von 19 %.
- **Strombegrenzer U14 (TPS2553-1).** Fällt der Transistor Q1 mit einem Kurzschluss aus, begrenzt U14 den Strom auf 0,23 bis 0,31 A und schaltet die Infrarot-LEDs nach 5 bis 10 ms ab. Bei einer Versorgung unter 4,75 V kann der Strom unter dieser Grenze bleiben; dann fließen höchstens 77 mA durch jede LED (erlaubt sind 100 mA), bis das Freigabesignal endet. U14 versorgt die LEDs nur, während ein Code gesendet wird: Das Freigabesignal IR_EN ist ein einzelner Hardware-Impuls von höchstens 1 s, der ohne Zutun des Prozessors endet, auch wenn das Programm hängt. Die Firmware liest den Fehlerausgang IR_FLT. Nach einem Fehler ist der nächste Code nach 30 s möglich; nach dem vierten Fehler in Folge bleibt der Ausgang bis zum nächsten Start aus.
- **Kondensator und Widerstand hinter U14 (C61, R17).** Sie liefern die Stromimpulse. Der Strom durch U14 bleibt beim Senden unter seiner Grenze (gerechnet: höchstens 0,21 A bei 38 kHz, kleinste Grenze 0,232 A).
- **Tastverhältnis.** Diese Werte gelten für das Tastverhältnis von 19 %, das die veröffentlichte Konfiguration einstellt. Eine eigene ESPHome-Konfiguration mit den üblichen 50 % führt dazu, dass U14 die Infrarot-LEDs abschaltet. Möglich ist das ab etwa 22 %. Codes ohne Träger oder mit einem Träger unter 30 kHz sendet die veröffentlichte Firmware nicht.
- **3,5-mm-Buchse J7.** Laut Datenblatt der Buchse führt die Spitze 5 V über den Widerstand R7 (56 Ω); Ring und Hülse sind die geschaltete Minusseite aller Infrarot-LEDs. Kein Kontakt liegt an Masse. Kein Kontakt darf mit Masse, einem Metallgehäuse oder einem anderen Gerät verbunden werden.
- **Sendezeit.** Die Firmware begrenzt den Infrarot-Sender auf 9 s innerhalb von 60 s und auf 60 s innerhalb von 10 Minuten, weil die LEDs im geschlossenen Gehäuse sonst zu warm würden. Ein üblicher Fernbedienungscode dauert 0,05 bis 0,15 s.
- **Empfänger U5.** Die Linse schaut durch die Vorderwand des Gehäuses, 15,7 mm von der WLAN-Antenne entfernt. Die Anschlüsse werden nicht gebogen.

Alle Werte sind gerechnet und an keiner Platine gemessen.

</details>

<a name="funk" id="funk"></a>

<details>
<summary><b>Funkmodule</b></summary>

- Beide Module teilen sich einen SPI-Bus. Jede Datenleitung GDO0 hat einen Widerstand von 10 kΩ gegen Masse (R15, R16). Nach dem Einschalten und nach einem Hardware-Reset hält der Widerstand die Datenleitung auf 0 V, und das Modul sendet keinen Träger (aus Datenblatt und Schaltung abgeleitet, nicht gemessen).
- Nach einem Software-Neustart oder einem Absturz kann der ESP32-S3 den Zustand seiner Anschlüsse behalten, bis die Firmware sie neu setzt. Geschieht das während einer Sendung, ist ein Träger möglich, bis die Firmware beide Module zurücksetzt; das ist ihre erste Aktion nach jedem Start. Hängt die Firmware, kann das bis zu 5 Sekunden dauern, bis der Watchdog den ESP32-S3 neu startet. Das ist nicht gemessen und ein Punkt für die erste Platine.
- Die Firmware begrenzt die Sendezeit: 330 s je Stunde bei 433,92 MHz und 33 s je Stunde bei 868,30 MHz. Diese Werte liegen unter den Grenzen der ETSI EN 300 220-2 V3.1.1 für diese Bänder (10 % und 1 %).
- **Antennen:** Der Entwurf lässt 0,22 mm zwischen einem Antennenfuß von 11 mm an J5 und einem USB-C-Stecker von 12,35 mm Breite und 0,30 mm zwischen einem 3,5-mm-Stecker von 10 mm und einem Antennenfuß von 11 mm an J6 (gerechnet).
- Die WLAN-Antenne liegt im Gehäuse nahe an der Infrarot-LED am linken Rand (5,8 mm). Espressif empfiehlt 15 mm freien Raum. Die Wirkung auf die Reichweite lässt sich erst an einer Platine messen.

</details>

<a name="pinbelegung-esp32-s3" id="pinbelegung-esp32-s3"></a>

<details>
<summary><b>Pinbelegung (ESP32-S3)</b></summary>

| GPIO | Funktion | Bemerkung |
|---|---|---|
| 0 | Taster BOOT (SW2) | Strapping-Pin, 10 kΩ gegen 3,3 V |
| 1 | Infrarot-Empfänger | |
| 2 | GDO2 433 MHz | Empfangsdaten |
| 4 | CS 433 MHz | 10 kΩ gegen 3,3 V |
| 5 | SPI MOSI | beide Funkmodule |
| 6 | Taster SW1 | 10 kΩ gegen 3,3 V |
| 7 | GDO0 868 MHz | Sendedaten, 10 kΩ gegen GND |
| 13 | IR_FLT | Fehlerausgang von U14, offener Drain, 0 V = abgeschaltet |
| 14 | IR_EN | Freigabeeingang von U14, 100 kΩ gegen GND |
| 15 | GDO2 868 MHz | Empfangsdaten |
| 16 | CS 868 MHz | 10 kΩ gegen 3,3 V |
| 19 | USB D− | |
| 20 | USB D+ | |
| 38 | Status-LED | |
| 40 | SPI MISO | beide Funkmodule |
| 41 | SPI SCK | beide Funkmodule |
| 42 | GDO0 433 MHz | Sendedaten, 10 kΩ gegen GND |
| 43 | TP5 (TX) | TXD0 |
| 44 | TP6 (RX) | RXD0 |
| 47 | Infrarot-Sender | |
| 48 | Betriebs-LED | 100 kΩ gegen GND |

Alle übrigen Pins sind nicht belegt.

</details>

<a name="hinweise-zur-firmware" id="hinweise-zur-firmware"></a>

<details>
<summary><b>Hinweise zur Firmware</b></summary>

- **IR_FLT (GPIO13):** Der Pull-up ist der interne des ESP32-S3.
- **IR_EN (GPIO14):** Die veröffentlichte Konfiguration erzeugt das Signal mit einem RMT-Kanal (Komponente `ir_tx_limit`). Mit einem einfachen Ausgang, der eingeschaltet bleibt, sind die Infrarot-LEDs nicht mehr gegen einen nur teilweise leitenden Transistor geschützt.
- **RMT-Kanäle:** Alle vier Sendekanäle des ESP32-S3 sind belegt (Infrarot, 433 MHz, 868 MHz, IR_EN).
- **Download-Modus über USB-C:** nur nötig, wenn esptool keine Verbindung über USB bekommt. Der Taster BOOT (SW2) wird gehalten, während die Platine eingeschaltet wird. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine erprobt.
- **Meldungen beim Start:** Das Boot-ROM gibt seine Meldungen an TP5 aus (115200 Baud). Das Protokoll der Firmware geht an den USB-C-Anschluss und ins Netzwerk.

</details>

<a name="erste-platine" id="erste-platine"></a>

<details>
<summary><b>Was an der ersten Platine gemessen wird</b></summary>

| Messung | Ort | erwartet (gerechnet) |
|---|---|---|
| Versorgungen | TP2 und TP3 gegen TP4 | 3,18 bis 3,48 V an TP3 |
| Abschaltung bei Überspannung | Versorgung langsam bis 5,9 V, TP1 und TP2 | aus zwischen 5,53 und 5,85 V |
| Spitzenstrom durch U14 beim Senden | Spannung an R17 (1 Ω) | höchstens 0,21 A, bei 30 kHz 0,22 A; U14 schaltet nicht ab |
| Ladezeit beim ersten IR_EN | Spannung an R17 und dahinter | die Begrenzung endet nach höchstens 4,3 ms |
| Spitzenstrom der LEDs bei 5,5 V | Spannung an R6, R19, R21, R22 (15 Ω) | höchstens 200 mA |
| Q1 überbrückt | Strom am Eingang, IR_FLT | aus nach 5 bis 10 ms |
| Träger der Funkmodule bei Neustart, Absturz und hängender Firmware während einer Sendung | GDO0 (R15, R16) und ein Empfänger | kein Träger nach dem Zurücksetzen der Module; höchstens 5 s, wenn die Firmware hängt |
| Programm während eines Codes angehalten | IR_EN | endet nach der eingestellten Länge |
| Temperatur nach 2 Stunden | Blechdeckel des ESP32-Moduls | höchstens 21 K über dem Raum |
| Reichweite des Infrarot-Senders | 0°, 45°, 90° | 13, 9, 7 m |

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDFs: die gezeichneten Blätter in A4, nach Funktionen geteilt ([`IR-RF-Controller_V2.9.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.9.0_schematic_sheets_A4.pdf)), und die Übersicht in A3 mit allen Bauteilen in der Anordnung der Platine ([`IR-RF-Controller_V2.9.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.9.0_schematic_overview_A3.pdf)). Die PDFs sind auf Englisch. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten in den Unterordnern `JLCPCB/` und `Other/`, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_IR-RF-Controller_V2.9.0_top.pdf`](manufacturing/Assembly_IR-RF-Controller_V2.9.0_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertiges Firmware-Image; die Firmware ist auf dieser Platinenfassung nicht erprobt |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldatei für das 3D-gedruckte Gehäuse |

<a href="enclosure/README.md#deutsch"><img src="enclosure/IR-RF-Controller_V2.9.0_enclosure_open.png" alt="3D-Ansicht des IR-RF-Controllers V2.9.0 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
