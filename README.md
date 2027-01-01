<img src="images/banner/start.jpg" width="100%" alt="RamsetTV: boards for the smart home with Home Assistant, ESPHome and WLED">

# Boards for Home Assistant – work in progress

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

Circuit boards for radio, infrared, DMX512, LED strips, USB-C power, Thread and switching computers. Each revision has its own folder with the published files, for example manufacturing data and firmware. Revision numbers consist of three parts. V2.8.0 is the revision that is named V2.8 on the board, in the schematics and in older links; the same applies to all revisions up to 2026-12-28 whose number ends in .0.

> [!WARNING]
> **Prototypes, not finished products.** Only these revisions have been tested in hardware, each of them partly: IR-RF-Controller Dev V1.1.0, LED-Controller Lite Dev V2.0.0. All other revisions have the status design and have not been tested in hardware. The firmware of the newest revisions is built but has not yet been tested on real hardware. Rebuilding a board is at the builder's own risk. [Details](#what-prototype-means-here)

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="images/donate_gofundme.png" height="38" alt="Donate on GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="images/donate_kofi.png" height="38" alt="Support on Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

## Boards

<table>
<tr>
<td width="50%" valign="top">
<a href="Multi-Controller/"><img src="images/tiles/multi-controller.jpg" width="100%" alt="3D: Multi-Controller"></a><br>
<b><a href="Multi-Controller/">Multi-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Radio (433 and 868 MHz), infrared, DMX512 and relay, controlled from Home Assistant; with LAN and PoE.<br>
<sub>Newest: Pro V3.1.6 · ESPHome<br>Up to V3.1.3 the board was called IR-RF-Controller Pro.</sub>
</td>
<td width="50%" valign="top">
<a href="LED-Controller/"><img src="images/tiles/led-controller.jpg" width="100%" alt="3D: LED-Controller"></a><br>
<b><a href="LED-Controller/">LED-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"> <img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
Controllers for addressable LED strips with 1 to 8 outputs.<br>
<sub>Newest: Nano V2.6.6, Mini V2.8.7, Lite V2.8.8, Max V2.7.9 · WLED<br>Lite Dev V2.0.0 is partly tested.</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="DMX/"><img src="images/tiles/dmx.jpg" width="100%" alt="3D: DMX"></a><br>
<b><a href="DMX/">DMX</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
DMX512 boards with a galvanically isolated DMX port, connected through Wi-Fi, LAN or Power over Ethernet.<br>
<sub>Newest: Nano USB V1.4.1, Mini USB V1.5.0, Duo USB V1.3.1, Nano LAN V1.3.1, Mini LAN V1.5.0, Duo LAN V1.2.1 · ESPHome</sub>
</td>
<td width="50%" valign="top">
<a href="USB-C/"><img src="images/tiles/usb-c.jpg" width="100%" alt="3D: USB-C"></a><br>
<b><a href="USB-C/">USB-C</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Smart plugs for USB-C and a hub that switches and measures four USB-C ports (Smart Hub).<br>Both can be controlled and monitored from Home Assistant.<br>
<sub>Newest: Smart Plug 60 ECO V1.2.0, Smart Plug 60 V1.2.0, Smart Plug 100 V1.2.1, Smart Plug 240 V1.2.1, Smart Hub V1.0.0 · ESPHome</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Thread-Border-Router/"><img src="images/tiles/thread-border-router.jpg" width="100%" alt="3D: Thread-Border-Router"></a><br>
<b><a href="Thread-Border-Router/">Thread Border Router</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Thread border router for Home Assistant with Ethernet, Power over Ethernet and Wi-Fi. Alpha, in development.<br>
<sub>Newest: V1.4.0</sub>
</td>
<td width="50%" valign="top">
<a href="IR-RF-Controller/"><img src="images/tiles/ir-rf-controller.jpg" width="100%" alt="3D: IR-RF-Controller V2.9.0"></a><br>
<b><a href="IR-RF-Controller/">IR-RF-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
New, smaller board V2.9.0 (56 x 50 mm) with radio (433 and 868 MHz) and infrared, controlled from Home Assistant.<br>
<sub>Newest: V2.9.0 · ESPHome<br>The former <a href="IR-RF-Controller/Dev/">Dev</a> is discontinued; its files stay online.</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="PC-Switch/"><img src="images/tiles/pc-switch.jpg" width="100%" alt="3D: PC-Switch"></a><br>
<b><a href="PC-Switch/">PC-Switch</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Switches a computer on and off from Home Assistant, over Wi-Fi; the buttons of the case keep working.<br>
<sub>Newest: V1.0.0 · ESPHome</sub>
</td>
<td width="50%"></td>
</tr>
<tr>
<td colspan="2" valign="top">
<b>Status marks</b><br><br>
<img src="images/status/planned.svg" height="20" alt="PLANNED"><br>
Design in progress, files follow.<br><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Checked by calculation and design tools, not tested in hardware.<br><br>
<img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
A part of the functions is tested in hardware. Known faults are listed.<br><br>
<img src="images/status/tested.svg" height="20" alt="TESTED"><br>
All functions are tested in hardware.<br><br>
<img src="images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br>
No longer developed, not recommended for new builds.<br><br>
Further boards are in preparation.
</td>
</tr>
</table>

