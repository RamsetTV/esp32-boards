# DMX Mini USB-C

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

The DMX Mini USB-C connects one DMX512 line to a Wi-Fi network. The DMX port is galvanically isolated and either receives or sends, as selected by the firmware. The board has an XLR3 socket and an XLR5 socket, connected in parallel. It is supplied through USB-C; the same port carries the USB data of the ESP32-S3. The ESP32-S3 module is soldered onto the board. The firmware is ESPHome. The board is the [DMX Mini PoE](../Mini-PoE/README.md) without LAN and without Power over Ethernet. It belongs to the [DMX family](../README.md).

## Features

| Feature | | Note |
|---|:---:|---|
| DMX512, galvanically isolated | ✅ | ISO3088, isolated DC/DC converter B0505S-1WR3, linear regulator TLV76750 |
| DMX: send or receive | ✅ | selected by the firmware; after every start the port receives |
| XLR sockets | ✅ | XLR3 (NC3FAH1) and XLR5 (NC5FAH), both female, connected in parallel |
| Termination 120 ohm | ✅ | jumper, not changed by the firmware |
| Wi-Fi | ✅ | through the ESP32-S3 module |
| Power supply through USB-C (5 V) | ✅ | electronic fuse TPS259470A |
| USB data to the ESP32-S3 | ✅ | native USB of the ESP32-S3 through the USB-C port |
| Firmware updates through the USB-C port | ✅ | |
| Status LED and LED for the DMX channel | ✅ | dimmable by the firmware |
| BOOT button | ✅ | |
| Test points | ✅ | 10 |
| LAN, Power over Ethernet | ❌ | see the [DMX Mini PoE](../Mini-PoE/README.md) |
| Second DMX channel | ❌ | |
| Relay, infrared, radio | ❌ | |
| Bluetooth | ❌ | the module has it, the firmware does not use it |

## Revisions

| Revision | Date | Status | Content |
|---|---|---|---|
| [V1.0](V1.0/README.md) | 2026-12-16 | design | manufacturing data for JLCPCB and for other manufacturers, firmware configuration and firmware images, schematic; assembly drawing (coming soon); enclosure not yet available |

## Licence

The files of this board are licensed under CC BY-NC-SA 4.0. The licence text is in the file `LICENSE` in the root folder of the repository. The `firmware` folder of each revision is licensed under the GPLv3, see the `LICENSE` file in that folder. The library esp_dmx, which is contained in the ready-made firmware images, is licensed under the MIT licence; its licence text is in the file `LICENSE-esp_dmx` in the same folder.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# DMX Mini USB-C

**Status: Entwurf.** Die Angaben auf dieser Seite beschreiben den Entwurf. Die automatischen Prüfungen beweisen nicht, dass die Platine funktioniert.

Der DMX Mini USB-C verbindet eine DMX512-Leitung mit einem WLAN. Der DMX-Anschluss ist galvanisch getrennt und empfängt oder sendet, je nach Einstellung der Firmware. Die Platine hat eine XLR3-Buchse und eine XLR5-Buchse, die parallel geschaltet sind. Sie wird über USB-C versorgt; derselbe Anschluss führt die USB-Daten des ESP32-S3. Das Modul ESP32-S3 ist auf die Platine gelötet. Die Firmware ist ESPHome. Die Platine ist der [DMX Mini PoE](../Mini-PoE/README.md#deutsch) ohne LAN und ohne Power over Ethernet. Sie gehört zur [DMX-Familie](../README.md#deutsch).

## Funktionen

| Funktion | | Hinweis |
|---|:---:|---|
| DMX512, galvanisch getrennt | ✅ | ISO3088, getrennter DC/DC-Wandler B0505S-1WR3, Linearregler TLV76750 |
| DMX: Senden oder Empfangen | ✅ | von der Firmware gewählt; nach jedem Start empfängt der Anschluss |
| XLR-Buchsen | ✅ | XLR3 (NC3FAH1) und XLR5 (NC5FAH), beide weiblich, parallel geschaltet |
| Abschluss 120 Ohm | ✅ | Steckbrücke, von der Firmware nicht verändert |
| WLAN | ✅ | über das Modul ESP32-S3 |
| Stromversorgung über USB-C (5 V) | ✅ | elektronische Sicherung TPS259470A |
| USB-Daten zum ESP32-S3 | ✅ | natives USB des ESP32-S3 über den USB-C-Anschluss |
| Firmware-Updates über den USB-C-Anschluss | ✅ | |
| Status-LED und LED für den DMX-Kanal | ✅ | von der Firmware dimmbar |
| Taster BOOT | ✅ | |
| Testpunkte | ✅ | 10 |
| LAN, Power over Ethernet | ❌ | siehe den [DMX Mini PoE](../Mini-PoE/README.md#deutsch) |
| Zweiter DMX-Kanal | ❌ | |
| Relais, Infrarot, Funk | ❌ | |
| Bluetooth | ❌ | das Modul hat es, die Firmware nutzt es nicht |

## Fassungen

| Fassung | Datum | Status | Inhalt |
|---|---|---|---|
| [V1.0](V1.0/README.md#deutsch) | 16.12.2026 | Entwurf | Fertigungsdaten für JLCPCB und für andere Hersteller, Firmware-Konfiguration und Firmware-Abbilder, Schaltplan; Bestückungsplan (folgt); Gehäuse noch nicht verfügbar |

## Lizenz

Die Dateien dieser Platine stehen unter CC BY-NC-SA 4.0. Der Lizenztext steht in der Datei `LICENSE` im Hauptordner des Repositorys. Der Ordner `firmware` jeder Fassung steht unter der GPLv3, siehe die Datei `LICENSE` in diesem Ordner. Die Bibliothek esp_dmx, die in den fertigen Firmware-Abbildern enthalten ist, steht unter der MIT-Lizenz; ihr Lizenztext steht in der Datei `LICENSE-esp_dmx` im selben Ordner.

</details>
