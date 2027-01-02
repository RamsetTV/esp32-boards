<img src="../../images/banner/pc-switch.jpg" width="100%" alt="PC-Switch V1.0.0">

# PC-Switch V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the first revision of the [PC-Switch](../README.md). The board is installed inside a computer and is connected between the computer case and the mainboard. Home Assistant can press the power and reset buttons and sees whether the computer is running. The buttons and LEDs of the case keep working. Date of the revision: 2027-01-01.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. Nobody has built this board yet.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">2027‑01‑01</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="schematic/">Schematic</a> · <a href="manufacturing/README.md">Manufacturing data</a> · <a href="firmware/README.md">Firmware</a> · <a href="enclosure/README.md">Holder</a></td></tr>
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

<img src="../images/PC-Switch_V1.0.0_3d.png" alt="3D view of the PC-Switch V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_3d_top.png" width="100%" alt="Top side of the PC-Switch V1.0.0, 3D view"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the PC-Switch V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_top.png" width="100%" alt="Top side of the bare board PC-Switch V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board PC-Switch V1.0.0, seen from below, rendered from the Gerber files"></td>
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

*3D views, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. Bare board: rendered from the Gerber files in [`manufacturing/`](manufacturing/).*

</details>

## Functions

| Function | V1.0.0 |
|---|:---:|
| Switch the computer on and shut it down | ✅ |
| Force off and reset, with a release that expires | ✅ |
| Buttons and LEDs of the case keep working, also without supply <sub><sup>*1</sup></sub> | ✅ |
| Shows whether the computer is running <sub><sup>*2</sup></sub> | ✅ |
| Supply from the standby voltage, the internal USB or USB-C | ✅ |
| Socket for an external antenna | ✅ |
| Setup and updates through USB-C and Wi-Fi | ✅ |
| LAN | ❌ |
| USB 3 | ❌ |

<sub>*1 The lines are connected directly from connector to connector. The relays lie in parallel and are open without supply.</sub><br>
<sub>*2 The board reads the power LED output of the mainboard.</sub>

<a name="safety" id="safety"></a>

## Safety

- **The board is made only for the low voltages inside a computer (5 V).** It must never be connected to mains voltage. It does not switch the mains supply of the computer.
- **The mains plug of the computer is pulled out before any work in the case**, and the work begins only after the standby LED of the mainboard is off.
- **The power supply unit itself is never opened.**
- **The green wire of the 24-pin cable (PS_ON) is not cut**, also not on the adapter. Otherwise the computer no longer starts.
- A wrong connection can damage the mainboard. The pin assignment in the manual of the mainboard applies.
- Building and use are at the risk of the person who does it.

<!-- checks -->
## Checks

| Design verification | | Hardware verification | |
|---|:---:|---|:---:|
| Design rules (DRC) | ✅ | Board bring-up | ❌ |
| Schematic / PCB cross-check | ✅ | Firmware test | ❌ |
| Datasheet check <sub><sup>*1</sup></sub> | ⚠️ | Voltage / current measurement | ❌ |
| PCB manufacturability (DFM) <sub><sup>*2</sup></sub> | ✅ | Temperature measurement | ❌ |
| Assembly manufacturability (SMT DFM) <sub><sup>*3</sup></sub> | ✅ | Enclosure test / fit check | ❌ |
| Thermal calculation <sub><sup>*4</sup></sub> | ✅ |  |  |
| Thermal simulation | ❌ |  |  |
| Enclosure fit check <sub><sup>*5</sup></sub> | ✅ |  |  |
| Firmware built <sub><sup>*6</sup></sub> | ✅ |  |  |

<details>
<summary><b>Notes *1 to *6</b></summary>

