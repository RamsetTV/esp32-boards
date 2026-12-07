# LED-Controller Nano

*English version: [README.md](README.md)*

Der LED-Controller Nano steuert einen adressierbaren LED-Streifen mit einer Versorgungsspannung von 5 bis 24 V. Die Firmware ist WLED. Das Modul ESP32-C3 (ESP32-C3-MINI-1) ist auf die Platine gelötet. Die Firmware wird über den Onboard-USB-C-Anschluss installiert. Der Nano ist der kleinste LED-Controller. Er hat keine Messung von Spannung, Strom oder Temperatur und keine Status-LEDs.

<img src="../images/LED-Controller-Nano_V2.5_3d.png" alt="3D-Ansicht des LED-Controllers Nano, Fassung V2.5" width="480">

*3D-Ansicht der Fassung V2.5 (Entwurf).*

**Prototyp, Work in Progress.** Keine Fassung des Nano ist in Hardware getestet. Alle Fassungen haben den Status Entwurf.

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| WLAN | ✅ | über das aufgelötete ESP32-C3-Modul |
| Ausgänge für adressierbare LED-Streifen | ✅ | 1 Ausgang mit Mini-Flachsicherung; Datenleitung mit Pegelwandler |
| Taster | ✅ | BOOT-Taster, zugleich Taster für WLED; die Platine hat keinen Reset-Taster |
| Stromversorgung 5–24 V | ✅ | DC-Buchse (5,5 × 2,1 mm, laut Typenbezeichnung) mit Verpolungsschutz |
| Messung von Spannung, Strom und Leistung | ❌ | |
| Temperatursensor | ❌ | |
| Lüfteranschluss | ❌ | |
| Mikrofonanschluss | ❌ | |
| Anschluss für Bewegungsmelder | ❌ | |
| Infrarot-Empfänger | ❌ | |
| Erweiterungsanschluss | ❌ | |
| Bluetooth | ❌ | WLED nutzt es nicht |
| LAN / PoE | ❌ | |
| Thread | ❌ | |
| Funk 433 / 868 MHz | ❌ | |
| DMX512 | ❌ | |
| Infrarot-Sender | ❌ | |
| Relaisausgang | ❌ | |
| Stromversorgung über USB-C | ❌ | der Onboard-USB-C-Anschluss dient für Firmware-Updates; er versorgt nur die Steuerelektronik und nicht den LED-Streifen |

Größe der Platine: 45,7 × 36,8 mm.

Ein Vergleich mit den anderen LED-Controllern (Mini, Lite, Max Eco und Max) steht auf der Seite [LED-Controller](../README.de.md).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen |
|---|---|---|---|---|
| [V2.1](V2.1/README.de.md) | 10.11.2026 | Entwurf | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL), Firmware-Einstellungen und Firmware-Images | erste Fassung: erster Stand vom 09.11.2026 mit den Änderungen nach einer Prüfung am 10.11.2026 (Abwärtswandler LMR51610 für eine Eingangsspannung bis 65 V; Taster von der Antenne weg versetzt; Durchkontaktierungen in den Leistungsflächen ergänzt) |
| [V2.2](V2.2/README.de.md) | 21.11.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Korrektur nach einer Prüfung gegen die Datenblätter: Spule L1 mit höherem Sättigungsstrom |
| [V2.3](V2.3/README.de.md) | 22.11.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | Beschriftung auf der Platine an das Schema der Lite angepasst: Ausgangsklemme mit „+ D −“ beschriftet; Ausgang und Sicherungswert auf der Unterseite aufgedruckt; der Titel auf der Unterseite war spiegelverkehrt gedruckt und ist korrigiert; drei Masse-Durchkontaktierungen versetzt und eine entfernt, sodass alle Masse-Durchkontaktierungen mindestens 10 mil (0,25 mm) Abstand zu anderem Kupfer haben |
| [V2.4](V2.4/README.de.md) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | DC-Buchse um 2,77 mm nach außen versetzt, sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |
| [V2.5](V2.5/README.de.md) | 22.11.2026 | Entwurf | Fertigungsdaten, Firmware-Einstellungen und Firmware-Images | längere Onboard-USB-C-Buchse (10,0 mm statt 7,35 mm), sodass ihre Vorderseite bündig mit der Außenseite der Gehäusewand ist |

V2.5 ist die aktuelle Fassung.

## Bekannte Punkte

Keine Fassung ist in Hardware getestet. Die folgenden Punkte stammen aus den Prüfungen des Entwurfs und nicht aus dem Betrieb.

Offene Punkte der aktuellen Fassung V2.5:

- **Der Kondensator C7 liegt sehr nah an U2.** Der Abstand zwischen den beiden Bauteilen beträgt etwa 0,3 mm. Der Abstand zwischen ihren Lötflächen beträgt 19,5 mil (0,5 mm). Das ist kein Fehler, lässt aber wenig Platz für das Löten von Hand.
- **Name von U2 in der Bestückungsdatei.** Der Abwärtswandler U2 ist der LMR51610YDBVR. Die BOM und die Schaltplan-PDFs nennen dieses Bauteil. In der Spalte „Device“ der Bestückungsdatei (CPL) trägt U2 noch den Namen TPS560430XDBVR. Das ist das Bauteil des ersten Stands vom 09.11.2026. Beide Bauteile haben dieselbe Anschlussbelegung.
- **Spule L1 (ab V2.2):** Die Lötflächen liegen vollständig unter dem Gehäuse des Bauteils. Das Bauteil lässt sich nicht mit einem Lötkolben löten. Dafür ist Heißluft erforderlich. Ob ein Bestückungsdienst diese Spule vorrätig hat, ist nicht geprüft.

