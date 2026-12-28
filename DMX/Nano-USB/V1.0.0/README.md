<img src="../../../images/banner/dmx-nano-usb.jpg" width="100%" alt="DMX Nano USB V1.0.0">

<a name="dmx-nano-usb-v10" id="dmx-nano-usb-v10"></a>

# DMX Nano USB V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

V1.0.0 is the first revision of the [DMX Nano USB](../README.md). Date of the revision: 2026-12-16. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board is the smallest of the family.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">2026‑12‑16</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-USB_V1.0.0_3d.png" alt="3D view of the DMX Nano USB V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_3d_top.png" width="100%" alt="Top side of the DMX Nano USB V1.0.0, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_3d_bottom.png" width="100%" alt="Bottom side of the DMX Nano USB V1.0.0, seen from below, 3D view"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_top.png" width="100%" alt="Top side of the bare board DMX Nano USB V1.0.0, rendered from the Gerber files"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_bottom.png" width="100%" alt="Bottom side of the bare board DMX Nano USB V1.0.0, seen from below, rendered from the Gerber files"></td>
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

V1.0.0 is the first revision of the [DMX Nano USB](../README.md). Date of the revision: 2026-12-16. The board connects one galvanically isolated DMX512 port with an XLR3 socket to a Wi-Fi network. It is supplied through USB-C; the same port carries the USB data of the ESP32-C3. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome. The board is the smallest of the family. In addition to the basic circuit it has 10 test points, a second LED for the DMX channel (GPIO5) and a third mounting hole.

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

## Technical data

| Item | Value |
|---|---|
| ESP module | ESP32-C3-MINI-1-N4 (4 MB flash), soldered; the antenna is at the right edge of the board, and the area around it is free of copper on all layers |
| PCB | 50.0 × 50.0 mm, corners with a radius of 2 mm, 4 copper layers (outer layers 1 oz; standard 0.5 oz inner layers with the JLC stackup JLC04161H-7628 are sufficient), all parts on the top side, 3 mounting holes M3 |
| Number of parts | 61 parts and 10 test points (71 positions). 58 surface-mounted parts are intended for machine assembly, including the USB-C socket J1. 3 through-hole parts are soldered by hand: J2, JP1 and U12. |
| Power supply | 5 V through USB-C (J1) |
| USB | USB-C J1 at the front edge, data lines connected to the native USB of the ESP32-C3 (GPIO18, GPIO19), ESD protection device SRV05-4 |
| DMX512 | one port with the transceiver ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 (5.0 V) for the isolated side, series resistors of 10 ohm, protection diode PSM712 |
| Socket for DMX | XLR3 NC3FAH1 (J2), female, at the front edge |
| Termination | 120 ohm (two resistors of 240 ohm), connected with the jumper JP1 |
| 3.3 V supply | buck converter SY8089 |

## Connectors and controls

| Designator | Type | Function |
|---|---|---|
| J1 | USB-C | Power supply 5 V and USB data of the ESP32-C3 (firmware, log) |
| J2 | XLR3, female | DMX (pin 1 GND, pin 2 B or Data −, pin 3 A or Data +) |
| JP1 | pin header, 2 pins | Termination 120 ohm (jumper set = termination on) |
| SW1 | push button | BOOT (GPIO9) |
| LED1 | LED | Status LED STAT |
| LED2 | LED | DMX LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 to TP12 | test points | Measuring points for supplies and signals: 3V3, ESP32-C3 EN, TXD0, GND, 5 V, RXD0, DMX A, DMX B, isolated GND, isolated 5 V. The numbers TP3 and TP7 are not used; the other numbers are the same as on the DMX Mini LAN and the DMX Mini USB. |

Only the designators of connectors, jumpers, push buttons, integrated circuits and LEDs are printed on the board. The designators of resistors, capacitors, diodes, inductors and the test points are not printed. Assembly drawing with all designators: (coming soon).

## Details

<a name="power-supply" id="power-supply"></a>

<details>
<summary><b>Power supply</b></summary>

