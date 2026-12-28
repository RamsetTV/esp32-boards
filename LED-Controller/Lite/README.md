<img src="../../images/banner/led-controller-lite.jpg" width="100%" alt="LED-Controller Lite">

# LED-Controller Lite

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Lite controls up to four addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32-S3 module (ESP32-S3-WROOM-1-N8R2) is soldered onto the board, and the firmware is installed through the onboard USB-C port. The board measures the supply voltage, the current and the temperature. It is the successor of the [LED-Controller Lite Dev](../Lite-Dev/README.md) with a plug-in ESP32 DevKit.

> [!WARNING]
> **Prototype, work in progress.** The Lite has not been tested in hardware. Revisions V2.7, V2.8, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 and V2.8.7 have the status design.
>
> **Manufacturing is not recommended for V2.8.2 to V2.8.4.** The reasons are on the pages of these revisions.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.7/README.md">V2.8.7</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.8.7/schematic/">Schematic</a> · <a href="V2.8.7/manufacturing/README.md">Manufacturing data</a> · <a href="V2.8.7/firmware/README.md">Firmware</a> · <a href="V2.8.7/enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../images/LED-Controller-Lite_V2.8.7_3d.png" alt="3D view of the LED-Controller Lite V2.8.7" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

The Lite was called "Lite S3" until 2026-12-10. The text printed on the board, the schematic PDFs and the manufacturing files of revision V2.7 still use this name. The variant with a plug-in ESP32 DevKit is the [Lite Dev](../Lite-Dev/README.md) (revisions V2.0 to V2.6; V2.0 to V2.5 were formerly called "Lite"). Older links to `Lite/V2.0` to `Lite/V2.5` no longer work; these revisions are now in the folder [Lite-Dev](../Lite-Dev/README.md).

</details>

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

Not available: Bluetooth (\*13) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *13</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the soldered ESP32-S3 module.</sub><br>
<sub>*2 Four outputs, each with its own blade fuse (type Mini, 7.5 A); calculated continuous rating: at most 5 A per output and 8 A in total (the printed value of 10 A, up to V2.8.1 of 12 A, no longer applies); the data lines are driven by a level shifter.</sub><br>
<sub>*3 Supply voltage and total current at the input, measured with a 1 mΩ measuring resistor and a measuring circuit that also reports the power; the ESP32-S3 also measures the input voltage.</sub><br>
<sub>*4 4-pin fan connector with its own 12 V supply, PWM speed control and speed signal; the firmware can switch the 12 V supply off; the jumper JP3 selects a 4-pin or a 3-pin fan.</sub><br>
<sub>*5 Two socket strips for an I2S microphone module (INMP441), with a filter in its 3.3 V line, for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11 (printed: 5 V, IO15, GND).</sub><br>
<sub>*7 BOOT button, also used as the button for WLED, and RESET button.</sub><br>
<sub>*8 Pin header J11 with 3.3 V, GND, I2C (SDA, SCL), IO15 and 5 V.</sub><br>
<sub>*9 The firmware sets the brightness; the slide switch SW1 switches the status LEDs off; without firmware they are off.</sub><br>
<sub>*10 From V2.8: protection stage in each data output; according to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips, all data outputs at the same time only for a short time. This has not been tested. From V2.8.1: ESD protection diodes sit directly at the output terminals.</sub><br>
<sub>*11 XT60 connector and DC socket, both with reverse polarity protection and their own fuse (10 A for the XT60 connector, 5 A for the DC socket; the printed value of 15 A no longer applies).</sub><br>
<sub>*12 USB-C port for installing the firmware; it supplies only the control electronics and not the LED strips. The capacitance at the port (about 57 µF) is above the 10 µF of USB 2.0; a weak port can switch off briefly.</sub><br>
<sub>*13 The ESP32-S3 module has Bluetooth; WLED does not use it.</sub>

</details>

