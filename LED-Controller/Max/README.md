<img src="../../images/banner/led-controller-max.jpg" width="100%" alt="LED-Controller Max">

# LED-Controller Max

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Max controls up to eight addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32-S3 module is soldered onto the board; the firmware is installed through the onboard USB-C port. The board has an Ethernet port (W5500), two current measurements (one for each group of four outputs), a temperature sensor, a 12 V fan supply, connectors for a microphone and a motion sensor and an infrared receiver.

> [!WARNING]
> **Prototype, work in progress.** The Max has not been tested in hardware. Revisions V2.7.0, V2.7.1, V2.7.2, V2.7.3, V2.7.4, V2.7.5, V2.7.6, V2.7.7, V2.7.8 and V2.7.9 have the status design.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.7.9/README.md">V2.7.9</a></td><td align="center">2027‑01‑01</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.7.9/schematic/">Schematic</a> · <a href="V2.7.9/manufacturing/README.md">Manufacturing data</a> · <a href="V2.7.9/firmware/README.md">Firmware</a> · <a href="V2.7.9/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/LED-Controller-Max_V2.7.9_3d.png" alt="3D view of the LED-Controller Max V2.7.9" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

The LED-Controller Max controls up to eight addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32-S3 module is soldered onto the board; the firmware is installed through the onboard USB-C port. The board has an Ethernet port (W5500), two current measurements (one for each group of four outputs), a temperature sensor, a 12 V fan supply, connectors for a microphone and a motion sensor and an infrared receiver. The board size is 100 × 100 mm.

The Max replaces the [Max Dev](../Max-Dev/README.md) and the [Max Eco Dev](../Max-Eco-Dev/README.md) with their plug-in ESP32 DevKit and the [Max Eco](../Max-Eco/README.md). Unlike these, the Max has no outputs with 5 V. LED strips with 5 V need an external 5 V power supply; the data line and GND come from the board.

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.7.9 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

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
| Push buttons <sub><sup>*7</sup></sub> | ✅ |
| Expansion header <sub><sup>*8</sup></sub> | ✅ |
| Status LEDs that can be dimmed and switched off <sub><sup>*9</sup></sub> | ✅ |
| Data outputs protected against overvoltage <sub><sup>*10</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*11</sup></sub> | ✅ |
| Onboard USB-C port <sub><sup>*12</sup></sub> | ✅ |
| LAN <sub><sup>*13</sup></sub> | ✅ |

Not available: Bluetooth (\*14) · Power over Ethernet · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *14</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the soldered ESP32-S3 module.</sub><br>
<sub>*2 Eight outputs in two groups of four, all with the supply voltage; each output has its own blade fuse (type Mini, 7.5 A), each group has its own fuse (5 A); the data lines are driven by a level shifter.</sub><br>
<sub>*3 Two measuring circuits for current, voltage and power, one for each group of four outputs, each with a 1 mΩ measuring resistor; the ESP32-S3 also measures the input voltage.</sub><br>
<sub>*4 4-pin fan connector with its own 12 V supply, PWM speed control and speed signal; the firmware can switch the 12 V supply off; the jumper JP3 selects a 4-pin or a 3-pin fan.</sub><br>
<sub>*5 Two socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11.</sub><br>
<sub>*7 BOOT button, also used as the button for WLED, and RESET button.</sub><br>
<sub>*8 Pin header J11 with I2C and one GPIO (IO15).</sub><br>
<sub>*9 The firmware sets the brightness of the status LEDs and of the LEDs of the RJ45 socket; the slide switch SW1 switches the status LEDs off.</sub><br>
<sub>*10 Protection stage in each data output; according to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips. This has not been tested.</sub><br>
<sub>*11 XT60 connector, screw terminal and DC socket, with reverse polarity protection; the DC socket has its own fuse (5 A) and carries at most 4 A continuous. The nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the main fuses of the board, so a power supply with overcurrent protection is to be used.</sub><br>
<sub>*12 USB-C port for installing the firmware; it does not supply the LED strips.</sub><br>
<sub>*13 Ethernet port (W5500) with an RJ45 socket on the board, in addition to Wi-Fi.</sub><br>
<sub>*14 The ESP32-S3 module has Bluetooth; WLED does not use it.</sub>

