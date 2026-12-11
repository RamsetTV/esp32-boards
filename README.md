# Boards for Home Assistant – work in progress

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Work in progress.** All content of this repository is still under development. The boards are **prototypes**. Each board passes through design, hardware test and improvement. Not every revision has completed all of these steps.

## Boards

| Board | Purpose | State |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/) | Radio (433 and 868 MHz), infrared and DMX512, controlled from Home Assistant. The variant Pro V3.0 additionally has LAN and PoE. Firmware: ESPHome | V1.1 is partly verified in hardware and has known faults. Newer revisions contain the corrections and have the status design. The newest revisions are V2.6 and the variant Pro V3.0. |
| [LED-Controller](LED-Controller/) | Controllers for addressable LED strips. Nano, Mini, Lite and Max with a soldered ESP module are developed further. Lite Dev and Max Dev with a plug-in ESP32 DevKit are superseded (successors: Lite and Max), Max Eco Dev is discontinued. Firmware: WLED | [Nano](LED-Controller/Nano/), [Mini](LED-Controller/Mini/), [Lite Dev](LED-Controller/Lite-Dev/) and [Lite](LED-Controller/Lite/) are published, each with ready-made firmware images. Lite Dev V2.0 is partly verified in hardware and has known faults. All other revisions have the status design. Max: (coming soon) |

Further boards are in preparation.

## What "prototype" means here

- Every revision has a **status**. "Hardware-verified revision" means: the revision has been tested in hardware, and the page of the board lists what has been tested. The addition "(partly)" means: only a part of the functions has been tested. "Design" means: the revision has passed the automatic checks of the design and has not been tested in hardware.
- **"Hardware-verified" does not mean "without faults".** Such a revision works, but it has known faults and weaknesses, in the same way as an early version of a software. These faults are listed on the page of the board and are corrected in the newer revisions.
- **"Newer" does not mean "tested".** The newer revisions contain these corrections, but they have the status design. Their changes are calculated and checked. They are not tested in hardware and can contain faults that are not known yet.
- A person who builds a board therefore chooses between a tested revision with known faults and a corrected revision without a practical test.
- Rebuilding a board is at the builder's own risk. The revision table is to be read before an order is placed.

## Support

This project is privately funded. The current revisions have the status design (explained above). Donations are used to manufacture and test the prototypes and to continue their development. Any support is voluntary and greatly appreciated.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Feedback, bug reports and build experience are equally valuable.

## Licence

All content is licensed under [CC BY-NC-SA 4.0](LICENSE). You may build, change and share it if you name the author and use the same licence. **Commercial use is not permitted.**

Exceptions: the `firmware` folders of the LED-Controller contain files that are derived from WLED. For these files the licence of WLED applies, the EUPL 1.2. The `firmware` folders of the IR-RF-Controller contain ESPHome configurations and firmware images that include the ESPHome runtime. For these files the GNU General Public License version 3 (GPLv3) applies. Each of these folders contains its own `LICENSE` file.

Author: RamsetTV · Schematics and boards created with EasyEDA Pro

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Platinen für Home Assistant – Arbeitsstand

**Work in Progress.** Alle Inhalte dieses Repositorys befinden sich noch in der Entwicklung. Die Platinen sind **Prototypen**. Jede Platine durchläuft Entwurf, Hardwaretest und Verbesserung. Nicht jede Fassung hat alle diese Schritte durchlaufen.

## Platinen

