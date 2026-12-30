<img src="../images/banner/usb-c.jpg" width="100%" alt="USB-C">

# USB-C

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains boards for USB-C power supplies that are controlled from Home Assistant: the USB-C Smart Plug, which switches and monitors one connection, and the Smart Hub, which distributes the power of one power supply to four ports.

> [!WARNING]
> **Prototypes, work in progress.** All five boards have the status design. All currents, temperatures and shutdown thresholds on these pages are calculated and have not been measured. This also applies to the 5 A of the Smart Plug 100 and the Smart Plug 240 and to the 2.3 A per port of the Smart Hub.

## Boards

The number in the name of a Smart Plug is the power class in watts.

<table>
<tr>
<td width="50%" valign="top">
<a href="Smart-Plug-60-ECO/"><img src="../images/tiles/usb-c-smart-plug-60-eco.jpg" width="100%" alt="3D: Smart Plug 60 ECO"></a><br>
<b><a href="Smart-Plug-60-ECO/">Smart Plug 60 ECO</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Up to 20 V and 3 A, charging and USB 2.0, 74 × 18 mm; the lower-priced variant<br>
<sub>Newest revision: V1.2.0</sub>
</td>
<td width="50%" valign="top">
<a href="Smart-Plug-60/"><img src="../images/tiles/usb-c-smart-plug-60.jpg" width="100%" alt="3D: Smart Plug 60"></a><br>
<b><a href="Smart-Plug-60/">Smart Plug 60</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Up to 20 V and 3 A, USB 3 lines passed through, 54 × 16 mm; the smallest board of the family<br>
<sub>Newest revision: V1.2.0</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Smart-Plug-100/"><img src="../images/tiles/usb-c-smart-plug-100.jpg" width="100%" alt="3D: Smart Plug 100"></a><br>
<b><a href="Smart-Plug-100/">Smart Plug 100</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Up to 20 V and 5 A, USB 3 lines passed through, 80 × 30 mm, with seven small heatsinks and a fan<br>
<sub>Newest revision: V1.2.1</sub>
</td>
<td width="50%" valign="top">
<a href="Smart-Plug-240/"><img src="../images/tiles/usb-c-smart-plug-240.jpg" width="100%" alt="3D: Smart Plug 240"></a><br>
<b><a href="Smart-Plug-240/">Smart Plug 240</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
As delivered up to 20 V and 5 A, designed for up to 48 V, USB 3 lines passed through, 80 × 30 mm, with seven small heatsinks and a fan<br>
<sub>Newest revision: V1.2.1</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Smart-Hub/"><img src="../images/tiles/usb-c-smart-hub.jpg" width="100%" alt="3D: Smart Hub"></a><br>
<b><a href="Smart-Hub/">Smart Hub</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Hub with four USB-C ports (5 V), supplied by one USB-C power supply (up to 20 V), USB 3.2 Gen 1 for a computer, 100 × 100 mm, with a fan<br>
<sub>Newest revision: V1.0.0</sub>
</td>
<td width="50%" valign="top">
</td>
</tr>
</table>

<details>
<summary><b>Revisions and available files of each variant</b></summary>

A USB-C Smart Plug is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of overcurrent, short circuit, overvoltage or overheating it switches off. It is not a complete protection device; the page of each board lists what it does not protect against. Until 2026-12-30 these boards were called USB-C Guard. USB Power Delivery and the USB data lines are passed through. The firmware is ESPHome; it is built and simulated on a computer, but it has not run on a board yet.

The Smart Hub is a USB-C hub with four ports. It distributes the power of one USB-C power supply to these ports. Every port is switched on and off from Home Assistant, and voltage, current and power are measured for each port. In addition, the Smart Hub works as a USB 3.2 Gen 1 hub for a computer. Its firmware is also ESPHome; it is built and simulated on a computer, but it has not run on a board yet.

| Board | Short description | State |
|---|---|---|
| [Smart Plug 60 ECO](Smart-Plug-60-ECO/) | up to 20 V and 3 A, charging and USB 2.0, 74 × 18 mm; the lower-priced variant; a smaller successor is in preparation | Revision V1.2.0 with the status design. |
| [Smart Plug 60](Smart-Plug-60/) | up to 20 V and 3 A, USB 3 lines passed through, 54 × 16 mm; the smallest board of the family; a smaller successor is in preparation | Revision V1.2.0 with the status design. |
| [Smart Plug 100](Smart-Plug-100/) | up to 20 V and 5 A, USB 3 lines passed through, 80 × 30 mm, with seven small heatsinks and a fan | Revision V1.2.1 with the status design. |
| [Smart Plug 240](Smart-Plug-240/) | as delivered up to 20 V and 5 A, designed for up to 48 V, USB 3 lines passed through, 80 × 30 mm, with seven small heatsinks and a fan | Revision V1.2.1 with the status design. |
| [Smart Hub](Smart-Hub/) | hub with four USB-C ports (5 V), supplied by one USB-C power supply (up to 20 V), USB 3.2 Gen 1 for a computer, 100 × 100 mm, with a fan | Revision V1.0.0 with the status design. |

</details>

## Which device suits which Smart Plug

