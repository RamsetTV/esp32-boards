# LED-Controller Mini

*English version: [README.md](README.md)*

Der LED-Controller Mini steuert bis zu zwei adressierbare LED-Streifen mit einer Versorgungsspannung von 5 bis 24 V. Die Firmware ist WLED. Das Modul ESP32-S3 (ESP32-S3-WROOM-1) ist auf die Platine gelötet. Die Firmware wird über den Onboard-USB-C-Anschluss installiert. Die Platine misst die Versorgungsspannung, den Strom und die Temperatur.

<img src="../images/LED-Controller-Mini_V2.6_3d.png" alt="3D-Ansicht des LED-Controllers Mini, Fassung V2.6" width="640">

*3D-Ansicht der Fassung V2.6 (Entwurf).*

**Prototyp, Work in Progress.** Keine Fassung des Mini ist in Hardware getestet. Alle Fassungen haben den Status Entwurf.

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| WLAN | ✅ | 2,4 GHz, über das aufgelötete ESP32-S3-Modul |
| Ausgänge für adressierbare LED-Streifen | ✅ | 2 Ausgänge, jeder mit eigener Mini-Flachsicherung; Datenleitungen mit Pegelwandler |
| Messung von Spannung, Strom und Leistung | ✅ | INA226 |
| Temperatursensor | ✅ | auf der Platine |
| Mikrofonanschluss | ✅ | für ein I2S-Mikrofonmodul (INMP441), für musikgesteuerte Effekte |
| Anschluss für Bewegungsmelder | ✅ | PIR-Sensor an der Stiftleiste J11 |
| Infrarot-Empfänger | ✅ | Buchsenleiste J4 für einen gesteckten Empfänger (TSOP4838), für eine Fernbedienung |
| Taster | ✅ | BOOT-Taster, zugleich Taster für WLED; zusätzlich ein RESET-Taster |
| Erweiterungsanschluss | ✅ | J11: I2C, ein GPIO, 3,3 V und 5 V |
| Stromversorgung 5–24 V | ✅ | Schraubklemme und DC-Buchse (5,5 × 2,1 mm, laut Typenbezeichnung), beide mit Verpolungsschutz |
| Lüfteranschluss | ❌ | |
| Bluetooth | ❌ | WLED nutzt es nicht |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Funk 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrarot-Sender | ❌ | |
| Relaisausgang | ❌ | |
| Stromversorgung über USB-C | ❌ | der Onboard-USB-C-Anschluss dient für Firmware-Updates; er versorgt nur die Steuerelektronik und nicht die LED-Streifen |

Größe der Platine: 94 × 61 mm.

Ein Vergleich mit den anderen LED-Controllern (Nano, Lite, Max Eco und Max) steht auf der Seite [LED-Controller](../README.de.md).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1](V2.1/README.de.md) | 08.11.2026 | Entwurf | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | älteste vorhandene Fassung: der erste Stand (V2.0) mit den Korrekturen desselben Tages (eigene Messleitungen vom INA226 zum Messwiderstand; Kondensator C34 direkt am Eingang des 5-V-Wandlers) |
| [V2.2](V2.2/README.de.md) | 21.11.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Korrekturen nach einer Prüfung gegen die Datenblätter: Freigabe-Pin von U12; Spule L2 mit höherem Sättigungsstrom |
| [V2.3](V2.3/README.de.md) | 22.11.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Widerstand R25 von 24 kΩ auf 24,9 kΩ geändert (5-V-Versorgung der Steuerelektronik bei 5,0 V statt 5,17 V); 240 Durchkontaktierungen aus den Leistungsflächen entfernt; Beschriftung auf der Platine an das Schema der Lite angepasst (größere Beschriftung, Sicherungswerte aufgedruckt, Ausgänge zusätzlich auf der Unterseite beschriftet) |
| [V2.4](V2.4/README.de.md) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | DC-Buchse um 1,25 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.5](V2.5/README.de.md) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | längere Onboard-USB-C-Buchse (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.6](V2.6/README.de.md) | 26.11.2026 | Entwurf | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Mikrofonanschlüsse um 3,81 mm versetzt, sodass ein rundes Mikrofonmodul die Stiftleiste J11 nicht mehr überdeckt |

