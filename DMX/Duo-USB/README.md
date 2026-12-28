<img src="../../images/banner/dmx-duo-usb.jpg" width="100%" alt="DMX Duo USB">

# DMX Duo USB

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The DMX Duo USB connects two DMX512 lines to the network. Both DMX ports are galvanically isolated, also from each other. Each port either receives or sends, as selected by the firmware, and has an XLR3 socket and an XLR5 socket, connected in parallel. The board is supplied through USB-C. The network connection is Wi-Fi. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The board belongs to the [DMX family](../README.md).

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.3/README.md">V1.3</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.3/schematic/">Schematic</a> · <a href="V1.3/manufacturing/README.md">Manufacturing data</a> · <a href="V1.3/firmware/README.md">Firmware</a> · <a href="V1.3/enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../images/DMX-Duo-USB_V1.3_3d.png" alt="3D view of the DMX Duo USB V1.3" width="640">

## Features

| Feature | |
|---|:---:|
| Two DMX512 ports, galvanically isolated <sub><sup>*1</sup></sub> | ✅ |
| DMX: sending or receiving, selected per port <sub><sup>*2</sup></sub> | ✅ |
| XLR sockets <sub><sup>*3</sup></sub> | ✅ |
| Termination 120 ohm <sub><sup>*4</sup></sub> | ✅ |
| Short-circuit detection on the DMX lines <sub><sup>*5</sup></sub> | ✅ |
| Wi-Fi <sub><sup>*6</sup></sub> | ✅ |
| Power supply through USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ |
| Electronic fuse at the power input <sub><sup>*8</sup></sub> | ✅ |
| Surge protection at the power input | ✅ |
| ESD protection at the USB-C data lines | ✅ |
| Firmware updates through the USB-C port | ✅ |
| Dimmable status LED and one LED per DMX port | ✅ |
| BOOT button | ✅ |
| Test points <sub><sup>*9</sup></sub> | ✅ |

Not available: LAN, Power over Ethernet (\*10) · Relay, infrared, radio · Bluetooth (\*11).

<details>
<summary><b>Notes *1 to *11</b></summary>

<sub>*1 Each port has its own isolated 5 V supply and is galvanically separated from the rest of the board and from the other port; the bus lines A and B have series resistors and a protection diode against overvoltage.</sub><br>
<sub>*2 The firmware selects the direction; after every start both ports receive.</sub><br>
<sub>*3 Per port one XLR3 socket and one XLR5 socket, all female, connected in parallel.</sub><br>
<sub>*4 Set with one jumper per port; the firmware can neither read nor change it.</sub><br>
<sub>*5 The board measures the current of each DMX side while sending. On a short circuit between the two data wires the firmware switches the driver of this port off, reports a fault and tries again every 30 seconds. A short circuit of a single wire to the DMX common, or another wiring fault, is recognised only when the average current exceeds the threshold; this depends on the transmitted values (design values, not measured).</sub><br>
<sub>*6 Wi-Fi of the ESP32-S3 module (2.4 GHz).</sub><br>
<sub>*7 5 V without negotiation (5.1 kohm at the CC lines); USB Power Delivery is not supported.</sub><br>
<sub>*8 Limits the current to about 1.2 A (design value, not measured), switches off at overvoltage and blocks reverse current into the source.</sub><br>
<sub>*9 14 test points for supplies and signals.</sub><br>
<sub>*10 The [DMX Duo LAN](../Duo-LAN/README.md) has both.</sub><br>
<sub>*11 The ESP32-S3 module has Bluetooth; the firmware does not use it.</sub>

</details>