| | Device, largest power | Label of the power supply | Smart Plug 60 ECO | Smart Plug 60 | Smart Plug 100 | Smart Plug 240 |
|:---:|---|:---:|:---:|:---:|:---:|:---:|
| <img src="../images/devices/phone.svg" width="36" height="36" alt="Phone"> | **Phone**<br>up to 20&nbsp;W | 9&nbsp;V, 2.22&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/tablet.svg" width="36" height="36" alt="Tablet"> | **Tablet**<br>up to 30&nbsp;W | 15&nbsp;V, 2&nbsp;A | ✅ | ✅ | ✅ | ✅ |
| <img src="../images/devices/single-board.svg" width="36" height="36" alt="Single-board computer, small device"> | **Single-board computer, small device**<br>up to 15&nbsp;W | 5&nbsp;V, 3&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-small.svg" width="36" height="36" alt="Small laptop"> | **Small laptop**<br>up to 45&nbsp;W | 20&nbsp;V, 2.25&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-small.svg" width="36" height="36" alt="Small laptop"> | **Small laptop**<br>up to 60&nbsp;W | 20&nbsp;V, 3&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-large.svg" width="36" height="36" alt="Large laptop"> | **Large laptop**<br>up to 65&nbsp;W | 20&nbsp;V, 3.25&nbsp;A | ❌ | ❌ | ✅ | ✅ |
| <img src="../images/devices/monitor-dock.svg" width="36" height="36" alt="Monitor or dock"> | **Monitor or dock**<br>up to 65&nbsp;W | 20&nbsp;V, 3.25&nbsp;A | ❌ | ❌ | ✅ | ✅ |
| <img src="../images/devices/laptop-large.svg" width="36" height="36" alt="Large laptop"> | **Large laptop**<br>up to 100&nbsp;W | 20&nbsp;V, 5&nbsp;A | ❌ | ❌ | ⚠️ | ⚠️ |
| <img src="../images/devices/laptop-gaming.svg" width="36" height="36" alt="Gaming laptop, workstation"> | **Gaming laptop, workstation**<br>140 to 240&nbsp;W | 28&nbsp;V, 5&nbsp;A<br>48&nbsp;V, 5&nbsp;A | ❌ | ❌ | ❌ | ⚠️ |

<sub>✅ suits · ⚠️ limited: often works, can switch off when it is warm · ❌ does not suit: the Smart Plug switches off or is not made for the voltage</sub>

<sub>The largest current on the label of the power supply decides, not the power in watts: the Smart Plug switches off above its limit, it does not reduce the current. A power supply with 9 V and 3 A (27 W), for example, counts as 3 A. The devices are typical examples. All values are calculated for 25 °C ambient temperature, not measured. Smart Plug 60 and Smart Plug 60 ECO: in the closed enclosure, about 2.0 A continuous. Smart Plug 100 and Smart Plug 240: with the heatsinks and the running fan.</sub>

## Comparison of the USB-C Smart Plugs

The values are design values of the revisions in the table and have not been measured on a board.

| | Smart Plug 60 ECO | Smart Plug 60 | Smart Plug 100 | Smart Plug 240 |
|---|:---:|:---:|:---:|:---:|
| Preview | <a href="Smart-Plug-60-ECO/"><img src="images/preview/Smart-Plug-60-ECO.png" width="130" alt="3D view: USB-C Smart Plug 60 ECO V1.2.0"></a> | <a href="Smart-Plug-60/"><img src="images/preview/Smart-Plug-60.png" width="130" alt="3D view: USB-C Smart Plug 60 V1.2.0"></a> | <a href="Smart-Plug-100/"><img src="images/preview/Smart-Plug-100.png" width="130" alt="3D view: USB-C Smart Plug 100 V1.2.1"></a> | <a href="Smart-Plug-240/"><img src="images/preview/Smart-Plug-240.png" width="130" alt="3D view: USB-C Smart Plug 240 V1.2.1"></a> |
| Revision in this table | V1.2.0 | V1.2.0 | V1.2.1 | V1.2.1 |
| Voltage | up to 20 V (PPS up to 21 V) | up to 20 V (PPS up to 21 V) | up to 20 V (PPS up to 21 V) | as delivered up to 20 V, with a setting up to 48 V (EPR) |
| Largest current <sub><sup>*1</sup></sub> | 3 A | 3 A | 5 A | 5 A |
| Continuous current, calculated <sub><sup>*1</sup></sub> | 2.5 A | 2.5 A | at least 4.6 A at 25 °C, target 5 A | at least 4.5 A at 25 °C, target 5 A |
| USB speed <sub><sup>*2</sup></sub> | 480 Mbit/s (USB 2.0) | 5 Gbit/s (USB 3.2 Gen 1) | 5 Gbit/s (USB 3.2 Gen 1) | 5 Gbit/s (USB 3.2 Gen 1) |
| ESP module | ESP32-C3, soldered | ESP32-C3, soldered | ESP32-C3, soldered | ESP32-C3, soldered |
| Size of the board in mm | 74 × 18 | 54 × 16 | 80 × 30 | 80 × 30 |
| Cooling | not required | not required | 7 small heatsinks and a fan, stock parts | 7 small heatsinks and a fan, stock parts |
| Enclosure | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) |
| Switching the supply voltage from Home Assistant <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Measurement of voltage, current and power <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Power supply at the receptacle or at the plug <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| USB Power Delivery passed through <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Overcurrent shutdown <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Short-circuit shutdown in hardware <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Overvoltage shutdown <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Temperature shutdown <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Wi-Fi (2.4 GHz) | ✅ | ✅ | ✅ | ✅ |
| Dimmable status LED | ✅ | ✅ | ✅ | ✅ |
| USB 2.0 data lines passed through | ✅ | ✅ | ✅ | ✅ |
| USB 3 and SBU lines passed through <sub><sup>*11</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Extended Power Range (EPR, up to 48 V) <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ⚠️ |