- The board is supplied through USB-C with 5 V. The CC lines have 5.1 kohm resistors; the board takes 5 V without negotiation. The USB-C input is intended for 5 V only; USB Power Delivery is not supported. The protection diode SMAJ15CA is designed for operation at 5 V.
- The input has a protection diode SMAJ15CA, an ESD protection device SRV05-4 at the data lines and an electronic fuse TPS259470A. The fuse switches off at overvoltage and blocks reverse current into the source. It limits the current to about 1 A (resistor R6 with 3.3 kohm).
- A buck converter SY8089 generates the 3.3 V of the board.
- Current from USB-C, calculated with the maximum values of the datasheets: up to 0.48 A continuously (Wi-Fi transmitting all the time, DMX sending into a terminated line), short peaks up to 0.72 A in the worst case (short circuit on the DMX line). A USB 2.0 port is specified for 500 mA; the board requests only the standard current (5.1 kohm at the CC lines).

</details>

<a name="dmx" id="dmx"></a>

<details>
<summary><b>DMX</b></summary>

- Transceiver U11 (ISO3088). The driver enable and the receiver enable are connected and are driven by GPIO0. A pull-down resistor of 10 kohm keeps the driver off until the firmware runs, so the port receives after every start.
- The isolated supply comes from the DC/DC converter U12 (B0505S-1WR3) through the linear regulator U13 (TLV76750). Three resistors of 750 ohm are the minimum load of the converter.
- The bus lines A and B go through resistors of 10 ohm to the socket J2, which has a protection diode PSM712.
- The isolation barrier between the logic side and the DMX side is a free band in the copper layers. The DC/DC converter and the ISO3088 cross it.
- All three mounting holes are connected to GND of the logic side; none of them is on the DMX side.
- **Known limit of the design:** in a permanent short circuit between A and B while the board is sending, the ISO3088 limits the current and switches off thermally. In the worst case the series resistors of 10 ohm (rated 0.33 W) are loaded above their rated power. This is to be measured on the first sample.
- Only one DMX controller may send on a DMX line. The termination is set only at the last device of a line.

</details>

<a name="pin-assignment-esp32-c3" id="pin-assignment-esp32-c3"></a>

<details>
<summary><b>Pin assignment (ESP32-C3)</b></summary>

| GPIO | Function | Note |
|---|---|---|
| 0 | DMX direction (DE and /RE of the ISO3088) | pull-down 10 kohm; low = receive, high = send |
| 1 | DMX RX (ISO3088 pin R) | pull-up 10 kohm |
| 2 | DMX TX (ISO3088 pin D) | strapping pin, pull-up 10 kohm |
| 3 | Status LED STAT | |
| 5 | DMX LED CH1 | |
| 8 | not used | strapping pin, pull-up 10 kohm |
| 9 | BOOT button SW1 | strapping pin, pull-up 10 kohm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20, 21 | UART0 RXD0, TXD0 | test points, not used by the firmware |

All other GPIOs (4, 6, 7, 10) are not connected. The LED CH1 and the test points of UART0 use their own pins.

</details>

<a name="notes-for-the-firmware" id="notes-for-the-firmware"></a>

<details>
<summary><b>Notes for the firmware</b></summary>

- **Download mode through USB-C:** needed only if the computer cannot connect over USB. The BOOT button SW1 is held while the USB cable is plugged in. This procedure is derived from the circuit.
- **Start-up messages:** at every start the ROM loader writes messages to the test point of GPIO21 (TXD0, 115200 baud).
- **Wi-Fi:** the board has no LAN. The ready-made firmware image opens the setup access point "DMX Nano USB Setup" at the first start and whenever the board has had no Wi-Fi connection for 90 seconds. The [README of the firmware](firmware/README.md) describes the procedure.
- **ESPHome:** the configuration is in the folder `firmware`. It needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet. The [README of the firmware](firmware/README.md) describes the details.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points (2)</b></summary>

- Enclosure: [enclosure](enclosure/README.md) (3D-printed, status design).
- Assembly drawing: (coming soon).