Fehler älterer Fassungen, die in einer späteren Fassung korrigiert sind:

- **V2.1: Die Spule L1** hat einen Sättigungsstrom von 1,3 bis 1,6 A. Das ist weniger als die Strombegrenzung des Abwärtswandlers (bis 1,95 A). Ab V2.2 korrigiert.
- **V2.1 und V2.2: Der Titel auf der Unterseite** der Platine ist spiegelverkehrt gedruckt. Ab V2.3 korrigiert.

Grenzen, die für alle Fassungen gelten:

- **Sicherung:** Der Sicherungshalter F1 ist für Flachsicherungen des Typs Mini ausgelegt. Es wird eine Sicherung mit höchstens 5 A eingesetzt. Die DC-Buchse ist der einzige Eingang. Der Wert von 5 A stammt aus der Typenbezeichnung der DC-Buchse (DC-005K-5A-2.0). Ihr Datenblatt nennt keinen Stromwert.
- **Versorgungsspannung:** Die Nennspannung der Versorgung darf höchstens 24 V betragen. Die absolute Grenze ist 26 V.
- **Betrieb mit 5 V:** Mit einem 5-V-Netzteil erhält der Pegelwandler etwa 4,5 V. Das ist die untere Grenze seines Versorgungsbereichs (4,5 bis 5,5 V).
- **Kein Pufferkondensator:** Die Platine hat keinen Elektrolytkondensator am Eingang. Für einen langen LED-Streifen wird ein Kondensator von 470 bis 1000 µF direkt am Anfang des Streifens empfohlen.

Alle Werte in diesem Abschnitt sind aus den Platinendaten, dem Schaltplan und den Datenblättern berechnet. An einer Platine wurde nichts gemessen.

## Was getestet ist

- In Hardware ist nichts getestet. Alle Fassungen haben den Status Entwurf.
- Automatische Prüfungen der aktuellen Fassung V2.5 (zuletzt am 23.11.2026 ausgeführt): Die Prüfung der Entwurfsregeln in EasyEDA Pro meldet keine Fehler. Die Netzlisten von Schaltplan und Platine sind identisch (43 Bauteile, 150 Anschlüsse). Eine eigene Verbindungsprüfung hat in den 24 Netzen, die sie prüft (alle Netze außer Masse), keine offene Verbindung gefunden. Es gibt keine Leiterbahnenden ohne Verbindung, keine Durchkontaktierungen in Lötflächen und kein Kupfer in der Antennenzone.
- Die Anschlussbelegung der integrierten Schaltungen und des ESP32-C3-Moduls wurde am 23.11.2026 mit den Datenblättern der Hersteller verglichen. Dabei wurde kein Verdrahtungsfehler gefunden.
- Nicht geprüft: Die Strombelastbarkeit der Kupferflächen wurde nicht nachgerechnet. Erwärmung und elektromagnetische Verträglichkeit wurden nicht untersucht.
- Diese Prüfungen beweisen nicht, dass die Platine funktioniert.

## Firmware

Die Firmware ist WLED. Jeder Fassungsordner enthält einen Ordner `firmware` mit den WLED-Build-Einstellungen für diese Fassung. Diese Dateien sind von WLED abgeleitet. Sie stehen unter der EUPL 1.2 und nicht unter der Lizenz der Platinen. Die Pin-Belegung ist für alle Fassungen gleich. Deshalb dient ein Paar fertiger Firmware-Images allen Fassungen: ein Image für die erste Installation über den Onboard-USB-C-Anschluss und eines für Updates über die WLED-Oberfläche. Die Images sind übersetzt und noch auf keiner Platine installiert worden. Sie liegen im Ordner `firmware` der [V2.5](V2.5/firmware/README.md); die README jedes anderen Ordners `firmware` verweist darauf und nennt ihre SHA256-Werte. Einzelheiten stehen in der README des jeweiligen Ordners `firmware` (in englischer Sprache).

## Hinweise zu den Dateien

- Die Fertigungsdaten sind Exporte des Entwurfs aus EasyEDA Pro. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die BOM und die Bestückungsdatei (CPL) enthalten alle 43 Bauteile.
- Schaltpläne als PDF gibt es für V2.1, V2.2 und V2.3. Für V2.4 und V2.5 ist noch kein Schaltplan gezeichnet. V2.4 ändert die Schaltung nicht, sondern versetzt die DC-Buchse auf der Platine. V2.5 verwendet eine andere USB-C-Buchse (HX TYPE-C 16P L10.0 statt TYPE-C-31-M-12).
- Die Dokumente sind derzeit in deutscher Sprache.
- Technische Dokumentation: (folgt)
- 3D-gedrucktes Gehäuse: (folgt)
- Löt- und Inbetriebnahme-Anleitung: (folgt)
