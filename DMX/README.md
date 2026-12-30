<img src="../images/banner/dmx.jpg" width="100%" alt="DMX">

# DMX

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The DMX boards connect DMX512 lighting equipment to a network. They receive DMX512 or send it, as selected by the firmware. The DMX port is galvanically isolated from the rest of the board. The firmware is ESPHome.

> [!WARNING]
> **Prototypes, work in progress.** Six boards are published so far: the [Duo LAN](Duo-LAN/), the [Mini LAN](Mini-LAN/), the [Nano LAN](Nano-LAN/), the [Duo USB](Duo-USB/), the [Mini USB](Mini-USB/) and the [Nano USB](Nano-USB/). All six have the status design. The firmware of the newest revisions is built but has not yet been tested on real hardware.

## Variants

All variants have one DMX channel with the exception of the Duo, which has two. The ESP module is soldered onto the board. The firmware is installed through the USB-C port of the board.

<a name="usb-c" id="usb-c"></a><a name="lan" id="lan"></a>

<table>
<tr>
<th width="50%">USB-C</th>
<th width="50%">LAN</th>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Nano-USB/"><img src="../images/tiles/dmx-nano-usb.jpg" width="100%" alt="3D: Nano USB"></a><br>
<b><a href="Nano-USB/">Nano USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX channel, one XLR3 socket, Wi-Fi, supply and USB data through USB-C, ESP32-C3; the smallest board of the family, with 10 test points, an LED for the DMX channel and a third mounting hole<br>
<sub>Newest revision: V1.4.1</sub>
</td>
<td width="50%" valign="top">
<a href="Nano-LAN/"><img src="../images/tiles/dmx-nano-lan.jpg" width="100%" alt="3D: Nano LAN"></a><br>
<b><a href="Nano-LAN/">Nano LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX channel, one XLR3 socket, Wi-Fi and LAN with Power over Ethernet (alternatively USB-C), ESP32-C3<br>
<sub>Newest revision: V1.3.1</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Mini-USB/"><img src="../images/tiles/dmx-mini-usb.jpg" width="100%" alt="3D: Mini USB"></a><br>
<b><a href="Mini-USB/">Mini USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX channel, XLR3 and XLR5 sockets in parallel, Wi-Fi, supply and USB data through USB-C, ESP32-S3<br>
<sub>Newest revision: V1.5.0</sub>
</td>
<td width="50%" valign="top">
<a href="Mini-LAN/"><img src="../images/tiles/dmx-mini-lan.jpg" width="100%" alt="3D: Mini LAN"></a><br>
<b><a href="Mini-LAN/">Mini LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
As Mini USB, additionally LAN with Power over Ethernet (alternatively USB-C), Wi-Fi as second connection<br>
<sub>Newest revision: V1.5.0</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Duo-USB/"><img src="../images/tiles/dmx-duo-usb.jpg" width="100%" alt="3D: Duo USB"></a><br>
<b><a href="Duo-USB/">Duo USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
2 independent DMX channels, each with its own isolation, two pairs of XLR3 and XLR5 sockets, Wi-Fi, supply and USB data through USB-C, ESP32-S3<br>
<sub>Newest revision: V1.3.1</sub>
</td>
<td width="50%" valign="top">
<a href="Duo-LAN/"><img src="../images/tiles/dmx-duo-lan.jpg" width="100%" alt="3D: Duo LAN"></a><br>
<b><a href="Duo-LAN/">Duo LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
As Duo USB, additionally LAN with Power over Ethernet (alternatively USB-C), Wi-Fi as second connection<br>
<sub>Newest revision: V1.2.1</sub>
</td>
</tr>
</table>

**One sender per DMX line:** Only one DMX controller may send on a DMX line. The transmitter of the board may be switched on only when no other controller is connected to the line. The termination is set only at the last device of a line.

## Comparison

The values are design values of the revisions in the table and have not been measured on a board.