<details>
<summary><b>Purpose and state of every board in detail</b></summary>

| Board | Purpose | State |
|---|---|---|
| [Multi-Controller](Multi-Controller/) | Radio (433 and 868 MHz), infrared, DMX512 and a relay, controlled from Home Assistant. The variant Pro has LAN and PoE. Firmware: ESPHome | The [Pro](Multi-Controller/Pro/) is published with ready-made firmware images. Up to V3.1.3 it was called IR-RF-Controller Pro. All revisions have the status design. The newest revision is Pro V3.1.6; its firmware is built but has not yet been tested on real hardware. A variant without LAN and PoE is planned. |
| [IR-RF-Controller](IR-RF-Controller/) | Radio (433 and 868 MHz) and infrared, controlled from Home Assistant. Firmware: ESPHome | The new, smaller board V2.9.0 (56 x 50 mm, soldered ESP32 module, no DMX512) is published with a ready-made firmware image. It has the status design; board and firmware have not been tested in hardware. The former [Dev](IR-RF-Controller/Dev/), which also has DMX512, is discontinued; its files stay online, with ready-made firmware images. Dev V1.1.0 is partly verified in hardware. All other revisions of the Dev have the status design. The last revision is Dev V2.8.3; its firmware is built but has not yet been tested on real hardware. |
| [LED-Controller](LED-Controller/) | Controllers for addressable LED strips. Nano, Mini, Lite and Max with a soldered ESP module are developed further. Lite Dev, Max Dev and Max Eco Dev with a plug-in ESP32 DevKit and the Max Eco are discontinued (successors: Lite and Max). Firmware: WLED | [Nano](LED-Controller/Nano/), [Mini](LED-Controller/Mini/), [Lite](LED-Controller/Lite/) and [Max](LED-Controller/Max/) are published, as well as the discontinued variants [Lite Dev](LED-Controller/Lite-Dev/), [Max Dev](LED-Controller/Max-Dev/), [Max Eco Dev](LED-Controller/Max-Eco-Dev/) and [Max Eco](LED-Controller/Max-Eco/), each with ready-made firmware images. Lite Dev V2.0.0 is partly verified in hardware. All other revisions have the status design. The newest revisions are Nano V2.6.6, Mini V2.8.7, Lite V2.8.8 and Max V2.7.9; their firmware is built but has not yet been tested on real hardware. |
| [DMX](DMX/) | DMX512 boards with a galvanically isolated DMX port that receives or sends, connected to Home Assistant through Wi-Fi, LAN or Power over Ethernet. [Nano USB](DMX/Nano-USB/) (USB-C, Wi-Fi, XLR3), [Mini USB](DMX/Mini-USB/) (USB-C, Wi-Fi, XLR3 and XLR5), [Duo USB](DMX/Duo-USB/) (USB-C, Wi-Fi, two DMX channels), [Nano LAN](DMX/Nano-LAN/) (LAN, PoE, XLR3), [Mini LAN](DMX/Mini-LAN/) (LAN, PoE, XLR3 and XLR5) and [Duo LAN](DMX/Duo-LAN/) (LAN, PoE, two DMX channels) are published. Firmware: ESPHome | [Nano USB](DMX/Nano-USB/) V1.4.1, [Mini USB](DMX/Mini-USB/) V1.5.0, [Nano LAN](DMX/Nano-LAN/) V1.3.1, [Mini LAN](DMX/Mini-LAN/) V1.5.0, [Duo USB](DMX/Duo-USB/) V1.3.1 and [Duo LAN](DMX/Duo-LAN/) V1.2.1 have the status design. Their firmware is built but has not yet been tested on real hardware. |
| [USB-C](USB-C/) | Boards for USB-C power supplies, controlled from Home Assistant. The USB-C Smart Plug is a smart plug for USB-C: it is plugged in between a power supply and a device, is switched on and off from Home Assistant, sends telemetry (voltage, current, power, temperatures) and switches off in the event of a fault. Variants (design values): [Smart Plug 60 ECO](USB-C/Smart-Plug-60-ECO/) (20 V, 3 A, USB 2.0), [Smart Plug 60](USB-C/Smart-Plug-60/) (20 V, 3 A, USB 3), [Smart Plug 100](USB-C/Smart-Plug-100/) (20 V, 5 A) and [Smart Plug 240](USB-C/Smart-Plug-240/) (as delivered 20 V, 5 A; designed for up to 48 V). The [Smart Hub](USB-C/Smart-Hub/) distributes the power of one power supply to four USB-C ports, switches and measures every port and works as a USB 3.2 Gen 1 hub. Firmware: ESPHome | The Smart Plugs 60 and 60 ECO have the revision V1.2.0, 100 and 240 the revision V1.2.1, all with the status design. The Smart Hub has the revision V1.0.0 with the status design. All currents are calculated and have not been measured. The firmware is built but has not yet been tested on real hardware. |
| [Thread Border Router](Thread-Border-Router/) | Thread border router for Home Assistant with Ethernet, Power over Ethernet and Wi-Fi (ESP32-S3 with ESP32-H2 as Thread radio) | Alpha, in development: V1.0.0 to V1.4.0 are designs; the firmware for V1.2.0 to V1.4.0 is built but has not yet run on a board. |
| [PC-Switch](PC-Switch/) | Small board inside a computer, between the case and the mainboard. Home Assistant switches the computer on, shuts it down and sees whether it is running. The buttons and LEDs of the case keep working. Firmware: ESPHome | V1.0.0 has the status design. The firmware is built but has not yet been tested on real hardware. |

