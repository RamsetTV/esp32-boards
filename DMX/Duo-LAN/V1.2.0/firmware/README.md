<a name="firmware-for-dmx-duo-lan-v12" id="firmware-for-dmx-duo-lan-v12"></a>

# Firmware for DMX Duo LAN V1.2.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision V1.2.0. It is the configuration of [V1.1.0](../../V1.1.0/firmware/README.md); only the file names, the comments with the revision and the revision number that the firmware reports to Home Assistant are changed. The two image files were compiled again for this reason.

**Status:** this revision has the status design. The firmware compiles with ESPHome 2026.12.2. It has not been tested on real hardware.

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `dmx-duo-lan_v1.2.0_board.yaml` | All functions of the board. The file contains no network data and no key. |
| `dmx-duo-lan_v1.2.0.yaml` | Own configuration: includes the board file and adds the network data and the key |
| `dmx-duo-lan_v1.2.0_neutral.yaml` | Configuration of the ready-made firmware image. It includes the board file and contains no network data and no key. |
| `dmx_stromwaechter.yaml` | Package: current guard of the DMX driver (included by the board file) |
| `dmx_haltezeit.yaml` | Package: behaviour of DMX OUT without Home Assistant, hold time (included by the board file) |
| `dmx_startnull.yaml` | Package: value 0 before the transmitter goes off and after a restart (included by the board file, setting `dmx_zero_before_stop`) |
| `wlan_sicherheitsnetz.yaml` | Package: thermal safety net for the Wi-Fi transmit power (included by the board file) |
| `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB (compiled from `dmx-duo-lan_v1.2.0_neutral.yaml`) |
| `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_ota.bin` | The same firmware as OTA update file |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| [`LICENSE`](LICENSE) | Licence of the files in this folder (GPLv3) |
| [`LICENSE-esp_dmx`](LICENSE-esp_dmx) | Licence text of the library esp_dmx (MIT licence), which is contained in the firmware images |
| [`LICENSE-esp-idf`](LICENSE-esp-idf) | Licence text of ESP-IDF 6.1.1 (Apache License 2.0), which is contained in the firmware images |

<a name="dmx-component-open-pull-request" id="dmx-component-open-pull-request"></a>

<details>
<summary><b>DMX component (open pull request)</b></summary>

The DMX port uses the component `dmx` from the ESPHome pull request [#23521](https://github.com/esphome/esphome/pull/23521) ("[dmx] DMX Core functionality", author KoenBreeman). The pull request is not merged yet. ESPHome downloads the component during the compilation, fixed to commit `c3f867583da1f37d1c1bf1ecd1fdf863885e7350` of the branch `dmx-core` in [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork) (entry `external_components` in the YAML file). The pull request also changes the component `uart`; this changed version is loaded as well. The component uses the library [esp_dmx](https://github.com/KoenBreeman/esp_dmx), version v4.2.0 (commit `bec2584e4b17770d48a11e7fca9d17d3baa90424`), a fork of [someweisguy/esp_dmx](https://github.com/someweisguy/esp_dmx).

The component needs ESPHome 2026.12 or newer. When the pull request is merged into ESPHome, the entry `external_components` is removed, and the configuration may have to be adapted to the merged version.

</details>

## Functions

- Network connection through LAN (W5500), address by DHCP. Supply through PoE or USB-C.
- Wi-Fi is switched off while the LAN is connected and switched on again when the LAN connection is lost; it then carries the traffic, for example when the board is supplied through USB-C only. The Wi-Fi network is set in `secrets.yaml` or through the USB-C port (Improv).
- Two isolated DMX ports, DMX 1 (XLR3 J2 and XLR5 J3 in parallel) and DMX 2 (XLR3 J4 and XLR5 J5 in parallel). The ports work independently of each other (two universes). Each port either receives or transmits (x = 1 or 2):
  - **Receive (after every start):** the value of one channel (number "DMX x IN channel", 1 to 512) is reported as "DMX x IN value", the binary sensor "DMX x IN signal" shows whether DMX frames arrive.
  - **Transmit:** the switch "DMX x transmitter" changes the port to transmit. The board then sends a complete DMX frame (512 channels) every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). Example: four dimmable channels per port as lights ("DMX x OUT channel 1" to "4"). The channels are set in the section `substitutions` at the top of the YAML file and have to be adapted to the connected devices.
- Status LED STAT, DMX LEDs CH1 and CH2 and the two LEDs of the RJ45 socket. All of them can be dimmed (numbers "Status LED brightness", "DMX LED brightness", "LAN LED brightness").
- The termination (120 ohm) is set with jumper JP1 for DMX 1 and with jumper JP2 for DMX 2. The firmware cannot read or change it.
- **Current guard of the DMX drivers:** the current of each driver is measured at a shunt (0.5 Ω), DMX 1 on GPIO4 and DMX 2 on GPIO8. Above 130 mA of extra current (calculated value `limit_ma`, to be checked on the first build) the firmware switches the driver of this port off, reports "DMX 1 bus fault" or "DMX 2 bus fault" and tries again every 30 seconds. After the first switch-on, and again every 10 minutes of continuous transmitting, the firmware pauses the transmitter for about 100 to 120 ms and measures the idle value.
- **Thermal safety net:** from a chip temperature of 84 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.
- **PoE base load:** the load resistors R10 and R11 are switched on by the hardware while the firmware is not running (switching on, reset). The firmware switches them off after the start and on again before a restart.

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

ESP32-S3-WROOM-1-N8 (module U9), net names as in the schematic of the board.

| GPIO | Net | Function |
|---|---|---|
| 0 | BOOT | BOOT button SW1, pull-up R22. Strapping pin. Not used by the firmware. |
| 1 | DMX1_RX | DMX 1 receive data (ISO1410B U11 pin R), pull-up R46 10 k |
| 2 | DMX1_TX | DMX 1 transmit data (U11 pin D) |
| 4 | DMX1_I | DMX 1 driver current: shunt 0.5 Ω, filter 100 kΩ / 100 nF, ADC input |
| 5 | DMX2_TX | DMX 2 transmit data (U21 pin D) |
| 6 | DMX2_RX | DMX 2 receive data (ISO1410B U21 pin R), pull-up R66 10 k |
| 7 | DMX2_DE | Driver enable of U21 (DE and /RE), pull-down R65 10 k. Low = receive, high = transmit. |
| 8 | DMX2_I | DMX 2 driver current: shunt 0.5 Ω, filter 100 kΩ / 100 nF, ADC input |
| 9 | ETH_RST | W5500 reset, pull-up R38 |
| 10 | ETH_CS | W5500 chip select, pull-up R39 |
| 11 | ETH_MOSI_M | W5500 MOSI (R24 33 ohm) |
| 12 | ETH_SCK_M | W5500 clock (R23 33 ohm) |
| 13 | ETH_MISO | W5500 MISO (R40 33 ohm) |
| 14 | ETH_INT | W5500 interrupt, pull-up R37 |
| 15 | LOAD_EN | PoE base load R10/R11 (Q3, Q4), pull-down R75 100 k. High = load off, low or no firmware = load on. |
| 16 | LED_STAT | Status LED STAT (LED1) |
| 19 / 20 | USB_DN / USB_DP | USB-C J1 (USB-Serial/JTAG of the ESP32-S3) |
| 21 | DMX1_DE | Driver enable of U11 (DE and /RE), pull-down R45 10 k. Low = receive, high = transmit. |
| 38 | LAN_LED | Anodes of both LEDs of the RJ45 socket J6 |
| 43 / 44 | U0TX / U0RX | UART0, test pads. Not used by the firmware. |
| 47 | LED_CH1 | DMX LED CH1 (LED2) |
| 48 | LED_CH2 | DMX LED CH2 (LED3) |

All other GPIOs are not connected. The board has no GPIO for the detection of the supply (PoE or USB-C).

</details>

## Firmware for the first setup

The ready-made image `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin` was compiled from `dmx-duo-lan_v1.2.0_neutral.yaml`. It contains no Wi-Fi network and no encryption key. It is intended only for the first setup. As long as it is installed, the firmware accepts OTA updates without a key, and every device in the local network can install a different firmware. Right after the board has been added to Home Assistant, this firmware must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB-C port J1 of the board.

1. The board is connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port of the board, "Install" installs the file `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin`.
3. Alternatively a firmware is compiled from `dmx-duo-lan_v1.2.0_neutral.yaml` with ESPHome and installed through USB, for example with `esphome run dmx-duo-lan_v1.2.0_neutral.yaml`.

### Download mode

The download mode is needed only if the computer cannot connect over USB. Normally the ESP32-S3 is switched into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW1 is held while the board is switched on. The ESP32-S3 then starts in download mode.
2. The BOOT button SW1 is released.

## Setup after the first start

1. The board connects to the LAN through the RJ45 socket and gets its address by DHCP.
2. Optional, for operation without LAN: on [web.esphome.io](https://web.esphome.io) the Wi-Fi network is entered through the USB-C port ("Configure Wi-Fi", Improv). The board stores it.
3. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
4. This firmware is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over the network (OTA update).

## Compiling the firmware

The files were compiled with ESPHome 2026.12.2 (framework ESP-IDF).

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. The encryption key of the API and the Wi-Fi network in this file are replaced. If the board shall use the LAN only, the blocks `wifi`, `network` and `improv_serial`, the package `wlan_netz` and the entries `on_connect` and `on_disconnect` of the block `ethernet` are removed from `dmx-duo-lan_v1.2.0_board.yaml`, and the block `wifi` from `dmx-duo-lan_v1.2.0.yaml`. The file `secrets.yaml` is not published.
3. The file `dmx-duo-lan_v1.2.0.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX direction:** after every start (switching on, restart, crash, after an OTA update) both ports receive, and the drivers of U11 and U21 are off. A restart while transmitting is an exception, see below. The resistors R45 and R65 hold the DE lines low until the firmware runs. The switches "DMX 1 transmitter" and "DMX 2 transmitter" change a port to transmit. The setting `dmx_zero_before_stop` in the section `substitutions` selects what happens at the end of the transmission; the default is `"true"`. With `"true"` the firmware sends the value 0 on all channels (five frames) when the switch is turned off, then the driver is switched off and the port receives again. If a port was transmitting when the board restarted (crash, watchdog, supply dip), the firmware first listens on the line. Without another DMX transmitter it sends the value 0 for 10 seconds; then the port receives again. Many devices hold the last values when the signal ends. With `"false"` no value 0 is sent: the frame that is going out is finished, then the driver is switched off; after a restart the transmitter stays off, and connected devices keep their last values or follow their own setting. If the current guard has switched the driver off because of a short circuit, no value 0 is sent when the switch is turned off. I have not tested either on hardware. The firmware cannot stop a device when the board has no supply or the DMX cable is pulled out. This board is not a safety device: for a device that can cause danger, the setting "off" (blackout) for the loss of the DMX signal and an independent way to switch it off are necessary. At the start of an OTA update the firmware switches both transmitters off.
- **One controller per line:** only one DMX controller may transmit on a DMX line. A transmitter may be switched on only when no other controller is connected to the line.
- **DMX OUT values:** the lights "DMX x OUT channel ..." set their DMX channels also while the port receives; the values are sent only while the transmitter of the port is on. The other channels of the frame are 0.
- **Loss of the connection:** when the connection to Home Assistant is lost, a transmitting port continues to send the last values. The firmware does not restart because of a missing connection. After 15 minutes without Home Assistant all DMX OUT channels are set to 0; the port stays switched to transmit and sends the value 0. The time is set with the number "DMX hold time without Home Assistant" (0 to 1440 minutes, stored on the board); with 0 the last values are kept without a time limit. The substitution `dmx_hold_min` sets the value for the first installation. When Home Assistant connects again, the board can be operated at once and without a restart. If the time had expired, the DMX OUT lights are shown as off; the previous values are not restored. Only a connection of Home Assistant counts, a log connection of ESPHome does not. If the connection breaks without being closed (for example power failure of the Home Assistant computer), the board detects this after about 2.5 minutes at most, and the time starts then. The short pauses of the current guard remain. Receiving is not affected. After a start without Home Assistant every port receives, as after every start. This behaviour has not been tested on hardware.
- **DMX IN values:** "DMX x IN value" shows -1 when no DMX frame has arrived for 2 seconds, and "unknown" when the selected channel has not been received yet or while the port transmits. The component reports a value only when it changes.
- **LEDs:** STAT blinks on network problems, on warnings and while Home Assistant is not connected; otherwise it is off and can be switched like a normal light. CH1 (DMX 1) and CH2 (DMX 2) are on while DMX frames are received on the port or while its transmitter is on. The two LEDs of the RJ45 socket are driven by the W5500 (link and activity); the firmware only sets their brightness. The brightness of the LAN LEDs cannot be set below 5 %, because GPIO38 must not stay low (reverse voltage of the LEDs, see the header of the YAML file).
- **Termination:** the jumpers JP1 (DMX 1) and JP2 (DMX 2) switch the 120 ohm termination. It is set only at the last device of a DMX line.
- **Wi-Fi transmit power:** the substitution `wlan_leistung` sets the transmit power (default "20.5dB"). If it is changed, the value `wlan_leistung_qdbm` of the package `wlan_netz` (in 0.25 dBm) must be changed too. The thermal safety net lowers the power only when the chip temperature reaches the threshold.
- **Wi-Fi channel:** channels 1, 6 or 11 are recommended (harmonics of the 25 MHz clock of the LAN fall on channels 3 and 13).
- **Log:** the log is output through the USB-C port and through the network (ESPHome, Home Assistant). At every start the boot ROM writes its messages to the test pad of GPIO43 (TXD0, 115200 baud).
- **Not tested:** the operation of both ports at the same time, the change of the direction at run time (the component sets the direction only once in its configuration; the firmware changes it with the function `set_mode` of the component) and the operation of LAN and Wi-Fi together have not been tested on hardware.

