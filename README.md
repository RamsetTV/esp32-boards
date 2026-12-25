# Boards for Home Assistant – work in progress

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Work in progress.** All content of this repository is still under development. The boards are **prototypes**. Each board passes through design, hardware test and improvement. Not every revision has completed all of these steps.

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="images/donate_gofundme.png" height="38" alt="Donate on GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="images/donate_kofi.png" height="38" alt="Support on Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

## Boards

| Board | Purpose | State |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/) | Radio (433 and 868 MHz), infrared and DMX512, controlled from Home Assistant. The variant Pro V3.1.1 additionally has LAN and PoE. Firmware: ESPHome | V1.1 is partly verified in hardware and has known faults. Newer revisions contain the corrections and have the status design. The newest revisions are V1.4 (line V1), V2.8.1 and the variant Pro V3.1.1. Ready-made firmware images are available for every revision; they are built but have not yet been tested on real hardware. |
| [LED-Controller](LED-Controller/) | Controllers for addressable LED strips. Nano, Mini, Lite and Max with a soldered ESP module are developed further. Lite Dev, Max Dev and Max Eco Dev with a plug-in ESP32 DevKit and the Max Eco are discontinued (successors: Lite and Max). Firmware: WLED | [Nano](LED-Controller/Nano/), [Mini](LED-Controller/Mini/), [Lite](LED-Controller/Lite/) and [Max](LED-Controller/Max/) are published, as well as the discontinued variants [Lite Dev](LED-Controller/Lite-Dev/), [Max Dev](LED-Controller/Max-Dev/), [Max Eco Dev](LED-Controller/Max-Eco-Dev/) and [Max Eco](LED-Controller/Max-Eco/), each with ready-made firmware images. Lite Dev V2.0 is partly verified in hardware and has known faults. All other revisions have the status design. The newest revisions are Nano V2.6.2, Mini V2.8.2, Lite V2.8.5 and Max V2.7.4; their firmware is built but has not yet been tested on real hardware. |
| [DMX](DMX/) | DMX512 boards with a galvanically isolated DMX port that receives or sends, connected to Home Assistant through Wi-Fi, LAN or Power over Ethernet. [Nano USB](DMX/Nano-USB/) (USB-C, Wi-Fi, XLR3), [Mini USB](DMX/Mini-USB/) (USB-C, Wi-Fi, XLR3 and XLR5), [Duo USB](DMX/Duo-USB/) (USB-C, Wi-Fi, two DMX channels), [Nano LAN](DMX/Nano-LAN/) (LAN, PoE, XLR3), [Mini LAN](DMX/Mini-LAN/) (LAN, PoE, XLR3 and XLR5) and [Duo LAN](DMX/Duo-LAN/) (LAN, PoE, two DMX channels) are published. Firmware: ESPHome | [Nano USB](DMX/Nano-USB/) V1.3, [Mini USB](DMX/Mini-USB/) V1.3, [Nano LAN](DMX/Nano-LAN/) V1.2, [Mini LAN](DMX/Mini-LAN/) V1.3, [Duo USB](DMX/Duo-USB/) V1.1 and [Duo LAN](DMX/Duo-LAN/) V1.1 have the status design. Their firmware is built but has not yet been tested on real hardware. |
| [USB-C](USB-C/) | Boards for USB-C power supplies, controlled from Home Assistant. The USB-C Guard is a smart plug for USB-C: it is plugged in between a power supply and a device, is switched on and off from Home Assistant, sends telemetry (voltage, current, power, temperatures) and switches off in the event of a fault. Variants (design values): [Guard 60 ECO](USB-C/Guard-60-ECO/) (20 V, 3 A, USB 2.0), [Guard 60](USB-C/Guard-60/) (20 V, 3 A, USB 3), [Guard 100](USB-C/Guard-100/) (20 V, 5 A) and [Guard 240](USB-C/Guard-240/) (48 V, 5 A). The [Smart Hub](USB-C/Smart-Hub/) distributes the power of one power supply to four USB-C ports, switches and measures every port and works as a USB 3.2 Gen 1 hub. Firmware: ESPHome | The Guards have the status design: Guard 60 ECO, Guard 100 and Guard 240 in revision V1.1; Guard 60 in revision V1.0. The Smart Hub has the revision V1.0 with the status design. All currents are calculated and have not been measured. The firmware is built but has not yet been tested on real hardware. |
| [Thread Border Router](Thread-Border-Router/) | Thread border router for Home Assistant with Ethernet, Power over Ethernet and Wi-Fi (ESP32-S3 with ESP32-H2 as Thread radio) | Alpha, in development: V1.0 and V1.1 are designs; the firmware for V1.1 is built but has not yet run on a board. |

