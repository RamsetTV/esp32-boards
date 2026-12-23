# USB-C Guard 240

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../images/USB-C-Guard-240_V1.0_3d.png" alt="3D view of the USB-C Guard 240 V1.0" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

The USB-C Guard 240 is plugged in between a USB-C power supply and a device. It switches the supply voltage on and off from Home Assistant, measures voltage and current and switches off in the event of a fault. It is designed for USB Power Delivery up to 48 V and 5 A (240 W), the Extended Power Range (EPR). The USB data lines including the USB 3 pairs are passed through. The board needs a heatsink. It belongs to the [USB-C boards](../README.md).

The board with its heatsink of 25 × 80 × 20 mm is designed for 5 A, but a continuous current of 5 A is not assured. The temperature limits of the firmware are strict until the connectors have been measured on a real board. According to the calculation the output switches off at a continuous current of about 4.0 to 4.4 A at an ambient temperature of 25 °C; in a warm room, with a hot device or a hot power supply at the connector the limit is lower. The thermal calculation of the board alone, without this limit of the firmware, gives 5 A up to about 34 °C in the enclosure and up to about 24 °C under unfavourable conditions; it assumes that the other side takes half of the heat of the contacts. The board is not intended for operation without the heatsink. **These values are calculated, not measured.** More than 3 A also requires a USB-C cable rated for 5 A (with an e-marker).

**Unplugging:** at voltages up to 48 V it is recommended to switch the Guard off in Home Assistant before unplugging. The contacts are then separated without load current, which reduces their wear. The Guard can nevertheless be unplugged at any time, like any other USB-C connection.

## Features

| Feature | |
|---|:---:|
| Switching the supply voltage from Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Measurement of voltage, current and power <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery passed through <sub><sup>*3</sup></sub> | ✅ |
| Extended Power Range (EPR, up to 48 V) | ✅ |
| Power supply at the receptacle or at the plug <sub><sup>*4</sup></sub> | ✅ |
| USB 2.0 data lines passed through | ✅ |
| USB 3 and SBU lines passed through <sub><sup>*5</sup></sub> | ✅ |
| Overcurrent shutdown <sub><sup>*6</sup></sub> | ✅ |
| Short-circuit shutdown in hardware <sub><sup>*7</sup></sub> | ✅ |
| Overvoltage shutdown <sub><sup>*8</sup></sub> | ✅ |
| Temperature shutdown <sub><sup>*9</sup></sub> | ✅ |
| Wi-Fi (2.4 GHz) | ✅ |
| Dimmable status LED | ✅ |
| Programming pads <sub><sup>*10</sup></sub> | ✅ |

<sub>*1 Needs the firmware (ESPHome), which has not run on a board yet. Without firmware the output stays off.</sub><br>
<sub>*2 Voltage on both sides, current with its direction. The accuracy has not been measured.</sub><br>
<sub>*3 Voltage up to 48 V (EPR). The power supply and the device negotiate the voltage; the Guard only passes the lines through.</sub><br>
<sub>*4 The receptacle and the plug can both be the side of the power supply. Only one side may carry a supply voltage when the Guard switches on.</sub><br>
<sub>*5 Design target 5 Gbit/s (USB 3.2 Gen 1). The data rate has not been measured.</sub><br>
<sub>*6 More than 5.25 A for longer than 1 s: shutdown by the firmware.</sub><br>
<sub>*7 At 8 A (design value). The measuring device switches off without the program flow of the firmware; the firmware sets the limit at the start. The Guard does not limit the current, it switches off; the power supply has to limit its current itself.</sub><br>
<sub>*8 First stage at 52.0 V, second independent stage in hardware at 52.35 to 56.04 V (calculated). The shutdown disconnects the device; it does not limit voltage spikes.</sub><br>
<sub>*9 By the firmware, designed for at most 70 °C at the connectors (calculated).</sub><br>
<sub>*10 Six pads for the first installation of the firmware: GND, 3V3, EN, IO9, RX, TX.</sub>

## Revisions

| Revision | Status | Content |
|---|---|---|
| [**V1.0**](V1.0/README.md) | design | manufacturing data for JLCPCB and for other manufacturers, assembly drawing, schematic; firmware image and ESPHome configuration; enclosure (3D-printed, design) |

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder contains an ESPHome configuration, for which the GNU General Public License version 3 (GPLv3) applies; it has its own `LICENSE` file.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# USB-C Guard 240

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../images/USB-C-Guard-240_V1.0_3d.png" alt="3D-Ansicht des USB-C Guard 240 V1.0" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

