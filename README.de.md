# Platinen für Home Assistant – Arbeitsstand

*English version: [README.md](README.md)*

**Work in Progress.** Alle Inhalte dieses Repositorys befinden sich noch in der Entwicklung. Die Platinen sind **Prototypen**. Jede Platine durchläuft Entwurf, Hardwaretest und Verbesserung. Nicht jede Fassung hat alle diese Schritte durchlaufen.

## Platinen

| Platine | Zweck | Stand |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/README.de.md) | Funk (433 und 868 MHz), Infrarot und DMX512, gesteuert aus Home Assistant. Die Variante Pro V3.0 hat zusätzlich LAN und PoE. Firmware: ESPHome | V1.1 ist teilweise in Hardware geprüft und hat bekannte Fehler. Neuere Fassungen enthalten die Korrekturen und haben den Status Entwurf. Die neuesten Fassungen sind die V2.6 und die Variante Pro V3.0. |
| [LED-Controller](LED-Controller/README.de.md) | Controller für adressierbare LED-Streifen. Weiterentwickelt werden Nano, Mini, Lite S3 und Max S3 mit aufgelötetem ESP-Modul. Lite, Max Eco und Max mit gestecktem ESP32 DevKit laufen aus. Firmware: WLED | [Nano](LED-Controller/Nano/README.de.md), [Mini](LED-Controller/Mini/README.de.md) und [Lite](LED-Controller/Lite/README.de.md) sind veröffentlicht, jeweils mit fertigen Firmware-Images. Die Lite V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. Alle anderen Fassungen haben den Status Entwurf. Lite S3 und Max S3: (folgt) |

Weitere Platinen sind in Vorbereitung.

## Was „Prototyp“ hier bedeutet

- Jede Fassung hat einen **Status**. „In Hardware geprüfte Fassung“ bedeutet: Die Fassung ist in Hardware getestet, und auf der Seite der Platine steht, was getestet ist. Der Zusatz „(teilweise)“ bedeutet: Nur ein Teil der Funktionen ist getestet. „Entwurf“ bedeutet: Die Fassung hat die automatischen Prüfungen des Entwurfs bestanden und ist nicht in Hardware getestet.
- **„In Hardware geprüft“ bedeutet nicht „fehlerfrei“.** Eine solche Fassung funktioniert, sie hat aber bekannte Fehler und Schwächen, so wie eine frühe Version einer Software. Diese Fehler stehen auf der Seite der jeweiligen Platine und sind in den neueren Fassungen korrigiert.
- **„Neuer“ bedeutet nicht „getestet“.** Die neueren Fassungen enthalten diese Korrekturen, sie haben aber den Status Entwurf. Ihre Änderungen sind berechnet und geprüft. Sie sind nicht in Hardware getestet und können Fehler enthalten, die noch nicht bekannt sind.
- Wer eine Platine nachbaut, wählt deshalb zwischen einer getesteten Fassung mit bekannten Fehlern und einer korrigierten Fassung ohne praktischen Test.
- Der Nachbau erfolgt auf eigene Verantwortung. Vor einer Bestellung ist die Tabelle der Fassungen zu lesen.

## Unterstützen

Dieses Projekt wird privat finanziert. Aus Kostengründen wurden die aktuellen Fassungen noch nicht gefertigt. Spenden werden für die Fertigung und den Test der Prototypen und für die Weiterentwicklung verwendet. Jede Unterstützung ist freiwillig und sehr willkommen.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Rückmeldungen, Fehlerberichte und Erfahrungen aus dem Nachbau sind ebenso wertvoll.

## Lizenz

Alle Inhalte stehen unter der Lizenz [CC BY-NC-SA 4.0](LICENSE). Die Inhalte dürfen nachgebaut, geändert und weitergegeben werden, wenn der Verfasser genannt und dieselbe Lizenz verwendet wird. **Eine kommerzielle Nutzung ist nicht erlaubt.**

Ausnahmen: Die Ordner `firmware` des LED-Controllers enthalten Dateien, die von WLED abgeleitet sind. Für diese Dateien gilt die Lizenz von WLED, die EUPL 1.2. Die Ordner `firmware` des IR-RF-Controllers enthalten ESPHome-Konfigurationen und Firmware-Images, die die ESPHome-Laufzeit enthalten. Für diese Dateien gilt die GNU General Public License Version 3 (GPLv3). Jeder dieser Ordner enthält eine eigene Datei `LICENSE`.

Verfasser: RamsetTV · Schaltpläne und Platinen erstellt mit EasyEDA Pro
