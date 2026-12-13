# LED-Controller Lite

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED-Controller Lite controls up to four addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32-S3 module (ESP32-S3-WROOM-1-N8R2) is soldered onto the board, and the firmware is installed through the onboard USB-C port. The board measures the supply voltage, the current and the temperature. It is the successor of the [LED-Controller Lite Dev](../Lite-Dev/README.md) with a plug-in ESP32 DevKit.

The Lite was called "Lite S3" until 2026-12-10. The text printed on the board, the schematic PDFs and the manufacturing files of revision V2.7 still use this name. The variant with a plug-in ESP32 DevKit is the [Lite Dev](../Lite-Dev/README.md) (revisions V2.0 to V2.5, formerly "Lite"). Older links to `Lite/V2.0` to `Lite/V2.5` no longer work; these revisions are now in the folder [Lite-Dev](../Lite-Dev/README.md).

**Prototype, work in progress.** The Lite has not been tested in hardware. Revisions V2.7 and V2.8 have the status design.

<img src="../images/LED-Controller-Lite_V2.8_3d.png" alt="3D view of the LED-Controller Lite V2.8" width="640">

*Revision V2.8 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

## Features

| Feature | | Note |
|---|:---:|---|
| Wi-Fi | ✅ | 2.4 GHz, provided by the soldered ESP32-S3 module |
| Outputs for addressable LED strips | ✅ | 4 outputs, each with its own Mini blade fuse; data lines with level shifter |
| Voltage, current and power measurement | ✅ | INA226 at the input; the input voltage is also measured by the ESP32-S3 |
| Temperature sensor | ✅ | on the board |
| Fan connector | ✅ | own 12 V supply, PWM speed control and tacho signal; the supply can be switched off by the firmware |
| Microphone connector | ✅ | for an I2S microphone module (INMP441), for audio-reactive effects |
| Motion sensor connector | ✅ | PIR sensor at pin header J11 |
| Infrared receiver | ✅ | for a remote control |
| Push buttons | ✅ | BOOT button, also used as the button for WLED, and RESET button |
| Expansion header | ✅ | J11: I2C, one GPIO, 3.3 V and 5 V |
| Status LEDs that can be dimmed and switched off | ✅ | brightness set by the firmware, slide switch SW1 switches them off |
| Power supply 12–24 V | ✅ | XT60 connector and DC socket, both with reverse polarity protection |
| Onboard USB-C port | ✅ | for the firmware; it supplies only the control electronics and not the LED strips |
| Bluetooth | ❌ | WLED does not use it |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Radio 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrared transmitter | ❌ | |
| Relay output | ❌ | |
| Power supply via USB-C Power Delivery | ❌ | |

Board size: 94 × 94 mm.

A comparison with the other LED controllers (Nano, Mini, Max, Lite Dev, Max Dev, Max Eco Dev and Max Eco) is on the page [LED-Controller](../README.md).

## Revisions

| Revision | Date | Status | Available here | Changes |
|---|---|---|---|---|
| [V2.7](V2.7/README.md) | 2026-12-08 | design | schematic, manufacturing data, assembly drawing, firmware settings and firmware image, enclosure | first published revision of the Lite |
| [V2.8](V2.8/README.md) | 2026-12-12 | design | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure; schematic and assembly drawing (coming soon) | protection stage in each data output with the inverting level shifter SN74AHCT540; transistor Q11 for 60 V; footprint of the push buttons SW2 and SW3 with the pins 3 and 4 at GND; larger pads at J1, J2, J3, J10 and JP3; copper weight 2 oz on all layers; name "Lite" printed on the board |

## Notes on the files

- The manufacturing data are exports of the design. They have not been verified by a production run. The folder `manufacturing` of the revision states this in a README.
- The documents are in English. The collapsible German block at the end of each page contains the German text.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folder is derived from WLED and is licensed under the EUPL 1.2. The ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folders).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Lite

