# LED-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED controllers control addressable LED strips. The firmware is WLED and the connection is Wi-Fi. The variants differ in size and in the number of outputs. The smallest variant is the Nano and the largest variant is the Max.

**Names changed on 2026-12-10.** A variant with a soldered ESP module carries the plain name; a variant with a plug-in ESP32 DevKit carries the addition "Dev". The former "Lite S3" is now the [Lite](Lite/) (revision V2.7 and later). The former "Lite" with the plug-in DevKit is now the [Lite Dev](Lite-Dev/) (revisions V2.0 to V2.6). The former "Max" and "Max Eco" with the plug-in DevKit are now the [Max Dev](Max-Dev/) and the [Max Eco Dev](Max-Eco-Dev/); the variant that was planned as "Max S3" is now the [Max](Max/). Older links to `Lite/V2.0` to `Lite/V2.5` no longer work, because these revisions are now in the folder [Lite-Dev](Lite-Dev/). Older links to `Lite-S3/` no longer work, because this folder is now [Lite](Lite/).

**Prototypes, work in progress.** Only the Lite Dev has a revision that is verified in hardware (V2.0, partly). All other variants and revisions have the status design and have not been tested in hardware.

The variants with a soldered ESP module are developed further: Nano, Mini, Lite and Max. The Lite Dev is superseded by the [Lite](Lite/). The Max Dev, the Max Eco Dev and the Max Eco are deprecated and superseded by the [Max](Max/). The files of the superseded variants stay online, but they are not recommended for new builds.

## Variants that are developed further

| Variant | Short description | State |
|---|---|---|
| [Nano](Nano/) | 1 output, 5 to 24 V, soldered ESP32-C3 module | Revisions V2.1 to V2.6, all with the status design. Manufacturing data and ready-made firmware images are available for every revision. |
| [Mini](Mini/) | 2 outputs, 12 to 24 V (V2.1 to V2.6: 5 to 24 V), soldered ESP32-S3 module | Revisions V2.1 to V2.6 and V2.8, all with the status design. Manufacturing data and ready-made firmware images are available for every revision. |
| [Lite](Lite/) | 4 outputs, 12 to 24 V, soldered ESP32-S3 module | Revisions V2.7 and V2.8 with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available. |
| [Max](Max/) | 8 outputs, 12 to 24 V, soldered ESP32-S3 module, Ethernet | Revision V2.7 with the status design. Manufacturing data, ready-made firmware images and the files of the 3D-printed enclosure are available. |

| | Nano | Mini | Lite | Max |
|---|:---:|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Nano_V2.6_3d.png" width="130" alt="3D view of the LED-Controller Nano V2.6"> | <img src="images/LED-Controller-Mini_V2.8_3d.png" width="130" alt="3D view of the LED-Controller Mini V2.8"> | <img src="images/LED-Controller-Lite_V2.8_3d.png" width="130" alt="3D view of the LED-Controller Lite V2.8"> | <img src="images/LED-Controller-Max_V2.7_3d.png" width="130" alt="3D view of the LED-Controller Max V2.7"> |
| Revision in this table | V2.6 | V2.8 | V2.8 | V2.7 |
| Status | design | design | design | design |
| Outputs with the supply voltage | 1 | 2 | 4 | 8 |
| Additional outputs with 5 V | ❌ | ❌ | ❌ | ❌ |
| Supply voltage | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| Maximum total current at the input (design values, not measured) | 5 A | 12 A | 12 A | 20 A (2 groups of 10 A) |
| Separate 5 V supply for LED strips | ❌ | ❌ | ❌ | ❌ |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |
| Voltage and current measurement | ❌ | ✅ | ✅ | ✅ 2 groups |
| Temperature sensor | ❌ | ✅ | ✅ | ✅ |
| Fan connector | ❌ | ❌ | ✅ | ✅ |
| Microphone connector | ❌ | ✅ | ✅ | ✅ |
| Infrared receiver | ❌ | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ❌ | ✅ dimmable | ✅ dimmable | ✅ dimmable |
| Protection stage in the data outputs | ❌ | ✅ | ✅ | ✅ |
| Ethernet | ❌ | ❌ | ❌ | ✅ W5500 |
| ESP module | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered | ESP32-S3, soldered |
| USB-C port (firmware only, no supply) | onboard | onboard | onboard | onboard |
| Copper weight for the order | 1 oz (35 µm) on the outer layers, 2 layers | 2 oz on all layers | 2 oz on all layers | 2 oz on all layers |
| Size in mm | 45.7 × 36.8 | 94 × 61 | 94 × 94 | 100 × 100 |