</details>

<a name="what-prototype-means-here" id="what-prototype-means-here"></a>

<details>
<summary><b>What "prototype" means here</b></summary>

**Work in progress.** All content of this repository is still under development. The boards are **prototypes**. Each board passes through design, hardware test and improvement. Not every revision has completed all of these steps.

| Mark | Status in the text | Meaning |
|---|---|---|
| <img src="images/status/planned.svg" height="20" alt="PLANNED"> | Planned | Design in progress, files follow. |
| <img src="images/status/design.svg" height="20" alt="DESIGN"> | Design | Checked, not tested in hardware. |
| <img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | Hardware-verified revision (partly) | Only a part of the functions is tested in hardware. |
| <img src="images/status/tested.svg" height="20" alt="TESTED"> | Hardware-verified revision | All functions are tested in hardware. |
| <img src="images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | Discontinued | No longer developed, not recommended for new builds. |

- Every revision has a **status**, see the table. The page of the revision lists what has been checked and tested, and its known faults.
- A tested revision can have known faults. A newer revision corrects them, but as a design it has not been tested in hardware and can contain faults that are not known yet.
- Rebuilding a board is at the builder's own risk. The page of the revision is to be read before an order is placed.

</details>

<a name="language" id="language"></a>

<details>
<summary><b>Language</b></summary>

This repository is written in English. Each page has a German translation in a collapsible block at the end. Older revisions keep their published state: their silkscreen, their schematic PDFs and some documents and file names are in German. Newer revisions are labelled in English.

</details>

## Support

This project is privately funded. The current revisions have the status design (explained above). Donations are used to manufacture and test the prototypes and to continue their development. Any support is voluntary and greatly appreciated.

- GoFundMe: <https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen>
- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Feedback, bug reports and build experience are equally valuable.

## Licence

