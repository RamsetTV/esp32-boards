# LED-Controller

*English version: [README.md](README.md)*

Die LED-Controller steuern adressierbare LED-Streifen. Die Firmware ist WLED, die Verbindung erfolgt über WLAN. Es gibt fünf Varianten in unterschiedlichen Größen. Die kleinste Variante ist der Nano, die größte Variante ist der Max.

**Prototypen, Work in Progress.** Nur die Lite hat eine Fassung, die in Hardware geprüft ist (V2.0, teilweise). Alle anderen Varianten und Fassungen sind Entwurfsfassungen und nicht in Hardware getestet.

## Varianten

| Variante | Kurzbeschreibung | Stand |
|---|---|---|
| [Nano](Nano/README.de.md) | 1 Ausgang, 5 bis 24 V | Nur Entwurfsfassungen. Schaltpläne und Fertigungsdaten aller Fassungen sind vorhanden. |
| [Mini](Mini/README.de.md) | 2 Ausgänge, 5 bis 24 V | Nur Entwurfsfassungen. Schaltpläne und Fertigungsdaten aller Fassungen sind vorhanden. |
| [Lite](Lite/README.de.md) | 4 Ausgänge, 12 bis 24 V | V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. Neuere Fassungen enthalten die Korrekturen und sind Entwurfsfassungen. Für jede Fassung gibt es fertige Firmware-Images. |
| Max Eco | 4 Ausgänge mit der Versorgungsspannung und 4 Ausgänge mit 5 V, 12 bis 24 V | (folgt) |
| Max | wie Max Eco, zusätzlich mit einem Eingang für USB-C Power Delivery und einem Eingang für eine externe 5-V-Versorgung | (folgt) |

## Vergleich

| | Nano | Mini | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|:---:|:---:|
| Vorschau | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D-Ansicht"> | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D-Ansicht"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D-Ansicht"> |
| Status | Entwurfsfassung | Entwurfsfassung | **V2.0: in Hardware geprüfte Fassung (teilweise)** | Entwurfsfassung | Entwurfsfassung |
| Ausgänge mit der Versorgungsspannung | 1 | 2 | 4 | 4 | 4 |
| Zusätzliche Ausgänge mit 5 V | ❌ | ❌ | ❌ | ✅ 4 | ✅ 4 |
| Versorgungsspannung | 5–24 V | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| Höchster Gesamtstrom am Eingang | 5 A | 10 A | 12 A | 12 A | 12 A |
| Eigene 5-V-Versorgung für LED-Streifen | ❌ | ❌ | ❌ | ✅ 4 A | ✅ 4 A, mit externer 5-V-Versorgung 12 A |
| Stromversorgung über USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ | ✅ eigener Onboard-USB-C-Anschluss |
| Messung von Spannung und Strom | ❌ | ✅ | ✅ | ✅ an Eingang & 5 V | ✅ an Eingang & 5 V |
| Temperatursensor | ❌ | ✅ | ✅ | ✅ | ✅ |
| Lüfteranschluss | ❌ | ❌ | ✅ | ✅ | ✅ |
| Mikrofonanschluss | ❌ | ✅ | ✅ | ✅ | ✅ |
| Infrarot-Empfänger | ❌ | ✅ | ✅ | ✅ | ✅ |
| Taster | ✅ | ✅ | ✅ | ✅ | ✅ |
| Abschaltbare Status-LEDs | ❌ | ✅ | ✅ | ✅ | ✅ |
| ESP-Modul | ESP32-C3, gelötet | ESP32-S3, gelötet | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt | ESP32 DevKitC, gesteckt |
| USB-C-Anschluss (nur Firmware, keine Versorgung) | onboard | onboard | am DevKit | am DevKit | am DevKit |
| Kupferlagen | 2 | 4 | 4 | 4 | 4 |
| Größe in mm | 45,7 × 36,8 | 94 × 61 | 94 × 94 | 139,7 × 94 | 139,7 × 94 |

Die Vorschaubilder sind 3D-Ansichten der aktuellen Entwürfe (Nano V2.5, Mini V2.6, Lite V2.5, Max Eco V2.5, Max V2.5). Lite, Max Eco und Max sind ohne das gesteckte ESP32 DevKit dargestellt. Ein Klick auf ein Bild öffnet die größere Ansicht.

Alle fünf Varianten verwenden denselben Verpolungsschutz und dieselben Sicherungshalter. Mini, Lite, Max Eco und Max verwenden denselben achtkanaligen Pegelwandler. Der Nano hat einen einkanaligen Pegelwandler. Die Werte in der Tabelle sind Auslegungswerte. Für Lite, Max Eco und Max gibt es zusätzlich einen Entwurf mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits.

## Lizenz

Die Dateien der Platinen stehen unter CC BY-NC-SA 4.0 (siehe [Hauptseite](../README.de.md)). Die Ordner `firmware` sind von WLED abgeleitet und stehen unter der EUPL 1.2.