| | Nano USB | Mini USB | Duo USB | Nano LAN | Mini LAN | Duo LAN |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| Preview | <a href="Nano-USB/"><img src="images/preview/Nano-USB.png" width="130" alt="3D view: DMX Nano USB V1.4.1"></a> | <a href="Mini-USB/"><img src="images/preview/Mini-USB.png" width="130" alt="3D view: DMX Mini USB V1.5.0"></a> | <a href="Duo-USB/"><img src="images/preview/Duo-USB.png" width="130" alt="3D view: DMX Duo USB V1.3.1"></a> | <a href="Nano-LAN/"><img src="images/preview/Nano-LAN.png" width="130" alt="3D view: DMX Nano LAN V1.3.1"></a> | <a href="Mini-LAN/"><img src="images/preview/Mini-LAN.png" width="130" alt="3D view: DMX Mini LAN V1.5.0"></a> | <a href="Duo-LAN/"><img src="images/preview/Duo-LAN.png" width="130" alt="3D view: DMX Duo LAN V1.2.1"></a> |
| Revision in this table | V1.4.1 | V1.5.0 | V1.3.1 | V1.3.1 | V1.5.0 | V1.2.1 |
| ESP module | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered |
| Firmware | ESPHome | ESPHome | ESPHome | ESPHome | ESPHome | ESPHome |
| DMX channels | 1 | 1 | 2 | 1 | 1 | 2 |
| XLR sockets (female) <sub><sup>*1</sup></sub> | 1 × XLR3 | 1 × XLR3 and 1 × XLR5 | 2 × XLR3 and 2 × XLR5 | 1 × XLR3 | 1 × XLR3 and 1 × XLR5 | 2 × XLR3 and 2 × XLR5 |
| Through-hole parts, soldered by hand <sub><sup>*2</sup></sub> | 3 | 4 | 8 | 4 | 5 | 9 |
| Surface-mounted parts for machine assembly | 66 | 64 | 92 | 133 | 134 | 165 |
| Mounting holes | 3 × M3 | 3 × M3 | 4 × M3 | 3 × M3 | 4 × M3 | 5 × M3 |
| Size in mm | 50 × 50 | 75.6 × 50 | 100 × 65 | 68.2 × 63 | 86.5 × 64 | 100 × 78 |
| Enclosure | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) | 3D-printed (design) |
| DMX512, sending or receiving <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Galvanic isolation of the DMX port <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Termination 120 ohm <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Short-circuit detection on the DMX line <sub><sup>*14</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Wi-Fi (2.4 GHz) <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Power supply through USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Electronic fuse at the power input <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Surge protection at the power input <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| ESD protection at the USB-C data lines | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Firmware updates through the USB-C port | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Dimmable status LEDs <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| BOOT button | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Test points <sub><sup>*11</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Ethernet <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Second DMX channel | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |

Not available: Relay, infrared, radio.

<details>
<summary><b>Notes *1 to *14</b></summary>

<sub>*1 Mini USB, Duo USB, Mini LAN, Duo LAN: The XLR3 socket and the XLR5 socket of a channel are connected in parallel.</sub><br>
<sub>*2 Nano USB: XLR3 socket, jumper header, isolated DC/DC converter. Mini USB: in addition the XLR5 socket. Nano LAN: XLR3 socket, RJ45 socket, jumper header, isolated DC/DC converter. Mini LAN: in addition the XLR5 socket and the RJ45 socket. Duo USB: two XLR3 and two XLR5 sockets, two jumper headers, two isolated DC/DC converters. Duo LAN: in addition the RJ45 socket.</sub><br>
<sub>*3 The firmware selects the direction; after every start the port receives and its driver is off. On the Duo the direction is selected separately for each channel.</sub><br>
<sub>*4 The DMX side has its own isolated 5 V supply, on the Duo each of the two channels; the bus lines A and B have series resistors and a protection diode against overvoltage.</sub><br>
<sub>*5 Set with a jumper (one per channel); the firmware can neither read nor change it.</sub><br>
<sub>*6 Nano LAN, Mini LAN and Duo LAN: Wi-Fi is the second connection in addition to LAN; the firmware switches it off while the LAN is connected.</sub><br>
<sub>*7 5 V without negotiation (5.1 kohm at the CC lines); USB Power Delivery is not supported.</sub><br>
<sub>*8 Switches off at overvoltage and blocks reverse current into the source. Current limit about 1 A on the Nano USB and the Mini USB and about 1.2 A on the Duo USB; on the Nano LAN, the Mini LAN and the Duo LAN one fuse each for USB-C and PoE with about 2 A each (design values, not measured).</sub><br>
<sub>*9 Protection diode against voltage spikes at the USB-C input, designed for operation at 5 V; on the Nano LAN, the Mini LAN and the Duo LAN also at the input of the PoE module.</sub><br>
<sub>*10 The firmware sets the brightness of the status LED. All boards of the table: also of the LED for each DMX channel. Nano LAN, Mini LAN and Duo LAN: also of the two LEDs of the RJ45 socket, as a pair and with at least 5 % brightness.</sub><br>
<sub>*11 Nano USB, Mini USB and Nano LAN: 10, Mini LAN: 12, Duo USB: 14, Duo LAN: 16 test points for supplies and signals.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*13 IEEE 802.3af; PoE has priority over USB-C, and the switch-over needs no firmware.</sub><br>
<sub>*14 The board measures the current of the DMX side while sending. On a short circuit between the two data wires the firmware switches the driver off, reports a fault and tries again every 30 seconds. A short circuit of a single wire to the DMX common, or another wiring fault, is recognised only when the average current exceeds the threshold; this depends on the transmitted values (design values, not measured). From V1.2.0, on the Nano LAN from V1.1.0, on the Duo from V1.0.0.</sub>

</details>

<details>
<summary><b>Revisions and available files of each variant</b></summary>

The DMX boards connect DMX512 lighting equipment to a network. They receive DMX512 or send it, as selected by the firmware. The DMX port is galvanically isolated from the rest of the board. The firmware is ESPHome. The boards are operated from Home Assistant.

| Variant | Short description | State |
|---|---|---|
| [Nano USB](Nano-USB/) | 1 DMX channel, one XLR3 socket, Wi-Fi, supply and USB data through USB-C, ESP32-C3; the smallest board of the family, with 10 test points, an LED for the DMX channel and a third mounting hole | Revision V1.4.1 with the status design. |
| [Mini USB](Mini-USB/) | 1 DMX channel, XLR3 and XLR5 sockets in parallel, Wi-Fi, supply and USB data through USB-C, ESP32-S3 | Revision V1.5.0 with the status design. |
| [Duo USB](Duo-USB/) | 2 independent DMX channels, each with its own isolation, two pairs of XLR3 and XLR5 sockets, Wi-Fi, supply and USB data through USB-C, ESP32-S3 | Revision V1.3.1 with the status design. |

