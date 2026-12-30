<img src="../../images/banner/usb-c-smart-plug-240.jpg" width="100%" alt="USB-C Smart Plug 240">

# USB-C Smart Plug 240

*Until 2026-12-30: USB-C Guard 240.*

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The USB-C Smart Plug 240 is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of a fault it switches off. It is designed for USB Power Delivery up to 48 V and 5 A (240 W), the Extended Power Range (EPR). The USB data lines including the USB 3 pairs are passed through.

**As delivered up to 20 V and 5 A.** Above 22.5 V the output switches off (firmware 1.1.1). More than 20 V, up to 48 V, is possible with the setting "Allow more than 20 V", at own risk: a voltage change under load can destroy the switching transistor (calculated, not measured). A revision with a changed board is in preparation.

**A fan is required for the full current:** 30 × 30 mm, 5 V, with three wires (5 V, GND, speed signal), for example Sunon MF30060V1-1000U-G99, see [Heatsinks and fan](V1.2.1/README.md#heatsinks-and-fan). Without a turning fan the output switches off above 2.4 A.

It switches, measures and switches off on overload. It is not a complete protection device; what it does not protect against is listed under [What the Smart Plug protects against](V1.2.1/README.md#what-the-smart-plug-protects-against).

The board with its seven heatsinks and its fan is designed for a continuous current of 5 A. **Until both connectors have been measured on a real board, the firmware permits 5 A continuously only under favourable conditions.** It keeps the connectors below 70 °C even if the connected device or power supply takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, see [Continuous current](V1.2.1/README.md#continuous-current). The limit may only be raised by a firmware update after both connectors have been measured on the first board; 5 A up to about 35 °C are expected then. If the fan stands still or is not connected, the output switches off earlier, at roughly 2.4 A at 25 °C (estimate). All values are calculated with assumptions about the contacts and the air flow, not measured.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

> [!CAUTION]
> - **Switching on above 5 V:** a short circuit, an overload or large capacitors at the output can overload the switching transistor. It can then conduct permanently, and the Smart Plug no longer switches off (calculated, not measured). As delivered, the output therefore switches on only at 5 V (firmware 1.1.1). The setting "Switch on only at 5 V" can be turned off; the risk described here then applies. A revision with a changed board is in preparation. [Details](V1.2.1/README.md#notes-on-operation)
> - **Voltage change to 28 V or 48 V while the output is on:** under load or with large capacitors at the output it can overload the switching transistor in the same way (calculated, not measured). As delivered, the output therefore switches off above 22.5 V, and the board works up to 20 V and 5 A. More than 20 V only with the setting "Allow more than 20 V" and at own risk. The first change of the voltage is not fully covered; a power supply with at most 20 V avoids it. [Details](V1.2.1/README.md#notes-on-operation)
>
> **Unplugging:** at voltages up to 48 V it is recommended to switch the Smart Plug off in Home Assistant before unplugging. The contacts are then separated without load current, which reduces their wear. The Smart Plug can nevertheless be unplugged at any time, like any other USB-C connection.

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
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
</tr>
</table>

<sub>✅ suits · ⚠️ limited: often works, can switch off when it is warm · ❌ does not suit: the Smart Plug switches off or is not made for the voltage</sub>

<sub>The largest current on the label of the power supply decides, not the power in watts: the Smart Plug switches off above its limit, it does not reduce the current. A power supply with 9 V and 3 A (27 W), for example, counts as 3 A. The devices are typical examples. All values are calculated for 25 °C ambient temperature, not measured. Smart Plug 240: with the heatsinks and the running fan. Devices for 28 V or 48 V need the setting "Allow more than 20 V", at own risk.</sub>

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.2.1/README.md">V1.2.1</a></td><td align="center">2026‑12‑30</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.2.1/schematic/">Schematic</a> · <a href="V1.2.1/manufacturing/README.md">Manufacturing data</a> · <a href="V1.2.1/firmware/README.md">Firmware</a> · <a href="V1.2.1/enclosure/README.md">Enclosure</a></td></tr>
</table>

<img src="../images/USB-C-Smart-Plug-240_V1.2.1_3d.png" alt="3D view of the USB-C Smart Plug 240 V1.2.1" width="640">

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

The USB-C Smart Plug 240 is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of a fault it switches off. It is designed for USB Power Delivery up to 48 V and 5 A (240 W), the Extended Power Range (EPR). The USB data lines including the USB 3 pairs are passed through. The board needs seven small heatsinks and a fan, all stock parts. It belongs to the [USB-C boards](../README.md).

The board with its seven heatsinks and its fan is designed for a continuous current of 5 A. **Until both connectors have been measured on a real board, the firmware permits 5 A continuously only under favourable conditions.** It keeps the connectors below 70 °C even if the connected device or power supply takes no heat from the contacts. According to the calculation at least 4.5 A are possible at 25 °C and 3.9 A at 35 °C ambient temperature with the fan running, see [Continuous current](V1.2.1/README.md#continuous-current). The limit may only be raised by a firmware update after both connectors have been measured on the first board; 5 A up to about 35 °C are expected then. If the fan stands still or is not connected, the output switches off earlier, at roughly 2.4 A at 25 °C (estimate). All values are calculated with assumptions about the contacts and the air flow, not measured. The board is not intended for operation without the heatsinks. More than 3 A also requires a USB-C cable rated for 5 A (with an e-marker).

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
| Extended Power Range (EPR, up to 48 V) <sub><sup>*3</sup></sub> | ⚠️ |
| Power supply at the receptacle or at the plug <sub><sup>*4</sup></sub> | ✅ |
| USB 2.0 data lines passed through | ✅ |
| USB 3 and SBU lines passed through <sub><sup>*5</sup></sub> | ✅ |
| Overcurrent shutdown <sub><sup>*6</sup></sub> | ✅ |
| Short-circuit shutdown in hardware <sub><sup>*7</sup></sub> | ✅ |
| Overvoltage shutdown <sub><sup>*8</sup></sub> | ✅ |
| Temperature shutdown <sub><sup>*9</sup></sub> | ✅ |
| Wi-Fi (2.4 GHz) | ✅ |
| Dimmable status LED | ✅ |
| Programming pads <sub><sup>*10</sup></sub> | ✅ |

<details>
<summary><b>Notes *1 to *10</b></summary>

<sub>*1 Needs the firmware (ESPHome), which has not run on a board yet. Without firmware the output stays off.</sub><br>
<sub>*2 Voltage on both sides, current with its direction. The accuracy has not been measured.</sub><br>
<sub>*3 As delivered up to 20 V; up to 48 V (EPR) with the setting "Allow more than 20 V", at own risk. The power supply and the device negotiate the voltage; the Smart Plug only passes the lines through.</sub><br>
<sub>*4 The receptacle and the plug can both be the side of the power supply. Only one side may carry a supply voltage when the Smart Plug switches on.</sub><br>
<sub>*5 Design target 5 Gbit/s (USB 3.2 Gen 1). The data rate has not been measured.</sub><br>
<sub>*6 More than 5.15 A for longer than 1 s: shutdown by the firmware.</sub><br>
<sub>*7 At 8 A (design value). The measuring device switches off without the program flow of the firmware; the firmware sets the limit at the start. The Smart Plug does not limit the current, it switches off; the power supply has to limit its current itself.</sub><br>
<sub>*8 First stage at 22.5 V as delivered, with the setting "Allow more than 20 V" at 52.0 V, second independent stage in hardware at 52.35 to 56.04 V (calculated). The shutdown disconnects the device; it does not limit voltage spikes.</sub><br>
<sub>*9 By the firmware at an estimated connector temperature of 70 °C, with one sensor at each connector (calculated).</sub><br>
<sub>*10 Six pads for the first installation of the firmware: GND, 3V3, EN, IO9, RX, TX.</sub>

</details>

## Revisions

Revision V1.2.0 is named V1.2 on the board, in the schematics and in older links; the same applies to V1.0.0 and V1.1.0.

| Revision | Date | Status | Changes and available files |
|---|---|---|---|
| [V1.0.0](V1.0.0/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | first revision, needs a milled heatsink; replaced by V1.1.0 |
| [V1.1.0](V1.1.0/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | seven stock heatsinks and a fan instead of the milled heatsink, digital temperature sensors at both connectors, enclosure with an air duct; replaced by V1.2.0 |
| [V1.2.0](V1.2.0/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | distances at four vias, copper areas of the supply voltage and print on pads corrected; seven stock heatsinks and a fan instead of the milled heatsink, digital temperature sensors at both connectors, flat enclosure with a fan of 30 mm (since 2026-12-30); manufacturing data for JLCPCB and for other manufacturers, assembly drawing, schematic; firmware image and ESPHome configuration; replaced by V1.2.1 |
| [**V1.2.1**](V1.2.1/README.md) | 2026‑12‑30 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | new name on the board, in the manufacturing data and in the schematic; capacitor C21 connected directly to the voltage monitor U5; circuit, parts, enclosure and firmware as in V1.2.0 |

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

# USB-C Smart Plug 240

*Bis zum 30.12.2026: USB-C Guard 240.*

Der USB-C Smart Plug 240 ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Im Fehlerfall schaltet er ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet.

**Im Lieferzustand bis 20 V und 5 A.** Über 22,5 V schaltet der Ausgang ab (Firmware 1.1.1). Mehr als 20 V, bis 48 V, sind mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) möglich, auf eigenes Risiko: Ein Spannungssprung unter Last kann den Schalttransistor zerstören (gerechnet, nicht gemessen). Eine Fassung mit geänderter Platine ist in Arbeit.

**Für den vollen Strom ist ein Lüfter nötig:** 30 × 30 mm, 5 V, mit drei Drähten (5 V, GND, Drehzahlsignal), zum Beispiel Sunon MF30060V1-1000U-G99, siehe [Kühlkörper und Lüfter](V1.2.1/README.md#kühlkörper-und-lüfter). Ohne laufenden Lüfter schaltet der Ausgang über 2,4 A ab.

Er schaltet, misst und schaltet bei Überlast ab. Ein vollständiger Schutz ist er nicht; wovor er nicht schützt, steht unter [Wovor der Smart Plug schützt](V1.2.1/README.md#wovor-der-smart-plug-schützt).

Die Platine ist mit ihren sieben Kühlkörpern und ihrem Lüfter für einen Dauerstrom von 5 A ausgelegt. **Bis beide Steckverbinder an einer echten Platine gemessen sind, lässt die Firmware 5 A dauernd nur unter günstigen Bedingungen zu.** Die Steckverbinder bleiben auch dann unter 70 °C, wenn das angeschlossene Gerät oder Netzteil den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, siehe [Dauerstrom](V1.2.1/README.md#dauerstrom). Die Grenze darf erst durch ein Firmware-Update angehoben werden, nachdem beide Steckverbinder am ersten Aufbau gemessen sind; erwartet werden dann 5 A bis etwa 35 °C. Steht der Lüfter still oder ist er nicht angeschlossen, schaltet der Ausgang früher ab, bei 25 °C grob geschätzt bei 2,4 A.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

> [!CAUTION]
> - **Einschalten über 5 V:** Ein Kurzschluss, eine Überlast oder große Kondensatoren am Ausgang können den Schalttransistor überlasten. Er kann danach dauerhaft leiten, und der Smart Plug schaltet nicht mehr ab (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb nur bei 5 V ein (Firmware 1.1.1). Die Einstellung „Switch on only at 5 V“ (nur bei 5 V einschalten) lässt sich ausschalten, dann gilt das hier beschriebene Risiko. Eine Fassung mit geänderter Platine ist in Arbeit. [Einzelheiten](V1.2.1/README.md#hinweise-zum-betrieb)
> - **Spannungssprung auf 28 V oder 48 V bei eingeschaltetem Ausgang:** Unter Last oder mit großen Kondensatoren am Ausgang kann er den Schalttransistor ebenso überlasten (gerechnet, nicht gemessen). Im Lieferzustand schaltet der Ausgang deshalb über 22,5 V ab, und die Platine arbeitet bis 20 V und 5 A. Mehr als 20 V nur mit der Einstellung „Allow more than 20 V“ (mehr als 20 V erlauben) und auf eigenes Risiko. Der erste Spannungssprung ist nicht vollständig abgedeckt; ein Netzteil mit höchstens 20 V vermeidet ihn. [Einzelheiten](V1.2.1/README.md#hinweise-zum-betrieb)
>
> **Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Smart Plug vor dem Abziehen in Home Assistant auszuschalten. Die Kontakte werden dann ohne Laststrom getrennt; das schont sie. Der Smart Plug kann trotzdem jederzeit abgezogen werden, wie jede andere USB-C-Verbindung.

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
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">✅</td>
<td align="center" valign="top">⚠️</td>
<td align="center" valign="top">⚠️</td>
</tr>
</table>

<sub>✅ geeignet · ⚠️ eingeschränkt: funktioniert oft, kann bei Wärme abschalten · ❌ nicht geeignet: Der Smart Plug schaltet ab oder ist nicht für die Spannung ausgelegt</sub>

<sub>Entscheidend ist der größte Strom auf dem Netzteil, nicht die Leistung in Watt: Über seiner Grenze schaltet der Smart Plug ab, er verringert den Strom nicht. Ein Netzteil mit 9 V und 3 A (27 W) zählt zum Beispiel als 3 A. Die Geräte sind typische Beispiele. Alle Werte sind für 25 °C Umgebungstemperatur gerechnet, nicht gemessen. Smart Plug 240: mit den Kühlkörpern und laufendem Lüfter. Geräte für 28 V oder 48 V brauchen die Einstellung „Allow more than 20 V“, auf eigenes Risiko.</sub>

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.2.1/README.md#deutsch">V1.2.1</a></td><td align="center">30.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.2.1/schematic/">Schaltplan</a> · <a href="V1.2.1/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.2.1/firmware/README.md#deutsch">Firmware</a> · <a href="V1.2.1/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
</table>

<img src="../images/USB-C-Smart-Plug-240_V1.2.1_3d.png" alt="3D-Ansicht des USB-C Smart Plug 240 V1.2.1" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Der USB-C Smart Plug 240 ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Im Fehlerfall schaltet er ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet. Die Platine braucht sieben kleine Kühlkörper und einen Lüfter, alles handelsübliche Teile. Der Smart Plug gehört zu den [USB-C-Platinen](../README.md#deutsch).

Die Platine ist mit ihren sieben Kühlkörpern und ihrem Lüfter für einen Dauerstrom von 5 A ausgelegt. **Bis beide Steckverbinder an einer echten Platine gemessen sind, lässt die Firmware 5 A dauernd nur unter günstigen Bedingungen zu.** Die Steckverbinder bleiben auch dann unter 70 °C, wenn das angeschlossene Gerät oder Netzteil den Kontakten keine Wärme abnimmt. Nach der Rechnung sind mit laufendem Lüfter bei 25 °C Umgebungstemperatur mindestens 4,5 A und bei 35 °C mindestens 3,9 A möglich, siehe [Dauerstrom](V1.2.1/README.md#dauerstrom). Die Grenze darf erst durch ein Firmware-Update angehoben werden, nachdem beide Steckverbinder am ersten Aufbau gemessen sind; erwartet werden dann 5 A bis etwa 35 °C. Steht der Lüfter still oder ist er nicht angeschlossen, schaltet der Ausgang früher ab, bei 25 °C grob geschätzt bei 2,4 A. Alle Werte sind mit Annahmen zu den Kontakten und zum Luftstrom gerechnet, nicht gemessen. Die Platine ist nicht für den Betrieb ohne die Kühlkörper vorgesehen. Mehr als 3 A erfordern außerdem ein USB-C-Kabel für 5 A (mit E-Marker).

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
| Erweiterter Leistungsbereich (EPR, bis 48 V) <sub><sup>*3</sup></sub> | ⚠️ |
| Netzteil an der Buchse oder am Stecker <sub><sup>*4</sup></sub> | ✅ |
| USB-2.0-Datenleitungen werden durchgeleitet | ✅ |
| USB-3- und SBU-Leitungen werden durchgeleitet <sub><sup>*5</sup></sub> | ✅ |
| Überstromabschaltung <sub><sup>*6</sup></sub> | ✅ |
| Kurzschlussabschaltung in Hardware <sub><sup>*7</sup></sub> | ✅ |
| Überspannungsabschaltung <sub><sup>*8</sup></sub> | ✅ |
| Temperaturabschaltung <sub><sup>*9</sup></sub> | ✅ |
| WLAN (2,4 GHz) | ✅ |
| Dimmbare Status-LED | ✅ |
| Programmierflächen <sub><sup>*10</sup></sub> | ✅ |

<details>
<summary><b>Anmerkungen *1 bis *10</b></summary>

<sub>*1 Braucht die Firmware (ESPHome), die noch auf keiner Platine lief. Ohne Firmware bleibt der Ausgang aus.</sub><br>
<sub>*2 Spannung auf beiden Seiten, Strom mit Richtung. Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*3 Im Lieferzustand bis 20 V; bis 48 V (EPR) mit der Einstellung „Allow more than 20 V“, auf eigenes Risiko. Netzteil und Gerät handeln die Spannung aus; der Smart Plug leitet die Leitungen nur durch.</sub><br>
<sub>*4 Sowohl die Buchse als auch der Stecker kann die Seite des Netzteils sein. Beim Einschalten darf nur eine Seite eine Versorgungsspannung führen.</sub><br>
<sub>*5 Entwurfsziel 5 Gbit/s (USB 3.2 Gen 1). Die Datenrate ist nicht gemessen.</sub><br>
<sub>*6 Mehr als 5,15 A länger als 1 s: Abschaltung durch die Firmware.</sub><br>
<sub>*7 Bei 8 A (Entwurfswert). Der Messbaustein schaltet ohne den Programmablauf der Firmware ab; die Firmware stellt den Grenzwert beim Start ein. Der Smart Plug begrenzt den Strom nicht, er schaltet ab; das Netzteil muss seinen Strom selbst begrenzen.</sub><br>
<sub>*8 Erste Stufe im Lieferzustand bei 22,5 V, mit der Einstellung „Allow more than 20 V“ bei 52,0 V, zweite unabhängige Stufe in Hardware bei 52,35 bis 56,04 V (gerechnet). Die Abschaltung trennt das Gerät; sie begrenzt keine Spannungsspitzen.</sub><br>
<sub>*9 Durch die Firmware bei einer geschätzten Temperatur der Steckverbinder von 70 °C, mit je einem Fühler an beiden Steckverbindern (gerechnet).</sub><br>
<sub>*10 Sechs Flächen für die erste Installation der Firmware: GND, 3V3, EN, IO9, RX, TX.</sub>

</details>

## Fassungen

Die Fassung V1.2.0 ist auf der Platine, in den Schaltplänen und in älteren Links als V1.2 bezeichnet; das gilt entsprechend für die Fassungen V1.0.0 und V1.1.0.

| Fassung | Datum | Status | Änderungen und vorhandene Dateien |
|---|---|---|---|
| [V1.0.0](V1.0.0/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | erste Fassung, braucht einen gefrästen Kühlkörper; ersetzt durch die V1.1.0 |
| [V1.1.0](V1.1.0/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | sieben handelsübliche Kühlkörper und ein Lüfter statt des gefrästen Kühlkörpers, digitale Temperaturfühler an beiden Steckverbindern, Gehäuse mit Luftkanal; ersetzt durch die V1.2.0 |
| [V1.2.0](V1.2.0/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Abstände an vier Vias, Kupferflächen der Versorgungsspannung und Aufdruck auf Pads berichtigt; sieben handelsübliche Kühlkörper und ein Lüfter statt des gefrästen Kühlkörpers, digitale Temperaturfühler an beiden Steckverbindern, flaches Gehäuse mit einem Lüfter von 30 mm (seit 30.12.2026); Fertigungsdaten für JLCPCB und für andere Fertiger, Bestückungsplan, Schaltplan; Firmware-Image und ESPHome-Konfiguration; ersetzt durch die V1.2.1 |
| [**V1.2.1**](V1.2.1/README.md#deutsch) | 30.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | neuer Name auf der Platine, in den Fertigungsdaten und im Schaltplan; Kondensator C21 direkt an der Spannungsüberwachung U5 angeschlossen; Schaltung, Bauteile, Gehäuse und Firmware wie bei der V1.2.0 |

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
