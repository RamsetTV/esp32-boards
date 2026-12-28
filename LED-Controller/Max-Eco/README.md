<img src="../../images/banner/led-controller-max-eco.jpg" width="100%" alt="LED-Controller Max Eco">

# LED-Controller Max Eco

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Max Eco is the Max Eco Dev with a soldered ESP32-S3 module and an onboard USB-C port for the firmware instead of the plug-in DevKit: four outputs with the supply voltage (12 to 24 V) and four outputs with 5 V.

> [!WARNING]
> **Do not build this board any more. The current version is the [Max](../Max/README.md).** On revision V2.6 the thermal pads of the voltage regulators are poorly connected to the ground copper. According to a calculation, the regulators can become too hot under load. This has been calculated, not measured.
>
> **Discontinued, replaced by the [Max](../Max/README.md).** This variant is not developed further. The files stay online for reference; they are not recommended for new builds.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6/README.md">V2.6</a></td><td align="center">2026‑12‑12</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V2.6/schematic/">Schematic</a> · <a href="V2.6/manufacturing/README.md">Manufacturing data</a> · <a href="V2.6/firmware/README.md">Firmware</a></td></tr>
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

<img src="../images/LED-Controller-Max-Eco_V2.6_3d.png" alt="3D view of the LED-Controller Max Eco V2.6" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*Revision V2.6 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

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
| Status LEDs that can be switched off <sub><sup>*9</sup></sub> | ✅ |
| Power supply 12–24 V <sub><sup>*10</sup></sub> | ✅ |
| Onboard USB-C port <sub><sup>*11</sup></sub> | ✅ |

Not available: Data outputs protected against overvoltage · Bluetooth (\*12) · LAN / PoE · Thread · Radio 433 / 868 MHz · DMX512 · Infrared transmitter · Relay output · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *12</b></summary>

<sub>*1 2.4 GHz Wi-Fi of the soldered ESP32-S3 module.</sub><br>
<sub>*2 Eight outputs, each with its own blade fuse (type Mini): outputs 1 to 4 with the supply voltage, outputs 5 to 8 with 5 V; the data lines are driven by a level shifter.</sub><br>
<sub>*3 Two measuring circuits for current, voltage and power: one at the input, one in the 5 V supply of the outputs 5 to 8; the ESP32-S3 also measures the input voltage through a voltage divider.</sub><br>
<sub>*4 Fan connector with PWM speed control and speed signal.</sub><br>
<sub>*5 Socket strips for an I2S microphone module (INMP441), for audio-reactive effects in WLED.</sub><br>
<sub>*6 PIR motion sensor at the pin header J11.</sub><br>
<sub>*7 BOOT button, also used as the button for WLED, and RESET button.</sub><br>
<sub>*8 Pin header J11 with I2C and one GPIO (IO15).</sub><br>
<sub>*9 The slide switch SW1 switches the status LEDs on or off; the firmware does not dim them.</sub><br>
<sub>*10 XT60 connector and DC socket for plugs 5.5 × 2.1 mm (centre pin 2.0 mm according to the part number and the distributor data; the manufacturer drawing states 2.5 mm, the dimension of the sister part DC-005K-5A-2.5), both with reverse polarity protection.</sub><br>
<sub>*11 USB-C port J3 for installing the firmware; it does not supply the LED strips.</sub><br>
<sub>*12 The ESP32-S3 module has Bluetooth; WLED does not use it.</sub>

</details>

Board size: 139.7 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Lite, Max, Lite Dev, Max Dev and Max Eco Dev) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V2.6](V2.6/README.md) | 2026‑12‑12 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, schematic; assembly drawing (coming soon) |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

V2.6 is the only published revision. There is no enclosure for this variant.

<a name="open-points" id="open-points"></a>

<details>
<summary><b>Open points</b></summary>

**Copper areas of the 5 V supply without overlap (V2.6):** between the transistor Q8 and the measuring resistor RS2, the copper areas only touch at their edges in two places, on the top and on the bottom layer. The areas probably merge during manufacturing, but this is not proven. Without these connections the whole current of the 5 V outputs flows through a thin trace, which can become too hot. This was found in the manufacturing data and has not been tested on a board. The successor [Max](../Max/README.md) does not have this fault.

