# DMX

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The DMX boards connect DMX512 lighting equipment to a network. They receive DMX512 or send it, as selected by the firmware. The DMX port is galvanically isolated from the rest of the board. The firmware is ESPHome. The boards are operated from Home Assistant.

**Prototypes, work in progress.** Four boards are published so far: the [Mini PoE](Mini-PoE/), the [Mini USB-C](Mini-USB-C/), the [Nano USB-C](Nano-USB-C/) and the [Pico](Pico/). All four have the status design.

## Variants

All variants have one DMX channel with the exception of the Duo, which has two. The ESP module is soldered onto the board. The firmware is installed through the USB-C port of the board.

| Variant | Short description | State |
|---|---|---|
| [Pico](Pico/) | smallest board: 1 DMX channel, one XLR3 socket, Wi-Fi, supply through USB-C, ESP32-C3 | Revision V1.0 with the status design. |
| [Mini PoE](Mini-PoE/) | 1 DMX channel, XLR3 and XLR5 sockets in parallel, LAN with Power over Ethernet (alternatively USB-C), Wi-Fi as second connection, ESP32-S3 | Revision V1.0 with the status design. |
| [Nano USB-C](Nano-USB-C/) | 1 DMX channel, one XLR3 socket, Wi-Fi, supply and USB data through USB-C, ESP32-C3; very similar to the Pico, in addition 10 test points, an LED for the DMX channel and a third mounting hole | Revision V1.0 with the status design. |
| Nano PoE | as Nano USB-C, additionally LAN with Power over Ethernet | planned |
| [Mini USB-C](Mini-USB-C/) | as Mini PoE, without LAN and Power over Ethernet: 1 DMX channel, XLR3 and XLR5 sockets in parallel, Wi-Fi, supply and USB data through USB-C, ESP32-S3 | Revision V1.0 with the status design. |
| Duo USB-C | 2 DMX channels with separate isolation, two pairs of XLR3 and XLR5 sockets, Wi-Fi, supply through USB-C, ESP32-S3 | planned |
| Duo PoE | as Duo USB-C, additionally LAN with Power over Ethernet | planned |

Variants marked "planned" have no folder in this repository yet. Their data can change before a design exists.

| | Pico | Nano USB-C | Mini USB-C | Mini PoE |
|---|:---:|:---:|:---:|:---:|
| Preview | <img src="images/DMX-Pico_V1.0_3d.png" width="130" alt="3D view of the DMX Pico V1.0"> | <img src="images/DMX-Nano-USB-C_V1.0_3d.png" width="130" alt="3D view of the DMX Nano USB-C V1.0"> | <img src="images/DMX-Mini-USB-C_V1.0_3d.png" width="130" alt="3D view of the DMX Mini USB-C V1.0"> | <img src="images/DMX-Mini-PoE_V1.0_3d.png" width="130" alt="3D view of the DMX Mini PoE V1.0"> |
| Revision in this table | V1.0 | V1.0 | V1.0 | V1.0 |
| Status | design | design | design | design |
| ESP module | ESP32-C3, soldered | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered |
| Firmware | ESPHome | ESPHome | ESPHome | ESPHome |
| DMX channels | 1 | 1 | 1 | 1 |
| XLR sockets (female) | 1 × XLR3 | 1 × XLR3 | 1 × XLR3 and 1 × XLR5 <sub><sup>*1</sup></sub> | 1 × XLR3 and 1 × XLR5 <sub><sup>*1</sup></sub> |
| Through-hole parts, soldered by hand <sub><sup>*2</sup></sub> | 3 | 3 | 4 | 5 |
| Surface-mounted parts for machine assembly | 56 | 58 | 57 | 120 |
| Mounting holes | 2 × M3 | 3 × M3 | 3 × M3 | 4 × M3 |
| Size in mm | 45 × 50 | 50 × 50 | 75.6 × 50 | 86.5 × 64 |
| Enclosure | not yet available | not yet available | not yet available | not yet available |
| DMX512, sending or receiving <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Galvanic isolation of the DMX port <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Termination 120 ohm <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Wi-Fi (2.4 GHz) | ✅ | ✅ | ✅ | ✅ <sub><sup>*6</sup></sub> |
| Power supply through USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Electronic fuse at the power input <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Surge protection at the power input <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| ESD protection at the USB-C data lines | ✅ | ✅ | ✅ | ✅ |
| Firmware updates through the USB-C port | ✅ | ✅ | ✅ | ✅ |
| Dimmable status LEDs <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| BOOT button | ✅ | ✅ | ✅ | ✅ |
| Test points <sub><sup>*11</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Ethernet <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ❌ | ✅ |
| Second DMX channel | ❌ | ❌ | ❌ | ❌ |
| Relay, infrared, radio | ❌ | ❌ | ❌ | ❌ |