<sub>✅ verified · ⚠️ with limitations, see the note · ❌ pending</sub><br>
<sub>*1 No datasheet was checked for the resistors R6, R7 and R10 and for the LED D4. The capacitance of the 10 µF capacitors under voltage and the errata of the ESP32-C3 have not been checked.</sub><br>
<sub>*2 Checked on 2027-01-02 with the published Gerber files of this revision, using the DFM check of JLCPCB and my own calculation (2 layers, 1 oz). The limits stated by JLCPCB for copper of different nets, holes, solder mask and outline are met. Reported smaller distances are between copper of the same net. The solder mask must not be black or white, because the narrowest bridge is 0.10 mm wide. For the order, the settings on the [manufacturing page](manufacturing/README.md) apply.</sub><br>
<sub>*3 Checked on 2027-01-02 with the published Gerber, BOM and CPL files of this revision, using the assembly check of JLCPCB and my own calculation. All 31 parts were assigned; their position and pin 1 are as intended. Edge rails are required, because the module is 0.5 mm away from the edge of the board. The stock of the parts has not been checked.</sub><br>
<sub>*4 Calculated with the copper areas of the Gerber files (2 layers, 1 oz), not measured. Result: air next to the board up to 60 °C in normal operation, see [Temperature](#temperature).</sub><br>
<sub>*5 Calculated with assumed dimensions of the plugs, not checked with a print, see [Holder](enclosure/README.md#checks).</sub><br>
<sub>*6 Compiled with ESPHome 2026.12.2. The image was not installed on a board.</sub>

</details>
<!-- /checks -->

## Technical data

| Property | Value |
|---|---|
| Supply voltage | 5 V (calculated lower limit 4.75 V at 5VSB) |
| Current consumption | about 50 mA in normal operation (assumed), short peaks up to about 0.4 A (calculated from datasheet values) |
| Module | ESP32-C3-WROOM-02U-N4, Wi-Fi 2.4 GHz |
| Antenna socket | U.FL / MHF I |
| Outputs for the buttons | 2 isolated solid state relays (AQY212S, 60 V, 0.5 A) |
| Input for the power LED | optocoupler with 1.5 kΩ |
| Fuse | 0.5 A, resettable, in the 5VSB input |
| Board | 61.5 × 38.0 mm, 2 layers, 1.6 mm |
| Mounting holes | 2 × 3.2 mm (M3) at 3.7 / 3.7 mm and 57.9 / 19.0 mm from the lower left corner |
| Height with cables | about 25 mm (assumed) |
| Air next to the board | up to 60 °C (calculated) |

<a name="connections" id="connections"></a>

## Connections

The front side with the USB-C connector points towards the viewer. Pin 1 of each connector is marked on the board. The odd pins are in the lower row, the even pins in the upper row.

| Connector | Use |
|---|---|
| J1 | 5VSB input, pin header 2.54 mm |
| J2 | 5VSB input, screw terminal (the same line as J1) |
| J3 | USB-C: installation of the firmware, supply |
| J4 | front panel, to the buttons and LEDs of the case |
| J5 | front panel, to the mainboard |
| J6 | internal USB 2.0, to the front sockets of the case |
| J7 | internal USB 2.0, to the mainboard |
| SW1 / SW2 | RESET / BOOT of the board (not of the computer) |

<table>
<tr>
<td valign="top">

**J1 and J2 (5VSB)**

| Pin | Signal |
|:---:|---|
| 1 | GND |
| 2 | +5 V (5VSB) |

</td>
<td valign="top">

**J4 and J5 (front panel, assignment according to Intel)**

| Pin | Signal | Pin | Signal |
|:---:|---|:---:|---|
| 1 | HDD LED + | 2 | Power LED + |
| 3 | HDD LED − | 4 | Power LED − |
| 5 | Reset (−) | 6 | Power button (+) |
| 7 | Reset (+) | 8 | Power button (−) |
| 9 | not connected | 10 | coding, pin pulled out |

</td>
<td valign="top">

**J6 and J7 (internal USB 2.0)**

| Pin | Signal | Pin | Signal |
|:---:|---|:---:|---|
| 1 | +5 V, port 1 | 2 | +5 V, port 2 |
| 3 | D−, port 1 | 4 | D−, port 2 |
| 5 | D+, port 1 | 6 | D+, port 2 |
| 7 | GND | 8 | GND |
| 9 | coding, pin pulled out | 10 | connected through |

</td>
</tr>
</table>

J4 and J5 are connected 1:1, and so are J6 and J7. Mainboards with a different assignment are connected with single wires.

<a name="supply" id="supply"></a>

## Supply

The board needs 5 V that are also present while the computer is switched off. One of three ways is sufficient. Each input has its own diode, so no input feeds another one.

| Way | Connection | Condition |
|---|---|---|
| **Standby voltage 5VSB** (recommended) | adapter in the 24-pin ATX cable with a 2-pin outlet, to J1 or J2 | present as long as the power supply unit has mains voltage |
| Internal USB | J7 to the USB 2.0 header of the mainboard | only if the mainboard supplies USB in the off state |
| USB-C | J3 to a 5 V supply | independent of the computer |

- **Adapter:** it is plugged between the 24-pin cable and the mainboard and leads out +5VSB (violet wire) and GND (black wire). One example is the Aqua Computer 53047. I have not tried it. The pitch of its plug is not confirmed; for this reason the board has both a pin header and a screw terminal. The high current of the mainboard stays in the adapter.

  <img src="../images/PC-Switch_V1.0.0_wiring_en.png" alt="Drawing: 24-pin adapter between the power supply unit and the mainboard, violet and black wire to J2 of the PC-Switch, J4 to the case, J5 to the mainboard" width="720">

  *Own simplified drawing, not a photo. J1 can be used instead of J2. The antenna is not shown.*

- **Internal USB:** the setting "ErP" or "ErP Ready" in the BIOS must be **off**, otherwise many mainboards switch off the USB supply. Test before the installation: the computer is shut down, and a USB lamp is connected to a front socket of the same header. If it lights up, this way works. The board takes its supply only from pin 1 and is not a USB device for the computer.
- SATA and Molex connectors are not suitable. They carry no voltage while the computer is off.

<a name="soldering" id="soldering"></a>

## Soldering

The surface-mounted parts and the USB-C connector are assembled by machine. Six parts are soldered by hand, in this order:

1. **Coding pins:** pin 10 is pulled out of the pin headers for J4 and J5, and pin 9 out of the pin headers for J6 and J7.
2. **J4, J5, J6, J7:** pin headers 2 × 5, 2.54 mm.
3. **J1:** pin header 1 × 2, 2.54 mm.
4. **J2:** screw terminal Phoenix Contact 1751248, wire side towards the edge of the board. It is soldered last, because it is only 0.35 mm away from the pad of R1. Resistor R1 must already be in place.

Only one of the two inputs J1 and J2 is needed.

<a name="first-start" id="first-start"></a>

## First start outside the computer

1. Visual inspection: no solder bridges, pin 1 and polarity correct.
2. Resistance between the two ends of capacitor C2 (3.3 V and GND): no short circuit.
3. 5 V from a laboratory power supply with a current limit of 0.5 A are connected to J2: GND to pin 1, +5 V to pin 2. If the limit is reached permanently, the supply is switched off and the fault is looked for.
4. Voltage at capacitor C2: 3.3 V, permitted 3.2 to 3.4 V.
5. The firmware is installed through USB-C, see [Firmware](firmware/README.md#first-installation).
6. An ohmmeter is connected to pins 6 and 8 of J4. During "Power on" the resistance falls to a few ohms, otherwise the connection is open. The same test is done on pins 5 and 7 with "Reset".

<a name="installation" id="installation"></a>

## Installation in the computer

1. The computer is shut down and the **mains plug is pulled out**.
2. With a supply by adapter: the adapter is plugged in, its 2-pin outlet stays free and insulated. The mains plug is inserted and the voltage of the outlet is measured while the computer is off: **4.75 to 5.25 V, violet is +, black is GND.** Then the mains plug is pulled out again.
3. The antenna cable is pressed onto the socket of the module. The antenna is mounted outside the metal case, for example on a slot bracket.
4. The board is fastened insulated, for example in the [holder](enclosure/README.md). It must not touch metal or a fan.
5. The plugs of the case are moved from the mainboard to **J4 CASE**. The pin assignment of the old position is noted beforehand.
6. **J5 MAINBOARD** is connected 1:1 to the front panel header of the mainboard with female-to-female wires. Power button and power LED are required, reset and HDD LED are optional.
7. For a supply by USB, the USB plug of the case is moved to **J6** and **J7** is connected 1:1 to the USB 2.0 header of the mainboard.
8. For a supply by adapter, the outlet is connected to J1 or J2: black to GND (pin 1), violet to +5V (pin 2). A reversed connection does not supply the board; the diode blocks it.
9. The mains plug is inserted. The status LED lights up, and the board appears in Home Assistant.
10. Test: the button of the case switches the computer on. "Computer running" changes to on. "Shut down" shuts it down, "Power on" switches it on again.

<a name="temperature" id="temperature"></a>

## Temperature

**The board stays cool in normal operation.** It waits for a command and presses a button for a short time. It becomes about 20 °C warmer than the air around it and can be used at air temperatures up to 60 °C.

| Normal operation, 50 mA (assumed) | Regulator, junction | Board below the module |
|---|---|---|
| Air 35 °C | 53 °C | 52 °C |
| Air 60 °C | 78 °C | 77 °C |

The values are calculated, not measured. The calculation uses the copper areas of the Gerber files (2 layers, 1 oz) and little air movement (5 W/m²K per side, assumed). Limits: 125 °C for the junction of the regulator and 85 °C for the module.

<a name="known-issues" id="known-issues"></a>

## Known limits of this revision

- **Common ground:** the contacts for power and reset and the input for the power LED are isolated from the electronics. The supply and the USB lines share the ground of the computer.
- **USB-C:** if the board is supplied by another input, about 0.4 V can appear at the supply pin of the USB-C connector (calculated, 75 °C). The limit is 0.8 V.
- **ESD:** only the data lines of the USB-C connector have protection parts. The internal connectors have none.
- **Failure of a relay:** if a relay remains closed, the computer behaves as if the button were held. It switches off and cannot be started until the board is disconnected.
- **No test points:** voltages are measured at C2, J1 and the relays.
- **To be measured on the first board:** 3.3 V under load, temperature of the regulator, state of the outputs during a reset, Wi-Fi reception inside the case, behaviour of the power LED in sleep mode.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs in English: the sheets in A4 with the overview as the last page ([`PC-Switch_V1.0.0_schematic_sheets_A4.pdf`](schematic/PC-Switch_V1.0.0_schematic_sheets_A4.pdf)) and the overview in A3 ([`PC-Switch_V1.0.0_schematic_overview_A3.pdf`](schematic/PC-Switch_V1.0.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, see the [README](manufacturing/README.md). [Assembly drawing](manufacturing/Assembly_PC-Switch_V1.0.0_top.pdf) with all designators |
| [`firmware/`](firmware/README.md) | ESPHome configuration and ready-made firmware images |
| [`enclosure/`](enclosure/README.md) | Print files and source file of the holder with cover |

<a href="enclosure/README.md"><img src="enclosure/PC-Switch_V1.0.0_holder_assembled.png" alt="3D view of the PC-Switch V1.0.0 in its holder" width="320"></a>

*Board in its holder, 3D view of the design, not a photo.*

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. For the folder `firmware/` the GNU General Public License version 3 (GPLv3) applies.

## Support

This project is privately funded. Donations are used to manufacture and test the prototypes. Any support is voluntary.

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="../../images/donate_gofundme.png" height="38" alt="Donate on GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="../../images/donate_kofi.png" height="38" alt="Support on Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="../../images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# PC-Switch V1.0.0

Die V1.0.0 ist die erste Fassung des [PC-Switch](../README.md#deutsch). Die Platine wird in einen Computer eingebaut und zwischen Computergehäuse und Mainboard angeschlossen. Home Assistant kann den Ein- und den Reset-Taster drücken und sieht, ob der Computer läuft. Die Taster und LEDs des Gehäuses arbeiten weiter. Datum der Fassung: 01.01.2027.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Diese Platine wurde noch nicht gebaut.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">01.01.2027</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="schematic/">Schaltplan</a> · <a href="manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="firmware/README.md#deutsch">Firmware</a> · <a href="enclosure/README.md#deutsch">Halter</a></td></tr>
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

<img src="../images/PC-Switch_V1.0.0_3d.png" alt="3D-Ansicht des PC-Switch V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_3d_top.png" width="100%" alt="Oberseite des PC-Switch V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des PC-Switch V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine PC-Switch V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../images/PC-Switch_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine PC-Switch V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

*3D-Ansichten, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Leere Platine: erzeugt aus den Gerber-Dateien in [`manufacturing/`](manufacturing/).*

</details>

## Funktionen

| Funktion | V1.0.0 |
|---|:---:|
| Computer einschalten und herunterfahren | ✅ |
| Zwangsabschaltung und Reset, mit einer Freigabe, die verfällt | ✅ |
| Taster und LEDs des Gehäuses arbeiten weiter, auch ohne Versorgung <sub><sup>*1</sup></sub> | ✅ |
| Zeigt an, ob der Computer läuft <sub><sup>*2</sup></sub> | ✅ |
| Versorgung aus der Bereitschaftsspannung, dem internen USB oder USB-C | ✅ |
| Buchse für eine externe Antenne | ✅ |
| Einrichtung und Updates über USB-C und WLAN | ✅ |
| LAN | ❌ |
| USB 3 | ❌ |

<sub>*1 Die Leitungen führen direkt von Anschluss zu Anschluss. Die Relais liegen parallel dazu und sind ohne Versorgung offen.</sub><br>
<sub>*2 Die Platine liest den Power-LED-Ausgang des Mainboards.</sub>

<a name="sicherheit" id="sicherheit"></a>

## Sicherheit

- **Die Platine ist nur für die Kleinspannungen in einem Computer gemacht (5 V).** Sie darf nie mit Netzspannung verbunden werden. Sie schaltet nicht die Netzversorgung des Computers.
- **Vor jeder Arbeit im Gehäuse wird der Netzstecker des Computers gezogen.** Die Arbeit beginnt erst, wenn die Bereitschafts-LED des Mainboards erloschen ist.
- **Das Netzteil selbst wird nie geöffnet.**
- **Die grüne Leitung des 24-poligen Kabels (PS_ON) wird nicht durchgeschnitten**, auch nicht am Adapter. Der Computer startet sonst nicht mehr.
- Ein falscher Anschluss kann das Mainboard beschädigen. Es gilt die Stiftbelegung im Handbuch des Mainboards.
- Nachbau und Nutzung erfolgen auf eigenes Risiko.

<!-- checks -->
## Prüfungen

| Entwurfsprüfung | | Hardwarekontrolle | |
|---|:---:|---|:---:|
| Entwurfsregeln (DRC) | ✅ | Platine aufgebaut und in Betrieb genommen | ❌ |
| Gegenprüfung Schaltplan / Platine | ✅ | Firmwaretest | ❌ |
| Datenblattkontrolle <sub><sup>*1</sup></sub> | ⚠️ | Messung Spannungen / Ströme | ❌ |
| Produktionsprüfung Platine (DFM) <sub><sup>*2</sup></sub> | ✅ | Messung Temperatur | ❌ |
| Produktionsprüfung Bestückung (SMT-DFM) <sub><sup>*3</sup></sub> | ✅ | Gehäusetest / Passformprüfung | ❌ |
| Wärmekalkulation <sub><sup>*4</sup></sub> | ✅ |  |  |
| Temperatursimulation | ❌ |  |  |
| Passformprüfung Gehäuse <sub><sup>*5</sup></sub> | ✅ |  |  |
| Firmware erstellt <sub><sup>*6</sup></sub> | ✅ |  |  |

<details>
<summary><b>Anmerkungen *1 bis *6</b></summary>

<sub>✅ kontrolliert · ⚠️ mit Einschränkung, siehe Fußnote · ❌ ausstehend</sub><br>
<sub>*1 Für die Widerstände R6, R7 und R10 und die LED D4 lag kein Datenblatt vor. Die Kapazität der 10-µF-Kondensatoren unter Spannung und die Errata des ESP32-C3 sind nicht geprüft.</sub><br>
<sub>*2 Geprüft am 02.01.2027 mit den veröffentlichten Gerber-Dateien dieser Fassung, mit der DFM-Prüfung von JLCPCB und einer eigenen Rechnung (2 Lagen, 1 oz). Die von JLCPCB genannten Grenzwerte für Kupfer verschiedener Netze, Bohrungen, Lötstopplack und Umriss sind eingehalten. Gemeldete kleinere Abstände liegen zwischen Kupfer desselben Netzes. Der Lötstopplack darf nicht schwarz oder weiß sein, weil der schmalste Steg 0,10 mm breit ist. Für die Bestellung gelten die Angaben auf der [Fertigungsseite](manufacturing/README.md#deutsch).</sub><br>
<sub>*3 Geprüft am 02.01.2027 mit den veröffentlichten Gerber-, BOM- und CPL-Dateien dieser Fassung, mit der Bestückungsprüfung von JLCPCB und einer eigenen Rechnung. Alle 31 Bauteile wurden zugeordnet; Lage und Pin 1 sind wie vorgesehen. Randstreifen sind nötig, weil das Modul 0,5 mm vom Rand der Platine entfernt ist. Der Lagerbestand der Bauteile ist nicht geprüft.</sub><br>
<sub>*4 Gerechnet mit den Kupferflächen der Gerber-Dateien (2 Lagen, 1 oz), nicht gemessen. Ergebnis: Luft an der Platine bis 60 °C im normalen Betrieb, siehe [Temperatur](#temperatur).</sub><br>
<sub>*5 Gerechnet mit angenommenen Maßen der Stecker, nicht mit einem Druck geprüft, siehe [Halter](enclosure/README.md#deutsch).</sub><br>
<sub>*6 Mit ESPHome 2026.12.2 gebaut. Das Abbild wurde auf keiner Platine installiert.</sub>

</details>
<!-- /checks -->

## Technische Daten

| Eigenschaft | Wert |
|---|---|
| Versorgungsspannung | 5 V (gerechnete untere Grenze 4,75 V an 5VSB) |
| Stromaufnahme | rund 50 mA im normalen Betrieb (angenommen), kurze Spitzen bis rund 0,4 A (aus Datenblattwerten gerechnet) |
| Modul | ESP32-C3-WROOM-02U-N4, WLAN 2,4 GHz |
| Antennenbuchse | U.FL / MHF I |
| Ausgänge für die Taster | 2 isolierte Halbleiterrelais (AQY212S, 60 V, 0,5 A) |
| Eingang für die Power-LED | Optokoppler mit 1,5 kΩ |
| Sicherung | 0,5 A, selbstrückstellend, im Eingang 5VSB |
| Platine | 61,5 × 38,0 mm, 2 Lagen, 1,6 mm |
| Befestigungslöcher | 2 × 3,2 mm (M3) bei 3,7 / 3,7 mm und 57,9 / 19,0 mm ab der linken unteren Ecke |
| Höhe mit Kabeln | rund 25 mm (angenommen) |
| Luft an der Platine | bis 60 °C (gerechnet) |

<a name="anschluesse" id="anschluesse"></a>

## Anschlüsse

Die Seite mit der USB-C-Buchse zeigt zum Betrachter. Stift 1 jedes Anschlusses ist auf der Platine gekennzeichnet. Die ungeraden Stifte liegen in der unteren Reihe, die geraden in der oberen.

| Anschluss | Verwendung |
|---|---|
| J1 | Eingang 5VSB, Stiftleiste 2,54 mm |
| J2 | Eingang 5VSB, Schraubklemme (dieselbe Leitung wie J1) |
| J3 | USB-C: Aufspielen der Firmware, Versorgung |
| J4 | Frontanschluss, zu den Tastern und LEDs des Gehäuses |
| J5 | Frontanschluss, zum Mainboard |
| J6 | interner USB 2.0, zu den Frontbuchsen des Gehäuses |
| J7 | interner USB 2.0, zum Mainboard |
| SW1 / SW2 | RESET / BOOT der Platine (nicht des Computers) |

<table>
<tr>
<td valign="top">

**J1 und J2 (5VSB)**

| Stift | Signal |
|:---:|---|
| 1 | GND |
| 2 | +5 V (5VSB) |

</td>
<td valign="top">

**J4 und J5 (Frontanschluss, Belegung nach Intel)**

| Stift | Signal | Stift | Signal |
|:---:|---|:---:|---|
| 1 | Laufwerks-LED + | 2 | Power-LED + |
| 3 | Laufwerks-LED − | 4 | Power-LED − |
| 5 | Reset (−) | 6 | Ein-Taster (+) |
| 7 | Reset (+) | 8 | Ein-Taster (−) |
| 9 | nicht verbunden | 10 | Codierung, Stift gezogen |

</td>
<td valign="top">

**J6 und J7 (interner USB 2.0)**

| Stift | Signal | Stift | Signal |
|:---:|---|:---:|---|
| 1 | +5 V, Anschluss 1 | 2 | +5 V, Anschluss 2 |
| 3 | D−, Anschluss 1 | 4 | D−, Anschluss 2 |
| 5 | D+, Anschluss 1 | 6 | D+, Anschluss 2 |
| 7 | GND | 8 | GND |
| 9 | Codierung, Stift gezogen | 10 | durchverbunden |

</td>
</tr>
</table>

J4 und J5 sind 1:1 verbunden, ebenso J6 und J7. Mainboards mit anderer Belegung werden mit einzelnen Leitungen angeschlossen.

<a name="versorgung" id="versorgung"></a>

## Versorgung

Die Platine braucht 5 V, die auch bei ausgeschaltetem Computer anliegen. Einer von drei Wegen genügt. Jeder Eingang hat eine eigene Diode, deshalb speist kein Eingang einen anderen.

| Weg | Anschluss | Voraussetzung |
|---|---|---|
| **Bereitschaftsspannung 5VSB** (empfohlen) | Adapter im 24-poligen ATX-Kabel mit 2-poligem Abgang, an J1 oder J2 | liegt an, solange das Netzteil Netzspannung hat |
| Interner USB | J7 an den USB-2.0-Anschluss des Mainboards | nur, wenn das Mainboard USB im ausgeschalteten Zustand versorgt |
| USB-C | J3 an eine 5-V-Versorgung | unabhängig vom Computer |

- **Adapter:** Er wird zwischen das 24-polige Kabel und das Mainboard gesteckt und führt +5VSB (violette Leitung) und GND (schwarze Leitung) heraus. Ein Beispiel ist der Aqua Computer 53047. Ich habe ihn nicht erprobt. Das Rastermaß seines Steckers ist nicht belegt; deshalb hat die Platine eine Stiftleiste und eine Schraubklemme. Der hohe Strom des Mainboards bleibt im Adapter.

  <img src="../images/PC-Switch_V1.0.0_wiring_de.png" alt="Zeichnung: 24-poliger Adapter zwischen Netzteil und Mainboard, violette und schwarze Leitung an J2 des PC-Switch, J4 zum Gehäuse, J5 zum Mainboard" width="720">

  *Eigene vereinfachte Zeichnung, kein Foto. Statt J2 kann J1 verwendet werden. Die Antenne ist nicht gezeigt.*

- **Interner USB:** Die Einstellung „ErP“ oder „ErP Ready“ im BIOS muss **aus** sein, sonst schalten viele Mainboards die USB-Versorgung ab. Prüfung vor dem Einbau: Der Computer wird heruntergefahren, und an eine Frontbuchse desselben Anschlusses kommt eine USB-Lampe. Leuchtet sie, funktioniert dieser Weg. Die Platine entnimmt ihre Versorgung nur an Stift 1 und ist für den Computer kein USB-Gerät.
- SATA- und Molex-Stecker sind nicht geeignet. Sie sind bei ausgeschaltetem Computer spannungslos.

<a name="loeten" id="loeten"></a>

## Löten

Die oberflächenmontierten Bauteile und die USB-C-Buchse werden maschinell bestückt. Sechs Teile werden von Hand gelötet, in dieser Reihenfolge:

1. **Codierstifte:** Aus den Stiftleisten für J4 und J5 wird Stift 10 gezogen, aus den Stiftleisten für J6 und J7 Stift 9.
2. **J4, J5, J6, J7:** Stiftleisten 2 × 5, 2,54 mm.
3. **J1:** Stiftleiste 1 × 2, 2,54 mm.
4. **J2:** Schraubklemme Phoenix Contact 1751248, Leitungsseite zum Rand der Platine. Sie wird zuletzt gelötet, weil sie nur 0,35 mm neben der Lötfläche von R1 sitzt. Der Widerstand R1 muss schon bestückt sein.

Von den beiden Eingängen J1 und J2 wird nur einer gebraucht.

<a name="inbetriebnahme" id="inbetriebnahme"></a>

## Erste Inbetriebnahme außerhalb des Computers

1. Sichtprüfung: keine Lötbrücken, Stift 1 und Polung richtig.
2. Widerstand zwischen den beiden Enden des Kondensators C2 (3,3 V und GND): kein Kurzschluss.
3. 5 V aus einem Labornetzteil mit einer Strombegrenzung von 0,5 A werden an J2 angeschlossen: GND an Stift 1, +5 V an Stift 2. Wird die Begrenzung dauerhaft erreicht, wird abgeschaltet und der Fehler gesucht.
4. Spannung am Kondensator C2: 3,3 V, zulässig 3,2 bis 3,4 V.
5. Die Firmware wird über USB-C aufgespielt, siehe [Firmware](firmware/README.md#deutsch).
6. An die Stifte 6 und 8 von J4 wird ein Widerstandsmessgerät angeschlossen. Während „Power on“ fällt der Widerstand auf wenige Ohm, sonst ist die Verbindung offen. Dieselbe Prüfung erfolgt an den Stiften 5 und 7 mit „Reset“.

<a name="einbau" id="einbau"></a>

## Einbau in den Computer

1. Der Computer wird heruntergefahren und der **Netzstecker gezogen**.
2. Bei Versorgung über den Adapter: Der Adapter wird eingesteckt, sein 2-poliger Abgang bleibt frei und isoliert. Der Netzstecker wird eingesteckt und die Spannung des Abgangs bei ausgeschaltetem Computer gemessen: **4,75 bis 5,25 V, violett ist +, schwarz ist GND.** Danach wird der Netzstecker wieder gezogen.
3. Das Antennenkabel wird auf die Buchse des Moduls gedrückt. Die Antenne sitzt außerhalb des Metallgehäuses, zum Beispiel an einem Slotblech.
4. Die Platine wird isoliert befestigt, zum Beispiel im [Halter](enclosure/README.md#deutsch). Sie darf weder Metall noch einen Lüfter berühren.
5. Die Stecker des Gehäuses werden vom Mainboard auf **J4 CASE** umgesteckt. Die bisherige Belegung wird vorher notiert.
6. **J5 MAINBOARD** wird mit Leitungen Buchse auf Buchse 1:1 mit dem Frontanschluss des Mainboards verbunden. Ein-Taster und Power-LED sind nötig, Reset und Laufwerks-LED sind freigestellt.
7. Bei Versorgung über USB wird der USB-Stecker des Gehäuses auf **J6** umgesteckt und **J7** 1:1 mit dem USB-2.0-Anschluss des Mainboards verbunden.
8. Bei Versorgung über den Adapter wird der Abgang an J1 oder J2 angeschlossen: schwarz an GND (Stift 1), violett an +5V (Stift 2). Bei vertauschtem Anschluss wird die Platine nicht versorgt; die Diode sperrt.
9. Der Netzstecker wird eingesteckt. Die Status-LED leuchtet, und die Platine erscheint in Home Assistant.
10. Prüfung: Der Taster des Gehäuses schaltet den Computer ein. „Computer running“ wechselt auf ein. „Shut down“ fährt ihn herunter, „Power on“ schaltet ihn wieder ein.

<a name="temperatur" id="temperatur"></a>

## Temperatur

**Die Platine bleibt im normalen Betrieb kühl.** Sie wartet auf einen Befehl und drückt kurz einen Taster. Sie wird rund 20 °C wärmer als die Luft um sie herum und ist bis 60 °C Lufttemperatur einsetzbar.

| Normaler Betrieb, 50 mA (angenommen) | Regler, Sperrschicht | Platine unter dem Modul |
|---|---|---|
| Luft 35 °C | 53 °C | 52 °C |
| Luft 60 °C | 78 °C | 77 °C |

Die Werte sind gerechnet, nicht gemessen. Die Rechnung verwendet die Kupferflächen der Gerber-Dateien (2 Lagen, 1 oz) und wenig Luftbewegung (5 W/m²K je Seite, angenommen). Grenzen: 125 °C für die Sperrschicht des Reglers und 85 °C für das Modul.

<a name="bekannte-grenzen" id="bekannte-grenzen"></a>

## Bekannte Grenzen dieser Fassung

- **Gemeinsame Masse:** Die Kontakte für Ein und Reset und der Eingang für die Power-LED sind von der Elektronik isoliert. Die Versorgung und die USB-Leitungen nutzen die Masse des Computers mit.
- **USB-C:** Wird die Platine über einen anderen Eingang versorgt, können am Versorgungsstift der USB-C-Buchse rund 0,4 V anliegen (gerechnet, 75 °C). Die Grenze ist 0,8 V.
- **ESD:** Nur die Datenleitungen der USB-C-Buchse haben Schutzbauteile. Die internen Anschlüsse haben keine.
- **Ausfall eines Relais:** Bleibt ein Relais geschlossen, verhält sich der Computer, als würde der Taster gehalten. Er schaltet ab und lässt sich nicht starten, bis die Platine abgesteckt ist.
- **Keine Messpunkte:** Spannungen werden an C2, J1 und den Relais gemessen.
- **An der ersten Platine zu messen:** 3,3 V unter Last, Temperatur des Reglers, Zustand der Ausgänge während eines Neustarts, WLAN-Empfang im Gehäuse, Verhalten der Power-LED im Energiesparmodus.

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF in englischer Sprache: die Blätter in A4 mit der Übersicht als letzter Seite ([`PC-Switch_V1.0.0_schematic_sheets_A4.pdf`](schematic/PC-Switch_V1.0.0_schematic_sheets_A4.pdf)) und die Übersicht in A3 ([`PC-Switch_V1.0.0_schematic_overview_A3.pdf`](schematic/PC-Switch_V1.0.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, siehe die [README](manufacturing/README.md#deutsch). [Bestückungsplan](manufacturing/Assembly_PC-Switch_V1.0.0_top.pdf) mit allen Bezeichnern |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration und fertige Firmware-Abbilder |
| [`enclosure/`](enclosure/README.md#deutsch) | Druckdateien und Quelldatei des Halters mit Abdeckung |

<a href="enclosure/README.md#deutsch"><img src="enclosure/PC-Switch_V1.0.0_holder_assembled.png" alt="3D-Ansicht: PC-Switch V1.0.0 im Halter" width="320"></a>

*Platine im Halter, 3D-Ansicht des Entwurfs, kein Foto.*

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Für den Ordner `firmware/` gilt die GNU General Public License Version 3 (GPLv3).

## Unterstützung

Dieses Projekt ist privat finanziert. Spenden dienen dazu, die Prototypen fertigen zu lassen und zu testen. Jede Unterstützung ist freiwillig.

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="../../images/donate_gofundme_de.png" height="38" alt="Spenden auf GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="../../images/donate_kofi_de.png" height="38" alt="Unterstützen auf Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="../../images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

</details>