<details>
<summary><b>Notes *1 to *12</b></summary>

<sub>*1 Calculated, not measured. Smart Plug 60 and Smart Plug 60 ECO: at up to 25 °C ambient temperature, lying free, with Wi-Fi connected or switched off; in the closed enclosure 2.5 A are not assured; up to 3 A for a limited time. Smart Plug 100 and Smart Plug 240: designed for 5 A with the heatsinks and the running fan. Until the connectors have been measured, the firmware keeps them below 70 °C even if the connected device takes no heat from the contacts; this permits at least 4.6 A and 4.5 A at 25 °C ambient temperature. If the fan stands still, the output switches off at about 2.6 A and 2.4 A in this case.</sub><br>
<sub>*2 Design target. The data rate has not been measured.</sub><br>
<sub>*3 Needs the firmware (ESPHome), which has not run on a board yet. Without firmware the output stays off.</sub><br>
<sub>*4 Voltage on both sides, current with its direction. The accuracy has not been measured.</sub><br>
<sub>*5 The receptacle and the plug can both be the side of the power supply. Only one side may carry a supply voltage when the Smart Plug switches on.</sub><br>
<sub>*6 The power supply and the device negotiate the voltage; the Smart Plug only passes the lines through.</sub><br>
<sub>*7 By the firmware. Smart Plug 60 and Smart Plug 60 ECO: above 3.2 A for longer than 1 s. Smart Plug 100 and Smart Plug 240: above 5.15 A for longer than 1 s.</sub><br>
<sub>*8 Design values: 6.5 A (Smart Plug 60, Smart Plug 60 ECO) and 8 A (Smart Plug 100, Smart Plug 240). The measuring device switches off without the program flow of the firmware; the firmware sets the limit at the start. The Smart Plug does not limit the current, it switches off; the power supply has to limit its current itself. When switching on above 5 V, a short circuit, an overload or large capacitors can overload the switching transistor of the Smart Plug 60, 100 and 240 so that they no longer switch off (calculated); as delivered they therefore switch on only at 5 V (firmware 1.1.1).</sub><br>
<sub>*9 First stage 22.5 V (Smart Plug 240 with the setting "Allow more than 20 V": 52.0 V), second independent stage in hardware (Smart Plug 60 and Smart Plug 100: 22.38 to 24.26 V, Smart Plug 60 ECO: 22.35 to 25.98 V, Smart Plug 240: 52.35 to 56.04 V; calculated). The shutdown disconnects the device; it does not limit voltage spikes.</sub><br>
<sub>*10 By the firmware, designed for at most 70 °C at the connectors (calculated).</sub><br>
<sub>*11 The four high-speed pairs and the two SBU lines run directly from the receptacle to the plug, without a component in between.</sub><br>
<sub>*12 The other variants switch off if the devices negotiate more than 20 V (or 21 V with PPS). More than 20 V on the Smart Plug 240 only with the setting "Allow more than 20 V" and at own risk: a voltage change under load can destroy the switching transistor (calculated).</sub>

</details>

<a name="notes-on-the-operation-of-the-usb-c-smart-plugs" id="notes-on-the-operation-of-the-usb-c-smart-plugs"></a>

<details>
<summary><b>Notes on the operation of the USB-C Smart Plugs</b></summary>

- **Unplugging:** at voltages up to 48 V (Smart Plug 240) it is recommended to switch the Smart Plug off in Home Assistant before unplugging. The contacts are then separated without load current, which reduces their wear. The Smart Plug can nevertheless be unplugged at any time, like any other USB-C connection.
- **Cable:** more than 3 A requires a USB-C cable that is rated for 5 A (with an e-marker), and 48 V requires an EPR cable. The Smart Plug passes the identification of the cable through.
- **Adapter from receptacle to plug:** the USB Type-C specification does not define this kind of adapter. The Smart Plug adds a voltage drop to that of the cable (about 0.15 to 0.26 V at the largest current, calculated). Short cables are recommended for high currents.
- **Mechanical load:** the board sits between a plug and a cable. Lateral forces on the cable load the connector. The Smart Plug 100 and the Smart Plug 240 with their heatsinks should rest on a surface.

</details>

<a name="common-properties-of-the-usb-c-smart-plugs" id="common-properties-of-the-usb-c-smart-plugs"></a>

<details>
<summary><b>Common properties of the USB-C Smart Plugs</b></summary>

