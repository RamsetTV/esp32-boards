<img src="../../images/banner/led-controller-max-eco-dev.jpg" width="100%" alt="LED-Controller Max Eco Dev">

# LED-Controller Max Eco Dev

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Max Eco Dev has four outputs with the supply voltage (12 to 24 V) and four outputs with 5 V and a plug-in ESP32 DevKitC. The board size is 139.7 × 94 mm.

> [!WARNING]
> **Do not build this board any more. The current version is the [Max](../Max/README.md).** [Details](#more-about-this-variant)
>
> **Discontinued, replaced by the [Max](../Max/README.md).** This variant is not developed further. The files stay online for reference; they are not recommended for new builds.
>
> **Prototype, work in progress.** All revisions have the status design and have not been tested in hardware.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.1/README.md">V2.6.1</a></td><td align="center">2027‑01‑01</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.6.1/schematic/">Schematic</a> · <a href="V2.6.1/manufacturing/README.md">Manufacturing data</a> · <a href="V2.6.1/firmware/README.md">Firmware</a></td></tr>
</table>

<img src="../images/LED-Controller-Max-Eco-Dev_V2.6.1_3d.png" alt="3D view of the LED-Controller Max Eco Dev V2.6.1" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

Until 2026-12-10 the name of this variant was "Max Eco". The schematic PDFs of V2.1.0 to V2.3.0 and the text printed on the boards of V2.1.0 to V2.5.0 use the earlier name or no variant name.

> **⚠️ Do not build this board any more. The current version is the [Max](../Max/README.md).**

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.6.1 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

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
| Push button | ✅ |
| Expansion header <sub><sup>*7</sup></sub> | ✅ |
| Status LEDs that can be switched off <sub><sup>*8</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*9</sup></sub> | ✅ |

Not available: Data outputs protected against overvoltage · Bluetooth (\*10) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery (\*11).

<details>
<summary><b>Notes *1 to *11</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the plug-in ESP32 DevKitC.</sub><br>
<sub>*2 Eight outputs, each with its own blade fuse (type Mini): outputs 1 to 4 with the supply voltage, outputs 5 to 8 with 5 V; the data lines are driven by a level shifter.</sub><br>
<sub>*3 Two measuring circuits for current, voltage and power: one at the input, one in the 5 V supply of the outputs 5 to 8; the ESP32 also measures the input voltage through a voltage divider.</sub><br>
<sub>*4 Fan connector with PWM speed control and speed signal.</sub><br>
<sub>*5 Socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11.</sub><br>
<sub>*7 Pin header J11 with I2C, one GPIO, 3.3 V and 5 V.</sub><br>
<sub>*8 The slide switch SW1 switches the status LEDs on or off; the firmware does not dim them.</sub><br>
<sub>*9 XT60 connector and DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5; at most 4 A continuous), both with reverse polarity protection.</sub><br>
<sub>*10 The ESP32 module has Bluetooth; WLED does not use it.</sub><br>
<sub>*11 The USB port of the DevKit is used for firmware updates only; it does not supply the board.</sub>

</details>

Board size: 139.7 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Lite, Max, Lite Dev, Max Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