LED strips with 5 V can be used on the Mini V2.8, the Lite and the Max only with an external 5 V power supply for the strips. The data line and GND come from the board; the plus terminal of the output carries 12 to 24 V and stays unconnected.

## Superseded variants

| Variant | Short description | State |
|---|---|---|
| [Lite Dev](Lite-Dev/) | 4 outputs, 12 to 24 V, plug-in ESP32 DevKitC | Superseded by the [Lite](Lite/); not recommended for new builds. V2.0 is partly verified in hardware and has known faults. V2.1 to V2.6 contain the corrections and have the status design. Ready-made firmware images are available for every revision. |
| [Max Eco Dev](Max-Eco-Dev/) | 4 outputs with the supply voltage and 4 outputs with 5 V, 12 to 24 V, plug-in ESP32 DevKitC | Deprecated, superseded by the [Max](Max/). Revisions V2.1 to V2.6, all with the status design. Ready-made firmware images are available for every revision. Not recommended for new builds. |
| [Max Dev](Max-Dev/) | same as Max Eco Dev, with an additional input for an external 5 V supply | Deprecated, superseded by the [Max](Max/). Revisions V2.1 to V2.6, all with the status design. Ready-made firmware images are available for every revision. Not recommended for new builds. |
| [Max Eco](Max-Eco/) | same as Max Eco Dev, with a soldered ESP32-S3 module | Deprecated, superseded by the [Max](Max/). Revision V2.6 with the status design. Not recommended for new builds. |

| | Lite Dev | Max Eco Dev | Max Dev | Max Eco |
|---|:---:|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Lite-Dev_V2.6_3d.png" width="130" alt="3D view of the LED-Controller Lite Dev V2.6"> | <img src="images/LED-Controller-Max-Eco-Dev_V2.6_3d.png" width="130" alt="3D view of the LED-Controller Max Eco Dev V2.6"> | <img src="images/LED-Controller-Max-Dev_V2.6_3d.png" width="130" alt="3D view of the LED-Controller Max Dev V2.6"> | <img src="images/LED-Controller-Max-Eco_V2.6_3d.png" width="130" alt="3D view of the LED-Controller Max Eco V2.6"> |
| Revision in this table | V2.6 | V2.6 | V2.6 | V2.6 |
| Status | design, superseded (**V2.0: hardware-verified revision (partly)**) | design, deprecated | design, deprecated | design, deprecated |
| Outputs with the supply voltage | 4 | 4 | 4 | 4 |
| Additional outputs with 5 V | ❌ | ✅ 4 | ✅ 4 | ✅ 4 |
| Supply voltage | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage | 12–24 V | 12–24 V and 5 V | 12–24 V and 5 V | 12–24 V and 5 V |
| Maximum total current at the input (design values, not measured) | 12 A | 12 A | 12 A | 12 A |
| Separate 5 V supply for LED strips (current: design values, not measured) | ❌ | ✅ 4 A | ✅ 4 A, or 12 A with an external 5 V supply | ✅ 4 A |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |
| Voltage and current measurement | ✅ | ✅ on input and 5 V | ✅ on input and 5 V | ✅ on input and 5 V |
| Temperature sensor | ✅ | ✅ | ✅ | ✅ |
| Fan connector | ✅ | ✅ | ✅ | ✅ |
| Microphone connector | ✅ | ✅ | ✅ | ✅ |
| Infrared receiver | ✅ | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ✅ | ✅ | ✅ | ✅ |
| ESP module | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32-S3, soldered |
| USB-C port (firmware only, no supply) | on DevKit | on DevKit | on DevKit | onboard |
| Size in mm | 94 × 94 | 139.7 × 94 | 139.7 × 94 | 139.7 × 94 |

