# IR-RF-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The IR-RF-Controller controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. In the variant IR-RF-Controller Dev (revisions V1.1 to V2.8.1), the ESP32 DevKitC module (38 pins) is plugged into socket strips on the board. The board is supplied with 5 V through USB-C. From revision V2.6 the board has separate DMX ports for input and output. The variant IR-RF-Controller Pro (V3 Pro for short, revisions V3.0 to V3.1.2) carries a soldered ESP32-S3 module instead of the plug-in DevKit and additionally has a network port with Power over Ethernet.

**Names changed on 2026-12-10.** The revisions are now grouped by variant: the folder [`Dev/`](Dev/V2.8.1/README.md) contains the revisions V1.1 to V2.8.1 with a plug-in ESP32 DevKit (IR-RF-Controller Dev, formerly "IR-RF-Controller"), and the folder [`Pro/`](Pro/V3.1.2/README.md) contains the revisions V3.0 to V3.1.2 with a soldered ESP32-S3 module (IR-RF-Controller Pro, formerly the folder `V3.0-Pro`). Older links to the folders `V1.1` to `V2.6` and `V3.0-Pro` no longer work. The text printed on the boards and the manufacturing files of the revisions V1.1 to V2.8, as well as the schematic PDFs of V1.1 to V2.6, carry the name "IR-RF-Controller" without the addition "Dev".

<p>
  <img src="images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller Dev, revision V1.1" width="53%">
  <img src="images/IR-RF-Controller-Dev_V2.8.1_3d.png" alt="3D view of the IR-RF-Controller Dev, revision V2.8.1" width="45%">
</p>

*Left: photo of revision V1.1 with the ESP32 DevKit and the antennas. Right: 3D view of revision V2.8.1 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. Pictures of the other revisions are on the pages of these revisions.*

**Prototype, work in progress.** Only revision V1.1 is verified in hardware (partly). V1.1 has faults. They are listed below and are corrected in the newer revisions. All newer revisions have the status design. The ready-made firmware images are built but have not yet been tested on real hardware.

## Features

| Feature | V1.1 to V2.5 | V2.6 to V2.8.1 | V3 Pro |
|---|:---:|:---:|:---:|
| Preview <sub><sup>*14</sup></sub> | <img src="images/IR-RF-Controller-Dev_V2.5_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.5"> | <img src="images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D view of the IR-RF-Controller Dev V2.8.1"> | <img src="images/IR-RF-Controller-Pro_V3.1.2_3d.png" width="130" alt="3D view of the IR-RF-Controller Pro V3.1.2"> |
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32 DevKitC (38 pins), plug-in | ESP32-S3, soldered |
| 3.3 V supply of the board | linear regulator | switching regulator | switching regulator |
| Wi-Fi (2.4 GHz) | ✅ | ✅ | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ | ✅ | ✅ |
| Radio 433 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ |
| Radio 868 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ |
| DMX512, galvanically isolated <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ |
| Infrared transmitter <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ |
| 3.5 mm socket for an external infrared transmitter | ✅ | ✅ <sub><sup>*5</sup></sub> | ✅ <sub><sup>*5</sup></sub> |
| Infrared receiver <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ |
| Relay output <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ |
| Expansion header (3.3 V) <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ |
| Power supply via USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ |
| Firmware updates through USB <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ |
| Switch for DMX: loop-through (THRU) or termination (TERM) | ❌ | ✅ | ✅ |
| Short-circuit detection on DMX OUT <sub><sup>*15</sup></sub> | ❌ | ✅ | ✅ |
| Measurement of the 5 V supply <sub><sup>*11</sup></sub> | ❌ | ✅ | ❌ |
| LAN <sub><sup>*12</sup></sub> | ❌ | ❌ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ✅ |
| Thread | ❌ | ❌ | ❌ |
| Outputs for addressable LED strips | ❌ | ❌ | ❌ |
| Current and power measurement | ❌ | ❌ | ❌ |
| Temperature sensor | ❌ | ❌ | ❌ |
| Fan connector | ❌ | ❌ | ❌ |
| Microphone connector | ❌ | ❌ | ❌ |
| Motion sensor connector | ❌ | ❌ | ❌ |
| Power supply 12–24 V | ❌ | ❌ | ❌ |