## Revisions

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026‑12‑23 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.1](V1.1/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.2](V1.2/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.3](V1.3/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

V1.3 is the current revision; it differs from V1.2 only in the print. Circuit and parts are the same as in V1.1. Its firmware is built but has not been tested on real hardware; the files are in the folder [`firmware`](V1.3/firmware/README.md) of this revision.

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder of each revision is licensed under the GPLv3, see the `LICENSE` file in that folder. The library esp_dmx, which is contained in the ready-made firmware images, is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` in the same folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX Duo USB

Der DMX Duo USB verbindet zwei DMX512-Leitungen mit dem Netzwerk. Beide DMX-Anschlüsse sind galvanisch getrennt, auch voneinander. Jeder Anschluss empfängt oder sendet, je nach Einstellung der Firmware, und hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Die Platine wird über USB-C versorgt. Die Netzwerkverbindung ist WLAN. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.3/README.md#deutsch">V1.3</a></td><td align="center">27.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.3/schematic/">Schaltplan</a> · <a href="V1.3/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.3/firmware/README.md#deutsch">Firmware</a> · <a href="V1.3/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../images/DMX-Duo-USB_V1.3_3d.png" alt="3D-Ansicht des DMX Duo USB V1.3" width="640">

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Der DMX Duo USB verbindet zwei DMX512-Leitungen mit dem Netzwerk. Beide DMX-Anschlüsse sind galvanisch getrennt, auch voneinander. Jeder Anschluss empfängt oder sendet, je nach Einstellung der Firmware, und hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Die Platine wird über USB-C versorgt. Die Netzwerkverbindung ist WLAN. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine gehört zur [DMX-Familie](../README.md#deutsch).

</details>

## Funktionen

| Funktion | |
|---|:---:|
| Zwei DMX512-Anschlüsse, galvanisch getrennt <sub><sup>*1</sup></sub> | ✅ |
| DMX: Senden oder Empfangen, je Anschluss wählbar <sub><sup>*2</sup></sub> | ✅ |
| XLR-Buchsen <sub><sup>*3</sup></sub> | ✅ |
| Abschluss 120 Ohm <sub><sup>*4</sup></sub> | ✅ |
| Kurzschluss-Erkennung an den DMX-Leitungen <sub><sup>*5</sup></sub> | ✅ |
| WLAN <sub><sup>*6</sup></sub> | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ |
| Elektronische Sicherung am Versorgungseingang <sub><sup>*8</sup></sub> | ✅ |
| Überspannungsschutz am Versorgungseingang | ✅ |
| ESD-Schutz an den USB-C-Datenleitungen | ✅ |
| Firmware-Updates über den USB-C-Anschluss | ✅ |
| Dimmbare Status-LED und eine LED je DMX-Anschluss | ✅ |
| BOOT-Taster | ✅ |
| Testpunkte <sub><sup>*9</sup></sub> | ✅ |

Nicht vorhanden: LAN, Power over Ethernet (\*10) · Relais, Infrarot, Funk · Bluetooth (\*11).

<details>
<summary><b>Anmerkungen *1 bis *11</b></summary>

<sub>*1 Jeder Anschluss hat eine eigene getrennte 5-V-Versorgung und ist vom Rest der Platine und vom anderen Anschluss galvanisch getrennt; die Busleitungen A und B haben Vorwiderstände und eine Schutzdiode gegen Überspannung.</sub><br>
<sub>*2 Die Firmware wählt die Richtung; nach jedem Start empfangen beide Anschlüsse.</sub><br>
<sub>*3 Je Anschluss eine XLR3- und eine XLR5-Buchse, alle weiblich, parallel geschaltet.</sub><br>
<sub>*4 Mit einer Steckbrücke je Anschluss gesetzt; die Firmware kann ihn weder lesen noch ändern.</sub><br>
<sub>*5 Die Platine misst beim Senden den Strom jeder DMX-Seite. Bei einem Kurzschluss zwischen den beiden Datenadern schaltet die Firmware den Treiber dieses Anschlusses ab, meldet eine Störung und versucht es alle 30 Sekunden erneut. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse oder ein anderer Verdrahtungsfehler wird nur erkannt, wenn der mittlere Strom die Schwelle überschreitet; das hängt von den gesendeten Werten ab (Auslegungswerte, nicht gemessen).</sub><br>
<sub>*6 WLAN des Moduls ESP32-S3 (2,4 GHz).</sub><br>
<sub>*7 5 V ohne Aushandlung (5,1 kOhm an den CC-Leitungen); USB Power Delivery wird nicht unterstützt.</sub><br>
<sub>*8 Begrenzt den Strom auf etwa 1,2 A (Auslegungswert, nicht gemessen), schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle.</sub><br>
<sub>*9 14 Testpunkte für Versorgungen und Signale.</sub><br>
<sub>*10 Beides hat der [DMX Duo LAN](../Duo-LAN/README.md#deutsch).</sub><br>
<sub>*11 Das Modul ESP32-S3 hat Bluetooth; die Firmware nutzt es nicht.</sub>

</details>

## Fassungen

| Fassung | Datum | Status | Hier verfügbar |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 23.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-gedruckt, Entwurf) |
| [V1.1](V1.1/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-gedruckt, Entwurf) |
| [V1.2](V1.2/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-gedruckt, Entwurf) |
| [V1.3](V1.3/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-gedruckt, Entwurf) |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die V1.3 ist die aktuelle Fassung; sie unterscheidet sich von der V1.2 nur im Aufdruck. Schaltung und Bauteile sind dieselben wie bei der V1.1. Ihre Firmware ist gebaut, aber nicht auf echter Hardware getestet; die Dateien liegen im Ordner [`firmware`](V1.3/firmware/README.md#deutsch) dieser Fassung.

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` jeder Fassung steht unter der GPLv3, siehe die Datei `LICENSE` in diesem Ordner. Die Bibliothek esp_dmx, die in den fertigen Firmware-Abbildern enthalten ist, steht unter der MIT-Lizenz; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` im selben Ordner.

</details>
