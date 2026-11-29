<p align="center"><img src="images/RamsetTV.png" width="150" alt="RamsetTV"></p>

# Platinen für Home Assistant – Arbeitsstand

*English version: [README.md](README.md)*

**Work in Progress.** Alle Inhalte dieses Repositorys befinden sich noch in der Entwicklung. Die Platinen sind **Prototypen**. Jede Platine wird entworfen, gebaut, getestet und verbessert. Nicht jede Fassung hat alle diese Schritte durchlaufen.

## Platinen

| Platine | Zweck | Stand |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/README.de.md) | Funk (433 und 868 MHz), Infrarot und DMX512, gesteuert aus Home Assistant. Firmware: ESPHome | V1.1 ist gebaut und in Betrieb und hat bekannte Fehler. Neuere Fassungen enthalten die Korrekturen und liegen als Entwurf vor. |
| [LED-Controller](LED-Controller/README.de.md) | Controller für adressierbare LED-Streifen in fünf Größen: Nano, Mini, Lite, Max Eco und Max. Firmware: WLED | Die Variante [Lite](LED-Controller/Lite/README.de.md) ist veröffentlicht: V2.0 ist gebaut und in Betrieb und hat bekannte Fehler, neuere Fassungen liegen als Entwurf vor. Die übrigen Varianten: (folgt) |

Weitere Platinen sind in Vorbereitung.

## Was „Prototyp“ hier bedeutet

- Jede Fassung hat einen **Status**. „gebaut & teilweise getestet“ bedeutet: Die Platine ist gebaut und in Betrieb, und auf der Seite der Platine steht, was getestet ist. „Entwurf – nicht getestet“ bedeutet: Die Platine ist nicht gebaut und nicht in Hardware getestet.
- **„Gebaut“ bedeutet nicht „fehlerfrei“.** Eine gebaute Fassung funktioniert, sie hat aber bekannte Fehler und Schwächen, so wie eine frühe Version einer Software. Diese Fehler stehen auf der Seite der jeweiligen Platine und sind in den neueren Fassungen korrigiert.
- **„Neuer“ bedeutet nicht „getestet“.** Die neueren Fassungen enthalten diese Korrekturen, sie sind aber noch nicht gebaut. Ihre Änderungen sind berechnet und geprüft. Sie sind nicht in Hardware getestet und können Fehler enthalten, die noch nicht bekannt sind.
- Wer eine Platine nachbaut, wählt deshalb zwischen einer getesteten Fassung mit bekannten Fehlern und einer korrigierten Fassung ohne praktischen Test.
- Der Nachbau erfolgt auf eigene Verantwortung. Vor einer Bestellung bitte die Versionsliste lesen.

## Unterstützen

Dieses Projekt wird privat finanziert. Aus Kostengründen wurden die aktuellen Fassungen noch nicht gefertigt. Spenden werden für die Fertigung und den Test der Prototypen und für die Weiterentwicklung verwendet. Jede Unterstützung ist freiwillig und sehr willkommen.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Rückmeldungen, Fehlerberichte und Erfahrungen aus dem Nachbau sind ebenso wertvoll.

## Lizenz

Alle Inhalte stehen unter der Lizenz [CC BY-NC-SA 4.0](LICENSE). Die Inhalte dürfen nachgebaut, geändert und weitergegeben werden, wenn der Verfasser genannt und dieselbe Lizenz verwendet wird. **Eine kommerzielle Nutzung ist nicht erlaubt.**

Ausnahme: Die Ordner `firmware` enthalten Dateien, die von WLED abgeleitet sind. Für diese Dateien gilt die Lizenz von WLED, die EUPL 1.2. Jeder dieser Ordner enthält eine eigene Datei `LICENSE`.

Verfasser: RamsetTV · Schaltpläne und Platinen erstellt mit EasyEDA Pro
