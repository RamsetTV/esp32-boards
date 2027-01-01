<img src="../../../images/banner/ir-rf-controller-dev.jpg" width="100%" alt="IR-RF-Controller Dev V2.8.3">

# IR-RF-Controller Dev V2.8.3

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V2.8.3 is a revision of the [IR-RF-Controller Dev](../README.md) with a plug-in ESP32 DevKitC. It is based on [V2.8.2](../V2.8.2/README.md). The pin assignment of the ESP32 is the one of V2.8.0, with one exception: from V2.8.1, GPIO39 carries the push button and the measurement of the DMX OUT driver current. Date of the revision: 2026-12-27.

> [!WARNING]
> **Do not build this board any more.** The Dev is discontinued, V2.8.3 is its last revision. The successor with a soldered ESP32-S3 module, LAN and PoE is the [Multi-Controller Pro](../../../Multi-Controller/Pro/README.md). A smaller board without DMX512, relay and expansion header is the [IR-RF-Controller V2.9.0](../../V2.9.0/README.md).
>
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V2.8.3</td><td align="center">2026‑12‑27</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d.png" alt="3D view of the IR-RF-Controller Dev V2.8.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d_top.png" width="100%" alt="Top side of the IR-RF-Controller Dev V2.8.3, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d_bottom.png" width="100%" alt="Bottom side of the IR-RF-Controller Dev V2.8.3, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_top.png" width="100%" alt="Top side of the bare board IR-RF-Controller Dev V2.8.3, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_bottom.png" width="100%" alt="Bottom side of the bare board IR-RF-Controller Dev V2.8.3, seen from below, rendered from the Gerber files"></td>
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
> - **3.5 mm socket J7:** no contact is ground. Only a bare infrared LED at the end of a cable may be connected. If the sleeve or another switched contact touches ground, for example through a metal enclosure or the cable of another device, all infrared LEDs carry current continuously and the board becomes hot (up to about 85 °C at the enclosure next to the LEDs, calculated). The fuse does not react. In this case the plug is pulled out of J7 and the board is disconnected from the supply. [Details](#ir-fault)
> - **Fog machine on DMX OUT:** the firmware cannot stop the fog when the board has no supply or when the DMX cable is pulled out during the fog. [Details](#technical-data)
> - **Infrared transmitter:** if the transistor Q1 fails with a short circuit, a continuous current flows, and the resistors and infrared LEDs exceed their limits. The fuse at the input does not react. [Details and what to do](#ir-fault)

**Radio modules after a restart:** if the ESP32 restarts while a radio module transmits, the module can continue to send a carrier until it is reset. Firmware published before 31 December 2026 does not reset the modules in the safe mode of ESPHome; the current firmware resets them first after every start. In the download mode no firmware runs: there the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at the data line GDO0 of each module would prevent it in every case; this revision does not have these resistors. All of this is derived from the datasheets, the circuit and the program. It has not been observed or measured on a board. [Details](firmware/README.md#radio-modules-after-a-restart)

<a name="ir-fault" id="ir-fault"></a>

<details>
<summary><b>Infrared transmitter: continuous current after a fault</b></summary>

All values in this section are calculated, not measured.

- **What happens:** all infrared LEDs are switched by the transistor Q1. If Q1 fails with a short circuit between drain and source, the LEDs carry current continuously, about 0.6 A in total and about 3 W. The same happens when a switched contact of the 3.5 mm socket J7 is connected to ground. The time limit of the firmware has no effect in this case, and the fuse at the input does not react, because the current is below its limit. A control signal that stays on does not cause this fault: the capacitor C19 separates it from the gate.
- **Effect:** the resistors R6, R19 and R21 to R23 carry up to about 1.4 to 2.8 times their rated load and reach about 120 °C, up to about 160 °C in the unfavourable case (5.25 V, room temperature 35 °C). The infrared LEDs carry about 0.2 A continuously, twice their rated current, and reach about 115 °C to 135 °C, up to about 160 °C; their limit is 100 °C. The enclosure reaches about 85 °C at the screws next to the LEDs and at the LED openings, up to about 110 °C in the unfavourable case. This is above the softening temperature of ASA and ABS (about 100 °C, data sheet values). PETG (about 78 °C) and PLA soften earlier and are not suitable.
- **How to recognise it:** the infrared LEDs light continuously. The camera of many phones shows this as a weak light. The board has to be disconnected from the supply in this case.

What can be done on a board of this revision:

- **Without the infrared transmitter:** R6, R19, R22 and R7 are not fitted, or are removed. Then no current can flow through the infrared LEDs and the socket J7. The infrared receiver and all other functions are not affected.
- **With a reduced range:** R6 is fitted with 39 Ω and R19, R21, R22 and R23 with 27 Ω (size 1206, 0.5 W), and R7 with 150 Ω (size 0603, 0.25 W). In case of the fault the current is then about 0.2 A, the LEDs carry less than 80 mA, and the resistors stay at or below about 105 °C. The range of the infrared transmitter falls to about 60 %.
- **A fuse cannot be added afterwards** without cutting tracks: the resistors are connected to the 5 V track at separate points.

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
| Datasheet check <sub><sup>*1</sup></sub> | ✅ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) | ❌ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Thermal simulation | ❌ | | |
| Enclosure fit check <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware built | ✅ | | |

<details>
<summary><b>Notes *1 to *4</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 All parts were checked on the final state without deviation. The calculated pulse current of the infrared LEDs LED2 and LED3 (TSAL6100) is about 180 mA and up to about 230 mA in the worst case, at a duty cycle of 33 %; the curve in the datasheet permits about 300 mA at this duty cycle and pulse length (read from the curve).</sub><br>
<sub>*2 Checked on 2026-12-29 with the published Gerber files of this revision, using the DFM check of JLCPCB. The check page always calculates with 1.6 mm thickness and 1 oz copper, which matches this board; the limits were also checked directly in the Gerber files. The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. No message requires a change to the board. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub><br>
<sub>*3 Values of V2.8.0 carried over, changes calculated in addition; calculated, not measured. The calculation requires the limit of the infrared transmission time in the firmware. **Recommended room temperature: at most 29 °C** (pessimistic case of the enclosure model); in the normal case of the model it is 38 °C. These values apply with the enclosure of this revision, with DMX OUT sending and an average Wi-Fi load, relay and infrared off. With the relay switched on permanently and infrared transmission at the limit of the firmware it is 21 °C (normal case 33 °C). The limiting part is the 3.5 mm socket J7 (70 °C, stated only by the distributor). Semiconductors, modules, fuses, inductors and capacitors keep a margin of 15 K to their maximum operating temperature. The push button, the indicator LEDs, the antenna sockets, the USB-C socket, the XLR connectors and J7 keep a margin of only 5 K (USB-C and XLR 80 °C, push button and J7 70 °C, the others 85 °C).</sub><br>
<sub>*4 Checked with the data of V2.8.0; the changes of V2.8.1 and V2.8.2 concern only parts inside the enclosure, and the new infrared LEDs of V2.8.3 have the same position and fit the same openings.</sub>

</details>
<!-- /checks -->

## Technical data

The technical data, the connectors, the pin assignment and the notes for the firmware of [V2.6.0](../V2.6.0/README.md#technical-data) apply, with the changes listed above and in [V2.7.0](../V2.7.0/README.md), [V2.8.0](../V2.8.0/README.md), [V2.8.1](../V2.8.1/README.md) and [V2.8.2](../V2.8.2/README.md).

- DMX IN and DMX OUT are galvanically isolated from the rest of the board (one common isolated supply for both ports); both ports are marked ISO on the board. Pin 1 of both XLR connectors is the isolated DMX common.
- DMX IN is a 3-pin XLR plug (male), DMX OUT a 3-pin XLR socket (female). The DMX standard specifies 5-pin XLR; 3-pin XLR is used here because most devices in this class use it. Pin 1 is common, pin 2 Data −, pin 3 Data +, as in the 5-pin assignment.
- The slide switch SW2 next to DMX IN sets the termination. Position TERM ON (slider to the left): 120 Ω between Data + and Data − of DMX IN, DMX OUT is a separate port. Position OFF / THRU (slider to the right): no termination, DMX IN is connected straight through to the DMX OUT socket. In the position THRU the switch "DMX OUT transmitter" has to stay off, because the transmitter would drive the same line as the console. The direction of the slider is taken from the datasheet drawing of the switch and has not been measured; it has to be checked with a multimeter at the first build.
- DMX OUT: after power-up the driver is off and no data are sent until the switch "DMX OUT transmitter" is turned on. The only exception: if the transmitter was on when the board lost its supply or restarted, it sends the value 0 for 10 seconds. While it is on, a complete packet with start code 0 is sent about every 30 ms, also when no value changes (BREAK 176 µs, MAB 20 µs). The packet always contains all 512 channels.
- **Fog safety and loss of Home Assistant:** the maximum fog time runs on the board and also applies without Home Assistant. In addition, the firmware checks every second that fog is sent only while this time is running. In earlier firmware the switch "Fog" was shown as on when its start had been blocked, and a change of the fog density could then start fog without the maximum time; this gap is closed. Without Home Assistant, DMX OUT continues to send the last values. After 15 minutes (adjustable) the fog is switched off and all channels are set to 0; the return of Home Assistant does not switch the fog on again. If the board restarts while DMX OUT is sending (crash, watchdog, supply dip, OTA update), it sends the value 0 on all channels for 10 seconds, before the network starts, and then switches the transmitter off. Many devices hold the last values when the DMX signal ends; without this step a fog machine could continue after a crash. I have checked this in a simulation, not on hardware. The firmware cannot stop the fog when the board has no supply or when the DMX cable is pulled out during the fog. If the fog machine has a setting for the loss of the DMX signal, set it to "off" (blackout), not to "hold". See the [README of the firmware](firmware/README.md#operation).
- DMX IN: only packets with start code 0 are evaluated. The received values are reported to Home Assistant and do not switch any output. After 1.5 s without a valid packet, and after power-up without a DMX signal, the signal is reported as lost; the values keep their last state. Slots with a faulty stop bit are not discarded.
- The current of the DMX OUT driver is measured. Above 100 mA of extra current the firmware switches the transmitter off and tries again every 30 s; the push button shares GPIO39 with this measurement. The threshold is calculated and has not been checked on hardware. A short circuit between Data + and Data − is meant to be recognised. A short circuit of a single wire to the DMX common can remain unrecognised, depending on the transmitted values; the transceiver then limits the current itself, and its temperature stays within the limits (calculated). A short circuit on the DMX OUT cable is also limited by the transceiver to 200 mA and ends with its thermal shutdown; the 10 Ω series resistors are overloaded during such a short circuit, so a permanent short circuit has to be avoided. A DMX line needs exactly one terminator, at its far end. With more terminators the driver current rises, and the current guard may switch the output off and report a bus fault.
- The 3-pin XLR socket DMX OUT connects its metal parts (mounting flange and latch) to pin 1, the isolated DMX common; the connector type has no separate ground contact. In a conductive front panel that is connected to earth, this bridges the isolation of DMX OUT. To keep the isolation, an insulating layer is placed between the connector flange and the front panel (for example polyimide (Kapton) foil or a plastic washer), and the connector is fastened with plastic screws or with screws in insulating bushes and washers, because metal screws through the flange would connect it to the panel again. A non-conductive front panel needs no such measure. The metal parts of the DMX IN plug have no connection.
- A metal enclosure strongly attenuates Wi-Fi; this board uses Wi-Fi and is intended for a plastic enclosure. The enclosure has to be printed in ASA or ABS, because PETG and PLA soften at the board temperatures reached in operation.
- The firmware limits the infrared transmitter to 50 % transmit time within any 60 s and to 10 % averaged over 10 minutes. Continuous transmission would overheat the board in the closed enclosure.
- **3.5 mm socket J7 (external infrared transmitter):** no contact of this socket is ground. According to the circuit, one contact carries 5 V through the resistor R7 (56 Ω); the others, including the sleeve, are the switched negative side of all infrared LEDs. Only a bare infrared LED at the end of a cable may be connected. No contact may be connected to ground, to a metal enclosure or to another device: a connection of the switched contacts to ground makes all infrared LEDs light continuously, past the time limit of the firmware, overloads LEDs and resistors (about 0.6 A and 3 W, calculated) and does not trip the fuse. The position of the contacts at tip, ring and sleeve has not been measured and has to be checked with a multimeter at the first build.
- **USB-C socket J1:** it supplies the board with 5 V and has no data lines; the firmware is loaded through the USB port of the DevKit or over Wi-Fi. Ceramic capacitors of 66 µF (nominal value) lie on this supply without a limit of the inrush current; USB 2.0 names 10 µF at most. A weak USB port, for example of a computer, can therefore switch off briefly when the board is plugged in. A power supply for 5 V and at least 1.5 A is intended, as printed on the board.
- **Board:** two copper layers with 1 oz. The board is not suitable for 2 oz, nor for black or white solder mask, because the solder mask bridges between the pins of U9 and of J1 are 0.12 mm wide (published limits of JLCPCB: 0.20 mm for 2 oz, 0.13 mm for black and white).
- **DevKit:** a DevKit with an ESP32-WROVER module is not suitable, because this module uses GPIO16 and GPIO17 for its own memory; the board uses both pins for DMX.

## Details

<a name="circuit" id="circuit"></a>

<details>
<summary><b>Circuit</b></summary>

The schematic is available as PDF in the folder [`schematic/`](schematic/). Compared with V2.8.0 the circuit has the shunt R_S1 and R_S2 with the divider R_F, R_SW and R13 for the current measurement, and the changed parts listed on the page of [V2.8.1](../V2.8.1/README.md) and above.

</details>

## Changes from V2.8.2

- The infrared LEDs LED2 and LED3 are now TSAL6100 (Vishay) instead of IR333-A: the datasheet of the previous type does not cover the pulse current of this circuit. The duty cycle of the infrared carrier in the firmware is 33 % instead of the 50 % that the firmware of the previous revision used until 31 December 2026. The calculated range of all four LEDs together is about 20 % larger along the axis than before; for LED4 and LED7 alone it is about 7 % smaller. The holes, the position and the polarity are the same.
- The name and the revision of the board are printed at the top edge of the bottom side. The lines of the pin list start at a common left edge on both sides; on the top side the list is moved down, away from the labels of the pin strip J3.
- The type of each infrared LED is printed below its designator: 6100 at LED2 and LED3 (TSAL6100), 6400 at LED4 and LED7 (TSAL6400).
- The new revision number is printed on the board.

Circuit, all other parts, part positions, copper, pin assignment, enclosure and the outline are the same as in V2.8.2. The firmware differs only in the revision number that it reports.

<details>
<summary><b>Changes from V2.8.2: Notes</b></summary>

Circuit, all other parts, part positions, copper, pin assignment, enclosure and the outline are the same as in V2.8.2. The firmware differs only in the revision number that it reports. The [changes of V2.8.2](../V2.8.2/README.md#changes-from-v281) and of [V2.8.1](../V2.8.1/README.md#changes-from-v280) apply, including the current measurement of DMX OUT.

</details>

**Accessories:** the axes of the antenna connector J6 and the 3.5 mm socket J7 are 8.89 mm apart. The foot of the antenna at J6 and the plug at J7 may therefore have a diameter of at most 17.5 mm together, for example 10 mm and 7.5 mm. The value is calculated from the drill data of this revision.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`IR-RF-Controller-Dev_V2.8.3_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.8.3_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`IR-RF-Controller-Dev_V2.8.3_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.8.3_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). Assembly drawing with all designators: [`Assembly_IR-RF-Controller-Dev_V2.8.3_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.8.3_top.pdf) |
| [`firmware/`](firmware/README.md) | ESPHome configuration with current guard, and a ready-made neutral firmware image for the first setup; the firmware has not been run on this board revision |
| [`enclosure/`](enclosure/README.md) | Print files and source files for the 3D-printed enclosure (the files of V2.8.0, unchanged), with the full description |

<a href="enclosure/README.md"><img src="enclosure/IR-RF-Controller-Dev_V2.8.3_enclosure_assembled.png" alt="3D view of the IR-RF-Controller Dev V2.8.3 in its enclosure" width="320"></a>

*Board in its enclosure, 3D view of the design, not a photo.*

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller Dev V2.8.3

Die V2.8.3 ist eine Fassung des [IR-RF-Controllers Dev](../README.md#deutsch) mit gestecktem ESP32 DevKitC. Sie baut auf der [V2.8.2](../V2.8.2/README.md#deutsch) auf. Die Pin-Belegung des ESP32 ist die der V2.8.0, mit einer Ausnahme: GPIO39 trägt ab der V2.8.1 den Taster und die Messung des Treiberstroms von DMX OUT. Datum der Fassung: 27.12.2026.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen.** Die Dev ist eingestellt, die V2.8.3 ist ihre letzte Fassung. Der Nachfolger mit aufgelötetem Modul ESP32-S3, LAN und PoE ist der [Multi-Controller Pro](../../../Multi-Controller/Pro/README.md#deutsch). Eine kleinere Platine ohne DMX512, Relais und Erweiterungsstecker ist der [IR-RF-Controller V2.9.0](../../V2.9.0/README.md#deutsch).
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V2.8.3</td><td align="center">27.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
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

<img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.3" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d_top.png" width="100%" alt="Oberseite des IR-RF-Controllers Dev V2.8.3, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_3d_bottom.png" width="100%" alt="Unterseite des IR-RF-Controllers Dev V2.8.3, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_top.png" width="100%" alt="Oberseite der unbestückten Platine IR-RF-Controller Dev V2.8.3, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/IR-RF-Controller-Dev_V2.8.3_bottom.png" width="100%" alt="Unterseite der unbestückten Platine IR-RF-Controller Dev V2.8.3, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
</tr>
<tr>
<td>Oberseite, 3D</td>
<td>Unterseite, 3D</td>
<td>Oberseite, leere Platine</td>
<td>Unterseite, leere Platine</td>
</tr>
</table>

## Vor der ersten Verwendung

> - **3,5-mm-Buchse J7:** Kein Kontakt liegt an Masse. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels. Berührt der Schaft oder ein anderer geschalteter Kontakt Masse, zum Beispiel über ein Metallgehäuse oder das Kabel eines anderen Geräts, führen alle Infrarot-LEDs dauernd Strom, und die Platine wird heiß (bis etwa 85 °C am Gehäuse neben den LEDs, gerechnet). Die Sicherung reagiert nicht. In diesem Fall wird der Stecker aus J7 gezogen und die Platine von der Versorgung getrennt. [Einzelheiten](#ir-fault-de)
> - **Nebelmaschine an DMX OUT:** Die Firmware kann den Nebel nicht beenden, wenn die Platine keine Versorgung hat oder das DMX-Kabel während des Nebelns gezogen wird. [Einzelheiten](#technische-daten)
> - **Infrarot-Sender:** Fällt der Transistor Q1 mit einem Kurzschluss aus, fließt Dauerstrom, und Widerstände und Infrarot-LEDs überschreiten ihre Grenzwerte. Die Sicherung am Eingang reagiert nicht. [Einzelheiten und Abhilfe](#ir-fault-de)

**Funkmodule nach einem Neustart:** Startet der ESP32 neu, während ein Funkmodul sendet, kann das Modul weiter einen Träger senden, bis es zurückgesetzt wird. Firmware, die vor dem 31.12.2026 veröffentlicht wurde, setzt die Module im abgesicherten Modus von ESPHome nicht zurück; die aktuelle Firmware setzt sie nach jedem Start als Erstes zurück. Im Download-Modus läuft keine Firmware: Dort endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. In jedem Fall verhindern würde ihn nur ein Pull-down-Widerstand an der Datenleitung GDO0 jedes Moduls; diese Fassung hat keine solchen Widerstände. All das ist aus den Datenblättern, der Schaltung und dem Programm abgeleitet. An einer Platine wurde es weder beobachtet noch gemessen. [Einzelheiten](firmware/README.md#funkmodule-nach-einem-neustart)

<a name="ir-fault-de" id="ir-fault-de"></a>

<details>
<summary><b>Infrarot-Sender: Dauerstrom nach einem Fehler</b></summary>

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Alle Infrarot-LEDs werden vom Transistor Q1 geschaltet. Fällt Q1 mit einem Kurzschluss zwischen Drain und Source aus, führen die LEDs dauernd Strom, zusammen etwa 0,6 A bei etwa 3 W. Dasselbe geschieht, wenn ein geschalteter Kontakt der 3,5-mm-Buchse J7 mit Masse verbunden wird. Die Zeitbegrenzung der Firmware wirkt dann nicht, und die Sicherung am Eingang reagiert nicht, weil der Strom unter ihrem Grenzwert liegt. Ein dauernd eingeschaltetes Steuersignal löst diesen Fehler nicht aus: Der Kondensator C19 trennt es vom Gate.
- **Auswirkung:** Die Widerstände R6, R19 und R21 bis R23 werden mit etwa dem 1,4- bis 2,8-Fachen ihrer Nennlast belastet und erreichen etwa 120 °C, im ungünstigen Fall (5,25 V, Raumtemperatur 35 °C) bis etwa 160 °C. Die Infrarot-LEDs führen dauernd etwa 0,2 A, das Doppelte ihres Nennstroms, und erreichen etwa 115 °C bis 135 °C, im ungünstigen Fall etwa 160 °C; ihr Grenzwert ist 100 °C. Das Gehäuse erreicht an den Schrauben neben den LEDs und an den LED-Öffnungen etwa 85 °C, im ungünstigen Fall etwa 110 °C. Das liegt über der Erweichungstemperatur von ASA und ABS (etwa 100 °C, Datenblattwerte). PETG (etwa 78 °C) und PLA erweichen früher und sind nicht geeignet.
- **Erkennen:** Die Infrarot-LEDs leuchten dauernd. Die Kamera vieler Telefone zeigt das als schwaches Licht. Die Platine ist dann von der Versorgung zu trennen.

Was an einer Platine dieser Fassung getan werden kann:

- **Ohne Infrarot-Sender:** R6, R19, R22 und R7 werden nicht bestückt oder wieder entfernt. Dann kann durch die Infrarot-LEDs und die Buchse J7 kein Strom fließen. Der Infrarot-Empfänger und alle anderen Funktionen sind nicht betroffen.
- **Mit kleinerer Reichweite:** R6 wird mit 39 Ω bestückt, R19, R21, R22 und R23 mit 27 Ω (Größe 1206, 0,5 W) und R7 mit 150 Ω (Größe 0603, 0,25 W). Im Fehlerfall fließen dann etwa 0,2 A, die LEDs führen weniger als 80 mA, und die Widerstände bleiben bei höchstens etwa 105 °C. Die Reichweite des Infrarot-Senders sinkt auf etwa 60 %.
- **Eine Sicherung lässt sich nicht nachrüsten**, ohne Leiterbahnen zu trennen: Die Widerstände sind an getrennten Stellen mit der 5-V-Leitung verbunden.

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
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ✅ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) | ❌ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*3</sup></sub> | ⚠️ | | |
| Temperatursimulation | ❌ | | |
| Passformprüfung Gehäuse <sub><sup>*4</sup></sub> | ⚠️ | | |
| Firmware erstellt | ✅ | | |

<details>
<summary><b>Anmerkungen *1 bis *4</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Alle Teile sind am Endstand ohne Abweichung geprüft. Der gerechnete Impulsstrom der Infrarot-LEDs LED2 und LED3 (TSAL6100) beträgt etwa 180 mA, im ungünstigsten Fall bis etwa 230 mA, bei 33 % Tastgrad; die Kennlinie im Datenblatt erlaubt bei diesem Tastgrad und dieser Impulsdauer etwa 300 mA (aus der Kennlinie abgelesen).</sub><br>
<sub>*2 Geprüft am 29.12.2026 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB. Die Prüfseite rechnet immer mit 1,6 mm Dicke und 1 oz Kupfer, das entspricht dieser Platine; die Grenzwerte sind zusätzlich direkt an den Gerber-Dateien geprüft. Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Keine Meldung erfordert eine Änderung an der Platine. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Werte der V2.8.0 übernommen, Änderungen ergänzend gerechnet; gerechnet, nicht gemessen. Die Rechnung setzt die Begrenzung der Infrarot-Sendezeit durch die Firmware voraus. **Empfohlene Raumtemperatur: höchstens 29 °C** (ungünstiger Fall des Gehäusemodells); im normalen Fall des Modells sind es 38 °C. Diese Werte gelten mit dem Gehäuse dieser Fassung, bei sendendem DMX OUT und mittlerer WLAN-Last, Relais und Infrarot aus. Mit dauernd angezogenem Relais und Infrarot-Senden an der Grenze der Firmware sind es 21 °C (normaler Fall 33 °C). Begrenzend ist die 3,5-mm-Buchse J7 (70 °C, nur vom Händler angegeben). Halbleiter, Module, Sicherungen, Spulen und Kondensatoren behalten 15 K Abstand zu ihrer höchsten Betriebstemperatur. Taster, Anzeige-LEDs, Antennenbuchsen, USB-C-Buchse, XLR-Anschlüsse und J7 behalten nur 5 K Abstand (USB-C und XLR 80 °C, Taster und J7 70 °C, die übrigen 85 °C).</sub><br>
<sub>*4 Geprüft mit den Daten der V2.8.0; die Änderungen der V2.8.1 und der V2.8.2 betreffen nur Teile im Inneren des Gehäuses, und die neuen Infrarot-LEDs der V2.8.3 sitzen an derselben Stelle und passen in dieselben Öffnungen.</sub>

</details>
<!-- /checks -->

## Technische Daten

Die technischen Daten, die Anschlüsse, die Pin-Belegung und die Hinweise für die Firmware der [V2.6.0](../V2.6.0/README.md#deutsch) gelten, mit den oben genannten Änderungen und denen der [V2.7.0](../V2.7.0/README.md#deutsch), [V2.8.0](../V2.8.0/README.md#deutsch), [V2.8.1](../V2.8.1/README.md#deutsch) und [V2.8.2](../V2.8.2/README.md#deutsch).

- DMX IN und DMX OUT sind galvanisch vom Rest der Platine getrennt (eine gemeinsame getrennte Versorgung für beide Anschlüsse); beide Anschlüsse sind auf der Platine mit ISO gekennzeichnet. Pin 1 beider XLR-Anschlüsse ist die getrennte DMX-Masse.
- DMX IN ist ein 3-poliger XLR-Stecker, DMX OUT eine 3-polige XLR-Buchse. Die DMX-Norm sieht 5-polige XLR vor; 3-polig wird hier verwendet, weil die meisten Geräte dieser Klasse 3-polig ausgeführt sind. Pin 1 ist die Masse, Pin 2 Data −, Pin 3 Data +, wie bei der 5-poligen Belegung.
- Der Schiebeschalter SW2 neben DMX IN stellt den Abschluss ein. Stellung TERM ON (Schieber links): 120 Ω zwischen Data + und Data − von DMX IN, DMX OUT ist ein eigener Anschluss. Stellung OFF / THRU (Schieber rechts): kein Abschluss, DMX IN ist direkt zur Buchse DMX OUT durchgeschleift. In der Stellung THRU muss der Schalter „DMX OUT transmitter“ aus bleiben, weil der Sender sonst dieselbe Leitung treibt wie das Pult. Die Richtung des Schiebers ist aus der Datenblattzeichnung des Schalters entnommen und nicht gemessen; sie ist beim ersten Aufbau mit dem Multimeter zu prüfen.
- DMX OUT: Nach dem Einschalten ist der Treiber aus, es werden keine Daten gesendet, bis der Schalter „DMX OUT transmitter“ eingeschaltet wird. Einzige Ausnahme: War der Sender an, als die Platine ihre Versorgung verlor oder neu startete, sendet sie 10 Sekunden lang den Wert 0. Solange er an ist, wird etwa alle 30 ms ein vollständiges Paket mit Startcode 0 gesendet, auch wenn sich kein Wert ändert (BREAK 176 µs, MAB 20 µs). Das Paket enthält immer alle 512 Kanäle.
- **Nebelsicherheit und Ausfall von Home Assistant:** Die Höchstdauer des Nebels läuft auf der Platine und gilt auch ohne Home Assistant. Zusätzlich prüft die Firmware jede Sekunde, dass Nebel nur gesendet wird, solange diese Zeit läuft. In früherer Firmware wurde der Schalter „Fog“ als eingeschaltet angezeigt, wenn sein Start gesperrt war, und eine Änderung der Nebeldichte konnte dann Nebel ohne Höchstdauer starten; diese Lücke ist geschlossen. Ohne Home Assistant sendet DMX OUT die letzten Werte weiter. Nach 15 Minuten (einstellbar) wird der Nebel ausgeschaltet, und alle Kanäle werden auf 0 gesetzt; die Rückkehr von Home Assistant schaltet den Nebel nicht wieder ein. Startet die Platine neu, während DMX OUT sendet (Absturz, Watchdog, Spannungseinbruch, OTA-Update), sendet sie vor dem Start des Netzwerks und danach insgesamt 10 Sekunden lang auf allen Kanälen den Wert 0 und schaltet dann den Sender aus. Viele Geräte halten die letzten Werte, wenn das DMX-Signal endet; ohne diesen Schritt könnte eine Nebelmaschine nach einem Absturz weiterlaufen. Ich habe das in einer Simulation geprüft, nicht an Hardware. Die Firmware kann den Nebel nicht beenden, wenn die Platine keine Versorgung hat oder das DMX-Kabel während des Nebelns gezogen wird. Hat die Nebelmaschine eine Einstellung für den Ausfall des DMX-Signals, gehört sie auf „Aus“ (Blackout), nicht auf „Halten“. Siehe die [README der Firmware](firmware/README.md#deutsch).
- DMX IN: Ausgewertet werden nur Pakete mit Startcode 0. Die empfangenen Werte werden an Home Assistant gemeldet und schalten keinen Ausgang. Nach 1,5 s ohne gültiges Paket und nach dem Einschalten ohne DMX-Signal wird das Signal als verloren gemeldet; die Werte behalten ihren letzten Stand. Kanäle mit fehlerhaftem Stoppbit werden nicht verworfen.
- Der Strom des DMX-OUT-Treibers wird gemessen. Ab 100 mA Mehrstrom schaltet die Firmware den Sender ab und versucht es alle 30 s erneut; die Taste teilt sich GPIO39 mit dieser Messung. Die Schwelle ist gerechnet und nicht an Hardware geprüft. Erkannt werden soll ein Kurzschluss zwischen Data + und Data −. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse kann je nach gesendeten Werten unerkannt bleiben; der Transceiver begrenzt den Strom dann selbst, und seine Temperatur bleibt innerhalb der Grenzen (gerechnet). Ein Kurzschluss am DMX-OUT-Kabel wird zusätzlich vom Transceiver auf 200 mA begrenzt und endet mit dessen Übertemperaturabschaltung; die 10-Ω-Vorwiderstände sind dabei überlastet, ein dauerhafter Kurzschluss ist daher zu vermeiden. Eine DMX-Leitung braucht genau einen Abschlusswiderstand, an ihrem fernen Ende. Bei mehreren steigt der Treiberstrom, und der Stromwächter kann den Ausgang abschalten und einen Busfehler melden.
- Die 3-polige XLR-Buchse DMX OUT verbindet ihre Metallteile (Befestigungsflansch und Verriegelung) mit Pin 1, der getrennten DMX-Masse; der Buchsentyp hat keinen eigenen Massekontakt. In einer leitenden Frontplatte, die an Erde liegt, überbrückt das die Trennung von DMX OUT. Damit die Trennung erhalten bleibt, liegt zwischen Buchsenflansch und Frontplatte eine isolierende Zwischenlage (zum Beispiel Polyimid-(Kapton-)Folie oder eine Kunststoffscheibe), und die Buchse wird mit Kunststoffschrauben oder mit Schrauben in Isolierbuchsen und -scheiben befestigt, weil Metallschrauben durch den Flansch die Verbindung zur Frontplatte wiederherstellen. Eine nicht leitende Frontplatte braucht keine dieser Maßnahmen. Die Metallteile des Steckers DMX IN haben keine Verbindung.
- Ein Metallgehäuse dämpft WLAN stark; diese Platine arbeitet über WLAN und ist für ein Kunststoffgehäuse vorgesehen. Das Gehäuse ist aus ASA oder ABS zu drucken, weil PETG und PLA bei den Platinentemperaturen im Betrieb weich werden.
- Die Firmware begrenzt den Infrarotsender auf 50 % Sendezeit in jeweils 60 s und auf 10 % im Mittel über 10 Minuten. Dauersenden würde die Platine im geschlossenen Gehäuse zu warm werden lassen.
- **3,5-mm-Buchse J7 (externer Infrarotsender):** Kein Kontakt dieser Buchse ist Masse. Nach der Schaltung führt ein Kontakt 5 V über den Widerstand R7 (56 Ω); die übrigen, auch der Schaft, sind der geschaltete Minuspol aller Infrarot-LEDs. Angeschlossen werden darf nur eine freie Infrarot-LED am Ende eines Kabels. Kein Kontakt darf mit Masse, einem Metallgehäuse oder einem anderen Gerät verbunden werden: Eine Verbindung der geschalteten Kontakte mit Masse lässt alle Infrarot-LEDs dauernd leuchten, an der Zeitgrenze der Firmware vorbei, überlastet LEDs und Widerstände (etwa 0,6 A und 3 W, gerechnet) und löst die Sicherung nicht aus. Die Lage der Kontakte an Spitze, Ring und Schaft ist nicht gemessen und beim ersten Aufbau mit dem Multimeter zu prüfen.
- **USB-C-Buchse J1:** Sie versorgt die Platine mit 5 V und hat keine Datenleitungen; die Firmware wird über den USB-Anschluss des DevKits oder über WLAN aufgespielt. An dieser Versorgung liegen Keramikkondensatoren mit 66 µF (Nennwert) ohne Begrenzung des Einschaltstroms; USB 2.0 nennt höchstens 10 µF. Ein schwacher USB-Anschluss, zum Beispiel an einem Computer, kann deshalb beim Einstecken kurz abschalten. Vorgesehen ist ein Netzteil mit 5 V und mindestens 1,5 A, wie auf der Platine aufgedruckt.
- **Leiterplatte:** zwei Kupferlagen mit 1 oz. Für 2 oz und für schwarzen oder weißen Lötstopplack ist die Platine nicht geeignet, weil die Lötstoppstege zwischen den Anschlüssen von U9 und von J1 0,12 mm breit sind (veröffentlichte Grenzen von JLCPCB: 0,20 mm bei 2 oz, 0,13 mm bei Schwarz und Weiß).
- **DevKit:** Ein DevKit mit dem Modul ESP32-WROVER ist nicht geeignet, weil dieses Modul GPIO16 und GPIO17 für seinen eigenen Speicher belegt; die Platine nutzt beide Pins für DMX.

<details>
<summary><b>Technische Daten: Anmerkungen</b></summary>

Die technischen Daten, die Anschlüsse, die Pin-Belegung und die Hinweise für die Firmware der [V2.6.0](../V2.6.0/README.md#deutsch) gelten, mit den oben genannten Änderungen und denen der [V2.7.0](../V2.7.0/README.md#deutsch), [V2.8.0](../V2.8.0/README.md#deutsch), [V2.8.1](../V2.8.1/README.md#deutsch) und [V2.8.2](../V2.8.2/README.md#deutsch).

</details>

## Einzelheiten

<a name="schaltung" id="schaltung"></a>

<details>
<summary><b>Schaltung</b></summary>

Der Schaltplan liegt als PDF im Ordner [`schematic/`](schematic/). Gegenüber der V2.8.0 hat die Schaltung den Shunt R_S1 und R_S2 mit dem Teiler R_F, R_SW und R13 für die Strommessung und die geänderten Bauteile, die auf der Seite der [V2.8.1](../V2.8.1/README.md#deutsch) und oben stehen.

</details>

## Änderungen gegenüber der V2.8.2

- Die Infrarot-LEDs LED2 und LED3 sind jetzt TSAL6100 (Vishay) statt IR333-A: das Datenblatt des bisherigen Typs deckt den Impulsstrom dieser Schaltung nicht ab. Der Tastgrad des Infrarotträgers in der Firmware beträgt 33 % statt der 50 %, die die Firmware der vorigen Fassung bis zum 31.12.2026 verwendete. Die gerechnete Reichweite aller vier LEDs zusammen ist in der Achse etwa 20 % größer als bisher; für LED4 und LED7 allein ist sie etwa 7 % kleiner. Bohrungen, Lage und Polung sind gleich.
- Name und Fassung der Platine stehen am oberen Rand der Unterseite. Die Zeilen der Pin-Liste beginnen auf beiden Seiten an einer gemeinsamen linken Kante; auf der Oberseite steht die Liste weiter unten, weg von den Beschriftungen der Stiftreihe J3.
- Unter dem Bezeichner jeder Infrarot-LED steht ihr Typ: 6100 an LED2 und LED3 (TSAL6100), 6400 an LED4 und LED7 (TSAL6400).
- Die neue Fassungsnummer ist auf der Platine gedruckt.

Schaltung, alle übrigen Bauteile, Bauteillagen, Kupfer, Pin-Belegung, Gehäuse und der Umriss sind dieselben wie bei der V2.8.2. Die Firmware unterscheidet sich nur in der Fassungsnummer, die sie meldet.

<details>
<summary><b>Änderungen gegenüber der V2.8.2: Anmerkungen</b></summary>

Schaltung, alle übrigen Bauteile, Bauteillagen, Kupfer, Pin-Belegung, Gehäuse und der Umriss sind dieselben wie bei der V2.8.2. Die Firmware unterscheidet sich nur in der Fassungsnummer, die sie meldet. Es gelten die Änderungen der [V2.8.2](../V2.8.2/README.md#deutsch) und der [V2.8.1](../V2.8.1/README.md#deutsch) einschließlich der Strommessung von DMX OUT.

</details>

**Zubehör:** Die Achsen der Antennenbuchse J6 und der 3,5-mm-Buchse J7 liegen 8,89 mm auseinander. Der Fuß der Antenne an J6 und der Stecker an J7 dürfen deshalb zusammen höchstens 17,5 mm Durchmesser haben, zum Beispiel 10 mm und 7,5 mm. Der Wert ist aus den Bohrdaten dieser Fassung gerechnet.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`IR-RF-Controller-Dev_V2.8.3_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller-Dev_V2.8.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`IR-RF-Controller-Dev_V2.8.3_schematic_overview_A3.pdf`](schematic/IR-RF-Controller-Dev_V2.8.3_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan mit allen Bezeichnern: [`Assembly_IR-RF-Controller-Dev_V2.8.3_top.pdf`](manufacturing/Assembly_IR-RF-Controller-Dev_V2.8.3_top.pdf) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration mit Stromwächter und ein fertiges neutrales Firmware-Abbild für die erste Einrichtung; die Firmware wurde auf dieser Fassung der Platine nicht betrieben |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse (die Dateien der V2.8.0, unverändert), mit vollständiger Beschreibung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/IR-RF-Controller-Dev_V2.8.3_enclosure_assembled.png" alt="3D-Ansicht: IR-RF-Controller Dev V2.8.3 im Gehäuse" width="320"></a>

*Platine im Gehäuse, 3D-Ansicht des Entwurfs, kein Foto.*

</details>
