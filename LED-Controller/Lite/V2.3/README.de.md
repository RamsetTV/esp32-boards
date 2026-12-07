# LED-Controller Lite V2.3

*English version: [README.md](README.md)*

**Status: Entwurf, auslaufend.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert. Die Fassungen der Lite mit gestecktem ESP32 DevKit werden nicht weiterentwickelt.

Die V2.3 ist eine Fassung des [LED-Controllers Lite](../README.de.md) mit gestecktem ESP32 DevKitC (38 Pin). Datum der Fassung: 21.11.2026.

## Änderungen gegenüber der V2.2

- Nach einer Prüfung gegen die Datenblätter sind vier Punkte korrigiert: Der Freigabe-Pin von U12 liegt am Ausgang des Bausteins, die Spule L2 hat einen höheren Sättigungsstrom, die Schottky-Diode D8 ist eine PMEG4030ER für 3 A statt einer B5819W, und die Diode D11 ersetzt den Widerstand R57 in der Leitung des Drehzahlsignals des Lüfters.
- Die Sicherungswerte für beide Eingänge sind auf die Platine gedruckt.

Die Fertigungsdaten der V2.3 in diesem Repository enthalten bereits die Änderung der V2.4: Der XT60-Anschluss J1 liegt 1,06 mm und die DC-Buchse J2 1,25 mm weiter außen als in der V2.2. Bis auf die Fassungsnummer im Titel auf der Platine sind die Fertigungsdaten von V2.3 und V2.4 gleich. Der Schaltplan der V2.3 ist davon nicht betroffen.

Ein bekannter Fehler dieser Fassung, der in einer späteren Fassung korrigiert ist, betrifft die Lage der Mikrofonanschlüsse. Einzelheiten stehen auf der Seite der Lite: [Bekannte Fehler der V2.0](../README.de.md#bekannte-fehler-der-v20).

## Dateien

| Ordner | Inhalt |
|---|---|
| [`schematic/`](schematic/) | Schaltplan als zwei PDF: die gezeichneten Blätter in A4, mit der Gesamtseite als letzter Seite ([`LED-Controller-Lite_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.3_schematic_sheets_A4.pdf)), und die Gesamtseite in A3 ([`LED-Controller-Lite_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Fertigungsdaten: Gerber-Archiv, BOM und CPL, siehe die [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED-Build-Einstellungen für diese Fassung, Patches und fertige Firmware-Images (README in englischer Sprache) |