<sub>*1 Bluetooth of the ESP32 module; ESPHome can use it as a Bluetooth proxy for Home Assistant.</sub><br>
<sub>*2 One CC1101 radio module per frequency, each with its own antenna connector.</sub><br>
<sub>*3 XLR connectors, galvanically isolated from the rest of the board. V1.1 to V2.5: one transceiver for input and output, the board either sends or receives. From V2.6: separate ports DMX IN and DMX OUT, each with its own transceiver. From V2.8 (V3.1 for the Pro variant): the isolated DMX supply has a filter (inductor before the DC/DC converter, capacitor across the isolation barrier).</sub><br>
<sub>*4 Infrared LEDs on the board; from V2.6 four LEDs.</sub><br>
<sub>*5 From V2.6 the socket is protected against electrostatic discharge (ESD).</sub><br>
<sub>*6 For learning the codes of remote controls.</sub><br>
<sub>*7 Changeover contact (COM, NO, NC) on a 3-pin terminal, for low voltage only. V1.1 to V2.5: up to 24 V. From V2.6, printed on the board: max 30 V DC / 2 A.</sub><br>
<sub>*8 Pin header J4 for accessories with 3.3 V. V1.1 to V2.5: three GPIOs and 3.3 V. V2.6 to V2.8.1: 3.3 V through a resettable fuse (200 mA hold current), one output (TX), one input (EXT), ESD protection. V3 Pro: 3.3 V through a resettable fuse (200 mA hold current), UART (TX, RX), ESD protection.</sub><br>
<sub>*9 V1.1 to V2.8.1: supply only, no data. V2.6 to V2.8.1: resettable fuse (2 A hold current) and a protection diode against voltage spikes; a supply of at least 5 V is required. V3 Pro: supply and USB data; electronic fuse that switches off at overvoltage and blocks reverse current into the source; protection diode against voltage spikes.</sub><br>
<sub>*10 V1.1 to V2.8.1: through the USB port of the plug-in DevKit. V3 Pro: through the USB-C port of the board.</sub><br>
<sub>*11 GPIO36 measures the 5 V supply through a voltage divider; the jumper JP1 selects between this measurement and an input on the expansion header.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*13 IEEE 802.3af through the RJ45 socket; USB-C and PoE may be connected at the same time, PoE has priority.</sub><br>
<sub>*14 3D view of the newest revision of each column: V2.5, V2.8.1 and V3.1.2 (design). The other revisions of a column may look different; their pictures are on the pages of these revisions.</sub><br>
<sub>*15 The board measures the current of the isolated supply of DMX OUT. On a short circuit or a wiring fault the firmware switches the transmitter off and tries again after 30 seconds. Only from V2.8.1 (V3.1.1 for the Pro variant), not on V2.6 to V2.8 and V3.0 to V3.1; design values, not measured.</sub>

Board size: 94 × 94 mm (all revisions).

The values for V2.6 to V2.8.1 and V3 Pro are design values. Connectors, pin assignment and notes are on the pages [V2.6](Dev/V2.6/README.md) and [V3 Pro](Pro/V3.1.2/README.md); V2.7 has the same circuit as V2.6; V2.8 adds the filter in the isolated DMX supply, V2.8.1 the current measurement of DMX OUT.

## Revisions