| Variant | Short description | State |
|---|---|---|
| [Nano LAN](Nano-LAN/) | 1 DMX channel, one XLR3 socket, Wi-Fi and LAN with Power over Ethernet (alternatively USB-C), ESP32-C3 | Revision V1.3.1 with the status design. |
| [Mini LAN](Mini-LAN/) | as Mini USB, additionally LAN with Power over Ethernet (alternatively USB-C), Wi-Fi as second connection | Revision V1.5.0 with the status design. |
| [Duo LAN](Duo-LAN/) | as Duo USB, additionally LAN with Power over Ethernet (alternatively USB-C), Wi-Fi as second connection | Revision V1.2.1 with the status design. |

</details>

<a name="notes-on-the-table" id="notes-on-the-table"></a>

<details>
<summary><b>Notes on the table</b></summary>

- The values in the table are design values of the revisions in the row "Revision in this table". The current limits of the electronic fuses have not been measured on a board. Details are on the pages of the boards.
- The Nano USB is the smallest board of the family. In addition to the basic circuit it has 10 test points, an LED for the DMX channel and a third mounting hole.
- The DMX side is separated from the logic side by a copper-free band of 3.0 mm on all four copper layers. Only the transceiver ISO1410B (ISO3088 in the earlier revisions), the isolated DC/DC converter B0505S-1WR3 and, where fitted, the Y capacitor cross this band; at their pins the distances are given by the parts. On the Duo a band of the same width also separates the two channels from each other.
- The firmware needs the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521), which is not merged yet (see the section Firmware below).
- The preview pictures are 3D views of the revisions in the row "Revision in this table", rendered from their Gerber, BOM and placement files. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. A click on a picture opens the page of the board.

</details>

<a name="common-properties" id="common-properties"></a>

<details>
<summary><b>Common properties</b></summary>

- DMX512 port with the isolation circuit of the [IR-RF-Controller](../IR-RF-Controller/) from revision V2.6.0: transceiver ISO1410B (ISO3088 in the earlier revisions: Nano USB, Mini USB and Mini LAN up to V1.2.0, Nano LAN up to V1.1.0, Duo USB and Duo LAN V1.0.0), isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 for the isolated supply, series resistors of 4.7 ohm (10 ohm in the revisions V1.0.0 of Nano USB, Mini USB and Mini LAN) and a protection diode PSM712 at the bus lines. From revision V1.1.0 (Nano LAN, Duo USB and Duo LAN: V1.0.0), the supply of the isolated DC/DC converter has a filter.
- All XLR sockets are female.
- Each DMX port can receive or send. The firmware selects the direction. After every start the port receives, and the driver is off.
- The 120 ohm termination is set with a jumper and is not changed by the firmware.
- ESP32-S3 (module ESP32-S3-WROOM-1-N8) or ESP32-C3 (module ESP32-C3-MINI-1-H4X; ESP32-C3-MINI-1-N4 in the earlier revisions Nano USB V1.0.0 and V1.1.0 and Nano LAN V1.0.0), soldered onto the board. Firmware updates are possible through the USB-C port of the board.
- Supply through USB-C (5 V) with an electronic fuse TPS259470A. The PoE variants take 5 V from a PoE module (IEEE 802.3af); PoE has priority over USB-C.
- 4 copper layers. All parts are on the top side. The surface-mounted parts are intended for machine assembly. The XLR sockets, the RJ45 socket of the PoE variants, the jumper header and the isolated DC/DC converter are through-hole parts and are soldered by hand.
- The firmware is ESPHome. It needs the component `dmx` from an ESPHome pull request that is not merged yet (see below).

</details>

## Revisions

<table>
<tr>
<th width="118" rowspan="2">Revision</th>
<th colspan="3">USB-C</th>
<th colspan="3">LAN</th>
</tr>
<tr>
<th width="118"><a href="Nano-USB/">Nano USB</a></th>
<th width="118"><a href="Mini-USB/">Mini USB</a></th>
<th width="118"><a href="Duo-USB/">Duo USB</a></th>
<th width="118"><a href="Nano-LAN/">Nano LAN</a></th>
<th width="118"><a href="Mini-LAN/">Mini LAN</a></th>
<th width="118"><a href="Duo-LAN/">Duo LAN</a></th>
</tr>
<tr>
<td align="center"><b>V1.0.0</b></td>
<td align="center"><a href="Nano-USB/V1.0.0/README.md">2026‑12‑16</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.0.0/README.md">2026‑12‑16</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.0.0/README.md">2026‑12‑23</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.0.0/README.md">2026‑12‑19</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.0.0/README.md">2026‑12‑15</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.0.0/README.md">2026‑12‑23</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.1.0</b></td>
<td align="center"><a href="Nano-USB/V1.1.0/README.md">2026‑12‑18</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.1.0/README.md">2026‑12‑18</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.1.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.1.0/README.md">2026‑12‑22</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.1.0/README.md">2026‑12‑18</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.1.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.2.0</b></td>
<td align="center"><a href="Nano-USB/V1.2.0/README.md">2026‑12‑22</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.2.0/README.md">2026‑12‑22</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.2.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.2.0/README.md">2026‑12‑22</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.2.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.2.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Duo-LAN/V1.2.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.3.0</b></td>
<td align="center"><a href="Nano-USB/V1.3.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.3.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.3.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.3.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.3.0/README.md">2026‑12‑24</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.3.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Duo-USB/V1.3.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.3.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.4.0</b></td>
<td align="center"><a href="Nano-USB/V1.4.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.4.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Mini-LAN/V1.4.0/README.md">2026‑12‑27</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.4.1</b></td>
<td align="center"><a href="Nano-USB/V1.4.1/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.5.0</b></td>
<td align="center">–</td>
<td align="center"><a href="Mini-USB/V1.5.0/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Mini-LAN/V1.5.0/README.md">2026‑12‑30</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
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