All content is licensed under [CC BY-NC-SA 4.0](LICENSE). You may build, change and share it if you name the author and use the same licence. **Commercial use is not permitted.** Commercial use and sale are possible only by arrangement with me. Enquiries are welcome, for example as an [issue](https://github.com/RamsetTV/esp32-boards/issues).

The 3D views of the boards (`*_3d*.png`) are rendered with part models of the KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and with simple bodies drawn from the datasheets. The credit for the KiCad library is given voluntarily.

Author: RamsetTV · Schematics and boards created with EasyEDA Pro

<details>
<summary><b>Exceptions: firmware, logo and artwork</b></summary>

Exceptions:

- The `firmware` folders of the LED-Controller contain build settings and patches that are derived from WLED. For these files the licence of WLED applies, the EUPL 1.2. The ready-made firmware images in these folders also contain third-party libraries, some of them under the GNU General Public License version 3 (GPLv3). The images are therefore distributed under the GPLv3. The file `THIRD_PARTY_NOTICES.md` next to the images lists all components, their licences and the source code.
- The `firmware` folders of the IR-RF-Controller and the Multi-Controller contain ESPHome configurations, my own ESPHome component `ir_tx_limit` and, from V2.6.0, my own ESPHome component `dmx512_rx`. A firmware compiled from them contains the ESPHome runtime. For these files the GNU General Public License version 3 (GPLv3) applies.
- The `firmware` folders of the DMX boards contain ESPHome configurations. A firmware compiled from them contains the ESPHome runtime, which is licensed under the GNU General Public License version 3 (GPLv3), the ESPHome component `dmx` from the pull request #23521 of the ESPHome project, the library esp_dmx (MIT licence) and ESP-IDF (Apache License 2.0). For these files the GPLv3 applies. The licence texts of esp_dmx and ESP-IDF are in the files `LICENSE-esp_dmx` and `LICENSE-esp-idf` of each of these folders. The README of each `firmware` folder lists the sources and licences.
- The `firmware` folders of the USB-C boards contain ESPHome configurations and my own ESPHome components. A firmware compiled from them contains the ESPHome runtime, which is licensed under the GNU General Public License version 3 (GPLv3), and ESP-IDF (Apache License 2.0). For these files the GPLv3 applies. The licence text of ESP-IDF is in the file `LICENSE-esp-idf` of each of these folders.
- The `firmware` folder of the PC-Switch contains an ESPHome configuration and ready-made firmware images. They contain the ESPHome runtime, which is licensed under the GNU General Public License version 3 (GPLv3), and ESP-IDF (Apache License 2.0). For these files the GPLv3 applies. The licence texts are in the same folder.
- My logo, the RAMSET logo in the title blocks of the schematics and my avatar artwork (including the octopus) are not covered by the CC licence. All rights reserved; they may not be used, changed or redistributed separately from the unchanged documents they appear in.

Each `firmware` folder contains its own `LICENSE` file.

</details>

<a name="names-and-trademarks" id="names-and-trademarks"></a>

<details>
<summary><b>Names and trademarks</b></summary>

WLED, ESPHome, Home Assistant, Espressif and ESP32, EasyEDA, JLCPCB and LCSC are names or trademarks of their respective owners. They are used here only to describe the software, the parts and the tools that the boards work with. This project is not affiliated with, endorsed by or sponsored by any of these projects or companies.

</details>

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Platinen für Home Assistant – Arbeitsstand

Platinen für Funk, Infrarot, DMX512, LED-Streifen, USB-C-Versorgung, Thread und das Schalten von Computern. Jede Fassung hat einen eigenen Ordner mit den veröffentlichten Dateien, zum Beispiel Fertigungsdaten und Firmware. Die Nummern der Fassungen bestehen aus drei Zahlen. V2.8.0 ist die Fassung, die auf der Platine, in den Schaltplänen und in älteren Links als V2.8 bezeichnet ist; das gilt entsprechend für alle Fassungen bis zum 28.12.2026, deren Nummer auf .0 endet.

> **⚠️ Warnung**
>
> **Prototypen, keine fertigen Produkte.** Nur diese Fassungen sind in Hardware geprüft, jeweils teilweise: IR-RF-Controller Dev V1.1.0, LED-Controller Lite Dev V2.0.0. Alle anderen Fassungen haben den Status Entwurf und sind nicht in Hardware getestet. Die Firmware der neuesten Fassungen ist gebaut, aber noch nicht auf echter Hardware getestet. Der Nachbau erfolgt auf eigene Verantwortung. [Einzelheiten](#was-prototyp-hier-bedeutet)

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="images/donate_gofundme_de.png" height="38" alt="Spenden auf GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="images/donate_kofi_de.png" height="38" alt="Unterstützen auf Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

## Platinen

<table>
<tr>
<td width="50%" valign="top">
<a href="Multi-Controller/README.md#deutsch"><img src="images/tiles/multi-controller.jpg" width="100%" alt="3D: Multi-Controller"></a><br>
<b><a href="Multi-Controller/README.md#deutsch">Multi-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Funk (433 und 868 MHz), Infrarot, DMX512 und Relais, gesteuert aus Home Assistant; mit LAN und PoE.<br>
<sub>Neueste: Pro V3.1.6 · ESPHome<br>Bis zur V3.1.3 hieß die Platine IR-RF-Controller Pro.</sub>
</td>
<td width="50%" valign="top">
<a href="LED-Controller/README.md#deutsch"><img src="images/tiles/led-controller.jpg" width="100%" alt="3D: LED-Controller"></a><br>
<b><a href="LED-Controller/README.md#deutsch">LED-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"> <img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
Controller für adressierbare LED-Streifen mit 1 bis 8 Ausgängen.<br>
<sub>Neueste: Nano V2.6.6, Mini V2.8.7, Lite V2.8.8, Max V2.7.9 · WLED<br>Lite Dev V2.0.0 ist teilweise geprüft.</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="DMX/README.md#deutsch"><img src="images/tiles/dmx.jpg" width="100%" alt="3D: DMX"></a><br>
<b><a href="DMX/README.md#deutsch">DMX</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
DMX512-Platinen mit galvanisch getrenntem DMX-Anschluss, angebunden über WLAN, LAN oder Power over Ethernet.<br>
<sub>Neueste: Nano USB V1.4.1, Mini USB V1.5.0, Duo USB V1.3.1, Nano LAN V1.3.1, Mini LAN V1.5.0, Duo LAN V1.2.1 · ESPHome</sub>
</td>
<td width="50%" valign="top">
<a href="USB-C/README.md#deutsch"><img src="images/tiles/usb-c.jpg" width="100%" alt="3D: USB-C"></a><br>
<b><a href="USB-C/README.md#deutsch">USB-C</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Smarte Stecker für USB-C (Smart Plugs) und ein Hub, der vier USB-C-Ports schaltet und misst (Smart Hub).<br>Beide lassen sich über Home Assistant steuern und überwachen.<br>
<sub>Neueste: Smart Plug 60 ECO V1.2.0, Smart Plug 60 V1.2.0, Smart Plug 100 V1.2.1, Smart Plug 240 V1.2.1, Smart Hub V1.0.0 · ESPHome</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="Thread-Border-Router/README.md#deutsch"><img src="images/tiles/thread-border-router.jpg" width="100%" alt="3D: Thread-Border-Router"></a><br>
<b><a href="Thread-Border-Router/README.md#deutsch">Thread Border Router</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Thread Border Router für Home Assistant mit Ethernet, Power over Ethernet und WLAN. Alpha, in Entwicklung.<br>
<sub>Neueste: V1.4.0</sub>
</td>
<td width="50%" valign="top">
<a href="IR-RF-Controller/README.md#deutsch"><img src="images/tiles/ir-rf-controller.jpg" width="100%" alt="3D: IR-RF-Controller V2.9.0"></a><br>
<b><a href="IR-RF-Controller/README.md#deutsch">IR-RF-Controller</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Neue, kleinere Platine V2.9.0 (56 x 50 mm) mit Funk (433 und 868 MHz) und Infrarot, gesteuert aus Home Assistant.<br>
<sub>Neueste: V2.9.0 · ESPHome<br>Die frühere <a href="IR-RF-Controller/Dev/README.md#deutsch">Dev</a> ist eingestellt; ihre Dateien bleiben online.</sub>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="PC-Switch/README.md#deutsch"><img src="images/tiles/pc-switch.jpg" width="100%" alt="3D: PC-Switch"></a><br>
<b><a href="PC-Switch/README.md#deutsch">PC-Switch</a></b><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Schaltet einen Computer aus Home Assistant ein und aus, über WLAN; die Taster des Gehäuses arbeiten weiter.<br>
<sub>Neueste: V1.0.0 · ESPHome</sub>
</td>
<td width="50%"></td>
</tr>
<tr>
<td colspan="2" valign="top">
<b>Statusmarken</b><br><br>
<img src="images/status/planned.svg" height="20" alt="PLANNED"><br>
Entwurf in Arbeit, Dateien folgen.<br><br>
<img src="images/status/design.svg" height="20" alt="DESIGN"><br>
Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.<br><br>
<img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.<br><br>
<img src="images/status/tested.svg" height="20" alt="TESTED"><br>
Alle Funktionen sind in Hardware geprüft.<br><br>
<img src="images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br>
Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.<br><br>
Weitere Platinen sind in Vorbereitung.
</td>
</tr>
</table>

<details>
<summary><b>Zweck und Stand jeder Platine im Einzelnen</b></summary>

| Platine | Zweck | Stand |
|---|---|---|
| [Multi-Controller](Multi-Controller/README.md#deutsch) | Funk (433 und 868 MHz), Infrarot, DMX512 und ein Relais, gesteuert aus Home Assistant. Die Variante Pro hat LAN und PoE. Firmware: ESPHome | Die [Pro](Multi-Controller/Pro/README.md#deutsch) ist mit fertigen Firmware-Images veröffentlicht. Bis zur V3.1.3 hieß sie IR-RF-Controller Pro. Alle Fassungen haben den Status Entwurf. Die neueste Fassung ist die Pro V3.1.6; ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. Eine Variante ohne LAN und PoE ist geplant. |
| [IR-RF-Controller](IR-RF-Controller/README.md#deutsch) | Funk (433 und 868 MHz) und Infrarot, gesteuert aus Home Assistant. Firmware: ESPHome | Die neue, kleinere Platine V2.9.0 (56 x 50 mm, aufgelötetes ESP32-Modul, ohne DMX512) ist mit einem fertigen Firmware-Image veröffentlicht. Sie hat den Status Entwurf; Platine und Firmware sind nicht in Hardware getestet. Die frühere [Dev](IR-RF-Controller/Dev/README.md#deutsch), die auch DMX512 hat, ist eingestellt; ihre Dateien bleiben online, mit fertigen Firmware-Images. Die Dev V1.1.0 ist teilweise in Hardware geprüft. Alle anderen Fassungen der Dev haben den Status Entwurf. Die letzte Fassung ist die Dev V2.8.3; ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [LED-Controller](LED-Controller/README.md#deutsch) | Controller für adressierbare LED-Streifen. Weiterentwickelt werden Nano, Mini, Lite und Max mit aufgelötetem ESP-Modul. Lite Dev, Max Dev und Max Eco Dev mit gestecktem ESP32 DevKit sowie die Max Eco sind eingestellt (Nachfolger: Lite und Max). Firmware: WLED | [Nano](LED-Controller/Nano/README.md#deutsch), [Mini](LED-Controller/Mini/README.md#deutsch), [Lite](LED-Controller/Lite/README.md#deutsch) und [Max](LED-Controller/Max/README.md#deutsch) sind veröffentlicht, außerdem die eingestellten Varianten [Lite Dev](LED-Controller/Lite-Dev/README.md#deutsch), [Max Dev](LED-Controller/Max-Dev/README.md#deutsch), [Max Eco Dev](LED-Controller/Max-Eco-Dev/README.md#deutsch) und [Max Eco](LED-Controller/Max-Eco/README.md#deutsch), jeweils mit fertigen Firmware-Images. Die Lite Dev V2.0.0 ist teilweise in Hardware geprüft. Alle anderen Fassungen haben den Status Entwurf. Die neuesten Fassungen sind Nano V2.6.6, Mini V2.8.7, Lite V2.8.8 und Max V2.7.9; ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [DMX](DMX/README.md#deutsch) | DMX512-Platinen mit galvanisch getrenntem DMX-Anschluss, der empfängt oder sendet, angebunden an Home Assistant über WLAN, LAN oder Power over Ethernet. [Nano USB](DMX/Nano-USB/README.md#deutsch) (USB-C, WLAN, XLR3), [Mini USB](DMX/Mini-USB/README.md#deutsch) (USB-C, WLAN, XLR3 und XLR5), [Duo USB](DMX/Duo-USB/README.md#deutsch) (USB-C, WLAN, zwei DMX-Kanäle), [Nano LAN](DMX/Nano-LAN/README.md#deutsch) (LAN, PoE, XLR3), [Mini LAN](DMX/Mini-LAN/README.md#deutsch) (LAN, PoE, XLR3 und XLR5) und [Duo LAN](DMX/Duo-LAN/README.md#deutsch) (LAN, PoE, zwei DMX-Kanäle) sind veröffentlicht. Firmware: ESPHome | [Nano USB](DMX/Nano-USB/README.md#deutsch) V1.4.1, [Mini USB](DMX/Mini-USB/README.md#deutsch) V1.5.0, [Nano LAN](DMX/Nano-LAN/README.md#deutsch) V1.3.1, [Mini LAN](DMX/Mini-LAN/README.md#deutsch) V1.5.0, [Duo USB](DMX/Duo-USB/README.md#deutsch) V1.3.1 und [Duo LAN](DMX/Duo-LAN/README.md#deutsch) V1.2.1 haben den Status Entwurf. Ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [USB-C](USB-C/README.md#deutsch) | Platinen für USB-C-Netzteile, gesteuert aus Home Assistant. Der USB-C Smart Plug ist ein smarter Stecker für USB-C: Er wird zwischen ein Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet, liefert Telemetrie (Spannung, Strom, Leistung, Temperaturen) und schaltet im Fehlerfall ab. Varianten (Entwurfswerte): [Smart Plug 60 ECO](USB-C/Smart-Plug-60-ECO/README.md#deutsch) (20 V, 3 A, USB 2.0), [Smart Plug 60](USB-C/Smart-Plug-60/README.md#deutsch) (20 V, 3 A, USB 3), [Smart Plug 100](USB-C/Smart-Plug-100/README.md#deutsch) (20 V, 5 A) und [Smart Plug 240](USB-C/Smart-Plug-240/README.md#deutsch) (im Lieferzustand 20 V, 5 A; ausgelegt bis 48 V). Der [Smart Hub](USB-C/Smart-Hub/README.md#deutsch) verteilt die Leistung eines Netzteils auf vier USB-C-Ports, schaltet und misst jeden Port und arbeitet als USB-3.2-Gen-1-Hub. Firmware: ESPHome | Die Smart Plugs 60 und 60 ECO haben die Fassung V1.2.0, 100 und 240 die Fassung V1.2.1, alle mit dem Status Entwurf. Der Smart Hub hat die Fassung V1.0.0 mit dem Status Entwurf. Alle Ströme sind gerechnet und nicht gemessen. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [Thread Border Router](Thread-Border-Router/README.md#deutsch) | Thread Border Router für Home Assistant mit Ethernet, Power over Ethernet und WLAN (ESP32-S3 mit ESP32-H2 als Thread-Funk) | Alpha, in Entwicklung: Die V1.0.0 bis V1.4.0 sind Entwürfe; die Firmware der V1.2.0 bis V1.4.0 ist übersetzt, aber noch auf keiner Platine gelaufen. |
| [PC-Switch](PC-Switch/README.md#deutsch) | Kleine Platine im Computer, zwischen Gehäuse und Mainboard. Home Assistant schaltet den Computer ein, fährt ihn herunter und sieht, ob er läuft. Die Taster und LEDs des Gehäuses arbeiten weiter. Firmware: ESPHome | Die V1.0.0 hat den Status Entwurf. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |

</details>

<a name="was-prototyp-hier-bedeutet" id="was-prototyp-hier-bedeutet"></a>

<details>
<summary><b>Was „Prototyp“ hier bedeutet</b></summary>

**Work in Progress.** Alle Inhalte dieses Repositorys befinden sich noch in der Entwicklung. Die Platinen sind **Prototypen**. Jede Platine durchläuft Entwurf, Hardwaretest und Verbesserung. Nicht jede Fassung hat alle diese Schritte durchlaufen.

| Marke | Status im Text | Bedeutung |
|---|---|---|
| <img src="images/status/planned.svg" height="20" alt="PLANNED"> | Geplant | Entwurf in Arbeit, Dateien folgen. |
| <img src="images/status/design.svg" height="20" alt="DESIGN"> | Entwurf | Geprüft, nicht in Hardware getestet. |
| <img src="images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"> | In Hardware geprüfte Fassung (teilweise) | Nur ein Teil der Funktionen ist in Hardware geprüft. |
| <img src="images/status/tested.svg" height="20" alt="TESTED"> | In Hardware geprüfte Fassung | Alle Funktionen sind in Hardware geprüft. |
| <img src="images/status/discontinued.svg" height="20" alt="DISCONTINUED"> | Eingestellt | Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen. |

- Jede Fassung hat einen **Status**, siehe die Tabelle. Auf der Seite der Fassung steht, was geprüft und getestet ist und welche Fehler bekannt sind.
- Eine getestete Fassung kann bekannte Fehler haben. Eine neuere Fassung korrigiert sie, ist als Entwurf aber nicht in Hardware getestet und kann Fehler enthalten, die noch nicht bekannt sind.
- Der Nachbau erfolgt auf eigene Verantwortung. Vor einer Bestellung ist die Seite der Fassung zu lesen.

</details>

<a name="sprache" id="sprache"></a>

<details>
<summary><b>Sprache</b></summary>

Dieses Repository ist auf Englisch geschrieben. Jede Seite hat am Ende eine deutsche Übersetzung zum Aufklappen. Ältere Fassungen bleiben im veröffentlichten Stand: Ihre Beschriftung auf der Platine, ihre Schaltplan-PDFs sowie einige Dokumente und Dateinamen sind deutsch. Neuere Fassungen sind englisch beschriftet.

</details>

## Unterstützen

Dieses Projekt wird privat finanziert. Die aktuellen Fassungen haben den Status Entwurf (oben erklärt). Spenden werden für die Fertigung und den Test der Prototypen und für die Weiterentwicklung verwendet. Jede Unterstützung ist freiwillig und sehr willkommen.

- GoFundMe: <https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen>
- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Rückmeldungen, Fehlerberichte und Erfahrungen aus dem Nachbau sind ebenso wertvoll.

## Lizenz

Alle Inhalte stehen unter der Lizenz [CC BY-NC-SA 4.0](LICENSE). Die Inhalte dürfen nachgebaut, geändert und weitergegeben werden, wenn der Verfasser genannt und dieselbe Lizenz verwendet wird. **Eine kommerzielle Nutzung ist nicht erlaubt.** Gewerbliche Nutzung und Verkauf sind nur nach Absprache mit mir möglich. Anfragen sind willkommen, zum Beispiel als [Issue](https://github.com/RamsetTV/esp32-boards/issues).

Die 3D-Ansichten der Platinen (`*_3d*.png`) sind mit Bauteilmodellen der KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und mit einfachen Körpern nach Datenblatt gerendert. Der Hinweis auf die KiCad-Bibliothek erfolgt freiwillig.

Verfasser: RamsetTV · Schaltpläne und Platinen erstellt mit EasyEDA Pro

<details>
<summary><b>Ausnahmen: Firmware, Logo und Grafik</b></summary>

Ausnahmen:

- Die Ordner `firmware` des LED-Controllers enthalten Build-Einstellungen und Patches, die von WLED abgeleitet sind. Für diese Dateien gilt die Lizenz von WLED, die EUPL 1.2. Die fertigen Firmware-Images in diesen Ordnern enthalten außerdem Bibliotheken anderer Autoren, einige davon unter der GNU General Public License Version 3 (GPLv3). Die Images werden deshalb unter der GPLv3 weitergegeben. Die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt alle Komponenten, ihre Lizenzen und den Quellcode.
- Die Ordner `firmware` des IR-RF-Controllers und des Multi-Controllers enthalten ESPHome-Konfigurationen, meine eigene ESPHome-Komponente `ir_tx_limit` und ab der V2.6.0 meine eigene ESPHome-Komponente `dmx512_rx`. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit. Für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).
- Die Ordner `firmware` der DMX-Platinen enthalten ESPHome-Konfigurationen. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit, die unter der GNU General Public License Version 3 (GPLv3) steht, die ESPHome-Komponente `dmx` aus dem Pull Request #23521 des ESPHome-Projekts, die Bibliothek esp_dmx (MIT-Lizenz) und ESP-IDF (Apache License 2.0). Für diese Dateien gilt die GPLv3. Die Lizenztexte von esp_dmx und ESP-IDF stehen in den Dateien `LICENSE-esp_dmx` und `LICENSE-esp-idf` jedes dieser Ordner. Die README jedes Ordners `firmware` nennt die Quellen und Lizenzen.
- Die `firmware`-Ordner der USB-C-Platinen enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten. Eine daraus übersetzte Firmware enthält die Laufzeitumgebung von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht, und ESP-IDF (Apache License 2.0). Für diese Dateien gilt die GPLv3. Der Lizenztext von ESP-IDF liegt in der Datei `LICENSE-esp-idf` in jedem dieser Ordner.
- Der Ordner `firmware` des PC-Switch enthält eine ESPHome-Konfiguration und fertige Firmware-Abbilder. Sie enthalten die ESPHome-Laufzeit, die unter der GNU General Public License Version 3 (GPLv3) steht, und ESP-IDF (Apache License 2.0). Für diese Dateien gilt die GPLv3. Die Lizenztexte liegen im selben Ordner.
- Mein Logo, das RAMSET-Logo in den Schriftfeldern der Schaltpläne und meine Avatar-Grafik (einschließlich des Oktopus) fallen nicht unter die CC-Lizenz. Alle Rechte vorbehalten; sie dürfen nicht verwendet, verändert oder getrennt von den unveränderten Dokumenten, in denen sie vorkommen, weitergegeben werden.

Jeder Ordner `firmware` enthält eine eigene Datei `LICENSE`.

</details>

<a name="namen-und-marken" id="namen-und-marken"></a>

<details>
<summary><b>Namen und Marken</b></summary>

WLED, ESPHome, Home Assistant, Espressif und ESP32, EasyEDA, JLCPCB und LCSC sind Namen oder Marken ihrer jeweiligen Inhaber. Sie werden hier nur verwendet, um die Software, die Bauteile und die Werkzeuge zu beschreiben, mit denen die Platinen arbeiten. Dieses Projekt ist mit keinem dieser Projekte oder Unternehmen verbunden und wird von ihnen weder unterstützt noch gefördert.

</details>

</details>