| Revision | Date | Status | Available here | Changes and known issues |
|---|---|---|---|---|
| [**V1.1**](Dev/V1.1/README.md) | 2026-11-02 | **hardware-verified revision (partly)** | schematic, manufacturing data (Gerber, BOM, CPL), firmware, enclosure | first revision; see "Known Issues" |
| [V1.2](Dev/V1.2/README.md) | 2026-11-08 | design | schematic, manufacturing data, firmware, enclosure | R7 changed to 56 Ω; antenna tracks revised; printing on the board extended |
| [V1.3](Dev/V1.3/README.md) | 2026-11-18 | design | manufacturing data, firmware, enclosure | larger text printed on the board; pin names of the ESP32 module printed on the board |
| [V1.4](Dev/V1.4/README.md) | 2026-12-13 | design | manufacturing data, firmware, enclosure, schematic; assembly drawing (coming soon) | text printed on the board in English; larger copper-free zone below the antenna, also for a DevKitC with the wide module; smaller solder mask openings at the USB-C socket; larger pads at the 3.5 mm socket J7 |
| [V2.0](Dev/V2.0/README.md) | 2026-11-20 | design | schematic, calculations, manufacturing data, firmware, enclosure | infrared transmitter circuit redesigned; DMX transceiver changed to ISO3088; switching of the supply corrected; minimum load added for the isolated DC/DC converter; power LED dimmed (R3 22 kΩ) |
| [V2.1](Dev/V2.1/README.md) | 2026-11-21 | design | schematic, supplement to the calculations, manufacturing data, firmware, enclosure | infrared LEDs arranged in one row; infrared receiver moved; power LED can be switched off; 3.5 mm socket moved toward the board edge |
| [V2.2](Dev/V2.2/README.md) | 2026-11-22 | design | manufacturing data, firmware, enclosure | version label changed; manufacturing data otherwise as V2.1 |
| [V2.3](Dev/V2.3/README.md) | 2026-11-22 | design | manufacturing data, firmware, enclosure | USB-C port replaced by a longer type that reaches the enclosure wall |
| [V2.4](Dev/V2.4/README.md) | 2026-11-22 | design | manufacturing data, firmware, enclosure | 3.5 mm socket replaced by another type |
| [V2.5](Dev/V2.5/README.md) | 2026-11-22 | design | manufacturing data, firmware, enclosure | antenna connectors replaced by a longer type that can be fastened to the enclosure with a nut |
| [V2.6](Dev/V2.6/README.md) | 2026-12-06 | design | schematic, manufacturing data, firmware, enclosure, assembly drawing | separate DMX ports for input and output with a THRU / TERM switch; buck converter for the 3.3 V supply, minimum supply 5 V; fuse and protection diode at the USB-C input; measurement of the 5 V supply; expansion header J4 with a new pin assignment, fuse and ESD protection; ESD protection at the 3.5 mm socket; changed GPIO assignment; see the page of the revision |
| [V2.7](Dev/V2.7/README.md) | 2026-12-13 | design | manufacturing data, firmware, enclosure, schematic; assembly drawing (coming soon) | larger copper-free zone below the antenna, also for a DevKitC with the wide module; smaller solder mask openings at the USB-C socket; larger pads at J1 and SW2; one ground track of the DMX part wider |
| [V3 Pro](Pro/V3.0/README.md) (V3.0) | 2026-12-06 | design | schematic, manufacturing data, firmware, enclosure, assembly drawing | variant with a soldered ESP32-S3, LAN and PoE; DMX part as in V2.6 and V2.7; see the page of the revision |
| [V2.8](Dev/V2.8/README.md) | 2026-12-17 | design | manufacturing data, firmware, enclosure, schematic, assembly drawing | no tracks on the top side below the radio modules, more ground vias at the modules, additional capacitor at a radio module, filter in the supply of the isolated DMX converter, land pattern of the 868 MHz module per data sheet, polarity marks of the infrared LEDs, new silkscreen |
| [V3 Pro](Pro/V3.1/README.md) (V3.1) | 2026-12-17 | design | schematic, manufacturing data, firmware, enclosure, assembly drawing | as V2.8 for the DMX filter; capacitors at the electronic fuses per data sheet; corrected fallback from PoE to USB-C; see the page of the revision |
| [V2.8.1](Dev/V2.8.1/README.md) | 2026-12-21 | design | manufacturing data, firmware, enclosure, schematic, assembly drawing | current measurement of DMX OUT with switch-off on a short circuit, DMX ports marked ISO, protection diodes with a lower capacitance, X7R ceramic capacitors, silk screen no longer on pads |
| [V3 Pro](Pro/V3.1.1/README.md) (V3.1.1) | 2026-12-22 | design | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V2.8.1 for the current measurement and the DMX ports; dimmable LEDs of the LAN socket, capacitor at the overvoltage input of the USB fuse, larger clearances at the PoE input; see the page of the revision |
| [V3 Pro](Pro/V3.1.2/README.md) (V3.1.2) | 2026-12-26 | design | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V3.1.1; the capacitor C52 at the crystal of the Ethernet controller and the resistor R81 are properly connected; guide holes of the USB-C connector and slots of the switch SW3 corrected |

## Known Issues

### V1.1

- **R7 at the socket for an external infrared transmitter (V1.1 to V1.3)** is loaded beyond its rating of 0.1 W when the board transmits with an external transmitter at this socket and a duty cycle of 50 %: about 0.30 W on V1.1 (22 Ω) and about 0.12 W on V1.2 and V1.3 (56 Ω). On V1.1 the socket is therefore used only for short transmissions, or R7 is replaced with a resistor of 56 Ω, size 0603, rated 0.25 W. On V1.2 and V1.3 a duty cycle of 25 % is sufficient (about 0.06 W). Corrected from V2.0 (56 Ω, 0.25 W).
- **DMX transceiver ISO3082:** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s. In all tests so far, with short cables, it sent and received without errors. From V2.0 the design uses the ISO3088.
- **U2 (LM66100) does not block reverse current.** U2 connects the 3.3 V supply of the board to the 3.3 V pin of the DevKit. The enable pin of U2 is connected to ground. According to the datasheet, the part blocks reverse current only if this pin is connected to its output. Corrected from V2.0.
- **The power LED** is bright and cannot be switched off. From V2.1 it can be switched off.

