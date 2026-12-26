# USB-C Guard 60

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../images/USB-C-Guard-60_V1.1_3d.png" alt="3D view of the USB-C Guard 60 V1.1" width="640">

*3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

The USB-C Guard 60 is a smart plug for USB-C. It is plugged in between a USB-C power supply and a device and is switched on and off from Home Assistant. It also sends telemetry to Home Assistant: voltage, current, power and temperatures. In the event of a fault it switches off. It is designed for USB Power Delivery up to 20 V and 3 A (60 W). The USB data lines including the USB 3 pairs are passed through. It belongs to the [USB-C boards](../README.md).

Continuous current: 2.5 A at an ambient temperature of up to 25 °C, lying free with common cables and with Wi-Fi connected or switched off. 3 A are possible for a limited time. In the closed enclosure 2.5 A are not assured. There, at a higher ambient temperature or while the board searches for a lost Wi-Fi network, the continuous current is lower (about 2.0 to 2.4 A). If the load is higher for a longer time, the temperature shutdown acts, and the output switches on again after cooling down; the supply of the device can then be interrupted repeatedly. **These values are calculated, not measured.**

## Features

| Feature | |
|---|:---:|
| Switching the supply voltage from Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Measurement of voltage, current and power <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery passed through <sub><sup>*3</sup></sub> | ✅ |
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
| Extended Power Range (EPR, 28 to 48 V) <sub><sup>*11</sup></sub> | ❌ |

<sub>*1 Needs the firmware (ESPHome), which has not run on a board yet. Without firmware the output stays off.</sub><br>
<sub>*2 Voltage on both sides, current with its direction. The accuracy has not been measured.</sub><br>
<sub>*3 Voltage up to 20 V (PPS up to 21 V). The power supply and the device negotiate the voltage; the Guard only passes the lines through.</sub><br>
<sub>*4 The receptacle and the plug can both be the side of the power supply. Only one side may carry a supply voltage when the Guard switches on.</sub><br>
<sub>*5 Design target 5 Gbit/s (USB 3.2 Gen 1). The data rate has not been measured.</sub><br>
<sub>*6 More than 3.2 A for longer than 1 s: shutdown by the firmware.</sub><br>
<sub>*7 At 6.5 A (design value). The measuring device switches off without the program flow of the firmware; the firmware sets the limit at the start. The Guard does not limit the current, it switches off; the power supply has to limit its current itself.</sub><br>
<sub>*8 First stage at 22.5 V, second independent stage in hardware at 22.38 to 24.26 V (calculated). The shutdown disconnects the device; it does not limit voltage spikes.</sub><br>
<sub>*9 By the firmware, designed for at most 70 °C at the connectors (calculated).</sub><br>
<sub>*10 Six pads for the first installation of the firmware: GND, 3V3, EN, IO9, RX, TX.</sub><br>
<sub>*11 If the devices negotiate more than 20 V (or 21 V with PPS), the Guard switches off. Variant for EPR: [Guard 240](../Guard-240/README.md).</sub>

## Revisions

| Revision | Status | Content |
|---|---|---|
| [**V1.1**](V1.1/README.md) | design | ground contacts of the plug J2 properly connected; manufacturing data for JLCPCB and for other manufacturers, assembly drawing, schematic; firmware image and ESPHome configuration; enclosure (3D-printed, design) |
| [V1.0](V1.0/README.md) | design | first revision; two ground contacts of the plug J2 are connected only at the edge of a pad; replaced by V1.1 |

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder contains an ESPHome configuration, for which the GNU General Public License version 3 (GPLv3) applies; it has its own `LICENSE` file.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# USB-C Guard 60

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

<img src="../images/USB-C-Guard-60_V1.1_3d.png" alt="3D-Ansicht des USB-C Guard 60 V1.1" width="640">

*3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

