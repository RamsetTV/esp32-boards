<img src="../images/banner/led-controller.jpg" width="100%" alt="LED-Controller">

# LED-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED controllers control addressable LED strips. The firmware is WLED and the connection is Wi-Fi. The variants differ in size and in the number of outputs. The smallest variant is the Nano and the largest variant is the Max.

> [!WARNING]
> **Prototypes, work in progress.** Only the Lite Dev has a revision that is verified in hardware (V2.0, partly). All other variants and revisions have the status design and have not been tested in hardware. The firmware of the newest revisions is built but has not yet been tested on real hardware.
>
> **Manufacturing is not recommended for:** [Lite](Lite/) V2.8.2 to V2.8.4; [Mini](Mini/) V2.1 to V2.8.2. The reasons are on the pages of these revisions.

## Variants that are developed further

<table>
<tr>
<td width="50%" valign="top">
<a href="Nano/"><img src="../images/tiles/led-controller-nano.jpg" width="100%" alt="3D: Nano"></a><br>
<b><a href="Nano/">Nano</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 output, 12 to 24 V (V2.1 to V2.6: 5 to 24 V), soldered ESP32-C3 module<br>
<sub>Newest revision: V2.6.3</sub>
</td>
<td width="50%" valign="top">
<a href="Mini/"><img src="../images/tiles/led-controller-mini.jpg" width="100%" alt="3D: Mini"></a><br>
<b><a href="Mini/">Mini</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
2 outputs, 12 to 24 V (V2.1 to V2.6: 5 to 24 V), soldered ESP32-S3 module<br>
<sub>Newest revision: V2.8.4</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Lite/"><img src="../images/tiles/led-controller-lite.jpg" width="100%" alt="3D: Lite"></a><br>
<b><a href="Lite/">Lite</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
4 outputs, 12 to 24 V, soldered ESP32-S3 module<br>
<sub>Newest revision: V2.8.7</sub>
</td>
<td width="50%" valign="top">
<a href="Max/"><img src="../images/tiles/led-controller-max.jpg" width="100%" alt="3D: Max"></a><br>
<b><a href="Max/">Max</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
8 outputs, 12 to 24 V, soldered ESP32-S3 module, Ethernet<br>
<sub>Newest revision: V2.7.7</sub>
</td>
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

## Comparison

The values are design values of the revisions in the table and have not been measured on a board.

LED strips with 5 V need their own external 5 V power supply (note \*1).

| | Nano | Mini | Lite | Max |
|---|:---:|:---:|:---:|:---:|
| Preview | <a href="Nano/"><img src="images/preview/Nano.png" width="130" alt="3D view: LED-Controller Nano V2.6.3"></a> | <a href="Mini/"><img src="images/preview/Mini.png" width="130" alt="3D view: LED-Controller Mini V2.8.4"></a> | <a href="Lite/"><img src="images/preview/Lite.png" width="130" alt="3D view: LED-Controller Lite V2.8.7"></a> | <a href="Max/"><img src="images/preview/Max.png" width="130" alt="3D view: LED-Controller Max V2.7.7"></a> |
| Revision in this table | V2.6.3 | V2.8.4 | V2.8.7 | V2.7.7 |
| ESP module <sub><sup>*9</sup></sub> | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered | ESP32-S3, soldered |
| Outputs with the supply voltage | 1 | 2 | 4 | 8 |
| Supply voltage | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage <sub><sup>*1</sup></sub> | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| Maximum total current at the input <sub><sup>*2, *3</sup></sub> | 3 A | 6 A | 8 A | 8 A |
| Main fuse (blade fuse, type Mini) | 4 A | 7.5 A | 10 A | 2 × 5 A |
| USB-C port (firmware only, no supply) | onboard | onboard | onboard | onboard |
| Size in mm | 45.7 × 36.8 | 94 × 61 | 94 × 94 | 100 × 100 |
| Push button | ✅ | ✅ | ✅ | ✅ |
| Voltage, current and power measurement <sub><sup>*4</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Temperature sensor | ❌ | ✅ | ✅ | ✅ |
| Microphone connector | ❌ | ✅ | ✅ | ✅ |
| Infrared receiver | ❌ | ✅ | ✅ | ✅ |
| Status LEDs that can be dimmed and switched off <sub><sup>*5</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Data outputs protected against overvoltage <sub><sup>*6</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Fan connector <sub><sup>*7</sup></sub> | ❌ | ❌ | ✅ | ✅ |
| LAN <sub><sup>*8</sup></sub> | ❌ | ❌ | ❌ | ✅ |