Revision V2.6.0 is named V2.6 on the board, in the schematics and in older links; the same applies to V2.1.0 to V2.5.0.

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md) | 2026‑11‑08 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | oldest published revision: the first state (V2.0.0) with separate measuring lines from both INA226 to their measuring resistors and the capacitor C34 directly at the input of the 5 V converter U10 |
| [V2.2.0](V2.2.0/README.md) | 2026‑11‑21 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | corrections after a check against the datasheets: enable pin of U12; inductor L2 with a higher saturation current; Schottky diode D8 for 3 A (PMEG4030ER); diode D11 in the speed signal line of the fan; fuse values printed for the inputs |
| [V2.3.0](V2.3.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | schematic, manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | larger text printed on the board; outputs also labelled on the bottom side; second row "+ D -" above the output LEDs |
| [V2.4.0](V2.4.0/README.md) | 2026‑11‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | XT60 connector and DC socket moved toward the board edge |
| [V2.5.0](V2.5.0/README.md) | 2026‑11‑26 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data (Gerber, BOM, CPL), firmware settings and firmware images | microphone connectors moved 5.08 mm away from the top edge, so that a round microphone module fits on the board |
| [V2.6.0](V2.6.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, schematic; assembly drawing (coming soon) | larger copper-free zone below the antenna; footprint of the push button SW2 with the pins 3 and 4 at GND; larger pads at the plated holes and slots; text printed on the board in English |
| [V2.6.1](V2.6.1/README.md) | 2027‑01‑01 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, schematic, assembly drawing | faults from the check against the datasheets corrected: 5 V converter U6, regulator U11, current measurement, copper areas of the 5 V supply, status LEDs, capacitors C32 to C34; corrected currents and fuse values printed on the board |
| [Max V2.7.0](../Max/V2.7.0/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | see the page [Max](../Max/README.md) | successor with a soldered ESP32-S3 module instead of the plug-in DevKit |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

The revisions V2.1.0 to V2.6.1 with a plug-in ESP32 DevKit are discontinued and replaced by the [Max](../Max/README.md). They are not developed further and are not recommended for new builds. There is no enclosure for this variant.

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

Every revision folder contains a `firmware` folder with the WLED build settings for this revision and the patches. These files are derived from WLED. They are licensed under the EUPL 1.2 and not under the licence of the boards. The ready-made firmware images are distributed under the GPLv3; the file `THIRD_PARTY_NOTICES.md` next to the images lists the components, their licences and the source code. Each `firmware` folder also contains two ready-made firmware images: one for the first installation through USB and one for updates through the WLED web interface. They have been compiled and have not been installed on a board yet. The pin assignment is the same in all revisions. Details are in the README of each `firmware` folder.

</details>

<a name="notes-on-the-files" id="notes-on-the-files"></a>

<details>
<summary><b>Notes on the files</b></summary>

- The manufacturing data are exports of the design. They have not been verified by a production run. Each `manufacturing` folder states this in a README.
- In V2.1.0 to V2.5.0, the placement file (CPL) lists all 182 parts. The BOM lists 151 parts. The following 31 parts are missing in the BOM: the fuse holders F1 and F3 to F10, the XT60 connector J1, the DC socket J2, the socket strips J5 to J9, the fan connector J10, the pin header J11, the output terminals J12 to J19, the jumper headers JP2 and JP3, the slide switch SW1, the push button SW2 and the infrared receiver U16. The CPL file names these parts. All of them are through-hole parts, which are excluded from the BOM in the design.
- The schematic PDFs of V2.1.0 to V2.3.0 are in German, those of V2.6.0 and V2.6.1 in English. V2.4.0 and V2.5.0 have no schematic PDF of their own; their circuit is the same as in V2.3.0.

</details>

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points</b></summary>

The limits of the newest revision are listed on the [page of V2.6.1](V2.6.1/README.md#known-limits).

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Eco Dev

Der LED-Controller Max Eco Dev hat vier Ausgänge mit der Versorgungsspannung (12 bis 24 V) und vier Ausgänge mit 5 V und ein gestecktes ESP32 DevKitC. Die Platine ist 139,7 × 94 mm groß.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../Max/README.md#deutsch).** [Einzelheiten](#weiteres-zu-dieser-variante)
>
> **Eingestellt, ersetzt durch die [Max](../Max/README.md#deutsch).** Diese Variante wird nicht weiterentwickelt. Die Dateien bleiben zum Nachschlagen online; für neue Nachbauten werden sie nicht empfohlen.
>
> **Prototyp, Work in Progress.** Alle Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6.1/README.md#deutsch">V2.6.1</a></td><td align="center">01.01.2027</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.6.1/schematic/">Schaltplan</a> · <a href="V2.6.1/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.6.1/firmware/README.md#deutsch">Firmware</a></td></tr>
</table>

<img src="../images/LED-Controller-Max-Eco-Dev_V2.6.1_3d.png" alt="3D-Ansicht des LED-Controllers Max Eco Dev V2.6.1" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Bis zum 10.12.2026 hieß diese Variante „Max Eco“. Die Schaltplan-PDF der V2.1.0 bis V2.3.0 und der Aufdruck auf den Platinen der V2.1.0 bis V2.5.0 verwenden den früheren Namen oder keinen Variantennamen.

> **⚠️ Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../Max/README.md#deutsch).**

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.6.1 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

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
| Taster | ✅ |
| Erweiterungsanschluss <sub><sup>*7</sup></sub> | ✅ |
| Abschaltbare Status-LEDs <sub><sup>*8</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*9</sup></sub> | ✅ |

Nicht vorhanden: Datenausgänge gegen Überspannung geschützt · Bluetooth (\*10) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery (\*11).

<details>
<summary><b>Anmerkungen *1 bis *11</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das gesteckte ESP32 DevKitC.</sub><br>
<sub>*2 Acht Ausgänge, jeder mit eigener Flachsicherung (Typ Mini): Ausgänge 1 bis 4 mit der Versorgungsspannung, Ausgänge 5 bis 8 mit 5 V; die Datenleitungen werden über einen Pegelwandler getrieben.</sub><br>
<sub>*3 Zwei Messschaltungen für Strom, Spannung und Leistung: eine am Eingang, eine in der 5-V-Versorgung der Ausgänge 5 bis 8; der ESP32 misst die Eingangsspannung zusätzlich über einen Spannungsteiler.</sub><br>
<sub>*4 Lüfteranschluss mit PWM-Drehzahlregelung und Drehzahlsignal.</sub><br>
<sub>*5 Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*7 Stiftleiste J11 mit I2C, einem GPIO, 3,3 V und 5 V.</sub><br>
<sub>*8 Der Schiebeschalter SW1 schaltet die Status-LEDs ein oder aus; die Firmware dimmt sie nicht.</sub><br>
<sub>*9 XT60-Anschluss und DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5; höchstens 4 A dauerhaft), beide mit Verpolungsschutz.</sub><br>
<sub>*10 Das ESP32-Modul hat Bluetooth; WLED nutzt es nicht.</sub><br>
<sub>*11 Der USB-Anschluss des DevKits dient nur für Firmware-Updates; er versorgt die Platine nicht.</sub>

</details>

Größe der Platine: 139,7 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Lite, Max, Lite Dev, Max Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

Die Fassung V2.6.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V2.6 bezeichnet; das gilt entsprechend für die Fassungen V2.1.0 bis V2.5.0.

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1.0](V2.1.0/README.md#deutsch) | 08.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | älteste veröffentlichte Fassung: der erste Stand (V2.0.0) mit eigenen Messleitungen von beiden INA226 zu ihren Messwiderständen und dem Kondensator C34 direkt am Eingang des 5-V-Wandlers U10 |
| [V2.2.0](V2.2.0/README.md#deutsch) | 21.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom; Schottky-Diode D8 für 3 A (PMEG4030ER); Diode D11 in der Leitung des Drehzahlsignals des Lüfters; Sicherungswerte für die Eingänge aufgedruckt |
| [V2.3.0](V2.3.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | größere Beschriftung auf der Platine; Ausgänge zusätzlich auf der Unterseite beschriftet; zweite Zeile „+ D -“ über den Ausgangs-LEDs |
| [V2.4.0](V2.4.0/README.md#deutsch) | 22.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | XT60-Anschluss und DC-Buchse zum Platinenrand hin versetzt |
| [V2.5.0](V2.5.0/README.md#deutsch) | 26.11.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | Mikrofonanschlüsse um 5,08 mm von der oberen Kante weg versetzt, sodass ein rundes Mikrofonmodul auf die Platine passt |
| [V2.6.0](V2.6.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Schaltplan; Bestückungsplan (folgt) | größere kupferfreie Zone unter der Antenne; Footprint des Tasters SW2 mit den Pins 3 und 4 an GND; größere Pads an den durchkontaktierten Bohrungen und Schlitzen; Aufdruck auf der Platine englisch |
| [V2.6.1](V2.6.1/README.md#deutsch) | 01.01.2027 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Schaltplan, Bestückungsplan | Fehler aus der Prüfung gegen die Datenblätter berichtigt: 5-V-Wandler U6, Regler U11, Strommessung, Kupferflächen der 5-V-Versorgung, Status-LEDs, Kondensatoren C32 bis C34; berichtigte Ströme und Sicherungswerte auf der Platine |
| [Max V2.7.0](../Max/V2.7.0/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | siehe die Seite [Max](../Max/README.md#deutsch) | Nachfolger mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die Fassungen V2.1.0 bis V2.6.1 mit gestecktem ESP32 DevKit sind eingestellt und werden durch die [Max](../Max/README.md#deutsch) ersetzt. Sie werden nicht weiterentwickelt und für Neubauten nicht empfohlen. Für diese Variante gibt es kein Gehäuse.

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben; die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt die Komponenten, ihre Lizenzen und den Quellcode. Jeder Ordner `firmware` enthält außerdem zwei fertige Firmware-Images: eines für die erste Installation über USB und eines für Updates über die WLED-Oberfläche. Sie sind übersetzt und noch auf keiner Platine installiert worden. Die Pin-Belegung ist in allen Fassungen dieselbe. Einzelheiten stehen in der README des jeweiligen Ordners `firmware`.

</details>

<a name="hinweise-zu-den-dateien" id="hinweise-zu-den-dateien"></a>

<details>
<summary><b>Hinweise zu den Dateien</b></summary>

- Die Fertigungsdaten sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder Ordner `manufacturing` weist in einer README darauf hin.
- In V2.1.0 bis V2.5.0 enthält die Bestückungsdatei (CPL) alle 182 Bauteile. Die BOM enthält 151 Bauteile. Die folgenden 31 Bauteile fehlen in der BOM: die Sicherungshalter F1 und F3 bis F10, der XT60-Anschluss J1, die DC-Buchse J2, die Buchsenleisten J5 bis J9, der Lüfteranschluss J10, die Stiftleiste J11, die Ausgangsklemmen J12 bis J19, die Stiftleisten JP2 und JP3, der Schiebeschalter SW1, der Taster SW2 und der Infrarot-Empfänger U16. Die CPL-Datei nennt diese Bauteile. Alle sind bedrahtete Bauteile, die im Entwurf von der BOM ausgenommen sind.
- Die Schaltplan-PDF der V2.1.0 bis V2.3.0 sind in deutscher Sprache, die der V2.6.0 und der V2.6.1 in englischer Sprache. V2.4.0 und V2.5.0 haben keinen eigenen Schaltplan als PDF; ihre Schaltung ist dieselbe wie in der V2.3.0.

</details>

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte</b></summary>

Die Grenzen der neuesten Fassung stehen auf der [Seite der V2.6.1](V2.6.1/README.md#deutsch).

</details>

</details>
