<img src="../../images/banner/multi-controller-pro.jpg" width="100%" alt="Multi-Controller Pro">

# Multi-Controller Pro

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The Multi-Controller Pro controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. The ESP32-S3 module is soldered onto the board. The board has separate DMX ports for input and output and a network port with Power over Ethernet.

> [!WARNING]
> **Prototype, work in progress.** The Pro has not been tested in hardware. Revisions V3.0.0, V3.1.0, V3.1.1, V3.1.2, V3.1.3 and V3.1.4 have the status design. The ready-made firmware images are built but have not yet been tested on real hardware.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V3.1.4/README.md">V3.1.4</a></td><td align="center">2026‑12‑30</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V3.1.4/schematic/">Schematic</a> · <a href="V3.1.4/manufacturing/README.md">Manufacturing data</a> · <a href="V3.1.4/firmware/README.md">Firmware</a> · <a href="V3.1.4/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/Multi-Controller-Pro_V3.1.4_3d.png" alt="3D view of the Multi-Controller Pro V3.1.4" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V3.1.4 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Features

| Feature | |
|---|:---:|
| ESP module | ESP32-S3, soldered |
| 3.3 V supply of the board | switching regulator |
| Wi-Fi (2.4 GHz) | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ |
| Radio 433 MHz <sub><sup>*2</sup></sub> | ✅ |
| Radio 868 MHz <sub><sup>*2</sup></sub> | ✅ |
| DMX512, galvanically isolated <sub><sup>*3</sup></sub> | ✅ |
| Infrared transmitter <sub><sup>*4</sup></sub> | ✅ |
| 3.5 mm socket for an external infrared transmitter <sub><sup>*5</sup></sub> | ✅ |
| Infrared receiver <sub><sup>*6</sup></sub> | ✅ |
| Relay output <sub><sup>*7</sup></sub> | ✅ |
| Push button | ✅ |
| Expansion header (3.3 V) <sub><sup>*8</sup></sub> | ✅ |
| Power supply via USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ |
| Firmware updates through USB <sub><sup>*10</sup></sub> | ✅ |
| Switch for DMX: loop-through (THRU) or termination (TERM) | ✅ |
| Short-circuit detection on DMX OUT <sub><sup>*11</sup></sub> | ✅ |
| LAN <sub><sup>*12</sup></sub> | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ✅ |

Not available: Measurement of the 5 V supply · Thread · Outputs for addressable LED strips · Current and power measurement · Temperature sensor · Fan connector · Microphone connector · Motion sensor connector · Power supply 12–24 V.

<details>
<summary><b>Notes *1 to *13</b></summary>

<sub>*1 Bluetooth of the ESP32 module; ESPHome can use it as a Bluetooth proxy for Home Assistant.</sub><br>
<sub>*2 One CC1101 radio module per frequency, each with its own antenna connector.</sub><br>
<sub>*3 XLR connectors, galvanically isolated from the rest of the board. Separate ports DMX IN and DMX OUT, each with its own transceiver. From V3.1.0: the isolated DMX supply has a filter (inductor before the DC/DC converter, capacitor across the isolation barrier).</sub><br>
<sub>*4 Four infrared LEDs on the board.</sub><br>
<sub>*5 The socket is protected against electrostatic discharge (ESD).</sub><br>
<sub>*6 For learning the codes of remote controls.</sub><br>
<sub>*7 Changeover contact (COM, NO, NC) on a 3-pin terminal, for low voltage only; printed on the board: max 30 V DC / 2 A.</sub><br>
<sub>*8 Pin header J4 for accessories with 3.3 V. 3.3 V through a resettable fuse (200 mA hold current), UART (TX, RX), ESD protection.</sub><br>
<sub>*9 Supply and USB data; electronic fuse that switches off at overvoltage and blocks reverse current into the source; protection diode against voltage spikes.</sub><br>
<sub>*10 Through the USB-C port of the board.</sub><br>
<sub>*11 The board measures the current of the isolated supply of DMX OUT. On a short circuit or a wiring fault the firmware switches the transmitter off and tries again after 30 seconds. Only from V3.1.1, not on V3.0.0 and V3.1.0; design values, not measured.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*13 IEEE 802.3af through the RJ45 socket; USB-C and PoE may be connected at the same time, PoE has priority.</sub>

</details>

Board size: 94 × 94 mm (all revisions).

The values are design values. Connectors, pin assignment and notes are on the page [V3.1.4](V3.1.4/README.md).

## Revisions

