# LED-Controller

*English version: [README.md](README.md)*

Die LED-Controller steuern adressierbare LED-Streifen. Die Firmware ist WLED, die Verbindung erfolgt über WLAN. Die Varianten unterscheiden sich in der Größe und in der Zahl der Ausgänge. Die kleinste Variante ist der Nano, die größte Variante ist der Max.

**Prototypen, Work in Progress.** Nur die Lite hat eine Fassung, die in Hardware geprüft ist (V2.0, teilweise). Alle anderen Varianten und Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

Weiterentwickelt werden die Varianten mit aufgelötetem ESP-Modul: Nano, Mini, Lite S3 und Max S3. Die Varianten mit gestecktem ESP32 DevKit laufen aus: Lite, Max Eco und Max. Sie werden nicht weiterentwickelt.

## Varianten, die weiterentwickelt werden

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano](Nano/README.de.md) | 1 Ausgang, 5 bis 24 V, aufgelötetes ESP32-C3-Modul | Fassungen V2.1 bis V2.5, alle mit dem Status Entwurf. Schaltpläne, Fertigungsdaten und fertige Firmware-Images sind vorhanden. |
| [Mini](Mini/README.de.md) | 2 Ausgänge, 5 bis 24 V, aufgelötetes ESP32-S3-Modul | Fassungen V2.1 bis V2.6, alle mit dem Status Entwurf. Schaltpläne, Fertigungsdaten und fertige Firmware-Images sind vorhanden. |
| Lite S3 | Variante der Lite mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits | (folgt) |
| Max S3 | Nachfolger des Max mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits (siehe „In Entwicklung“) | (folgt) |

**In Entwicklung** (noch nicht veröffentlicht): Die nächsten Fassungen dieser Varianten werden für eine Versorgungsspannung von 12 bis 24 V ausgelegt. Mini, Lite S3 und Max S3 erhalten einen Schaltregler für die 3,3-V-Versorgung; der Nano hat bereits einen. Der Max S3 erhält 8 Ausgänge mit der Versorgungsspannung, keine Ausgänge mit 5 V und eine Platinengröße von 100 × 100 mm. LED-Streifen mit 5 V brauchen dann ein externes 5-V-Netzteil; Datenleitung und GND kommen von der Platine.

| | Nano | Mini |
|---|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D-Ansicht"> |
| Fassung in dieser Tabelle | V2.5 | V2.6 |
| Status | Entwurf | Entwurf |
| Ausgänge mit der Versorgungsspannung | 1 | 2 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ❌ |
| Versorgungsspannung | 5–24 V | 5–24 V |
| Spannung der LED-Streifen | 5–24 V | 5–24 V |
| Höchster Gesamtstrom am Eingang | 5 A | 10 A |
| Eigene 5-V-Versorgung für LED-Streifen | ❌ | ❌ |
| Stromversorgung über USB-C Power Delivery | ❌ | ❌ |
| Messung von Spannung und Strom | ❌ | ✅ |
| Temperatursensor | ❌ | ✅ |
| Lüfteranschluss | ❌ | ❌ |
| Mikrofonanschluss | ❌ | ✅ |
| Infrarot-Empfänger | ❌ | ✅ |
| Taster | ✅ | ✅ |
| Abschaltbare Status-LEDs | ❌ | ✅ |
| ESP-Modul | ESP32-C3, gelötet | ESP32-S3, gelötet |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | onboard | onboard |
| Kupferlagen | 2 | 4 |
| Größe in mm | 45,7 × 36,8 | 94 × 61 |

Lite S3 und Max S3 kommen in diese Tabelle, wenn ihre Dateien veröffentlicht sind.

## Varianten mit gestecktem ESP32 DevKit (auslaufend)

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Lite](Lite/README.de.md) | 4 Ausgänge, 12 bis 24 V, gestecktes ESP32 DevKitC | Auslaufend. V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. V2.1 bis V2.5 enthalten die Korrekturen und haben den Status Entwurf. Für jede Fassung gibt es fertige Firmware-Images. |
| Max Eco | 4 Ausgänge mit der Versorgungsspannung und 4 Ausgänge mit 5 V, 12 bis 24 V, gestecktes ESP32 DevKitC | Auslaufend. |
| Max | wie Max Eco, zusätzlich mit einem Eingang für USB-C Power Delivery und einem Eingang für eine externe 5-V-Versorgung | Auslaufend. |

| | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D-Ansicht"> |
| Fassung in dieser Tabelle | V2.5 | V2.5 (nicht veröffentlicht) | V2.5 (nicht veröffentlicht) |
| Status | Entwurf, auslaufend (**V2.0: in Hardware geprüfte Fassung (teilweise)**) | Entwurf, auslaufend | Entwurf, auslaufend |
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
- In diesen Fassungen verwenden Nano, Mini, Lite, Max Eco und Max denselben Verpolungsschutz und dieselben Sicherungshalter. Mini, Lite, Max Eco und Max verwenden denselben achtkanaligen Pegelwandler. Der Nano hat einen einkanaligen Pegelwandler.

## Lizenz

Die Dateien der Platinen stehen unter CC BY-NC-SA 4.0 (siehe [Hauptseite](../README.de.md)). Die Ordner `firmware` sind von WLED abgeleitet und stehen unter der EUPL 1.2.