## What has been tested on V1.1

- The revision has been operated with ESPHome. Radio, infrared and the DMX output have been used in this operation.
- Sending and receiving DMX512 between two boards has been tested. The test report is in the repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

## Notes on the files

- No schematic export of revision V1.1 is available. The schematic PDFs of V1.1 are derived from those of V1.2. Only the value of R7 and the version label were changed. The other changes of V1.2 affect only the PCB layout.
- `Dev/V1.1/manufacturing/` contains two sets of BOM and CPL. The files without a suffix are the complete export from EasyEDA Pro. They list all 67 parts, including the 16 through-hole parts, with the manufacturer part numbers. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their CPL lists only the 51 SMD parts for machine assembly. An order requires the Gerber archive, one BOM and one CPL.
- From V2.6 the folder `manufacturing/` contains two subfolders with the same file names: `JLCPCB/` with the files for the upload at JLCPCB, and `Other/` with the same board data for other manufacturers. In addition, the folder contains an assembly drawing with all designators, because not every designator is printed on the board. The README in the folder `manufacturing/` explains the differences.
- The manufacturing data of the revisions with the status design are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- The revisions V1.x and V2.x are two development lines. V1.3 continues the line of V1.1. V2.0 is a reworked design that starts from V1.3. V3 Pro is a variant of V2.6 to V2.8.1 with a soldered ESP32-S3, LAN and PoE.
- The technical documentation in `docs/` describes V1.2 and lists the differences from V1.1.
- Each revision has its own folder `enclosure/` with the print files and source files for the 3D-printed enclosure of this revision. The overview of all enclosures from V1.1 to V3 Pro is in the folder [`enclosure/`](enclosure/README.md).
- The folder `firmware/` of each revision contains the ESPHome configuration and a ready-made firmware image for the first installation, with an OTA update file. Revisions with the same pin assignment use the same configuration: V1.1 to V2.0, V2.1 to V2.5, V2.6 to V2.8, and V3.0 and V3.1 of the Pro variant; the file names carry the first revision of each group. V2.8.1, Pro V3.1.1 and Pro V3.1.2 have their own configuration with the current measurement of DMX OUT. The configurations of V1.1 to V2.5 are derived from that of V2.6. The firmware is built but has not yet been tested on real hardware. Soldering and commissioning guide: (coming soon)
- The schematic PDFs of V1.1 to V2.1 and the technical documentation in `docs/` are in German. The schematic PDFs of V1.4, V2.6 to V2.8.1 and V3 Pro and the calculations of V2.0 and V2.1 are in English; the pages and the calculations contain the German text in a collapsible block.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. In der Variante IR-RF-Controller Dev (Fassungen V1.1 bis V2.8.1) wird das Modul ESP32 DevKitC (38 Pin) auf Buchsenleisten der Platine gesteckt. Die Platine wird über USB-C mit 5 V versorgt. Ab der Fassung V2.6 hat die Platine getrennte DMX-Anschlüsse für Eingang und Ausgang. Die Variante IR-RF-Controller Pro (kurz V3 Pro, Fassungen V3.0 bis V3.1.2) trägt statt des gesteckten DevKits ein aufgelötetes ESP32-S3-Modul und hat zusätzlich einen Netzwerkanschluss mit Power over Ethernet.

