<img src="../../images/banner/dmx-mini-lan.jpg" width="100%" alt="DMX Mini LAN">

# DMX Mini LAN

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The DMX Mini LAN connects one DMX512 line to the network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has an XLR3 socket and an XLR5 socket, connected in parallel. It is supplied through Power over Ethernet or through USB-C. The network connection is LAN (W5500) with Wi-Fi as second connection. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.4/README.md">V1.4</a></td><td align="center">2026‑12‑27</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.4/schematic/">Schematic</a> · <a href="V1.4/manufacturing/README.md">Manufacturing data</a> · <a href="V1.4/firmware/README.md">Firmware</a> · <a href="V1.4/enclosure/README.md">Enclosure</a></td></tr>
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

<a name="more-about-this-variant" id="more-about-this-variant"></a>

<details>
<summary><b>More about this variant</b></summary>

The DMX Mini LAN connects one DMX512 line to the network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has an XLR3 socket and an XLR5 socket, connected in parallel. It is supplied through Power over Ethernet or through USB-C. The network connection is LAN (W5500) with Wi-Fi as second connection. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The board belongs to the [DMX family](../README.md).

</details>

## Features

| Feature | |
|---|:---:|
| DMX512, galvanically isolated <sub><sup>*1</sup></sub> | ✅ |
| DMX: sending or receiving <sub><sup>*2</sup></sub> | ✅ |
| XLR sockets <sub><sup>*3</sup></sub> | ✅ |
| Termination 120 ohm <sub><sup>*4</sup></sub> | ✅ |
| LAN <sub><sup>*5</sup></sub> | ✅ |
| Power over Ethernet <sub><sup>*6</sup></sub> | ✅ |
| Power supply through USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ |
| Electronic fuses at the power inputs <sub><sup>*8</sup></sub> | ✅ |
| Surge protection at the power inputs <sub><sup>*9</sup></sub> | ✅ |
| ESD protection at the USB-C data lines | ✅ |
| Short-circuit detection on the DMX line <sub><sup>*14</sup></sub> | ✅ |
| Wi-Fi <sub><sup>*10</sup></sub> | ✅ |
| Firmware updates through the USB-C port | ✅ |
| Dimmable status LED and LED for the DMX channel | ✅ |
| LEDs of the RJ45 socket <sub><sup>*11</sup></sub> | ✅ |
| BOOT button | ✅ |
| Test points <sub><sup>*12</sup></sub> | ✅ |

Not available: Second DMX channel · Relay, infrared, radio · Bluetooth (\*13).

<details>
<summary><b>Notes *1 to *14</b></summary>

<sub>*1 The DMX port has its own isolated 5 V supply and is galvanically separated from the rest of the board; the bus lines A and B have series resistors and a protection diode against overvoltage (up to V1.1: one at each socket).</sub><br>
<sub>*2 The firmware selects the direction; after every start the port receives.</sub><br>
<sub>*3 One XLR3 socket and one XLR5 socket, both female, connected in parallel.</sub><br>
<sub>*4 Set with a jumper; the firmware can neither read nor change it.</sub><br>
<sub>*5 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*6 IEEE 802.3af through the RJ45 socket, PoE module with an output of 5 V; PoE has priority over USB-C, and the switch-over needs no firmware.</sub><br>
<sub>*7 5 V without negotiation (5.1 kohm at the CC lines); USB Power Delivery is not supported.</sub><br>
<sub>*8 One electronic fuse each for USB-C and PoE; each limits the current to about 2 A (design value, not measured), switches off at overvoltage and blocks reverse current into the source.</sub><br>
<sub>*9 Protection diodes against voltage spikes at the USB-C input (designed for operation at 5 V) and at the input of the PoE module.</sub><br>
<sub>*10 Wi-Fi of the ESP32-S3 module (2.4 GHz) as second connection in addition to LAN; from V1.2 the firmware switches it off while the LAN is connected.</sub><br>
<sub>*11 The LEDs show link and activity; the firmware dims them as a pair, with at least 5 % brightness.</sub><br>
<sub>*12 12 test points for supplies and signals.</sub><br>
<sub>*13 The ESP32-S3 module has Bluetooth; the firmware does not use it.</sub><br>
<sub>*14 The board measures the current of the DMX side while sending. On a short circuit between the two data wires the firmware switches the driver off, reports a fault and tries again every 30 seconds. A short circuit of a single wire to the DMX common, or another wiring fault, is recognised only when the average current exceeds the threshold; this depends on the transmitted values (design values, not measured). From V1.2.</sub>

