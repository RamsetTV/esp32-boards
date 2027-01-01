# Firmware for the PC-Switch V1.0.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for the [PC-Switch V1.0.0](../README.md). The firmware presses the power and reset buttons of a computer from Home Assistant and shows whether the computer is running.

**Status:** this revision has the status design. The configuration and the ready-made image were compiled with ESPHome 2026.12.2. **The firmware has not been tested on real hardware.**

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the board (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `pc-switch_common.yaml` | Common part: pins, inputs, outputs and operation |
| `pc-switch.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `pc-switch_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB-C |
| `PC-Switch_V1.0.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `THIRD_PARTY_NOTICES.md`, `licenses/`, `LICENSE-esp-idf` | Third-party components in the images and their licence texts |

## Operation

| Entity | Function |
|---|---|
| Computer running | on while the power LED output of the mainboard is active. A change counts after 3 s. |
| Power on | short press of the power button; only while the computer is off |
| Shut down | short press of the power button; only while the computer is running. What the computer does is set in its operating system. |
| Press time | length of the short press, 100 to 2000 ms, default 500 ms |
| Enable force off and reset | release for the next two buttons; expires after 15 s or after one use |
| Force off | presses the power button for 8 s |
| Reset | presses the reset button for 300 ms |
| Power button | Pulse: one short press. Hold: pressed until the switch is turned off, at most 15 s |
| Power button mode | selects Pulse or Hold for "Power button" |
| Status LED | brightness of the LED on the board, can be switched off |

- **After a press**, "Power on" and "Shut down" are ignored for 5 s. A double click therefore does not switch the computer off again.
- **Sleep mode:** many mainboards let the power LED flash in sleep mode. As long as it flashes faster than every 3 s, the last state stays. How a mainboard drives the LED in sleep mode differs.
- **The power LED connection is required** for "Power on" and "Shut down". Without it the computer always counts as off; the switch "Power button" works in both cases.

## Behaviour in case of a fault

- Both outputs are off after every start. Resistors on the board keep the relays open during a reset and without a firmware.
- Every press ends by itself, after 15 s at the latest. The start of an update ends a press immediately.
- If the program stands still, a watchdog restarts it after about 5 s. The outputs are then off.
- Without Home Assistant the board keeps running and does not restart.
- After ten failed starts in a row only Wi-Fi and updates run. If an update does not start properly, the previous firmware is used again.
- The buttons of the computer case are wired directly and work independently of the firmware.

## First installation

The first installation is done outside the computer. The board is supplied through USB-C.

1. The USB-C connector of the board is connected to a computer.
2. `PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin` is written to address 0x0, for example on the page [web.esphome.io](https://web.esphome.io) or with `esptool --chip esp32c3 write-flash 0x0 PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin`.
3. If the board is not found, BOOT is held, RESET is pressed briefly, and BOOT is released. After the installation RESET is pressed once.
4. The Wi-Fi network is set through USB-C on the same page or through the access point "PC-Switch Setup", which has no password and opens its setup page after connecting.
5. Home Assistant finds the board through the ESPHome integration and sets the encryption key of the API.

The ready-made image contains no network data and no key. As long as it is installed, every device in the local network can install a different firmware. It is intended only for the first setup and should be replaced soon with an own configuration.

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder, and every value in it is replaced.
2. `pc-switch.yaml` is compiled with ESPHome 2026.12.2 or newer.
3. The firmware is installed through USB-C or as an OTA update.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den PC-Switch V1.0.0

Dieser Ordner enthält die ESPHome-Konfiguration für den [PC-Switch V1.0.0](../README.md#deutsch). Die Firmware drückt aus Home Assistant den Ein- und den Reset-Taster eines Computers und zeigt an, ob der Computer läuft.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration und das fertige Abbild wurden mit ESPHome 2026.12.2 gebaut. **Die Firmware wurde nicht auf echter Hardware getestet.**

**Lizenz:** Eine aus diesen Dateien gebaute Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platine (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Zweck |
|---|---|
| `pc-switch_common.yaml` | Gemeinsamer Teil: Pins, Eingänge, Ausgänge und Bedienung |
| `pc-switch.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und Schlüssel aus `secrets.yaml` |
| `pc-switch_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml` mit Platzhaltern |
| `PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für das erste Aufspielen über USB-C |
| `PC-Switch_V1.0.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbilder |
| `THIRD_PARTY_NOTICES.md`, `licenses/`, `LICENSE-esp-idf` | Fremdkomponenten in den Abbildern und ihre Lizenztexte |

## Bedienung

Die Namen in Home Assistant sind englisch.

| Name | Funktion |
|---|---|
| Computer running | ein, solange der Power-LED-Ausgang des Mainboards aktiv ist. Eine Änderung zählt nach 3 s. |
| Power on | kurzer Druck auf den Ein-Taster; nur bei ausgeschaltetem Computer |
| Shut down | kurzer Druck auf den Ein-Taster; nur bei laufendem Computer. Was der Computer dabei tut, legt sein Betriebssystem fest. |
| Press time | Länge des kurzen Drucks, 100 bis 2000 ms, Vorgabe 500 ms |
| Enable force off and reset | Freigabe für die beiden nächsten Tasten; verfällt nach 15 s oder nach einmaliger Benutzung |
| Force off | drückt den Ein-Taster 8 s lang |
| Reset | drückt den Reset-Taster 300 ms lang |
| Power button | Pulse: ein kurzer Druck. Hold: gedrückt, bis der Schalter ausgeschaltet wird, höchstens 15 s |
| Power button mode | wählt Pulse oder Hold für „Power button“ |
| Status LED | Helligkeit der LED auf der Platine, abschaltbar |

- **Nach einem Druck** werden „Power on“ und „Shut down“ 5 s lang nicht angenommen. Ein Doppelklick schaltet den Computer deshalb nicht wieder aus.
- **Energiesparmodus:** Viele Mainboards lassen die Power-LED im Energiesparmodus blinken. Solange sie schneller als alle 3 s blinkt, bleibt der letzte Zustand stehen. Wie ein Mainboard die LED im Energiesparmodus ansteuert, ist verschieden.
- **Der Anschluss der Power-LED ist nötig** für „Power on“ und „Shut down“. Ohne ihn gilt der Computer immer als ausgeschaltet; der Schalter „Power button“ arbeitet in beiden Fällen.

## Verhalten im Fehlerfall

- Nach jedem Start sind beide Ausgänge aus. Widerstände auf der Platine halten die Relais während eines Neustarts und ohne Firmware offen.
- Jeder Druck endet von selbst, spätestens nach 15 s. Der Beginn eines Updates beendet einen Druck sofort.
- Steht das Programm still, startet ein Watchdog es nach etwa 5 s neu. Die Ausgänge sind dann aus.
- Ohne Home Assistant läuft die Platine weiter und startet nicht neu.
- Nach zehn fehlgeschlagenen Starts in Folge laufen nur WLAN und Updates. Startet ein Update nicht richtig, wird wieder die vorige Firmware verwendet.
- Die Taster des Computergehäuses sind direkt verdrahtet und arbeiten unabhängig von der Firmware.

## Erstes Aufspielen

Das erste Aufspielen erfolgt außerhalb des Computers. Die Platine wird dabei über USB-C versorgt.

1. Die USB-C-Buchse der Platine wird mit einem Computer verbunden.
2. `PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin` wird an die Adresse 0x0 geschrieben, zum Beispiel auf der Seite [web.esphome.io](https://web.esphome.io) oder mit `esptool --chip esp32c3 write-flash 0x0 PC-Switch_V1.0.0_ESPHome-2026.12.2_factory.bin`.
3. Wird die Platine nicht gefunden, wird BOOT gehalten, RESET kurz gedrückt und BOOT losgelassen. Nach dem Aufspielen wird RESET einmal gedrückt.
4. Das WLAN wird auf derselben Seite über USB-C eingerichtet oder über den Zugangspunkt „PC-Switch Setup“, der kein Passwort hat und nach dem Verbinden seine Einrichtungsseite öffnet.
5. Home Assistant findet die Platine über die ESPHome-Integration und setzt den Schlüssel der API.

Das fertige Abbild enthält keine Netzwerkdaten und keinen Schlüssel. Solange es installiert ist, kann jedes Gerät im lokalen Netz eine andere Firmware aufspielen. Es ist nur für die erste Einrichtung gedacht und sollte bald durch eine eigene Konfiguration ersetzt werden.

## Firmware bauen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert, und jeder Wert darin wird ersetzt.
2. `pc-switch.yaml` wird mit ESPHome 2026.12.2 oder neuer gebaut.
3. Die Firmware wird über USB-C oder als OTA-Update aufgespielt.

</details>
