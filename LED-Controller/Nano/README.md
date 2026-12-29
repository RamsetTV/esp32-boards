<img src="../../images/banner/led-controller-nano.jpg" width="100%" alt="LED-Controller Nano">

# LED-Controller Nano

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Nano controls one addressable LED strip with a supply voltage of 12 to 24 V (revisions V2.1.0 to V2.6.0: 5 to 24 V). The firmware is WLED. The ESP32-C3 module (ESP32-C3-MINI-1) is soldered onto the board. The firmware is installed through the onboard USB-C port. The Nano is the smallest LED controller. It has no measurement of voltage, current or temperature and no status LEDs.

> [!WARNING]
> **Prototype, work in progress.** No revision of the Nano has been tested in hardware. All revisions have the status design.
>
> **USB and the supply voltage of the LED strip must not be connected at the same time.**

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.4/README.md">V2.6.4</a></td><td align="center">2026‑12‑28</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.6.4/schematic/">Schematic</a> · <a href="V2.6.4/manufacturing/README.md">Manufacturing data</a> · <a href="V2.6.4/firmware/README.md">Firmware</a> · <a href="V2.6.4/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/LED-Controller-Nano_V2.6.4_3d.png" alt="3D view of the LED-Controller Nano V2.6.4" width="480">

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.6.4 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Features

| Feature | |
|---|:---:|
| Wi-Fi <sub><sup>*1</sup></sub> | ✅ |
| Outputs for addressable LED strips <sub><sup>*2</sup></sub> | ✅ |
| Push button <sub><sup>*3</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*4</sup></sub> | ✅ |
| Onboard USB-C port <sub><sup>*5</sup></sub> | ✅ |

Not available: Voltage, current and power measurement · Temperature sensor · Fan connector · Microphone connector · Motion sensor connector · Infrared receiver · Expansion header · Status LEDs · Data outputs protected against overvoltage · Bluetooth (\*6) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *6</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the soldered ESP32-C3 module.</sub><br>
<sub>*2 One output with a blade fuse (type Mini, 4 A); the data line is driven by a level shifter. From V2.6.1: calculated continuous rating 3 A (printed: "OUTPUT - MAX. 3A", up to V2.6.1 in mixed case); data line to the first LED at most about 1.5 m.</sub><br>
<sub>*3 BOOT button, also used as the button for WLED; the board has no reset button.</sub><br>
<sub>*4 12–24 V from V2.6.1 (V2.1.0 to V2.6.0: 5–24 V). DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5) with reverse polarity protection; nominal voltage at most 24 V, absolute limit 26 V.</sub><br>
<sub>*5 The onboard USB-C port is used to install the firmware; it supplies only the control electronics and not the LED strip. USB and the supply voltage of the LED strip must not be connected at the same time. If the step-down converter U2 fails with a short circuit, the supply voltage reaches the USB data lines and can damage the connected computer (derived from the circuit, not tested).</sub><br>
<sub>*6 The ESP32-C3 module has Bluetooth; WLED does not use it.</sub>

</details>

Board size: 45.7 × 36.8 mm.