Der LED-Controller Lite steuert bis zu vier adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das ESP32-S3-Modul (ESP32-S3-WROOM-1-N8R2) ist auf die Platine gelötet, und die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur. Sie ist der Nachfolger des [LED-Controllers Lite Dev](../Lite-Dev/README.md#deutsch) mit gestecktem ESP32 DevKit.

Die Lite hieß bis zum 10.12.2026 „Lite S3“. Der Aufdruck auf der Platine, die Schaltplan-PDF und die Fertigungsdateien der Fassung V2.7 tragen noch diesen Namen. Die Variante mit gestecktem ESP32 DevKit ist die [Lite Dev](../Lite-Dev/README.md#deutsch) (Fassungen V2.0 bis V2.5, früher „Lite“). Ältere Links auf `Lite/V2.0` bis `Lite/V2.5` funktionieren nicht mehr; diese Fassungen liegen jetzt im Ordner [Lite-Dev](../Lite-Dev/README.md#deutsch).

**Prototyp, Work in Progress.** Die Lite ist nicht in Hardware getestet. Die Fassungen V2.7 und V2.8 haben den Status Entwurf.

<img src="../images/LED-Controller-Lite_V2.8_3d.png" alt="3D-Ansicht des LED-Controllers Lite V2.8" width="640">

*Fassung V2.8 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| WLAN | ✅ | 2,4 GHz, über das aufgelötete ESP32-S3-Modul |
| Ausgänge für adressierbare LED-Streifen | ✅ | 4 Ausgänge, jeder mit eigener Mini-Flachsicherung; Datenleitungen mit Pegelwandler |
| Messung von Spannung, Strom und Leistung | ✅ | INA226 am Eingang; die Eingangsspannung misst zusätzlich der ESP32-S3 |
| Temperatursensor | ✅ | auf der Platine |
| Lüfteranschluss | ✅ | eigene 12-V-Versorgung, PWM-Drehzahlregelung und Tachosignal; die Versorgung lässt sich per Firmware abschalten |
| Mikrofonanschluss | ✅ | für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte |
| Anschluss für Bewegungsmelder | ✅ | PIR-Sensor an der Stiftleiste J11 |
| Infrarot-Empfänger | ✅ | für eine Fernbedienung |
| Taster | ✅ | BOOT-Taster, auch als Taster für WLED verwendet, und RESET-Taster |
| Erweiterungsanschluss | ✅ | J11: I2C, ein GPIO, 3,3 V und 5 V |
| Status-LEDs dimmbar und abschaltbar | ✅ | Helligkeit per Firmware, der Schiebeschalter SW1 schaltet sie ab |
| Stromversorgung 12–24 V | ✅ | XT60-Anschluss und DC-Buchse, beide mit Verpolungsschutz |
| Onboard-USB-C-Anschluss | ✅ | für die Firmware; er versorgt nur die Steuerelektronik und nicht die LED-Streifen |
| Bluetooth | ❌ | WLED nutzt es nicht |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Funk 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrarot-Sender | ❌ | |
| Relaisausgang | ❌ | |
| Stromversorgung über USB-C Power Delivery | ❌ | |

Größe der Platine: 94 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Max, Lite Dev, Max Dev, Max Eco Dev und Max Eco) steht auf der Seite [LED-Controller](../README.md#deutsch).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.7](V2.7/README.md#deutsch) | 08.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Bestückungsplan, Firmware-Einstellungen und Firmware-Image, Gehäuse | erste veröffentlichte Fassung der Lite |
| [V2.8](V2.8/README.md#deutsch) | 12.12.2026 | Entwurf | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse; Schaltplan und Bestückungsplan (folgt) | Schutzstufe in jedem Datenausgang mit dem invertierenden Pegelwandler SN74AHCT540; Transistor Q11 für 60 V; Footprint der Taster SW2 und SW3 mit den Pins 3 und 4 an GND; größere Pads an J1, J2, J3, J10 und JP3; Kupferstärke 2 oz auf allen Lagen; Name „Lite“ auf der Platine gedruckt |

## Hinweise zu den Dateien

- Die Fertigungsdaten sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Der Ordner `manufacturing` der Fassung weist in einer README darauf hin.
- Die Dokumente sind in englischer Sprache. Der aufklappbare deutsche Block am Ende jeder Seite enthält den deutschen Text.

## Lizenz

Die Dateien der Platine stehen unter CC BY-NC-SA 4.0 (siehe [Hauptseite](../../README.md#deutsch)). Der Ordner `firmware` ist von WLED abgeleitet und steht unter der EUPL 1.2. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` in den Ordnern `firmware`).

</details>
