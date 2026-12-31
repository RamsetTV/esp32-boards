<img src="../../images/banner/usb-c-smart-plug-60-eco.jpg" width="100%" alt="USB-C Smart Plug 60 ECO">

# USB-C Smart Plug 60 ECO

*Until 2026-12-30: USB-C Guard 60 ECO.*

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The USB-C Smart Plug 60 ECO is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of a fault it switches off. It is the lower-priced variant of the [Smart Plug 60](../Smart-Plug-60/README.md) for charging and USB 2.0. It is designed for USB Power Delivery up to 20 V and 3 A (60 W).

Continuous current: 2.5 A at an ambient temperature of up to 25 °C, lying free with common cables and with Wi-Fi connected or switched off. 3 A are possible for a limited time. In the closed enclosure 2.5 A are not assured. There, at a higher ambient temperature or while the board searches for a lost Wi-Fi network, the continuous current is lower, and the temperature shutdown acts earlier. **These values are calculated with a simplified model, not measured.**

It switches, measures and switches off on overload. It is not a complete protection device; what it does not protect against is listed under [What the Smart Plug protects against](V1.2.0/README.md#what-the-smart-plug-protects-against).

A smaller successor of this board is in preparation.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

## Suitable devices

<table>
<tr>
<td align="center" valign="top"><img src="../../images/devices/phone.svg" width="36" height="36" alt="Phone"><br><sub>Phone</sub></td>
<td align="center" valign="top"><img src="../../images/devices/tablet.svg" width="36" height="36" alt="Tablet"><br><sub>Tablet</sub></td>
<td align="center" valign="top"><img src="../../images/devices/single-board.svg" width="36" height="36" alt="Single-board computer, small device"><br><sub>Single-board computer, small device</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-small.svg" width="36" height="36" alt="Small laptop"><br><sub>Small laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-small.svg" width="36" height="36" alt="Small laptop"><br><sub>Small laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-large.svg" width="36" height="36" alt="Large laptop"><br><sub>Large laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/monitor-dock.svg" width="36" height="36" alt="Monitor or dock"><br><sub>Monitor or dock</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-large.svg" width="36" height="36" alt="Large laptop"><br><sub>Large laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-gaming.svg" width="36" height="36" alt="Gaming laptop, workstation"><br><sub>Gaming laptop, workstation</sub></td>
</tr>
<tr>
<td align="center" valign="top">up to 20&nbsp;W<br><sub>9&nbsp;V, 2.22&nbsp;A</sub></td>
<td align="center" valign="top">up to 30&nbsp;W<br><sub>15&nbsp;V, 2&nbsp;A</sub></td>
<td align="center" valign="top">up to 15&nbsp;W<br><sub>5&nbsp;V, 3&nbsp;A</sub></td>
<td align="center" valign="top">up to 45&nbsp;W<br><sub>20&nbsp;V, 2.25&nbsp;A</sub></td>
<td align="center" valign="top">up to 60&nbsp;W<br><sub>20&nbsp;V, 3&nbsp;A</sub></td>
<td align="center" valign="top">up to 65&nbsp;W<br><sub>20&nbsp;V, 3.25&nbsp;A</sub></td>
<td align="center" valign="top">up to 65&nbsp;W<br><sub>20&nbsp;V, 3.25&nbsp;A</sub></td>
<td align="center" valign="top">up to 100&nbsp;W<br><sub>20&nbsp;V, 5&nbsp;A</sub></td>
<td align="center" valign="top">140 to 240&nbsp;W<br><sub>28&nbsp;V, 5&nbsp;A<br>48&nbsp;V, 5&nbsp;A</sub></td>
</tr>
<tr>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
</tr>
</table>

<sub>✅ suits · ⚠️ limited: often works, can switch off when it is warm · ❌ does not suit: the Smart Plug switches off or is not made for the voltage</sub>

<sub>The largest current on the label of the power supply decides, not the power in watts: the Smart Plug switches off above its limit, it does not reduce the current. A power supply with 9 V and 3 A (27 W), for example, counts as 3 A. The devices are typical examples. All values are calculated for 25 °C ambient temperature, not measured. Smart Plug 60 ECO: in the closed enclosure, about 2.0 A continuous.</sub>

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.2.0/README.md">V1.2.0</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.2.0/schematic/">Schematic</a> · <a href="V1.2.0/manufacturing/README.md">Manufacturing data</a> · <a href="V1.2.0/firmware/README.md">Firmware</a> · <a href="V1.2.0/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d.png" alt="3D view of the USB-C Smart Plug 60 ECO V1.2.0" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

The USB-C Smart Plug 60 ECO is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of a fault it switches off. It is the lower-priced variant of the [Smart Plug 60](../Smart-Plug-60/README.md) for charging and USB 2.0. It is designed for USB Power Delivery up to 20 V and 3 A (60 W). USB 2.0 is passed through; USB 3 and video are not supported. It belongs to the [USB-C boards](../README.md).

</details>

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

</details>

## Features

| Feature | |
|---|:---:|
| Switching the supply voltage from Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Measurement of voltage, current and power <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery passed through <sub><sup>*3</sup></sub> | ✅ |
| Power supply at the receptacle or at the plug <sub><sup>*4</sup></sub> | ✅ |
| USB 2.0 data lines passed through | ✅ |
| Overcurrent shutdown <sub><sup>*5</sup></sub> | ✅ |
| Switches off after a short circuit, in hardware <sub><sup>*6</sup></sub> | ✅ |
| Overvoltage shutdown <sub><sup>*7</sup></sub> | ✅ |
| Temperature shutdown <sub><sup>*8</sup></sub> | ✅ |
| Wi-Fi (2.4 GHz) | ✅ |
| Dimmable status LED | ✅ |
| Programming pads <sub><sup>*9</sup></sub> | ✅ |

Not available: USB 3, video, SBU lines (\*10) · Extended Power Range (EPR, 28 to 48 V) (\*11).

<details>
<summary><b>Notes *1 to *11</b></summary>

<sub>*1 Needs the firmware (ESPHome), which has not run on a board yet. Without firmware the output stays off.</sub><br>
<sub>*2 Voltage on both sides, current with its direction. The accuracy has not been measured.</sub><br>
<sub>*3 Voltage up to 20 V (PPS up to 21 V). The power supply and the device negotiate the voltage; the Smart Plug only passes the lines through.</sub><br>
<sub>*4 The receptacle and the plug can both be the side of the power supply. Only one side may carry a supply voltage when the Smart Plug switches on.</sub><br>
<sub>*5 More than 3.2 A for longer than 1 s: shutdown by the firmware.</sub><br>
<sub>*6 At 6.5 A (design value). The measuring device switches off without the program flow of the firmware; the firmware sets the limit at the start. The Smart Plug does not limit the current, it switches off; the power supply has to limit its current itself. This is not a protection against a short circuit during operation: the switching transistor can be destroyed before; see the notes on operation on the page of the revision.</sub><br>
<sub>*7 First stage at 22.5 V, second independent stage in hardware at 22.35 to 25.98 V (calculated). The shutdown disconnects the device; it does not limit voltage spikes.</sub><br>
<sub>*8 By the firmware, designed for at most 70 °C at the connectors (calculated).</sub><br>
<sub>*9 Six pads for the first installation of the firmware: GND, 3V3, EN, IO9, RX, TX.</sub><br>
<sub>*10 Variant with USB 3 and SBU lines: [Smart Plug 60](../Smart-Plug-60/README.md).</sub><br>
<sub>*11 If the devices negotiate more than 20 V (or 21 V with PPS), the Smart Plug switches off. Variant for EPR: [Smart Plug 240](../Smart-Plug-240/README.md).</sub>

</details>

## Revisions

Revision V1.2.0 is named V1.2 on the board, in the schematics and in older links; the same applies to V1.0.0 and V1.1.0.

| Revision | Date | Status | Changes and available files |
|---|---|---|---|
| [V1.0.0](V1.0.0/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | first revision; the shell tabs of the receptacle J1 must be soldered by hand; replaced by V1.1.0 |
| [V1.1.0](V1.1.0/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | solder paste on the shell tabs of the receptacle, watchdog in the firmware; replaced by V1.2.0 |
| [**V1.2.0**](V1.2.0/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | larger distance between guide holes and copper at the receptacle J1; solder paste on the shell tabs of the receptacle, watchdog in the firmware; manufacturing data for JLCPCB and for other manufacturers, assembly drawing, schematic; firmware image and ESPHome configuration; enclosure (3D-printed, design) |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder contains an ESPHome configuration, for which the GNU General Public License version 3 (GPLv3) applies; it has its own `LICENSE` file.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# USB-C Smart Plug 60 ECO

*Bis zum 30.12.2026: USB-C Guard 60 ECO.*

Der USB-C Smart Plug 60 ECO ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Im Fehlerfall schaltet er ab. Er ist die günstigere Variante des [Smart Plug 60](../Smart-Plug-60/README.md#deutsch) zum Laden und für USB 2.0. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt.

Dauerstrom: 2,5 A bei einer Umgebungstemperatur bis 25 °C, frei liegend mit üblichen Kabeln und mit verbundenem oder abgeschaltetem WLAN. 3 A sind zeitweise möglich. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert. Dort, bei höherer Umgebungstemperatur oder während die Platine ein verlorenes WLAN sucht, ist der Dauerstrom niedriger, und die Temperaturabschaltung greift früher. **Diese Werte sind mit einem vereinfachten Modell gerechnet, nicht gemessen.**

Er schaltet, misst und schaltet bei Überlast ab. Ein vollständiger Schutz ist er nicht; wovor er nicht schützt, steht unter [Wovor der Smart Plug schützt](V1.2.0/README.md#wovor-der-smart-plug-schützt).

Ein kleinerer Nachfolger dieser Platine ist in Arbeit.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

## Geeignete Geräte

<table>
<tr>
<td align="center" valign="top"><img src="../../images/devices/phone.svg" width="36" height="36" alt="Smartphone"><br><sub>Smartphone</sub></td>
<td align="center" valign="top"><img src="../../images/devices/tablet.svg" width="36" height="36" alt="Tablet"><br><sub>Tablet</sub></td>
<td align="center" valign="top"><img src="../../images/devices/single-board.svg" width="36" height="36" alt="Einplatinenrechner, kleines Gerät"><br><sub>Einplatinenrechner, kleines Gerät</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-small.svg" width="36" height="36" alt="Kleiner Laptop"><br><sub>Kleiner Laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-small.svg" width="36" height="36" alt="Kleiner Laptop"><br><sub>Kleiner Laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-large.svg" width="36" height="36" alt="Großer Laptop"><br><sub>Großer Laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/monitor-dock.svg" width="36" height="36" alt="Monitor oder Dock"><br><sub>Monitor oder Dock</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-large.svg" width="36" height="36" alt="Großer Laptop"><br><sub>Großer Laptop</sub></td>
<td align="center" valign="top"><img src="../../images/devices/laptop-gaming.svg" width="36" height="36" alt="Gaming-Laptop, Workstation"><br><sub>Gaming-Laptop, Workstation</sub></td>
</tr>
<tr>
<td align="center" valign="top">bis 20&nbsp;W<br><sub>9&nbsp;V, 2,22&nbsp;A</sub></td>
<td align="center" valign="top">bis 30&nbsp;W<br><sub>15&nbsp;V, 2&nbsp;A</sub></td>
<td align="center" valign="top">bis 15&nbsp;W<br><sub>5&nbsp;V, 3&nbsp;A</sub></td>
<td align="center" valign="top">bis 45&nbsp;W<br><sub>20&nbsp;V, 2,25&nbsp;A</sub></td>
<td align="center" valign="top">bis 60&nbsp;W<br><sub>20&nbsp;V, 3&nbsp;A</sub></td>
<td align="center" valign="top">bis 65&nbsp;W<br><sub>20&nbsp;V, 3,25&nbsp;A</sub></td>
<td align="center" valign="top">bis 65&nbsp;W<br><sub>20&nbsp;V, 3,25&nbsp;A</sub></td>
<td align="center" valign="top">bis 100&nbsp;W<br><sub>20&nbsp;V, 5&nbsp;A</sub></td>
<td align="center" valign="top">140 bis 240&nbsp;W<br><sub>28&nbsp;V, 5&nbsp;A<br>48&nbsp;V, 5&nbsp;A</sub></td>
</tr>
<tr>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
<td align="center" valign="top">❌</td>
</tr>
</table>

<sub>✅ geeignet · ⚠️ eingeschränkt: funktioniert oft, kann bei Wärme abschalten · ❌ nicht geeignet: Der Smart Plug schaltet ab oder ist nicht für die Spannung ausgelegt</sub>

<sub>Entscheidend ist der größte Strom auf dem Netzteil, nicht die Leistung in Watt: Über seiner Grenze schaltet der Smart Plug ab, er verringert den Strom nicht. Ein Netzteil mit 9 V und 3 A (27 W) zählt zum Beispiel als 3 A. Die Geräte sind typische Beispiele. Alle Werte sind für 25 °C Umgebungstemperatur gerechnet, nicht gemessen. Smart Plug 60 ECO: im geschlossenen Gehäuse, etwa 2,0 A Dauerstrom.</sub>

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.2.0/README.md#deutsch">V1.2.0</a></td><td align="center">27.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.2.0/schematic/">Schaltplan</a> · <a href="V1.2.0/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.2.0/firmware/README.md#deutsch">Firmware</a> · <a href="V1.2.0/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/USB-C-Smart-Plug-60-ECO_V1.2.0_3d.png" alt="3D-Ansicht des USB-C Smart Plug 60 ECO V1.2.0" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Der USB-C Smart Plug 60 ECO ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Im Fehlerfall schaltet er ab. Er ist die günstigere Variante des [Smart Plug 60](../Smart-Plug-60/README.md#deutsch) zum Laden und für USB 2.0. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt. USB 2.0 wird durchgeleitet; USB 3 und Bildübertragung werden nicht unterstützt. Er gehört zu den [USB-C-Platinen](../README.md#deutsch).

</details>

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| Schalten der Versorgungsspannung aus Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery wird durchgeleitet <sub><sup>*3</sup></sub> | ✅ |
| Netzteil an der Buchse oder am Stecker <sub><sup>*4</sup></sub> | ✅ |
| USB-2.0-Datenleitungen werden durchgeleitet | ✅ |
| Überstromabschaltung <sub><sup>*5</sup></sub> | ✅ |
| Schaltet nach einem Kurzschluss ab, in Hardware <sub><sup>*6</sup></sub> | ✅ |
| Überspannungsabschaltung <sub><sup>*7</sup></sub> | ✅ |
| Temperaturabschaltung <sub><sup>*8</sup></sub> | ✅ |
| WLAN (2,4 GHz) | ✅ |
| Dimmbare Status-LED | ✅ |
| Programmierflächen <sub><sup>*9</sup></sub> | ✅ |

Nicht vorhanden: USB 3, Bildübertragung, SBU-Leitungen (\*10) · Erweiterter Leistungsbereich (EPR, 28 bis 48 V) (\*11).

<details>
<summary><b>Anmerkungen *1 bis *11</b></summary>

<sub>*1 Braucht die Firmware (ESPHome), die noch auf keiner Platine lief. Ohne Firmware bleibt der Ausgang aus.</sub><br>
<sub>*2 Spannung auf beiden Seiten, Strom mit Richtung. Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*3 Spannung bis 20 V (PPS bis 21 V). Netzteil und Gerät handeln die Spannung aus; der Smart Plug leitet die Leitungen nur durch.</sub><br>
<sub>*4 Sowohl die Buchse als auch der Stecker kann die Seite des Netzteils sein. Beim Einschalten darf nur eine Seite eine Versorgungsspannung führen.</sub><br>
<sub>*5 Mehr als 3,2 A länger als 1 s: Abschaltung durch die Firmware.</sub><br>
<sub>*6 Bei 6,5 A (Entwurfswert). Der Messbaustein schaltet ohne den Programmablauf der Firmware ab; die Firmware stellt den Grenzwert beim Start ein. Der Smart Plug begrenzt den Strom nicht, er schaltet ab; das Netzteil muss seinen Strom selbst begrenzen. Das ist kein Schutz gegen einen Kurzschluss im Betrieb: Der Schalttransistor kann vorher zerstört werden; siehe die Hinweise zum Betrieb auf der Seite der Fassung.</sub><br>
<sub>*7 Erste Stufe bei 22,5 V, zweite unabhängige Stufe in Hardware bei 22,35 bis 25,98 V (gerechnet). Die Abschaltung trennt das Gerät; sie begrenzt keine Spannungsspitzen.</sub><br>
<sub>*8 Durch die Firmware, ausgelegt auf höchstens 70 °C an den Steckverbindern (gerechnet).</sub><br>
<sub>*9 Sechs Flächen für die erste Installation der Firmware: GND, 3V3, EN, IO9, RX, TX.</sub><br>
<sub>*10 Variante mit USB-3- und SBU-Leitungen: [Smart Plug 60](../Smart-Plug-60/README.md#deutsch).</sub><br>
<sub>*11 Handeln die Geräte mehr als 20 V (bei PPS 21 V) aus, schaltet der Smart Plug ab. Variante für EPR: [Smart Plug 240](../Smart-Plug-240/README.md#deutsch).</sub>

</details>

## Fassungen

Die Fassung V1.2.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V1.2 bezeichnet; das gilt entsprechend für die Fassungen V1.0.0 und V1.1.0.

| Fassung | Datum | Status | Änderungen und vorhandene Dateien |
|---|---|---|---|
| [V1.0.0](V1.0.0/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | erste Fassung; die Laschen der Buchse J1 müssen von Hand gelötet werden; ersetzt durch die V1.1.0 |
| [V1.1.0](V1.1.0/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Lotpaste an den Laschen der Buchse, Watchdog in der Firmware; ersetzt durch die V1.2.0 |
| [**V1.2.0**](V1.2.0/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | mehr Abstand zwischen Führungslöchern und Kupfer an der Buchse J1; Lotpaste an den Laschen der Buchse, Watchdog in der Firmware; Fertigungsdaten für JLCPCB und für andere Fertiger, Bestückungsplan, Schaltplan; Firmware-Image und ESPHome-Konfiguration; Gehäuse (3D-Druck, Entwurf) |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

## Lizenz

Die Dateien dieser Platine stehen unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` enthält eine ESPHome-Konfiguration, für die die GNU General Public License Version 3 (GPLv3) gilt; er hat eine eigene Datei `LICENSE`.

</details>