Further boards are in preparation.

## Language

This repository is written in English. Each page has a German translation in a collapsible block at the end. Older revisions keep their published state: their silkscreen, their schematic PDFs and some documents and file names are in German. Newer revisions are labelled in English.

## What "prototype" means here

- Every revision has a **status**. "Hardware-verified revision" means: the revision has been tested in hardware, and the page of the board lists what has been tested. The addition "(partly)" means: only a part of the functions has been tested. "Design" means: the revision has passed the automatic checks of the design and has not been tested in hardware.
- **"Hardware-verified" does not mean "without faults".** Such a revision works, but it has known faults and weaknesses, in the same way as an early version of a software. These faults are listed on the page of the board and are corrected in the newer revisions.
- **"Newer" does not mean "tested".** The newer revisions contain these corrections, but they have the status design. Their changes are calculated and checked. They are not tested in hardware and can contain faults that are not known yet.
- A person who builds a board therefore chooses between a tested revision with known faults and a corrected revision without a practical test.
- Rebuilding a board is at the builder's own risk. The revision table is to be read before an order is placed.

## Support

This project is privately funded. The current revisions have the status design (explained above). Donations are used to manufacture and test the prototypes and to continue their development. Any support is voluntary and greatly appreciated.

- GoFundMe: <https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen>
- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Feedback, bug reports and build experience are equally valuable.

## Licence

All content is licensed under [CC BY-NC-SA 4.0](LICENSE). You may build, change and share it if you name the author and use the same licence. **Commercial use is not permitted.**

Exceptions:

- The `firmware` folders of the LED-Controller contain build settings and patches that are derived from WLED. For these files the licence of WLED applies, the EUPL 1.2. The ready-made firmware images in these folders also contain third-party libraries, some of them under the GNU General Public License version 3 (GPLv3). The images are therefore distributed under the GPLv3. The file `THIRD_PARTY_NOTICES.md` next to the images lists all components, their licences and the source code.
- The `firmware` folders of the IR-RF-Controller contain ESPHome configurations, my own ESPHome component `ir_tx_limit` and, from V2.6, my own ESPHome component `dmx512_rx`. A firmware compiled from them contains the ESPHome runtime. For these files the GNU General Public License version 3 (GPLv3) applies.
- The `firmware` folders of the DMX boards contain ESPHome configurations. A firmware compiled from them contains the ESPHome runtime, which is licensed under the GNU General Public License version 3 (GPLv3), the ESPHome component `dmx` from the pull request #23521 of the ESPHome project, the library esp_dmx (MIT licence) and ESP-IDF (Apache License 2.0). For these files the GPLv3 applies. The licence texts of esp_dmx and ESP-IDF are in the files `LICENSE-esp_dmx` and `LICENSE-esp-idf` of each of these folders. The README of each `firmware` folder lists the sources and licences.
- The `firmware` folders of the USB-C boards contain ESPHome configurations and my own ESPHome components. A firmware compiled from them contains the ESPHome runtime, which is licensed under the GNU General Public License version 3 (GPLv3), and ESP-IDF (Apache License 2.0). For these files the GPLv3 applies. The licence text of ESP-IDF is in the file `LICENSE-esp-idf` of each of these folders.
- My logo, the RAMSET logo in the title blocks of the schematics and my avatar artwork (including the octopus) are not covered by the CC licence. All rights reserved; they may not be used, changed or redistributed separately from the unchanged documents they appear in.

Each `firmware` folder contains its own `LICENSE` file.

The 3D views of the boards (`*_3d*.png`) are rendered with part models of the KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and with simple bodies drawn from the datasheets. The credit for the KiCad library is given voluntarily.

Author: RamsetTV · Schematics and boards created with EasyEDA Pro

## Names and trademarks

