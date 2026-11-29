# LED-Controller Lite

*English version: [README.md](README.md)*

Der LED-Controller Lite steuert bis zu vier adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur.

Bis zum 25.11.2026 hieß die Platine „Light“. Ältere Dateien, die Schaltpläne und der Aufdruck auf der Platine bis V2.4 verwenden noch diesen Namen.

<img src="../images/LED-Controller-Lite_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Lite, Fassung V2.5" width="640">

*3D-Ansicht der Fassung V2.5 (Entwurf, ohne das ESP32-Modul dargestellt).*

**Prototyp, Work in Progress.** Nur die Fassung V2.0 ist gebaut und in Betrieb. Die V2.0 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen sind Entwürfe und noch nicht gebaut.

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| WLAN | ✅ | 2,4 GHz, über das ESP32-Modul |
| Ausgänge für adressierbare LED-Streifen | ✅ | 4 Ausgänge, jeder mit eigener Mini-Flachsicherung; Datenleitungen mit Pegelwandler |
| Messung von Spannung, Strom und Leistung | ✅ | INA226 |
| Temperatursensor | ✅ | auf der Platine |
| Lüfteranschluss | ✅ | PWM-Drehzahlregelung und Tachosignal |
| Mikrofonanschluss | ✅ | für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte |
| Anschluss für Bewegungsmelder | ✅ | PIR-Sensor an der Stiftleiste J11 |
| Infrarot-Empfänger | ✅ | für eine Fernbedienung |
| Taster | ✅ | |
| Erweiterungsanschluss | ✅ | J11: I2C, ein GPIO, 3,3 V und 5 V |
| Stromversorgung 12–24 V | ✅ | XT60-Anschluss und DC-Buchse (5,5 × 2,1 mm, laut Typenbezeichnung), beide mit Verpolungsschutz |
| Bluetooth | ❌ | WLED nutzt es nicht |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Funk 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrarot-Sender | ❌ | |
| Relaisausgang | ❌ | |
| Stromversorgung über USB-C | ❌ | der USB-Anschluss des DevKits dient nur für Firmware-Updates (keine Versorgung der Platine) |

Größe der Platine: 94 × 94 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Mini, Max Eco und Max) steht auf der Seite [LED-Controller](../README.de.md).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| **V2.0** | 02.11.2026 | **gebaut & teilweise getestet** | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | erste Fassung; siehe „Bekannte Fehler der V2.0“ |
| V2.1 | 08.11.2026 | Entwurf – nicht getestet | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Strommessung: eigene Messleitungen vom INA226 zum Messwiderstand; zusätzlicher Eingangskondensator am 5-V-Wandler |
| V2.2 | 18.11.2026 | Entwurf – nicht getestet | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | größere Beschriftung auf der Platine; Ausgänge zusätzlich auf der Unterseite beschriftet |
| V2.3 | 21.11.2026 | Entwurf – nicht getestet | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom; größere Schottky-Diode D8; Diode D11 in der Leitung des Drehzahlsignals des Lüfters; Sicherungswerte für beide Eingänge aufgedruckt |
| V2.4 | 22.11.2026 | Entwurf – nicht getestet | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | XT60-Anschluss und DC-Buchse nach außen versetzt, sodass ihre Vorderseiten bündig mit der Außenseite der Gehäusewand sind |
| V2.5 | 26.11.2026 | Entwurf – nicht getestet | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Mikrofonanschlüsse und Lüfteranschluss vom ESP32-Modul weg versetzt, sodass ein rundes Mikrofonmodul neben das Modul passt |
| Lite S3 | 28.11.2026 | Entwurf – nicht getestet | (folgt) | Variante mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits |

## Bekannte Fehler der V2.0

Fehler, die in einer späteren Fassung korrigiert sind:

