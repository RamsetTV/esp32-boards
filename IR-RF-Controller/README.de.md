# IR-RF-Controller

*English version: [README.md](README.md)*

Der IR-RF-Controller steuert Geräte über Funk (433 und 868 MHz), über Infrarot und über DMX512. Er wird aus Home Assistant bedient. Die Firmware ist ESPHome. Das Modul ESP32 DevKitC (38 Pin) wird auf Buchsenleisten der Platine gesteckt. Die Platine wird über USB-C mit 5 V versorgt. Ab der Fassung V2.6 hat die Platine getrennte DMX-Anschlüsse für Eingang und Ausgang. Die Variante IR-RF-Controller Pro V3.0 (kurz V3 Pro) trägt statt des gesteckten DevKits ein aufgelötetes ESP32-S3-Modul und hat zusätzlich einen Netzwerkanschluss mit Power over Ethernet.

<p>
  <img src="images/IR-RF-Controller_V1.1_photo.jpg" alt="Foto des IR-RF-Controllers, Fassung V1.1" width="53%">
  <img src="images/IR-RF-Controller_V1.2_3d.png" alt="3D-Ansicht des IR-RF-Controllers, Fassung V1.2" width="45%">
</p>

*Links: Foto der Fassung V1.1 mit dem ESP32-Modul und den Antennen. Rechts: 3D-Ansicht der Fassung V1.2 (Entwurfsfassung, ohne das ESP32-Modul dargestellt). Die V1.2 unterscheidet sich von der V1.1 im Wert von R7 und in den Antennenleitungen. 3D-Ansichten der V2.6 und der V3 Pro stehen auf den Seiten dieser Fassungen.*

**Prototyp, Work in Progress.** Nur die Fassung V1.1 ist in Hardware geprüft (teilweise). Die V1.1 hat Fehler. Sie stehen unten und sind in den neueren Fassungen korrigiert. Alle neueren Fassungen sind Entwurfsfassungen.

## Funktionen

| Funktion | V1.1 bis V2.5 | V2.6 | V3 Pro |
|---|:---:|:---:|:---:|
| ESP-Modul | ESP32 DevKitC (38 Pin), gesteckt | ESP32 DevKitC (38 Pin), gesteckt | ESP32-S3-WROOM-1-N8, aufgelötet |
| Kupferlagen der Leiterplatte | 2 | 2 | 4 |
| WLAN (2,4 GHz, über das ESP32-Modul) | ✅ | ✅ | ✅ |
| Bluetooth (über das ESP32-Modul; ESPHome kann es als Bluetooth-Proxy nutzen) | ✅ | ✅ | ✅ |
| Funk 433 MHz (CC1101-Modul mit eigenem Antennenanschluss) | ✅ | ✅ | ✅ |
| Funk 868 MHz (zweites CC1101-Modul mit eigenem Antennenanschluss) | ✅ | ✅ | ✅ |
| DMX512, galvanisch getrennt, XLR-Anschlüsse | ✅ Eingang und Ausgang; die Platine sendet oder empfängt | ✅ getrennte Anschlüsse DMX IN und DMX OUT mit je einem eigenen Baustein | ✅ wie V2.6 |
| Schalter für DMX: Durchschleifen (THRU) oder Abschluss (TERM) | ❌ | ✅ | ✅ |
| Infrarot-Sender mit Infrarot-LEDs auf der Platine | ✅ | ✅ vier LEDs | ✅ vier LEDs |
| 3,5-mm-Buchse für einen externen Infrarot-Sender | ✅ | ✅ mit ESD-Schutzdiode | ✅ mit ESD-Schutzdiode |
| Infrarot-Empfänger (zum Anlernen der Codes von Fernbedienungen) | ✅ | ✅ | ✅ |
| Relaisausgang: Wechselkontakt (COM, NO, NC) an einer 3-poligen Klemme, nur für Kleinspannung | ✅ bis 24 V | ✅ Aufdruck: max. 30 V DC / 2 A | ✅ Aufdruck: max. 30 V DC / 2 A |
| Taster | ✅ | ✅ | ✅ |
| Erweiterungsanschluss J4 (3,3-V-Anschluss) | ✅ drei GPIOs und 3,3 V | ✅ 3,3 V über eine Sicherung, ein Ausgang (TX), ein Eingang (EXT), ESD-Schutz | ✅ 3,3 V über eine Sicherung, UART (TX, RX), ESD-Schutz |
| Stromversorgung über USB-C (5 V) | ✅ nur Versorgung | ✅ nur Versorgung, mit Sicherung und Schutzdiode; eine Versorgung von mindestens 5 V ist erforderlich | ✅ mit elektronischer Sicherung |
| 3,3-V-Versorgung der Platine | Linearregler AMS1117-3.3 | Abwärtswandler LMR51610 | Abwärtswandler SY8089 |
| Firmware-Updates über USB | ✅ über den USB-Anschluss des DevKits | ✅ über den USB-Anschluss des DevKits | ✅ über den USB-C-Anschluss der Platine |
| Messung der 5-V-Versorgung | ❌ | ✅ wählbar über den Jumper JP1 | ❌ |
| LAN | ❌ | ❌ | ✅ 10/100 Mbit/s |
| Power over Ethernet | ❌ | ❌ | ✅ IEEE 802.3af |
| Thread | ❌ | ❌ | ❌ |
| Ausgänge für adressierbare LED-Streifen | ❌ | ❌ | ❌ |
| Messung von Strom und Leistung | ❌ | ❌ | ❌ |
| Temperatursensor | ❌ | ❌ | ❌ |
| Lüfteranschluss | ❌ | ❌ | ❌ |
| Mikrofonanschluss | ❌ | ❌ | ❌ |
| Anschluss für Bewegungsmelder | ❌ | ❌ | ❌ |
| Stromversorgung 12–24 V | ❌ | ❌ | ❌ |