**Umbenennung am 10.12.2026.** Die Fassungen sind jetzt nach Varianten geordnet: Der Ordner [`Dev/`](Dev/V2.8.1/README.md#deutsch) enthält die Fassungen V1.1 bis V2.8.1 mit gestecktem ESP32 DevKit (IR-RF-Controller Dev, früher „IR-RF-Controller“), und der Ordner [`Pro/`](Pro/V3.1.2/README.md#deutsch) enthält die Fassungen V3.0 bis V3.1.2 mit aufgelötetem ESP32-S3-Modul (IR-RF-Controller Pro, früher der Ordner `V3.0-Pro`). Ältere Links auf die Ordner `V1.1` bis `V2.6` und `V3.0-Pro` funktionieren nicht mehr. Der Aufdruck auf den Platinen und die Fertigungsdateien der Fassungen V1.1 bis V2.8 sowie die Schaltplan-PDF der Fassungen V1.1 bis V2.6 tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“.

<p>
  <img src="images/IR-RF-Controller-Dev_V1.1_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1" width="53%">
  <img src="images/IR-RF-Controller-Dev_V2.8.1_3d.png" alt="3D-Ansicht des IR-RF-Controllers Dev, Fassung V2.8.1" width="45%">
</p>

*Links: Foto der Fassung V1.1 mit dem ESP32 DevKit und den Antennen. Rechts: 3D-Ansicht der Fassung V2.8.1 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Bilder der übrigen Fassungen stehen auf den Seiten dieser Fassungen.*

**Prototyp, Work in Progress.** Nur die Fassung V1.1 ist in Hardware geprüft (teilweise). Die V1.1 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen haben den Status Entwurf. Die fertigen Firmware-Images sind gebaut, aber noch nicht auf echter Hardware getestet.

## Funktionen

| Funktion | V1.1 bis V2.5 | V2.6 bis V2.8.1 | V3 Pro |
|---|:---:|:---:|:---:|
| Vorschau <sub><sup>*14</sup></sub> | <img src="images/IR-RF-Controller-Dev_V2.5_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.5"> | <img src="images/IR-RF-Controller-Dev_V2.8.1_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Dev V2.8.1"> | <img src="images/IR-RF-Controller-Pro_V3.1.2_3d.png" width="130" alt="3D-Ansicht des IR-RF-Controllers Pro V3.1.2"> |
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32 DevKitC (38 Pin), gesteckt | ESP32-S3, aufgelötet |
| 3,3-V-Versorgung der Platine | Linearregler | Schaltregler | Schaltregler |
| WLAN (2,4 GHz) | ✅ | ✅ | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ | ✅ | ✅ |
| Funk 433 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ |
| Funk 868 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ |
| DMX512, galvanisch getrennt <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ |
| Infrarot-Sender <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ |
| 3,5-mm-Buchse für einen externen Infrarot-Sender | ✅ | ✅ <sub><sup>*5</sup></sub> | ✅ <sub><sup>*5</sup></sub> |
| Infrarot-Empfänger <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ |
| Relaisausgang <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ |
| Erweiterungsanschluss (3,3 V) <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ |
| Firmware-Updates über USB <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ |
| Schalter für DMX: Durchschleifen (THRU) oder Abschluss (TERM) | ❌ | ✅ | ✅ |
| Kurzschluss-Erkennung an DMX OUT <sub><sup>*15</sup></sub> | ❌ | ✅ | ✅ |
| Messung der 5-V-Versorgung <sub><sup>*11</sup></sub> | ❌ | ✅ | ❌ |
| LAN <sub><sup>*12</sup></sub> | ❌ | ❌ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ✅ |
| Thread | ❌ | ❌ | ❌ |
| Ausgänge für adressierbare LED-Streifen | ❌ | ❌ | ❌ |
| Messung von Strom und Leistung | ❌ | ❌ | ❌ |
| Temperatursensor | ❌ | ❌ | ❌ |
| Lüfteranschluss | ❌ | ❌ | ❌ |
| Mikrofonanschluss | ❌ | ❌ | ❌ |
| Anschluss für Bewegungsmelder | ❌ | ❌ | ❌ |
| Stromversorgung 12–24 V | ❌ | ❌ | ❌ |

<sub>*1 Bluetooth des ESP32-Moduls; ESPHome kann es als Bluetooth-Proxy für Home Assistant nutzen.</sub><br>
<sub>*2 Ein Funkmodul CC1101 je Frequenz, jedes mit eigenem Antennenanschluss.</sub><br>
<sub>*3 XLR-Anschlüsse, galvanisch vom Rest der Platine getrennt. V1.1 bis V2.5: ein Baustein für Eingang und Ausgang, die Platine sendet oder empfängt. Ab V2.6: getrennte Anschlüsse DMX IN und DMX OUT mit je einem eigenen Baustein. Ab V2.8 (bei der Pro-Variante ab V3.1): Die getrennte DMX-Versorgung hat ein Filter (Spule vor dem Gleichspannungswandler, Kondensator über die Trennstelle).</sub><br>
<sub>*4 Infrarot-LEDs auf der Platine; ab V2.6 vier LEDs.</sub><br>
<sub>*5 Ab V2.6 ist die Buchse gegen elektrostatische Entladung (ESD) geschützt.</sub><br>
<sub>*6 Zum Anlernen der Codes von Fernbedienungen.</sub><br>
<sub>*7 Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme, nur für Kleinspannung. V1.1 bis V2.5: bis 24 V. Ab V2.6 Aufdruck auf der Platine: max. 30 V DC / 2 A.</sub><br>
<sub>*8 Stiftleiste J4 für Zubehör mit 3,3 V. V1.1 bis V2.5: drei GPIOs und 3,3 V. V2.6 bis V2.8.1: 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), ein Ausgang (TX), ein Eingang (EXT), ESD-Schutz. V3 Pro: 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), UART (TX, RX), ESD-Schutz.</sub><br>
<sub>*9 V1.1 bis V2.8.1: nur Versorgung, keine Daten. V2.6 bis V2.8.1: rückstellende Sicherung (Haltestrom 2 A) und eine Schutzdiode gegen Spannungsspitzen; eine Versorgung von mindestens 5 V ist erforderlich. V3 Pro: Versorgung und USB-Daten; elektronische Sicherung, die bei Überspannung abschaltet und Rückstrom in die Quelle sperrt; Schutzdiode gegen Spannungsspitzen.</sub><br>
<sub>*10 V1.1 bis V2.8.1: über den USB-Anschluss des gesteckten DevKits. V3 Pro: über den USB-C-Anschluss der Platine.</sub><br>
<sub>*11 GPIO36 misst die 5-V-Versorgung über einen Spannungsteiler; der Jumper JP1 wählt zwischen dieser Messung und einem Eingang am Erweiterungsanschluss.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*13 IEEE 802.3af über die RJ45-Buchse; USB-C und PoE dürfen gleichzeitig angeschlossen sein, PoE hat Vorrang.</sub><br>
<sub>*14 3D-Ansicht der neuesten Fassung jeder Spalte: V2.5, V2.8.1 und V3.1.2 (Entwurf). Die anderen Fassungen einer Spalte können abweichen; ihre Bilder stehen auf den Seiten dieser Fassungen.</sub><br>
<sub>*15 Die Platine misst den Strom der getrennten Versorgung von DMX OUT. Bei einem Kurzschluss oder Verdrahtungsfehler schaltet die Firmware den Sender ab und versucht es nach 30 Sekunden erneut. Erst ab der V2.8.1 (bei der Pro-Variante ab der V3.1.1), nicht bei der V2.6 bis V2.8 und der V3.0 bis V3.1; Auslegungswerte, nicht gemessen.</sub>