Not available: Additional outputs with 5 V · Separate 5 V supply for LED strips · Power supply via USB-C Power Delivery.

<details>
<summary><b>Notes *1 to *9</b></summary>

<sub>*1 LED strips with 5 V can be used only with an external 5 V power supply for the strips; the data line and GND come from the board, and the plus terminal of the output (12 to 24 V) stays unconnected.</sub><br>
<sub>*2 Design values of the revision in the table, calculated for the copper weight that the README in the folder `manufacturing/` of this revision states; not measured on a board. Continuous values in a closed enclosure with the air inside at up to 45 °C; the semiconductors keep 15 K below their limit, the fuses follow the derating of the manufacturer. Mini and Lite: at most 5 A per output. The higher values that are printed on the boards or set in the firmware of these revisions no longer apply.</sub><br>
<sub>*3 Max: Two groups of four outputs with at most 4 A continuous each and a fuse of 5 A each; in total at most 8 A continuous, with the air inside the enclosure at up to 45 °C; pin 6 of the pin header J11 (5 V) at most 0.3 A.</sub><br>
<sub>*4 Max: Two measurements of current and voltage, one for each group of four outputs.</sub><br>
<sub>*5 The firmware sets the brightness of the status LEDs; the slide switch SW1 on the board switches them off.</sub><br>
<sub>*6 Protection stage in each data output; according to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips. This has not been tested. From Lite V2.8.1 and Mini V2.8.1, ESD protection diodes also sit directly at the output terminals.</sub><br>
<sub>*7 4-pin fan connector with its own 12 V supply, PWM speed control and speed signal; the firmware can switch the 12 V supply off.</sub><br>
<sub>*8 Ethernet port with an RJ45 socket on the board, in addition to Wi-Fi.</sub><br>
<sub>*9 The area in front of the antenna of the ESP module is free of copper, parts and holes on all layers: 15 mm wide on the Mini (from V2.8.1) and the Lite (from V2.8.1), 6.8 mm wide on the Nano (from V2.6.1).</sub>

</details>

<details>
<summary><b>Revisions and available files of each variant</b></summary>

The variants with a soldered ESP module are developed further: Nano, Mini, Lite and Max. The Lite Dev is discontinued and replaced by the [Lite](Lite/). The Max Dev, the Max Eco Dev and the Max Eco are discontinued and replaced by the [Max](Max/). The files of the discontinued variants stay online, but they are not recommended for new builds.

| Variant | Short description | State |
|---|---|---|
| [Nano](Nano/) | 1 output, 12 to 24 V (V2.1 to V2.6: 5 to 24 V), soldered ESP32-C3 module | Revisions V2.1 to V2.6, V2.6.1, V2.6.2 and V2.6.3, all with the status design. Manufacturing data and ready-made firmware images are available for every revision. |
| [Mini](Mini/) | 2 outputs, 12 to 24 V (V2.1 to V2.6: 5 to 24 V), soldered ESP32-S3 module | Revisions V2.1 to V2.6, V2.8, V2.8.1, V2.8.2, V2.8.3 and V2.8.4, all with the status design. Manufacturing data and ready-made firmware images are available for every revision. |
| [Lite](Lite/) | 4 outputs, 12 to 24 V, soldered ESP32-S3 module | Revisions V2.7, V2.8, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 and V2.8.7 with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available. |
| [Max](Max/) | 8 outputs, 12 to 24 V, soldered ESP32-S3 module, Ethernet | Revisions V2.7, V2.7.1, V2.7.2, V2.7.3, V2.7.4, V2.7.5, V2.7.6 and V2.7.7 with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available. |