| Platine | Zweck | Stand |
|---|---|---|
| [IR-RF-Controller](IR-RF-Controller/README.md#deutsch) | Funk (433 und 868 MHz), Infrarot und DMX512, gesteuert aus Home Assistant. Die Variante Pro V3.0 hat zusätzlich LAN und PoE. Firmware: ESPHome | V1.1 ist teilweise in Hardware geprüft und hat bekannte Fehler. Neuere Fassungen enthalten die Korrekturen und haben den Status Entwurf. Die neuesten Fassungen sind die V2.6 und die Variante Pro V3.0. |
| [LED-Controller](LED-Controller/README.md#deutsch) | Controller für adressierbare LED-Streifen. Weiterentwickelt werden Nano, Mini, Lite und Max mit aufgelötetem ESP-Modul. Lite Dev und Max Dev mit gestecktem ESP32 DevKit sind abgelöst (Nachfolger: Lite und Max), Max Eco Dev wird eingestellt. Firmware: WLED | [Nano](LED-Controller/Nano/README.md#deutsch), [Mini](LED-Controller/Mini/README.md#deutsch), [Lite Dev](LED-Controller/Lite-Dev/README.md#deutsch) und [Lite](LED-Controller/Lite/README.md#deutsch) sind veröffentlicht, jeweils mit fertigen Firmware-Images. Die Lite Dev V2.0 ist teilweise in Hardware geprüft und hat bekannte Fehler. Alle anderen Fassungen haben den Status Entwurf. Max: (folgt) |

Weitere Platinen sind in Vorbereitung.

## Was „Prototyp“ hier bedeutet

- Jede Fassung hat einen **Status**. „In Hardware geprüfte Fassung“ bedeutet: Die Fassung ist in Hardware getestet, und auf der Seite der Platine steht, was getestet ist. Der Zusatz „(teilweise)“ bedeutet: Nur ein Teil der Funktionen ist getestet. „Entwurf“ bedeutet: Die Fassung hat die automatischen Prüfungen des Entwurfs bestanden und ist nicht in Hardware getestet.
- **„In Hardware geprüft“ bedeutet nicht „fehlerfrei“.** Eine solche Fassung funktioniert, sie hat aber bekannte Fehler und Schwächen, so wie eine frühe Version einer Software. Diese Fehler stehen auf der Seite der jeweiligen Platine und sind in den neueren Fassungen korrigiert.
- **„Neuer“ bedeutet nicht „getestet“.** Die neueren Fassungen enthalten diese Korrekturen, sie haben aber den Status Entwurf. Ihre Änderungen sind berechnet und geprüft. Sie sind nicht in Hardware getestet und können Fehler enthalten, die noch nicht bekannt sind.
- Wer eine Platine nachbaut, wählt deshalb zwischen einer getesteten Fassung mit bekannten Fehlern und einer korrigierten Fassung ohne praktischen Test.
- Der Nachbau erfolgt auf eigene Verantwortung. Vor einer Bestellung ist die Tabelle der Fassungen zu lesen.

## Unterstützen

Dieses Projekt wird privat finanziert. Die aktuellen Fassungen haben den Status Entwurf (oben erklärt). Spenden werden für die Fertigung und den Test der Prototypen und für die Weiterentwicklung verwendet. Jede Unterstützung ist freiwillig und sehr willkommen.

- Ko-fi: <https://ko-fi.com/ramset>
- PayPal: <https://www.paypal.com/paypalme/Ramset2020>

Rückmeldungen, Fehlerberichte und Erfahrungen aus dem Nachbau sind ebenso wertvoll.

## Lizenz

Alle Inhalte stehen unter der Lizenz [CC BY-NC-SA 4.0](LICENSE). Die Inhalte dürfen nachgebaut, geändert und weitergegeben werden, wenn der Verfasser genannt und dieselbe Lizenz verwendet wird. **Eine kommerzielle Nutzung ist nicht erlaubt.**

Ausnahmen: Die Ordner `firmware` des LED-Controllers enthalten Dateien, die von WLED abgeleitet sind. Für diese Dateien gilt die Lizenz von WLED, die EUPL 1.2. Die Ordner `firmware` des IR-RF-Controllers enthalten ESPHome-Konfigurationen und Firmware-Images, die die ESPHome-Laufzeit enthalten. Für diese Dateien gilt die GNU General Public License Version 3 (GPLv3). Jeder dieser Ordner enthält eine eigene Datei `LICENSE`.

Verfasser: RamsetTV · Schaltpläne und Platinen erstellt mit EasyEDA Pro

</details>