Der USB-C Guard 60 ist ein smarter Stecker für USB-C. Er wird zwischen ein USB-C-Netzteil und ein Gerät gesteckt und über Home Assistant ein- und ausgeschaltet. Zusätzlich liefert er Telemetrie an Home Assistant: Spannung, Strom, Leistung und Temperaturen. Im Fehlerfall schaltet er ab. Er ist für USB Power Delivery bis 20 V und 3 A (60 W) ausgelegt. Die USB-Datenleitungen einschließlich der USB-3-Paare werden durchgeleitet. Er gehört zu den [USB-C-Platinen](../README.md#deutsch).

Dauerstrom: 2,5 A bei einer Umgebungstemperatur bis 25 °C, frei liegend mit üblichen Kabeln und mit verbundenem oder abgeschaltetem WLAN. 3 A sind zeitweise möglich. Im geschlossenen Gehäuse sind 2,5 A nicht zugesichert. Dort, bei höherer Umgebungstemperatur oder während die Platine ein verlorenes WLAN sucht, ist der Dauerstrom niedriger (etwa 2,0 bis 2,4 A). Ist die Last längere Zeit höher, greift die Temperaturabschaltung, und der Ausgang schaltet nach dem Abkühlen wieder ein; die Versorgung des Geräts kann dann wiederholt unterbrochen werden. **Diese Werte sind gerechnet, nicht gemessen.**

## Funktionen

| Funktion | |
|---|:---:|
| Schalten der Versorgungsspannung aus Home Assistant <sub><sup>*1</sup></sub> | ✅ |
| Messung von Spannung, Strom und Leistung <sub><sup>*2</sup></sub> | ✅ |
| USB Power Delivery wird durchgeleitet <sub><sup>*3</sup></sub> | ✅ |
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
| Erweiterter Leistungsbereich (EPR, 28 bis 48 V) <sub><sup>*11</sup></sub> | ❌ |

<sub>*1 Braucht die Firmware (ESPHome), die noch auf keiner Platine lief. Ohne Firmware bleibt der Ausgang aus.</sub><br>
<sub>*2 Spannung auf beiden Seiten, Strom mit Richtung. Die Genauigkeit ist nicht gemessen.</sub><br>
<sub>*3 Spannung bis 20 V (PPS bis 21 V). Netzteil und Gerät handeln die Spannung aus; der Guard leitet die Leitungen nur durch.</sub><br>
<sub>*4 Sowohl die Buchse als auch der Stecker kann die Seite des Netzteils sein. Beim Einschalten darf nur eine Seite eine Versorgungsspannung führen.</sub><br>
<sub>*5 Entwurfsziel 5 Gbit/s (USB 3.2 Gen 1). Die Datenrate ist nicht gemessen.</sub><br>
<sub>*6 Mehr als 3,2 A länger als 1 s: Abschaltung durch die Firmware.</sub><br>
<sub>*7 Bei 6,5 A (Entwurfswert). Der Messbaustein schaltet ohne den Programmablauf der Firmware ab; die Firmware stellt den Grenzwert beim Start ein. Der Guard begrenzt den Strom nicht, er schaltet ab; das Netzteil muss seinen Strom selbst begrenzen.</sub><br>
<sub>*8 Erste Stufe bei 22,5 V, zweite unabhängige Stufe in Hardware bei 22,38 bis 24,26 V (gerechnet). Die Abschaltung trennt das Gerät; sie begrenzt keine Spannungsspitzen.</sub><br>
<sub>*9 Durch die Firmware, ausgelegt auf höchstens 70 °C an den Steckverbindern (gerechnet).</sub><br>
<sub>*10 Sechs Flächen für die erste Installation der Firmware: GND, 3V3, EN, IO9, RX, TX.</sub><br>
<sub>*11 Handeln die Geräte mehr als 20 V (bei PPS 21 V) aus, schaltet der Guard ab. Variante für EPR: [Guard 240](../Guard-240/README.md#deutsch).</sub>

## Fassungen

| Fassung | Status | Inhalt |
|---|---|---|
| [**V1.1**](V1.1/README.md#deutsch) | Entwurf | Massekontakte des Steckers J2 richtig angeschlossen; Fertigungsdaten für JLCPCB und für andere Fertiger, Bestückungsplan, Schaltplan; Firmware-Image und ESPHome-Konfiguration; Gehäuse (3D-Druck, Entwurf) |
| [V1.0](V1.0/README.md#deutsch) | Entwurf | erste Fassung; zwei Massekontakte des Steckers J2 sind nur an einer Padkante angeschlossen; ersetzt durch die V1.1 |

## Lizenz

Die Dateien dieser Platine stehen unter der Lizenz CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` enthält eine ESPHome-Konfiguration, für die die GNU General Public License Version 3 (GPLv3) gilt; er hat eine eigene Datei `LICENSE`.

</details>