Der USB-C Guard 240 wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt. Er schaltet die Versorgungsspannung aus Home Assistant ein und aus, misst Spannung und Strom und schaltet im Fehlerfall ab. Er ist für USB Power Delivery bis 48 V und 5 A (240 W), den erweiterten Leistungsbereich EPR, ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet. Die Platine braucht einen Kühlkörper. Er gehört zu den [USB-C-Platinen](../README.md#deutsch).

Die Platine ist mit ihrem Kühlkörper von 25 × 80 × 20 mm für 5 A ausgelegt; ein Dauerstrom von 5 A ist aber nicht zugesichert. Die Temperaturgrenzen der Firmware sind streng, bis die Steckverbinder an einer echten Platine gemessen sind. Nach der Rechnung schaltet der Ausgang bei einem Dauerstrom von etwa 4,0 bis 4,4 A und einer Umgebungstemperatur von 25 °C ab; in einem warmen Raum, mit einem heißen Gerät oder einem heißen Netzteil am Steckverbinder liegt die Grenze niedriger. Die Wärmerechnung der Platine allein, ohne diese Grenze der Firmware, ergibt 5 A bis etwa 34 °C im Gehäuse und bis etwa 24 °C unter ungünstigen Bedingungen; sie nimmt an, dass die Gegenseite die Hälfte der Kontaktwärme abführt. Die Platine ist nicht für den Betrieb ohne Kühlkörper vorgesehen. **Diese Werte sind gerechnet, nicht gemessen.** Mehr als 3 A erfordern außerdem ein USB-C-Kabel für 5 A (mit E-Marker).

**Abziehen:** Bei Spannungen bis 48 V ist es empfehlenswert, den Guard vor dem Abziehen in Home Assistant auszuschalten. Die Kontakte werden dann ohne Laststrom getrennt; das schont sie. Der Guard kann trotzdem jederzeit abgezogen werden, wie jede andere USB-C-Verbindung.

## Funktionen

| Funktion | |
|---|:---:|
| Schalten der Versorgungsspannung aus Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery wird durchgeleitet <sub><sup>*3</sup></sub> | ✅ |
| Erweiterter Leistungsbereich (EPR, bis 48 V) | ✅ |
| Netzteil an der Buchse oder am Stecker <sub><sup>*4</sup></sub> | ✅ |
| USB-2.0-Datenleitungen werden durchgeleitet | ✅ |
| USB-3- und SBU-Leitungen werden durchgeleitet <sub><sup>*5</sup></sub> | ✅ |
| Überstromabschaltung <sub><sup>*6</sup></sub> | ✅ |
| Kurzschlussabschaltung in Hardware <sub><sup>*7</sup></sub> | ✅ |
| Überspannungsabschaltung <sub><sup>*8</sup></sub> | ✅ |
| Temperaturabschaltung <sub><sup>*9</sup></sub> | ✅ |
| WLAN (2,4 GHz) | ✅ |
| Dimmbare Status-LED | ✅ |
| Programmierflächen <sub><sup>*10</sup></sub> | ✅ |

<sub>*1 Braucht die Firmware (ESPHome), die noch auf keiner Platine lief. Ohne Firmware bleibt der Ausgang aus.</sub><br>
<sub>*2 Spannung auf beiden Seiten, Strom mit Richtung. Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*3 Spannung bis 48 V (EPR). Netzteil und Gerät handeln die Spannung aus; der Guard leitet die Leitungen nur durch.</sub><br>
<sub>*4 Sowohl die Buchse als auch der Stecker kann die Seite des Netzteils sein. Beim Einschalten darf nur eine Seite eine Versorgungsspannung führen.</sub><br>
<sub>*5 Entwurfsziel 5 Gbit/s (USB 3.2 Gen 1). Die Datenrate ist nicht gemessen.</sub><br>
<sub>*6 Mehr als 5,25 A länger als 1 s: Abschaltung durch die Firmware.</sub><br>
<sub>*7 Bei 8 A (Entwurfswert). Der Messbaustein schaltet ohne den Programmablauf der Firmware ab; die Firmware stellt den Grenzwert beim Start ein. Der Guard begrenzt den Strom nicht, er schaltet ab; das Netzteil muss seinen Strom selbst begrenzen.</sub><br>
<sub>*8 Erste Stufe bei 52,0 V, zweite unabhängige Stufe in Hardware bei 52,35 bis 56,04 V (gerechnet). Die Abschaltung trennt das Gerät; sie begrenzt keine Spannungsspitzen.</sub><br>
<sub>*9 Durch die Firmware, ausgelegt auf höchstens 70 °C an den Steckverbindern (gerechnet).</sub><br>
<sub>*10 Sechs Flächen für die erste Installation der Firmware: GND, 3V3, EN, IO9, RX, TX.</sub>

## Fassungen

| Fassung | Status | Inhalt |
|---|---|---|
| [**V1.0**](V1.0/README.md#deutsch) | Entwurf | Fertigungsdaten für JLCPCB und für andere Fertiger, Bestückungsplan, Schaltplan; Firmware-Image und ESPHome-Konfiguration; Gehäuse (3D-Druck, Entwurf) |

## Lizenz

Die Dateien dieser Platine stehen unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` enthält eine ESPHome-Konfiguration, für die die GNU General Public License Version 3 (GPLv3) gilt; er hat eine eigene Datei `LICENSE`.

</details>