A comparison with the other LED controllers (Mini, Lite, Max, Lite Dev, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

Revision V2.6.0 is named V2.6 on the board, in the schematics and in older links; the same applies to V2.1.0 to V2.5.0.

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md) | 2026‑11‑10 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images, enclosure | first revision: first state of 2026-11-09 with the changes after a review on 2026-11-10 (step-down converter LMR51610 for an input voltage of up to 65 V; push button moved away from the antenna; vias added in the power areas) |
| [V2.2.0](V2.2.0/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware settings and firmware images, enclosure | correction after a check against the datasheets: inductor L1 with a higher saturation current |
| [V2.3.0](V2.3.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data, firmware settings and firmware images, enclosure | text printed on the board changed to the scheme of the Lite Dev: output terminal labelled "+ D −"; output and fuse value printed on the bottom side; title on the bottom side was printed mirrored and is corrected; three ground vias moved and one removed, so that all ground vias have a distance of at least 10 mil (0.25 mm) to other copper |
| [V2.4.0](V2.4.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware settings and firmware images, enclosure | DC socket moved outward by 2.77 mm, so that its front face is level with the outer side of the enclosure wall |
| [V2.5.0](V2.5.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data, firmware settings and firmware images, enclosure | longer onboard USB-C socket (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall |
| [V2.6.0](V2.6.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure, schematic; assembly drawing (coming soon) | text printed on the board in English; designators of resistors, capacitors, diodes, transistors and inductors no longer printed; larger pads at the DC socket J1 and at the shield of the USB-C socket J3 |
| [V2.6.1](V2.6.1/README.md) | 2026‑12‑20 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.6.0), enclosure (as in V2.6.0), schematic | supply voltage 12 to 24 V; ESP32-C3 module for a higher ambient temperature (ESP32-C3-MINI-1-H4X); X7R capacitors; discharge resistor at the USB supply line; data output protected against a short circuit to GND; proven fuse holder footprint; antenna keep-out zone added (6.8 mm wide); new current rating (3 A) |
| [V2.6.2](V2.6.2/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.6.0), enclosure (as in V2.6.0), schematic | freely licensed font for all printed text; small octopus on the top side moved; circuit, parts and copper as in V2.6.1 |
| [V2.6.3](V2.6.3/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images (as in V2.6.0), enclosure (as in V2.6.0), schematic | guide holes of the USB-C connector corrected; overlapping copper areas; no print on pads; circuit and parts as in V2.6.2 |
| [V2.6.4](V2.6.4/README.md) | 2026‑12‑28 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware settings and firmware images, enclosure (as in V2.6.0), schematic | fuse value 4 A on the board, current limit of WLED preset to 3 A; logo centred on the bottom side; circuit, parts and copper as in V2.6.3 |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

V2.6.4 is the current revision. It differs from V2.6.3 in the print (fuse value 4 A, logo centred) and in the presettings of the firmware (current limit of WLED 3 A). V2.6.3 corrects the guide holes of the USB-C connector, some copper areas and the print; circuit and parts are those of V2.6.1.

<details>
<summary><b>Notes on the revisions</b></summary>

V2.6.4 is the current revision. It differs from V2.6.3 in the print (fuse value 4 A, logo centred) and in the presettings of the firmware (current limit of WLED 3 A). V2.6.3 corrects the guide holes of the USB-C connector, some copper areas and the print; circuit and parts are those of V2.6.1. V2.6.2 differs from V2.6.1 only in the printed text; the changes from V2.6.0 are listed on the [page of V2.6.1](V2.6.1/README.md). V2.6.0 differs from V2.5.0 only in the text printed on the board and in the pads of J1 and J3. The known issues and the test results below were written for V2.5.0 and apply to V2.6.0 in the same way.

</details>

## Known Issues

No revision has been tested in hardware. The points below come from the checks of the design and not from operation.

<a name="v25" id="v25"></a><a name="v250" id="v250"></a>

<details>
<summary><b>V2.5.0 (9)</b></summary>

- **Capacitor C7 is very close to U2.** The distance between the two parts is about 0.3 mm. The distance between their solder pads is 19.5 mil (0.5 mm). This is not a fault, but it leaves little room for soldering by hand.
- **Name of U2 in the placement file.** The step-down converter U2 is the LMR51610YDBVR. The BOM and the schematic PDFs name this part. In the column "Device" of the placement file (CPL), U2 still has the name TPS560430XDBVR. This is the part of the first state of 2026-11-09. Both parts have the same pin assignment.
- **Inductor L1 (from V2.2.0):** the solder pads are completely under the body of the part. The part cannot be soldered with a soldering iron. Hot air is required. Whether an assembly service has this inductor in stock has not been checked.

Faults of older revisions that are corrected in a later revision:

- **V2.1.0: the inductor L1** has a saturation current of 1.3 to 1.6 A. This is lower than the current limit of the step-down converter (up to 1.95 A). Corrected from V2.2.0.
- **V2.1.0 and V2.2.0: the title on the bottom side** of the board is printed mirrored. Corrected from V2.3.0.

Limits that apply to all revisions:

- **Fuse:** the fuse holder F1 is made for blade fuses of the type Mini. A fuse of 4 A is used. The DC socket is the only input. It is designed for 5 A according to its part number (DC-005K-5A-2.0). Its datasheet does not state a current value.
- **Supply voltage:** the nominal supply voltage must not exceed 24 V. The absolute limit is 26 V. The protection diode at the input sits before the fuse F1 of the board, so a power supply with overcurrent protection is to be used.
- **Operation with 5 V:** with a 5 V power supply, the level shifter receives about 4.5 V. This is the lower limit of its supply range (4.5 to 5.5 V).
- **No buffer capacitor:** the board has no electrolytic capacitor at the input. For a long LED strip, a capacitor of 470 to 1000 µF is recommended directly at the start of the strip.

All values in this section are calculated from the board data, the schematic and the datasheets. Nothing was measured on a board.

</details>

## What has been tested

- Nothing has been tested in hardware. All revisions have the status design.
- Automatic checks of revision V2.5.0 (last run on 2026-11-23): the design rule check in EasyEDA Pro reports no errors. The netlists of the schematic and of the board are identical (43 parts, 150 pins). A separate connection check found no open connection in the 24 nets that it checks (all nets except ground). There are no track ends without a connection, no vias in solder pads and no copper in the antenna zone.
- The pin assignment of the integrated circuits and of the ESP32-C3 module was compared with the datasheets of the manufacturers on 2026-11-23. No wiring error was found.
- Not checked: the current-carrying capacity of the copper areas was not recalculated. Heating and electromagnetic compatibility were not examined.
- These checks do not prove that the board works.

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

The firmware is WLED. Every revision folder contains a `firmware` folder with the WLED build settings for this revision. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The ready-made firmware images are distributed under the GPLv3; the file `THIRD_PARTY_NOTICES.md` next to the images lists the components, their licences and the source code. The pin assignment is the same for all revisions. For this reason one pair of ready-made firmware images serves the revisions V2.1.0 to V2.5.0: one image for the first installation through the onboard USB-C port and one for updates through the WLED web interface. They are stored in the `firmware` folder of [V2.5.0](V2.5.0/firmware/README.md); the README of the `firmware` folders of V2.1.0 to V2.4.0 links to them and lists their SHA256 values. V2.6.0 has its own pair of images with the same pin assignment in its [`firmware`](V2.6.0/firmware/README.md) folder; they were built again so that the name and the version match this revision. The images have been compiled and have not been installed on a board yet. Details are in the README of each `firmware` folder.

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The manufacturing data are exports of the design from EasyEDA Pro. They have not been verified by a production run. Each of these folders states this in a README.
- The BOM and the placement file (CPL) contain all 43 parts.
- Schematics as PDF exist for V2.1.0, V2.2.0, V2.3.0 and V2.6.0. No schematic has been drawn for V2.4.0 and V2.5.0. V2.4.0 does not change the circuit; it moves the DC socket on the board. V2.5.0 uses a different USB-C socket (HX TYPE-C 16P L10.0 instead of TYPE-C-31-M-12).
- The documents of V2.1.0 to V2.5.0 are in German; the documents from V2.6.0 on are in English.
- Technical documentation: (coming soon)
- 3D-printed enclosure: folder [`enclosure/`](enclosure/README.md) (design)
- Soldering and commissioning guide: (coming soon)

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Nano

Der LED-Controller Nano steuert einen adressierbaren LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V (Fassungen V2.1.0 bis V2.6.0: 5 bis 24 V). Die Firmware ist WLED. Das Modul ESP32-C3 (ESP32-C3-MINI-1) ist auf die Platine gelötet. Die Firmware wird über den Onboard-USB-C-Anschluss installiert. Der Nano ist der kleinste LED-Controller. Er hat keine Messung von Spannung, Strom oder Temperatur und keine Status-LEDs.

> **⚠️ Warnung**
>
> **Prototyp, Work in Progress.** Keine Fassung des Nano ist in Hardware getestet. Alle Fassungen haben den Status Entwurf.
>
> **USB und die Versorgungsspannung des LED-Streifens dürfen nicht gleichzeitig angeschlossen sein.**

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.4/README.md#deutsch">V2.6.4</a></td><td align="center">28.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.6.4/schematic/">Schaltplan</a> · <a href="V2.6.4/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.6.4/firmware/README.md#deutsch">Firmware</a> · <a href="V2.6.4/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/LED-Controller-Nano_V2.6.4_3d.png" alt="3D-Ansicht des LED-Controllers Nano V2.6.4" width="480">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.6.4 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| WLAN <sub><sup>*1</sup></sub> | ✅ |
| Ausgänge für adressierbare LED-Streifen <sub><sup>*2</sup></sub> | ✅ |
| Taster <sub><sup>*3</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*4</sup></sub> | ✅ |
| Onboard-USB-C-Anschluss <sub><sup>*5</sup></sub> | ✅ |

Nicht vorhanden: Messung von Spannung, Strom und Leistung · Temperatursensor · Lüfteranschluss · Mikrofonanschluss · Anschluss für Bewegungsmelder · Infrarot-Empfänger · Erweiterungsanschluss · Status-LEDs · Datenausgänge gegen Überspannung geschützt · Bluetooth (\*6) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *6</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das aufgelötete ESP32-C3-Modul.</sub><br>
<sub>*2 Ein Ausgang mit einer Flachsicherung (Typ Mini, 4 A); die Datenleitung wird über einen Pegelwandler getrieben. Ab V2.6.1: gerechneter Dauerwert 3 A (Aufdruck „OUTPUT - MAX. 3A“, bis V2.6.1 in gemischter Schreibweise); Datenleitung bis zur ersten LED höchstens etwa 1,5 m.</sub><br>
<sub>*3 BOOT-Taster, zugleich Taster für WLED; die Platine hat keinen Reset-Taster.</sub><br>
<sub>*4 12–24 V ab V2.6.1 (V2.1.0 bis V2.6.0: 5–24 V). DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5) mit Verpolungsschutz; Nennspannung höchstens 24 V, absolute Grenze 26 V.</sub><br>
<sub>*5 Der Onboard-USB-C-Anschluss dient zur Installation der Firmware; er versorgt nur die Steuerelektronik und nicht den LED-Streifen. USB und die Versorgungsspannung des LED-Streifens dürfen nicht gleichzeitig angeschlossen sein. Fällt der Abwärtswandler U2 mit einem Kurzschluss aus, liegt die Versorgungsspannung an den USB-Datenleitungen und kann den angeschlossenen Computer beschädigen (aus der Schaltung abgeleitet, nicht getestet).</sub><br>
<sub>*6 Das ESP32-C3-Modul hat Bluetooth; WLED nutzt es nicht.</sub>

</details>

Größe der Platine: 45,7 × 36,8 mm.

Ein Vergleich mit den anderen LED-Controllern (Mini, Lite, Max, Lite Dev, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

Die Fassung V2.6.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.6 bezeichnet; das gilt entsprechend für die Fassungen V2.1.0 bis V2.5.0.

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md#deutsch) | 10.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images, Gehäuse | erste Fassung: erster Stand vom 09.11.2026 mit den Änderungen nach einer Prüfung am 10.11.2026 (Abwärtswandler LMR51610 für eine Eingangsspannung bis 65 V; Taster von der Antenne weg versetzt; Durchkontaktierungen in den Leistungsflächen ergänzt) |
| [V2.2.0](V2.2.0/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Korrektur nach einer Prüfung gegen die Datenblätter: Spule L1 mit höherem Sättigungsstrom |
| [V2.3.0](V2.3.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | Beschriftung auf der Platine an das Schema der Lite Dev angepasst: Ausgangsklemme mit „+ D −“ beschriftet; Ausgang und Sicherungswert auf der Unterseite aufgedruckt; der Titel auf der Unterseite war spiegelverkehrt gedruckt und ist korrigiert; drei Masse-Durchkontaktierungen versetzt und eine entfernt, sodass alle Masse-Durchkontaktierungen mindestens 10 mil (0,25 mm) Abstand zu anderem Kupfer haben |
| [V2.4.0](V2.4.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | DC-Buchse um 2,77 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.5.0](V2.5.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images, Gehäuse | längere Onboard-USB-C-Buchse (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.6.0](V2.6.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse, Schaltplan; Bestückungsplan (folgt) | Aufdruck auf der Platine englisch; Bezeichner von Widerständen, Kondensatoren, Dioden, Transistoren und Spulen nicht mehr gedruckt; größere Pads an der DC-Buchse J1 und an der Abschirmung der USB-C-Buchse J3 |
| [V2.6.1](V2.6.1/README.md#deutsch) | 20.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.6.0), Gehäuse (wie V2.6.0), Schaltplan | Versorgungsspannung 12 bis 24 V; ESP32-C3-Modul für eine höhere Umgebungstemperatur (ESP32-C3-MINI-1-H4X); X7R-Kondensatoren; Ableitwiderstand an der USB-Versorgung; Datenausgang gegen Kurzschluss nach GND geschützt; bewährter Footprint des Sicherungshalters; Antennen-Sperrzone ergänzt (6,8 mm breit); neuer Stromwert (3 A) |
| [V2.6.2](V2.6.2/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.6.0), Gehäuse (wie V2.6.0), Schaltplan | frei lizenzierte Schrift für den gesamten Aufdruck; kleiner Oktopus auf der Oberseite versetzt; Schaltung, Bauteile und Kupfer wie bei der V2.6.1 |
| [V2.6.3](V2.6.3/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images (wie V2.6.0), Gehäuse (wie V2.6.0), Schaltplan | Führungslöcher der USB-C-Buchse berichtigt; überdeckte Kupferflächen; kein Aufdruck auf Pads; Schaltung und Bauteile wie bei der V2.6.2 |
| [V2.6.4](V2.6.4/README.md#deutsch) | 28.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Einstellungen und Firmware-Images, Gehäuse (wie V2.6.0), Schaltplan | Sicherungswert 4 A auf der Platine, Stromgrenze von WLED auf 3 A voreingestellt; Logo auf der Unterseite mittig; Schaltung, Bauteile und Kupfer wie bei der V2.6.3 |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

V2.6.4 ist die aktuelle Fassung. Sie unterscheidet sich von der V2.6.3 im Aufdruck (Sicherungswert 4 A, Logo mittig) und in den Voreinstellungen der Firmware (Stromgrenze von WLED 3 A). Die V2.6.3 berichtigt die Führungslöcher der USB-C-Buchse, einige Kupferflächen und den Aufdruck; Schaltung und Bauteile sind die der V2.6.1.

<details>
<summary><b>Hinweise zu den Fassungen</b></summary>

V2.6.4 ist die aktuelle Fassung. Sie unterscheidet sich von der V2.6.3 im Aufdruck (Sicherungswert 4 A, Logo mittig) und in den Voreinstellungen der Firmware (Stromgrenze von WLED 3 A). Die V2.6.3 berichtigt die Führungslöcher der USB-C-Buchse, einige Kupferflächen und den Aufdruck; Schaltung und Bauteile sind die der V2.6.1. Die V2.6.2 unterscheidet sich von der V2.6.1 nur im Aufdruck; die Änderungen gegenüber der V2.6.0 stehen auf der [Seite der V2.6.1](V2.6.1/README.md#deutsch). Die V2.6.0 unterscheidet sich von der V2.5.0 nur im Aufdruck auf der Platine und in den Pads von J1 und J3. Die bekannten Punkte und die Prüfergebnisse unten wurden für die V2.5.0 geschrieben und gelten für die V2.6.0 ebenso.

</details>

## Bekannte Fehler

Keine Fassung ist in Hardware getestet. Die folgenden Punkte stammen aus den Prüfungen des Entwurfs und nicht aus dem Betrieb.

<a name="v25-1" id="v25-1"></a><a name="v250-1" id="v250-1"></a>

<details>
<summary><b>V2.5.0 (9)</b></summary>

- **Der Kondensator C7 liegt sehr nah an U2.** Der Abstand zwischen den beiden Bauteilen beträgt etwa 0,3 mm. Der Abstand zwischen ihren Lötflächen beträgt 19,5 mil (0,5 mm). Das ist kein Fehler, lässt aber wenig Platz für das Löten von Hand.
- **Name von U2 in der Bestückungsdatei.** Der Abwärtswandler U2 ist der LMR51610YDBVR. Die BOM und die Schaltplan-PDFs nennen dieses Bauteil. In der Spalte „Device“ der Bestückungsdatei (CPL) trägt U2 noch den Namen TPS560430XDBVR. Das ist das Bauteil des ersten Stands vom 09.11.2026. Beide Bauteile haben dieselbe Anschlussbelegung.
- **Spule L1 (ab V2.2.0):** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.

Fehler älterer Fassungen, die in einer späteren Fassung korrigiert sind:

- **V2.1.0: Die Spule L1** hat einen Sättigungsstrom von 1,3 bis 1,6 A. Das ist weniger als die Strombegrenzung des Abwärtswandlers (bis 1,95 A). Ab V2.2.0 korrigiert.
- **V2.1.0 und V2.2.0: Der Titel auf der Unterseite** der Platine ist spiegelverkehrt gedruckt. Ab V2.3.0 korrigiert.

Grenzen, die für alle Fassungen gelten:

- **Sicherung:** Der Sicherungshalter F1 ist für Flachsicherungen des Typs Mini ausgelegt. Es wird eine Sicherung mit 4 A eingesetzt. Die DC-Buchse ist der einzige Eingang. Sie ist laut ihrer Typenbezeichnung für 5 A ausgelegt (DC-005K-5A-2.0). Ihr Datenblatt nennt keinen Stromwert.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V. Die Schutzdiode am Eingang liegt vor der Sicherung F1 der Platine; deshalb ist ein Netzteil mit Überstromschutz zu verwenden.
- **Betrieb mit 5 V:** Mit einem 5-V-Netzteil erhält der Pegelwandler etwa 4,5 V. Das ist die untere Grenze seines Versorgungsbereichs (4,5 bis 5,5 V).
- **Kein Pufferkondensator:** Die Platine hat keinen Elektrolytkondensator am Eingang. Für einen langen LED-Streifen wird ein Kondensator von 470 bis 1000 µF direkt am Anfang des Streifens empfohlen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. An einer Platine wurde nichts gemessen.

</details>

## Was getestet ist

- In Hardware ist nichts getestet. Alle Fassungen haben den Status Entwurf.
- Automatische Prüfungen der Fassung V2.5.0 (zuletzt am 23.11.2026 ausgeführt): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (43 Bauteile, 150 Anschlüsse). Eine eigene Verbindungsprüfung hat in den 24 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung, keine Durchkontaktierungen in Lötflächen und kein Kupfer in der Antennenzone.
- Die Anschlussbelegung der integrierten Schaltungen und des ESP32-C3-Moduls wurde am 23.11.2026 mit den Datenblättern der Hersteller verglichen. Dabei wurde kein Verdrahtungsfehler gefunden.
- Nicht geprüft: Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Erwärmung und elektromagnetische Verträglichkeit wurden nicht untersucht.
- Diese Prüfungen beweisen nicht, dass die Platine funktioniert.

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Die Firmware ist WLED. Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben; die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt die Komponenten, ihre Lizenzen und den Quellcode. Die Pin-Belegung ist für alle Fassungen gleich. Deshalb dient ein Paar fertiger Firmware-Images den Fassungen V2.1.0 bis V2.5.0: ein Image für die erste Installation über den Onboard-USB-C-Anschluss und eines für Updates über die WLED-Oberfläche. Sie liegen im Ordner `firmware` der [V2.5.0](V2.5.0/firmware/README.md#deutsch); die README der Ordner `firmware` der V2.1.0 bis V2.4.0 verweist darauf und nennt ihre SHA256-Werte. Die V2.6.0 hat ein eigenes Paar Images mit derselben Pin-Belegung in ihrem Ordner [`firmware`](V2.6.0/firmware/README.md#deutsch); sie wurden neu gebaut, damit Name und Version zu dieser Fassung passen. Die Images sind übersetzt und noch auf keiner Platine installiert worden. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Die Fertigungsdaten sind Exporte des Entwurfs aus EasyEDA Pro. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die BOM und die Bestückungsdatei (CPL) enthalten alle 43 Bauteile.
- Schaltpläne als PDF gibt es für V2.1.0, V2.2.0, V2.3.0 und V2.6.0. Für V2.4.0 und V2.5.0 ist kein Schaltplan gezeichnet. V2.4.0 ändert die Schaltung nicht, sondern versetzt die DC-Buchse auf der Platine. V2.5.0 verwendet eine andere USB-C-Buchse (HX TYPE-C 16P L10.0 statt TYPE-C-31-M-12).
- Die Dokumente der V2.1.0 bis V2.5.0 sind in deutscher Sprache, die ab der V2.6.0 in englischer Sprache.
- Technische Dokumentation: (folgt)
- 3D-gedrucktes Gehäuse: Ordner [`enclosure/`](enclosure/README.md#deutsch) (Entwurf)
- Löt- und Inbetriebnahme-Anleitung: (folgt)

</details>

</details>