V2.6 ist die aktuelle Fassung.

## Bekannte Punkte

Keine Fassung ist in Hardware getestet. Die folgenden Punkte stammen aus den Prüfungen des Entwurfs und nicht aus dem Betrieb.

Offene Punkte der aktuellen Fassung V2.6:

- **Drei Stellen mit geringem Abstand zwischen einer Leiterbahn und einer Lötfläche.** Der Abstand beträgt 4,3 bis 5,0 mil (0,11 bis 0,13 mm) an U11 Pin 3, Q1 Pin 9 und U3 Pin 14. Das liegt über dem Mindestwert des Fertigers von 3,5 mil (0,09 mm), und die Prüfung der Entwurfsregeln meldet keinen Fehler.
- **Name der Sicherungshalter in der Bestückungsdatei.** Die Sicherungshalter F1, F3 und F4 sind das Bauteil XF-506P (LCSC C492610). In den Spalten „Device“ und „Footprint“ der Bestückungsdatei (CPL) tragen sie noch den Namen XF-505P. Laut den Datenblättern haben beide Typen dasselbe Anschlussbild, und beide sind für Mini-Flachsicherungen ausgelegt.
- **Mikrofonmodul:** Die beiden Buchsenleisten für das Mikrofon haben einen Reihenabstand von 7,62 mm. Dieser Abstand ist nicht an einem INMP441-Modul überprüft.
- **Beschriftung auf der Unterseite:** Die Texte „Ausgang 1 - max. 5A“ und „Ausgang 2 - max. 5A“ liegen jeweils über vier abgedeckten Durchkontaktierungen. Der Druck kann an diesen Stellen leicht unterbrochen sein.
- **Spule L2 (ab V2.2):** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.

Fehler älterer Fassungen, die in einer späteren Fassung korrigiert sind:

- **V2.1: U12 (LM66100) sperrt keinen Rückstrom.** Der Freigabe-Pin von U12 liegt an Masse. Laut Datenblatt sperrt das Bauteil Rückstrom nur, wenn dieser Pin mit seinem Ausgang verbunden ist. Ab V2.2 korrigiert.
- **V2.1: Die Spule L2** hat einen Sättigungsstrom von 2,35 A. Das ist weniger als die Strombegrenzung des 5-V-Wandlers (2,4 bis 3,6 A). Ab V2.2 korrigiert.
- **V2.1 bis V2.5: Die Mikrofonanschlüsse liegen zu nah an der Stiftleiste J11.** Ein rundes INMP441-Modul würde die Stiftleiste J11 um etwa 2 mm überdecken. Das Mikrofonmodul und Stecker auf den Pins 2 bis 5 von J11 ließen sich dann nicht gleichzeitig verwenden. Die Pins 2 und 5 werden auch für den Bewegungsmelder verwendet. Ab V2.6 korrigiert: Der Abstand zwischen einem Modul mit 15 mm Durchmesser und Steckern auf J11 beträgt 1,90 mm.

Grenzen, die für alle Fassungen gelten:

- **Sicherungen:** Die Sicherungshalter sind für Flachsicherungen des Typs Mini ausgelegt. Die Hauptsicherung F1 hat einen Wert von 15 A. Die Sicherungen F3 und F4 der Ausgänge haben einen Wert von je 7,5 A. Jeder Ausgang ist für einen Dauerstrom von 5 A ausgelegt, beide Ausgänge zusammen für 10 A. Wenn die Platine über die DC-Buchse versorgt wird, wird in F1 eine Sicherung mit höchstens 5 A eingesetzt.
- **R47 und R48** (330 Ω in den Datenleitungen) sind Schutzwiderstände. Wenn eine Datenleitung eine Versorgungsspannung von 24 V berührt, wird der Widerstand zerstört und die übrigen Bauteile bleiben unbeschädigt. Der Widerstand muss danach ersetzt werden.
- **Temperatursensor:** Der Mini verwendet denselben Sensortyp wie die Lite (DS18B20U(MY), LCSC C22360666). Auf der Lite V2.0 meldet ein Sensor dieses Typs eine Seriennummer mit ungültiger Prüfsumme. Unverändertes WLED ignoriert einen solchen Sensor. Ob sich jeder Sensor dieses Typs so verhält, ist nicht bekannt.
- **Betrieb mit 5 V:** Am Eingang der Platine müssen mindestens etwa 4,6 V ankommen. Bei langen, dünnen Zuleitungen und hohem Strom sinkt die Versorgung des Pegelwandlers sonst unter 4,5 V.
- **Nur USB angeschlossen:** Der Pegelwandler ist dann versorgt und treibt die Datenleitung eines LED-Streifens, der keine Versorgung hat. Der Widerstand von 330 Ω begrenzt den Strom auf etwa 12 mA.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. An einer Platine wurde nichts gemessen.