Board size: 94 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Max, Lite Dev, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.7](V2.7/README.md) | 2026‑12‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, assembly drawing, firmware settings and firmware image, enclosure | first published revision of the Lite |
| [V2.8](V2.8/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure, schematic; assembly drawing (coming soon) | protection stage in each data output with the inverting level shifter SN74AHCT540; transistor Q11 for 60 V; footprint of the push buttons SW2 and SW3 with the pins 3 and 4 at GND; larger pads at J1, J2, J3, J10 and JP3; copper weight 2 oz on all layers; name "Lite" printed on the board |
| [V2.8.1](V2.8.1/README.md) | 2026‑12‑19 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure, schematic | ESD protection diodes directly at the output terminals; damping resistors of 33 ohm in the data outputs; ferrite bead in the supply of the fan regulator; area in front of the antenna widened to 15 mm (one mounting hole moved); more ground vias; four-wire current measurement; thermal pad of the regulator per land pattern; new lettering |
| [V2.8.2](V2.8.2/README.md) | 2026‑12‑20 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.1), enclosure (as in V2.8.1), schematic | 5 V supply diodes with lower losses; X7R capacitors; proven fuse holder footprint; solder paste on the current-sense shunt; discharge resistor at the USB supply line; USB-C rear slots per datasheet; new current ratings (10 A in total, 11 A with the fan lid) |
| [V2.8.3](V2.8.3/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.1), enclosure (as in V2.8.1), schematic | corrected rotation of the input capacitors C8 and C9 in the placement file for JLCPCB; corrections of the printed text; circuit, parts and copper as in V2.8.2 |
| [V2.8.4](V2.8.4/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>manufacturing not recommended</b> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (as in V2.8.1), schematic | blocking diodes for the status LEDs of the outputs; firmware with fan monitoring and current limit; freely licensed font for all printed text |
| [V2.8.5](V2.8.5/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.4), enclosure (as in V2.8.1), schematic | measuring lines of the current measurement moved away from the supply copper; protection component of the USB port connected to 3.3 V; electronic fuse against overvoltage and overcurrent in the 5 V supply; basic ESD protection at the pin header J11 |
| [V2.8.6](V2.8.6/README.md) | 2026‑12‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.4), enclosure (as in V2.8.1), schematic | solder mask bridges of at least 0.20 mm (nominal); no printed lines on pads; overlapping copper areas; circuit and parts as in V2.8.5 |
| [V2.8.7](V2.8.7/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.8.4), enclosure (as in V2.8.1), schematic | wider copper rings of the vias; two larger copper distances; no print on pads; circuit and parts as in V2.8.6 |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

**Electronic fuse in the 5 V supply (from V2.8.5):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed.

<details>
<summary><b>Notes on the revisions</b></summary>

**Electronic fuse in the 5 V supply (from V2.8.5):** after a short circuit or an overload of the 5 V supply, for example at pin 6 of the pin header J11, the electronic fuse switches off, and it stays off after the cause has been removed. To switch it on again, the 12–24 V supply and the USB cable have to be disconnected for at least 5 minutes (calculated, not measured). With supply over USB only, it is not in the current path. Details are on the [page of V2.8.5](V2.8.5/README.md).

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- V2.8.1 and V2.8.2: placement files for JLCPCB downloaded before 2026-12-23 contain a wrong rotation of C8 and C9 and must not be used. The files in the folders are corrected.
- V2.8.2, V2.8.3 and V2.8.4: a measuring line of the current measurement runs too close to the supply copper, and the displayed current can be too high. Manufacturing these revisions is not recommended; the fault is corrected in V2.8.5.
- V2.8.5: the solder mask bridges at the electronic fuse are only 0.13 mm wide at the narrowest place. Use of V2.8.6 is recommended.
- V2.8.6: use of V2.8.7 is recommended for a new order: the copper rings of the vias are wider, and two copper distances meet the stricter value that JLCPCB names for 2 oz copper (0.16 mm).
- The manufacturing data are exports of the design. They have not been verified by a production run. The folder `manufacturing` of the revision states this in a README.
- The documents are in English. The collapsible German block at the end of each page contains the German text.

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folder is derived from WLED and is licensed under the EUPL 1.2. The ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folders).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite

Der LED-Controller Lite steuert bis zu vier adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das ESP32-S3-Modul (ESP32-S3-WROOM-1-N8R2) ist auf die Platine gelötet, und die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur. Sie ist der Nachfolger des [LED-Controllers Lite Dev](../Lite-Dev/README.md#deutsch) mit gestecktem ESP32 DevKit.

> **⚠️ Warnung**
>
> **Prototyp, Work in Progress.** Die Lite ist nicht in Hardware getestet. Die Fassungen V2.7, V2.8, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 und V2.8.7 haben den Status Entwurf.
>
> **Von der Fertigung wird abgeraten: V2.8.2 bis V2.8.4.** Die Gründe stehen auf den Seiten dieser Fassungen.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.8.7/README.md#deutsch">V2.8.7</a></td><td align="center">27.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.8.7/schematic/">Schaltplan</a> · <a href="V2.8.7/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.8.7/firmware/README.md#deutsch">Firmware</a> · <a href="V2.8.7/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../images/LED-Controller-Lite_V2.8.7_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8.7" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Die Lite hieß bis zum 10.12.2026 „Lite S3“. Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien der Fassung V2.7 tragen noch diesen Namen. Die Variante mit gestecktem ESP32 DevKit ist die [Lite Dev](../Lite-Dev/README.md#deutsch) (Fassungen V2.0 bis V2.6; V2.0 bis V2.5 hießen früher „Lite“). Ältere Links auf `Lite/V2.0` bis `Lite/V2.5` funktionieren nicht mehr; diese Fassungen liegen jetzt im Ordner [Lite-Dev](../Lite-Dev/README.md#deutsch).

</details>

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

Nicht vorhanden: Bluetooth (\*13) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *13</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das aufgelötete ESP32-S3-Modul.</sub><br>
<sub>*2 Vier Ausgänge, jeder mit eigener Flachsicherung (Typ Mini, 7,5 A); gerechneter Dauerwert: höchstens 5 A je Ausgang und 8 A insgesamt (der aufgedruckte Wert von 10 A, bis V2.8.1 von 12 A, gilt nicht mehr); die Datenleitungen werden über einen Pegelwandler getrieben.</sub><br>
<sub>*3 Versorgungsspannung und Gesamtstrom am Eingang, gemessen mit einem Messwiderstand von 1 mΩ und einer Messschaltung, die auch die Leistung meldet; der ESP32-S3 misst die Eingangsspannung zusätzlich.</sub><br>
<sub>*4 4-poliger Lüfteranschluss mit eigener 12-V-Versorgung, PWM-Drehzahlregelung und Drehzahlsignal; die Firmware kann die 12-V-Versorgung abschalten; der Jumper JP3 wählt einen 4-poligen oder einen 3-poligen Lüfter.</sub><br>
<sub>*5 Zwei Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), mit einem Filter in seiner 3,3-V-Leitung, für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11 (Aufdruck: 5 V, IO15, GND).</sub><br>
<sub>*7 BOOT-Taster, zugleich Taster für WLED, und RESET-Taster.</sub><br>
<sub>*8 Stiftleiste J11 mit 3,3 V, GND, I2C (SDA, SCL), IO15 und 5 V.</sub><br>
<sub>*9 Die Firmware stellt die Helligkeit ein; der Schiebeschalter SW1 schaltet die Status-LEDs ab; ohne Firmware sind sie aus.</sub><br>
<sub>*10 Ab V2.8: Schutzstufe in jedem Datenausgang; nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus, alle Datenausgänge gleichzeitig nur kurzzeitig. Das ist nicht getestet. Ab V2.8.1: ESD-Schutzdioden sitzen unmittelbar an den Ausgangsklemmen.</sub><br>
<sub>*11 XT60-Anschluss und DC-Buchse, beide mit Verpolungsschutz und eigener Sicherung (10 A für den XT60-Anschluss, 5 A für die DC-Buchse; der aufgedruckte Wert von 15 A gilt nicht mehr).</sub><br>
<sub>*12 USB-C-Anschluss zur Installation der Firmware; er versorgt nur die Steuerelektronik und nicht die LED-Streifen. Die Kapazität am Anschluss (rund 57 µF) liegt über den 10 µF von USB 2.0; ein schwacher Anschluss kann kurz abschalten.</sub><br>
<sub>*13 Das ESP32-S3-Modul hat Bluetooth; WLED nutzt es nicht.</sub>

</details>

