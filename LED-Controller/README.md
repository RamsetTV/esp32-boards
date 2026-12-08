# LED-Controller

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

The LED controllers control addressable LED strips. The firmware is WLED and the connection is Wi-Fi. The variants differ in size and in the number of outputs. The smallest variant is the Nano and the largest variant is the Max.

**Prototypes, work in progress.** Only the Lite has a revision that is verified in hardware (V2.0, partly). All other variants and revisions have the status design and have not been tested in hardware.

The variants with a soldered ESP module are developed further: Nano, Mini, Lite S3 and Max S3. The variants with a plug-in ESP32 DevKit are superseded: the Lite by the [Lite S3](Lite-S3/) and the Max by the Max S3 (in development). The Max Eco is discontinued. Their files stay online, but they are not recommended for new builds.

## Variants that are developed further

| Variant | Short description | State |
|---|---|---|
| [Nano](Nano/) | 1 output, 5 to 24 V, soldered ESP32-C3 module | Revisions V2.1 to V2.5, all with the status design. Schematics, manufacturing data and ready-made firmware images are available. |
| [Mini](Mini/) | 2 outputs, 5 to 24 V, soldered ESP32-S3 module | Revisions V2.1 to V2.6, all with the status design. Schematics, manufacturing data and ready-made firmware images are available. |
| [Lite S3](Lite-S3/) | 4 outputs, 12 to 24 V, soldered ESP32-S3 module with onboard USB-C port | Revision V2.7 with the status design. Schematic, manufacturing data, assembly drawing and a ready-made firmware image are available. The files of the 3D-printed enclosure are included. |
| Max S3 | successor of the Max with a soldered ESP32-S3 module instead of the plug-in DevKit (see "In development") | (coming soon) |

**In development** (not published yet): the next revisions of Nano, Mini and Max S3 are being designed for a supply voltage of 12 to 24 V. Mini and Max S3 get a switching regulator for the 3.3 V supply; Nano and Lite S3 already have one. The Max S3 gets 8 outputs with the supply voltage, no outputs with 5 V and a board size of 100 × 100 mm. LED strips with 5 V then need an external 5 V power supply; the data line and GND come from the board.

| | Nano | Mini | Lite S3 |
|---|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D view"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D view"> | (no 3D view yet) |
| Revision in this table | V2.5 | V2.6 | V2.7 |
| Status | design | design | design |
| Outputs with the supply voltage | 1 | 2 | 4 |
| Additional outputs with 5 V | ❌ | ❌ | ❌ |
| Supply voltage | 5–24 V | 5–24 V | 12–24 V |
| LED strip voltage | 5–24 V | 5–24 V | 12–24 V |
| Maximum total current at the input | 5 A | 10 A | 12 A |
| Separate 5 V supply for LED strips | ❌ | ❌ | ❌ |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ❌ |
| Voltage and current measurement | ❌ | ✅ | ✅ |
| Temperature sensor | ❌ | ✅ | ✅ |
| Fan connector | ❌ | ❌ | ✅ |
| Microphone connector | ❌ | ✅ | ✅ |
| Infrared receiver | ❌ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ❌ | ✅ | ✅ |
| ESP module | ESP32-C3, soldered | ESP32-S3, soldered | ESP32-S3, soldered |
| USB-C port (firmware only, no supply) | onboard | onboard | onboard |
| Copper layers | 2 | 4 | 4 |
| Size in mm | 45.7 × 36.8 | 94 × 61 | 94 × 94 |

LED strips with 5 V can be used on the Lite S3 only with an external 5 V power supply for the strips. The data line and GND come from the board; the plus terminal of the output carries 12 to 24 V and stays unconnected.

Max S3 is added to this table when its files are published.

## Variants with a plug-in ESP32 DevKit (superseded)

| Variant | Short description | State |
|---|---|---|
| [Lite](Lite/) | 4 outputs, 12 to 24 V, plug-in ESP32 DevKitC | Superseded by the [Lite S3](Lite-S3/); not recommended for new builds. V2.0 is partly verified in hardware and has known faults. V2.1 to V2.5 contain the corrections and have the status design. Ready-made firmware images are available for every revision. |
| Max Eco | 4 outputs with the supply voltage and 4 outputs with 5 V, 12 to 24 V, plug-in ESP32 DevKitC | Discontinued. Not recommended for new builds. |
| Max | same as Max Eco, with an additional input for USB-C Power Delivery and an input for an external 5 V supply | Superseded by the Max S3 (in development); not recommended for new builds. |

| | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D view"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D view"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D view"> |
| Revision in this table | V2.5 | V2.5 (not published) | V2.5 (not published) |
| Status | design, superseded (**V2.0: hardware-verified revision (partly)**) | design, discontinued | design, superseded |
| Outputs with the supply voltage | 4 | 4 | 4 |
| Additional outputs with 5 V | ❌ | ✅ 4 | ✅ 4 |
| Supply voltage | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage | 12–24 V | 12–24 V and 5 V | 12–24 V and 5 V |
| Maximum total current at the input | 12 A | 12 A | 12 A |
| Separate 5 V supply for LED strips | ❌ | ✅ 4 A | ✅ 4 A, or 12 A with an external 5 V supply |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ✅ separate onboard USB-C port |
| Voltage and current measurement | ✅ | ✅ on Input & 5 V | ✅ on Input & 5 V |
| Temperature sensor | ✅ | ✅ | ✅ |
| Fan connector | ✅ | ✅ | ✅ |
| Microphone connector | ✅ | ✅ | ✅ |
| Infrared receiver | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ✅ | ✅ | ✅ |
| ESP module | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in |
| USB-C port (firmware only, no supply) | on DevKit | on DevKit | on DevKit |
| Copper layers | 4 | 4 | 4 |
| Size in mm | 94 × 94 | 139.7 × 94 | 139.7 × 94 |

LED strips with 5 V can be used on the Lite only with an external 5 V power supply for the strips. The data line and GND come from the board; the plus terminal of the output carries 12 to 24 V and stays unconnected.

## Notes on the tables

- The values in the tables are design values of the revision in the row "Revision in this table". The preview pictures are 3D views of these revisions. Lite, Max Eco and Max are shown without the plug-in ESP32 DevKit. A click on a picture opens the larger view.
- In these revisions, Nano, Mini, Lite S3, Lite, Max Eco and Max use the same reverse polarity protection and the same fuse holders. Mini, Lite S3, Lite, Max Eco and Max use the same eight-channel level shifter. The Nano has a single-channel level shifter.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders are derived from WLED and are licensed under the EUPL 1.2.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# LED-Controller

Die LED-Controller steuern adressierbare LED-Streifen. Die Firmware ist WLED, die Verbindung erfolgt über WLAN. Die Varianten unterscheiden sich in der Größe und in der Zahl der Ausgänge. Die kleinste Variante ist der Nano, die größte Variante ist der Max.

**Prototypen, Work in Progress.** Nur die Lite hat eine Fassung, die in Hardware geprüft ist (V2.0, teilweise). Alle anderen Varianten und Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

