<a name="firmware-for-dmx-nano-usb-v14" id="firmware-for-dmx-nano-usb-v14"></a>

# Firmware for DMX Nano USB V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision V1.4.0. It is the configuration of [V1.3.0](../../V1.3.0/firmware/README.md); only the file names, the comments with the revision and the revision number that the firmware reports to Home Assistant are changed. The two image files were compiled again for this reason.

**Status:** this revision has the status design. The firmware compiles with ESPHome 2026.12.2. It has not been run on this board revision.

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `dmx-nano-usb_v1.4.0_board.yaml` | All functions of the board. The file contains no network data and no key. |
| `dmx-nano-usb_v1.4.0.yaml` | Own configuration: includes the board file and adds the network data and the key |
| `dmx-nano-usb_v1.4.0_neutral.yaml` | Configuration of the ready-made firmware image. It includes the board file and contains no network data and no key. |
| `dmx_stromwaechter.yaml` | Package: current guard of the DMX driver (included by the board file) |
| `dmx_haltezeit.yaml` | Package: behaviour of DMX OUT without Home Assistant, hold time (included by the board file) |
| `dmx_startnull.yaml` | Package: value 0 before the transmitter goes off and after a restart (included by the board file, setting `dmx_zero_before_stop`) |
| `wlan_sicherheitsnetz.yaml` | Package: thermal safety net for the Wi-Fi transmit power (included by the board file) |
| `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB (compiled from `dmx-nano-usb_v1.4.0_neutral.yaml`) |
| `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_ota.bin` | The same firmware as OTA update file |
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

- Network connection through Wi-Fi. Supply through USB-C.
- One isolated DMX port (XLR3). The port either receives or transmits:
  - **Receive (after every start):** the value of one channel (number "DMX IN channel", 1 to 512) is reported as "DMX IN value", the binary sensor "DMX IN signal" shows whether DMX frames arrive.
  - **Transmit:** the switch "DMX transmitter" changes the port to transmit. The board then sends a complete DMX frame (512 channels) every 25 ms (BREAK 176 µs, MARK AFTER BREAK 20 µs). Example: four dimmable channels as lights ("DMX OUT channel 1" to "4"). The channels are set in the section `substitutions` at the top of the YAML file and have to be adapted to the connected device.
- Status LED STAT (state of the device) and indicator LED CH1 (DMX traffic), both dimmable (numbers "Status LED brightness" and "CH1 LED brightness").
- Test pads for the 3V3, 5V and GND rails, EN, UART0 (TX, RX) and the isolated DMX side. The firmware does not use UART0.
- The termination (120 ohm) is set with the jumper. The firmware cannot read or change it.
- **Current guard of the DMX driver:** the current of the DMX driver is measured at a shunt (0.5 Ω) on GPIO4. Above 130 mA of extra current (calculated value `limit_ma`, to be checked on the first build) the firmware switches the driver off, reports "DMX 1 bus fault" and tries again every 30 seconds. After the first switch-on, and again every 10 minutes of continuous transmitting, the firmware pauses the transmitter for about 100 to 120 ms and measures the idle value.
- **Thermal safety net:** from a chip temperature of 89 °C the firmware lowers the Wi-Fi transmit power step by step and raises it again when the board has cooled down.

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

ESP32-C3-MINI-1-H4X, net names as in the schematic of the board.

| GPIO | Net | Function |
|---|---|---|
| 0 | DMX_DE | Driver enable of the ISO1410B (DE and /RE), pull-down R45 10 k. Low = receive, high = transmit. |
| 1 | DMX_RX | DMX receive data (ISO1410B pin R), pull-up R46 10 k |
| 2 | DMX_TX | DMX transmit data (ISO1410B pin D), pull-up R22 10 k. Strapping pin. |
| 3 | LED_STAT | Status LED STAT (R43 1 k) |
| 4 | DMX_ISENSE | DMX driver current: shunt 0.5 Ω, filter 100 kΩ / 100 nF, ADC input |
| 5 | LED_CH1 | Indicator LED CH1 (R44 1 k) |
| 8 | - | Strapping pin, pull-up R23 10 k. Not used. |
| 9 | BOOT | BOOT button SW1, pull-up R24 10 k. Strapping pin. Not used by the firmware. |
| 18 / 19 | USB_DN / USB_DP | USB-C (USB-Serial/JTAG of the ESP32-C3) |
| 20 / 21 | U0RX / U0TX | UART0, test pads TP8 / TP4 only. Not used by the firmware. |

All other GPIOs (6, 7, 10) are not connected.

</details>

## Firmware for the first setup

The ready-made image `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin` was compiled from `dmx-nano-usb_v1.4.0_neutral.yaml`. It contains no network data and no encryption key. It is intended only for the first setup. As long as it is installed, the following applies:

- The setup access point "DMX Nano USB Setup" has no password. Its setup page also accepts a firmware file. The access point is active at the first start and later each time the board has had no Wi-Fi connection for 90 seconds.
- The firmware accepts OTA updates without a key. Every device in the local network can install a different firmware.

Right after the board has been added to Home Assistant, this firmware must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB-C port of the board.

1. The board is connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port of the board, "Install" installs the file `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin`.
3. Alternatively a firmware is compiled from `dmx-nano-usb_v1.4.0_neutral.yaml` with ESPHome and installed through USB, for example with `esphome run dmx-nano-usb_v1.4.0_neutral.yaml`.

### Download mode

The download mode is needed only if the computer cannot connect over USB. Normally the ESP32-C3 is switched into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button is held while the USB cable is plugged in. The ESP32-C3 then starts in download mode.
2. The BOOT button is released.

## Setup after the first start

1. The Wi-Fi network is set up in one of two ways:
   - on [web.esphome.io](https://web.esphome.io) through the USB-C port ("Configure Wi-Fi", Improv), or
   - through the access point "DMX Nano USB Setup": after a connection to this access point the setup page opens. On this page the Wi-Fi network is selected and its password is entered.
2. The board stores these data and connects to the Wi-Fi network.
3. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
4. This firmware is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over Wi-Fi (OTA update or setup page of the access point).

## Compiling the firmware

The files were compiled with ESPHome 2026.12.2 (framework ESP-IDF).

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. The Wi-Fi network, the password of the access point and the encryption key of the API in this file are replaced. The file `secrets.yaml` is not published.
3. The file `dmx-nano-usb_v1.4.0.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX direction:** after every start (switching on, restart, crash, after an OTA update) the port receives, and the driver of the ISO1410B is off. A restart while transmitting is an exception, see below. The resistor R45 holds the DE line low until the firmware runs. The switch "DMX transmitter" changes the port to transmit. The setting `dmx_zero_before_stop` in the section `substitutions` selects what happens at the end of the transmission; the default is `"true"`. With `"true"` the firmware sends the value 0 on all channels (five frames) when the switch is turned off, then the driver is switched off and the port receives again. If the port was transmitting when the board restarted (crash, watchdog, supply dip), the firmware first listens on the line. Without another DMX transmitter it sends the value 0 for 10 seconds; then the port receives again. Many devices hold the last values when the signal ends. With `"false"` no value 0 is sent: the frame that is going out is finished, then the driver is switched off; after a restart the transmitter stays off, and connected devices keep their last values or follow their own setting. If the current guard has switched the driver off because of a short circuit, no value 0 is sent when the switch is turned off. I have not tested either on hardware. The firmware cannot stop a device when the board has no supply or the DMX cable is pulled out. This board is not a safety device: for a device that can cause danger, the setting "off" (blackout) for the loss of the DMX signal and an independent way to switch it off are necessary. At the start of an OTA update the firmware switches the transmitter off.
- **One controller per line:** only one DMX controller may transmit on a DMX line. "DMX transmitter" may be switched on only when no other controller is connected to the line.
- **DMX OUT values:** the lights "DMX OUT channel ..." set their DMX channels also while the port receives; the values are sent only while "DMX transmitter" is on. The other channels of the frame are 0.
- **Loss of the connection:** when the connection to Home Assistant is lost, a transmitting port continues to send the last values. The firmware does not restart because of a missing connection. After 15 minutes without Home Assistant all DMX OUT channels are set to 0; the port stays switched to transmit and sends the value 0. The time is set with the number "DMX hold time without Home Assistant" (0 to 1440 minutes, stored on the board); with 0 the last values are kept without a time limit. The substitution `dmx_hold_min` sets the value for the first installation. When Home Assistant connects again, the board can be operated at once and without a restart. If the time had expired, the DMX OUT lights are shown as off; the previous values are not restored. Only a connection of Home Assistant counts, a log connection of ESPHome does not. If the connection breaks without being closed (for example power failure of the Home Assistant computer), the board detects this after about 2.5 minutes at most, and the time starts then. The short pauses of the current guard remain. Receiving is not affected. After a start without Home Assistant every port receives, as after every start. This behaviour has not been tested on hardware.
- **DMX IN values:** "DMX IN value" shows -1 when no DMX frame has arrived for 2 seconds, and "unknown" when the selected channel has not been received yet or while the port transmits. The component reports a value only when it changes.
- **Status LED STAT:** it shows the state of the device. It blinks on Wi-Fi problems, on warnings and while Home Assistant is not connected, and is on otherwise.
- **Indicator LED CH1:** it shows DMX traffic. While DMX frames are received (binary sensor "DMX IN signal" is on) or while the transmitter is on, it lights up for 60 ms every 250 ms; otherwise it is off. The DMX component reports no event for single frames. CH1 therefore shows that DMX traffic is present and does not follow every frame.
- **Termination:** the jumper switches the 120 ohm termination. It is set only at the last device of a DMX line.
- **Wi-Fi transmit power:** 20 dBm, the default of the ESP-IDF. The thermal safety net lowers it only when the chip temperature reaches the threshold.
- **Wi-Fi channel:** channels 1, 6 or 11 are recommended (channels without overlap).
- **Log:** the log is output through the USB-C port and through the network (ESPHome, Home Assistant).
- **Not tested:** the change of the direction at run time (the component sets the direction only once in its configuration; the firmware changes it with the function `set_mode` of the component) has not been tested on hardware.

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

