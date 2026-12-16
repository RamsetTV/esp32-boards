# DMX Pico

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The DMX Pico is the smallest board of the [DMX family](../README.md). It connects one DMX512 line to the network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has one XLR3 socket (female, upright). It is supplied through USB-C. The network connection is Wi-Fi. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome.

## Features

| Feature | |
|---|:---:|
| DMX512, galvanically isolated *1 | ✅ |
| DMX: sending or receiving *2 | ✅ |
| XLR socket *3 | ✅ |
| Termination 120 ohm *4 | ✅ |
| Power supply through USB-C (5 V) *5 | ✅ |
| Electronic fuse at the power input *6 | ✅ |
| Surge protection at the power input *7 | ✅ |
| ESD protection at the USB-C data lines | ✅ |
| Wi-Fi *8 | ✅ |
| Firmware updates through the USB-C port | ✅ |
| Dimmable status LED | ✅ |
| BOOT button | ✅ |
| LAN | ❌ |
| Power over Ethernet | ❌ |
| LED for the DMX channel *9 | ❌ |
| Test points | ❌ |
| Second DMX channel | ❌ |
| Relay, infrared, radio | ❌ |
| Bluetooth *10 | ❌ |

<sub>*1 The DMX port has its own isolated 5 V supply and is galvanically separated from the rest of the board; the bus lines A and B have series resistors and a protection diode against overvoltage at each socket.</sub><br>
<sub>*2 The firmware selects the direction; after every start the port receives.</sub><br>
<sub>*3 One XLR3 socket (female).</sub><br>
<sub>*4 Set with a jumper; the firmware can neither read nor change it.</sub><br>
<sub>*5 5 V without negotiation (5.1 kohm at the CC lines); USB Power Delivery is not supported.</sub><br>
<sub>*6 Limits the current to about 1 A (design value, not measured), switches off at overvoltage and blocks reverse current into the source.</sub><br>
<sub>*7 Protection diode against voltage spikes at the USB-C input, designed for operation at 5 V.</sub><br>
<sub>*8 2.4 GHz Wi-Fi of the ESP32-C3 module.</sub><br>
<sub>*9 The status LED also shows DMX activity.</sub><br>
<sub>*10 The ESP32-C3 module has Bluetooth; the firmware does not use it.</sub>

## Revisions

| Revision | Date | Status | Content |
|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026-12-15 | design | manufacturing data for JLCPCB and for other manufacturers, firmware configuration and firmware images, schematic; assembly drawing (coming soon); enclosure not yet available |

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder of each revision is licensed under the GPLv3, see the `LICENSE` file in that folder. The library esp_dmx, which is contained in the ready-made firmware images, is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` in the same folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX Pico

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der DMX Pico ist die kleinste Platine der [DMX-Familie](../README.md#deutsch). Er verbindet eine DMX512-Leitung mit dem Netzwerk. Der DMX-Anschluss ist galvanisch getrennt und empfängt oder sendet, je nach Einstellung der Firmware. Die Platine hat eine XLR3-Buchse (weiblich, stehend). Sie wird über USB-C versorgt. Die Netzwerkverbindung ist WLAN. Das Modul ESP32-C3 ist auf die Platine gelötet. Die Firmware ist ESPHome.

## Funktionen

| Funktion | |
|---|:---:|
| DMX512, galvanisch getrennt *1 | ✅ |
| DMX: Senden oder Empfangen *2 | ✅ |
| XLR-Buchse *3 | ✅ |
| Abschluss 120 Ohm *4 | ✅ |
| Stromversorgung über USB-C (5 V) *5 | ✅ |
| Elektronische Sicherung am Versorgungseingang *6 | ✅ |
| Überspannungsschutz am Versorgungseingang *7 | ✅ |
| ESD-Schutz an den USB-C-Datenleitungen | ✅ |
| WLAN *8 | ✅ |
| Firmware-Updates über den USB-C-Anschluss | ✅ |
| Dimmbare Status-LED | ✅ |
| Taster BOOT | ✅ |
| LAN | ❌ |
| Power over Ethernet | ❌ |
| LED für den DMX-Kanal *9 | ❌ |
| Testpunkte | ❌ |
| Zweiter DMX-Kanal | ❌ |
| Relais, Infrarot, Funk | ❌ |
| Bluetooth *10 | ❌ |

<sub>*1 Der DMX-Anschluss hat eine eigene, galvanisch getrennte 5-V-Versorgung und ist galvanisch vom Rest der Platine getrennt; die Busleitungen A und B haben Vorwiderstände und an jeder Buchse eine Schutzdiode gegen Überspannung.</sub><br>
<sub>*2 Die Firmware wählt die Richtung; nach jedem Start empfängt der Anschluss.</sub><br>
<sub>*3 Eine XLR3-Buchse (weiblich).</sub><br>
<sub>*4 Mit einer Steckbrücke gesetzt; die Firmware kann ihn weder lesen noch ändern.</sub><br>
<sub>*5 5 V ohne Aushandlung (5,1 kOhm an den CC-Leitungen); USB Power Delivery wird nicht unterstützt.</sub><br>
<sub>*6 Begrenzt den Strom auf etwa 1 A (Auslegungswert, nicht gemessen), schaltet bei Überspannung ab und sperrt Rückstrom in die Quelle.</sub><br>
<sub>*7 Schutzdiode gegen Spannungsspitzen am USB-C-Eingang, ausgelegt für den Betrieb mit 5 V.</sub><br>
<sub>*8 WLAN mit 2,4 GHz über das ESP32-C3-Modul.</sub><br>
<sub>*9 Die Status-LED zeigt auch DMX-Aktivität.</sub><br>
<sub>*10 Das ESP32-C3-Modul hat Bluetooth; die Firmware nutzt es nicht.</sub>

## Fassungen

| Fassung | Datum | Status | Inhalt |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 15.12.2026 | Entwurf | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Bestückungsplan (folgt); Gehäuse noch nicht verfügbar |

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` jeder Fassung steht unter der GPLv3, siehe die Datei `LICENSE` in diesem Ordner. Die Bibliothek esp_dmx, die in den fertigen Firmware-Abbildern enthalten ist, steht unter der MIT-Lizenz; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` im selben Ordner.

</details>