<sub>*1 The XLR3 socket and the XLR5 socket are connected in parallel.</sub><br>
<sub>*2 Pico and Nano USB-C: XLR3 socket, jumper header, isolated DC/DC converter. Mini USB-C: in addition the XLR5 socket. Mini PoE: in addition the XLR5 socket and the RJ45 socket.</sub><br>
<sub>*3 The firmware selects the direction; after every start the port receives and its driver is off.</sub><br>
<sub>*4 The DMX side has its own isolated 5 V supply; the bus lines A and B have series resistors and a protection diode against overvoltage at each socket.</sub><br>
<sub>*5 Set with a jumper; the firmware can neither read nor change it.</sub><br>
<sub>*6 Mini PoE: Wi-Fi is the second connection in addition to LAN.</sub><br>
<sub>*7 5 V without negotiation (5.1 kohm at the CC lines); USB Power Delivery is not supported.</sub><br>
<sub>*8 Switches off at overvoltage and blocks reverse current into the source. Current limit about 1 A on the Pico, the Nano USB-C and the Mini USB-C; on the Mini PoE one fuse each for USB-C and PoE with about 2 A each (design values, not measured).</sub><br>
<sub>*9 Protection diode against voltage spikes at the USB-C input, designed for operation at 5 V; on the Mini PoE also at the input of the PoE module.</sub><br>
<sub>*10 The firmware sets the brightness of the status LED. Nano USB-C, Mini USB-C and Mini PoE: also of the LED for the DMX channel. Mini PoE: also of the two LEDs of the RJ45 socket, as a pair and with at least 5 % brightness.</sub><br>
<sub>*11 Nano USB-C and Mini USB-C: 10, Mini PoE: 12 test points for supplies and signals.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*13 IEEE 802.3af; PoE has priority over USB-C, and the switch-over needs no firmware.</sub>

## Notes on the table

- The values in the table are design values of revision V1.0. The current limits of the electronic fuses have not been measured on a board. Details are on the pages of the boards.
- The Nano USB-C is very similar to the Pico: it has the same circuit and the same pin assignment. In addition it has 10 test points, an LED for the DMX channel and a third mounting hole on a board that is 5 mm wider.
- The DMX side is separated from the logic side by a copper-free band of 3.0 mm on all four copper layers. Only the transceiver ISO3088 and the isolated DC/DC converter B0505S-1WR3 cross this band; at their pins the distances are given by the parts.
- The firmware needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet (see the section Firmware below).
- The preview pictures are 3D views of revision V1.0, rendered from its Gerber, BOM and placement files. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. A click on a picture opens the larger view.

## Common properties