WLED, ESPHome, Home Assistant, Espressif and ESP32, EasyEDA, JLCPCB and LCSC are names or trademarks of their respective owners. They are used here only to describe the software, the parts and the tools that the boards work with. This project is not affiliated with, endorsed by or sponsored by any of these projects or companies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Platinen für Home Assistant – Arbeitsstand

**Work in Progress.** Alle Inhalte dieses Repositorys befinden sich noch in der Entwicklung. Die Platinen sind **Prototypen**. Jede Platine durchläuft Entwurf, Hardwaretest und Verbesserung. Nicht jede Fassung hat alle diese Schritte durchlaufen.

<p>
  <a href="https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen"><img src="images/donate_gofundme_de.png" height="38" alt="Spenden auf GoFundMe"></a>
  <a href="https://ko-fi.com/ramset"><img src="images/donate_kofi_de.png" height="38" alt="Unterstützen auf Ko-fi"></a>
  <a href="https://www.paypal.com/paypalme/Ramset2020"><img src="images/donate_paypal.png" height="38" alt="PayPal"></a>
</p>

## Platinen

| Platine | Zweck | Stand |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/README.md#deutsch) | Funk (433 und 868 MHz), Infrarot und DMX512, gesteuert aus Home Assistant. Die Variante Pro V3.1.1 hat zusätzlich LAN und PoE. Firmware: ESPHome | V1.1 ist teilweise in Hardware geprüft und hat bekannte Fehler. Neuere Fassungen enthalten die Korrekturen und haben den Status Entwurf. Die neuesten Fassungen sind die V1.4 (Linie V1), die V2.8.1 und die Variante Pro V3.1.1. Fertige Firmware-Images sind für jede Fassung vorhanden; sie sind gebaut, aber noch nicht auf echter Hardware getestet. |
| [LED-Controller](LED-Controller/README.md#deutsch) | Controller für adressierbare LED-Streifen. Weiterentwickelt werden Nano, Mini, Lite und Max mit aufgelötetem ESP-Modul. Lite Dev, Max Dev und Max Eco Dev mit gestecktem ESP32 DevKit sowie die Max Eco sind eingestellt (Nachfolger: Lite und Max). Firmware: WLED | [Nano](LED-Controller/Nano/README.md#deutsch), [Mini](LED-Controller/Mini/README.md#deutsch), [Lite](LED-Controller/Lite/README.md#deutsch) und [Max](LED-Controller/Max/README.md#deutsch) sind veröffentlicht, außerdem die eingestellten Varianten [Lite Dev](LED-Controller/Lite-Dev/README.md#deutsch), [Max Dev](LED-Controller/Max-Dev/README.md#deutsch), [Max Eco Dev](LED-Controller/Max-Eco-Dev/README.md#deutsch) und [Max Eco](LED-Controller/Max-Eco/README.md#deutsch), jeweils mit fertigen Firmware-Images. Die Lite Dev V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. Alle anderen Fassungen haben den Status Entwurf. Die neuesten Fassungen sind Nano V2.6.2, Mini V2.8.2, Lite V2.8.5 und Max V2.7.4; ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [DMX](DMX/README.md#deutsch) | DMX512-Platinen mit galvanisch getrenntem DMX-Anschluss, der empfängt oder sendet, angebunden an Home Assistant über WLAN, LAN oder Power over Ethernet. [Nano USB](DMX/Nano-USB/README.md#deutsch) (USB-C, WLAN, XLR3), [Mini USB](DMX/Mini-USB/README.md#deutsch) (USB-C, WLAN, XLR3 und XLR5), [Duo USB](DMX/Duo-USB/README.md#deutsch) (USB-C, WLAN, zwei DMX-Kanäle), [Nano LAN](DMX/Nano-LAN/README.md#deutsch) (LAN, PoE, XLR3), [Mini LAN](DMX/Mini-LAN/README.md#deutsch) (LAN, PoE, XLR3 und XLR5) und [Duo LAN](DMX/Duo-LAN/README.md#deutsch) (LAN, PoE, zwei DMX-Kanäle) sind veröffentlicht. Firmware: ESPHome | [Nano USB](DMX/Nano-USB/README.md#deutsch) V1.3, [Mini USB](DMX/Mini-USB/README.md#deutsch) V1.3, [Nano LAN](DMX/Nano-LAN/README.md#deutsch) V1.2, [Mini LAN](DMX/Mini-LAN/README.md#deutsch) V1.3, [Duo USB](DMX/Duo-USB/README.md#deutsch) V1.1 und [Duo LAN](DMX/Duo-LAN/README.md#deutsch) V1.1 haben den Status Entwurf. Ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [USB-C](USB-C/README.md#deutsch) | Platinen für USB-C-Netzteile, gesteuert aus Home Assistant. Der USB-C Guard ist ein smarter Stecker für USB-C: Er wird zwischen ein Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet, liefert Telemetrie (Spannung, Strom, Leistung, Temperaturen) und schaltet im Fehlerfall ab. Varianten (Entwurfswerte): [Guard 60 ECO](USB-C/Guard-60-ECO/README.md#deutsch) (20 V, 3 A, USB 2.0), [Guard 60](USB-C/Guard-60/README.md#deutsch) (20 V, 3 A, USB 3), [Guard 100](USB-C/Guard-100/README.md#deutsch) (20 V, 5 A) und [Guard 240](USB-C/Guard-240/README.md#deutsch) (48 V, 5 A). Der [Smart Hub](USB-C/Smart-Hub/README.md#deutsch) verteilt die Leistung eines Netzteils auf vier USB-C-Ports, schaltet und misst jeden Port und arbeitet als USB-3.2-Gen-1-Hub. Firmware: ESPHome | Die Guards haben den Status Entwurf: Guard 60 ECO, Guard 100 und Guard 240 in der Fassung V1.1; Guard 60 in der Fassung V1.0. Der Smart Hub hat die Fassung V1.0 mit dem Status Entwurf. Alle Ströme sind gerechnet und nicht gemessen. Die Firmware ist gebaut, aber noch nicht auf echter Hardware getestet. |
| [Thread Border Router](Thread-Border-Router/README.md#deutsch) | Thread Border Router für Home Assistant mit Ethernet, Power over Ethernet und WLAN (ESP32-S3 mit ESP32-H2 als Thread-Funk) | Alpha, in Entwicklung: Die V1.0 und die V1.1 sind Entwürfe; die Firmware der V1.1 ist übersetzt, aber noch auf keiner Platine gelaufen. |

Weitere Platinen sind in Vorbereitung.

## Sprache

Dieses Repository ist auf Englisch geschrieben. Jede Seite hat am Ende eine deutsche Übersetzung zum Aufklappen. Ältere Fassungen bleiben im veröffentlichten Stand: Ihre Beschriftung auf der Platine, ihre Schaltplan-PDFs sowie einige Dokumente und Dateinamen sind deutsch. Neuere Fassungen sind englisch beschriftet.

## Was „Prototyp“ hier bedeutet

- Jede Fassung hat einen **Status**. „In Hardware geprüfte Fassung“ bedeutet: Die Fassung ist in Hardware getestet, und auf der Seite der Platine steht, was getestet ist. Der Zusatz „(teilweise)“ bedeutet: Nur ein Teil der Funktionen ist getestet. „Entwurf“ bedeutet: Die Fassung hat die automatischen Prüfungen des Entwurfs bestanden und ist nicht in Hardware getestet.
- **„In Hardware geprüft“ bedeutet nicht „fehlerfrei“.** Eine solche Fassung funktioniert, sie hat aber bekannte Fehler und Schwächen, so wie eine frühe Version einer Software. Diese Fehler stehen auf der Seite der jeweiligen Platine und sind in den neueren Fassungen korrigiert.
- **„Neuer“ bedeutet nicht „getestet“.** Die neueren Fassungen enthalten diese Korrekturen, sie haben aber den Status Entwurf. Ihre Änderungen sind berechnet und geprüft. Sie sind nicht in Hardware getestet und können Fehler enthalten, die noch nicht bekannt sind.
- Wer eine Platine nachbaut, wählt deshalb zwischen einer getesteten Fassung mit bekannten Fehlern und einer korrigierten Fassung ohne praktischen Test.
- Der Nachbau erfolgt auf eigene Verantwortung. Vor einer Bestellung ist die Tabelle der Fassungen zu lesen.

## Unterstützen

Dieses Projekt wird privat finanziert. Die aktuellen Fassungen haben den Status Entwurf (oben erklärt). Spenden werden für die Fertigung und den Test der Prototypen und für die Weiterentwicklung verwendet. Jede Unterstützung ist freiwillig und sehr willkommen.

- GoFundMe: <https://www.gofundme.com/f/platinen-furs-smart-home-prototypen-bauen-und-testen>
- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Rückmeldungen, Fehlerberichte und Erfahrungen aus dem Nachbau sind ebenso wertvoll.

## Lizenz

Alle Inhalte stehen unter der Lizenz [CC BY-NC-SA 4.0](LICENSE). Die Inhalte dürfen nachgebaut, geändert und weitergegeben werden, wenn der Verfasser genannt und dieselbe Lizenz verwendet wird. **Eine kommerzielle Nutzung ist nicht erlaubt.**

Ausnahmen:

- Die Ordner `firmware` des LED-Controllers enthalten Build-Einstellungen und Patches, die von WLED abgeleitet sind. Für diese Dateien gilt die Lizenz von WLED, die EUPL 1.2. Die fertigen Firmware-Images in diesen Ordnern enthalten außerdem Bibliotheken anderer Autoren, einige davon unter der GNU General Public License Version 3 (GPLv3). Die Images werden deshalb unter der GPLv3 weitergegeben. Die Datei `THIRD_PARTY_NOTICES.md` neben den Images nennt alle Komponenten, ihre Lizenzen und den Quellcode.
- Die Ordner `firmware` des IR-RF-Controllers enthalten ESPHome-Konfigurationen, meine eigene ESPHome-Komponente `ir_tx_limit` und ab der V2.6 meine eigene ESPHome-Komponente `dmx512_rx`. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit. Für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).
- Die Ordner `firmware` der DMX-Platinen enthalten ESPHome-Konfigurationen. Eine daraus übersetzte Firmware enthält die ESPHome-Laufzeit, die unter der GNU General Public License Version 3 (GPLv3) steht, die ESPHome-Komponente `dmx` aus dem Pull Request #23521 des ESPHome-Projekts, die Bibliothek esp_dmx (MIT-Lizenz) und ESP-IDF (Apache License 2.0). Für diese Dateien gilt die GPLv3. Die Lizenztexte von esp_dmx und ESP-IDF stehen in den Dateien `LICENSE-esp_dmx` und `LICENSE-esp-idf` jedes dieser Ordner. Die README jedes Ordners `firmware` nennt die Quellen und Lizenzen.
- Die `firmware`-Ordner der USB-C-Platinen enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten. Eine daraus übersetzte Firmware enthält die Laufzeitumgebung von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht, und ESP-IDF (Apache License 2.0). Für diese Dateien gilt die GPLv3. Der Lizenztext von ESP-IDF liegt in der Datei `LICENSE-esp-idf` in jedem dieser Ordner.
- Mein Logo, das RAMSET-Logo in den Schriftfeldern der Schaltpläne und meine Avatar-Grafik (einschließlich des Oktopus) fallen nicht unter die CC-Lizenz. Alle Rechte vorbehalten; sie dürfen nicht verwendet, verändert oder getrennt von den unveränderten Dokumenten, in denen sie vorkommen, weitergegeben werden.

Jeder Ordner `firmware` enthält eine eigene Datei `LICENSE`.

Die 3D-Ansichten der Platinen (`*_3d*.png`) sind mit Bauteilmodellen der KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und mit einfachen Körpern nach Datenblatt gerendert. Der Hinweis auf die KiCad-Bibliothek erfolgt freiwillig.

Verfasser: RamsetTV · Schaltpläne und Platinen erstellt mit EasyEDA Pro

## Namen und Marken

WLED, ESPHome, Home Assistant, Espressif und ESP32, EasyEDA, JLCPCB und LCSC sind Namen oder Marken ihrer jeweiligen Inhaber. Sie werden hier nur verwendet, um die Software, die Bauteile und die Werkzeuge zu beschreiben, mit denen die Platinen arbeiten. Dieses Projekt ist mit keinem dieser Projekte oder Unternehmen verbunden und wird von ihnen weder unterstützt noch gefördert.

</details>
