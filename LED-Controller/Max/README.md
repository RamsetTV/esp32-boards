# LED-Controller Max

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Prototype, work in progress.** The Max has not been tested in hardware. Revision V2.7 has the status design.

<img src="../images/LED-Controller-Max_V2.7_3d.png" alt="3D view of the LED-Controller Max V2.7" width="640">

*Revision V2.7 (design). 3D view, rendered from the Gerber, BOM and placement files of this revision. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets.*

The LED-Controller Max controls up to eight addressable LED strips with a supply voltage of 12 to 24 V. The firmware is WLED. The ESP32-S3 module is soldered onto the board; the firmware is installed through the onboard USB-C port. The board has an Ethernet port (W5500), two current measurements (one for each group of four outputs), a temperature sensor, a 12 V fan supply, connectors for a microphone and a motion sensor and an infrared receiver. The board size is 100 × 100 mm.

The Max replaces the [Max Dev](../Max-Dev/README.md) and the [Max Eco Dev](../Max-Eco-Dev/README.md) with their plug-in ESP32 DevKit and the [Max Eco](../Max-Eco/README.md). Unlike these, the Max has no outputs with 5 V. LED strips with 5 V need an external 5 V power supply; the data line and GND come from the board.

## Revisions

| Revision | Date | Status | Available here |
|---|---|---|---|
| [V2.7](V2.7/README.md) | 2026-12-12 | design | manufacturing data for JLCPCB and for other manufacturers, firmware settings and firmware images, enclosure; schematic and assembly drawing (coming soon) |

V2.7 is the first published revision. The number continues the numbering of the Max Dev.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../../README.md)). The `firmware` folder is derived from WLED and is licensed under the EUPL 1.2; the ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folder).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller Max

**Prototyp, Work in Progress.** Die Max ist nicht in Hardware getestet. Die Fassung V2.7 hat den Status Entwurf.

<img src="../images/LED-Controller-Max_V2.7_3d.png" alt="3D-Ansicht des LED-Controllers Max V2.7" width="640">

*Fassung V2.7 (Entwurf). 3D-Ansicht, gerendert aus den Gerber-, Stücklisten- und Bestückungsdateien dieser Fassung. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt.*

Der LED-Controller Max steuert bis zu acht adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32-S3 ist auf die Platine gelötet; die Firmware wird über den Onboard-USB-C-Anschluss aufgespielt. Die Platine hat einen Ethernet-Anschluss (W5500), zwei Strommessungen (eine je Gruppe aus vier Ausgängen), einen Temperatursensor, eine 12-V-Lüfterversorgung, Anschlüsse für ein Mikrofon und einen Bewegungsmelder und einen Infrarot-Empfänger. Die Platine ist 100 × 100 mm groß.

Die Max ersetzt die [Max Dev](../Max-Dev/README.md#deutsch) und die [Max Eco Dev](../Max-Eco-Dev/README.md#deutsch) mit gestecktem ESP32 DevKit sowie die [Max Eco](../Max-Eco/README.md#deutsch). Anders als diese hat die Max keine Ausgänge mit 5 V. LED-Streifen mit 5 V brauchen ein externes 5-V-Netzteil; Datenleitung und GND kommen von der Platine.

## Fassungen

| Fassung | Datum | Status | Hier vorhanden |
|---|---|---|---|
| [V2.7](V2.7/README.md#deutsch) | 12.12.2026 | Entwurf | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Einstellungen und Firmware-Images, Gehäuse; Schaltplan und Bestückungsplan (folgt) |

Die V2.7 ist die erste veröffentlichte Fassung. Die Nummer setzt die Zählung der Max Dev fort.

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../../README.md#deutsch)). Der Ordner `firmware` ist von WLED abgeleitet und steht unter der EUPL 1.2; die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` im Ordner `firmware`).

</details>