Die Werte für V2.6 und V3 Pro sind Entwurfswerte. Anschlüsse, Pin-Belegung und Hinweise stehen auf den Seiten [V2.6](V2.6/README.de.md) und [V3 Pro](V3.0-Pro/README.de.md).

## Fassungen

| Fassung | Datum | Status | Hier vorhanden | Änderungen und bekannte Fehler |
|---|---|---|---|---|
| **V1.1** | 02.11.2026 | **in Hardware geprüfte Fassung (teilweise)** | Schaltplan, Fertigungsdaten (Gerber, BOM, CPL) | erste Fassung; siehe „Bekannte Fehler der V1.1“ |
| V1.2 | 08.11.2026 | Entwurfsfassung | Schaltplan, Fertigungsdaten | R7 auf 56 Ω geändert; Antennenleitungen überarbeitet |
| V1.3 | 18.11.2026 | Entwurfsfassung | Fertigungsdaten | größere Beschriftung auf der Platine; Pin-Namen des ESP32-Moduls auf der Platine aufgedruckt |
| V2.0 | 20.11.2026 | Entwurfsfassung | Schaltplan, Berechnungen, Fertigungsdaten | Schaltung des Infrarot-Senders neu ausgelegt; DMX-Baustein auf ISO3088 geändert; Umschaltung der Versorgung korrigiert; Mindestlast für den isolierten DC/DC-Wandler ergänzt |
| V2.1 | 21.11.2026 | Entwurfsfassung | Schaltplan, Ergänzung zu den Berechnungen, Fertigungsdaten | Infrarot-LEDs in einer Reihe angeordnet; Infrarot-Empfänger versetzt; Betriebs-LED abschaltbar |
| V2.2 | 22.11.2026 | Entwurfsfassung | Fertigungsdaten | 3,5-mm-Buchse versetzt, sodass ihre Vorderseite bündig mit der Gehäusewand ist |
| V2.3 | 22.11.2026 | Entwurfsfassung | Fertigungsdaten | USB-C-Anschluss durch einen längeren Typ ersetzt, der bis zur Gehäusewand reicht |
| V2.4 | 22.11.2026 | Entwurfsfassung | Fertigungsdaten | 3,5-mm-Buchse durch einen anderen Typ ersetzt |
| V2.5 | 22.11.2026 | Entwurfsfassung | Fertigungsdaten | Antennenanschlüsse durch einen längeren Typ ersetzt, der sich mit einer Mutter am Gehäuse befestigen lässt |
| [V2.6](V2.6/README.de.md) | 06.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware | getrennte DMX-Anschlüsse für Eingang und Ausgang mit Schalter THRU / TERM; Abwärtswandler für die 3,3-V-Versorgung, Mindestversorgung 5 V; Sicherung und Schutzdiode am USB-C-Eingang; Messung der 5-V-Versorgung; Erweiterungsanschluss J4 neu belegt, mit Sicherung und ESD-Schutz; ESD-Schutz an der 3,5-mm-Buchse; geänderte GPIO-Belegung; siehe Seite der Fassung |
| [V3 Pro](V3.0-Pro/README.de.md) (V3.0) | 06.12.2026 | Entwurf | Schaltplan, Fertigungsdaten, Firmware | Variante mit aufgelötetem ESP32-S3, LAN und PoE; DMX-Teil wie V2.6; siehe Seite der Fassung |