Up to V3.1.3 the board was called IR-RF-Controller Pro. The board files, images and pages of these revisions still carry the former name.

Revision V3.1.0 is named V3.1 on the board, in the schematics and in older links; the same applies to V3.0.0.

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V3.0.0](V3.0.0/README.md) | 2026‑12‑06 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware, enclosure, assembly drawing | variant with a soldered ESP32-S3, LAN and PoE; DMX part as in V2.6.0 and V2.7.0; see the page of the revision |
| [V3.1.0](V3.1.0/README.md) | 2026‑12‑17 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware, enclosure, assembly drawing | as V2.8.0 for the DMX filter; capacitors at the electronic fuses per data sheet; corrected fallback from PoE to USB-C; see the page of the revision |
| [V3.1.1](V3.1.1/README.md) | 2026‑12‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V2.8.1 for the current measurement and the DMX ports; dimmable LEDs of the LAN socket, capacitor at the overvoltage input of the USB fuse, larger clearances at the PoE input; see the page of the revision |
| [V3.1.2](V3.1.2/README.md) | 2026‑12‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V3.1.1; the capacitor C52 at the crystal of the Ethernet controller and the resistor R81 are properly connected; guide holes of the USB-C connector and slots of the switch SW3 corrected |
| [V3.1.3](V3.1.3/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | as V3.1.2; larger distance around the unused pins 7 and 8 of the RJ45 socket; push buttons specified up to 85 °C; infrared LEDs LED2 and LED3 changed; logo centred on the bottom side |
| [V3.1.4](V3.1.4/README.md) | 2026‑12‑30 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware, enclosure, schematic, assembly drawing | new name Multi-Controller Pro; circuit as V3.1.3; the XLR socket DMX OUT and the RJ45 socket are further out, so that the release button and the latch can be reached; enclosure without gaps around the connectors |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

The Pro is derived from V2.6.0 to V2.8.1 of the [IR-RF-Controller Dev](../../IR-RF-Controller/Dev/README.md#revisions) with a soldered ESP32-S3, LAN and PoE.

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The folder `manufacturing/` contains two subfolders with the same file names: `JLCPCB/` with the files for the upload at JLCPCB, and `Other/` with the same board data for other manufacturers. In addition, the folder contains an assembly drawing with all designators, because not every designator is printed on the board. The README in the folder `manufacturing/` explains the differences.
- The manufacturing data of the revisions with the status design are exports of the design. They have not been verified by a production run. Each of these folders states this in a README.
- Each revision has its own folder `enclosure/` with the print files and source files for the 3D-printed enclosure of this revision. The overview of all enclosures of the Pro is in the folder [`Multi-Controller/enclosure/`](../enclosure/README.md).
- The folder `firmware/` of each revision contains the ESPHome configuration and a ready-made firmware image for the first installation, with an OTA update file. Revisions with the same pin assignment use the same configuration: V3.0.0 and V3.1.0; the file names carry the first revision of the group. V3.1.1, V3.1.2, V3.1.3 and V3.1.4 have their own configuration with the current measurement of DMX OUT. The firmware is built but has not yet been tested on real hardware. Soldering and commissioning guide: (coming soon)
- The schematic PDFs are in English; the pages contain the German text in a collapsible block.

</details>

## Known Issues

<a name="ir-fault-v3" id="ir-fault-v3"></a>

**Infrared transmitter: continuous current after a fault (V3.0.0 to V3.1.4)**

All values in this section are calculated, not measured.

- **What happens:** all infrared LEDs are switched by the transistor Q1. If Q1 fails with a short circuit between drain and source, the LEDs carry current continuously, about 0.6 A in total and about 3 W. The same happens when a switched contact of the 3.5 mm socket J7 is connected to ground. The time limit of the firmware has no effect in this case, and the electronic fuse at the USB-C input does not react, because the current is below its limit. A control signal that stays on does not cause this fault: the capacitor C19 separates it from the gate.
- **Effect:** the resistors R6, R19 and R21 to R23 carry up to about 1.4 to 2.8 times their rated load and reach about 115 °C, up to about 160 °C in the unfavourable case (5.25 V, room temperature 35 °C). The infrared LEDs carry about 0.2 A continuously, twice their rated current, and reach about 115 °C to 135 °C, up to about 160 °C; their limit is 100 °C. The enclosure reaches about 85 °C at the screws next to the LEDs and at the LED openings, up to about 110 °C in the unfavourable case. This is above the softening temperature of ASA and ABS (about 100 °C, data sheet values). PETG (about 78 °C) and PLA soften earlier and are not suitable.
- **How to recognise it:** the infrared LEDs light continuously. The camera of many phones shows this as a weak light. The board has to be disconnected from the supply in this case.

What can be done on a board of these revisions:

- **Without the infrared transmitter:** R6, R19, R22 and R7 are not fitted, or are removed. Then no current can flow through the infrared LEDs and the socket J7. The infrared receiver and all other functions are not affected.
- **With a reduced range:** R6 is fitted with 39 Ω and R19, R21, R22 and R23 with 27 Ω (size 1206, 0.5 W), and R7 with 150 Ω (size 0603, 0.25 W). In case of the fault the current is then about 0.2 A, the LEDs carry less than 80 mA, and the resistors stay at or below about 105 °C. The range of the infrared transmitter falls to about 60 %.
- **A fuse cannot be added afterwards** without cutting tracks: the resistors are connected to the 5 V track at separate points.

Corrected in the next revision with a resettable fuse in front of the infrared LEDs.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folders contain ESPHome configurations and my own ESPHome components; for these files the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Multi-Controller Pro

Der Multi-Controller Pro steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Platine hat getrennte DMX-Anschlüsse für Eingang und Ausgang und einen Netzwerkanschluss mit Power over Ethernet.

> **⚠️ Warnung**
>
> **Prototyp, Work in Progress.** Die Pro ist nicht in Hardware getestet. Die Fassungen V3.0.0, V3.1.0, V3.1.1, V3.1.2, V3.1.3 und V3.1.4 haben den Status Entwurf. Die fertigen Firmware-Images sind gebaut, aber noch nicht auf echter Hardware getestet.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V3.1.4/README.md#deutsch">V3.1.4</a></td><td align="center">30.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V3.1.4/schematic/">Schaltplan</a> · <a href="V3.1.4/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V3.1.4/firmware/README.md#deutsch">Firmware</a> · <a href="V3.1.4/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/Multi-Controller-Pro_V3.1.4_3d.png" alt="3D-Ansicht des Multi-Controllers Pro V3.1.4" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V3.1.4 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| ESP-Modul | ESP32-S3, aufgelötet |
| 3,3-V-Versorgung der Platine | Schaltregler |
| WLAN (2,4 GHz) | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ |
| Funk 433 MHz <sub><sup>*2</sup></sub> | ✅ |
| Funk 868 MHz <sub><sup>*2</sup></sub> | ✅ |
| DMX512, galvanisch getrennt <sub><sup>*3</sup></sub> | ✅ |
| Infrarot-Sender <sub><sup>*4</sup></sub> | ✅ |
| 3,5-mm-Buchse für einen externen Infrarot-Sender <sub><sup>*5</sup></sub> | ✅ |
| Infrarot-Empfänger <sub><sup>*6</sup></sub> | ✅ |
| Relaisausgang <sub><sup>*7</sup></sub> | ✅ |
| Taster | ✅ |
| Erweiterungsanschluss (3,3 V) <sub><sup>*8</sup></sub> | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ |
| Firmware-Updates über USB <sub><sup>*10</sup></sub> | ✅ |
| Schalter für DMX: Durchschleifen (THRU) oder Abschluss (TERM) | ✅ |
| Kurzschluss-Erkennung an DMX OUT <sub><sup>*11</sup></sub> | ✅ |
| LAN <sub><sup>*12</sup></sub> | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ✅ |

Nicht vorhanden: Messung der 5-V-Versorgung · Thread · Ausgänge für adressierbare LED-Streifen · Messung von Strom und Leistung · Temperatursensor · Lüfteranschluss · Mikrofonanschluss · Anschluss für Bewegungsmelder · Stromversorgung 12–24 V.

<details>
<summary><b>Anmerkungen *1 bis *13</b></summary>

<sub>*1 Bluetooth des ESP32-Moduls; ESPHome kann es als Bluetooth-Proxy für Home Assistant nutzen.</sub><br>
<sub>*2 Ein Funkmodul CC1101 je Frequenz, jedes mit eigenem Antennenanschluss.</sub><br>
<sub>*3 XLR-Anschlüsse, galvanisch vom Rest der Platine getrennt. Getrennte Anschlüsse DMX IN und DMX OUT mit je einem eigenen Baustein. Ab V3.1.0: Die getrennte DMX-Versorgung hat ein Filter (Spule vor dem Gleichspannungswandler, Kondensator über die Trennstelle).</sub><br>
<sub>*4 Vier Infrarot-LEDs auf der Platine.</sub><br>
<sub>*5 Die Buchse ist gegen elektrostatische Entladung (ESD) geschützt.</sub><br>
<sub>*6 Zum Anlernen der Codes von Fernbedienungen.</sub><br>
<sub>*7 Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme, nur für Kleinspannung; Aufdruck auf der Platine: max. 30 V DC / 2 A.</sub><br>
<sub>*8 Stiftleiste J4 für Zubehör mit 3,3 V. 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), UART (TX, RX), ESD-Schutz.</sub><br>
<sub>*9 Versorgung und USB-Daten; elektronische Sicherung, die bei Überspannung abschaltet und Rückstrom in die Quelle sperrt; Schutzdiode gegen Spannungsspitzen.</sub><br>
<sub>*10 Über den USB-C-Anschluss der Platine.</sub><br>
<sub>*11 Die Platine misst den Strom der getrennten Versorgung von DMX OUT. Bei einem Kurzschluss oder Verdrahtungsfehler schaltet die Firmware den Sender ab und versucht es nach 30 Sekunden erneut. Erst ab der V3.1.1, nicht bei der V3.0.0 und der V3.1.0; Auslegungswerte, nicht gemessen.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*13 IEEE 802.3af über die RJ45-Buchse; USB-C und PoE dürfen gleichzeitig angeschlossen sein, PoE hat Vorrang.</sub>

</details>

Größe der Platine: 94 × 94 mm (alle Fassungen).

Die Werte sind Entwurfswerte. Anschlüsse, Pin-Belegung und Hinweise stehen auf der Seite [V3.1.4](V3.1.4/README.md#deutsch).

## Fassungen

Bis zur V3.1.3 hieß die Platine IR-RF-Controller Pro. Platinendateien, Images und Seiten dieser Fassungen tragen noch den früheren Namen.

Die Fassung V3.1.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V3.1 bezeichnet; das gilt entsprechend für die Fassung V3.0.0.

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V3.0.0](V3.0.0/README.md#deutsch) | 06.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | Variante mit aufgelötetem ESP32-S3, LAN und PoE; DMX-Teil wie V2.6.0 und V2.7.0; siehe Seite der Fassung |
| [V3.1.0](V3.1.0/README.md#deutsch) | 17.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware, Gehäuse, Bestückungsplan | wie V2.8.0 beim DMX-Filter; Kondensatoren an den elektronischen Sicherungen nach Datenblatt; korrigierter Rückfall von PoE auf USB-C; siehe Seite der Fassung |
| [V3.1.1](V3.1.1/README.md#deutsch) | 22.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V2.8.1 bei Strommessung und DMX-Anschlüssen; LEDs der LAN-Buchse dimmbar, Kondensator am Überspannungseingang der USB-Sicherung, größere Abstände am PoE-Eingang; siehe Seite der Fassung |
| [V3.1.2](V3.1.2/README.md#deutsch) | 26.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V3.1.1; der Kondensator C52 am Quarz des Ethernet-Bausteins und der Widerstand R81 sind richtig angeschlossen; Führungslöcher der USB-C-Buchse und Schlitze des Schalters SW3 berichtigt |
| [V3.1.3](V3.1.3/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | wie V3.1.2; größerer Abstand um die unbenutzten Stifte 7 und 8 der RJ45-Buchse; Taster für bis zu 85 °C; Infrarot-LEDs LED2 und LED3 geändert; Logo auf der Unterseite mittig |
| [V3.1.4](V3.1.4/README.md#deutsch) | 30.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware, Gehäuse, Schaltplan, Bestückungsplan | neuer Name Multi-Controller Pro; Schaltung wie V3.1.3; die XLR-Buchse DMX OUT und die RJ45-Buchse sitzen weiter außen, damit Entriegelungstaste und Rastnase erreichbar sind; Gehäuse ohne Spalte um die Anschlüsse |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Pro ist abgeleitet von der V2.6.0 bis V2.8.1 der [IR-RF-Controller Dev](../../IR-RF-Controller/Dev/README.md#deutsch), mit aufgelötetem ESP32-S3, LAN und PoE.

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Der Ordner `manufacturing/` enthält zwei Unterordner mit gleichen Dateinamen: `JLCPCB/` mit den Dateien für das Hochladen bei JLCPCB und `Other/` mit denselben Platinendaten für andere Hersteller. Dazu enthält der Ordner einen Bestückungsplan mit allen Bezeichnern, weil nicht alle Bezeichner auf der Platine gedruckt sind. Die README im Ordner `manufacturing/` erklärt die Unterschiede.
- Die Fertigungsdaten der Fassungen mit dem Status Entwurf sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Jede Fassung hat einen eigenen Ordner `enclosure/` mit den Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung. Die Übersicht über alle Gehäuse der Pro steht im Ordner [`Multi-Controller/enclosure/`](../enclosure/README.md#deutsch).
- Der Ordner `firmware/` jeder Fassung enthält die ESPHome-Konfiguration und ein fertiges Firmware-Image für die erste Installation, dazu eine Datei für OTA-Updates. Fassungen mit gleicher Pin-Belegung verwenden dieselbe Konfiguration: V3.0.0 und V3.1.0; die Dateinamen tragen die erste Fassung der Gruppe. Die V3.1.1, die V3.1.2, die V3.1.3 und die V3.1.4 haben eine eigene Konfiguration mit der Strommessung an DMX OUT. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. Löt- und Inbetriebnahme-Anleitung: (folgt)
- Die Schaltplan-PDF sind englisch; die Seiten enthalten den deutschen Text in einem Block zum Aufklappen.

</details>

## Bekannte Fehler

<a name="ir-fault-v3-de" id="ir-fault-v3-de"></a>

**Infrarot-Sender: Dauerstrom nach einem Fehler (V3.0.0 bis V3.1.4)**

Alle Werte in diesem Abschnitt sind gerechnet, nicht gemessen.

- **Was geschieht:** Alle Infrarot-LEDs werden vom Transistor Q1 geschaltet. Fällt Q1 mit einem Kurzschluss zwischen Drain und Source aus, führen die LEDs dauernd Strom, zusammen etwa 0,6 A bei etwa 3 W. Dasselbe geschieht, wenn ein geschalteter Kontakt der 3,5-mm-Buchse J7 mit Masse verbunden wird. Die Zeitbegrenzung der Firmware wirkt dann nicht, und die elektronische Sicherung am USB-C-Eingang reagiert nicht, weil der Strom unter ihrem Grenzwert liegt. Ein dauernd eingeschaltetes Steuersignal löst diesen Fehler nicht aus: Der Kondensator C19 trennt es vom Gate.
- **Auswirkung:** Die Widerstände R6, R19 und R21 bis R23 werden mit etwa dem 1,4- bis 2,8-Fachen ihrer Nennlast belastet und erreichen etwa 115 °C, im ungünstigen Fall (5,25 V, Raumtemperatur 35 °C) bis etwa 160 °C. Die Infrarot-LEDs führen dauernd etwa 0,2 A, das Doppelte ihres Nennstroms, und erreichen etwa 115 °C bis 135 °C, im ungünstigen Fall etwa 160 °C; ihr Grenzwert ist 100 °C. Das Gehäuse erreicht an den Schrauben neben den LEDs und an den LED-Öffnungen etwa 85 °C, im ungünstigen Fall etwa 110 °C. Das liegt über der Erweichungstemperatur von ASA und ABS (etwa 100 °C, Datenblattwerte). PETG (etwa 78 °C) und PLA erweichen früher und sind nicht geeignet.
- **Erkennen:** Die Infrarot-LEDs leuchten dauernd. Die Kamera vieler Telefone zeigt das als schwaches Licht. Die Platine ist dann von der Versorgung zu trennen.

Was an einer Platine dieser Fassungen getan werden kann:

- **Ohne Infrarot-Sender:** R6, R19, R22 und R7 werden nicht bestückt oder wieder entfernt. Dann kann durch die Infrarot-LEDs und die Buchse J7 kein Strom fließen. Der Infrarot-Empfänger und alle anderen Funktionen sind nicht betroffen.
- **Mit kleinerer Reichweite:** R6 wird mit 39 Ω bestückt, R19, R21, R22 und R23 mit 27 Ω (Größe 1206, 0,5 W) und R7 mit 150 Ω (Größe 0603, 0,25 W). Im Fehlerfall fließen dann etwa 0,2 A, die LEDs führen weniger als 80 mA, und die Widerstände bleiben bei höchstens etwa 105 °C. Die Reichweite des Infrarot-Senders sinkt auf etwa 60 %.
- **Eine Sicherung lässt sich nicht nachrüsten**, ohne Leiterbahnen zu trennen: Die Widerstände sind an getrennten Stellen mit der 5-V-Leitung verbunden.

In der nächsten Fassung behoben durch eine rückstellende Sicherung vor den Infrarot-LEDs.

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../../README.md#deutsch)). Die Ordner `firmware` enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten; für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).

</details>