- **Die Strommessung zeigt zu hohe Werte an.** Der INA226 hat keine eigenen Messleitungen zum Messwiderstand. Deshalb wird ein Teil der Leiterbahn mitgemessen. Eine Platine wurde mit einem Multimeter verglichen. Bei dieser Platine korrigiert ein Widerstandswert von 1,66 mΩ anstelle von 1,0 mΩ den angezeigten Wert. Andere Platinen können einen anderen Wert benötigen, und der angezeigte Wert ändert sich mit der Temperatur um einige Prozent. Ab V2.1 korrigiert.
- **U12 (LM66100) sperrt keinen Rückstrom**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während der ESP32 noch mit USB verbunden ist. USB trennen, bevor die Versorgung abgeschaltet wird. Ab V2.3 korrigiert.
- **Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers. Das ist nur bei Überlast oder bei einem Kurzschluss der 5-V-Versorgung von Bedeutung. Ab V2.3 korrigiert.
- **Über die Diode D8** fließt der gesamte Strom der 5-V-Versorgung. Sie wird bei etwa 0,8 A zu heiß. An J11 Pin 6 höchstens etwa 0,3 A zusätzlich entnehmen. Die Spannung an diesem Pin beträgt 4,7 bis 4,9 V statt 5,0 V. Ab V2.3 korrigiert.
- **Lüfter-Jumper JP3 in Stellung 2–3:** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 in Stellung 1–2 lassen. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Dieses Ergebnis ist aus dem Schaltplan hergeleitet und wurde nicht gemessen. Ab V2.3 korrigiert.
- **Die Mikrofonanschlüsse liegen zu nah am ESP32-Modul.** Ein rundes INMP441-Modul (Durchmesser 14 bis 15 mm) würde das ESP32-Modul um 1,4 bis 1,9 mm überdecken. Das ist aus den Platinendaten der V2.2 und der V2.4 berechnet. Ein Foto der gebauten V2.0 zeigt dieselbe Anordnung. Das Mikrofonmodul mit einer zusätzlichen Buchsenleiste höher setzen oder mit Leitungen anschließen. Ab V2.5 korrigiert.

Grenzen, die für alle Fassungen gelten:

- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den gebauten Platinen meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) sind Schutzwiderstände. Wenn eine Datenleitung die Versorgungsspannung berührt, wird der Widerstand zerstört und die übrigen Bauteile bleiben unbeschädigt. Der Widerstand muss danach ersetzt werden.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Der Halter ist mit 15 A je Kontakt angegeben. Ein dauerhafter Gesamtstrom von etwa 11 A ist eine sinnvolle Grenze. Wenn die Platine über die DC-Buchse versorgt wird, in F1 eine Sicherung mit höchstens 5 A einsetzen.

Mit Ausnahme der Strommessung sind alle oben genannten Werte aus dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an der Platine gemessen.

## Was auf der V2.0 getestet ist

- Die Platine ist seit dem 20.11.2026 mit WLED 16.0.1 und einem 24-V-LED-Streifen an Ausgang 1 in Betrieb.
- Die Strommessung wurde an zwei Betriebspunkten mit einem Multimeter verglichen (siehe oben).
- Der Temperatursensor funktioniert mit dem Firmware-Patch.
- Für die Ausgänge 2 bis 4, den Lüfteranschluss, den Mikrofonanschluss und den Anschluss für den Bewegungsmelder sind noch keine Testergebnisse festgehalten.

## Firmware

Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Jeder Ordner `firmware` enthält außerdem zwei fertige Firmware-Images: eines für die Erstinstallation über USB und eines für Updates über die WLED-Oberfläche. Die Images enthalten keine WLAN-Daten und keine persönliche Konfiguration. Sie sind gebaut und noch auf keiner Platine installiert worden. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

## Hinweise zu den Dateien

- Die Fertigungsdaten der V2.0 sind die Dateien, nach denen die gebauten Platinen gefertigt wurden. Sie enthalten BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro mit allen 126 Bauteilen. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre CPL enthält nur die 105 Bauteile, die maschinell bestückt werden.
- Die Fertigungsdaten von Fassungen, die nicht gebaut wurden, sind Exporte des Entwurfs im aktuellen Stand. Nach ihnen wurde keine Platine gefertigt. Jeder dieser Ordner weist in einer README darauf hin.
- Die Dokumente sind derzeit in deutscher Sprache.
- Das 3D-gedruckte Gehäuse liegt im Ordner [`enclosure/`](enclosure/README.de.md).
- Die technische Dokumentation im Ordner [`docs/`](docs/) beschreibt die Fassung V2.3 (Entwurf – nicht getestet).
- Löt- und Inbetriebnahme-Anleitung: (folgt)