Weiterentwickelt werden die Varianten mit aufgelötetem ESP-Modul: Nano, Mini, Lite S3 und Max S3. Die Varianten mit gestecktem ESP32 DevKit sind abgelöst: die Lite durch die [Lite S3](Lite-S3/README.md#deutsch) und der Max durch den Max S3 (in Entwicklung). Der Max Eco wird eingestellt. Ihre Dateien bleiben online, werden aber für Neubauten nicht empfohlen.

## Varianten, die weiterentwickelt werden

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano](Nano/README.md#deutsch) | 1 Ausgang, 5 bis 24 V, aufgelötetes ESP32-C3-Modul | Fassungen V2.1 bis V2.5, alle mit dem Status Entwurf. Schaltpläne, Fertigungsdaten und fertige Firmware-Images sind vorhanden. |
| [Mini](Mini/README.md#deutsch) | 2 Ausgänge, 5 bis 24 V, aufgelötetes ESP32-S3-Modul | Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Schaltpläne, Fertigungsdaten und fertige Firmware-Images sind vorhanden. |
| [Lite S3](Lite-S3/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, aufgelötetes ESP32-S3-Modul mit Onboard-USB-C-Anschluss | Fassung V2.7 mit dem Status Entwurf. Schaltplan, Fertigungsdaten, Bestückungsplan und ein fertiges Firmware-Image sind vorhanden. Die Dateien des 3D-gedruckten Gehäuses sind enthalten. |
| Max S3 | Nachfolger des Max mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits (siehe „In Entwicklung“) | (folgt) |

**In Entwicklung** (noch nicht veröffentlicht): Die nächsten Fassungen von Nano, Mini und Max S3 werden für eine Versorgungsspannung von 12 bis 24 V ausgelegt. Mini und Max S3 erhalten einen Schaltregler für die 3,3-V-Versorgung; Nano und Lite S3 haben bereits einen. Der Max S3 erhält 8 Ausgänge mit der Versorgungsspannung, keine Ausgänge mit 5 V und eine Platinengröße von 100 × 100 mm. LED-Streifen mit 5 V brauchen dann ein externes 5-V-Netzteil; Datenleitung und GND kommen von der Platine.

| | Nano | Mini | Lite S3 |
|---|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D-Ansicht"> | (no 3D view yet) |
| Fassung in dieser Tabelle | V2.5 | V2.6 | V2.7 |
| Status | Entwurf | Entwurf | design |
| Ausgänge mit der Versorgungsspannung | 1 | 2 | 4 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ❌ | ❌ |
| Versorgungsspannung | 5–24 V | 5–24 V | 12–24 V |
| Spannung der LED-Streifen | 5–24 V | 5–24 V | 12–24 V |
| Höchster Gesamtstrom am Eingang | 5 A | 10 A | 12 A |
| Eigene 5-V-Versorgung für LED-Streifen | ❌ | ❌ | ❌ |
| Stromversorgung über USB-C Power Delivery | ❌ | ❌ | ❌ |
| Messung von Spannung und Strom | ❌ | ✅ | ✅ |
| Temperatursensor | ❌ | ✅ | ✅ |
| Lüfteranschluss | ❌ | ❌ | ✅ |
| Mikrofonanschluss | ❌ | ✅ | ✅ |
| Infrarot-Empfänger | ❌ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs | ❌ | ✅ | ✅ |
| ESP-Modul | ESP32-C3, gelötet | ESP32-S3, gelötet | ESP32-S3, soldered |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | onboard | onboard | onboard |
| Kupferlagen | 2 | 4 | 4 |
| Größe in mm | 45,7 × 36,8 | 94 × 61 | 94 × 94 |

LED-Streifen mit 5 V lassen sich an der Lite S3 nur mit einem externen 5-V-Netzteil für die Streifen betreiben. Datenleitung und GND kommen von der Platine; der Plus-Anschluss des Ausgangs führt 12 bis 24 V und bleibt frei.

Der Max S3 kommt in diese Tabelle, wenn seine Dateien veröffentlicht sind.

## Varianten mit gestecktem ESP32 DevKit (abgelöst)

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Lite](Lite/README.md#deutsch) | 4 Ausgänge, 12 bis 24 V, gestecktes ESP32 DevKitC | Abgelöst durch die [Lite S3](Lite-S3/README.md#deutsch); für Neubauten nicht empfohlen. V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. V2.1 bis V2.5 enthalten die Korrekturen und haben den Status Entwurf. Für jede Fassung gibt es fertige Firmware-Images. |
| Max Eco | 4 Ausgänge mit der Versorgungsspannung und 4 Ausgänge mit 5 V, 12 bis 24 V, gestecktes ESP32 DevKitC | Eingestellt. Für Neubauten nicht empfohlen. |
| Max | wie Max Eco, zusätzlich mit einem Eingang für USB-C Power Delivery und einem Eingang für eine externe 5-V-Versorgung | Abgelöst durch den Max S3 (in Entwicklung); für Neubauten nicht empfohlen. |

| | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D-Ansicht"> |
| Fassung in dieser Tabelle | V2.5 | V2.5 (nicht veröffentlicht) | V2.5 (nicht veröffentlicht) |
| Status | Entwurf, abgelöst (**V2.0: in Hardware geprüfte Fassung (teilweise)**) | Entwurf, eingestellt | Entwurf, abgelöst |
| Ausgänge mit der Versorgungsspannung | 4 | 4 | 4 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ✅ 4 | ✅ 4 |
| Versorgungsspannung | 12–24 V | 12–24 V | 12–24 V |
| Spannung der LED-Streifen | 12–24 V | 12–24 V und 5 V | 12–24 V und 5 V |
| Höchster Gesamtstrom am Eingang | 12 A | 12 A | 12 A |
| Eigene 5-V-Versorgung für LED-Streifen | ❌ | ✅ 4 A | ✅ 4 A, mit externer 5-V-Versorgung 12 A |
| Stromversorgung über USB-C Power Delivery | ❌ | ❌ | ✅ eigener USB-C-Anschluss auf der Platine |
| Messung von Spannung und Strom | ✅ | ✅ an Eingang & 5 V | ✅ an Eingang & 5 V |
| Temperatursensor | ✅ | ✅ | ✅ |
| Lüfteranschluss | ✅ | ✅ | ✅ |
| Mikrofonanschluss | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ✅ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs | ✅ | ✅ | ✅ |
| ESP-Modul | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | am DevKit | am DevKit | am DevKit |
| Kupferlagen | 4 | 4 | 4 |
| Größe in mm | 94 × 94 | 139,7 × 94 | 139,7 × 94 |

LED-Streifen mit 5 V lassen sich an der Lite nur mit einem externen 5-V-Netzteil für die Streifen betreiben. Datenleitung und GND kommen von der Platine; der Plus-Anschluss des Ausgangs führt 12 bis 24 V und bleibt frei.

## Hinweise zu den Tabellen

- Die Werte in den Tabellen sind Auslegungswerte der Fassung in der Zeile „Fassung in dieser Tabelle“. Die Vorschaubilder sind 3D-Ansichten dieser Fassungen. Lite, Max Eco und Max sind ohne das gesteckte ESP32 DevKit dargestellt. Ein Klick auf ein Bild öffnet die größere Ansicht.
- In diesen Fassungen verwenden Nano, Mini, Lite S3, Lite, Max Eco und Max denselben Verpolungsschutz und dieselben Sicherungshalter. Mini, Lite S3, Lite, Max Eco und Max verwenden denselben achtkanaligen Pegelwandler. Der Nano hat einen einkanaligen Pegelwandler.

## Lizenz

Die Dateien der Platinen stehen unter CC BY-NC-SA 4.0 (siehe [Hauptseite](../README.md#deutsch)). Die Ordner `firmware` sind von WLED abgeleitet und stehen unter der EUPL 1.2.

</details>