## Was getestet ist

- In Hardware ist nichts getestet. Alle Fassungen haben den Status Entwurf.
- Automatische Prüfungen der aktuellen Fassung V2.6 (ausgeführt am 26.11.2026): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (94 Bauteile, keine Abweichung bei den Anschlüssen). Eine eigene Verbindungsprüfung hat in den 56 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung.
- Die Schaltung der Fassung V2.2 wurde am 22.11.2026 Bauteil für Bauteil mit der Schaltung der Lite verglichen. Die Bauteile, die von der Lite abweichen, wurden gegen die Datenblätter geprüft. Dabei wurde kein Schaltungsfehler gefunden.
- Die Anschlussbelegung der integrierten Schaltungen und des ESP32-S3-Moduls wurde am 23.11.2026 mit den Datenblättern der Hersteller verglichen (Fassung V2.5). Dabei wurde kein Verdrahtungsfehler gefunden.
- Nicht geprüft: der Spannungsabfall im Leistungsweg bei einer Versorgung mit 5 V und die Erwärmung in einem Gehäuse. Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Die elektromagnetische Verträglichkeit wurde nicht untersucht.
- Diese Prüfungen beweisen nicht, dass die Platine funktioniert.

## Firmware

Die Firmware ist WLED. Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung und den Patches. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die Pin-Belegung ist für alle Fassungen gleich. Deshalb dient ein Paar fertiger Firmware-Images allen Fassungen: ein Image für die erste Installation über den Onboard-USB-C-Anschluss und eines für Updates über die WLED-Oberfläche. Die Images sind übersetzt und noch auf keiner Platine installiert worden. Sie liegen im Ordner `firmware` der [V2.6](V2.6/firmware/README.md); die README jedes anderen Ordners `firmware` verweist darauf und nennt ihre SHA256-Werte. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

## Hinweise zu den Dateien

- Die Fertigungsdaten sind Exporte des Entwurfs aus EasyEDA Pro. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die Bestückungsdatei (CPL) enthält alle 94 Bauteile. Die BOM enthält 83 Bauteile. Die folgenden 11 Bauteile fehlen in der BOM: die Sicherungshalter F1, F3 und F4, die DC-Buchse J2, die Buchsenleisten J8 und J9 für das Mikrofon, die Stiftleiste J11, die Ausgangsklemmen J12 und J13, der Schiebeschalter SW1 und der Taster SW2. Die CPL-Datei nennt diese Bauteile. Alle sind bedrahtete Bauteile, die im Entwurf von der BOM ausgenommen sind.
- Schaltpläne als PDF gibt es für V2.1, V2.2 und V2.3. Für V2.4, V2.5 und V2.6 ist noch kein Schaltplan gezeichnet. V2.4 und V2.6 ändern die Schaltung nicht, sondern versetzen Anschlüsse auf der Platine. V2.5 verwendet eine andere USB-C-Buchse (HX TYPE-C 16P L10.0 statt TYPE-C-31-M-12).
- Die Dokumente sind derzeit in deutscher Sprache.
- Technische Dokumentation: (folgt)
- 3D-gedrucktes Gehäuse: (folgt)
- Löt- und Inbetriebnahme-Anleitung: (folgt)