- USB-C receptacle on side A and USB-C plug on side B. Power can flow in both directions.
- Two MOSFETs in series with opposite directions separate the supply voltage in both directions. Without firmware, during a restart and without supply the output is off.
- The board supplies itself from the side that carries voltage.
- Module ESP32-C3-MINI-1-H4X, soldered onto the board. The first installation of the firmware uses six programming pads; updates are planned through Wi-Fi.
- All parts are surface-mounted, on the top side and intended for machine assembly.
- The Smart Plug 100 and the Smart Plug 240 share one circuit and one layout. They differ in the plug J2 and in the resistor R25, which sets the overvoltage shutdown.

</details>

## Smart Hub

<img src="images/Smart-Hub_V1.0.0_3d.png" alt="3D view of the Smart Hub V1.0.0" width="480">

- **Supply:** a power supply with USB Power Delivery up to 20 V. The ports deliver 5 V. Without the power supply the board does not work; a computer is only needed for data.
- **Current:** the firmware releases 2.3 A at all four ports at the same time as a mean value of 10 s, with the fan and up to 45 °C air temperature in the enclosure (calculated, not measured). Without a running fan it is at most 0.9 A per port and 2.2 A for all ports together.
- **Data:** 5 Gbit/s is the design target; the data rate has not been measured. The board can also be assembled without the data hub, for power only.
- **Module:** ESP32-C6, soldered onto the board. The first installation of the firmware uses a USB-C receptacle of its own.

The functions and limits are described on the page of the [Smart Hub](Smart-Hub/README.md).

## Revisions

<table>
<tr>
<th width="138">Revision</th>
<th width="138"><a href="Smart-Plug-60-ECO/">Smart Plug 60 ECO</a></th>
<th width="138"><a href="Smart-Plug-60/">Smart Plug 60</a></th>
<th width="138"><a href="Smart-Plug-100/">Smart Plug 100</a></th>
<th width="138"><a href="Smart-Plug-240/">Smart Plug 240</a></th>
<th width="138"><a href="Smart-Hub/">Smart Hub</a></th>
</tr>
<tr>
<td align="center"><b>V1.0.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.0.0/README.md">2026‑12‑23</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.0.0/README.md">2026‑12‑22</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.0.0/README.md">2026‑12‑23</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.0.0/README.md">2026‑12‑23</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Hub/V1.0.0/README.md">2026‑12‑25</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.1.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.1.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.1.0/README.md">2026‑12‑26</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.1.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.1.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.2.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.2.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Smart-Plug-100/V1.2.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.2.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
</table>

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

All revisions have the status design. Each revision folder contains the schematic (A4 and A3), the manufacturing data for JLCPCB and for other manufacturers, the assembly drawing, the firmware with ready-made images and the 3D-printed enclosure (design).

## Licence

The files of the boards are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. Each `firmware` folder contains an ESPHome configuration, for which the GNU General Public License version 3 (GPLv3) applies; it has its own `LICENSE` file.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# USB-C

Dieser Ordner enthält Platinen für USB-C-Netzteile, die aus Home Assistant gesteuert werden: den USB-C Smart Plug, der eine Verbindung schaltet und überwacht, und den Smart Hub, der die Leistung eines Netzteils auf vier Ports verteilt.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Alle fünf Platinen haben den Status Entwurf. Alle Ströme, Temperaturen und Abschaltschwellen auf diesen Seiten sind gerechnet und nicht gemessen. Das gilt auch für die 5 A des Smart Plug 100 und des Smart Plug 240 und für die 2,3 A je Port des Smart Hub.

## Platinen

Die Zahl im Namen eines Smart Plug ist die Leistungsklasse in Watt.

<table>
<tr>
<td width="50%" valign="top">
<a href="Smart-Plug-60-ECO/README.md#deutsch"><img src="../images/tiles/usb-c-smart-plug-60-eco.jpg" width="100%" alt="3D: Smart Plug 60 ECO"></a><br>
<b><a href="Smart-Plug-60-ECO/README.md#deutsch">Smart Plug 60 ECO</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Bis 20 V und 3 A, Laden und USB 2.0, 74 × 18 mm; die günstigere Variante<br>
<sub>Neueste Fassung: V1.2.0</sub>
</td>
<td width="50%" valign="top">
<a href="Smart-Plug-60/README.md#deutsch"><img src="../images/tiles/usb-c-smart-plug-60.jpg" width="100%" alt="3D: Smart Plug 60"></a><br>
<b><a href="Smart-Plug-60/README.md#deutsch">Smart Plug 60</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Bis 20 V und 3 A, USB-3-Leitungen durchgeleitet, 54 × 16 mm; die kleinste Platine der Familie<br>
<sub>Neueste Fassung: V1.2.0</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Smart-Plug-100/README.md#deutsch"><img src="../images/tiles/usb-c-smart-plug-100.jpg" width="100%" alt="3D: Smart Plug 100"></a><br>
<b><a href="Smart-Plug-100/README.md#deutsch">Smart Plug 100</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Bis 20 V und 5 A, USB-3-Leitungen durchgeleitet, 80 × 30 mm, mit sieben kleinen Kühlkörpern und einem Lüfter<br>
<sub>Neueste Fassung: V1.2.1</sub>
</td>
<td width="50%" valign="top">
<a href="Smart-Plug-240/README.md#deutsch"><img src="../images/tiles/usb-c-smart-plug-240.jpg" width="100%" alt="3D: Smart Plug 240"></a><br>
<b><a href="Smart-Plug-240/README.md#deutsch">Smart Plug 240</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Im Lieferzustand bis 20 V und 5 A, ausgelegt bis 48 V, USB-3-Leitungen durchgeleitet, 80 × 30 mm, mit sieben kleinen Kühlkörpern und einem Lüfter<br>
<sub>Neueste Fassung: V1.2.1</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Smart-Hub/README.md#deutsch"><img src="../images/tiles/usb-c-smart-hub.jpg" width="100%" alt="3D: Smart Hub"></a><br>
<b><a href="Smart-Hub/README.md#deutsch">Smart Hub</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Hub mit vier USB-C-Ports (5 V), versorgt aus einem USB-C-Netzteil (bis 20 V), USB 3.2 Gen 1 für einen Computer, 100 × 100 mm, mit Lüfter<br>
<sub>Neueste Fassung: V1.0.0</sub>
</td>
<td width="50%" valign="top">
</td>
</tr>
</table>