- DMX512 port with the isolation circuit of the [IR-RF-Controller](../IR-RF-Controller/) from revision V2.6: transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 for the isolated supply, series resistors of 10 ohm and a protection diode PSM712 at the bus lines.
- All XLR sockets are female.
- Each DMX port can receive or send. The firmware selects the direction. After every start the port receives, and the driver is off.
- The 120 ohm termination is set with a jumper and is not changed by the firmware.
- ESP32-S3 (module ESP32-S3-WROOM-1-N8) or ESP32-C3 (module ESP32-C3-MINI-1-N4), soldered onto the board. Firmware updates are possible through the USB-C port of the board.
- Supply through USB-C (5 V) with an electronic fuse TPS259470A. The PoE variants take 5 V from a PoE module (IEEE 802.3af); PoE has priority over USB-C.
- 4 copper layers. All parts are on the top side. The surface-mounted parts are intended for machine assembly. The XLR sockets, the RJ45 socket of the PoE variants, the jumper header and the isolated DC/DC converter are through-hole parts and are soldered by hand.
- The firmware is ESPHome. It needs the component `dmx` from an ESPHome pull request that is not merged yet (see below).

## Revisions

| Board | Revision | Date | Status | Page |
|---|---|---|---|---|
| Pico | V1.0 | 2026-12-15 | design | [Pico V1.0](Pico/V1.0/README.md) |
| Mini USB-C | V1.0 | 2026-12-16 | design | [Mini USB-C V1.0](Mini-USB-C/V1.0/README.md) |
| Nano USB-C | V1.0 | 2026-12-16 | design | [Nano USB-C V1.0](Nano-USB-C/V1.0/README.md) |
| Mini PoE | V1.0 | 2026-12-15 | design | [Mini PoE V1.0](Mini-PoE/V1.0/README.md) |

Each revision folder contains the schematic (A4 and A3), the manufacturing data for JLCPCB and for other manufacturers and the firmware with ready-made firmware images. Assembly drawing: (coming soon). Enclosure: not yet available.

## Firmware

The firmware of all boards is an ESPHome configuration. The DMX port uses the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521) ("[dmx] DMX Core functionality"). This pull request is not merged yet. ESPHome downloads the component during the compilation, fixed to one commit. The `firmware` folder of each revision describes the details, the licences and the ready-made firmware image for the first setup.

Only one DMX controller may send on a DMX line. The transmitter of the board may be switched on only when no other controller is connected to the line. The termination is set only at the last device of a line.

## Licence