<a name="firmware-für-den-dmx-nano-usb-v14" id="firmware-für-den-dmx-nano-usb-v14"></a>

# Firmware für den DMX Nano USB V1.4.0

Dieser Ordner enthält die ESPHome-Konfiguration der Fassung V1.4.0. Es ist die Konfiguration der [V1.3.0](../../V1.3.0/firmware/README.md#deutsch); geändert sind nur die Dateinamen, die Kommentare mit der Fassung und die Fassungsnummer, die die Firmware an Home Assistant meldet. Die beiden Abbild-Dateien sind deshalb neu übersetzt.

**Status:** Diese Fassung hat den Status Entwurf. Die Firmware lässt sich mit ESPHome 2026.12.2 übersetzen. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `dmx-nano-usb_v1.4.0_board.yaml` | Alle Funktionen der Platine. Die Datei enthält keine Netzdaten und keinen Schlüssel. |
| `dmx-nano-usb_v1.4.0.yaml` | Eigene Konfiguration: bindet die Platinen-Datei ein und ergänzt die Netzdaten und den Schlüssel |
| `dmx-nano-usb_v1.4.0_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds. Sie bindet die Platinen-Datei ein und enthält keine Netzdaten und keinen Schlüssel. |
| `dmx_stromwaechter.yaml` | Paket: Stromwächter des DMX-Treibers (wird von der Platinen-Datei eingebunden) |
| `dmx_haltezeit.yaml` | Paket: Verhalten von DMX OUT ohne Home Assistant, Haltezeit (wird von der Platinen-Datei eingebunden) |
| `dmx_startnull.yaml` | Paket: Wert 0, bevor der Sender ausgeht, und nach einem Neustart (von der Platinendatei eingebunden, Einstellung `dmx_zero_before_stop`) |
| `wlan_sicherheitsnetz.yaml` | Paket: thermisches Sicherheitsnetz für die WLAN-Sendeleistung (wird von der Platinen-Datei eingebunden) |
| `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB (übersetzt aus `dmx-nano-usb_v1.4.0_neutral.yaml`) |
| `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für das OTA-Update |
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

- Netzwerkverbindung über WLAN. Versorgung über USB-C.
- Ein galvanisch getrennter DMX-Anschluss (XLR3). Der Anschluss empfängt oder sendet:
  - **Empfangen (nach jedem Start):** Der Wert eines Kanals (Zahl „DMX IN channel“, 1 bis 512) wird als „DMX IN value“ gemeldet, der Binärsensor „DMX IN signal“ zeigt, ob DMX-Rahmen ankommen.
  - **Senden:** Der Schalter „DMX transmitter“ schaltet den Anschluss auf Senden. Die Platine sendet dann alle 25 ms einen vollständigen DMX-Rahmen (512 Kanäle) (BREAK 176 µs, MARK AFTER BREAK 20 µs). Beispiel: vier dimmbare Kanäle als Lichter („DMX OUT channel 1“ bis „4“). Die Kanäle stehen im Abschnitt `substitutions` am Anfang der YAML-Datei und müssen an das angeschlossene Gerät angepasst werden.
- Status-LED STAT (Zustand des Geräts) und Anzeige-LED CH1 (DMX-Verkehr), beide dimmbar (Zahlen „Status LED brightness“ und „CH1 LED brightness“).
- Testpads für die Spannungen 3V3, 5V und GND, EN, UART0 (TX, RX) und die galvanisch getrennte DMX-Seite. Die Firmware verwendet UART0 nicht.
- Der Abschluss (120 Ohm) wird mit der Steckbrücke gesetzt. Die Firmware kann ihn weder lesen noch ändern.
- **Stromwächter des DMX-Treibers:** Der Strom des DMX-Treibers wird an einem Shunt (0,5 Ω) an GPIO4 gemessen. Über 130 mA zusätzlichem Strom (gerechneter Wert `limit_ma`, am ersten Aufbau zu prüfen) schaltet die Firmware den Treiber aus, meldet „DMX 1 bus fault“ und versucht es alle 30 Sekunden erneut. Nach dem ersten Einschalten und danach alle 10 Minuten Dauersenden unterbricht die Firmware den Sender für etwa 100 bis 120 ms und misst den Ruhewert.
- **Thermisches Sicherheitsnetz:** Ab einer Chiptemperatur von 89 °C senkt die Firmware die WLAN-Sendeleistung schrittweise und erhöht sie wieder, wenn die Platine abgekühlt ist.

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

ESP32-C3-MINI-1-H4X, Netznamen wie im Schaltplan der Platine.

| GPIO | Netz | Funktion |
|---|---|---|
| 0 | DMX_DE | Treiberfreigabe des ISO1410B (DE und /RE), Pull-down R45 10 k. Low = Empfangen, High = Senden. |
| 1 | DMX_RX | DMX-Empfangsdaten (ISO1410B Pin R), Pull-up R46 10 k |
| 2 | DMX_TX | DMX-Sendedaten (ISO1410B Pin D), Pull-up R22 10 k. Strapping-Pin. |
| 3 | LED_STAT | Status-LED STAT (R43 1 k) |
| 4 | DMX_ISENSE | Strom des DMX-Treibers: Shunt 0,5 Ω, Filter 100 kΩ / 100 nF, ADC-Eingang |
| 5 | LED_CH1 | Anzeige-LED CH1 (R44 1 k) |
| 8 | - | Strapping-Pin, Pull-up R23 10 k. Nicht verwendet. |
| 9 | BOOT | Taster BOOT SW1, Pull-up R24 10 k. Strapping-Pin. Von der Firmware nicht verwendet. |
| 18 / 19 | USB_DN / USB_DP | USB-C (USB-Serial/JTAG des ESP32-C3) |
| 20 / 21 | U0RX / U0TX | UART0, nur Testpads TP8 / TP4. Von der Firmware nicht verwendet. |

Alle anderen GPIOs (6, 7, 10) sind nicht angeschlossen.

</details>

## Firmware für die erste Einrichtung

Das fertige Abbild `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin` wurde aus `dmx-nano-usb_v1.4.0_neutral.yaml` übersetzt. Es enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht. Solange es installiert ist, gilt:

- Der Einrichtungs-Zugangspunkt „DMX Nano USB Setup“ hat kein Passwort. Seine Einrichtungsseite nimmt auch eine Firmware-Datei an. Der Zugangspunkt ist beim ersten Start aktiv und später jedes Mal, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte.
- Die Firmware nimmt OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen.

Gleich nachdem die Platine in Home Assistant eingebunden ist, muss diese Firmware durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-C-Anschluss der Platine aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle der Platine, „Install“ spielt die Datei `DMX-Nano-USB_V1.4.0_ESPHome-2026.12.2_factory.bin` auf.
3. Alternativ wird aus `dmx-nano-usb_v1.4.0_neutral.yaml` mit ESPHome eine Firmware übersetzt und über USB aufgespielt, zum Beispiel mit `esphome run dmx-nano-usb_v1.4.0_neutral.yaml`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn der Computer keine Verbindung über USB herstellen kann. Normalerweise wird der ESP32-C3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus geschaltet. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der Taster BOOT wird gedrückt gehalten, während das USB-Kabel eingesteckt wird. Der ESP32-C3 startet dann im Download-Modus.
2. Der Taster BOOT wird losgelassen.

## Einrichtung nach dem ersten Start

1. Das WLAN wird auf einem von zwei Wegen eingerichtet:
   - auf [web.esphome.io](https://web.esphome.io) über den USB-C-Anschluss („Configure Wi-Fi“, Improv), oder
   - über den Zugangspunkt „DMX Nano USB Setup“: Nach einer Verbindung mit diesem Zugangspunkt öffnet sich die Einrichtungsseite. Auf dieser Seite wird das WLAN gewählt und sein Passwort eingegeben.
2. Die Platine speichert diese Daten und verbindet sich mit dem WLAN.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Diese Firmware wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über WLAN aufgespielt (OTA-Update oder Einrichtungsseite des Zugangspunkts).

## Firmware übersetzen

Die Dateien wurden mit ESPHome 2026.12.2 übersetzt (Framework ESP-IDF).

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei werden das WLAN, das Passwort des Zugangspunkts und der Schlüssel für die Verschlüsselung der API ersetzt. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `dmx-nano-usb_v1.4.0.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **DMX-Richtung:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) empfängt der Anschluss, und der Treiber des ISO1410B ist aus. Eine Ausnahme ist der Neustart während des Sendens, siehe unten. Der Widerstand R45 hält die DE-Leitung auf Low, bis die Firmware läuft. Der Schalter „DMX transmitter“ schaltet den Anschluss auf Senden. Die Einstellung `dmx_zero_before_stop` im Abschnitt `substitutions` legt das Verhalten beim Ende des Sendens fest; die Vorgabe ist `"true"`. Mit `"true"` sendet die Firmware beim Ausschalten auf allen Kanälen den Wert 0 (fünf Rahmen), danach wird der Treiber ausgeschaltet, und der Anschluss empfängt wieder. Hat der Anschluss gesendet, als die Platine neu startete (Absturz, Watchdog, Spannungseinbruch), hört die Firmware zuerst die Leitung ab. Ohne einen anderen DMX-Sender sendet sie 10 Sekunden lang den Wert 0, danach empfängt der Anschluss wieder. Viele Geräte halten die letzten Werte, wenn das Signal endet. Mit `"false"` werden keine Nullwerte gesendet: Der laufende Rahmen wird zu Ende gesendet, danach wird der Treiber ausgeschaltet; nach einem Neustart bleibt der Sender aus, und angeschlossene Geräte halten ihre letzten Werte oder folgen ihrer eigenen Einstellung. Hat der Stromwächter den Treiber wegen eines Kurzschlusses abgeschaltet, gehen beim Ausschalten keine Nullwerte hinaus. Ich habe beides nicht an Hardware getestet. Die Firmware kann ein Gerät nicht abschalten, wenn die Platine keine Versorgung hat oder das DMX-Kabel gezogen wird. Diese Platine ist keine Sicherheitseinrichtung: Für ein Gerät, von dem Gefahr ausgehen kann, sind die Einstellung „Aus“ (Blackout) für den Ausfall des DMX-Signals und ein unabhängiger Weg zum Abschalten nötig. Zu Beginn eines OTA-Updates schaltet die Firmware den Sender aus.
- **Ein Sender je Leitung:** Auf einer DMX-Leitung darf nur ein DMX-Steuergerät senden. „DMX transmitter“ darf nur eingeschaltet werden, wenn kein anderes Steuergerät an der Leitung hängt.
- **Werte von DMX OUT:** Die Lichter „DMX OUT channel ...“ setzen ihre DMX-Kanäle auch, während der Anschluss empfängt; gesendet werden die Werte nur, solange „DMX transmitter“ eingeschaltet ist. Die übrigen Kanäle des Rahmens sind 0.
- **Ausfall der Verbindung:** Fällt die Verbindung zu Home Assistant aus, sendet ein sendender Anschluss die letzten Werte weiter. Die Firmware startet wegen einer fehlenden Verbindung nicht neu. Nach 15 Minuten ohne Home Assistant werden alle Kanäle von DMX OUT auf 0 gesetzt; der Anschluss bleibt auf Senden geschaltet und sendet den Wert 0. Die Zeit wird mit der Zahl „DMX hold time without Home Assistant“ eingestellt (0 bis 1440 Minuten, auf der Platine gespeichert); bei 0 bleiben die letzten Werte ohne Zeitgrenze stehen. Die Substitution `dmx_hold_min` legt den Wert für die erste Installation fest. Verbindet sich Home Assistant wieder, lässt sich die Platine sofort und ohne Neustart bedienen. War die Zeit abgelaufen, werden die Lichter von DMX OUT als ausgeschaltet angezeigt; die vorherigen Werte werden nicht wiederhergestellt. Es zählt nur eine Verbindung von Home Assistant, eine Protokollverbindung von ESPHome nicht. Reißt die Verbindung ab, ohne beendet zu werden (zum Beispiel bei einem Stromausfall des Home-Assistant-Rechners), erkennt die Platine das nach höchstens etwa 2,5 Minuten, und die Zeit beginnt dann. Die kurzen Pausen des Stromwächters bleiben. Das Empfangen ist nicht betroffen. Nach einem Start ohne Home Assistant empfängt jeder Anschluss wie nach jedem Start. Dieses Verhalten wurde noch nicht an Hardware getestet.
- **Werte von DMX IN:** „DMX IN value“ zeigt -1, wenn 2 Sekunden lang kein DMX-Rahmen angekommen ist, und „unbekannt“, wenn der gewählte Kanal noch nicht empfangen wurde oder der Anschluss sendet. Die Komponente meldet einen Wert nur, wenn er sich ändert.
- **Status-LED STAT:** Sie zeigt den Zustand des Geräts. Sie blinkt bei WLAN-Problemen, bei Warnungen und solange Home Assistant nicht verbunden ist; sonst leuchtet sie.
- **Anzeige-LED CH1:** Sie zeigt DMX-Verkehr. Solange DMX-Rahmen empfangen werden (Binärsensor „DMX IN signal“ ist an) oder der Sender eingeschaltet ist, leuchtet sie alle 250 ms für 60 ms auf, sonst ist sie aus. Die DMX-Komponente meldet kein Ereignis für einzelne Rahmen. CH1 zeigt deshalb, dass DMX-Verkehr vorhanden ist, und folgt nicht jedem Rahmen.
- **Abschluss:** Die Steckbrücke schaltet den Abschluss mit 120 Ohm. Er wird nur am letzten Gerät einer DMX-Leitung gesetzt.
- **WLAN-Sendeleistung:** 20 dBm, der Standard des ESP-IDF. Das thermische Sicherheitsnetz senkt sie nur, wenn die Chiptemperatur die Schwelle erreicht.
- **WLAN-Kanal:** Empfohlen sind die Kanäle 1, 6 oder 11 (Kanäle ohne Überlappung).
- **Protokoll:** Das Protokoll wird über den USB-C-Anschluss und über das Netzwerk ausgegeben (ESPHome, Home Assistant).
- **Nicht getestet:** Das Umschalten der Richtung im Betrieb (die Komponente setzt die Richtung nur einmal in ihrer Konfiguration; die Firmware ändert sie mit der Funktion `set_mode` der Komponente) wurde noch nicht an Hardware getestet.

## Quellen und Lizenzen

| Teil | Quelle | Lizenz |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), Paket `esphome` auf PyPI | C++-Laufzeit GPLv3, Python-Code MIT |
| DMX-Komponente `dmx` und geänderte `uart` (Pull Request #23521) | [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork/tree/c3f867583da1f37d1c1bf1ecd1fdf863885e7350), Commit `c3f86758` | wie ESPHome (C++ GPLv3, Python MIT) |
| esp_dmx v4.2.0 | [KoenBreeman/esp_dmx](https://github.com/KoenBreeman/esp_dmx/tree/v4.2.0), Commit `bec2584e` | MIT, Copyright (c) 2020 Mitch Weisbrod, Lizenztext in [`LICENSE-esp_dmx`](LICENSE-esp_dmx) |
| ESP-IDF 6.1.1 | [espressif/esp-idf](https://github.com/espressif/esp-idf/tree/v6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., Lizenztext in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

Die Firmware-Abbilder enthalten diese Teile in übersetzter Form. Ihr Quellcode ist unter den genannten Adressen verfügbar; die Konfigurationsdateien in diesem Ordner ergänzen die zugehörige Quelle.

</details>