<details>
<summary><b>Fassungen und vorhandene Dateien jeder Variante</b></summary>

Ein USB-C Smart Plug ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Bei Überstrom, Kurzschluss, Überspannung oder Übertemperatur schaltet er ab. Ein vollständiger Schutz ist er nicht; die Seite jeder Platine nennt, wovor sie nicht schützt. Bis zum 30.12.2026 hießen diese Platinen USB-C Guard. USB Power Delivery und die USB-Datenleitungen werden durchgeleitet. Die Firmware ist ESPHome; sie ist gebaut und am Rechner simuliert, lief aber noch auf keiner Platine.

Der Smart Hub ist ein USB-C-Hub mit vier Ports. Er verteilt die Leistung eines USB-C-Netzteils auf diese Ports. Jeder Port wird über Home Assistant ein- und ausgeschaltet, und Spannung, Strom und Leistung werden je Port gemessen. Zusätzlich arbeitet der Smart Hub als USB-3.2-Gen-1-Hub für einen Computer. Auch seine Firmware ist ESPHome; sie ist gebaut und am Rechner simuliert, lief aber noch auf keiner Platine.

| Platine | Kurzbeschreibung | Stand |
|---|---|---|
| [Smart Plug 60 ECO](Smart-Plug-60-ECO/README.md#deutsch) | bis 20 V und 3 A, Laden und USB 2.0, 74 × 18 mm; die günstigere Variante; ein kleinerer Nachfolger ist in Arbeit | Fassung V1.2.0 mit dem Status Entwurf. |
| [Smart Plug 60](Smart-Plug-60/README.md#deutsch) | bis 20 V und 3 A, USB-3-Leitungen durchgeleitet, 54 × 16 mm; die kleinste Platine der Familie; ein kleinerer Nachfolger ist in Arbeit | Fassung V1.2.0 mit dem Status Entwurf. |
| [Smart Plug 100](Smart-Plug-100/README.md#deutsch) | bis 20 V und 5 A, USB-3-Leitungen durchgeleitet, 80 × 30 mm, mit sieben kleinen Kühlkörpern und einem Lüfter | Fassung V1.2.1 mit dem Status Entwurf. |
| [Smart Plug 240](Smart-Plug-240/README.md#deutsch) | im Lieferzustand bis 20 V und 5 A, ausgelegt bis 48 V, USB-3-Leitungen durchgeleitet, 80 × 30 mm, mit sieben kleinen Kühlkörpern und einem Lüfter | Fassung V1.2.1 mit dem Status Entwurf. |
| [Smart Hub](Smart-Hub/README.md#deutsch) | Hub mit vier USB-C-Ports (5 V), versorgt aus einem USB-C-Netzteil (bis 20 V), USB 3.2 Gen 1 für einen Computer, 100 × 100 mm, mit Lüfter | Fassung V1.0.0 mit dem Status Entwurf. |

</details>

## Welches Gerät passt zu welchem Smart Plug

| | Gerät, größte Leistung | Aufdruck des Netzteils | Smart Plug 60 ECO | Smart Plug 60 | Smart Plug 100 | Smart Plug 240 |
|:---:|---|:---:|:---:|:---:|:---:|:---:|
| <img src="../images/devices/phone.svg" width="36" height="36" alt="Smartphone"> | **Smartphone**<br>bis 20&nbsp;W | 9&nbsp;V, 2,22&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/tablet.svg" width="36" height="36" alt="Tablet"> | **Tablet**<br>bis 30&nbsp;W | 15&nbsp;V, 2&nbsp;A | ✅ | ✅ | ✅ | ✅ |
| <img src="../images/devices/single-board.svg" width="36" height="36" alt="Einplatinenrechner, kleines Gerät"> | **Einplatinenrechner, kleines Gerät**<br>bis 15&nbsp;W | 5&nbsp;V, 3&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-small.svg" width="36" height="36" alt="Kleiner Laptop"> | **Kleiner Laptop**<br>bis 45&nbsp;W | 20&nbsp;V, 2,25&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-small.svg" width="36" height="36" alt="Kleiner Laptop"> | **Kleiner Laptop**<br>bis 60&nbsp;W | 20&nbsp;V, 3&nbsp;A | ⚠️ | ⚠️ | ✅ | ✅ |
| <img src="../images/devices/laptop-large.svg" width="36" height="36" alt="Großer Laptop"> | **Großer Laptop**<br>bis 65&nbsp;W | 20&nbsp;V, 3,25&nbsp;A | ❌ | ❌ | ✅ | ✅ |
| <img src="../images/devices/monitor-dock.svg" width="36" height="36" alt="Monitor oder Dock"> | **Monitor oder Dock**<br>bis 65&nbsp;W | 20&nbsp;V, 3,25&nbsp;A | ❌ | ❌ | ✅ | ✅ |
| <img src="../images/devices/laptop-large.svg" width="36" height="36" alt="Großer Laptop"> | **Großer Laptop**<br>bis 100&nbsp;W | 20&nbsp;V, 5&nbsp;A | ❌ | ❌ | ⚠️ | ⚠️ |
| <img src="../images/devices/laptop-gaming.svg" width="36" height="36" alt="Gaming-Laptop, Workstation"> | **Gaming-Laptop, Workstation**<br>140 bis 240&nbsp;W | 28&nbsp;V, 5&nbsp;A<br>48&nbsp;V, 5&nbsp;A | ❌ | ❌ | ❌ | ⚠️ |

<sub>✅ geeignet · ⚠️ eingeschränkt: funktioniert oft, kann bei Wärme abschalten · ❌ nicht geeignet: Der Smart Plug schaltet ab oder ist nicht für die Spannung ausgelegt</sub>

<sub>Entscheidend ist der größte Strom auf dem Netzteil, nicht die Leistung in Watt: Über seiner Grenze schaltet der Smart Plug ab, er verringert den Strom nicht. Ein Netzteil mit 9 V und 3 A (27 W) zählt zum Beispiel als 3 A. Die Geräte sind typische Beispiele. Alle Werte sind für 25 °C Umgebungstemperatur gerechnet, nicht gemessen. Smart Plug 60 und Smart Plug 60 ECO: im geschlossenen Gehäuse, etwa 2,0 A Dauerstrom. Smart Plug 100 und Smart Plug 240: mit den Kühlkörpern und laufendem Lüfter.</sub>

## Vergleich der USB-C Smart Plugs

Die Werte sind Auslegungswerte der Fassungen in der Tabelle und nicht an einer Platine gemessen.

| | Smart Plug 60 ECO | Smart Plug 60 | Smart Plug 100 | Smart Plug 240 |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <a href="Smart-Plug-60-ECO/README.md#deutsch"><img src="images/preview/Smart-Plug-60-ECO.png" width="130" alt="3D-Ansicht: USB-C Smart Plug 60 ECO V1.2.0"></a> | <a href="Smart-Plug-60/README.md#deutsch"><img src="images/preview/Smart-Plug-60.png" width="130" alt="3D-Ansicht: USB-C Smart Plug 60 V1.2.0"></a> | <a href="Smart-Plug-100/README.md#deutsch"><img src="images/preview/Smart-Plug-100.png" width="130" alt="3D-Ansicht: USB-C Smart Plug 100 V1.2.1"></a> | <a href="Smart-Plug-240/README.md#deutsch"><img src="images/preview/Smart-Plug-240.png" width="130" alt="3D-Ansicht: USB-C Smart Plug 240 V1.2.1"></a> |
| Fassung in dieser Tabelle | V1.2.0 | V1.2.0 | V1.2.1 | V1.2.1 |
| Spannung | bis 20 V (PPS bis 21 V) | bis 20 V (PPS bis 21 V) | bis 20 V (PPS bis 21 V) | im Lieferzustand bis 20 V, mit einer Einstellung bis 48 V (EPR) |
| Größter Strom <sub><sup>*1</sup></sub> | 3 A | 3 A | 5 A | 5 A |
| Dauerstrom, gerechnet <sub><sup>*1</sup></sub> | 2,5 A | 2,5 A | mindestens 4,6 A bei 25 °C, Ziel 5 A | mindestens 4,5 A bei 25 °C, Ziel 5 A |
| USB-Geschwindigkeit <sub><sup>*2</sup></sub> | 480 Mbit/s (USB 2.0) | 5 Gbit/s (USB 3.2 Gen 1) | 5 Gbit/s (USB 3.2 Gen 1) | 5 Gbit/s (USB 3.2 Gen 1) |
| ESP-Modul | ESP32-C3, aufgelötet | ESP32-C3, aufgelötet | ESP32-C3, aufgelötet | ESP32-C3, aufgelötet |
| Größe der Platine in mm | 74 × 18 | 54 × 16 | 80 × 30 | 80 × 30 |
| Kühlung | nicht erforderlich | nicht erforderlich | 7 kleine Kühlkörper und ein Lüfter, handelsüblich | 7 kleine Kühlkörper und ein Lüfter, handelsüblich |
| Gehäuse | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) |
| Schalten der Versorgungsspannung aus Home Assistant <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Netzteil an der Buchse oder am Stecker <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| USB Power Delivery wird durchgeleitet <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Überstromabschaltung <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Kurzschlussabschaltung in Hardware <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Überspannungsabschaltung <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Temperaturabschaltung <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| WLAN (2,4 GHz) | ✅ | ✅ | ✅ | ✅ |
| Dimmbare Status-LED | ✅ | ✅ | ✅ | ✅ |
| USB-2.0-Datenleitungen werden durchgeleitet | ✅ | ✅ | ✅ | ✅ |
| USB-3- und SBU-Leitungen werden durchgeleitet <sub><sup>*11</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Erweiterter Leistungsbereich (EPR, bis 48 V) <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ⚠️ |

<details>
<summary><b>Anmerkungen *1 bis *12</b></summary>

<sub>*1 Gerechnet, nicht gemessen. Smart Plug 60 und Smart Plug 60 ECO: bis 25 °C Umgebungstemperatur, frei liegend, mit verbundenem oder abgeschaltetem WLAN; im geschlossenen Gehäuse sind 2,5 A nicht zugesichert; bis 3 A zeitweise. Smart Plug 100 und Smart Plug 240: mit den Kühlkörpern und laufendem Lüfter für 5 A ausgelegt. Bis die Steckverbinder gemessen sind, hält die Firmware sie auch dann unter 70 °C, wenn das angeschlossene Gerät den Kontakten keine Wärme abnimmt; damit sind bei 25 °C Umgebungstemperatur mindestens 4,6 A und 4,5 A möglich. Steht der Lüfter still, schaltet der Ausgang in diesem Fall bei etwa 2,6 A und 2,4 A ab.</sub><br>
<sub>*2 Entwurfsziel. Die Datenrate ist nicht gemessen.</sub><br>
<sub>*3 Braucht die Firmware (ESPHome), die noch auf keiner Platine lief. Ohne Firmware bleibt der Ausgang aus.</sub><br>
<sub>*4 Spannung auf beiden Seiten, Strom mit Richtung. Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*5 Sowohl die Buchse als auch der Stecker kann die Seite des Netzteils sein. Beim Einschalten darf nur eine Seite eine Versorgungsspannung führen.</sub><br>
<sub>*6 Netzteil und Gerät handeln die Spannung aus; der Smart Plug leitet die Leitungen nur durch.</sub><br>
<sub>*7 Durch die Firmware. Smart Plug 60 und Smart Plug 60 ECO: über 3,2 A länger als 1 s. Smart Plug 100 und Smart Plug 240: über 5,15 A länger als 1 s.</sub><br>
<sub>*8 Entwurfswerte: 6,5 A (Smart Plug 60, Smart Plug 60 ECO) und 8 A (Smart Plug 100, Smart Plug 240). Der Messbaustein schaltet ohne den Programmablauf der Firmware ab; die Firmware stellt den Grenzwert beim Start ein. Der Smart Plug begrenzt den Strom nicht, er schaltet ab; das Netzteil muss seinen Strom selbst begrenzen. Beim Einschalten über 5 V können Kurzschluss, Überlast oder große Kondensatoren den Schalttransistor von Smart Plug 60, 100 und 240 überlasten, sodass sie nicht mehr abschalten (gerechnet); im Lieferzustand schalten sie deshalb nur bei 5 V ein (Firmware 1.1.1).</sub><br>
<sub>*9 Erste Stufe 22,5 V (Smart Plug 240 mit der Einstellung „Allow more than 20 V“: 52,0 V), zweite unabhängige Stufe in Hardware (Smart Plug 60 und Smart Plug 100: 22,38 bis 24,26 V, Smart Plug 60 ECO: 22,35 bis 25,98 V, Smart Plug 240: 52,35 bis 56,04 V; gerechnet). Die Abschaltung trennt das Gerät; sie begrenzt keine Spannungsspitzen.</sub><br>
<sub>*10 Durch die Firmware, ausgelegt auf höchstens 70 °C an den Steckverbindern (gerechnet).</sub><br>
<sub>*11 Die vier schnellen Leitungspaare und die beiden SBU-Leitungen führen direkt von der Buchse zum Stecker, ohne ein Bauteil dazwischen.</sub><br>
<sub>*12 Die anderen Varianten schalten ab, wenn die Geräte mehr als 20 V (bei PPS 21 V) aushandeln. Mehr als 20 V beim Smart Plug 240 nur mit der Einstellung „Allow more than 20 V“ und auf eigenes Risiko: Ein Spannungssprung unter Last kann den Schalttransistor zerstören (gerechnet).</sub>

</details>

<a name="hinweise-zum-betrieb-der-usb-c-smart-plugs" id="hinweise-zum-betrieb-der-usb-c-smart-plugs"></a>

<details>
<summary><b>Hinweise zum Betrieb der USB-C Smart Plugs</b></summary>

- **Abziehen:** Bei Spannungen bis 48 V (Smart Plug 240) ist es empfehlenswert, den Smart Plug vor dem Abziehen in Home Assistant auszuschalten. Die Kontakte werden dann ohne Laststrom getrennt; das schont sie. Der Smart Plug kann trotzdem jederzeit abgezogen werden, wie jede andere USB-C-Verbindung.
- **Kabel:** Mehr als 3 A erfordern ein USB-C-Kabel für 5 A (mit E-Marker), 48 V ein EPR-Kabel. Der Smart Plug leitet die Kennung des Kabels durch.
- **Zwischenstück von Buchse auf Stecker:** Die USB-Type-C-Spezifikation sieht ein solches Zwischenstück nicht vor. Der Smart Plug verursacht einen Spannungsabfall zusätzlich zu dem des Kabels (etwa 0,15 bis 0,26 V beim größten Strom, gerechnet). Bei hohen Strömen sind kurze Kabel empfehlenswert.
- **Mechanische Belastung:** Die Platine sitzt zwischen einem Stecker und einem Kabel. Seitliche Kräfte am Kabel belasten den Steckverbinder. Der Smart Plug 100 und der Smart Plug 240 mit ihren Kühlkörpern sollten auf einer Fläche aufliegen.

</details>

<a name="gemeinsame-eigenschaften-der-usb-c-smart-plugs" id="gemeinsame-eigenschaften-der-usb-c-smart-plugs"></a>

<details>
<summary><b>Gemeinsame Eigenschaften der USB-C Smart Plugs</b></summary>

- USB-C-Buchse auf Seite A und USB-C-Stecker auf Seite B. Die Leistung kann in beide Richtungen fließen.
- Zwei gegensinnig in Reihe geschaltete MOSFETs trennen die Versorgungsspannung in beide Richtungen. Ohne Firmware, während eines Neustarts und ohne Versorgung ist der Ausgang aus.
- Die Platine versorgt sich aus der Seite, die Spannung führt.
- Modul ESP32-C3-MINI-1-H4X, auf die Platine gelötet. Die erste Installation der Firmware läuft über sechs Programmierflächen; Aktualisierungen sind über WLAN vorgesehen.
- Alle Bauteile sind oberflächenmontiert, liegen auf der Oberseite und sind für die maschinelle Bestückung vorgesehen.
- Der Smart Plug 100 und der Smart Plug 240 haben dieselbe Schaltung und dasselbe Layout. Sie unterscheiden sich im Stecker J2 und im Widerstand R25, der die Überspannungsabschaltung einstellt.

</details>

<a name="smart-hub-1" id="smart-hub-1"></a>

## Smart Hub

<img src="images/Smart-Hub_V1.0.0_3d.png" alt="3D-Ansicht des Smart Hub V1.0.0" width="480">

- **Versorgung:** ein Netzteil mit USB Power Delivery bis 20 V. Die Ports liefern 5 V. Ohne das Netzteil arbeitet die Platine nicht; ein Computer ist nur für Daten nötig.
- **Strom:** Die Firmware gibt 2,3 A an allen vier Ports gleichzeitig im Mittel über 10 s frei, mit Lüfter und bis 45 °C Lufttemperatur im Gehäuse (gerechnet, nicht gemessen). Ohne laufenden Lüfter sind es höchstens 0,9 A je Port und 2,2 A für alle Ports zusammen.
- **Daten:** 5 Gbit/s sind das Entwurfsziel; die Datenrate ist nicht gemessen. Die Platine lässt sich auch ohne den Datenhub bestücken, nur für Strom.
- **Modul:** ESP32-C6, auf die Platine gelötet. Die erste Installation der Firmware läuft über eine eigene USB-C-Buchse.

Die Funktionen und Grenzen stehen auf der Seite des [Smart Hub](Smart-Hub/README.md#deutsch).

## Fassungen

<table>
<tr>
<th width="138">Fassung</th>
<th width="138"><a href="Smart-Plug-60-ECO/README.md#deutsch">Smart Plug 60 ECO</a></th>
<th width="138"><a href="Smart-Plug-60/README.md#deutsch">Smart Plug 60</a></th>
<th width="138"><a href="Smart-Plug-100/README.md#deutsch">Smart Plug 100</a></th>
<th width="138"><a href="Smart-Plug-240/README.md#deutsch">Smart Plug 240</a></th>
<th width="138"><a href="Smart-Hub/README.md#deutsch">Smart Hub</a></th>
</tr>
<tr>
<td align="center"><b>V1.0.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.0.0/README.md#deutsch">23.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.0.0/README.md#deutsch">22.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.0.0/README.md#deutsch">23.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.0.0/README.md#deutsch">23.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Hub/V1.0.0/README.md#deutsch">25.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.1.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.1.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.1.0/README.md#deutsch">26.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.1.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.1.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.2.0</b></td>
<td align="center"><a href="Smart-Plug-60-ECO/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-60/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-100/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.2.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Smart-Plug-100/V1.2.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Smart-Plug-240/V1.2.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
</table>

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Alle Fassungen haben den Status Entwurf. Jeder Fassungsordner enthält den Schaltplan (A4 und A3), die Fertigungsdaten für JLCPCB und für andere Fertiger, den Bestückungsplan, die Firmware mit fertigen Images und das 3D-gedruckte Gehäuse (Entwurf).

## Lizenz

Die Dateien der Platinen stehen unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Jeder Ordner `firmware` enthält eine ESPHome-Konfiguration, für die die GNU General Public License Version 3 (GPLv3) gilt; er hat eine eigene Datei `LICENSE`.

</details>
