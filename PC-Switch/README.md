<img src="../images/banner/pc-switch.jpg" width="100%" alt="PC-Switch, picture: 3D view of V1.0.0">

# PC-Switch

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The PC-Switch switches a computer on and off from Home Assistant. It is installed inside the computer case, between the buttons of the case and the mainboard, and is operated over Wi-Fi. The firmware is ESPHome.

## Current board

<table>
<tr>
<td width="50%" valign="top">
<a href="V1.0.0/README.md"><img src="../images/tiles/pc-switch.jpg" width="100%" alt="3D: PC-Switch"></a><br>
<b><a href="V1.0.0/README.md">PC-Switch V1.0.0</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Power and reset button over Wi-Fi, display of the running state, supply from the standby voltage, the internal USB or USB-C, socket for an external antenna, 61.5 × 38 mm.<br>
<sub>Newest revision: V1.0.0, with schematic, manufacturing data, firmware and holder.</sub>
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

<a name="how-it-works" id="how-it-works"></a>

## How it works

- **The buttons and LEDs of the case stay connected to the mainboard.** The lines run directly through the board. Two isolated solid state relays lie in parallel with the power button and the reset button.
- **The board sees whether the computer is running.** It reads the power LED output of the mainboard. "Power on" therefore works only while the computer is off, "Shut down" only while it is running.
- **The board needs 5 V while the computer is off.** The recommended source is the standby voltage of the power supply unit, led out by an adapter in the 24-pin cable. The internal USB header or USB-C are also possible.

The pin assignment, the installation and the safety information are on the [page of the revision](V1.0.0/README.md).

## Revisions

| Revision | Date | Status |
|---|---|---|
| [V1.0.0](V1.0.0/README.md) | 2027-01-01 | Design |

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). For the `firmware` folders the GNU General Public License version 3 (GPLv3) applies.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# PC-Switch

Der PC-Switch schaltet einen Computer aus Home Assistant ein und aus. Er sitzt im Computergehäuse zwischen den Tastern des Gehäuses und dem Mainboard und wird über WLAN bedient. Die Firmware ist ESPHome.

## Aktuelle Platine

<table>
<tr>
<td width="50%" valign="top">
<a href="V1.0.0/README.md#deutsch"><img src="../images/tiles/pc-switch.jpg" width="100%" alt="3D: PC-Switch"></a><br>
<b><a href="V1.0.0/README.md#deutsch">PC-Switch V1.0.0</a></b><br>
<img src="../images/status/design.svg" height="20" alt="DESIGN"><br>
Ein- und Reset-Taster über WLAN, Anzeige des Betriebszustands, Versorgung aus der Bereitschaftsspannung, dem internen USB oder USB-C, Buchse für eine externe Antenne, 61,5 × 38 mm.<br>
<sub>Neueste Fassung: V1.0.0, mit Schaltplan, Fertigungsdaten, Firmware und Halter.</sub>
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

<a name="funktionsweise" id="funktionsweise"></a>

## Funktionsweise

- **Die Taster und LEDs des Gehäuses bleiben mit dem Mainboard verbunden.** Die Leitungen laufen direkt durch die Platine. Parallel zum Ein- und zum Reset-Taster liegt je ein isoliertes Halbleiterrelais.
- **Die Platine sieht, ob der Computer läuft.** Sie liest den Power-LED-Ausgang des Mainboards. „Power on“ wirkt deshalb nur bei ausgeschaltetem Computer, „Shut down“ nur bei laufendem.
- **Die Platine braucht 5 V, während der Computer aus ist.** Empfohlen ist die Bereitschaftsspannung des Netzteils, herausgeführt durch einen Adapter im 24-poligen Kabel. Auch der interne USB-Anschluss und USB-C sind möglich.

Die Stiftbelegung, der Einbau und die Sicherheitshinweise stehen auf der [Seite der Fassung](V1.0.0/README.md#deutsch).

## Fassungen

| Fassung | Datum | Status |
|---|---|---|
| [V1.0.0](V1.0.0/README.md#deutsch) | 01.01.2027 | Entwurf |

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Für die Ordner `firmware` gilt die GNU General Public License Version 3 (GPLv3).

</details>
