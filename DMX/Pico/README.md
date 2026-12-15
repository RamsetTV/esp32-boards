# DMX Pico

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The DMX Pico is the smallest board of the [DMX family](../README.md). It connects one DMX512 line to the network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has one XLR3 socket (female, upright). It is supplied through USB-C. The network connection is Wi-Fi. The ESP32-C3 module is soldered onto the board. The firmware is ESPHome.

## Features

| Feature | | Note |
|---|:---:|---|
| DMX512, galvanically isolated | ✅ | ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 |
| DMX: send or receive | ✅ | selected by the firmware; after every start the port receives |
| XLR socket | ✅ | XLR3 (NC3FAH1), female |
| Termination 120 ohm | ✅ | jumper, not changed by the firmware |
| Power supply through USB-C (5 V) | ✅ | electronic fuse TPS259470A, protection diode and ESD protection |
| Wi-Fi | ✅ | through the ESP32-C3 module |
| Firmware updates through the USB-C port | ✅ | |
| Status LED | ✅ | dimmable by the firmware |
| BOOT button | ✅ | |
| LAN | ❌ | |
| Power over Ethernet | ❌ | |
| LED for the DMX channel | ❌ | the status LED also shows DMX activity |
| Test points | ❌ | |
| Second DMX channel | ❌ | |
| Relay, infrared, radio | ❌ | |
| Bluetooth | ❌ | the module has it, the firmware does not use it |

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

| Funktion | | Hinweis |
|---|:---:|---|
| DMX512, galvanisch getrennt | ✅ | ISO3088, getrennter DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 |
| DMX: Senden oder Empfangen | ✅ | von der Firmware gewählt; nach jedem Start empfängt der Anschluss |
| XLR-Buchse | ✅ | XLR3 (NC3FAH1), weiblich |
| Abschluss 120 Ohm | ✅ | Steckbrücke, von der Firmware nicht verändert |
| Stromversorgung über USB-C (5 V) | ✅ | elektronische Sicherung TPS259470A, Schutzdiode und ESD-Schutz |
| WLAN | ✅ | über das Modul ESP32-C3 |
| Firmware-Updates über den USB-C-Anschluss | ✅ | |
| Status-LED | ✅ | von der Firmware dimmbar |
| Taster BOOT | ✅ | |
| LAN | ❌ | |
| Power over Ethernet | ❌ | |
| LED für den DMX-Kanal | ❌ | die Status-LED zeigt auch DMX-Aktivität |
| Testpunkte | ❌ | |
| Zweiter DMX-Kanal | ❌ | |
| Relais, Infrarot, Funk | ❌ | |
| Bluetooth | ❌ | das Modul hat es, die Firmware nutzt es nicht |

## Fassungen

| Fassung | Datum | Status | Inhalt |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 15.12.2026 | Entwurf | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Bestückungsplan (folgt); Gehäuse noch nicht verfügbar |

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` jeder Fassung steht unter der GPLv3, siehe die Datei `LICENSE` in diesem Ordner. Die Bibliothek esp_dmx, die in den fertigen Firmware-Abbildern enthalten ist, steht unter der MIT-Lizenz; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` im selben Ordner.

</details>
