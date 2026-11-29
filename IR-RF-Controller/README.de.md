# IR-RF-Controller

*English version: [README.md](README.md)*

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine wird über USB-C mit 5 V versorgt.

<p>
  <img src="images/IR-RF-Controller_V1.1_photo.jpg" alt="Foto des gebauten IR-RF-Controllers, Fassung V1.1" width="53%">
  <img src="images/IR-RF-Controller_V1.2_3d.png" alt="3D-Ansicht des IR-RF-Controllers, Fassung V1.2" width="45%">
</p>

*Links: die gebaute Fassung V1.1 mit dem ESP32-Modul und den Antennen. Rechts: 3D-Ansicht der Fassung V1.2 (Entwurf, ohne das ESP32-Modul dargestellt). Die V1.2 unterscheidet sich von der V1.1 im Wert von R7 und in den Antennenleitungen.*

**Prototyp, Work in Progress.** Nur die Fassung V1.1 ist gebaut und in Betrieb. Die V1.1 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen sind Entwürfe und noch nicht gebaut.

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| WLAN | ✅ | 2,4 GHz, über das ESP32-Modul |
| Bluetooth | ✅ | über das ESP32-Modul; ESPHome kann es als Bluetooth-Proxy nutzen |
| Funk 433 MHz | ✅ | CC1101-Modul mit eigenem Antennenanschluss |
| Funk 868 MHz | ✅ | zweites CC1101-Modul mit eigenem Antennenanschluss |
| DMX512 | ✅ | galvanisch getrennt; XLR-Anschlüsse für Eingang und Ausgang; die Platine sendet oder empfängt |
| Infrarot-Sender | ✅ | drei Infrarot-LEDs auf der Platine und eine 3,5-mm-Buchse für einen externen Infrarot-Sender |
| Infrarot-Empfänger | ✅ | zum Anlernen der Codes von Fernbedienungen |
| Relaisausgang | ✅ | Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme; nur für Kleinspannung bis 24 V |
| Taster | ✅ | |
| Erweiterungsanschluss | ✅ | J4: drei GPIOs und 3,3 V |
| Stromversorgung über USB-C | ✅ | 5 V über den Onboard-USB-C-Anschluss (nur Versorgung); Firmware-Updates über den USB-Anschluss des DevKits |
| LAN / PoE | ❌ | vorgesehen für die Variante V3 Pro (Entwurf) |
| Thread | ❌ | |
| Ausgänge für adressierbare LED-Streifen | ❌ | |
| Messung von Spannung, Strom und Leistung | ❌ | |
| Temperatursensor | ❌ | |
| Lüfteranschluss | ❌ | |
| Mikrofonanschluss | ❌ | |
| Anschluss für Bewegungsmelder | ❌ | |
| Stromversorgung 12–24 V | ❌ | |

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen und bekannte Fehler |
|---|---|---|---|---|
| **V1.1** | 02.11.2026 | **gebaut & teilweise getestet** | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL) | erste Fassung; siehe „Bekannte Fehler der V1.1“ |
| V1.2 | 08.11.2026 | Entwurf – nicht getestet | Schaltplan, Fertigungsdaten | R7 auf 56 Ω geändert; Antennenleitungen überarbeitet |
| V1.3 | 18.11.2026 | Entwurf – nicht getestet | Fertigungsdaten | größere Beschriftung auf der Platine; Pin-Namen des ESP32-Moduls auf der Platine aufgedruckt |
| V2.0 | 20.11.2026 | Entwurf – nicht getestet | Schaltplan, Berechnungen, Fertigungsdaten | Schaltung des Infrarot-Senders neu ausgelegt; DMX-Baustein auf ISO3088 geändert; Umschaltung der Versorgung korrigiert; Mindestlast für den isolierten DC/DC-Wandler ergänzt |
| V2.1 | 21.11.2026 | Entwurf – nicht getestet | Schaltplan, Ergänzung zu den Berechnungen, Fertigungsdaten | Infrarot-LEDs in einer Reihe angeordnet; Infrarot-Empfänger versetzt; Betriebs-LED abschaltbar |
| V2.2 | 22.11.2026 | Entwurf – nicht getestet | Fertigungsdaten | 3,5-mm-Buchse versetzt, sodass ihre Vorderseite bündig mit der Gehäusewand ist |
| V2.3 | 22.11.2026 | Entwurf – nicht getestet | Fertigungsdaten | USB-C-Anschluss durch einen längeren Typ ersetzt, der bis zur Gehäusewand reicht |
| V2.4 | 22.11.2026 | Entwurf – nicht getestet | Fertigungsdaten | 3,5-mm-Buchse durch einen anderen Typ ersetzt |
| V2.5 | 22.11.2026 | Entwurf – nicht getestet | Fertigungsdaten | Antennenanschlüsse durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt |
| V3 Pro | 25.11.2026 | Entwurf – nicht getestet | (folgt) | Variante mit ESP32-S3, LAN und PoE |

## Bekannte Fehler der V1.1

- **R7 (22 Ω) an der Buchse für einen externen Infrarot-Sender** wird überlastet, wenn die Platine längere Zeit sendet. Diese Buchse nur für kurze Sendungen verwenden oder R7 durch einen Widerstand mit 47 bis 68 Ω (Bauform 0603) ersetzen. Ab V1.2 korrigiert.
- **DMX-Baustein ISO3082:** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s. In allen bisherigen Tests mit kurzen Leitungen hat er fehlerfrei gesendet und empfangen. Ab V2.0 verwendet der Entwurf den ISO3088.
- **Die Betriebs-LED** ist hell und lässt sich nicht abschalten. Ab V2.1 ist sie abschaltbar.

## Was auf der V1.1 getestet ist

- Die Platine ist mit ESPHome in Betrieb. Funk, Infrarot und der DMX-Ausgang sind im Einsatz.
- Das Senden und Empfangen von DMX512 zwischen zwei Platinen wurde am 28.11.2026 getestet: [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests)

## Hinweise zu den Dateien

- Von der Fassung V1.1 wurde kein Schaltplan-Export aufbewahrt. Die Schaltplan-PDFs der V1.1 sind aus denen der V1.2 abgeleitet. Geändert wurden nur der Wert von R7 und die Versionsangabe. Die übrigen Änderungen der V1.2 betreffen nur das Layout der Leiterplatte.
- Der Ordner `V1.1/manufacturing/` enthält BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro. Sie enthalten alle 67 Bauteile einschließlich der 16 bedrahteten Bauteile, mit den Teilenummern der Hersteller. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre CPL enthält nur die 51 SMD-Bauteile für die maschinelle Bestückung. Für eine Bestellung werden das Gerber-Archiv, eine BOM und eine CPL benötigt.
- Die Fertigungsdaten von Fassungen, die nicht gebaut wurden, sind Exporte des Entwurfs im aktuellen Stand. Nach ihnen wurde keine Platine gefertigt. Jeder dieser Ordner weist in einer README darauf hin.
- Die Fassungen V1.x und V2.x sind zwei Entwicklungslinien. Die V1.3 führt die gebaute V1.1 fort. Die V2.0 ist ein überarbeiteter Entwurf, der von der V1.3 ausgeht.
- Die technische Dokumentation im Ordner `docs/` beschreibt die V1.2 und nennt die Unterschiede zur V1.1.
- Das 3D-gedruckte Gehäuse liegt im Ordner [`enclosure/`](enclosure/README.de.md).
- Firmware (ESPHome-Konfiguration) und die Löt- und Inbetriebnahme-Anleitung: (folgt)
- Die Dokumente sind derzeit in deutscher Sprache.
