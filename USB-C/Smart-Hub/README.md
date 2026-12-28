<img src="../../images/banner/usb-c-smart-hub.jpg" width="100%" alt="Smart Hub">

# Smart Hub

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The Smart Hub distributes the power of one USB-C power supply to four USB-C ports. Every port can be switched on and off from Home Assistant, and voltage, current and power are measured for each port. In addition, the four ports work as a USB 3.2 Gen 1 hub for a computer. The firmware is based on ESPHome. The board works without a computer, but not without the power supply.

Current per port: the firmware releases 2.3 A at all four ports at the same time as a mean value of 10 s, with the fan and up to 45 °C air temperature in the enclosure. **This value is calculated, not measured.** The release requires the fan and the enclosure to reach the calculated air flow (about 27 W/m²K); with less cooling, or if the temperature sensors read too high, the firmware reduces the ports to 1.5 A earlier. Higher currents are not released. Without a running fan the ports announce the USB default current (at most 0.9 A), and all ports together may draw 2.2 A.

> [!WARNING]
> **Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works. Known open points are listed on the page of the revision.

## Newest revision

<table>
<tr><th>Revision</th><th>Date</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.0/README.md">V1.0</a></td><td align="center">2026‑12‑25</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Files:</b> <a href="V1.0/schematic/">Schematic</a> · <a href="V1.0/manufacturing/README.md">Manufacturing data</a> · <a href="V1.0/firmware/README.md">Firmware</a> · <a href="V1.0/enclosure/README.md">Enclosure</a></td></tr>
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

<img src="../images/Smart-Hub_V1.0_3d.png" alt="3D view of the Smart Hub V1.0" width="640">

<details>
<summary><b>Origin of the pictures</b></summary>

*3D view, rendered from the Gerber, BOM and placement files of this revision.*

</details>

## Features

| Feature | |
|---|:---:|
| Four USB-C ports, switched individually from Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Measurement of voltage, current and power per port and at the input <sub><sup>*2</sup></sub> | ✅ |
| Supply from a USB Power Delivery power supply up to 20 V <sub><sup>*3</sup></sub> | ✅ |
| Distribution of the available power by rank <sub><sup>*4</sup></sub> | ✅ |
| USB data hub 5 Gbit/s <sub><sup>*5</sup></sub> | ✅ |
| Own 5 V converter for each port | ✅ |
| Current limiter in every port | ✅ |
| Overvoltage shutdown in hardware <sub><sup>*6</sup></sub> | ✅ |
| Temperature shutdown in hardware <sub><sup>*7</sup></sub> | ✅ |
| Fan with speed monitoring <sub><sup>*8</sup></sub> | ✅ |
| Wi-Fi (2.4 GHz) | ✅ |
| Dimmable status LED for each port | ✅ |
| USB receptacle for the installation of the firmware | ✅ |

Not available: Voltages above 5 V at the ports · Operation without the power supply.

<details>
<summary><b>Notes *1 to *8</b></summary>

<sub>*1 Off means: supply voltage and USB 3 lines off. The USB 2.0 lines are not switched.</sub><br>
<sub>*2 The accuracy has not been measured.</sub><br>
<sub>*3 The firmware announces 3 A at all four ports only with a power supply of 20 V and at least 3.6 A. With a 65 W power supply the firmware announces 3 A at three ports and 1.5 A at the fourth.</sub><br>
<sub>*4 The firmware announces a current to a device only if the power supply can deliver it.</sub><br>
<sub>*5 USB 3.2 Gen 1, design target. The data rate has not been measured. The board can also be assembled without the data hub, for power only.</sub><br>
<sub>*6 If a converter fails, its input is disconnected at 5.40 to 5.60 V on the 5 V rail (calculated). The data hub has its own voltage regulator and stays below its limit.</sub><br>
<sub>*7 At about 100 °C at each converter (calculated). The firmware reduces the current at lower temperatures.</sub><br>
<sub>*8 Fan 60 × 60 × 15 mm, 5 V, three wires. The firmware tests the fan after every start. If the fan stands still, all ports are reduced to the USB default current, and an alarm is reported.</sub>

</details>

## Revisions

| Revision | Date | Status | Changes and available files |
|---|---|---|---|
| [**V1.0**](V1.0/README.md) | 2026‑12‑25 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | firmware image and ESPHome configuration; enclosure (3D-printed, design); manufacturing data, assembly drawing and schematic |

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

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The firmware folder has its own licence, see the README in that folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Smart Hub

Der Smart Hub verteilt die Leistung eines USB-C-Netzteils auf vier USB-C-Ports. Jeder Port lässt sich aus Home Assistant ein- und ausschalten, und Spannung, Strom und Leistung werden je Port gemessen. Zusätzlich arbeiten die vier Ports als USB-3.2-Gen-1-Hub für einen Computer. Die Firmware basiert auf ESPHome. Die Platine arbeitet ohne Computer, aber nicht ohne das Netzteil.