</details>

## Discontinued variants

These variants are not recommended for new builds. Their files stay online.

| Variant | State | Tested in hardware |
|---|---|---|
| [Lite Dev](Lite-Dev/) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> V2.0, with known faults |
| [Max Eco Dev](Max-Eco-Dev/) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | no |
| [Max Dev](Max-Dev/) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | no |
| [Max Eco](Max-Eco/) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | no |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

<details>
<summary><b>Description and comparison of the discontinued variants</b></summary>

| Variant | Short description | State |
|---|---|---|
| [Lite Dev](Lite-Dev/) | 4 outputs, 12 to 24 V, plug-in ESP32 DevKitC | Discontinued, replaced by the [Lite](Lite/); not recommended for new builds. V2.0 is partly verified in hardware and has known faults. V2.1 to V2.6 contain the corrections and have the status design. Ready-made firmware images are available for every revision. |
| [Max Eco Dev](Max-Eco-Dev/) | 4 outputs with the supply voltage and 4 outputs with 5 V, 12 to 24 V, plug-in ESP32 DevKitC | Discontinued, replaced by the [Max](Max/). Revisions V2.1 to V2.6, all with the status design. Ready-made firmware images are available for every revision. Not recommended for new builds. |
| [Max Dev](Max-Dev/) | same as Max Eco Dev, with an additional input for an external 5 V supply | Discontinued, replaced by the [Max](Max/). Revisions V2.1 to V2.6, all with the status design. Ready-made firmware images are available for every revision. Not recommended for new builds. |
| [Max Eco](Max-Eco/) | same as Max Eco Dev, with a soldered ESP32-S3 module | Discontinued, replaced by the [Max](Max/). Revision V2.6 with the status design. Not recommended for new builds. |

| | Lite Dev | Max Eco Dev | Max Dev | Max Eco |
|---|:---:|:---:|:---:|:---:|
| Preview | <a href="Lite-Dev/"><img src="images/preview/Lite-Dev.png" width="130" alt="3D view: LED-Controller Lite Dev V2.6"></a> | <a href="Max-Eco-Dev/"><img src="images/preview/Max-Eco-Dev.png" width="130" alt="3D view: LED-Controller Max Eco Dev V2.6"></a> | <a href="Max-Dev/"><img src="images/preview/Max-Dev.png" width="130" alt="3D view: LED-Controller Max Dev V2.6"></a> | <a href="Max-Eco/"><img src="images/preview/Max-Eco.png" width="130" alt="3D view: LED-Controller Max Eco V2.6"></a> |
| Revision in this table | V2.6 | V2.6 | V2.6 | V2.6 |
| Status | design, discontinued (**V2.0: hardware-verified revision (partly)**) | design, discontinued | design, discontinued | design, discontinued |
| ESP module | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32-S3, soldered |
| Outputs with the supply voltage | 4 | 4 | 4 | 4 |
| Supply voltage | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage | 12–24 V | 12–24 V and 5 V | 12–24 V and 5 V | 12–24 V and 5 V |
| Maximum total current at the input <sub><sup>*1</sup></sub> | 6 A (main fuse 7.5 A) | 12 A | 12 A | 12 A |
| USB-C port (firmware only, no supply) | on DevKit | on DevKit | on DevKit | onboard |
| Size in mm | 94 × 94 | 139.7 × 94 | 139.7 × 94 | 139.7 × 94 |
| Push button | ✅ | ✅ | ✅ | ✅ |
| Voltage, current and power measurement <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Temperature sensor | ✅ | ✅ | ✅ | ✅ |
| Microphone connector | ✅ | ✅ | ✅ | ✅ |
| Infrared receiver | ✅ | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Fan connector | ✅ | ✅ | ✅ | ✅ |
| Additional outputs with 5 V <sub><sup>*4</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Separate 5 V supply for LED strips <sub><sup>*5, *6</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Data outputs protected against overvoltage | ❌ | ❌ | ❌ | ❌ |
| LAN | ❌ | ❌ | ❌ | ❌ |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |

<sub>*1 Design values of revision V2.6, calculated and not measured on a board.</sub><br>
<sub>*2 Max Eco Dev, Max Dev, Max Eco: Two measurements of current and voltage: one at the input and one in the 5 V supply of the outputs 5 to 8.</sub><br>
<sub>*3 The slide switch SW1 switches the status LEDs on or off; the firmware does not dim them.</sub><br>
<sub>*4 Four outputs (5 to 8) with 5 V, each with its own blade fuse (type Mini).</sub><br>
<sub>*5 Max Eco Dev, Max Eco: 5 V converter on the board for the outputs 5 to 8, 4 A (design value, not measured).</sub><br>
<sub>*6 Max Dev: 5 V converter on the board, 4 A, or 12 A with an external 5 V supply at the terminal J4 (design values, not measured).</sub>

</details>

<a name="notes-on-the-tables" id="notes-on-the-tables"></a>

<details>
<summary><b>Notes on the tables</b></summary>

- The values in the tables are design values of the revision in the row "Revision in this table". The current values have not been measured on a board. The current values of the Nano V2.6.3, the Mini V2.8.4, the Lite V2.8.7 and the Max V2.7.7 apply to the copper weight that the README in the folder `manufacturing/` of each revision states together with the other order settings.
- The preview pictures are 3D views of these revisions, rendered from their Gerber, BOM and placement files. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. A click on a picture opens the page of the board.

</details>

<details>
<summary><b>Names changed on 2026-12-10, older links</b></summary>

**Names changed on 2026-12-10.** A variant with a soldered ESP module carries the plain name; a variant with a plug-in ESP32 DevKit carries the addition "Dev". The former "Lite S3" is now the [Lite](Lite/) (revision V2.7 and later). The former "Lite" with the plug-in DevKit is now the [Lite Dev](Lite-Dev/) (revisions V2.0 to V2.6). The former "Max" and "Max Eco" with the plug-in DevKit are now the [Max Dev](Max-Dev/) and the [Max Eco Dev](Max-Eco-Dev/); the variant that was planned as "Max S3" is now the [Max](Max/). Older links to `Lite/V2.0` to `Lite/V2.5` no longer work, because these revisions are now in the folder [Lite-Dev](Lite-Dev/). Older links to `Lite-S3/` no longer work, because this folder is now [Lite](Lite/).

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders are derived from WLED and are licensed under the EUPL 1.2. The ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folders).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller

Die LED-Controller steuern adressierbare LED-Streifen. Die Firmware ist WLED, die Verbindung erfolgt über WLAN. Die Varianten unterscheiden sich in der Größe und in der Zahl der Ausgänge. Die kleinste Variante ist der Nano, die größte Variante ist der Max.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Nur die Lite Dev hat eine Fassung, die in Hardware geprüft ist (V2.0, teilweise). Alle anderen Varianten und Fassungen haben den Status Entwurf und sind nicht in Hardware getestet. Die Firmware der neuesten Fassungen ist gebaut, aber noch nicht auf echter Hardware getestet.
>
> **Von der Fertigung wird abgeraten bei:** [Lite](Lite/README.md#deutsch) V2.8.2 bis V2.8.4; [Mini](Mini/README.md#deutsch) V2.1 bis V2.8.2. Die Gründe stehen auf den Seiten dieser Fassungen.

## Varianten, die weiterentwickelt werden

<table>
<tr>
<td width="50%" valign="top">
<a href="Nano/README.md#deutsch"><img src="../images/tiles/led-controller-nano.jpg" width="100%" alt="3D: Nano"></a><br>
<b><a href="Nano/README.md#deutsch">Nano</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
1 Ausgang, 12 bis 24 V (V2.1 bis V2.6: 5 bis 24 V), aufgelötetes ESP32-C3-Modul<br>
<sub>Neueste Fassung: V2.6.3</sub>
</td>
<td width="50%" valign="top">
<a href="Mini/README.md#deutsch"><img src="../images/tiles/led-controller-mini.jpg" width="100%" alt="3D: Mini"></a><br>
<b><a href="Mini/README.md#deutsch">Mini</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
2 Ausgänge, 12 bis 24 V (V2.1 bis V2.6: 5 bis 24 V), aufgelötetes ESP32-S3-Modul<br>
<sub>Neueste Fassung: V2.8.4</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Lite/README.md#deutsch"><img src="../images/tiles/led-controller-lite.jpg" width="100%" alt="3D: Lite"></a><br>
<b><a href="Lite/README.md#deutsch">Lite</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
4 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul<br>
<sub>Neueste Fassung: V2.8.7</sub>
</td>
<td width="50%" valign="top">
<a href="Max/README.md#deutsch"><img src="../images/tiles/led-controller-max.jpg" width="100%" alt="3D: Max"></a><br>
<b><a href="Max/README.md#deutsch">Max</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
8 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul, Ethernet<br>
<sub>Neueste Fassung: V2.7.7</sub>
</td>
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

## Vergleich

Die Werte sind Auslegungswerte der Fassungen in der Tabelle und nicht an einer Platine gemessen.

LED-Streifen mit 5 V brauchen ein eigenes externes 5-V-Netzteil (Anmerkung \*1).

| | Nano | Mini | Lite | Max |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <a href="Nano/README.md#deutsch"><img src="images/preview/Nano.png" width="130" alt="3D-Ansicht: LED-Controller Nano V2.6.3"></a> | <a href="Mini/README.md#deutsch"><img src="images/preview/Mini.png" width="130" alt="3D-Ansicht: LED-Controller Mini V2.8.4"></a> | <a href="Lite/README.md#deutsch"><img src="images/preview/Lite.png" width="130" alt="3D-Ansicht: LED-Controller Lite V2.8.7"></a> | <a href="Max/README.md#deutsch"><img src="images/preview/Max.png" width="130" alt="3D-Ansicht: LED-Controller Max V2.7.7"></a> |
| Fassung in dieser Tabelle | V2.6.3 | V2.8.4 | V2.8.7 | V2.7.7 |
| ESP-Modul <sub><sup>*9</sup></sub> | ESP32-C3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet |
| Ausgänge mit der Versorgungsspannung | 1 | 2 | 4 | 8 |
| Versorgungsspannung | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| Spannung der LED-Streifen <sub><sup>*1</sup></sub> | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| Höchster Gesamtstrom am Eingang <sub><sup>*2, *3</sup></sub> | 3 A | 6 A | 8 A | 8 A |
| Hauptsicherung (Flachsicherung, Typ Mini) | 4 A | 7,5 A | 10 A | 2 × 5 A |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | onboard | onboard | onboard | onboard |
| Größe in mm | 45,7 × 36,8 | 94 × 61 | 94 × 94 | 100 × 100 |
| Taster | ✅ | ✅ | ✅ | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*4</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Temperatursensor | ❌ | ✅ | ✅ | ✅ |
| Mikrofonanschluss | ❌ | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ❌ | ✅ | ✅ | ✅ |
| Status-LEDs dimmbar und abschaltbar <sub><sup>*5</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Datenausgänge gegen Überspannung geschützt <sub><sup>*6</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Lüfteranschluss <sub><sup>*7</sup></sub> | ❌ | ❌ | ✅ | ✅ |
| LAN <sub><sup>*8</sup></sub> | ❌ | ❌ | ❌ | ✅ |

Nicht vorhanden: Zusätzliche Ausgänge mit 5 V · Eigene 5-V-Versorgung für LED-Streifen · Stromversorgung über USB-C Power Delivery.

<details>
<summary><b>Anmerkungen *1 bis *9</b></summary>

<sub>*1 LED-Streifen mit 5 V lassen sich nur mit einem externen 5-V-Netzteil für die Streifen betreiben; Datenleitung und GND kommen von der Platine, die Plusklemme des Ausgangs (12 bis 24 V) bleibt unbeschaltet.</sub><br>
<sub>*2 Auslegungswerte der Fassung in der Tabelle, berechnet für die Kupferstärke, die die README im Ordner `manufacturing/` dieser Fassung nennt; nicht an einer Platine gemessen. Dauerwerte im geschlossenen Gehäuse bei Luft im Gehäuse bis 45 °C; die Halbleiter halten 15 K Abstand zu ihrer Grenze, die Sicherungen folgen dem Derating des Herstellers. Mini und Lite: höchstens 5 A je Ausgang. Die höheren Werte, die auf den Platinen aufgedruckt oder in der Firmware dieser Fassungen eingestellt sind, gelten nicht mehr.</sub><br>
<sub>*3 Max: Zwei Gruppen zu je vier Ausgängen mit jeweils höchstens 4 A Dauerstrom und je einer Sicherung mit 5 A; insgesamt höchstens 8 A Dauerstrom, bei Luft im Gehäuse bis 45 °C; Pin 6 der Stiftleiste J11 (5 V) höchstens 0,3 A.</sub><br>
<sub>*4 Max: Zwei Messungen von Strom und Spannung, eine für jede Gruppe von vier Ausgängen.</sub><br>
<sub>*5 Die Firmware stellt die Helligkeit der Status-LEDs ein; der Schiebeschalter SW1 auf der Platine schaltet sie ab.</sub><br>
<sub>*6 Schutzstufe in jedem Datenausgang; nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus. Das ist nicht getestet. Ab der Lite V2.8.1 und dem Mini V2.8.1 sitzen außerdem ESD-Schutzdioden unmittelbar an den Ausgangsklemmen.</sub><br>
<sub>*7 4-poliger Lüfteranschluss mit eigener 12-V-Versorgung, PWM-Drehzahlregelung und Drehzahlsignal; die Firmware kann die 12-V-Versorgung abschalten.</sub><br>
<sub>*8 Ethernet-Anschluss mit RJ45-Buchse auf der Platine, zusätzlich zum WLAN.</sub><br>
<sub>*9 Der Bereich vor der Antenne des ESP-Moduls ist auf allen Lagen frei von Kupfer, Bauteilen und Löchern: 15 mm breit beim Mini (ab V2.8.1) und bei der Lite (ab V2.8.1), 6,8 mm breit beim Nano (ab V2.6.1).</sub>

</details>

<details>
<summary><b>Fassungen und vorhandene Dateien jeder Variante</b></summary>

Weiterentwickelt werden die Varianten mit aufgelötetem ESP-Modul: Nano, Mini, Lite und Max. Die Lite Dev ist eingestellt und durch die [Lite](Lite/README.md#deutsch) ersetzt. Max Dev, Max Eco Dev und Max Eco sind eingestellt und durch die [Max](Max/README.md#deutsch) ersetzt. Die Dateien der eingestellten Varianten bleiben online, werden aber für Neubauten nicht empfohlen.

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano](Nano/README.md#deutsch) | 1 Ausgang, 12 bis 24 V (V2.1 bis V2.6: 5 bis 24 V), aufgelötetes ESP32-C3-Modul | Fassungen V2.1 bis V2.6, V2.6.1, V2.6.2 und V2.6.3, alle mit dem Status Entwurf. Fertigungsdaten und fertige Firmware-Images sind für jede Fassung vorhanden. |
| [Mini](Mini/README.md#deutsch) | 2 Ausgänge, 12 bis 24 V (V2.1 bis V2.6: 5 bis 24 V), aufgelötetes ESP32-S3-Modul | Fassungen V2.1 bis V2.6, V2.8, V2.8.1, V2.8.2, V2.8.3 und V2.8.4, alle mit dem Status Entwurf. Fertigungsdaten und fertige Firmware-Images sind für jede Fassung vorhanden. |
| [Lite](Lite/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul | Fassungen V2.7, V2.8, V2.8.1, V2.8.2, V2.8.3, V2.8.4, V2.8.5, V2.8.6 und V2.8.7 mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind vorhanden. |
| [Max](Max/README.md#deutsch) | 8 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul, Ethernet | Fassungen V2.7, V2.7.1, V2.7.2, V2.7.3, V2.7.4, V2.7.5, V2.7.6 und V2.7.7 mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind vorhanden. |

</details>

## Eingestellte Varianten

Diese Varianten werden für Neubauten nicht empfohlen. Ihre Dateien bleiben online.

| Variante | Stand | In Hardware geprüft |
|---|---|---|
| [Lite Dev](Lite-Dev/README.md#deutsch) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> V2.0, mit bekannten Fehlern |
| [Max Eco Dev](Max-Eco-Dev/README.md#deutsch) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | nein |
| [Max Dev](Max-Dev/README.md#deutsch) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | nein |
| [Max Eco](Max-Eco/README.md#deutsch) | <img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | nein |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

<details>
<summary><b>Beschreibung und Vergleich der eingestellten Varianten</b></summary>

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Lite Dev](Lite-Dev/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, gestecktes ESP32 DevKitC | Eingestellt, ersetzt durch die [Lite](Lite/README.md#deutsch); für Neubauten nicht empfohlen. V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. V2.1 bis V2.6 enthalten die Korrekturen und haben den Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. |
| [Max Eco Dev](Max-Eco-Dev/README.md#deutsch) | 4 Ausgänge mit der Versorgungsspannung und 4 Ausgänge mit 5 V, 12 bis 24 V, gestecktes ESP32 DevKitC | Eingestellt, ersetzt durch die [Max](Max/README.md#deutsch). Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. Für Neubauten nicht empfohlen. |
| [Max Dev](Max-Dev/README.md#deutsch) | wie Max Eco Dev, mit einem zusätzlichen Eingang für eine externe 5-V-Versorgung | Eingestellt, ersetzt durch die [Max](Max/README.md#deutsch). Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. Für Neubauten nicht empfohlen. |
| [Max Eco](Max-Eco/README.md#deutsch) | wie Max Eco Dev, mit aufgelötetem ESP32-S3-Modul | Eingestellt, ersetzt durch die [Max](Max/README.md#deutsch). Fassung V2.6 mit dem Status Entwurf. Für Neubauten nicht empfohlen. |

| | Lite Dev | Max Eco Dev | Max Dev | Max Eco |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <a href="Lite-Dev/README.md#deutsch"><img src="images/preview/Lite-Dev.png" width="130" alt="3D-Ansicht: LED-Controller Lite Dev V2.6"></a> | <a href="Max-Eco-Dev/README.md#deutsch"><img src="images/preview/Max-Eco-Dev.png" width="130" alt="3D-Ansicht: LED-Controller Max Eco Dev V2.6"></a> | <a href="Max-Dev/README.md#deutsch"><img src="images/preview/Max-Dev.png" width="130" alt="3D-Ansicht: LED-Controller Max Dev V2.6"></a> | <a href="Max-Eco/README.md#deutsch"><img src="images/preview/Max-Eco.png" width="130" alt="3D-Ansicht: LED-Controller Max Eco V2.6"></a> |
| Fassung in dieser Tabelle | V2.6 | V2.6 | V2.6 | V2.6 |
| Status | Entwurf, eingestellt (**V2.0: in Hardware geprüfte Fassung (teilweise)**) | Entwurf, eingestellt | Entwurf, eingestellt | Entwurf, eingestellt |
| ESP-Modul | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32-S3, aufgelötet |
| Ausgänge mit der Versorgungsspannung | 4 | 4 | 4 | 4 |
| Versorgungsspannung | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| Spannung der LED-Streifen | 12–24 V | 12–24 V und 5 V | 12–24 V und 5 V | 12–24 V und 5 V |
| Höchster Gesamtstrom am Eingang <sub><sup>*1</sup></sub> | 6 A (Hauptsicherung 7,5 A) | 12 A | 12 A | 12 A |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | auf dem DevKit | auf dem DevKit | auf dem DevKit | onboard |
| Größe in mm | 94 × 94 | 139,7 × 94 | 139,7 × 94 | 139,7 × 94 |
| Taster | ✅ | ✅ | ✅ | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*2</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Temperatursensor | ✅ | ✅ | ✅ | ✅ |
| Mikrofonanschluss | ✅ | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ✅ | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs <sub><sup>*3</sup></sub> | ✅ | ✅ | ✅ | ✅ |
| Lüfteranschluss | ✅ | ✅ | ✅ | ✅ |
| Zusätzliche Ausgänge mit 5 V <sub><sup>*4</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Eigene 5-V-Versorgung für LED-Streifen <sub><sup>*5, *6</sup></sub> | ❌ | ✅ | ✅ | ✅ |
| Datenausgänge gegen Überspannung geschützt | ❌ | ❌ | ❌ | ❌ |
| LAN | ❌ | ❌ | ❌ | ❌ |
| Stromversorgung über USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |

<sub>*1 Auslegungswerte der Fassung V2.6, berechnet und nicht an einer Platine gemessen.</sub><br>
<sub>*2 Max Eco Dev, Max Dev, Max Eco: Zwei Messungen von Strom und Spannung: eine am Eingang und eine in der 5-V-Versorgung der Ausgänge 5 bis 8.</sub><br>
<sub>*3 Der Schiebeschalter SW1 schaltet die Status-LEDs ein oder aus; die Firmware dimmt sie nicht.</sub><br>
<sub>*4 Vier Ausgänge (5 bis 8) mit 5 V, jeder mit eigener Flachsicherung (Typ Mini).</sub><br>
<sub>*5 Max Eco Dev, Max Eco: 5-V-Wandler auf der Platine für die Ausgänge 5 bis 8, 4 A (Auslegungswert, nicht gemessen).</sub><br>
<sub>*6 Max Dev: 5-V-Wandler auf der Platine, 4 A, oder 12 A mit einer externen 5-V-Versorgung an der Klemme J4 (Auslegungswerte, nicht gemessen).</sub>

</details>

<a name="hinweise-zu-den-tabellen" id="hinweise-zu-den-tabellen"></a>

<details>
<summary><b>Hinweise zu den Tabellen</b></summary>

- Die Werte in den Tabellen sind Auslegungswerte der Fassung in der Zeile „Fassung in dieser Tabelle“. Die Stromwerte sind nicht an einer Platine gemessen. Die Stromwerte des Nano V2.6.3, des Mini V2.8.4, der Lite V2.8.7 und der Max V2.7.7 gelten für die Kupferstärke, die die README im Ordner `manufacturing/` der jeweiligen Fassung zusammen mit den übrigen Bestelleinstellungen nennt.
- Die Vorschaubilder sind 3D-Ansichten dieser Fassungen, gerendert aus ihren Gerber-, Stücklisten- und Bestückungsdateien. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Ein Klick auf ein Bild öffnet die Seite der Platine.

</details>

<details>
<summary><b>Umbenennung am 10.12.2026, ältere Links</b></summary>

**Umbenennung am 10.12.2026.** Eine Variante mit aufgelötetem ESP-Modul trägt den einfachen Namen; eine Variante mit gestecktem ESP32 DevKit erhält den Zusatz „Dev“. Die frühere „Lite S3“ heißt jetzt [Lite](Lite/README.md#deutsch) (Fassung V2.7 und später). Die frühere „Lite“ mit gestecktem DevKit heißt jetzt [Lite Dev](Lite-Dev/README.md#deutsch) (Fassungen V2.0 bis V2.6). Die früheren „Max“ und „Max Eco“ mit gestecktem DevKit heißen jetzt [Max Dev](Max-Dev/README.md#deutsch) und [Max Eco Dev](Max-Eco-Dev/README.md#deutsch); die als „Max S3“ geplante Variante heißt jetzt [Max](Max/README.md#deutsch). Ältere Links auf `Lite/V2.0` bis `Lite/V2.5` funktionieren nicht mehr, weil diese Fassungen jetzt im Ordner [Lite-Dev](Lite-Dev/README.md#deutsch) liegen. Ältere Links auf `Lite-S3/` funktionieren nicht mehr, weil dieser Ordner jetzt [Lite](Lite/README.md#deutsch) heißt.

</details>

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` sind von WLED abgeleitet und stehen unter der EUPL 1.2. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` in den Ordnern `firmware`).

</details>