</details>

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, divided by function, with the overview of all parts as the last page ([`DMX-Nano-USB_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-USB_V1.0.0_schematic_sheets_A4.pdf)), and the overview page in A3 with all parts arranged as on the board ([`DMX-Nano-USB_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-USB_V1.0.0_schematic_overview_A3.pdf)). The PDFs are in English. |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL for JLCPCB and for other manufacturers, the parts that are soldered by hand and the options for the order, see the [README](manufacturing/README.md). Assembly drawing: (coming soon) |
| [`firmware/`](firmware/README.md) | ESPHome configuration, configuration for the first setup without key and ready-made firmware images (`factory` for the first installation through USB, `ota` for updates), licence files |

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="dmx-nano-usb-v10-1" id="dmx-nano-usb-v10-1"></a>

# DMX Nano USB V1.0.0

Die V1.0.0 ist die erste Fassung des [DMX Nano USB](../README.md#deutsch). Datum der Fassung: 16.12.2026. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine ist die kleinste der Familie.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center">V1.0.0</td><td align="center">16.12.2026</td><td align="center"><img src="../../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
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

<img src="../../images/DMX-Nano-USB_V1.0.0_3d.png" alt="3D-Ansicht des DMX Nano USB V1.0.0" width="640">

<table>
<tr>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_3d_top.png" width="100%" alt="Oberseite des DMX Nano USB V1.0.0, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_3d_bottom.png" width="100%" alt="Unterseite des DMX Nano USB V1.0.0, von unten gesehen, 3D-Ansicht"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_top.png" width="100%" alt="Oberseite der unbestückten Platine DMX Nano USB V1.0.0, erzeugt aus den Gerber-Dateien"></td>
<td width="25%"><img src="../../images/DMX-Nano-USB_V1.0.0_bottom.png" width="100%" alt="Unterseite der unbestückten Platine DMX Nano USB V1.0.0, von unten gesehen, erzeugt aus den Gerber-Dateien"></td>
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

Die V1.0.0 ist die erste Fassung des [DMX Nano USB](../README.md#deutsch). Datum der Fassung: 16.12.2026. Die Platine verbindet einen galvanisch getrennten DMX512-Anschluss mit einer XLR3-Buchse mit einem WLAN. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-C3. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine ist die kleinste der Familie. Zusätzlich zur Grundschaltung hat sie 10 Testpunkte, eine zweite LED für den DMX-Kanal (GPIO5) und ein drittes Befestigungsloch.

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

## Technische Daten

| Merkmal | Wert |
|---|---|
| ESP-Modul | ESP32-C3-MINI-1-N4 (4 MB Flash), aufgelötet; die Antenne liegt am rechten Rand der Platine, die Fläche darum ist auf allen Lagen frei von Kupfer |
| Leiterplatte | 50,0 × 50,0 mm, Ecken mit 2 mm Radius, 4 Kupferlagen (Außenlagen 1 oz; Innenlagen mit dem Standard 0,5 oz und dem JLC-Lagenaufbau JLC04161H-7628 reichen), alle Bauteile auf der Oberseite, 3 Befestigungslöcher M3 |
| Anzahl der Bauteile | 61 Bauteile und 10 Testpunkte (71 Positionen). 58 oberflächenmontierte Bauteile sind für die maschinelle Bestückung vorgesehen, darunter die USB-C-Buchse J1. 3 bedrahtete Bauteile werden von Hand gelötet: J2, JP1 und U12. |
| Stromversorgung | 5 V über USB-C (J1) |
| USB | USB-C J1 an der Vorderkante, Datenleitungen am nativen USB des ESP32-C3 (GPIO18, GPIO19), ESD-Schutzbaustein SRV05-4 |
| DMX512 | ein Anschluss mit dem Baustein ISO3088, getrenntem DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 (5,0 V) für die getrennte Seite, Reihenwiderständen von 10 Ohm und Schutzdiode PSM712 |
| Buchse für DMX | XLR3 NC3FAH1 (J2), weiblich, an der Vorderkante |
| Abschluss | 120 Ohm (zwei Widerstände von 240 Ohm), zugeschaltet mit der Steckbrücke JP1 |
| 3,3-V-Versorgung | Abwärtswandler SY8089 |

## Anschlüsse und Bedienelemente

| Bezeichner | Art | Funktion |
|---|---|---|
| J1 | USB-C | Stromversorgung 5 V und USB-Daten des ESP32-C3 (Firmware, Protokoll) |
| J2 | XLR3, weiblich | DMX (Stift 1 GND, Stift 2 B bzw. Data −, Stift 3 A bzw. Data +) |
| JP1 | Stiftleiste, 2 Pin | Abschluss 120 Ohm (Steckbrücke gesetzt = Abschluss ein) |
| SW1 | Taster | BOOT (GPIO9) |
| LED1 | LED | Status-LED STAT |
| LED2 | LED | DMX-LED CH1 |
| TP1, TP2, TP4, TP5, TP6, TP8 bis TP12 | Testpunkte | Messpunkte für Versorgungen und Signale: 3V3, EN des ESP32-C3, TXD0, GND, 5 V, RXD0, DMX A, DMX B, getrenntes GND, getrennte 5 V. Die Nummern TP3 und TP7 sind nicht belegt; die übrigen Nummern sind dieselben wie beim DMX Mini LAN und beim DMX Mini USB. |

Auf der Platine sind nur die Bezeichner der Anschlüsse, Steckbrücken, Taster, integrierten Schaltungen und LEDs gedruckt. Die Bezeichner der Widerstände, Kondensatoren, Dioden, Spulen und der Testpunkte fehlen auf der Platine. Bestückungsplan mit allen Bezeichnern: (folgt).

## Einzelheiten

<a name="stromversorgung" id="stromversorgung"></a>

<details>
<summary><b>Stromversorgung</b></summary>

- Die Platine wird über USB-C mit 5 V versorgt. An den CC-Leitungen liegen Widerstände von 5,1 kOhm; die Platine nimmt 5 V ohne Aushandlung. Der USB-C-Eingang ist nur für 5 V vorgesehen; USB Power Delivery wird nicht unterstützt. Die Schutzdiode SMAJ15CA ist für den Betrieb mit 5 V ausgelegt.
- Der Eingang hat eine Schutzdiode SMAJ15CA, an den Datenleitungen einen ESD-Schutzbaustein SRV05-4 und eine elektronische Sicherung TPS259470A. Die Sicherung schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Sie begrenzt den Strom auf etwa 1 A (Widerstand R6 mit 3,3 kOhm).
- Ein Abwärtswandler SY8089 erzeugt die 3,3 V der Platine.
- Strom aus USB-C, gerechnet mit den Höchstwerten der Datenblätter: bis 0,48 A dauernd (WLAN sendet ununterbrochen, DMX sendet in eine abgeschlossene Leitung), kurze Spitzen bis 0,72 A im ungünstigsten Fall (Kurzschluss auf der DMX-Leitung). Ein USB-2.0-Anschluss ist für 500 mA ausgelegt; die Platine fordert nur den Standardstrom an (5,1 kOhm an den CC-Leitungen).

</details>

<a name="dmx-1" id="dmx-1"></a>

<details>
<summary><b>DMX</b></summary>

- Baustein U11 (ISO3088). Treiberfreigabe und Empfängerfreigabe sind verbunden und werden von GPIO0 gesteuert. Ein Pull-down-Widerstand von 10 kOhm hält den Treiber aus, bis die Firmware läuft; der Anschluss empfängt also nach jedem Start.
- Die getrennte Versorgung kommt aus dem DC/DC-Wandler U12 (B0505S-1WR3) über den Linearregler U13 (TLV76750). Drei Widerstände von 750 Ohm sind die Mindestlast des Wandlers.
- Die Busleitungen A und B führen über Widerstände von 10 Ohm zur Buchse J2, die eine Schutzdiode PSM712 hat.
- Die Trennstrecke zwischen der Logikseite und der DMX-Seite ist ein freies Band in den Kupferlagen. Der DC/DC-Wandler und der ISO3088 überbrücken es.
- Alle drei Befestigungslöcher sind mit GND der Logikseite verbunden; keines liegt auf der DMX-Seite.
- **Bekannte Grenze des Entwurfs:** Bei einem Dauerkurzschluss zwischen A und B während des Sendens begrenzt der ISO3088 den Strom und schaltet thermisch ab. Im ungünstigsten Fall werden die Längswiderstände von 10 Ohm (0,33 W) über ihrer Nennleistung belastet. Dies ist am ersten Muster zu messen.
- Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

</details>

<a name="pin-belegung-esp32-c3" id="pin-belegung-esp32-c3"></a>

<details>
<summary><b>Pin-Belegung (ESP32-C3)</b></summary>

| GPIO | Funktion | Hinweis |
|---|---|---|
| 0 | DMX-Richtung (DE und /RE des ISO3088) | Pull-down 10 kOhm; Low = Empfangen, High = Senden |
| 1 | DMX RX (ISO3088 Pin R) | Pull-up 10 kOhm |
| 2 | DMX TX (ISO3088 Pin D) | Strapping-Pin, Pull-up 10 kOhm |
| 3 | Status-LED STAT | |
| 5 | DMX-LED CH1 | |
| 8 | nicht verwendet | Strapping-Pin, Pull-up 10 kOhm |
| 9 | Taster BOOT SW1 | Strapping-Pin, Pull-up 10 kOhm |
| 18, 19 | USB D−, D+ | USB-C J1 |
| 20, 21 | UART0 RXD0, TXD0 | Testpunkte, von der Firmware nicht verwendet |

Alle anderen GPIOs (4, 6, 7, 10) sind nicht angeschlossen. Die LED CH1 und die Testpunkte von UART0 haben eigene Pins.

</details>

<a name="hinweise-für-die-firmware" id="hinweise-für-die-firmware"></a>

<details>
<summary><b>Hinweise für die Firmware</b></summary>

- **Download-Modus über USB-C:** nur nötig, wenn der Computer keine Verbindung über USB herstellen kann. Der Taster BOOT (SW1) wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Dieser Ablauf ist aus der Schaltung abgeleitet.
- **Startmeldungen:** Bei jedem Start schreibt der ROM-Lader Meldungen auf den Testpunkt von GPIO21 (TXD0, 115200 Baud).
- **WLAN:** Die Platine hat kein LAN. Das fertige Firmware-Abbild öffnet den Einrichtungs-Zugangspunkt „DMX Nano USB Setup“ beim ersten Start und immer dann, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte. Die [README der Firmware](firmware/README.md#deutsch) beschreibt den Ablauf.
- **ESPHome:** Die Konfiguration liegt im Ordner `firmware`. Sie braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist. Die [README der Firmware](firmware/README.md#deutsch) beschreibt die Einzelheiten.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte (2)</b></summary>

- Gehäuse: [enclosure](enclosure/README.md#deutsch) (3D-Druck, Status Entwurf).
- Bestückungsplan: (folgt).

</details>

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, nach Funktion gegliedert, mit der Gesamtseite aller Bauteile als letzter Seite ([`DMX-Nano-USB_V1.0.0_schematic_sheets_A4.pdf`](schematic/DMX-Nano-USB_V1.0.0_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 mit allen Bauteilen, angeordnet wie auf der Platine ([`DMX-Nano-USB_V1.0.0_schematic_overview_A3.pdf`](schematic/DMX-Nano-USB_V1.0.0_schematic_overview_A3.pdf)). Die PDF sind in englischer Sprache. |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL für JLCPCB und für andere Hersteller, die von Hand zu lötenden Bauteile und die Optionen für die Bestellung, siehe die [README](manufacturing/README.md#deutsch). Bestückungsplan: (folgt) |
| [`firmware/`](firmware/README.md#deutsch) | ESPHome-Konfiguration, Konfiguration für die erste Einrichtung ohne Schlüssel und fertige Firmware-Abbilder (`factory` für die erste Installation über USB, `ota` für Updates), Lizenzdateien |

</details>