</details>

Board size: 100 × 100 mm.

A comparison with the other LED controllers (Nano, Mini, Lite, Lite Dev, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

Revision V2.7.0 is named V2.7 on the board, in the schematics and in older links.

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V2.7.0](V2.7.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure, schematic; assembly drawing (coming soon) |
| [V2.7.1](V2.7.1/README.md) | 2026‑12‑20 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure, schematic |
| [V2.7.2](V2.7.2/README.md) | 2026‑12‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.1), enclosure, schematic |
| [V2.7.3](V2.7.3/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (as in V2.7.2), schematic |
| [V2.7.4](V2.7.4/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (as in V2.7.2), schematic |
| [V2.7.5](V2.7.5/README.md) | 2026‑12‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (as in V2.7.2), schematic |
| [V2.7.6](V2.7.6/README.md) | 2026‑12‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (as in V2.7.2), schematic |
| [V2.7.7](V2.7.7/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (as in V2.7.2), schematic |
| [V2.7.8](V2.7.8/README.md) | 2026‑12‑30 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (fits this revision only; LAN socket flush with the wall), schematic |
| [V2.7.9](V2.7.9/README.md) | 2027‑01‑01 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.7.3), enclosure (as in V2.7.8), schematic |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

**Electronic fuse in the 5 V supply (from V2.7.4):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed.

**V2.7.8:** the LAN socket J22 is 2.80 mm further out than on the older revisions. The enclosures of V2.7.0 to V2.7.7 do not fit V2.7.8 and V2.7.9, and the enclosure of V2.7.8 and V2.7.9 does not fit the older revisions.

**V2.7.6:** use of V2.7.7 or a later revision is recommended for a new order: the copper rings of 45 vias are wider, and no print lies on the pads.

**V2.7.0 to V2.7.5:** the pins 9 and 10 of the RJ45 socket J22, which are connected to the cable side inside the socket, are only about 0.64 mm away from other copper, on V2.7.0 about 0.53 mm from the shield. The isolation of 1500 V between network cable and board needs about 1.4 mm by calculation.

**V2.7.4:** the solder mask bridges at the electronic fuse are only 0.13 mm wide at the narrowest place. This is corrected from V2.7.5.

V2.7.0 is the first published revision. The number continues the numbering of the Max Dev.

<details>
<summary><b>Notes on the revisions</b></summary>

**Electronic fuse in the 5 V supply (from V2.7.4):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed. To switch it on again, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes (calculated, not measured). With supply over USB only, it is not in the current path. Details are on the [page of V2.7.4](V2.7.4/README.md).

**V2.7.0 to V2.7.5:** the pins 9 and 10 of the RJ45 socket J22, which are connected to the cable side inside the socket, are only about 0.64 mm away from other copper, on V2.7.0 about 0.53 mm from the shield. The isolation of 1500 V between network cable and board needs about 1.4 mm by calculation. Use of V2.7.6 or a later revision is recommended.

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folder is derived from WLED and is licensed under the EUPL 1.2; the ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folder).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max

Der LED-Controller Max steuert bis zu acht adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32-S3 ist auf die Platine gelötet; die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt.

> **⚠️ Warnung**
>
> **Prototyp, Work in Progress.** Die Max ist nicht in Hardware getestet. Die Fassungen V2.7.0, V2.7.1, V2.7.2, V2.7.3, V2.7.4, V2.7.5, V2.7.6, V2.7.7, V2.7.8 und V2.7.9 haben den Status Entwurf.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.7.9/README.md#deutsch">V2.7.9</a></td><td align="center">01.01.2027</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.7.9/schematic/">Schaltplan</a> · <a href="V2.7.9/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.7.9/firmware/README.md#deutsch">Firmware</a> · <a href="V2.7.9/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/LED-Controller-Max_V2.7.9_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7.9" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Der LED-Controller Max steuert bis zu acht adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32-S3 ist auf die Platine gelötet; die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt. Die Platine hat einen Ethernet-Anschluss (W5500), zwei Strommessungen (eine je Gruppe aus vier Ausgängen), einen Temperatursensor, eine 12-V-Lüfterversorgung, Anschlüsse für ein Mikrofon und einen Bewegungsmelder und einen Infrarot-Empfänger. Die Platine ist 100 × 100 mm groß.

Die Max ersetzt die [Max Dev](../Max-Dev/README.md#deutsch) und die [Max Eco Dev](../Max-Eco-Dev/README.md#deutsch) mit gestecktem ESP32 DevKit sowie die [Max Eco](../Max-Eco/README.md#deutsch). Anders als diese hat die Max keine Ausgänge mit 5 V. LED-Streifen mit 5 V brauchen ein externes 5-V-Netzteil; Datenleitung und GND kommen von der Platine.

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.7.9 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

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
| Taster <sub><sup>*7</sup></sub> | ✅ |
| Erweiterungsanschluss <sub><sup>*8</sup></sub> | ✅ |
| Status-LEDs dimmbar und abschaltbar <sub><sup>*9</sup></sub> | ✅ |
| Datenausgänge gegen Überspannung geschützt <sub><sup>*10</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*11</sup></sub> | ✅ |
| Onboard-USB-C-Anschluss <sub><sup>*12</sup></sub> | ✅ |
| LAN <sub><sup>*13</sup></sub> | ✅ |

Nicht vorhanden: Bluetooth (\*14) · Power over Ethernet · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *14</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das aufgelötete ESP32-S3-Modul.</sub><br>
<sub>*2 Acht Ausgänge in zwei Gruppen zu je vier, alle mit der Versorgungsspannung; jeder Ausgang hat eine eigene Flachsicherung (Typ Mini, 7,5 A), jede Gruppe eine eigene Sicherung (5 A); die Datenleitungen werden über einen Pegelwandler getrieben.</sub><br>
<sub>*3 Zwei Messschaltungen für Strom, Spannung und Leistung, eine je Gruppe aus vier Ausgängen, jede mit einem Messwiderstand von 1 mΩ; der ESP32-S3 misst zusätzlich die Eingangsspannung.</sub><br>
<sub>*4 4-poliger Lüfteranschluss mit eigener 12-V-Versorgung, PWM-Drehzahlregelung und Drehzahlsignal; die Firmware kann die 12-V-Versorgung abschalten; der Jumper JP3 wählt einen 4-poligen oder einen 3-poligen Lüfter.</sub><br>
<sub>*5 Zwei Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*7 BOOT-Taster, zugleich Taster für WLED, und RESET-Taster.</sub><br>
<sub>*8 Stiftleiste J11 mit I2C und einem GPIO (IO15).</sub><br>
<sub>*9 Die Firmware stellt die Helligkeit der Status-LEDs und der LEDs der RJ45-Buchse ein; der Schiebeschalter SW1 schaltet die Status-LEDs ab.</sub><br>
<sub>*10 Schutzstufe in jedem Datenausgang; nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus. Das ist nicht getestet.</sub><br>
<sub>*11 XT60-Anschluss, Schraubklemme und DC-Buchse, mit Verpolungsschutz; die DC-Buchse hat eine eigene Sicherung (5 A) und führt höchstens 4 A dauerhaft. Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor den Hauptsicherungen der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.</sub><br>
<sub>*12 USB-C-Anschluss zur Installation der Firmware; er versorgt die LED-Streifen nicht.</sub><br>
<sub>*13 Ethernet-Anschluss (W5500) mit RJ45-Buchse auf der Platine, zusätzlich zum WLAN.</sub><br>
<sub>*14 Das ESP32-S3-Modul hat Bluetooth; WLED nutzt es nicht.</sub>

</details>

Größe der Platine: 100 × 100 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Lite, Lite Dev, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

Die Fassung V2.7.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.7 bezeichnet.

| Fassung | Datum | Status | Hier vorhanden |
|---|---|---|---|
| [V2.7.0](V2.7.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan; Bestückungsplan (folgt) |
| [V2.7.1](V2.7.1/README.md#deutsch) | 20.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan |
| [V2.7.2](V2.7.2/README.md#deutsch) | 21.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.1), Gehäuse, Schaltplan |
| [V2.7.3](V2.7.3/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (wie V2.7.2), Schaltplan |
| [V2.7.4](V2.7.4/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (wie V2.7.2), Schaltplan |
| [V2.7.5](V2.7.5/README.md#deutsch) | 26.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (wie V2.7.2), Schaltplan |
| [V2.7.6](V2.7.6/README.md#deutsch) | 26.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (wie V2.7.2), Schaltplan |
| [V2.7.7](V2.7.7/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (wie V2.7.2), Schaltplan |
| [V2.7.8](V2.7.8/README.md#deutsch) | 30.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (passt nur auf diese Fassung; LAN-Buchse bündig mit der Wand), Schaltplan |
| [V2.7.9](V2.7.9/README.md#deutsch) | 01.01.2027 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.7.3), Gehäuse (wie V2.7.8), Schaltplan |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.7.4):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist.

**V2.7.8:** Die LAN-Buchse J22 sitzt 2,80 mm weiter außen als bei den älteren Fassungen. Die Gehäuse der V2.7.0 bis V2.7.7 passen nicht auf die V2.7.8 und die V2.7.9, und das Gehäuse der V2.7.8 und der V2.7.9 passt nicht auf die älteren Fassungen.

**V2.7.6:** Für eine neue Bestellung wird die V2.7.7 oder eine neuere Fassung empfohlen: Die Kupferringe von 45 Vias sind breiter, und auf den Pads liegt kein Aufdruck.

**V2.7.0 bis V2.7.5:** Die Stifte 9 und 10 der RJ45-Buchse J22, die in der Buchse mit der Kabelseite verbunden sind, liegen nur etwa 0,64 mm neben anderem Kupfer, bei der V2.7.0 etwa 0,53 mm neben dem Schirm. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine sind rechnerisch etwa 1,4 mm nötig.

**V2.7.4:** Die Lötstopplack-Stege an der elektronischen Sicherung sind an der engsten Stelle nur 0,13 mm breit. Das ist ab der V2.7.5 behoben.

Die V2.7.0 ist die erste veröffentlichte Fassung. Die Nummer setzt die Zählung der Max Dev fort.

<details>
<summary><b>Hinweise zu den Fassungen</b></summary>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.7.4):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist. Zum Wiedereinschalten müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein (gerechnet, nicht gemessen). Bei Versorgung nur über USB liegt sie nicht im Stromweg. Einzelheiten stehen auf der [Seite der V2.7.4](V2.7.4/README.md#deutsch).

**V2.7.0 bis V2.7.5:** Die Stifte 9 und 10 der RJ45-Buchse J22, die in der Buchse mit der Kabelseite verbunden sind, liegen nur etwa 0,64 mm neben anderem Kupfer, bei der V2.7.0 etwa 0,53 mm neben dem Schirm. Für die Isolation von 1500 V zwischen Netzwerkkabel und Platine sind rechnerisch etwa 1,4 mm nötig. Empfohlen wird die V2.7.6 oder eine neuere Fassung.

</details>

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../../README.md#deutsch)). Der Ordner `firmware` ist von WLED abgeleitet und steht unter der EUPL 1.2; die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` im Ordner `firmware`).

</details>