Größe der Platine: 94 × 94 mm (alle Fassungen).

Die Werte für V2.6 bis V2.8.1 und V3 Pro sind Entwurfswerte. Anschlüsse, Pin-Belegung und Hinweise stehen auf den Seiten [V2.6](Dev/V2.6/README.md#deutsch) und [V3 Pro](Pro/V3.1.2/README.md#deutsch); die V2.7 hat dieselbe Schaltung wie die V2.6, die V2.8 hat zusätzlich das Filter in der getrennten DMX-Versorgung, die V2.8.1 die Strommessung an DMX OUT.

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen und bekannte Fehler |
|---|---|---|---|---|
| [**V1.1**](Dev/V1.1/README.md#deutsch) | 02.11.2026 | **in Hardware geprüfte Fassung (teilweise)** | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware, Gehäuse | erste Fassung; siehe „Bekannte Fehler“ |
| [V1.2](Dev/V1.2/README.md#deutsch) | 08.11.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware, Gehäuse | R7 auf 56 Ω geändert; Antennenleitungen überarbeitet; Aufdruck ergänzt |
| [V1.3](Dev/V1.3/README.md#deutsch) | 18.11.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse | größere Beschriftung auf der Platine; Pin-Namen des ESP32-Moduls auf der Platine aufgedruckt |
| [V1.4](Dev/V1.4/README.md#deutsch) | 13.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan; Bestückungsplan (folgt) | Aufdruck auf der Platine englisch; größere kupferfreie Zone unter der Antenne, auch für ein DevKitC mit dem breiten Modul; kleinere Lötstopplack-Öffnungen an der USB-C-Buchse; größere Pads an der 3,5-mm-Buchse J7 |
| [V2.0](Dev/V2.0/README.md#deutsch) | 20.11.2026 | Entwurf | Schaltplan, Berechnungen, Fertigungsdaten, Firmware, Gehäuse | Schaltung des Infrarot-Senders neu ausgelegt; DMX-Baustein auf ISO3088 geändert; Umschaltung der Versorgung korrigiert; Mindestlast für den isolierten DC/DC-Wandler ergänzt; Betriebs-LED gedimmt (R3 22 kΩ) |
| [V2.1](Dev/V2.1/README.md#deutsch) | 21.11.2026 | Entwurf | Schaltplan, Ergänzung zu den Berechnungen, Fertigungsdaten, Firmware, Gehäuse | Infrarot-LEDs in einer Reihe angeordnet; Infrarot-Empfänger versetzt; Betriebs-LED abschaltbar; 3,5-mm-Buchse zum Platinenrand hin versetzt |
| [V2.2](Dev/V2.2/README.md#deutsch) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse | Versionsaufdruck geändert; Fertigungsdaten sonst wie V2.1 |
| [V2.3](Dev/V2.3/README.md#deutsch) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse | USB-C-Anschluss durch einen längeren Typ ersetzt, der bis zur Gehäusewand reicht |
| [V2.4](Dev/V2.4/README.md#deutsch) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse | 3,5-mm-Buchse durch einen anderen Typ ersetzt |
| [V2.5](Dev/V2.5/README.md#deutsch) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse | Antennenanschlüsse durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt |
| [V2.6](Dev/V2.6/README.md#deutsch) | 06.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | getrennte DMX-Anschlüsse für Eingang und Ausgang mit Schalter THRU / TERM; Abwärtswandler für die 3,3-V-Versorgung, Mindestversorgung 5 V; Sicherung und Schutzdiode am USB-C-Eingang; Messung der 5-V-Versorgung; Erweiterungsanschluss J4 neu belegt, mit Sicherung und ESD-Schutz; ESD-Schutz an der 3,5-mm-Buchse; geänderte GPIO-Belegung; siehe Seite der Fassung |
| [V2.7](Dev/V2.7/README.md#deutsch) | 13.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan; Bestückungsplan (folgt) | größere kupferfreie Zone unter der Antenne, auch für ein DevKitC mit dem breiten Modul; kleinere Lötstopplack-Öffnungen an der USB-C-Buchse; größere Pads an J1 und SW2; eine Masseleitung des DMX-Teils breiter |
| [V3 Pro](Pro/V3.0/README.md#deutsch) (V3.0) | 06.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | Variante mit aufgelötetem ESP32-S3, LAN und PoE; DMX-Teil wie V2.6 und V2.7; siehe Seite der Fassung |
| [V2.8](Dev/V2.8/README.md#deutsch) | 17.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | keine Leitungen auf der Oberseite unter den Funkmodulen, mehr Masse-Vias an den Modulen, zusätzlicher Kondensator an einem Funkmodul, Filter in der Versorgung des getrennten DMX-Wandlers, Lötpads des 868-MHz-Moduls nach Datenblatt, Polungsmarken der Infrarot-LEDs, neue Beschriftung |
| [V3 Pro](Pro/V3.1/README.md#deutsch) (V3.1) | 17.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | wie V2.8 beim DMX-Filter; Kondensatoren an den elektronischen Sicherungen nach Datenblatt; korrigierter Rückfall von PoE auf USB-C; siehe Seite der Fassung |
| [V2.8.1](Dev/V2.8.1/README.md#deutsch) | 21.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | Strommessung an DMX OUT mit Abschaltung bei Kurzschluss, DMX-Anschlüsse mit ISO beschriftet, Schutzdioden mit kleinerer Kapazität, Keramikkondensatoren X7R, Beschriftung nicht mehr auf Lötflächen |
| [V3 Pro](Pro/V3.1.1/README.md#deutsch) (V3.1.1) | 22.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V2.8.1 bei Strommessung und DMX-Anschlüssen; LEDs der LAN-Buchse dimmbar, Kondensator am Überspannungseingang der USB-Sicherung, größere Abstände am PoE-Eingang; siehe Seite der Fassung |
| [V3 Pro](Pro/V3.1.2/README.md#deutsch) (V3.1.2) | 26.12.2026 | Entwurf | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V3.1.1; der Kondensator C52 am Quarz des Ethernet-Bausteins und der Widerstand R81 sind richtig angeschlossen; Führungslöcher der USB-C-Buchse und Schlitze des Schalters SW3 berichtigt |

## Bekannte Fehler

### V1.1

- **R7 an der Buchse für einen externen Infrarot-Sender (V1.1 bis V1.3)** wird über seine Belastbarkeit von 0,1 W hinaus belastet, wenn die Platine mit einem externen Sender an dieser Buchse und einem Tastverhältnis von 50 % sendet: etwa 0,30 W auf der V1.1 (22 Ω) und etwa 0,12 W auf der V1.2 und V1.3 (56 Ω). Auf der V1.1 wird die Buchse deshalb nur für kurze Sendungen verwendet, oder R7 wird durch einen Widerstand mit 56 Ω, Bauform 0603, 0,25 W ersetzt. Auf der V1.2 und V1.3 genügt ein Tastverhältnis von 25 % (etwa 0,06 W). Ab V2.0 korrigiert (56 Ω, 0,25 W).
- **DMX-Baustein ISO3082:** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s. In allen bisherigen Tests mit kurzen Leitungen hat er fehlerfrei gesendet und empfangen. Ab V2.0 verwendet der Entwurf den ISO3088.
- **U2 (LM66100) sperrt keinen Rückstrom.** U2 verbindet die 3,3-V-Versorgung der Platine mit dem 3,3-V-Pin des DevKits. Der Freigabe-Pin von U2 liegt an Masse. Laut Datenblatt sperrt das Bauteil Rückstrom nur, wenn dieser Pin mit seinem Ausgang verbunden ist. Ab V2.0 korrigiert.
- **Die Betriebs-LED** ist hell und lässt sich nicht abschalten. Ab V2.1 ist sie abschaltbar.

## Was auf der V1.1 getestet ist

- Die Fassung wurde mit ESPHome betrieben. Funk, Infrarot und der DMX-Ausgang wurden dabei verwendet.
- Das Senden und Empfangen von DMX512 zwischen zwei Platinen ist getestet. Der Testbericht steht im Repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

## Hinweise zu den Dateien

- Von der Fassung V1.1 liegt kein Schaltplan-Export vor. Die Schaltplan-PDFs der V1.1 sind aus denen der V1.2 abgeleitet. Geändert wurden nur der Wert von R7 und die Versionsangabe. Die übrigen Änderungen der V1.2 betreffen nur das Layout der Leiterplatte.
- Der Ordner `Dev/V1.1/manufacturing/` enthält BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro. Sie enthalten alle 67 Bauteile einschließlich der 16 bedrahteten Bauteile, mit den Teilenummern der Hersteller. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre CPL enthält nur die 51 SMD-Bauteile für die maschinelle Bestückung. Für eine Bestellung werden das Gerber-Archiv, eine BOM und eine CPL benötigt.
- Ab der V2.6 enthält der Ordner `manufacturing/` zwei Unterordner mit gleichen Dateinamen: `JLCPCB/` mit den Dateien für das Hochladen bei JLCPCB und `Other/` mit denselben Platinendaten für andere Hersteller. Dazu enthält der Ordner einen Bestückungsplan mit allen Bezeichnern, weil nicht alle Bezeichner auf der Platine gedruckt sind. Die README im Ordner `manufacturing/` erklärt die Unterschiede.
- Die Fertigungsdaten der Fassungen mit dem Status Entwurf sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die Fassungen V1.x und V2.x sind zwei Entwicklungslinien. Die V1.3 führt die Linie der V1.1 fort. Die V2.0 ist ein überarbeiteter Entwurf, der von der V1.3 ausgeht. Die V3 Pro ist eine Variante der V2.6 bis V2.8.1 mit aufgelötetem ESP32-S3, LAN und PoE.
- Die technische Dokumentation im Ordner `docs/` beschreibt die V1.2 und nennt die Unterschiede zur V1.1.
- Jede Fassung hat einen eigenen Ordner `enclosure/` mit den Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung. Die Übersicht über alle Gehäuse von V1.1 bis V3 Pro steht im Ordner [`enclosure/`](enclosure/README.md#deutsch).
- Der Ordner `firmware/` jeder Fassung enthält die ESPHome-Konfiguration und ein fertiges Firmware-Image für die erste Installation, dazu eine Datei für OTA-Updates. Fassungen mit gleicher Pin-Belegung verwenden dieselbe Konfiguration: V1.1 bis V2.0, V2.1 bis V2.5, V2.6 bis V2.8 sowie V3.0 und V3.1 der Pro-Variante; die Dateinamen tragen die erste Fassung der jeweiligen Gruppe. Die V2.8.1, die Pro V3.1.1 und die Pro V3.1.2 haben eine eigene Konfiguration mit der Strommessung an DMX OUT. Die Konfigurationen der V1.1 bis V2.5 sind von der Konfiguration der V2.6 abgeleitet. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. Löt- und Inbetriebnahme-Anleitung: (folgt)
- Die Schaltplan-PDF der V1.1 bis V2.1 und die technische Dokumentation in `docs/` sind deutsch. Die Schaltplan-PDF der V1.4, V2.6 bis V2.8.1 und V3 Pro und die Berechnungen der V2.0 und V2.1 sind englisch; die Seiten und die Berechnungen enthalten den deutschen Text in einem Block zum Aufklappen.

</details>