</details>

## Revisions

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026‑12‑15 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, firmware configuration and firmware images, schematic; assembly drawing (coming soon); enclosure (3D-printed, design) |
| [V1.1](V1.1/README.md) | 2026‑12‑18 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.2](V1.2/README.md) | 2026‑12‑22 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.3](V1.3/README.md) | 2026‑12‑24 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |
| [V1.4](V1.4/README.md) | 2026‑12‑27 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, firmware configuration and firmware images, schematic; enclosure (3D-printed, design) |

<table>
<tr><td colspan="4"><b>Status marks</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Checked by calculation and design tools, not tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>A part of the functions is tested in hardware. Known faults are listed.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>All functions are tested in hardware.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>No longer developed, not recommended for new builds.</sub></td>
</tr>
</table>

V1.4 is the current revision; circuit and parts are the same as in V1.3. Its firmware is built but has not yet been tested on real hardware; the ready-made images are in the folder [`firmware`](V1.4/firmware/README.md) of this revision.

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder of each revision is licensed under the GPLv3, see the `LICENSE` file in that folder. The library esp_dmx, which is contained in the ready-made firmware images, is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` in the same folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX Mini LAN

Der DMX Mini LAN verbindet eine DMX512-Leitung mit dem Netzwerk. Der DMX-Anschluss ist galvanisch getrennt und empfängt oder sendet, je nach Einstellung der Firmware. Die Platine hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Sie wird über Power over Ethernet oder über USB-C versorgt. Die Netzwerkverbindung ist LAN (W5500) mit WLAN als zweiter Verbindung. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.4/README.md#deutsch">V1.4</a></td><td align="center">27.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.4/schematic/">Schaltplan</a> · <a href="V1.4/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.4/firmware/README.md#deutsch">Firmware</a> · <a href="V1.4/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<a name="weiteres-zu-dieser-variante" id="weiteres-zu-dieser-variante"></a>

<details>
<summary><b>Weiteres zu dieser Variante</b></summary>

Der DMX Mini LAN verbindet eine DMX512-Leitung mit dem Netzwerk. Der DMX-Anschluss ist galvanisch getrennt und empfängt oder sendet, je nach Einstellung der Firmware. Die Platine hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Sie wird über Power over Ethernet oder über USB-C versorgt. Die Netzwerkverbindung ist LAN (W5500) mit WLAN als zweiter Verbindung. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine gehört zur [DMX-Familie](../README.md#deutsch).

</details>

## Funktionen

| Funktion | |
|---|:---:|
| DMX512, galvanisch getrennt <sub><sup>*1</sup></sub> | ✅ |
| DMX: Senden oder Empfangen <sub><sup>*2</sup></sub> | ✅ |
| XLR-Buchsen <sub><sup>*3</sup></sub> | ✅ |
| Abschluss 120 Ohm <sub><sup>*4</sup></sub> | ✅ |
| LAN <sub><sup>*5</sup></sub> | ✅ |
| Power over Ethernet <sub><sup>*6</sup></sub> | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*7</sup></sub> | ✅ |
| Elektronische Sicherungen an den Versorgungseingängen <sub><sup>*8</sup></sub> | ✅ |
| Überspannungsschutz an den Versorgungseingängen <sub><sup>*9</sup></sub> | ✅ |
| ESD-Schutz an den USB-C-Datenleitungen | ✅ |
| Kurzschluss-Erkennung an der DMX-Leitung <sub><sup>*14</sup></sub> | ✅ |
| WLAN <sub><sup>*10</sup></sub> | ✅ |
| Firmware-Updates über den USB-C-Anschluss | ✅ |
| Dimmbare Status-LED und LED für den DMX-Kanal | ✅ |
| LEDs der RJ45-Buchse <sub><sup>*11</sup></sub> | ✅ |
| Taster BOOT | ✅ |
| Testpunkte <sub><sup>*12</sup></sub> | ✅ |

Nicht vorhanden: Zweiter DMX-Kanal · Relais, Infrarot, Funk · Bluetooth (\*13).

<details>
<summary><b>Anmerkungen *1 bis *14</b></summary>

<sub>*1 Der DMX-Anschluss hat eine eigene, galvanisch getrennte 5-V-Versorgung und ist galvanisch vom Rest der Platine getrennt; die Busleitungen A und B haben Vorwiderstände und eine Schutzdiode gegen Überspannung (bis V1.1: eine an jeder Buchse).</sub><br>
<sub>*2 Die Firmware wählt die Richtung; nach jedem Start empfängt der Anschluss.</sub><br>
<sub>*3 Eine XLR3-Buchse und eine XLR5-Buchse, beide weiblich, parallel geschaltet.</sub><br>
<sub>*4 Mit einer Steckbrücke gesetzt; die Firmware kann ihn weder lesen noch ändern.</sub><br>
<sub>*5 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*6 IEEE 802.3af über die RJ45-Buchse, PoE-Modul mit 5 V Ausgangsspannung; PoE hat Vorrang vor USB-C, die Umschaltung braucht keine Firmware.</sub><br>
<sub>*7 5 V ohne Aushandlung (5,1 kOhm an den CC-Leitungen); USB Power Delivery wird nicht unterstützt.</sub><br>
<sub>*8 Je eine elektronische Sicherung für USB-C und PoE; jede begrenzt den Strom auf etwa 2 A (Auslegungswert, nicht gemessen), schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle.</sub><br>
<sub>*9 Schutzdioden gegen Spannungsspitzen am USB-C-Eingang (ausgelegt für den Betrieb mit 5 V) und am Eingang des PoE-Moduls.</sub><br>
<sub>*10 WLAN des ESP32-S3-Moduls (2,4 GHz) als zweite Verbindung neben LAN; ab der V1.2 schaltet die Firmware es aus, solange das LAN verbunden ist.</sub><br>
<sub>*11 Die LEDs zeigen Verbindung und Aktivität; die Firmware dimmt sie als Paar, mit mindestens 5 % Helligkeit.</sub><br>
<sub>*12 12 Testpunkte für Versorgungen und Signale.</sub><br>
<sub>*13 Das ESP32-S3-Modul hat Bluetooth; die Firmware nutzt es nicht.</sub><br>
<sub>*14 Die Platine misst beim Senden den Strom der DMX-Seite. Bei einem Kurzschluss zwischen den beiden Datenadern schaltet die Firmware den Treiber ab, meldet eine Störung und versucht es alle 30 Sekunden erneut. Ein Kurzschluss einer einzelnen Ader gegen die DMX-Masse oder ein anderer Verdrahtungsfehler wird nur erkannt, wenn der mittlere Strom die Schwelle überschreitet; das hängt von den gesendeten Werten ab (Auslegungswerte, nicht gemessen). Ab der V1.2.</sub>

</details>

## Fassungen

| Fassung | Datum | Status | Hier verfügbar |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 15.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Bestückungsplan (folgt); Gehäuse (3D-Druck, Entwurf) |
| [V1.1](V1.1/README.md#deutsch) | 18.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-Druck, Entwurf) |
| [V1.2](V1.2/README.md#deutsch) | 22.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-Druck, Entwurf) |
| [V1.3](V1.3/README.md#deutsch) | 24.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-Druck, Entwurf) |
| [V1.4](V1.4/README.md#deutsch) | 27.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Fertigungsdaten für JLCPCB und für andere Hersteller, Bestückungsplan, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Gehäuse (3D-Druck, Entwurf) |

<table>
<tr><td colspan="4"><b>Statusmarken</b></td></tr>
<tr>
<td width="25%" align="center" valign="top"><img src="../../images/status/design.svg" height="20" alt="DESIGN"><br><sub>Mit Rechnung und Entwurfswerkzeugen geprüft, nicht in Hardware getestet.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br><sub>Ein Teil der Funktionen ist in Hardware getestet. Bekannte Fehler sind aufgeführt.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/tested.svg" height="20" alt="TESTED"><br><sub>Alle Funktionen sind in Hardware geprüft.</sub></td>
<td width="25%" align="center" valign="top"><img src="../../images/status/discontinued.svg" height="20" alt="DISCONTINUED"><br><sub>Nicht mehr weiterentwickelt, für Neubauten nicht empfohlen.</sub></td>
</tr>
</table>

Die V1.4 ist die aktuelle Fassung; Schaltung und Bauteile sind dieselben wie bei der V1.3. Ihre Firmware ist gebaut, aber noch nicht auf echter Hardware getestet; die fertigen Abbilder liegen im Ordner [`firmware`](V1.4/firmware/README.md#deutsch) dieser Fassung.

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` jeder Fassung steht unter der GPLv3, siehe die Datei `LICENSE` in diesem Ordner. Die Bibliothek esp_dmx, die in den fertigen Firmware-Abbildern enthalten ist, steht unter der MIT-Lizenz; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` im selben Ordner.

</details>