All revisions have the status design.

Each revision folder contains the schematic (A4 and A3), the manufacturing data for JLCPCB and for other manufacturers and the firmware with ready-made firmware images.

<details>
<summary><b>Revisions: Notes</b></summary>

Each revision folder contains the schematic (A4 and A3), the manufacturing data for JLCPCB and for other manufacturers and the firmware with ready-made firmware images. Assembly drawing: in the folder `manufacturing` from V1.1.0 and for the V1.0.0 of the Nano LAN, the Duo USB and the Duo LAN; for the other V1.0.0 revisions (coming soon). Enclosure: 3D-printed design in the folder `enclosure`.

</details>

<a name="firmware" id="firmware"></a>

<details>
<summary><b>Firmware</b></summary>

The firmware of all boards is an ESPHome configuration. The DMX port uses the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521) ("[dmx] DMX Core functionality"). This pull request is not merged yet. ESPHome downloads the component during the compilation, fixed to one commit. The `firmware` folder of each revision describes the details, the licences and the ready-made firmware image for the first setup. The images are built but have not yet been tested on real hardware.

Only one DMX controller may send on a DMX line. The transmitter of the board may be switched on only when no other controller is connected to the line. The termination is set only at the last device of a line.

</details>

## Licence

The files of the boards are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folders contain ESPHome configurations. A firmware compiled from them contains the ESPHome runtime, so the GNU General Public License version 3 (GPLv3) applies to these folders. Each `firmware` folder contains its own `LICENSE` file. The ready-made firmware images also contain the library esp_dmx, which is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` of each `firmware` folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX

Die DMX-Platinen verbinden DMX512-Lichttechnik mit einem Netzwerk. Sie empfangen DMX512 oder senden es, je nach Einstellung der Firmware. Der DMX-Anschluss ist vom Rest der Platine galvanisch getrennt. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Bisher sind sechs Platinen veröffentlicht: der [Duo LAN](Duo-LAN/README.md#deutsch), der [Mini LAN](Mini-LAN/README.md#deutsch), der [Nano LAN](Nano-LAN/README.md#deutsch), der [Duo USB](Duo-USB/README.md#deutsch), der [Mini USB](Mini-USB/README.md#deutsch) und der [Nano USB](Nano-USB/README.md#deutsch). Alle sechs haben den Status Entwurf. Die Firmware der neuesten Fassungen ist gebaut, aber noch nicht auf echter Hardware getestet.

## Varianten

Alle Varianten haben einen DMX-Kanal, mit Ausnahme des Duo mit zwei Kanälen. Das ESP-Modul ist aufgelötet. Die Firmware wird über den USB-C-Anschluss der Platine aufgespielt.

<a name="usb-c-1" id="usb-c-1"></a><a name="lan-1" id="lan-1"></a>

<table>
<tr>
<th width="50%">USB-C</th>
<th width="50%">LAN</th>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Nano-USB/README.md#deutsch"><img src="../images/tiles/dmx-nano-usb.jpg" width="100%" alt="3D: Nano USB"></a><br>
<b><a href="Nano-USB/README.md#deutsch">Nano USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX-Kanal, eine XLR3-Buchse, WLAN, Versorgung und USB-Daten über USB-C, ESP32-C3; die kleinste Platine der Familie, mit 10 Testpunkten, einer LED für den DMX-Kanal und einem dritten Befestigungsloch<br>
<sub>Neueste Fassung: V1.4.1</sub>
</td>
<td width="50%" valign="top">
<a href="Nano-LAN/README.md#deutsch"><img src="../images/tiles/dmx-nano-lan.jpg" width="100%" alt="3D: Nano LAN"></a><br>
<b><a href="Nano-LAN/README.md#deutsch">Nano LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX-Kanal, eine XLR3-Buchse, WLAN und LAN mit Power over Ethernet (ersatzweise USB-C), ESP32-C3<br>
<sub>Neueste Fassung: V1.3.1</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Mini-USB/README.md#deutsch"><img src="../images/tiles/dmx-mini-usb.jpg" width="100%" alt="3D: Mini USB"></a><br>
<b><a href="Mini-USB/README.md#deutsch">Mini USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 DMX-Kanal, XLR3- und XLR5-Buchse parallel, WLAN, Versorgung und USB-Daten über USB-C, ESP32-S3<br>
<sub>Neueste Fassung: V1.5.0</sub>
</td>
<td width="50%" valign="top">
<a href="Mini-LAN/README.md#deutsch"><img src="../images/tiles/dmx-mini-lan.jpg" width="100%" alt="3D: Mini LAN"></a><br>
<b><a href="Mini-LAN/README.md#deutsch">Mini LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Wie Mini USB, zusätzlich LAN mit Power over Ethernet (ersatzweise USB-C), WLAN als zweite Verbindung<br>
<sub>Neueste Fassung: V1.5.0</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Duo-USB/README.md#deutsch"><img src="../images/tiles/dmx-duo-usb.jpg" width="100%" alt="3D: Duo USB"></a><br>
<b><a href="Duo-USB/README.md#deutsch">Duo USB</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
2 unabhängige DMX-Kanäle mit jeweils eigener galvanischer Trennung, zwei Paare aus XLR3- und XLR5-Buchse, WLAN, Versorgung und USB-Daten über USB-C, ESP32-S3<br>
<sub>Neueste Fassung: V1.3.1</sub>
</td>
<td width="50%" valign="top">
<a href="Duo-LAN/README.md#deutsch"><img src="../images/tiles/dmx-duo-lan.jpg" width="100%" alt="3D: Duo LAN"></a><br>
<b><a href="Duo-LAN/README.md#deutsch">Duo LAN</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Wie Duo USB, zusätzlich LAN mit Power over Ethernet (ersatzweise USB-C), WLAN als zweite Verbindung<br>
<sub>Neueste Fassung: V1.2.1</sub>
</td>
</tr>
</table>

**Ein Sender je DMX-Leitung:** Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Sender der Platine darf nur eingeschaltet werden, wenn kein anderes Steuergerät an der Leitung hängt. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

## Vergleich

Die Werte sind Auslegungswerte der Fassungen in der Tabelle und nicht an einer Platine gemessen.

| | Nano USB | Mini USB | Duo USB | Nano LAN | Mini LAN | Duo LAN |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| Vorschau | <a href="Nano-USB/README.md#deutsch"><img src="images/preview/Nano-USB.png" width="130" alt="3D-Ansicht: DMX Nano USB V1.4.1"></a> | <a href="Mini-USB/README.md#deutsch"><img src="images/preview/Mini-USB.png" width="130" alt="3D-Ansicht: DMX Mini USB V1.5.0"></a> | <a href="Duo-USB/README.md#deutsch"><img src="images/preview/Duo-USB.png" width="130" alt="3D-Ansicht: DMX Duo USB V1.3.1"></a> | <a href="Nano-LAN/README.md#deutsch"><img src="images/preview/Nano-LAN.png" width="130" alt="3D-Ansicht: DMX Nano LAN V1.3.1"></a> | <a href="Mini-LAN/README.md#deutsch"><img src="images/preview/Mini-LAN.png" width="130" alt="3D-Ansicht: DMX Mini LAN V1.5.0"></a> | <a href="Duo-LAN/README.md#deutsch"><img src="images/preview/Duo-LAN.png" width="130" alt="3D-Ansicht: DMX Duo LAN V1.2.1"></a> |
| Fassung in dieser Tabelle | V1.4.1 | V1.5.0 | V1.3.1 | V1.3.1 | V1.5.0 | V1.2.1 |
| ESP-Modul | ESP32-C3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet | ESP32-C3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet |
| Firmware | ESPHome | ESPHome | ESPHome | ESPHome | ESPHome | ESPHome |
| DMX-Kanäle | 1 | 1 | 2 | 1 | 1 | 2 |
| XLR-Buchsen (weiblich) <sub><sup>*1</sup></sub> | 1 × XLR3 | 1 × XLR3 und 1 × XLR5 | 2 × XLR3 und 2 × XLR5 | 1 × XLR3 | 1 × XLR3 und 1 × XLR5 | 2 × XLR3 und 2 × XLR5 |
| Bedrahtete Bauteile, von Hand gelötet <sub><sup>*2</sup></sub> | 3 | 4 | 8 | 4 | 5 | 9 |
| Oberflächenmontierte Bauteile für die maschinelle Bestückung | 66 | 64 | 92 | 133 | 134 | 165 |
| Befestigungslöcher | 3 × M3 | 3 × M3 | 4 × M3 | 3 × M3 | 4 × M3 | 5 × M3 |
| Größe in mm | 50 × 50 | 75,6 × 50 | 100 × 65 | 68,2 × 63 | 86,5 × 64 | 100 × 78 |
| Gehäuse | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) | 3D-Druck (Entwurf) |
| DMX512, Senden oder Empfangen <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Galvanische Trennung des DMX-Anschlusses <sub><sup>*4</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Abschluss 120 Ohm <sub><sup>*5</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Kurzschluss-Erkennung an der DMX-Leitung <sub><sup>*14</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| WLAN (2,4 GHz) <sub><sup>*6</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Elektronische Sicherung am Versorgungseingang <sub><sup>*8</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Überspannungsschutz am Versorgungseingang <sub><sup>*9</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| ESD-Schutz an den USB-C-Datenleitungen | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Firmware-Updates über den USB-C-Anschluss | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Dimmbare Status-LEDs <sub><sup>*10</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Taster BOOT | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Testpunkte <sub><sup>*11</sup></sub> | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Ethernet <sub><sup>*12</sup></sub> | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Power over Ethernet <sub><sup>*13</sup></sub> | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Zweiter DMX-Kanal | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |

Nicht vorhanden: Relais, Infrarot, Funk.

<details>
<summary><b>Anmerkungen *1 bis *14</b></summary>

<sub>*1 Mini USB, Duo USB, Mini LAN, Duo LAN: Die XLR3-Buchse und die XLR5-Buchse eines Kanals sind parallel geschaltet.</sub><br>
<sub>*2 Nano USB: XLR3-Buchse, Stiftleiste für die Steckbrücke, getrennter DC/DC-Wandler. Mini USB: zusätzlich die XLR5-Buchse. Nano LAN: XLR3-Buchse, RJ45-Buchse, Stiftleiste für die Steckbrücke, getrennter DC/DC-Wandler. Mini LAN: zusätzlich die XLR5-Buchse und die RJ45-Buchse. Duo USB: zwei XLR3- und zwei XLR5-Buchsen, zwei Stiftleisten, zwei getrennte DC/DC-Wandler. Duo LAN: zusätzlich die RJ45-Buchse.</sub><br>
<sub>*3 Die Firmware wählt die Richtung; nach jedem Start empfängt der Anschluss, und sein Treiber ist aus. Beim Duo wird die Richtung für jeden Kanal einzeln gewählt.</sub><br>
<sub>*4 Die DMX-Seite hat eine eigene, galvanisch getrennte 5-V-Versorgung, beim Duo jeder der beiden Kanäle; die Busleitungen A und B haben Vorwiderstände und eine Schutzdiode gegen Überspannung.</sub><br>
<sub>*5 Mit einer Steckbrücke gesetzt (eine je Kanal); die Firmware kann ihn weder lesen noch ändern.</sub><br>
<sub>*6 Nano LAN, Mini LAN und Duo LAN: WLAN ist die zweite Verbindung neben LAN; die Firmware schaltet es aus, solange das LAN verbunden ist.</sub><br>
<sub>*7 5 V ohne Aushandlung (5,1 kOhm an den CC-Leitungen); USB Power Delivery wird nicht unterstützt.</sub><br>
<sub>*8 Schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle. Strombegrenzung etwa 1 A beim Nano USB und beim Mini USB und etwa 1,2 A beim Duo USB; beim Nano LAN, beim Mini LAN und beim Duo LAN je eine Sicherung für USB-C und PoE mit jeweils etwa 2 A (Auslegungswerte, nicht gemessen).</sub><br>
<sub>*9 Schutzdiode gegen Spannungsspitzen am USB-C-Eingang, ausgelegt für den Betrieb mit 5 V; beim Nano LAN, beim Mini LAN und beim Duo LAN auch am Eingang des PoE-Moduls.</sub><br>
<sub>*10 Die Firmware stellt die Helligkeit der Status-LED ein. Alle Platinen der Tabelle: auch die der LED für jeden DMX-Kanal. Nano LAN, Mini LAN und Duo LAN: auch die der beiden LEDs der RJ45-Buchse, als Paar und mit mindestens 5 % Helligkeit.</sub><br>
<sub>*11 Nano USB, Mini USB und Nano LAN: 10, Mini LAN: 12, Duo USB: 14, Duo LAN: 16 Testpunkte für Versorgungen und Signale.</sub><br>
<sub>*12 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*13 IEEE 802.3af; PoE hat Vorrang vor USB-C, die Umschaltung braucht keine Firmware.</sub><br>
<sub>*14 Die Platine misst beim Senden den Strom der DMX-Seite. Bei einem Kurzschluss zwischen den beiden Datenadern schaltet die Firmware den Treiber ab, meldet eine Störung und versucht es alle 30 Sekunden erneut. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse oder ein anderer Verdrahtungsfehler wird nur erkannt, wenn der mittlere Strom die Schwelle überschreitet; das hängt von den gesendeten Werten ab (Auslegungswerte, nicht gemessen). Ab der V1.2.0, beim Nano LAN ab der V1.1.0, beim Duo ab der V1.0.0.</sub>

</details>

<details>
<summary><b>Fassungen und vorhandene Dateien jeder Variante</b></summary>

Die DMX-Platinen verbinden DMX512-Lichttechnik mit einem Netzwerk. Sie empfangen DMX512 oder senden es, je nach Einstellung der Firmware. Der DMX-Anschluss ist vom Rest der Platine galvanisch getrennt. Die Firmware ist ESPHome. Die Platinen werden aus Home Assistant bedient.

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano USB](Nano-USB/README.md#deutsch) | 1 DMX-Kanal, eine XLR3-Buchse, WLAN, Versorgung und USB-Daten über USB-C, ESP32-C3; die kleinste Platine der Familie, mit 10 Testpunkten, einer LED für den DMX-Kanal und einem dritten Befestigungsloch | Fassung V1.4.1 mit dem Status Entwurf. |
| [Mini USB](Mini-USB/README.md#deutsch) | 1 DMX-Kanal, XLR3- und XLR5-Buchse parallel, WLAN, Versorgung und USB-Daten über USB-C, ESP32-S3 | Fassung V1.5.0 mit dem Status Entwurf. |
| [Duo USB](Duo-USB/README.md#deutsch) | 2 unabhängige DMX-Kanäle mit jeweils eigener galvanischer Trennung, zwei Paare aus XLR3- und XLR5-Buchse, WLAN, Versorgung und USB-Daten über USB-C, ESP32-S3 | Fassung V1.3.1 mit dem Status Entwurf. |

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano LAN](Nano-LAN/README.md#deutsch) | 1 DMX-Kanal, eine XLR3-Buchse, WLAN und LAN mit Power over Ethernet (ersatzweise USB-C), ESP32-C3 | Fassung V1.3.1 mit dem Status Entwurf. |
| [Mini LAN](Mini-LAN/README.md#deutsch) | wie Mini USB, zusätzlich LAN mit Power over Ethernet (ersatzweise USB-C), WLAN als zweite Verbindung | Fassung V1.5.0 mit dem Status Entwurf. |
| [Duo LAN](Duo-LAN/README.md#deutsch) | wie Duo USB, zusätzlich LAN mit Power over Ethernet (ersatzweise USB-C), WLAN als zweite Verbindung | Fassung V1.2.1 mit dem Status Entwurf. |

</details>

<a name="hinweise-zur-tabelle" id="hinweise-zur-tabelle"></a>

<details>
<summary><b>Hinweise zur Tabelle</b></summary>

- Die Werte in der Tabelle sind Auslegungswerte der Fassungen in der Zeile „Fassung in dieser Tabelle“. Die Strombegrenzung der elektronischen Sicherungen ist nicht an einer Platine gemessen. Einzelheiten stehen auf den Seiten der Platinen.
- Der Nano USB ist die kleinste Platine der Familie. Zusätzlich zur Grundschaltung hat er 10 Testpunkte, eine LED für den DMX-Kanal und ein drittes Befestigungsloch.
- Die DMX-Seite ist von der Logikseite durch ein kupferfreies Band von 3,0 mm auf allen vier Kupferlagen getrennt. Nur der Baustein ISO1410B (ISO3088 in den früheren Fassungen), der getrennte DC/DC-Wandler B0505S-1WR3 und, wo vorhanden, der Y-Kondensator überbrücken dieses Band; an ihren Anschlüssen geben die Bauteile die Abstände vor. Beim Duo trennt ein gleich breites Band auch die beiden Kanäle voneinander.
- Die Firmware braucht die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521), der noch nicht übernommen ist (siehe den Abschnitt Firmware weiter unten).
- Die Vorschaubilder sind 3D-Ansichten der Fassungen in der Zeile „Fassung in dieser Tabelle“, gerendert aus ihren Gerber-, Stücklisten- und Bestückungsdateien. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Ein Klick auf ein Bild öffnet die Seite der Platine.

</details>

<a name="gemeinsame-eigenschaften" id="gemeinsame-eigenschaften"></a>

<details>
<summary><b>Gemeinsame Eigenschaften</b></summary>

- DMX512-Anschluss mit der Trennschaltung des [IR-RF-Controllers](../IR-RF-Controller/README.md#deutsch) ab der Fassung V2.6.0: Baustein ISO1410B (ISO3088 in den früheren Fassungen: Nano USB, Mini USB und Mini LAN bis V1.2.0, Nano LAN bis V1.1.0, Duo USB und Duo LAN V1.0.0), getrennter DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 für die getrennte Versorgung, Reihenwiderstände von 4,7 Ohm (10 Ohm in den Fassungen V1.0.0 von Nano USB, Mini USB und Mini LAN) und eine Schutzdiode PSM712 an den Busleitungen. Ab der Fassung V1.1.0 (Nano LAN, Duo USB und Duo LAN: V1.0.0) hat die Versorgung des getrennten DC/DC-Wandlers ein Filter.
- Alle XLR-Buchsen sind weiblich.
- Jeder DMX-Anschluss kann empfangen oder senden. Die Firmware wählt die Richtung. Nach jedem Start empfängt der Anschluss, und der Treiber ist aus.
- Der Abschluss mit 120 Ohm wird mit einer Steckbrücke gesetzt und von der Firmware nicht verändert.
- ESP32-S3 (Modul ESP32-S3-WROOM-1-N8) oder ESP32-C3 (Modul ESP32-C3-MINI-1-H4X; ESP32-C3-MINI-1-N4 in den früheren Fassungen Nano USB V1.0.0 und V1.1.0 und Nano LAN V1.0.0), auf die Platine gelötet. Firmware-Updates sind über den USB-C-Anschluss der Platine möglich.
- Versorgung über USB-C (5 V) mit einer elektronischen Sicherung TPS259470A. Die PoE-Varianten beziehen 5 V aus einem PoE-Modul (IEEE 802.3af); PoE hat Vorrang vor USB-C.
- 4 Kupferlagen. Alle Bauteile liegen auf der Oberseite. Die oberflächenmontierten Bauteile sind für die maschinelle Bestückung vorgesehen. Die XLR-Buchsen, die RJ45-Buchse der PoE-Varianten, die Stiftleiste für die Steckbrücke und der getrennte DC/DC-Wandler sind bedrahtete Bauteile und werden von Hand gelötet.
- Die Firmware ist ESPHome. Sie braucht die Komponente `dmx` aus einem ESPHome-Pull-Request, der noch nicht übernommen ist (siehe unten).

</details>

## Fassungen

<table>
<tr>
<th width="118" rowspan="2">Fassung</th>
<th colspan="3">USB-C</th>
<th colspan="3">LAN</th>
</tr>
<tr>
<th width="118"><a href="Nano-USB/README.md#deutsch">Nano USB</a></th>
<th width="118"><a href="Mini-USB/README.md#deutsch">Mini USB</a></th>
<th width="118"><a href="Duo-USB/README.md#deutsch">Duo USB</a></th>
<th width="118"><a href="Nano-LAN/README.md#deutsch">Nano LAN</a></th>
<th width="118"><a href="Mini-LAN/README.md#deutsch">Mini LAN</a></th>
<th width="118"><a href="Duo-LAN/README.md#deutsch">Duo LAN</a></th>
</tr>
<tr>
<td align="center"><b>V1.0.0</b></td>
<td align="center"><a href="Nano-USB/V1.0.0/README.md#deutsch">16.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.0.0/README.md#deutsch">16.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.0.0/README.md#deutsch">23.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.0.0/README.md#deutsch">19.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.0.0/README.md#deutsch">15.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.0.0/README.md#deutsch">23.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.1.0</b></td>
<td align="center"><a href="Nano-USB/V1.1.0/README.md#deutsch">18.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.1.0/README.md#deutsch">18.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.1.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.1.0/README.md#deutsch">22.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.1.0/README.md#deutsch">18.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.1.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.2.0</b></td>
<td align="center"><a href="Nano-USB/V1.2.0/README.md#deutsch">22.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.2.0/README.md#deutsch">22.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.2.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.2.0/README.md#deutsch">22.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-LAN/V1.2.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.2.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Duo-LAN/V1.2.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
</tr>
<tr>
<td align="center"><b>V1.3.0</b></td>
<td align="center"><a href="Nano-USB/V1.3.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.3.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Duo-USB/V1.3.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.3.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-LAN/V1.3.0/README.md#deutsch">24.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.3.1</b></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Duo-USB/V1.3.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Nano-LAN/V1.3.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.4.0</b></td>
<td align="center"><a href="Nano-USB/V1.4.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center"><a href="Mini-USB/V1.4.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Mini-LAN/V1.4.0/README.md#deutsch">27.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.4.1</b></td>
<td align="center"><a href="Nano-USB/V1.4.1/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center">–</td>
</tr>
<tr>
<td align="center"><b>V1.5.0</b></td>
<td align="center">–</td>
<td align="center"><a href="Mini-USB/V1.5.0/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
<td align="center">–</td>
<td align="center">–</td>
<td align="center"><a href="Mini-LAN/V1.5.0/README.md#deutsch">30.12.2026</a><br><img src="../images/status/design.svg" height="20" alt="DESIGN"></td>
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

Alle Fassungen haben den Status Entwurf.

Jeder Ordner einer Fassung enthält den Schaltplan (A4 und A3), die Fertigungsdaten für JLCPCB und für andere Hersteller und die Firmware mit fertigen Firmware-Abbildern. Bestückungsplan: ab V1.1.0 und für die V1.0.0 von Nano LAN, Duo USB und Duo LAN im Ordner `manufacturing`; für die übrigen Fassungen V1.0.0 (folgt).

<details>
<summary><b>Fassungen: Anmerkungen</b></summary>

Jeder Ordner einer Fassung enthält den Schaltplan (A4 und A3), die Fertigungsdaten für JLCPCB und für andere Hersteller und die Firmware mit fertigen Firmware-Abbildern. Bestückungsplan: ab V1.1.0 und für die V1.0.0 von Nano LAN, Duo USB und Duo LAN im Ordner `manufacturing`; für die übrigen Fassungen V1.0.0 (folgt). Gehäuse: 3D-Druck-Entwurf im Ordner `enclosure`.

</details>

<a name="firmware-1" id="firmware-1"></a>

<details>
<summary><b>Firmware</b></summary>

Die Firmware aller Platinen ist eine ESPHome-Konfiguration. Der DMX-Anschluss verwendet die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521) („[dmx] DMX Core functionality“). Dieser Pull Request ist noch nicht übernommen. ESPHome lädt die Komponente beim Übersetzen herunter, fest auf einen Commit eingestellt. Der Ordner `firmware` jeder Fassung beschreibt die Einzelheiten, die Lizenzen und das fertige Firmware-Abbild für die erste Einrichtung. Die Abbilder sind gebaut, aber noch nicht auf echter Hardware getestet.

Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Der Sender der Platine darf nur eingeschaltet werden, wenn kein anderes Steuergerät an der Leitung hängt. Der Abschluss wird nur am letzten Gerät einer Leitung gesetzt.

</details>

## Lizenz

Die Dateien der Platinen stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Die Ordner `firmware` enthalten ESPHome-Konfigurationen. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit, deshalb gilt für diese Ordner die GNU General Public License Version 3 (GPLv3). Jeder Ordner `firmware` enthält eine eigene Datei `LICENSE`. Die fertigen Firmware-Abbilder enthalten außerdem die Bibliothek esp_dmx, die unter der MIT-Lizenz steht; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` jedes Ordners `firmware`.

</details>