The files of the boards are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folders contain ESPHome configurations. A firmware compiled from them contains the ESPHome runtime, so the GNU General Public License version 3 (GPLv3) applies to these folders. Each `firmware` folder contains its own `LICENSE` file. The ready-made firmware images also contain the library esp_dmx, which is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` of each `firmware` folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX

Die DMX-Platinen verbinden DMX512-Lichttechnik mit einem Netzwerk. Sie empfangen DMX512 oder senden es, je nach Einstellung der Firmware. Der DMX-Anschluss ist vom Rest der Platine galvanisch getrennt. Die Firmware ist ESPHome. Die Platinen werden aus Home Assistant bedient.

**Prototypen, Work in Progress.** Bisher sind vier Platinen veröffentlicht: der [Mini PoE](Mini-PoE/README.md#deutsch), der [Mini USB-C](Mini-USB-C/README.md#deutsch), der [Nano USB-C](Nano-USB-C/README.md#deutsch) und der [Pico](Pico/README.md#deutsch). Alle vier haben den Status Entwurf.

## Varianten

Alle Varianten haben einen DMX-Kanal, mit Ausnahme des Duo mit zwei Kanälen. Das ESP-Modul ist aufgelötet. Die Firmware wird über den USB-C-Anschluss der Platine aufgespielt.

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Pico](Pico/README.md#deutsch) | kleinste Platine: 1 DMX-Kanal, eine XLR3-Buchse, WLAN, Versorgung über USB-C, ESP32-C3 | Fassung V1.0 mit dem Status Entwurf. |
| [Mini PoE](Mini-PoE/README.md#deutsch) | 1 DMX-Kanal, XLR3- und XLR5-Buchse parallel, LAN mit Power over Ethernet (ersatzweise USB-C), WLAN als zweite Verbindung, ESP32-S3 | Fassung V1.0 mit dem Status Entwurf. |
| [Nano USB-C](Nano-USB-C/README.md#deutsch) | 1 DMX-Kanal, eine XLR3-Buchse, WLAN, Versorgung und USB-Daten über USB-C, ESP32-C3; dem Pico sehr ähnlich, zusätzlich 10 Testpunkte, eine LED für den DMX-Kanal und ein drittes Befestigungsloch | Fassung V1.0 mit dem Status Entwurf. |
| Nano PoE | wie Nano USB-C, zusätzlich LAN mit Power over Ethernet | geplant |
| [Mini USB-C](Mini-USB-C/README.md#deutsch) | wie Mini PoE, ohne LAN und Power over Ethernet: 1 DMX-Kanal, XLR3- und XLR5-Buchse parallel, WLAN, Versorgung und USB-Daten über USB-C, ESP32-S3 | Fassung V1.0 mit dem Status Entwurf. |
| Duo USB-C | 2 DMX-Kanäle mit getrennter Isolierung, zwei Paare aus XLR3- und XLR5-Buchse, WLAN, Versorgung über USB-C, ESP32-S3 | geplant |
| Duo PoE | wie Duo USB-C, zusätzlich LAN mit Power over Ethernet | geplant |

Varianten mit dem Stand „geplant“ haben in diesem Repository noch keinen Ordner. Ihre Daten können sich ändern, bevor ein Entwurf vorliegt.

| | Pico | Nano USB-C | Mini USB-C | Mini PoE |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <img src="images/DMX-Pico_V1.0_3d.png" width="130" alt="3D-Ansicht des DMX Pico V1.0"> | <img src="images/DMX-Nano-USB-C_V1.0_3d.png" width="130" alt="3D-Ansicht des DMX Nano USB-C V1.0"> | <img src="images/DMX-Mini-USB-C_V1.0_3d.png" width="130" alt="3D-Ansicht des DMX Mini USB-C V1.0"> | <img src="images/DMX-Mini-PoE_V1.0_3d.png" width="130" alt="3D-Ansicht des DMX Mini PoE V1.0"> |
| Fassung in dieser Tabelle | V1.0 | V1.0 | V1.0 | V1.0 |
| Status | Entwurf | Entwurf | Entwurf | Entwurf |
| ESP-Modul | ESP32-C3, aufgelötet | ESP32-C3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet |
| Firmware | ESPHome | ESPHome | ESPHome | ESPHome |
| DMX-Kanäle | 1 | 1 | 1 | 1 |
| XLR-Buchsen (weiblich) | 1 × XLR3 | 1 × XLR3 | 1 × XLR3 und 1 × XLR5 <sub><sup>*1</sup></sub> | 1 × XLR3 und 1 × XLR5 <sub><sup>*1</sup></sub> |
| Bedrahtete Bauteile, von Hand gelötet <sub><sup>*2</sup></sub> | 3 | 3 | 4 | 5 |
| Oberflächenmontierte Bauteile für die maschinelle Bestückung | 56 | 58 | 57 | 120 |
| Befestigungslöcher | 2 × M3 | 3 × M3 | 3 × M3 | 4 × M3 |
| Größe in mm | 45 × 50 | 50 × 50 | 75,6 × 50 | 86,5 × 64 |
| Gehäuse | noch nicht verfügbar | noch nicht verfügbar | noch nicht verfügbar | noch nicht verfügbar |
| DMX512, Senden oder Empfangen <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Galvanische Trennung des DMX-Anschlusses <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Abschluss 120 Ohm <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| WLAN (2,4 GHz) | ✅ | ✅ | ✅ | ✅ <sub><sup>*6</sup></sub> |
| Stromversorgung über USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Elektronische Sicherung am Versorgungseingang <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Überspannungsschutz am Versorgungseingang <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| ESD-Schutz an den USB-C-Datenleitungen | ✅ | ✅ | ✅ | ✅ |
| Firmware-Updates über den USB-C-Anschluss | ✅ | ✅ | ✅ | ✅ |
| Dimmbare Status-LEDs <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Taster BOOT | ✅ | ✅ | ✅ | ✅ |
| Testpunkte <sub><sup>*11</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Ethernet <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ❌ | ✅ |
| Zweiter DMX-Kanal | ❌ | ❌ | ❌ | ❌ |
| Relais, Infrarot, Funk | ❌ | ❌ | ❌ | ❌ |

<sub>*1 Die XLR3-Buchse und die XLR5-Buchse sind parallel geschaltet.</sub><br>
<sub>*2 Pico und Nano USB-C: XLR3-Buchse, Stiftleiste für die Steckbrücke, getrennter DC/DC-Wandler. Mini USB-C: zusätzlich die XLR5-Buchse. Mini PoE: zusätzlich die XLR5-Buchse und die RJ45-Buchse.</sub><br>
<sub>*3 Die Firmware wählt die Richtung; nach jedem Start empfängt der Anschluss, und sein Treiber ist aus.</sub><br>
<sub>*4 Die DMX-Seite hat eine eigene, galvanisch getrennte 5-V-Versorgung; die Busleitungen A und B haben Vorwiderstände und an jeder Buchse eine Schutzdiode gegen Überspannung.</sub><br>
<sub>*5 Mit einer Steckbrücke gesetzt; die Firmware kann ihn weder lesen noch ändern.</sub><br>
<sub>*6 Mini PoE: WLAN ist die zweite Verbindung neben LAN.</sub><br>
<sub>*7 5 V ohne Aushandlung (5,1 kOhm an den CC-Leitungen); USB Power Delivery wird nicht unterstützt.</sub><br>
<sub>*8 Schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Strombegrenzung etwa 1 A beim Pico, beim Nano USB-C und beim Mini USB-C; beim Mini PoE je eine Sicherung für USB-C und PoE mit jeweils etwa 2 A (Auslegungswerte, nicht gemessen).</sub><br>
<sub>*9 Schutzdiode gegen Spannungsspitzen am USB-C-Eingang, ausgelegt für den Betrieb mit 5 V; beim Mini PoE auch am Eingang des PoE-Moduls.</sub><br>
<sub>*10 Die Firmware stellt die Helligkeit der Status-LED ein. Nano USB-C, Mini USB-C und Mini PoE: auch die der LED für den DMX-Kanal. Mini PoE: auch die der beiden LEDs der RJ45-Buchse, als Paar und mit mindestens 5 % Helligkeit.</sub><br>
<sub>*11 Nano USB-C und Mini USB-C: 10, Mini PoE: 12 Testpunkte für Versorgungen und Signale.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*13 IEEE 802.3af; PoE hat Vorrang vor USB-C, die Umschaltung braucht keine Firmware.</sub>

## Hinweise zur Tabelle

- Die Werte in der Tabelle sind Auslegungswerte der Fassung V1.0. Die Strombegrenzung der elektronischen Sicherungen ist nicht an einer Platine gemessen. Einzelheiten stehen auf den Seiten der Platinen.
- Der Nano USB-C ist dem Pico sehr ähnlich: Er hat dieselbe Schaltung und dieselbe Pin-Belegung. Zusätzlich hat er 10 Testpunkte, eine LED für den DMX-Kanal und ein drittes Befestigungsloch auf einer um 5 mm breiteren Platine.
- Die DMX-Seite ist von der Logikseite durch ein kupferfreies Band von 3,0 mm auf allen vier Kupferlagen getrennt. Nur der Baustein ISO3088 und der getrennte DC/DC-Wandler B0505S-1WR3 überbrücken dieses Band; an ihren Anschlüssen sind die Abstände durch die Bauteile vorgegeben.
- Die Firmware braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist (siehe den Abschnitt Firmware weiter unten).
- Die Vorschaubilder sind 3D-Ansichten der Fassung V1.0, gerendert aus ihren Gerber-, Stücklisten- und Bestückungsdateien. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Ein Klick auf ein Bild öffnet die große Ansicht.

## Gemeinsame Eigenschaften

- DMX512-Anschluss mit der Trennschaltung des [IR-RF-Controllers](../IR-RF-Controller/README.md#deutsch) ab der Fassung V2.6: Baustein ISO3088, getrennter DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 für die getrennte Versorgung, Reihenwiderstände von 10 Ohm und eine Schutzdiode PSM712 an den Busleitungen.
- Alle XLR-Buchsen sind weiblich.
- Jeder DMX-Anschluss kann empfangen oder senden. Die Firmware wählt die Richtung. Nach jedem Start empfängt der Anschluss, und der Treiber ist aus.
- Der Abschluss mit 120 Ohm wird mit einer Steckbrücke gesetzt und von der Firmware nicht verändert.
- ESP32-S3 (Modul ESP32-S3-WROOM-1-N8) oder ESP32-C3 (Modul ESP32-C3-MINI-1-N4), auf die Platine gelötet. Firmware-Updates sind über den USB-C-Anschluss der Platine möglich.
- Versorgung über USB-C (5 V) mit einer elektronischen Sicherung TPS259470A. Die PoE-Varianten beziehen 5 V aus einem PoE-Modul (IEEE 802.3af); PoE hat Vorrang vor USB-C.
- 4 Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die oberflächenmontierten Bauteile sind für die maschinelle Bestückung vorgesehen. Die XLR-Buchsen, die RJ45-Buchse der PoE-Varianten, die Stiftleiste für die Steckbrücke und der getrennte DC/DC-Wandler sind bedrahtete Bauteile und werden von Hand gelötet.
- Die Firmware ist ESPHome. Sie braucht die Komponente `dmx` aus einem ESPHome-Pull-Request, der noch nicht übernommen ist (siehe unten).

## Fassungen

| Platine | Fassung | Datum | Status | Seite |
|---|---|---|---|---|
| Pico | V1.0 | 15.12.2026 | Entwurf | [Pico V1.0](Pico/V1.0/README.md#deutsch) |
| Mini USB-C | V1.0 | 16.12.2026 | Entwurf | [Mini USB-C V1.0](Mini-USB-C/V1.0/README.md#deutsch) |
| Nano USB-C | V1.0 | 16.12.2026 | Entwurf | [Nano USB-C V1.0](Nano-USB-C/V1.0/README.md#deutsch) |
| Mini PoE | V1.0 | 15.12.2026 | Entwurf | [Mini PoE V1.0](Mini-PoE/V1.0/README.md#deutsch) |

Jeder Ordner einer Fassung enthält den Schaltplan (A4 und A3), die Fertigungsdaten für JLCPCB und für andere Hersteller und die Firmware mit fertigen Firmware-Abbildern. Bestückungsplan: (folgt). Gehäuse: noch nicht verfügbar.

## Firmware

Die Firmware aller Platinen ist eine ESPHome-Konfiguration. Der DMX-Anschluss verwendet die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521) („[dmx] DMX Core functionality“). Dieser Pull Request ist noch nicht übernommen. ESPHome lädt die Komponente beim Übersetzen herunter, fest auf einen Commit eingestellt. Der Ordner `firmware` jeder Fassung beschreibt die Einzelheiten, die Lizenzen und das fertige Firmware-Abbild für die erste Einrichtung.

Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Sender der Platine darf nur eingeschaltet werden, wenn kein anderes Steuergerät an der Leitung hängt. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

## Lizenz

Die Dateien der Platinen stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Die Ordner `firmware` enthalten ESPHome-Konfigurationen. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit, deshalb gilt für diese Ordner die GNU General Public License Version 3 (GPLv3). Jeder Ordner `firmware` enthält eine eigene Datei `LICENSE`. Die fertigen Firmware-Abbilder enthalten außerdem die Bibliothek esp_dmx, die unter der MIT-Lizenz steht; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` jedes Ordners `firmware`.

</details>
