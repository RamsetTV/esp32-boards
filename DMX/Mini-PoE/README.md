# DMX Mini PoE

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The DMX Mini PoE connects one DMX512 line to the network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has an XLR3 socket and an XLR5 socket, connected in parallel. It is supplied through Power over Ethernet or through USB-C. The network connection is LAN (W5500) with Wi-Fi as second connection. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The board belongs to the [DMX family](../README.md).

## Features

| Feature | | Note |
|---|:---:|---|
| DMX512, galvanically isolated | ✅ | ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 |
| DMX: send or receive | ✅ | selected by the firmware; after every start the port receives |
| XLR sockets | ✅ | XLR3 (NC3FAH1) and XLR5 (NC5FAH), both female, connected in parallel |
| Termination 120 ohm | ✅ | jumper, not changed by the firmware |
| LAN 10/100 Mbit/s | ✅ | W5500, RJ45 socket HY931147C |
| Power over Ethernet | ✅ | IEEE 802.3af, module DP9900MTB-5V1.8A (SDAPO, output 5 V) |
| Power supply through USB-C (5 V) | ✅ | electronic fuse TPS259470A; PoE has priority over USB-C |
| Wi-Fi | ✅ | second connection through the ESP32-S3 module |
| Firmware updates through the USB-C port | ✅ | |
| Status LED and LED for the DMX channel | ✅ | dimmable by the firmware |
| LEDs of the RJ45 socket | ✅ | dimmable as a pair |
| BOOT button | ✅ | |
| Test points | ✅ | 12 |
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

# DMX Mini PoE

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der DMX Mini PoE verbindet eine DMX512-Leitung mit dem Netzwerk. Der DMX-Anschluss ist galvanisch getrennt und empfängt oder sendet, je nach Einstellung der Firmware. Die Platine hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Sie wird über Power over Ethernet oder über USB-C versorgt. Die Netzwerkverbindung ist LAN (W5500) mit WLAN als zweiter Verbindung. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine gehört zur [DMX-Familie](../README.md#deutsch).

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| DMX512, galvanisch getrennt | ✅ | ISO3088, getrennter DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 |
| DMX: Senden oder Empfangen | ✅ | von der Firmware gewählt; nach jedem Start empfängt der Anschluss |
| XLR-Buchsen | ✅ | XLR3 (NC3FAH1) und XLR5 (NC5FAH), beide weiblich, parallel geschaltet |
| Abschluss 120 Ohm | ✅ | Steckbrücke, von der Firmware nicht verändert |
| LAN 10/100 Mbit/s | ✅ | W5500, RJ45-Buchse HY931147C |
| Power over Ethernet | ✅ | IEEE 802.3af, Modul DP9900MTB-5V1.8A (SDAPO, Ausgang 5 V) |
| Stromversorgung über USB-C (5 V) | ✅ | elektronische Sicherung TPS259470A; PoE hat Vorrang vor USB-C |
| WLAN | ✅ | zweite Verbindung über das Modul ESP32-S3 |
| Firmware-Updates über den USB-C-Anschluss | ✅ | |
| Status-LED und LED für den DMX-Kanal | ✅ | von der Firmware dimmbar |
| LEDs der RJ45-Buchse | ✅ | als Paar dimmbar |
| Taster BOOT | ✅ | |
| Testpunkte | ✅ | 12 |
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