Größe der Platine: 94 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Max, Lite Dev, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.7](V2.7/README.md#deutsch) | 08.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Bestückungsplan, Firmware-Einstellungen und Firmware-Image, Gehäuse | erste veröffentlichte Fassung der Lite |
| [V2.8](V2.8/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan; Bestückungsplan (folgt) | Schutzstufe in jedem Datenausgang mit dem invertierenden Pegelwandler SN74AHCT540; Transistor Q11 für 60 V; Footprint der Taster SW2 und SW3 mit den Pins 3 und 4 an GND; größere Pads an J1, J2, J3, J10 und JP3; Kupferstärke 2 oz auf allen Lagen; Name „Lite“ auf der Platine gedruckt |
| [V2.8.1](V2.8.1/README.md#deutsch) | 19.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan | ESD-Schutzdioden unmittelbar an den Ausgangsklemmen; Dämpfungswiderstände von 33 Ohm in den Datenausgängen; Ferrit in der Versorgung des Lüfterreglers; Bereich vor der Antenne auf 15 mm verbreitert (ein Befestigungsloch versetzt); mehr Masse-Vias; Vierleitermessung des Stroms; Wärmepad des Reglers nach Landmuster; neue Beschriftung |
| [V2.8.2](V2.8.2/README.md#deutsch) | 20.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.1), Gehäuse (wie V2.8.1), Schaltplan | 5-V-Versorgungsdioden mit geringeren Verlusten; X7R-Kondensatoren; bewährter Footprint der Sicherungshalter; Lotpaste auf dem Strommesswiderstand; Ableitwiderstand an der USB-Versorgung; hintere USB-C-Schlitze nach Datenblatt; neue Stromwerte (10 A gesamt, 11 A mit Lüfterdeckel) |
| [V2.8.3](V2.8.3/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.1), Gehäuse (wie V2.8.1), Schaltplan | berichtigte Drehung der Eingangskondensatoren C8 und C9 in der Bestückungsdatei für JLCPCB; Korrekturen am Aufdruck; Schaltung, Bauteile und Kupfer wie bei der V2.8.2 |
| [V2.8.4](V2.8.4/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><b>Fertigung nicht empfohlen</b> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (wie V2.8.1), Schaltplan | Sperrdioden für die Kontroll-LEDs der Ausgänge; Firmware mit Lüfterüberwachung und Strombegrenzung; frei lizenzierte Schrift für den gesamten Aufdruck |
| [V2.8.5](V2.8.5/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.4), Gehäuse (wie V2.8.1), Schaltplan | Messleitungen der Strommessung vom Versorgungskupfer abgerückt; Schutzbaustein des USB-Anschlusses an 3,3 V; elektronische Sicherung gegen Überspannung und Überstrom in der 5-V-Versorgung; ESD-Grundschutz an der Stiftleiste J11 |
| [V2.8.6](V2.8.6/README.md#deutsch) | 26.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.4), Gehäuse (wie V2.8.1), Schaltplan | Lötstopplack-Stege von mindestens 0,20 mm (Nennmaß); keine gedruckten Linien auf Pads; überdeckte Kupferflächen; Schaltung und Bauteile wie bei der V2.8.5 |
| [V2.8.7](V2.8.7/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.8.4), Gehäuse (wie V2.8.1), Schaltplan | breitere Kupferringe der Vias; zwei größere Kupferabstände; kein Aufdruck auf Pads; Schaltung und Bauteile wie bei der V2.8.6 |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.8.5):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist.

<details>
<summary><b>Hinweise zu den Fassungen</b></summary>

**Elektronische Sicherung in der 5-V-Versorgung (ab der V2.8.5):** Nach einem Kurzschluss oder einer Überlast der 5-V-Versorgung, zum Beispiel an Pin 6 der Stiftleiste J11, schaltet die elektronische Sicherung ab und bleibt auch dann aus, wenn die Ursache behoben ist. Zum Wiedereinschalten müssen die 12–24-V-Versorgung und das USB-Kabel mindestens 5 Minuten getrennt sein (gerechnet, nicht gemessen). Bei Versorgung nur über USB liegt sie nicht im Stromweg. Einzelheiten stehen auf der [Seite der V2.8.5](V2.8.5/README.md#deutsch).

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- V2.8.1 und V2.8.2: Vor dem 23.12.2026 heruntergeladene Bestückungsdateien für JLCPCB enthalten eine falsche Drehung von C8 und C9 und dürfen nicht verwendet werden. Die Dateien in den Ordnern sind berichtigt.
- V2.8.2, V2.8.3 und V2.8.4: Eine Messleitung der Strommessung läuft zu nah am Versorgungskupfer, der angezeigte Strom kann zu hoch sein. Die Fertigung dieser Fassungen wird nicht empfohlen; der Fehler ist in der V2.8.5 behoben.
- V2.8.5: Die Lötstopplack-Stege an der elektronischen Sicherung sind an der engsten Stelle nur 0,13 mm breit. Empfohlen wird die V2.8.6.
- V2.8.6: Für eine neue Bestellung wird die V2.8.7 empfohlen: Die Kupferringe der Vias sind breiter, und zwei Kupferabstände halten den strengeren Wert ein, den JLCPCB für 2 oz Kupfer nennt (0,16 mm).
- Die Fertigungsdaten sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Der Ordner `manufacturing` der Fassung weist in einer README darauf hin.
- Die Dokumente sind in englischer Sprache. Der aufklappbare deutsche Block am Ende jeder Seite enthält den deutschen Text.

</details>

## Lizenz

Die Dateien der Platine stehen unter CC BY-NC-SA 4.0 (siehe [Hauptseite](../../README.md#deutsch)). Der Ordner `firmware` ist von WLED abgeleitet und steht unter der EUPL 1.2. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` in den Ordnern `firmware`).

</details>