The open points are listed on the [page of V2.6](V2.6/README.md#open-points).

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max Eco

Der LED-Controller Max Eco ist die Max Eco Dev mit aufgelötetem Modul ESP32-S3 und einem Onboard-USB-C-Anschluss für die Firmware anstelle des gesteckten DevKits: vier Ausgänge mit der Versorgungsspannung (12 bis 24 V) und vier Ausgänge mit 5 V.

> **⚠️ Warnung**
>
> **Diese Platine nicht mehr nachbauen, bitte die aktuelle Version nehmen: [Max](../Max/README.md#deutsch).** Bei der Fassung V2.6 sind die Wärmepads der Spannungsregler schlecht an die Massefläche angebunden. Laut Rechnung können die Regler unter Last zu heiß werden. Das ist gerechnet, nicht gemessen.
>
> **Eingestellt, ersetzt durch die [Max](../Max/README.md#deutsch).** Diese Variante wird nicht weiterentwickelt. Die Dateien bleiben zum Nachschlagen online; für neue Nachbauten werden sie nicht empfohlen.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V2.6/README.md#deutsch">V2.6</a></td><td align="center">12.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"> <img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V2.6/schematic/">Schaltplan</a> · <a href="V2.6/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V2.6/firmware/README.md#deutsch">Firmware</a></td></tr>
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

<img src="../images/LED-Controller-Max-Eco_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Max Eco V2.6" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*Fassung V2.6 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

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
| Abschaltbare Status-LEDs <sub><sup>*9</sup></sub> | ✅ |
| Stromversorgung 12–24 V <sub><sup>*10</sup></sub> | ✅ |
| Onboard-USB-C-Anschluss <sub><sup>*11</sup></sub> | ✅ |

Nicht vorhanden: Datenausgänge gegen Überspannung geschützt · Bluetooth (\*12) · LAN / PoE · Thread · Funk 433 / 868 MHz · DMX512 · Infrarot-Sender · Relaisausgang · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *12</b></summary>

<sub>*1 WLAN mit 2,4 GHz über das aufgelötete ESP32-S3-Modul.</sub><br>
<sub>*2 Acht Ausgänge, jeder mit eigener Flachsicherung (Typ Mini): Ausgänge 1 bis 4 mit der Versorgungsspannung, Ausgänge 5 bis 8 mit 5 V; die Datenleitungen werden über einen Pegelwandler getrieben.</sub><br>
<sub>*3 Zwei Messschaltungen für Strom, Spannung und Leistung: eine am Eingang, eine in der 5-V-Versorgung der Ausgänge 5 bis 8; der ESP32-S3 misst die Eingangsspannung zusätzlich über einen Spannungsteiler.</sub><br>
<sub>*4 Lüfteranschluss mit PWM-Drehzahlregelung und Drehzahlsignal.</sub><br>
<sub>*5 Buchsenleisten für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte in WLED.</sub><br>
<sub>*6 PIR-Bewegungsmelder an der Stiftleiste J11.</sub><br>
<sub>*7 BOOT-Taster, zugleich Taster für WLED, und RESET-Taster.</sub><br>
<sub>*8 Stiftleiste J11 mit I2C und einem GPIO (IO15).</sub><br>
<sub>*9 Der Schiebeschalter SW1 schaltet die Status-LEDs ein oder aus; die Firmware dimmt sie nicht.</sub><br>
<sub>*10 XT60-Anschluss und DC-Buchse für Stecker 5,5 × 2,1 mm (Mittelstift 2,0 mm laut Typenbezeichnung und Händlerdaten; die Herstellerzeichnung nennt 2,5 mm, das Maß des Schwesterteils DC-005K-5A-2.5), beide mit Verpolungsschutz.</sub><br>
<sub>*11 USB-C-Anschluss J3 zur Installation der Firmware; er versorgt die LED-Streifen nicht.</sub><br>
<sub>*12 Das ESP32-S3-Modul hat Bluetooth; WLED nutzt es nicht.</sub>

</details>

Größe der Platine: 139,7 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Lite, Max, Lite Dev, Max Dev und Max Eco Dev) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden |
|---|---|---|---|
| [V2.6](V2.6/README.md#deutsch) | 12.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Schaltplan; Bestückungsplan (folgt) |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die V2.6 ist die einzige veröffentlichte Fassung. Für diese Variante gibt es kein Gehäuse.

<a name="offene-punkte" id="offene-punkte"></a>

<details>
<summary><b>Offene Punkte</b></summary>

**Kupferflächen der 5-V-Versorgung ohne Überlappung (V2.6):** Zwischen dem Transistor Q8 und dem Messwiderstand RS2 berühren sich die Kupferflächen an zwei Stellen nur an ihren Kanten, oben und unten. In der Fertigung verschmelzen die Flächen wahrscheinlich, belegt ist das nicht. Ohne diese Verbindungen fließt der gesamte Strom der 5-V-Ausgänge über eine dünne Leiterbahn, die zu heiß werden kann. Das ist in den Fertigungsdaten gefunden und nicht an einer Platine geprüft. Der Nachfolger [Max](../Max/README.md#deutsch) hat diesen Fehler nicht.

Die offenen Punkte stehen auf der [Seite der V2.6](V2.6/README.md#deutsch).

</details>

</details>