## Sources and licences

| Part | Source | Licence |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), package `esphome` on PyPI | C++ runtime GPLv3, Python code MIT |
| DMX component `dmx` and changed `uart` (pull request #23521) | [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork/tree/c3f867583da1f37d1c1bf1ecd1fdf863885e7350), commit `c3f86758` | as ESPHome (C++ GPLv3, Python MIT) |
| esp_dmx v4.2.0 | [KoenBreeman/esp_dmx](https://github.com/KoenBreeman/esp_dmx/tree/v4.2.0), commit `bec2584e` | MIT, Copyright (c) 2020 Mitch Weisbrod, licence text in [`LICENSE-esp_dmx`](LICENSE-esp_dmx) |
| ESP-IDF 6.1.1 | [espressif/esp-idf](https://github.com/espressif/esp-idf/tree/v6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., licence text in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

The firmware images contain these parts in compiled form. Their source code is available at the addresses above; the configuration files in this folder complete the corresponding source.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-dmx-duo-lan-v12" id="firmware-für-den-dmx-duo-lan-v12"></a>

# Firmware für den DMX Duo LAN V1.2.0

Dieser Ordner enthält die ESPHome-Konfiguration der Fassung V1.2.0. Es ist die Konfiguration der [V1.1.0](../../V1.1.0/firmware/README.md#deutsch); geändert sind nur die Dateinamen, die Kommentare mit der Fassung und die Fassungsnummer, die die Firmware an Home Assistant meldet. Die beiden Abbild-Dateien sind deshalb neu übersetzt.

**Status:** Diese Fassung hat den Status Entwurf. Die Firmware lässt sich mit ESPHome 2026.12.2 übersetzen. Sie ist nicht auf echter Hardware getestet.

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `dmx-duo-lan_v1.2.0_board.yaml` | Alle Funktionen der Platine. Die Datei enthält keine Netzdaten und keinen Schlüssel. |
| `dmx-duo-lan_v1.2.0.yaml` | Eigene Konfiguration: bindet die Platinen-Datei ein und ergänzt die Netzdaten und den Schlüssel |
| `dmx-duo-lan_v1.2.0_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds. Sie bindet die Platinen-Datei ein und enthält keine Netzdaten und keinen Schlüssel. |
| `dmx_stromwaechter.yaml` | Paket: Stromwächter des DMX-Treibers (wird von der Platinen-Datei eingebunden) |
| `dmx_haltezeit.yaml` | Paket: Verhalten von DMX OUT ohne Home Assistant, Haltezeit (wird von der Platinen-Datei eingebunden) |
| `dmx_startnull.yaml` | Paket: Wert 0, bevor der Sender ausgeht, und nach einem Neustart (von der Platinendatei eingebunden, Einstellung `dmx_zero_before_stop`) |
| `wlan_sicherheitsnetz.yaml` | Paket: thermisches Sicherheitsnetz für die WLAN-Sendeleistung (wird von der Platinen-Datei eingebunden) |
| `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB (übersetzt aus `dmx-duo-lan_v1.2.0_neutral.yaml`) |
| `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für das OTA-Update |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| [`LICENSE`](LICENSE) | Lizenz der Dateien in diesem Ordner (GPLv3) |
| [`LICENSE-esp_dmx`](LICENSE-esp_dmx) | Lizenztext der Bibliothek esp_dmx (MIT-Lizenz), die in den Firmware-Abbildern enthalten ist |
| [`LICENSE-esp-idf`](LICENSE-esp-idf) | Lizenztext von ESP-IDF 6.1.1 (Apache License 2.0), das in den Firmware-Abbildern enthalten ist |

<a name="dmx-komponente-offener-pull-request" id="dmx-komponente-offener-pull-request"></a>

<details>
<summary><b>DMX-Komponente (offener Pull Request)</b></summary>

Der DMX-Anschluss verwendet die Komponente `dmx` aus dem ESPHome-Pull-Request [#23521](https://github.com/esphome/esphome/pull/23521) („[dmx] DMX Core functionality“, Autor KoenBreeman). Der Pull Request ist noch nicht übernommen. ESPHome lädt die Komponente beim Übersetzen herunter, fest auf den Commit `c3f867583da1f37d1c1bf1ecd1fdf863885e7350` des Zweigs `dmx-core` in [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork) eingestellt (Eintrag `external_components` in der YAML-Datei). Der Pull Request ändert auch die Komponente `uart`; diese geänderte Fassung wird ebenfalls geladen. Die Komponente verwendet die Bibliothek [esp_dmx](https://github.com/KoenBreeman/esp_dmx), Version v4.2.0 (Commit `bec2584e4b17770d48a11e7fca9d17d3baa90424`), einen Ableger von [someweisguy/esp_dmx](https://github.com/someweisguy/esp_dmx).

Die Komponente braucht ESPHome 2026.12 oder neuer. Wenn der Pull Request in ESPHome übernommen ist, entfällt der Eintrag `external_components`, und die Konfiguration muss eventuell an die übernommene Fassung angepasst werden.

</details>

## Funktionen

- Netzwerkverbindung über LAN (W5500), Adresse über DHCP. Versorgung über PoE oder USB-C.
- Das WLAN ist aus, solange das LAN verbunden ist, und wird wieder eingeschaltet, wenn die LAN-Verbindung ausfällt; es trägt dann den Verkehr, zum Beispiel wenn die Platine nur über USB-C versorgt wird. Das WLAN wird in `secrets.yaml` oder über den USB-C-Anschluss (Improv) eingetragen.
- Zwei galvanisch getrennte DMX-Anschlüsse, DMX 1 (XLR3 J2 und XLR5 J3 parallel) und DMX 2 (XLR3 J4 und XLR5 J5 parallel). Die Anschlüsse arbeiten unabhängig voneinander (zwei Universen). Jeder Anschluss empfängt oder sendet (x = 1 oder 2):
  - **Empfangen (nach jedem Start):** Der Wert eines Kanals (Zahl „DMX x IN channel“, 1 bis 512) wird als „DMX x IN value“ gemeldet, der Binärsensor „DMX x IN signal“ zeigt, ob DMX-Rahmen ankommen.
  - **Senden:** Der Schalter „DMX x transmitter“ schaltet den Anschluss auf Senden. Die Platine sendet dann alle 25 ms einen vollständigen DMX-Rahmen (512 Kanäle) (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beispiel: vier dimmbare Kanäle je Anschluss als Lichter („DMX x OUT channel 1“ bis „4“). Die Kanäle stehen im Abschnitt `substitutions` am Anfang der YAML-Datei und müssen an die angeschlossenen Geräte angepasst werden.
- Status-LED STAT, DMX-LEDs CH1 und CH2 und die beiden LEDs der RJ45-Buchse. Alle lassen sich dimmen (Zahlen „Status LED brightness“, „DMX LED brightness“, „LAN LED brightness“).
- Der Abschluss (120 Ohm) wird für DMX 1 mit der Steckbrücke JP1 und für DMX 2 mit der Steckbrücke JP2 gesetzt. Die Firmware kann ihn weder lesen noch ändern.
- **Stromwächter der DMX-Treiber:** Der Strom jedes Treibers wird an einem Shunt (0,5 Ω) gemessen, DMX 1 an GPIO4 und DMX 2 an GPIO8. Über 130 mA zusätzlichem Strom (gerechneter Wert `limit_ma`, am ersten Aufbau zu prüfen) schaltet die Firmware den Treiber dieses Anschlusses aus, meldet „DMX 1 bus fault“ oder „DMX 2 bus fault“ und versucht es alle 30 Sekunden erneut. Nach dem ersten Einschalten und danach alle 10 Minuten Dauersenden unterbricht die Firmware den Sender für etwa 100 bis 120 ms und misst den Ruhewert.
- **Thermisches Sicherheitsnetz:** Ab einer Chiptemperatur von 84 °C senkt die Firmware die WLAN-Sendeleistung schrittweise und erhöht sie wieder, wenn die Platine abgekühlt ist.
- **PoE-Grundlast:** Die Lastwiderstände R10 und R11 sind durch die Schaltung eingeschaltet, solange die Firmware nicht läuft (Einschalten, Reset). Die Firmware schaltet sie nach dem Start aus und vor einem Neustart wieder ein.

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

ESP32-S3-WROOM-1-N8 (Modul U9), Netznamen wie im Schaltplan der Platine.

| GPIO | Netz | Funktion |
|---|---|---|
| 0 | BOOT | Taster BOOT SW1, Pull-up R22. Strapping-Pin. Von der Firmware nicht verwendet. |
| 1 | DMX1_RX | DMX 1 Empfangsdaten (ISO1410B U11 Pin R), Pull-up R46 10 k |
| 2 | DMX1_TX | DMX 1 Sendedaten (U11 Pin D) |
| 4 | DMX1_I | DMX 1 Treiberstrom: Shunt 0,5 Ω, Filter 100 kΩ / 100 nF, ADC-Eingang |
| 5 | DMX2_TX | DMX 2 Sendedaten (U21 Pin D) |
| 6 | DMX2_RX | DMX 2 Empfangsdaten (ISO1410B U21 Pin R), Pull-up R66 10 k |
| 7 | DMX2_DE | Treiberfreigabe von U21 (DE und /RE), Pull-down R65 10 k. Low = Empfangen, High = Senden. |
| 8 | DMX2_I | DMX 2 Treiberstrom: Shunt 0,5 Ω, Filter 100 kΩ / 100 nF, ADC-Eingang |
| 9 | ETH_RST | W5500 Reset, Pull-up R38 |
| 10 | ETH_CS | W5500 Chip Select, Pull-up R39 |
| 11 | ETH_MOSI_M | W5500 MOSI (R24 33 Ohm) |
| 12 | ETH_SCK_M | W5500 Takt (R23 33 Ohm) |
| 13 | ETH_MISO | W5500 MISO (R40 33 Ohm) |
| 14 | ETH_INT | W5500 Interrupt, Pull-up R37 |
| 15 | LOAD_EN | PoE-Grundlast R10/R11 (Q3, Q4), Pull-down R75 100 k. High = Last aus, Low oder ohne Firmware = Last ein. |
| 16 | LED_STAT | Status-LED STAT (LED1) |
| 19 / 20 | USB_DN / USB_DP | USB-C J1 (USB-Serial/JTAG des ESP32-S3) |
| 21 | DMX1_DE | Treiberfreigabe von U11 (DE und /RE), Pull-down R45 10 k. Low = Empfangen, High = Senden. |
| 38 | LAN_LED | Anoden beider LEDs der RJ45-Buchse J6 |
| 43 / 44 | U0TX / U0RX | UART0, Testpunkte. Von der Firmware nicht verwendet. |
| 47 | LED_CH1 | DMX-LED CH1 (LED2) |
| 48 | LED_CH2 | DMX-LED CH2 (LED3) |

Alle anderen GPIOs sind nicht angeschlossen. Die Platine hat keinen GPIO, der die Versorgung (PoE oder USB-C) erkennt.

</details>

## Firmware für die erste Einrichtung

Das fertige Abbild `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin` wurde aus `dmx-duo-lan_v1.2.0_neutral.yaml` übersetzt. Es enthält kein WLAN und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht. Solange es installiert ist, nimmt die Firmware OTA-Updates ohne Schlüssel an, und jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen. Gleich nachdem die Platine in Home Assistant eingebunden ist, muss diese Firmware durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-C-Anschluss J1 der Platine aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle der Platine, „Install“ spielt die Datei `DMX-Duo-LAN_V1.2.0_ESPHome-2026.12.2_factory.bin` auf.
3. Alternativ wird aus `dmx-duo-lan_v1.2.0_neutral.yaml` mit ESPHome eine Firmware übersetzt und über USB aufgespielt, zum Beispiel mit `esphome run dmx-duo-lan_v1.2.0_neutral.yaml`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn der Computer keine Verbindung über USB herstellen kann. Normalerweise wird der ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus geschaltet. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der Taster BOOT (SW1) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus.
2. Der Taster BOOT (SW1) wird losgelassen.

## Einrichtung nach dem ersten Start

1. Die Platine verbindet sich über die RJ45-Buchse mit dem LAN und bezieht ihre Adresse über DHCP.
2. Optional, für den Betrieb ohne LAN: Auf [web.esphome.io](https://web.esphome.io) wird das WLAN über den USB-C-Anschluss eingetragen („Configure Wi-Fi“, Improv). Die Platine speichert es.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Diese Firmware wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über das Netzwerk aufgespielt (OTA-Update).

## Firmware übersetzen

Die Dateien wurden mit ESPHome 2026.12.2 übersetzt (Framework ESP-IDF).

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei werden der Schlüssel für die Verschlüsselung der API und das WLAN ersetzt. Soll die Platine nur das LAN verwenden, werden die Blöcke `wifi`, `network` und `improv_serial`, das Paket `wlan_netz` und die Einträge `on_connect` und `on_disconnect` des Blocks `ethernet` aus `dmx-duo-lan_v1.2.0_board.yaml` entfernt, außerdem der Block `wifi` aus `dmx-duo-lan_v1.2.0.yaml`. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `dmx-duo-lan_v1.2.0.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **DMX-Richtung:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) empfangen beide Anschlüsse, und die Treiber von U11 und U21 sind aus. Eine Ausnahme ist der Neustart während des Sendens, siehe unten. Die Widerstände R45 und R65 halten die DE-Leitungen auf Low, bis die Firmware läuft. Die Schalter „DMX 1 transmitter“ und „DMX 2 transmitter“ schalten einen Anschluss auf Senden. Die Einstellung `dmx_zero_before_stop` im Abschnitt `substitutions` legt das Verhalten beim Ende des Sendens fest; die Vorgabe ist `"true"`. Mit `"true"` sendet die Firmware beim Ausschalten auf allen Kanälen den Wert 0 (fünf Rahmen), danach wird der Treiber ausgeschaltet, und der Anschluss empfängt wieder. Hat ein Anschluss gesendet, als die Platine neu startete (Absturz, Watchdog, Spannungseinbruch), hört die Firmware zuerst die Leitung ab. Ohne einen anderen DMX-Sender sendet sie 10 Sekunden lang den Wert 0, danach empfängt der Anschluss wieder. Viele Geräte halten die letzten Werte, wenn das Signal endet. Mit `"false"` werden keine Nullwerte gesendet: Der laufende Rahmen wird zu Ende gesendet, danach wird der Treiber ausgeschaltet; nach einem Neustart bleibt der Sender aus, und angeschlossene Geräte halten ihre letzten Werte oder folgen ihrer eigenen Einstellung. Hat der Stromwächter den Treiber wegen eines Kurzschlusses abgeschaltet, gehen beim Ausschalten keine Nullwerte hinaus. Ich habe beides nicht an Hardware getestet. Die Firmware kann ein Gerät nicht abschalten, wenn die Platine keine Versorgung hat oder das DMX-Kabel gezogen wird. Diese Platine ist keine Sicherheitseinrichtung: Für ein Gerät, von dem Gefahr ausgehen kann, sind die Einstellung „Aus“ (Blackout) für den Ausfall des DMX-Signals und ein unabhängiger Weg zum Abschalten nötig. Zu Beginn eines OTA-Updates schaltet die Firmware beide Sender aus.
- **Ein Sender je Leitung:** Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. Ein Sender darf nur eingeschaltet werden, wenn kein anderes Steuergerät an der Leitung hängt.
- **Werte von DMX OUT:** Die Lichter „DMX x OUT channel ...“ setzen ihre DMX-Kanäle auch, während der Anschluss empfängt; gesendet werden die Werte nur, solange der Sender des Anschlusses eingeschaltet ist. Die übrigen Kanäle des Rahmens sind 0.
- **Ausfall der Verbindung:** Fällt die Verbindung zu Home Assistant aus, sendet ein sendender Anschluss die letzten Werte weiter. Die Firmware startet wegen einer fehlenden Verbindung nicht neu. Nach 15 Minuten ohne Home Assistant werden alle Kanäle von DMX OUT auf 0 gesetzt; der Anschluss bleibt auf Senden geschaltet und sendet den Wert 0. Die Zeit wird mit der Zahl „DMX hold time without Home Assistant“ eingestellt (0 bis 1440 Minuten, auf der Platine gespeichert); bei 0 bleiben die letzten Werte ohne Zeitgrenze stehen. Die Substitution `dmx_hold_min` legt den Wert für die erste Installation fest. Verbindet sich Home Assistant wieder, lässt sich die Platine sofort und ohne Neustart bedienen. War die Zeit abgelaufen, werden die Lichter von DMX OUT als ausgeschaltet angezeigt; die vorherigen Werte werden nicht wiederhergestellt. Es zählt nur eine Verbindung von Home Assistant, eine Protokollverbindung von ESPHome nicht. Reißt die Verbindung ab, ohne beendet zu werden (zum Beispiel bei einem Stromausfall des Home-Assistant-Rechners), erkennt die Platine das nach höchstens etwa 2,5 Minuten, und die Zeit beginnt dann. Die kurzen Pausen des Stromwächters bleiben. Das Empfangen ist nicht betroffen. Nach einem Start ohne Home Assistant empfängt jeder Anschluss wie nach jedem Start. Dieses Verhalten wurde noch nicht an Hardware getestet.
- **Werte von DMX IN:** „DMX x IN value“ zeigt -1, wenn 2 Sekunden lang kein DMX-Rahmen angekommen ist, und „unbekannt“, wenn der gewählte Kanal noch nicht empfangen wurde oder der Anschluss sendet. Die Komponente meldet einen Wert nur, wenn er sich ändert.
- **LEDs:** STAT blinkt bei Netzwerkproblemen, bei Warnungen und solange Home Assistant nicht verbunden ist; sonst ist sie aus und lässt sich wie ein normales Licht schalten. CH1 (DMX 1) und CH2 (DMX 2) leuchten, solange am Anschluss DMX-Rahmen empfangen werden oder sein Sender eingeschaltet ist. Die beiden LEDs der RJ45-Buchse steuert der W5500 (Verbindung und Aktivität); die Firmware stellt nur ihre Helligkeit ein. Die Helligkeit der LAN-LEDs lässt sich nicht unter 5 % stellen, weil GPIO38 nicht dauerhaft auf Low liegen darf (Sperrspannung der LEDs, siehe Kopf der YAML-Datei).
- **Abschluss:** Die Steckbrücken JP1 (DMX 1) und JP2 (DMX 2) schalten den Abschluss mit 120 Ohm. Er wird nur am letzten Gerät einer DMX-Leitung gesetzt.
- **WLAN-Sendeleistung:** Die Substitution `wlan_leistung` stellt die Sendeleistung ein (Standard „20.5dB“). Wird sie geändert, muss auch der Wert `wlan_leistung_qdbm` des Pakets `wlan_netz` (in 0,25 dBm) geändert werden. Das thermische Sicherheitsnetz senkt die Leistung nur, wenn die Chiptemperatur die Schwelle erreicht.
- **WLAN-Kanal:** Empfohlen sind die Kanäle 1, 6 oder 11 (Oberwellen des 25-MHz-Takts des LAN fallen auf die Kanäle 3 und 13).
- **Protokoll:** Das Protokoll wird über den USB-C-Anschluss und über das Netzwerk ausgegeben (ESPHome, Home Assistant). Bei jedem Start schreibt der ROM-Lader seine Meldungen auf das Testpad von GPIO43 (TXD0, 115200 Baud).
- **Nicht getestet:** der gleichzeitige Betrieb beider Anschlüsse, das Umschalten der Richtung im Betrieb (die Komponente setzt die Richtung nur einmal in ihrer Konfiguration; die Firmware ändert sie mit der Funktion `set_mode` der Komponente) und der Betrieb von LAN und WLAN zusammen wurden noch nicht an Hardware getestet.

## Quellen und Lizenzen

| Teil | Quelle | Lizenz |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), Paket `esphome` auf PyPI | C++-Laufzeit GPLv3, Python-Code MIT |
| DMX-Komponente `dmx` und geänderte `uart` (Pull Request #23521) | [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork/tree/c3f867583da1f37d1c1bf1ecd1fdf863885e7350), Commit `c3f86758` | wie ESPHome (C++ GPLv3, Python MIT) |
| esp_dmx v4.2.0 | [KoenBreeman/esp_dmx](https://github.com/KoenBreeman/esp_dmx/tree/v4.2.0), Commit `bec2584e` | MIT, Copyright (c) 2020 Mitch Weisbrod, Lizenztext in [`LICENSE-esp_dmx`](LICENSE-esp_dmx) |
| ESP-IDF 6.1.1 | [espressif/esp-idf](https://github.com/espressif/esp-idf/tree/v6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., Lizenztext in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

Die Firmware-Abbilder enthalten diese Teile in übersetzter Form. Ihr Quellcode ist unter den genannten Adressen verfügbar; die Konfigurationsdateien in diesem Ordner ergänzen die zugehörige Quelle.

</details>