Strom je Port: Die Firmware gibt 2,3 A an allen vier Ports gleichzeitig im Mittel über 10 s frei, mit Lüfter und bis 45 °C Lufttemperatur im Gehäuse. **Dieser Wert ist gerechnet, nicht gemessen.** Voraussetzung ist, dass Lüfter und Gehäuse die gerechnete Luftströmung erreichen (etwa 27 W/m²K); bei schlechterer Kühlung oder zu hoch messenden Temperatursensoren drosselt die Firmware die Ports früher auf 1,5 A. Höhere Ströme sind nicht freigegeben. Ohne laufenden Lüfter kündigen die Ports den USB-Standardstrom an (höchstens 0,9 A), und alle Ports zusammen dürfen 2,2 A ziehen.

> **⚠️ Warnung**
>
> **Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Bekannte offene Punkte stehen auf der Seite der Fassung.

## Neueste Fassung

<table>
<tr><th>Fassung</th><th>Datum</th><th>Status</th></tr>
<tr><td align="center"><a href="V1.0/README.md#deutsch">V1.0</a></td><td align="center">25.12.2026</td><td align="center"><img src="../../images/status/design.svg" height="20" alt="DESIGN"></td></tr>
<tr><td colspan="3"><b>Dateien:</b> <a href="V1.0/schematic/">Schaltplan</a> · <a href="V1.0/manufacturing/README.md#deutsch">Fertigungsdaten</a> · <a href="V1.0/firmware/README.md#deutsch">Firmware</a> · <a href="V1.0/enclosure/README.md#deutsch">Gehäuse</a></td></tr>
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

<img src="../images/Smart-Hub_V1.0_3d.png" alt="3D-Ansicht des Smart Hub V1.0" width="640">

<details>
<summary><b>Herkunft der Bilder</b></summary>

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung.*

</details>

## Funktionen

| Funktion | |
|---|:---:|
| Vier USB-C-Ports, einzeln aus Home Assistant geschaltet <sub><sup>*1</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung je Port und am Eingang <sub><sup>*2</sup></sub> | ✅ |
| Versorgung aus einem Netzteil mit USB Power Delivery bis 20 V <sub><sup>*3</sup></sub> | ✅ |
| Verteilung der verfügbaren Leistung nach Rang <sub><sup>*4</sup></sub> | ✅ |
| USB-Datenhub 5 Gbit/s <sub><sup>*5</sup></sub> | ✅ |
| Eigener 5-V-Wandler für jeden Port | ✅ |
| Strombegrenzer in jedem Port | ✅ |
| Überspannungsabschaltung in Hardware <sub><sup>*6</sup></sub> | ✅ |
| Temperaturabschaltung in Hardware <sub><sup>*7</sup></sub> | ✅ |
| Lüfter mit Drehzahlüberwachung <sub><sup>*8</sup></sub> | ✅ |
| WLAN (2,4 GHz) | ✅ |
| Dimmbare Status-LED für jeden Port | ✅ |
| USB-Buchse für die Installation der Firmware | ✅ |

Nicht vorhanden: Spannungen über 5 V an den Ports · Betrieb ohne das Netzteil.

<details>
<summary><b>Anmerkungen *1 bis *8</b></summary>

<sub>*1 Aus bedeutet: Versorgungsspannung und USB-3-Leitungen aus. Die USB-2.0-Leitungen werden nicht geschaltet.</sub><br>
<sub>*2 Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*3 An allen vier Ports kündigt die Firmware 3 A nur mit einem Netzteil mit 20 V und mindestens 3,6 A an. Mit einem 65-W-Netzteil kündigt die Firmware an drei Ports 3 A und am vierten 1,5 A an.</sub><br>
<sub>*4 Die Firmware kündigt einem Gerät einen Strom nur an, wenn das Netzteil ihn liefern kann.</sub><br>
<sub>*5 USB 3.2 Gen 1, Entwurfsziel. Die Datenrate ist nicht gemessen. Die Platine lässt sich auch ohne den Datenhub bestücken, nur für Strom.</sub><br>
<sub>*6 Fällt ein Wandler aus, wird sein Eingang bei 5,40 bis 5,60 V auf der 5-V-Schiene getrennt (gerechnet). Der Datenhub hat einen eigenen Spannungsregler und bleibt unter seinem Grenzwert.</sub><br>
<sub>*7 Bei etwa 100 °C an jedem Wandler (gerechnet). Die Firmware drosselt den Strom schon bei niedrigeren Temperaturen.</sub><br>
<sub>*8 Lüfter 60 × 60 × 15 mm, 5 V, drei Leitungen. Die Firmware prüft den Lüfter nach jedem Start. Steht der Lüfter, werden alle Ports auf den USB-Standardstrom gedrosselt, und ein Alarm wird gemeldet.</sub>

</details>

## Fassungen

| Fassung | Datum | Status | Änderungen und vorhandene Dateien |
|---|---|---|---|
| [**V1.0**](V1.0/README.md#deutsch) | 25.12.2026 | <img src="../../images/status/design.svg" height="20" alt="DESIGN"> | Firmware-Image und ESPHome-Konfiguration; Gehäuse (3D-Druck, Entwurf); Fertigungsdaten, Bestückungsplan und Schaltplan |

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

Die Dateien dieser Platine stehen unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Firmware-Ordner hat eine eigene Lizenz, siehe README in diesem Ordner.

</details>
