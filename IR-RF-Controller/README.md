<img src="../images/banner/ir-rf-controller.jpg" width="100%" alt="IR-RF-Controller">

# IR-RF-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The IR-RF-Controller controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome.

> [!WARNING]
> **Prototypes, work in progress.** Only the Dev has a revision that is verified in hardware (V1.1.0, partly). V1.1.0 has faults; they are listed on the page of the [Dev](Dev/README.md#known-issues) and are corrected in the newer revisions. All other revisions have the status design. The ready-made firmware images are built but have not yet been tested on real hardware.

## Variants

<table>
<tr>
<td width="50%" valign="top">
<a href="Dev/"><img src="../images/tiles/ir-rf-controller-dev.jpg" width="100%" alt="3D: Dev"></a><br>
<b><a href="Dev/">Dev</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"> <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
Plug-in ESP32 DevKitC (38 pins), supply through USB-C; from V2.6.0 separate DMX ports for input and output<br>
<sub>Newest revision: V2.8.3<br>V1.1.0 is partly tested and has known faults.</sub>
</td>
<td width="50%" valign="top">
<a href="Pro/"><img src="../images/tiles/ir-rf-controller-pro.jpg" width="100%" alt="3D: Pro"></a><br>
<b><a href="Pro/">Pro</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Soldered ESP32-S3 module, LAN with Power over Ethernet; separate DMX ports for input and output<br>
<sub>Newest revision: V3.1.3</sub>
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

<a name="revisions" id="revisions"></a><a name="known-issues" id="known-issues"></a><a name="what-has-been-tested-on-v11" id="what-has-been-tested-on-v11"></a><a name="what-has-been-tested-on-v110" id="what-has-been-tested-on-v110"></a>

The revision tables, the known issues of V1.1.0 and the test results are on the pages of the variants: [revisions of the Dev](Dev/README.md#revisions), [known issues](Dev/README.md#known-issues), [what has been tested on V1.1.0](Dev/README.md#what-has-been-tested-on-v110), [revisions of the Pro](Pro/README.md#revisions).

## Comparison

The values are design values of the revisions in the table and have not been measured on a board.

| | Dev | Pro |
|---|:---:|:---:|
| Preview | <a href="Dev/"><img src="images/preview/Dev.png" width="130" alt="3D view: IR-RF-Controller Dev V2.8.3"></a> | <a href="Pro/"><img src="images/preview/Pro.png" width="130" alt="3D view: IR-RF-Controller Pro V3.1.3"></a> |
| Revision in this table | V2.8.3 | V3.1.3 |
| ESP module | ESP32 DevKitC (38 pins), plug-in | ESP32-S3, soldered |
| 3.3 V supply of the board | switching regulator | switching regulator |
| Size in mm | 94 × 94 | 94 × 94 |
| Wi-Fi (2.4 GHz) | ✅ | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ | ✅ |
| Radio 433 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ |
| Radio 868 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ |
| DMX512, galvanically isolated <sub><sup>*3</sup></sub> | ✅ | ✅ |
| Infrared transmitter <sub><sup>*4</sup></sub> | ✅ | ✅ |
| 3.5 mm socket for an external infrared transmitter <sub><sup>*5</sup></sub> | ✅ | ✅ |
| Infrared receiver <sub><sup>*6</sup></sub> | ✅ | ✅ |
| Relay output <sub><sup>*7</sup></sub> | ✅ | ✅ |
| Push button | ✅ | ✅ |
| Expansion header (3.3 V) <sub><sup>*8</sup></sub> | ✅ | ✅ |
| Power supply via USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ | ✅ |
| Firmware updates through USB <sub><sup>*10</sup></sub> | ✅ | ✅ |
| Switch for DMX: loop-through (THRU) or termination (TERM) | ✅ | ✅ |
| Short-circuit detection on DMX OUT <sub><sup>*11</sup></sub> | ✅ | ✅ |
| Measurement of the 5 V supply <sub><sup>*12</sup></sub> | ✅ | ❌ |
| LAN <sub><sup>*13</sup></sub> | ❌ | ✅ |
| Power over Ethernet <sub><sup>*14</sup></sub> | ❌ | ✅ |

Not available: Thread · Outputs for addressable LED strips · Current and power measurement · Temperature sensor · Fan connector · Microphone connector · Motion sensor connector · Power supply 12–24 V.

<details>
<summary><b>Notes *1 to *14</b></summary>

<sub>*1 Bluetooth of the ESP32 module; ESPHome can use it as a Bluetooth proxy for Home Assistant.</sub><br>
<sub>*2 One CC1101 radio module per frequency, each with its own antenna connector.</sub><br>
<sub>*3 XLR connectors, galvanically isolated from the rest of the board: separate ports DMX IN and DMX OUT, each with its own transceiver. The isolated DMX supply has a filter (inductor before the DC/DC converter, capacitor across the isolation barrier).</sub><br>
<sub>*4 Four infrared LEDs on the board.</sub><br>
<sub>*5 The socket is protected against electrostatic discharge (ESD).</sub><br>
<sub>*6 For learning the codes of remote controls.</sub><br>
<sub>*7 Changeover contact (COM, NO, NC) on a 3-pin terminal, for low voltage only; printed on the board: max 30 V DC / 2 A.</sub><br>
<sub>*8 Pin header J4 for accessories with 3.3 V. Dev: 3.3 V through a resettable fuse (200 mA hold current), one output (TX), one input (EXT), ESD protection. Pro: 3.3 V through a resettable fuse (200 mA hold current), UART (TX, RX), ESD protection.</sub><br>
<sub>*9 Dev: supply only, no data; resettable fuse (2 A hold current) and a protection diode against voltage spikes; a supply of at least 5 V is required. Pro: supply and USB data; electronic fuse that switches off at overvoltage and blocks reverse current into the source; protection diode against voltage spikes.</sub><br>
<sub>*10 Dev: through the USB port of the plug-in DevKit. Pro: through the USB-C port of the board.</sub><br>
<sub>*11 The board measures the current of the isolated supply of DMX OUT. On a short circuit or a wiring fault the firmware switches the transmitter off and tries again after 30 seconds. Design values, not measured.</sub><br>
<sub>*12 GPIO36 measures the 5 V supply through a voltage divider; the jumper JP1 selects between this measurement and an input on the expansion header.</sub><br>
<sub>*13 Ethernet 10/100 Mbit/s through an RJ45 socket.</sub><br>
<sub>*14 IEEE 802.3af through the RJ45 socket; USB-C and PoE may be connected at the same time, PoE has priority.</sub>

</details>

<details>
<summary><b>Revisions and available files of each variant</b></summary>

The IR-RF-Controller controls devices by radio (433 and 868 MHz), by infrared and by DMX512. It is operated from Home Assistant. The firmware is ESPHome. In the variant IR-RF-Controller Dev (revisions V1.1.0 to V2.8.3), the ESP32 DevKitC module (38 pins) is plugged into socket strips on the board. The board is supplied with 5 V through USB-C. From revision V2.6.0 the board has separate DMX ports for input and output. The variant IR-RF-Controller Pro (revisions V3.0.0 to V3.1.3) carries a soldered ESP32-S3 module instead of the plug-in DevKit and additionally has a network port with Power over Ethernet.

| Variant | Short description | State |
|---|---|---|
| [Dev](Dev/) | plug-in ESP32 DevKitC (38 pins), supply through USB-C; from V2.6.0 separate DMX ports for input and output | Revisions V1.1.0 (partly verified in hardware), V1.2.0, V1.3.0, V1.4.0, V2.0.0, V2.1.0, V2.2.0, V2.3.0, V2.4.0, V2.5.0, V2.6.0, V2.7.0, V2.8.0, V2.8.1, V2.8.2 and V2.8.3; all except V1.1.0 with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available for every revision. |
| [Pro](Pro/) | soldered ESP32-S3 module, LAN with Power over Ethernet; separate DMX ports for input and output | Revisions V3.0.0, V3.1.0, V3.1.1, V3.1.2 and V3.1.3, all with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available for every revision. |

</details>

<a name="notes-on-the-table" id="notes-on-the-table"></a>

<details>
<summary><b>Notes on the table</b></summary>

- The values in the table are design values of the revision in the row "Revision in this table".
- The features of the older revisions are compared on the page of the [Dev](Dev/README.md#features).
- The preview pictures are 3D views of these revisions, rendered from their Gerber, BOM and placement files. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. A click on a picture opens the page of the board.
- Each revision has its own folder `enclosure/` with the print files and source files for the 3D-printed enclosure of this revision. The overview of all enclosures of the Dev and the Pro is in the folder [`enclosure/`](enclosure/README.md).

</details>

<details>
<summary><b>Names changed on 2026-12-10, older links</b></summary>

**Names changed on 2026-12-10.** The revisions are now grouped by variant: the folder [`Dev/`](Dev/) contains the revisions V1.1.0 to V2.8.3 with a plug-in ESP32 DevKit (IR-RF-Controller Dev, formerly "IR-RF-Controller"), and the folder [`Pro/`](Pro/) contains the revisions V3.0.0 to V3.1.3 with a soldered ESP32-S3 module (IR-RF-Controller Pro, formerly the folder `V3.0-Pro`). Older links to the folders `V1.1` to `V2.6` and `V3.0-Pro` no longer work. The text printed on the boards and the manufacturing files of the revisions V1.1.0 to V2.8.0, as well as the schematic PDFs of V1.1.0 to V2.6.0, carry the name "IR-RF-Controller" without the addition "Dev".

</details>

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders contain ESPHome configurations and my own ESPHome components; for these files the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# IR-RF-Controller

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome.

> **⚠️ Warnung**
>
> **Prototypen, Work in Progress.** Nur die Dev hat eine Fassung, die in Hardware geprüft ist (V1.1.0, teilweise). Die V1.1.0 hat Fehler; sie stehen auf der Seite der [Dev](Dev/README.md#deutsch) und sind in den neueren Fassungen korrigiert. Alle anderen Fassungen haben den Status Entwurf. Die fertigen Firmware-Images sind gebaut, aber noch nicht auf echter Hardware getestet.

## Varianten

<table>
<tr>
<td width="50%" valign="top">
<a href="Dev/README.md#deutsch"><img src="../images/tiles/ir-rf-controller-dev.jpg" width="100%" alt="3D: Dev"></a><br>
<b><a href="Dev/README.md#deutsch">Dev</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"> <img src="../images/status/tested-partly.svg" height="20" alt="TESTED (PARTLY)"><br>
Gestecktes ESP32 DevKitC (38 Pin), Versorgung über USB-C; ab V2.6.0 getrennte DMX-Anschlüsse für Eingang und Ausgang<br>
<sub>Neueste Fassung: V2.8.3<br>V1.1.0 ist teilweise geprüft und hat bekannte Fehler.</sub>
</td>
<td width="50%" valign="top">
<a href="Pro/README.md#deutsch"><img src="../images/tiles/ir-rf-controller-pro.jpg" width="100%" alt="3D: Pro"></a><br>
<b><a href="Pro/README.md#deutsch">Pro</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Aufgelötetes ESP32-S3-Modul, LAN mit Power over Ethernet; getrennte DMX-Anschlüsse für Eingang und Ausgang<br>
<sub>Neueste Fassung: V3.1.3</sub>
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

Die Tabellen der Fassungen, die bekannten Fehler der V1.1.0 und die Testergebnisse stehen auf den Seiten der Varianten: [Dev](Dev/README.md#deutsch) und [Pro](Pro/README.md#deutsch).

## Vergleich

Die Werte sind Auslegungswerte der Fassungen in der Tabelle und nicht an einer Platine gemessen.

| | Dev | Pro |
|---|:---:|:---:|
| Vorschau | <a href="Dev/README.md#deutsch"><img src="images/preview/Dev.png" width="130" alt="3D-Ansicht: IR-RF-Controller Dev V2.8.3"></a> | <a href="Pro/README.md#deutsch"><img src="images/preview/Pro.png" width="130" alt="3D-Ansicht: IR-RF-Controller Pro V3.1.3"></a> |
| Fassung in dieser Tabelle | V2.8.3 | V3.1.3 |
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32-S3, aufgelötet |
| 3,3-V-Versorgung der Platine | Schaltregler | Schaltregler |
| Größe in mm | 94 × 94 | 94 × 94 |
| WLAN (2,4 GHz) | ✅ | ✅ |
| Bluetooth <sub><sup>*1</sup></sub> | ✅ | ✅ |
| Funk 433 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ |
| Funk 868 MHz <sub><sup>*2</sup></sub> | ✅ | ✅ |
| DMX512, galvanisch getrennt <sub><sup>*3</sup></sub> | ✅ | ✅ |
| Infrarot-Sender <sub><sup>*4</sup></sub> | ✅ | ✅ |
| 3,5-mm-Buchse für einen externen Infrarot-Sender <sub><sup>*5</sup></sub> | ✅ | ✅ |
| Infrarot-Empfänger <sub><sup>*6</sup></sub> | ✅ | ✅ |
| Relaisausgang <sub><sup>*7</sup></sub> | ✅ | ✅ |
| Taster | ✅ | ✅ |
| Erweiterungsanschluss (3,3 V) <sub><sup>*8</sup></sub> | ✅ | ✅ |
| Stromversorgung über USB-C (5 V) <sub><sup>*9</sup></sub> | ✅ | ✅ |
| Firmware-Updates über USB <sub><sup>*10</sup></sub> | ✅ | ✅ |
| Schalter für DMX: Durchschleifen (THRU) oder Abschluss (TERM) | ✅ | ✅ |
| Kurzschluss-Erkennung an DMX OUT <sub><sup>*11</sup></sub> | ✅ | ✅ |
| Messung der 5-V-Versorgung <sub><sup>*12</sup></sub> | ✅ | ❌ |
| LAN <sub><sup>*13</sup></sub> | ❌ | ✅ |
| Power over Ethernet <sub><sup>*14</sup></sub> | ❌ | ✅ |

Nicht vorhanden: Thread · Ausgänge für adressierbare LED-Streifen · Messung von Strom und Leistung · Temperatursensor · Lüfteranschluss · Mikrofonanschluss · Anschluss für Bewegungsmelder · Stromversorgung 12–24 V.

<details>
<summary><b>Anmerkungen *1 bis *14</b></summary>

<sub>*1 Bluetooth des ESP32-Moduls; ESPHome kann es als Bluetooth-Proxy für Home Assistant nutzen.</sub><br>
<sub>*2 Ein Funkmodul CC1101 je Frequenz, jedes mit eigenem Antennenanschluss.</sub><br>
<sub>*3 XLR-Anschlüsse, galvanisch vom Rest der Platine getrennt: getrennte Anschlüsse DMX IN und DMX OUT mit je einem eigenen Baustein. Die getrennte DMX-Versorgung hat ein Filter (Spule vor dem Gleichspannungswandler, Kondensator über die Trennstelle).</sub><br>
<sub>*4 Vier Infrarot-LEDs auf der Platine.</sub><br>
<sub>*5 Die Buchse ist gegen elektrostatische Entladung (ESD) geschützt.</sub><br>
<sub>*6 Zum Anlernen der Codes von Fernbedienungen.</sub><br>
<sub>*7 Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme, nur für Kleinspannung; Aufdruck auf der Platine: max. 30 V DC / 2 A.</sub><br>
<sub>*8 Stiftleiste J4 für Zubehör mit 3,3 V. Dev: 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), ein Ausgang (TX), ein Eingang (EXT), ESD-Schutz. Pro: 3,3 V über eine rückstellende Sicherung (Haltestrom 200 mA), UART (TX, RX), ESD-Schutz.</sub><br>
<sub>*9 Dev: nur Versorgung, keine Daten; rückstellende Sicherung (Haltestrom 2 A) und eine Schutzdiode gegen Spannungsspitzen; eine Versorgung von mindestens 5 V ist erforderlich. Pro: Versorgung und USB-Daten; elektronische Sicherung, die bei Überspannung abschaltet und Rückstrom in die Quelle sperrt; Schutzdiode gegen Spannungsspitzen.</sub><br>
<sub>*10 Dev: über den USB-Anschluss des gesteckten DevKits. Pro: über den USB-C-Anschluss der Platine.</sub><br>
<sub>*11 Die Platine misst den Strom der getrennten Versorgung von DMX OUT. Bei einem Kurzschluss oder Verdrahtungsfehler schaltet die Firmware den Sender ab und versucht es nach 30 Sekunden erneut. Auslegungswerte, nicht gemessen.</sub><br>
<sub>*12 GPIO36 misst die 5-V-Versorgung über einen Spannungsteiler; der Jumper JP1 wählt zwischen dieser Messung und einem Eingang am Erweiterungsanschluss.</sub><br>
<sub>*13 Ethernet 10/100 Mbit/s über eine RJ45-Buchse.</sub><br>
<sub>*14 IEEE 802.3af über die RJ45-Buchse; USB-C und PoE dürfen gleichzeitig angeschlossen sein, PoE hat Vorrang.</sub>

</details>

<details>
<summary><b>Fassungen und vorhandene Dateien jeder Variante</b></summary>

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. In der Variante IR-RF-Controller Dev (Fassungen V1.1.0 bis V2.8.3) wird das Modul ESP32 DevKitC (38 Pin) auf Buchsenleisten der Platine gesteckt. Die Platine wird über USB-C mit 5 V versorgt. Ab der Fassung V2.6.0 hat die Platine getrennte DMX-Anschlüsse für Eingang und Ausgang. Die Variante IR-RF-Controller Pro (Fassungen V3.0.0 bis V3.1.3) trägt statt des gesteckten DevKits ein aufgelötetes ESP32-S3-Modul und hat zusätzlich einen Netzwerkanschluss mit Power over Ethernet.

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Dev](Dev/README.md#deutsch) | gestecktes ESP32 DevKitC (38 Pin), Versorgung über USB-C; ab V2.6.0 getrennte DMX-Anschlüsse für Eingang und Ausgang | Fassungen V1.1.0 (teilweise in Hardware geprüft), V1.2.0, V1.3.0, V1.4.0, V2.0.0, V2.1.0, V2.2.0, V2.3.0, V2.4.0, V2.5.0, V2.6.0, V2.7.0, V2.8.0, V2.8.1, V2.8.2 und V2.8.3; alle außer der V1.1.0 mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind für jede Fassung vorhanden. |
| [Pro](Pro/README.md#deutsch) | aufgelötetes ESP32-S3-Modul, LAN mit Power over Ethernet; getrennte DMX-Anschlüsse für Eingang und Ausgang | Fassungen V3.0.0, V3.1.0, V3.1.1, V3.1.2 und V3.1.3, alle mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind für jede Fassung vorhanden. |

</details>

<a name="hinweise-zur-tabelle" id="hinweise-zur-tabelle"></a>

<details>
<summary><b>Hinweise zur Tabelle</b></summary>

- Die Werte in der Tabelle sind Auslegungswerte der Fassung in der Zeile „Fassung in dieser Tabelle“.
- Die Funktionen der älteren Fassungen sind auf der Seite der [Dev](Dev/README.md#deutsch) verglichen.
- Die Vorschaubilder sind 3D-Ansichten dieser Fassungen, gerendert aus ihren Gerber-, Stücklisten- und Bestückungsdateien. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Ein Klick auf ein Bild öffnet die Seite der Platine.
- Jede Fassung hat einen eigenen Ordner `enclosure/` mit den Druckdateien und Quelldateien für das 3D-gedruckte Gehäuse dieser Fassung. Die Übersicht über alle Gehäuse der Dev und der Pro steht im Ordner [`enclosure/`](enclosure/README.md#deutsch).

</details>

<details>
<summary><b>Umbenennung am 10.12.2026, ältere Links</b></summary>

**Umbenennung am 10.12.2026.** Die Fassungen sind jetzt nach Varianten geordnet: Der Ordner [`Dev/`](Dev/README.md#deutsch) enthält die Fassungen V1.1.0 bis V2.8.3 mit gestecktem ESP32 DevKit (IR-RF-Controller Dev, früher „IR-RF-Controller“), und der Ordner [`Pro/`](Pro/README.md#deutsch) enthält die Fassungen V3.0.0 bis V3.1.3 mit aufgelötetem ESP32-S3-Modul (IR-RF-Controller Pro, früher der Ordner `V3.0-Pro`). Ältere Links auf die Ordner `V1.1` bis `V2.6` und `V3.0-Pro` funktionieren nicht mehr. Der Aufdruck auf den Platinen und die Fertigungsdateien der Fassungen V1.1.0 bis V2.8.0 sowie die Schaltplan-PDF der Fassungen V1.1.0 bis V2.6.0 tragen den Namen „IR-RF-Controller“ ohne den Zusatz „Dev“.

</details>

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` enthalten ESPHome-Konfigurationen und meine eigenen ESPHome-Komponenten; für diese Dateien gilt die GNU General Public License Version 3 (GPLv3).

</details>
