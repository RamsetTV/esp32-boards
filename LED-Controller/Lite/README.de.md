# LED-Controller Lite

*English version: [README.md](README.md)*

Der LED-Controller Lite steuert bis zu vier adressierbare LED-Streifen mit einer Versorgungsspannung von 12 bis 24 V. Die Firmware ist WLED. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur.

Bis zum 25.11.2026 hieß die Platine „Light“. Ältere Dateien, die Schaltpläne und der Aufdruck auf der Platine bis V2.4 verwenden noch diesen Namen.

<img src="../images/LED-Controller-Lite_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Lite, Fassung V2.5" width="640">

*3D-Ansicht der Fassung V2.5 (Entwurf, ohne das ESP32-Modul dargestellt).*

**Prototyp, Work in Progress.** Nur die Fassung V2.0 ist in Hardware geprüft (teilweise). Die V2.0 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen haben den Status Entwurf und sind nicht in Hardware getestet.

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
| [**V2.0**](V2.0/README.de.md) | 02.11.2026 | **in Hardware geprüfte Fassung (teilweise)**, auslaufend | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | erste Fassung; siehe „Bekannte Fehler der V2.0“ |
| [V2.1](V2.1/README.de.md) | 08.11.2026 | Entwurf, auslaufend | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Strommessung: eigene Messleitungen vom INA226 zum Messwiderstand; Kondensator C34 direkt an den Eingang des 5-V-Wandlers U10 versetzt; Sicherungshalter XF-506P statt XF-505P |
| [V2.2](V2.2/README.de.md) | 18.11.2026 | Entwurf, auslaufend | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | größere Beschriftung auf der Platine; Ausgänge zusätzlich auf der Unterseite beschriftet |
| [V2.3](V2.3/README.de.md) | 21.11.2026 | Entwurf, auslaufend | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom; Schottky-Diode D8 für 3 A (PMEG4030ER); Diode D11 in der Leitung des Drehzahlsignals des Lüfters; Sicherungswerte für beide Eingänge aufgedruckt; in den Fertigungsdaten in diesem Repository liegen XT60-Anschluss und DC-Buchse bereits an den Stellen der V2.4 |
| [V2.4](V2.4/README.de.md) | 22.11.2026 | Entwurf, auslaufend | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | XT60-Anschluss und DC-Buchse nach außen versetzt, sodass ihre Vorderseiten nahezu bündig mit der Außenseite der Gehäusewand sind (0,15 mm dahinter, bereits in den Fertigungsdaten der V2.3 in diesem Repository enthalten) |
| [V2.5](V2.5/README.de.md) | 26.11.2026 | Entwurf, auslaufend | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Mikrofonanschlüsse und Lüfteranschluss vom ESP32-Modul weg versetzt, sodass ein rundes Mikrofonmodul neben das Modul passt |
| Lite S3 | 28.11.2026 | Entwurf | (folgt) | Variante mit aufgelötetem ESP32-S3-Modul anstelle des gesteckten DevKits |

Die Fassungen V2.0 bis V2.5 mit gestecktem ESP32 DevKit werden nicht weiterentwickelt. Weiterentwickelt wird nur die Variante Lite S3.

## Bekannte Fehler der V2.0

Fehler, die in einer späteren Fassung korrigiert sind:

- **Die Strommessung zeigt zu hohe Werte an.** Der INA226 hat keine eigenen Messleitungen zum Messwiderstand. Deshalb wird ein Teil der Leiterbahn mitgemessen. Eine Platine wurde mit einem Multimeter verglichen. Bei dieser Platine korrigiert ein Widerstandswert von 1,66 mΩ anstelle von 1,0 mΩ den angezeigten Wert. Andere Platinen können einen anderen Wert benötigen, und der angezeigte Wert ändert sich mit der Temperatur um einige Prozent. Ab V2.1 korrigiert.
- **U12 (LM66100) sperrt keinen Rückstrom**, wenn die Versorgung mit 12 bis 24 V abgeschaltet wird, während der ESP32 noch mit USB verbunden ist. Vor dem Abschalten der Versorgung muss USB getrennt werden. Ab V2.3 korrigiert.
- **Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers. Das ist nur bei Überlast oder bei einem Kurzschluss der 5-V-Versorgung von Bedeutung. Ab V2.3 korrigiert.
- **Über die Diode D8** fließt der gesamte Strom der 5-V-Versorgung. Sie wird bei etwa 0,8 A zu heiß. An J11 Pin 6 dürfen höchstens etwa 0,3 A zusätzlich entnommen werden. Die Spannung an diesem Pin beträgt 4,7 bis 4,9 V statt 5,0 V. Ab V2.3 korrigiert.
- **Lüfter-Jumper JP3 in Stellung 2–3:** Wenn der Lüfter abgeschaltet ist, kann die Leitung des Drehzahlsignals mehr als 3,6 V an GPIO 39 anlegen. JP3 bleibt in Stellung 1–2. WLED regelt einen 4-poligen Lüfter über dessen PWM-Leitung. Dieses Ergebnis ist aus dem Schaltplan hergeleitet und wurde nicht gemessen. Ab V2.3 korrigiert.
- **Die Mikrofonanschlüsse liegen zu nah am ESP32-Modul.** Ein rundes INMP441-Modul (Durchmesser 14 bis 15 mm) würde das ESP32-Modul um 1,4 bis 1,9 mm überdecken. Das ist aus den Platinendaten der V2.2 und der V2.4 berechnet. Ein Foto einer Platine V2.0 zeigt dieselbe Anordnung. Abhilfe: Das Mikrofonmodul wird mit einer zusätzlichen Buchsenleiste höher gesetzt oder mit Leitungen angeschlossen. Ab V2.5 korrigiert.

Grenzen, die für alle Fassungen gelten:

- **Temperatursensor:** Der DS18B20-kompatible Sensor auf den getesteten Platinen der V2.0 meldet eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Der Patch in den Ordnern `firmware` akzeptiert ihn.
- **R47 bis R50** (330 Ω in den Datenleitungen) sind Schutzwiderstände. Wenn eine Datenleitung die Versorgungsspannung berührt, wird der Widerstand zerstört und die übrigen Bauteile bleiben unbeschädigt. Der Widerstand muss danach ersetzt werden.
- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Der Halter ist mit 15 A je Kontakt angegeben. Ein dauerhafter Gesamtstrom von etwa 11 A ist eine sinnvolle Grenze. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt.

Mit Ausnahme der Strommessung sind alle oben genannten Werte aus dem Schaltplan und den Datenblättern berechnet. Sie wurden nicht an der Platine gemessen.

Hinweis zu den Fassungen V2.1 bis V2.5:

- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1 und F3 bis F6 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.

## Was auf der V2.0 getestet ist

- Die Fassung wurde mit WLED 16.0.1 und einem 24-V-LED-Streifen an Ausgang 1 betrieben.
- Die Strommessung wurde an zwei Betriebspunkten mit einem Multimeter verglichen (siehe oben).
- Der Temperatursensor funktioniert mit dem Firmware-Patch.
- Für die Ausgänge 2 bis 4, den Lüfteranschluss, den Mikrofonanschluss und den Anschluss für den Bewegungsmelder sind noch keine Testergebnisse festgehalten.

## Firmware

Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Jeder Ordner `firmware` enthält außerdem zwei fertige Firmware-Images: eines für die erste Installation über USB und eines für Updates über die WLED-Oberfläche. Sie sind übersetzt und noch auf keiner Platine installiert worden. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

## Hinweise zu den Dateien

- Die Fertigungsdaten der V2.0 sind die Dateien, nach denen die getesteten Platinen gefertigt wurden. Sie enthalten BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro: Die CPL nennt alle 126 Bauteile, die BOM die 104 oberflächenmontierten Bauteile. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre BOM und CPL nennen die 105 Bauteile für die Bestückung durch den Hersteller: die 104 oberflächenmontierten Bauteile und den XT60-Anschluss J1.
- Die Fertigungsdaten der Fassungen mit dem Status Entwurf sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die Dokumente sind derzeit in deutscher Sprache.
- Das 3D-gedruckte Gehäuse liegt im Ordner [`enclosure/`](enclosure/README.de.md).
- Die technische Dokumentation im Ordner [`docs/`](docs/) beschreibt die Fassung V2.3 (Entwurf).
- Löt- und Inbetriebnahme-Anleitung: (folgt)