## Bekannte Fehler der V1.1

- **R7 (22 Ω) an der Buchse für einen externen Infrarot-Sender** wird überlastet, wenn die Platine längere Zeit sendet. Diese Buchse nur für kurze Sendungen verwenden oder R7 durch einen Widerstand mit 47 bis 68 Ω (Bauform 0603) ersetzen. Ab V1.2 korrigiert.
- **DMX-Baustein ISO3082:** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s. In allen bisherigen Tests mit kurzen Leitungen hat er fehlerfrei gesendet und empfangen. Ab V2.0 verwendet der Entwurf den ISO3088.
- **Die Betriebs-LED** ist hell und lässt sich nicht abschalten. Ab V2.1 ist sie abschaltbar.

## Was auf der V1.1 getestet ist

- Die Fassung wurde mit ESPHome betrieben. Funk, Infrarot und der DMX-Ausgang wurden dabei verwendet.
- Das Senden und Empfangen von DMX512 zwischen zwei Platinen ist getestet. Der Testbericht steht im Repository [esphome-dmx-tests](https://github.com/RamsetTV/esphome-dmx-tests).

## Hinweise zu den Dateien

- Von der Fassung V1.1 liegt kein Schaltplan-Export vor. Die Schaltplan-PDFs der V1.1 sind aus denen der V1.2 abgeleitet. Geändert wurden nur der Wert von R7 und die Versionsangabe. Die übrigen Änderungen der V1.2 betreffen nur das Layout der Leiterplatte.
- Der Ordner `V1.1/manufacturing/` enthält BOM und CPL in zwei Ausführungen. Die Dateien ohne Zusatz sind der vollständige Export aus EasyEDA Pro. Sie enthalten alle 67 Bauteile einschließlich der 16 bedrahteten Bauteile, mit den Teilenummern der Hersteller. Die Dateien mit dem Zusatz `_JLC` enthalten nur die Spalten, die JLCPCB für das Hochladen verlangt. Ihre CPL enthält nur die 51 SMD-Bauteile für die maschinelle Bestückung. Für eine Bestellung werden das Gerber-Archiv, eine BOM und eine CPL benötigt.
- Ab der V2.6 enthält der Ordner `manufacturing/` zwei Unterordner mit gleichen Dateinamen: `JLCPCB/` mit den Dateien für das Hochladen bei JLCPCB und `Other/` mit denselben Platinendaten für andere Hersteller. Dazu enthält der Ordner einen Bestückungsplan mit allen Bezeichnern, weil nicht alle Bezeichner auf der Platine gedruckt sind. Die README im Ordner `manufacturing/` erklärt die Unterschiede.
- Die Fertigungsdaten der Entwurfsfassungen sind Exporte des Entwurfs. Sie sind nicht durch eine Fertigung geprüft. Jeder dieser Ordner weist in einer README darauf hin.
- Die Fassungen V1.x und V2.x sind zwei Entwicklungslinien. Die V1.3 führt die Linie der V1.1 fort. Die V2.0 ist ein überarbeiteter Entwurf, der von der V1.3 ausgeht. Die V3 Pro ist eine Variante der V2.6 mit aufgelötetem ESP32-S3, LAN und PoE.
- Die technische Dokumentation im Ordner `docs/` beschreibt die V1.2 und nennt die Unterschiede zur V1.1.
- Das 3D-gedruckte Gehäuse liegt im Ordner [`enclosure/`](enclosure/README.de.md). Druckdateien für V2.6 und V3 Pro: (folgt)
- Ab der V2.6 enthält der Ordner `firmware/` der Fassung die ESPHome-Konfiguration und fertige Firmware-Images. Die Firmware lässt sich übersetzen; auf diesen Fassungen der Platine wurde sie noch nicht betrieben. Firmware für die älteren Fassungen und die Löt- und Inbetriebnahme-Anleitung: (folgt)
- Die Dokumente sind derzeit in deutscher Sprache.