## Notes on the tables

- The values in the tables are design values of the revision in the row "Revision in this table". The current values have not been measured on a board. The current values of the Nano V2.6, the Mini V2.8, the Lite V2.8 and the Max V2.7 apply to the copper weight in the row "Copper weight for the order".
- The preview pictures are 3D views of these revisions, rendered from their Gerber, BOM and placement files. Part models: KiCad library (kicad-packages3D, CC BY-SA 4.0 with the KiCad design exception) and simple bodies drawn from the datasheets. A click on a picture opens the larger view.
- Mini V2.8, Lite V2.8 and Max V2.7 have a protection stage in each data output; according to the calculation, one data output withstands a permanent connection to the supply voltage of the LED strips. This has not been tested.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders are derived from WLED and are licensed under the EUPL 1.2. The ready-made firmware images are distributed under the GPLv3 (see the file `THIRD_PARTY_NOTICES.md` in the `firmware` folders).

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller

Die LED-Controller steuern adressierbare LED-Streifen. Die Firmware ist WLED, die Verbindung erfolgt über WLAN. Die Varianten unterscheiden sich in der Größe und in der Zahl der Ausgänge. Die kleinste Variante ist der Nano, die größte Variante ist der Max.

**Umbenennung am 10.12.2026.** Eine Variante mit aufgelötetem ESP-Modul trägt den einfachen Namen; eine Variante mit gestecktem ESP32 DevKit erhält den Zusatz „Dev“. Die frühere „Lite S3“ heißt jetzt [Lite](Lite/README.md#deutsch) (Fassung V2.7 und später). Die frühere „Lite“ mit gestecktem DevKit heißt jetzt [Lite Dev](Lite-Dev/README.md#deutsch) (Fassungen V2.0 bis V2.6). Die früheren „Max“ und „Max Eco“ mit gestecktem DevKit heißen jetzt [Max Dev](Max-Dev/README.md#deutsch) und [Max Eco Dev](Max-Eco-Dev/README.md#deutsch); die als „Max S3“ geplante Variante heißt jetzt [Max](Max/README.md#deutsch). Ältere Links auf `Lite/V2.0` bis `Lite/V2.5` funktionieren nicht mehr, weil diese Fassungen jetzt im Ordner [Lite-Dev](Lite-Dev/README.md#deutsch) liegen. Ältere Links auf `Lite-S3/` funktionieren nicht mehr, weil dieser Ordner jetzt [Lite](Lite/README.md#deutsch) heißt.

**Prototypen, Work in Progress.** Nur die Lite Dev hat eine Fassung, die in Hardware geprüft ist (V2.0, teilweise). Alle anderen Varianten und Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

Weiterentwickelt werden die Varianten mit aufgelötetem ESP-Modul: Nano, Mini, Lite und Max. Die Lite Dev ist durch die [Lite](Lite/README.md#deutsch) abgelöst. Max Dev, Max Eco Dev und Max Eco sind abgelöst durch die [Max](Max/README.md#deutsch). Die Dateien der abgelösten Varianten bleiben online, werden aber für Neubauten nicht empfohlen.

## Varianten, die weiterentwickelt werden

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano](Nano/README.md#deutsch) | 1 Ausgang, 5 bis 24 V, aufgelötetes ESP32-C3-Modul | Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Fertigungsdaten und fertige Firmware-Images sind für jede Fassung vorhanden. |
| [Mini](Mini/README.md#deutsch) | 2 Ausgänge, 12 bis 24 V (V2.1 bis V2.6: 5 bis 24 V), aufgelötetes ESP32-S3-Modul | Fassungen V2.1 bis V2.6 und V2.8, alle mit dem Status Entwurf. Fertigungsdaten und fertige Firmware-Images sind für jede Fassung vorhanden. |
| [Lite](Lite/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul | Fassungen V2.7 und V2.8 mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind vorhanden. |
| [Max](Max/README.md#deutsch) | 8 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul, Ethernet | Fassung V2.7 mit dem Status Entwurf. Fertigungsdaten, fertige Firmware-Images und die Dateien des 3D-gedruckten Gehäuses sind vorhanden. |

| | Nano | Mini | Lite | Max |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Nano_V2.6_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Nano V2.6"> | <img src="images/LED-Controller-Mini_V2.8_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Mini V2.8"> | <img src="images/LED-Controller-Lite_V2.8_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Lite V2.8"> | <img src="images/LED-Controller-Max_V2.7_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Max V2.7"> |
| Fassung in dieser Tabelle | V2.6 | V2.8 | V2.8 | V2.7 |
| Status | Entwurf | Entwurf | Entwurf | Entwurf |
| Ausgänge mit der Versorgungsspannung | 1 | 2 | 4 | 8 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ❌ | ❌ | ❌ |
| Versorgungsspannung | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| Spannung der LED-Streifen | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| Höchster Gesamtstrom am Eingang (Auslegungswerte, nicht gemessen) | 5 A | 12 A | 12 A | 20 A (2 Gruppen zu 10 A) |
| Eigene 5-V-Versorgung für LED-Streifen | ❌ | ❌ | ❌ | ❌ |
| Versorgung über USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |
| Spannungs- und Strommessung | ❌ | ✅ | ✅ | ✅ 2 Gruppen |
| Temperatursensor | ❌ | ✅ | ✅ | ✅ |
| Lüfteranschluss | ❌ | ❌ | ✅ | ✅ |
| Mikrofonanschluss | ❌ | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ❌ | ✅ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs | ❌ | ✅ dimmbar | ✅ dimmbar | ✅ dimmbar |
| Schutzstufe in den Datenausgängen | ❌ | ✅ | ✅ | ✅ |
| Ethernet | ❌ | ❌ | ❌ | ✅ W5500 |
| ESP-Modul | ESP32-C3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet | ESP32-S3, aufgelötet |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | onboard | onboard | onboard | onboard |
| Kupferstärke für die Bestellung | 1 oz (35 µm) auf den Außenlagen, 2 Lagen | 2 oz auf allen Lagen | 2 oz auf allen Lagen | 2 oz auf allen Lagen |
| Größe in mm | 45,7 × 36,8 | 94 × 61 | 94 × 94 | 100 × 100 |

LED-Streifen mit 5 V lassen sich an der Mini V2.8, der Lite und der Max nur mit einem externen 5-V-Netzteil für die Streifen betreiben. Datenleitung und GND kommen von der Platine; die Plusklemme des Ausgangs führt 12 bis 24 V und bleibt unbeschaltet.

## Abgelöste Varianten

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Lite Dev](Lite-Dev/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, gestecktes ESP32 DevKitC | Abgelöst durch die [Lite](Lite/README.md#deutsch); für Neubauten nicht empfohlen. V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. V2.1 bis V2.6 enthalten die Korrekturen und haben den Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. |
| [Max Eco Dev](Max-Eco-Dev/README.md#deutsch) | 4 Ausgänge mit der Versorgungsspannung und 4 Ausgänge mit 5 V, 12 bis 24 V, gestecktes ESP32 DevKitC | Abgelöst durch die [Max](Max/README.md#deutsch). Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. Für Neubauten nicht empfohlen. |
| [Max Dev](Max-Dev/README.md#deutsch) | wie Max Eco Dev, mit einem zusätzlichen Eingang für eine externe 5-V-Versorgung | Abgelöst durch die [Max](Max/README.md#deutsch). Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Für jede Fassung sind fertige Firmware-Images vorhanden. Für Neubauten nicht empfohlen. |
| [Max Eco](Max-Eco/README.md#deutsch) | wie Max Eco Dev, mit aufgelötetem ESP32-S3-Modul | Abgelöst durch die [Max](Max/README.md#deutsch). Fassung V2.6 mit dem Status Entwurf. Für Neubauten nicht empfohlen. |

| | Lite Dev | Max Eco Dev | Max Dev | Max Eco |
|---|:---:|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Lite-Dev_V2.6_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Lite Dev V2.6"> | <img src="images/LED-Controller-Max-Eco-Dev_V2.6_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Max Eco Dev V2.6"> | <img src="images/LED-Controller-Max-Dev_V2.6_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Max Dev V2.6"> | <img src="images/LED-Controller-Max-Eco_V2.6_3d.png" width="130" alt="3D-Ansicht des LED-Controllers Max Eco V2.6"> |
| Fassung in dieser Tabelle | V2.6 | V2.6 | V2.6 | V2.6 |
| Status | Entwurf, abgelöst (**V2.0: in Hardware geprüfte Fassung (teilweise)**) | Entwurf, abgelöst | Entwurf, abgelöst | Entwurf, abgelöst |
| Ausgänge mit der Versorgungsspannung | 4 | 4 | 4 | 4 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ✅ 4 | ✅ 4 | ✅ 4 |
| Versorgungsspannung | 12–24 V | 12–24 V | 12–24 V | 12–24 V |
| Spannung der LED-Streifen | 12–24 V | 12–24 V und 5 V | 12–24 V und 5 V | 12–24 V und 5 V |
| Höchster Gesamtstrom am Eingang (Auslegungswerte, nicht gemessen) | 12 A | 12 A | 12 A | 12 A |
| Eigene 5-V-Versorgung für LED-Streifen (Strom: Auslegungswerte, nicht gemessen) | ❌ | ✅ 4 A | ✅ 4 A, oder 12 A mit einer externen 5-V-Versorgung | ✅ 4 A |
| Versorgung über USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ |
| Spannungs- und Strommessung | ✅ | ✅ am Eingang und an 5 V | ✅ am Eingang und an 5 V | ✅ am Eingang und an 5 V |
| Temperatursensor | ✅ | ✅ | ✅ | ✅ |
| Lüfteranschluss | ✅ | ✅ | ✅ | ✅ |
| Mikrofonanschluss | ✅ | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ✅ | ✅ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs | ✅ | ✅ | ✅ | ✅ |
| ESP-Modul | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32-S3, aufgelötet |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | auf dem DevKit | auf dem DevKit | auf dem DevKit | onboard |
| Größe in mm | 94 × 94 | 139,7 × 94 | 139,7 × 94 | 139,7 × 94 |

## Hinweise zu den Tabellen

- Die Werte in den Tabellen sind Auslegungswerte der Fassung in der Zeile „Fassung in dieser Tabelle“. Die Stromwerte sind nicht an einer Platine gemessen. Die Stromwerte der Nano V2.6, der Mini V2.8, der Lite V2.8 und der Max V2.7 gelten für die Kupferstärke in der Zeile „Kupferstärke für die Bestellung“.
- Die Vorschaubilder sind 3D-Ansichten dieser Fassungen, gerendert aus ihren Gerber-, Stücklisten- und Bestückungsdateien. Bauteilmodelle: KiCad-Bibliothek (kicad-packages3D, CC BY-SA 4.0 mit der KiCad-Ausnahme für Designs) und einfache Körper nach Datenblatt. Ein Klick auf ein Bild öffnet die große Ansicht.
- Mini V2.8, Lite V2.8 und Max V2.7 haben in jedem Datenausgang eine Schutzstufe; nach der Rechnung hält ein Datenausgang eine dauerhafte Verbindung mit der Versorgungsspannung der LED-Streifen aus. Das ist nicht getestet.

## Lizenz

Die Platinendateien stehen unter CC BY-NC-SA 4.0 (siehe die [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` sind von WLED abgeleitet und stehen unter der EUPL 1.2. Die fertigen Firmware-Images werden unter der GPLv3 weitergegeben (siehe die Datei `THIRD_PARTY_NOTICES.md` in den Ordnern `firmware`).

</details>
