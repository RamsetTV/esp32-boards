<a name="firmware-for-ir-rf-controller-dev-v14" id="firmware-for-ir-rf-controller-dev-v14"></a>

# Firmware for IR-RF-Controller Dev V1.4.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains a copy of the firmware of revision [V1.1.0](../../V1.1.0/firmware/README.md): the ESPHome configuration. The revisions V1.1.0, V1.2.0, V1.3.0, V1.4.0 and V2.0.0 have the same pin assignment of the ESP32 (comparison of the netlists in the manufacturing data). The configuration is therefore the same for these revisions. The file names and the project version that Home Assistant shows refer to V1.1.0.

**Status:** this revision has the status design. The configuration is derived from the configuration of revision [V2.6.0](../../V2.6.0/firmware/README.md) and adapted to the pin assignment of these revisions. The configuration passes the check `esphome config`. The ready-made image was compiled with ESPHome 2026.12.2. It has not been run on this board revision.

> **⚠️ Note on the fog function:** earlier firmware for this revision, published before 23 December 2026, has a gap. If the switch "Fog" was switched on while its start was blocked (fog machine not ready or transmitter off), it was still shown as on, and a change of "Fog density" could then start fog without the maximum time. The gap is closed in the firmware in this folder. Boards with the earlier firmware should be updated; the current firmware can be recognised by the number "DMX hold time without Home Assistant". The correction has been checked in a simulation, not on a board.

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `ir-rf-controller_v1.1.0_board.yaml` | All functions of the board (configuration for the revisions V1.1.0, V1.2.0, V1.3.0, V1.4.0 and V2.0.0), without network data and keys. It is included by the next two files. |
| `ir-rf-controller_v1.1.0.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `ir-rf-controller_v1.1.0_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys. It does not need the file `secrets.yaml`. |
| `dmx_haltezeit.yaml` | Package: behaviour of DMX OUT without Home Assistant, hold time (included by the configuration) |
| `components/cc1101_early_reset/` | Own ESPHome component: reset of both radio modules as the first action after every start |
| `components/ir_tx_limit/` | Own ESPHome component: limit of the infrared send time |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB (compiled from `ir-rf-controller_v1.1.0_neutral.yaml`) |
| `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |
| `LICENSE-esp_dmx` | Licence text of the DMX library esp_dmx (MIT), which is contained in the firmware images |

DMX uses the component `dmx` of the open ESPHome pull request [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) with the library [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome downloads both during the compilation, the component fixed to one commit (entry `external_components` in the YAML file).

## Functions

- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Coordination of the two radio modules: while one module transmits, the receiver of the other module is briefly set to idle, so that it reports no codes caused by crosstalk (the second harmonic of 433.92 MHz is 867.84 MHz). Transmissions are not delayed or dropped. Both modules return to receive 10 ms after the last running transmission has ended. The transmit power of both modules is set explicitly to 10 dBm (`output_power`, the previous default and the maximum of the E07 modules); a lower value reduces the range, the coupling and the harmonics.
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board. The send time is limited (section "Operation").
- DMX: Example with 13 channels for a fog machine (fog and two LED groups), with warm-up lock, fog burst and automatic switch-off after a maximum time. The channel assignment and the entities are an example and have to be adapted to the connected device. The channel assignment is set in the section `substitutions` at the top of the YAML file. The connectors DMX IN (J9) and DMX OUT (J10) are connected in parallel to one transceiver (U7). The firmware only sends.
- Relay, push button (short press: fog burst; press of 1 to 5 seconds: relay) and two status LEDs. Both status LEDs can be dimmed. The power LED is connected to the supply and cannot be switched by the firmware.
- Bluetooth proxy for Home Assistant.

<a name="differences-from-the-configuration-of-v26" id="differences-from-the-configuration-of-v26"></a><a name="differences-from-the-configuration-of-v260" id="differences-from-the-configuration-of-v260"></a>

<details>
<summary><b>Differences from the configuration of V2.6.0</b></summary>

- GPIO assignment of these revisions (table "Pin assignment" below).
- No DMX IN: these revisions have one DMX transceiver for both connectors. The component `dmx512_rx` and the DMX IN sensors are removed.
- No measurement of the 5 V supply. These revisions have no voltage divider for it.
- The logger uses UART0: the log is output on the USB port of the DevKitC (115200 baud) and through the network. GPIO1 and GPIO3 are not connected on these boards.
- No entity for the power LED, because LED1 cannot be switched on these revisions.
- The option for a temperature sensor DS18B20 uses J4 pin 3 (GPIO22).

</details>

## Firmware for the first setup

The ready-made image was compiled from `ir-rf-controller_v1.1.0_neutral.yaml`. It contains no network data and no encryption key. It is intended only for the first setup. It has not been tested on a board. As long as it is installed, the following applies:

- The setup access point "IR-RF-Controller Setup" has no password. Its setup page also accepts a firmware file. The access point is active at the first start and later each time the board has had no Wi-Fi connection for 90 seconds.
- The firmware accepts OTA updates without a key. Every device in the local network can install a different firmware.

Right after the board has been added to Home Assistant, this firmware must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC. While the DevKit is plugged into the board, the relay K1 stands directly in front of this port, and a USB plug cannot be inserted. For the first installation the DevKit is therefore taken out of its socket strips and plugged in again afterwards.

1. The DevKit is taken out of its socket strips and connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port, "Install" installs the file `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_factory.bin`.
3. Alternatively a firmware is compiled from `ir-rf-controller_v1.1.0_neutral.yaml` with ESPHome and installed through USB, for example with `esphome run ir-rf-controller_v1.1.0_neutral.yaml`.
4. The DevKit is plugged into the board again.

## Setup after the first start

1. The board opens the access point "IR-RF-Controller Setup". After a connection to this access point the setup page opens. On this page the Wi-Fi network is selected and its password is entered.
2. The board stores these data and connects to the Wi-Fi network.
3. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
4. This firmware is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over Wi-Fi (OTA update or setup page of the access point).

## Compiling the firmware

The configuration needs ESPHome 2026.12.0 or newer. The ready-made image was compiled with ESPHome 2026.12.2.

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. Every value in this file is replaced: name and password of the Wi-Fi network, password of the setup access point (at least 8 characters) and encryption key of the API. The file `secrets.yaml` is not published.
3. The file `ir-rf-controller_v1.1.0.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX transmitter:** after every start (switching on, restart, crash, after an OTA update) the DMX driver is off, and nothing reaches the DMX line at J9 and J10. The switch "DMX OUT transmitter" switches it on. When the switch is turned off, the firmware switches the fog off, sets all DMX channels to 0, sends these values for 0.2 seconds and then switches the driver off.
- **Connectors J9 and J10:** both XLR connectors are connected in parallel to the same transceiver. "DMX OUT transmitter" may be switched on only when no other device sends on this DMX line, because both drivers would then work against each other. Jumper JP1 connects the termination resistor R18 (120 Ω) between DMX A and DMX B. It is set only when the board is at the end of the DMX line.
- **Fog over DMX:** with the selector "Fog mode" in position DMX, the switch "Fog" is blocked while "DMX OUT transmitter" is off, and the log shows a warning. An automation that starts fog over DMX therefore has to switch "DMX OUT transmitter" on first, again after every restart of the board.
- **Loss of the connection:** when the connection to Home Assistant is lost, DMX OUT continues to send the last values, as long as "DMX OUT transmitter" is on. The firmware does not restart because of a missing connection. After 15 minutes without Home Assistant all DMX OUT channels are set to 0; "DMX OUT transmitter" stays on and the value 0 is sent. The time is set with the number "DMX hold time without Home Assistant" (0 to 1440 minutes, stored on the board); with 0 the last values are kept without a time limit. The substitution `dmx_hold_min` sets the value for the first installation. When Home Assistant connects again, the board can be operated at once and without a restart. If the time had expired, the lights of the fog machine are shown as off; the previous values are not restored. Only a connection of Home Assistant counts, a log connection of ESPHome does not. If the connection breaks without being closed (for example power failure of the Home Assistant computer), the board detects this after about 2.5 minutes at most, and the time starts then. The short pauses of the current guard remain. After a start without Home Assistant "DMX OUT transmitter" is off, as after every start. The status LED S1 blinks while Home Assistant is not connected. **Fog:** every fog is limited by "Fog maximum duration DMX" (1 to 120 seconds, default 10 seconds). The limit runs on the board and also applies without Home Assistant; it has priority over the hold time. In addition, the firmware checks every second that fog is sent only while this limit is running. When the hold time has expired, the switch "Fog" is switched off, the light effects are set to "Off" and the effect speeds to 0. The fog is never switched on again by the return of Home Assistant. The push button on the board still starts a fog burst without Home Assistant, under the usual conditions. This behaviour has not been tested on hardware.
- **OTA update:** at the start of an OTA update through ESPHome or Home Assistant the firmware switches the fog off, sends one more DMX frame with the fog switched off, switches the driver off and then the switch "DMX OUT transmitter". During the transfer no DMX frames are sent. A firmware upload through the setup page of the access point does not include this step.
- <a name="radio-modules-after-a-restart" id="radio-modules-after-a-restart"></a>**Radio modules after a restart:**
  - Derived from the datasheets and the circuit: a CC1101 module keeps its state when the ESP32 restarts. If the ESP32 restarts while a module transmits (for example reset button or short dip of the supply), the module stays in transmit mode. The board has no pull-down resistors at the data lines GDO0 of the modules, so the module can then send a continuous carrier until it is reset.
  - Function of the firmware: it resets both modules as the first action after every start, also in the safe mode of ESPHome, and switches on the internal pull-down resistors of the ESP32 at the data lines until the radio modules are set up. If a module is missing or defective, this action ends after at most about 10 ms per module, and the start continues. Before every regular restart the firmware switches both modules to idle.
  - Estimated: until this first action, a carrier remains possible for about one second.
  - Download mode: no firmware runs, and the modules are not reset. If the download mode was started during a transmission, the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at each data line would prevent it.
  - Data lines during reception: a CC1101 module puts the received data on GDO0 as well. The firmware therefore drives each data line only while it transmits (option `gdo0_pin` of the ESPHome component `cc1101`, which needs ESPHome 2026.12.0 or newer). In earlier versions of this configuration the ESP32 also drove the lines during reception, so that both outputs worked against each other. This is derived from the datasheet and the source code of ESPHome and has not been measured on this board.
  - Tested: the reset sequence with simulated modules on a computer. Measured on a board: nothing so far.
- **Log:** the log is output through the network (ESPHome, Home Assistant) and on the USB port of the DevKitC (115200 baud). The USB port can be used only while the DevKit is not plugged into the board, because the relay K1 stands in front of it.
- **Temperature sensor at J4 (option):** the YAML file contains a commented-out option for a temperature sensor DS18B20 at J4 pin 3 (GPIO22). A resistor of 4.7 kΩ between J4 pin 3 and J4 pin 1 (3.3 V) is needed, or a sensor module with this resistor. The option is not active in the configuration.
- **DMX transceiver ISO3082 (V1.1.0 to V1.4.0):** according to the datasheet it is specified for 200 kbit/s. DMX512 uses 250 kbit/s (see the [known issues of this revision](../README.md#known-issues)). V2.0.0 uses the ISO3088.
- **Socket J7 on V1.1.0 to V1.4.0:** the configuration drives the infrared transmitter with a duty cycle of 50 %. With an external transmitter at J7, R7 is loaded beyond its rating of 0.1 W while the board transmits: about 0.30 W on V1.1.0 (22 Ω) and about 0.12 W on V1.2.0 to V1.4.0 (56 Ω). On V1.2.0 to V1.4.0, `carrier_duty_percent` of `ir_tx` is set to 25 % in the YAML file when an external transmitter is plugged into J7 (about 0.06 W). On V1.1.0, 25 % is not sufficient (about 0.15 W). There, J7 is used only for short transmissions, or R7 is replaced with a resistor of 56 Ω, size 0603, rated 0.25 W (for example Panasonic ERJ-PA3F56R0V, as from V2.0.0). The comment in the YAML file describes this.
- **Infrared send time:** the firmware limits the infrared transmitter to 30 s within any 60 s and to 60 s within any 10 minutes. Continuous transmission would overheat the board in the closed enclosure. The length of a code counts with its pauses and repeats, no matter whether it comes from the memory slots or from Home Assistant. A usual remote control code takes 0.05 to 0.15 s. A code that would exceed a limit is not sent; the log shows a warning, and "IR send limit" is on for one minute. The counters start at 0 after a restart.
- **Warning during the compilation:** ESPHome shows "dmx: transmitter mode without rts_pin". It does not apply here, because the switch "DMX OUT transmitter" controls the direction.
- The names of the entities are in English (section [Changes](#changes)).

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

Taken from the netlists in the manufacturing data of the revisions V1.1.0, V1.2.0, V1.3.0 and V2.0.0. V1.4.0 has the same parts at the same positions as V1.3.0.

| GPIO | Function | Note |
|---|---|---|
| 34 | Push button SW1, pressed = low | input only; pull-up R13 (10 kΩ) and C13 (100 nF) on the board |
| 35 | Infrared receiver U5 (TSOP4838) | input only |
| 13 | Infrared transmitter (transistor Q1) | |
| 32 | 433 MHz module, GDO0 (transmit data) | |
| 33 | 433 MHz module, GDO2 (receive data) | |
| 25 | 868 MHz module, GDO0 (transmit data) | |
| 26 | 868 MHz module, GDO2 (receive data) | |
| 18, 19, 23 | SPI clock, MISO and MOSI of both radio modules | |
| 5 | Chip select of the 433 MHz module | strapping pin |
| 21 | Chip select of the 868 MHz module | |
| 27 | Relay K1 (transistor Q2) | |
| 14 | Status LED S1 | |
| 15 | Status LED S2 | strapping pin (MTDO) |
| 17 | DMX transmit data (U7, pin D) | |
| 16 | DMX receive data (U7, pin R) | pull-up R17 (10 kΩ); not used by the configuration |
| 4 | DMX driver enable (U7, pins DE and /RE) | pull-down R16 (10 kΩ) |
| 22 | Expansion header J4 pin 3 | free; option for a temperature sensor DS18B20 |
| 36 | Expansion header J4 pin 4 | input only; free |
| 39 | Expansion header J4 pin 5 | input only; free |
| 1, 3 | UART0 of the DevKitC (USB-serial converter) | not connected on the board; log output |
| 0, 12 | not connected on the board | strapping pins |
| 2 | not connected on the board | strapping pin |

Expansion header J4: pin 1 = 3.3 V, pin 2 = GND, pin 3 = GPIO22, pin 4 = GPIO36, pin 5 = GPIO39.

</details>

<a name="changes" id="changes"></a>

<details>
<summary><b>Changes</b></summary>

- December 2026 (loss of Home Assistant): the firmware no longer restarts because of a missing connection. DMX OUT continues to send; after the hold time the fog is switched off and all channels are set to 0. The switch "Fog" is no longer shown as on when its start was blocked; before, a change of the fog density could then switch the fog on without the maximum time. A second check switches off fog that is not limited by the maximum time.
- December 2026 (DMX, infrared): the DMX transmitter uses the component `dmx` of the ESPHome pull request #23521 instead of `dmx512`; the frames now always contain all 512 channels. BREAK 176 µs and MAB 20 µs instead of the minimum values of the standard (ANSI E1.11-2024). At the start of an OTA update the driver is switched off after the last frame. Limit of the infrared send time. This has not been tested on a board of this revision.
- December 2026: the names of the entities, the options of the selectors, the status messages and the comments of the YAML file are in English, and the internal IDs of the configuration have English names. Home Assistant derives the entity IDs from the names of the entities, so the entity IDs change as well. Automations, scripts and dashboards that use the previous entity IDs have to be adapted. After an update from the previous configuration, the board does not take over its stored settings (for example fog density, warm-up time and the names of the IR keys) and the IR codes that were learned on the board. The settings are entered again, and the IR codes are learned again.
- December 2026 (radio): the two radio modules are coordinated (see "Functions") and `output_power` is set explicitly to 10 dBm. The reception range is not changed. This has not been tested on a board; the behaviour of the idle receiver and the first received symbols after the return to receive have to be checked on hardware.
- 31 December 2026 (radio modules): both radio modules are reset as the first action after every start (see "Operation"). Before, the reset followed later in the start, and in the safe mode of ESPHome (for 5 minutes after 10 incomplete starts in a row) it did not take place. The ESP32 drives the data lines GDO0 only while it transmits (`gdo0_pin`). Boards with an earlier firmware should receive this update. The change has not been tested on a board.

</details>

## Sources and licences

| Part | Source | Licence |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), package `esphome` on PyPI | C++ runtime GPLv3, Python code MIT |
| DMX OUT components `dmx` and `uart` | [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork/tree/c3f867583da1f37d1c1bf1ecd1fdf863885e7350), commit `c3f86758` (pull request [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521)) | as ESPHome: C++ runtime GPLv3, Python code MIT |
| DMX library `esp_dmx` 4.2.0 | [KoenBreeman/esp_dmx](https://github.com/KoenBreeman/esp_dmx/tree/v4.2.0), fork of [someweisguy/esp_dmx](https://github.com/someweisguy/esp_dmx) | MIT, licence text in [`LICENSE-esp_dmx`](LICENSE-esp_dmx) |
| ESP-IDF | [espressif/esp-idf](https://github.com/espressif/esp-idf) (version used by ESPHome 2026.12.2: 6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., licence text in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

The firmware images contain these parts in compiled form. Their source code is available at the addresses above; the configuration files in this folder complete the corresponding source.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-ir-rf-controller-dev-v14" id="firmware-für-den-ir-rf-controller-dev-v14"></a>

# Firmware für den IR-RF-Controller Dev V1.4.0

Dieser Ordner enthält eine Kopie der Firmware der Fassung [V1.1.0](../../V1.1.0/firmware/README.md#deutsch): die ESPHome-Konfiguration. Die Fassungen V1.1.0, V1.2.0, V1.3.0, V1.4.0 und V2.0.0 haben dieselbe Pin-Belegung des ESP32 (Vergleich der Netzlisten in den Fertigungsdaten). Die Konfiguration ist deshalb für diese Fassungen gleich. Die Dateinamen und die Projektversion, die Home Assistant anzeigt, beziehen sich auf die V1.1.0.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration ist von der Konfiguration der Fassung [V2.6.0](../../V2.6.0/firmware/README.md#deutsch) abgeleitet und an die Pin-Belegung dieser Fassungen angepasst. Die Konfiguration besteht die Prüfung `esphome config`. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

> **⚠️ Hinweis zur Nebelfunktion:** Frühere Firmware für diese Fassung, veröffentlicht vor dem 23. Dezember 2026, hat eine Lücke. Wurde der Schalter „Fog“ eingeschaltet, während sein Start gesperrt war (Nebelmaschine nicht bereit oder Sender aus), wurde er trotzdem als eingeschaltet angezeigt, und eine Änderung von „Fog density“ konnte dann Nebel ohne die Höchstdauer starten. Die Lücke ist in der Firmware in diesem Ordner geschlossen. Platinen mit der früheren Firmware sollten aktualisiert werden; die aktuelle Firmware ist an der Zahl „DMX hold time without Home Assistant“ zu erkennen. Die Korrektur ist in einer Simulation geprüft, nicht an einer Platine.

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller_v1.1.0_board.yaml` | Alle Funktionen der Platine (Konfiguration für die Fassungen V1.1.0, V1.2.0, V1.3.0, V1.4.0 und V2.0.0), ohne Netzwerkdaten und Schlüssel. Die beiden nächsten Dateien binden sie ein. |
| `ir-rf-controller_v1.1.0.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und die Schlüssel aus `secrets.yaml` |
| `ir-rf-controller_v1.1.0_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel. Sie braucht die Datei `secrets.yaml` nicht. |
| `dmx_haltezeit.yaml` | Paket: Verhalten von DMX OUT ohne Home Assistant, Haltezeit (wird von der Konfiguration eingebunden) |
| `components/cc1101_early_reset/` | Eigene ESPHome-Komponente: Zurücksetzen beider Funkmodule als erste Aktion nach jedem Start |
| `components/ir_tx_limit/` | Eigene ESPHome-Komponente: Begrenzung der IR-Sendezeit |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB (übersetzt aus `ir-rf-controller_v1.1.0_neutral.yaml`) |
| `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbild-Dateien |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Firmware-Abbildern enthalten ist |
| `LICENSE-esp_dmx` | Lizenztext der DMX-Bibliothek esp_dmx (MIT), die in den Firmware-Abbildern enthalten ist |

DMX verwendet die Komponente `dmx` des offenen ESPHome-Pull-Requests [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) mit der Bibliothek [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome lädt beide beim Übersetzen herunter, die Komponente fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Abstimmung der beiden Funkmodule: Während ein Modul sendet, wird der Empfänger des anderen Moduls kurz stillgelegt, damit er keine Codes durch Übersprechen meldet (die zweite Oberwelle von 433,92 MHz liegt bei 867,84 MHz). Sendungen werden nicht verzögert oder verworfen. Beide Module gehen 10 ms nach dem Ende der letzten laufenden Sendung wieder auf Empfang. Die Sendeleistung beider Module ist ausdrücklich auf 10 dBm gesetzt (`output_power`, der bisherige Standardwert und das Maximum der E07-Module); ein kleinerer Wert verringert Reichweite, Kopplung und Oberwellen.
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden. Die Sendezeit ist begrenzt (Abschnitt „Betrieb“).
- DMX: Beispiel mit 13 Kanälen für eine Nebelmaschine (Nebel und zwei LED-Gruppen), mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung und die Entitäten sind ein Beispiel und müssen an das angeschlossene Gerät angepasst werden. Die Kanalbelegung steht im Abschnitt `substitutions` am Anfang der YAML-Datei. Die Anschlüsse DMX IN (J9) und DMX OUT (J10) liegen parallel an einem Baustein (U7). Die Firmware sendet nur.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais) und zwei Status-LEDs. Beide Status-LEDs lassen sich dimmen. Die Betriebs-LED hängt an der Versorgung und lässt sich von der Firmware nicht schalten.
- Bluetooth-Proxy für Home Assistant.

<a name="unterschiede-zur-konfiguration-der-v26" id="unterschiede-zur-konfiguration-der-v26"></a><a name="unterschiede-zur-konfiguration-der-v260" id="unterschiede-zur-konfiguration-der-v260"></a>

<details>
<summary><b>Unterschiede zur Konfiguration der V2.6.0</b></summary>

- GPIO-Belegung dieser Fassungen (Tabelle „Pin-Belegung“ unten).
- Kein DMX IN: Diese Fassungen haben einen DMX-Baustein für beide Anschlüsse. Die Komponente `dmx512_rx` und die Sensoren von DMX IN sind entfernt.
- Keine Messung der 5-V-Versorgung. Diese Fassungen haben dafür keinen Spannungsteiler.
- Der Logger verwendet die UART0: Das Protokoll wird am USB-Anschluss des DevKitC (115200 Baud) und über das Netzwerk ausgegeben. GPIO1 und GPIO3 sind auf diesen Platinen nicht angeschlossen.
- Keine Entität für die Betriebs-LED, weil sich LED1 auf diesen Fassungen nicht schalten lässt.
- Die Option für einen Temperatursensor DS18B20 verwendet J4 Stift 3 (GPIO22).

</details>

## Firmware für die erste Einrichtung

Das fertige Abbild wurde aus `ir-rf-controller_v1.1.0_neutral.yaml` übersetzt. Es enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht. Auf einer Platine wurde es nicht getestet. Solange es installiert ist, gilt:

- Der Einrichtungs-Zugangspunkt „IR-RF-Controller Setup“ hat kein Passwort. Seine Einrichtungsseite nimmt auch eine Firmware-Datei an. Der Zugangspunkt ist beim ersten Start aktiv und später jedes Mal, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte.
- Die Firmware nimmt OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen.

Gleich nachdem die Platine in Home Assistant eingebunden ist, muss diese Firmware durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt. Solange das DevKit auf der Platine steckt, steht das Relais K1 direkt vor diesem Anschluss, und ein USB-Stecker lässt sich nicht einstecken. Für die erste Installation wird das DevKit deshalb aus den Buchsenleisten gezogen und danach wieder gesteckt.

1. Das DevKit wird aus den Buchsenleisten gezogen und über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle, „Install“ spielt die Datei `IR-RF-Controller-Dev_V1.1.0_ESPHome-2026.12.2_factory.bin` auf.
3. Alternativ wird aus `ir-rf-controller_v1.1.0_neutral.yaml` mit ESPHome eine Firmware übersetzt und über USB aufgespielt, zum Beispiel mit `esphome run ir-rf-controller_v1.1.0_neutral.yaml`.
4. Das DevKit wird wieder auf die Platine gesteckt.

## Einrichtung nach dem ersten Start

1. Die Platine öffnet den Zugangspunkt „IR-RF-Controller Setup“. Nach dem Verbinden mit diesem Zugangspunkt öffnet sich die Einrichtungsseite. Dort werden das WLAN ausgewählt und sein Passwort eingegeben.
2. Die Platine speichert diese Daten und verbindet sich mit dem WLAN.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Diese Firmware wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über WLAN aufgespielt (OTA-Update oder Einrichtungsseite des Zugangspunkts).

## Firmware übersetzen

Die Konfiguration braucht ESPHome 2026.12.0 oder neuer. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei wird jeder Wert ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller_v1.1.0.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **DMX-Sender:** Nach jedem Start (Einschalten, Neustart, Absturz, nach einem OTA-Update) ist der DMX-Treiber aus, und nichts gelangt auf die DMX-Leitung an J9 und J10. Der Schalter „DMX OUT transmitter“ schaltet ihn ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle DMX-Kanäle auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Treiber aus.
- **Anschlüsse J9 und J10:** Beide XLR-Anschlüsse liegen parallel am selben Baustein. „DMX OUT transmitter“ darf nur eingeschaltet werden, wenn kein anderes Gerät auf dieser DMX-Leitung sendet, weil sonst beide Treiber gegeneinander arbeiten. Der Jumper JP1 schaltet den Abschlusswiderstand R18 (120 Ω) zwischen DMX A und DMX B. Er wird nur gesetzt, wenn die Platine am Ende der DMX-Leitung liegt.
- **Nebel über DMX:** Steht die Auswahl „Fog mode“ auf DMX, ist der Schalter „Fog“ gesperrt, solange „DMX OUT transmitter“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT transmitter“ einschalten, nach jedem Neustart der Platine erneut.
- **Ausfall der Verbindung:** Fällt die Verbindung zu Home Assistant aus, sendet DMX OUT die letzten Werte weiter, solange „DMX OUT transmitter“ eingeschaltet ist. Die Firmware startet wegen einer fehlenden Verbindung nicht neu. Nach 15 Minuten ohne Home Assistant werden alle Kanäle von DMX OUT auf 0 gesetzt; „DMX OUT transmitter“ bleibt eingeschaltet, und der Wert 0 wird gesendet. Die Zeit wird mit der Zahl „DMX hold time without Home Assistant“ eingestellt (0 bis 1440 Minuten, auf der Platine gespeichert); bei 0 bleiben die letzten Werte ohne Zeitgrenze stehen. Die Substitution `dmx_hold_min` legt den Wert für die erste Installation fest. Verbindet sich Home Assistant wieder, lässt sich die Platine sofort und ohne Neustart bedienen. War die Zeit abgelaufen, werden die Lichter der Nebelmaschine als ausgeschaltet angezeigt; die vorherigen Werte werden nicht wiederhergestellt. Es zählt nur eine Verbindung von Home Assistant, eine Protokollverbindung von ESPHome nicht. Reißt die Verbindung ab, ohne beendet zu werden (zum Beispiel bei einem Stromausfall des Home-Assistant-Rechners), erkennt die Platine das nach höchstens etwa 2,5 Minuten, und die Zeit beginnt dann. Die kurzen Pausen des Stromwächters bleiben. Nach einem Start ohne Home Assistant ist „DMX OUT transmitter“ aus wie nach jedem Start. Die Status-LED S1 blinkt, solange Home Assistant nicht verbunden ist. **Nebel:** Jeder Nebel wird durch „Fog maximum duration DMX“ begrenzt (1 bis 120 Sekunden, Voreinstellung 10 Sekunden). Die Begrenzung läuft auf der Platine und gilt auch ohne Home Assistant; sie hat Vorrang vor der Haltezeit. Zusätzlich prüft die Firmware jede Sekunde, dass Nebel nur gesendet wird, solange diese Begrenzung läuft. Nach Ablauf der Haltezeit wird der Schalter „Fog“ ausgeschaltet, die Lichteffekte werden auf „Off“ und die Effektgeschwindigkeiten auf 0 gesetzt. Durch die Rückkehr von Home Assistant wird der Nebel nie wieder eingeschaltet. Der Taster auf der Platine löst auch ohne Home Assistant weiterhin einen Nebelstoß aus, unter den üblichen Bedingungen. Dieses Verhalten wurde noch nicht an Hardware getestet.
- **OTA-Update:** Zu Beginn eines OTA-Updates über ESPHome oder Home Assistant schaltet die Firmware den Nebel aus, sendet noch einen DMX-Rahmen mit ausgeschaltetem Nebel, schaltet den Treiber aus und danach den Schalter „DMX OUT transmitter“. Während der Übertragung werden keine DMX-Rahmen gesendet. Ein Firmware-Upload über die Einrichtungsseite des Zugangspunkts enthält diesen Schritt nicht.
- <a name="funkmodule-nach-einem-neustart" id="funkmodule-nach-einem-neustart"></a>**Funkmodule nach einem Neustart:**
  - Aus den Datenblättern und der Schaltung abgeleitet: Ein CC1101-Modul behält seinen Zustand, wenn der ESP32 neu startet. Startet der ESP32 neu, während ein Modul sendet (zum Beispiel Reset-Taster oder kurzer Einbruch der Versorgung), bleibt das Modul im Sendebetrieb. Die Platine hat an den Datenleitungen GDO0 der Module keine Pull-down-Widerstände, deshalb kann das Modul dann einen Dauerträger senden, bis es zurückgesetzt wird.
  - Funktion der Firmware: Sie setzt beide Module als erste Aktion nach jedem Start zurück, auch im abgesicherten Modus von ESPHome, und schaltet an den Datenleitungen die internen Pull-down-Widerstände des ESP32 ein, bis die Funkmodule eingerichtet sind. Fehlt ein Modul oder ist es defekt, endet diese Aktion nach höchstens etwa 10 ms je Modul, und der Start geht weiter. Vor jedem regulären Neustart schaltet die Firmware beide Module in den Ruhezustand.
  - Geschätzt: Bis zu dieser ersten Aktion bleibt ein Träger etwa eine Sekunde lang möglich.
  - Download-Modus: Es läuft keine Firmware, und die Module werden nicht zurückgesetzt. Wurde der Download-Modus während einer Sendung gestartet, endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. Verhindern würde ihn nur ein Pull-down-Widerstand an jeder Datenleitung.
  - Datenleitungen beim Empfang: Ein CC1101-Modul gibt die empfangenen Daten ebenfalls an GDO0 aus. Die Firmware treibt jede Datenleitung deshalb nur, während sie sendet (Option `gdo0_pin` der ESPHome-Komponente `cc1101`, dafür ist ESPHome 2026.12.0 oder neuer nötig). In früheren Fassungen dieser Konfiguration trieb der ESP32 die Leitungen auch beim Empfang, so dass beide Ausgänge gegeneinander arbeiteten. Das ist aus dem Datenblatt und dem Quelltext von ESPHome abgeleitet und an dieser Platine nicht gemessen.
  - Geprüft: der Ablauf des Zurücksetzens mit nachgebildeten Modulen am Computer. An einer Platine gemessen: bisher nichts.
- **Protokoll:** Das Protokoll wird über das Netzwerk (ESPHome, Home Assistant) und am USB-Anschluss des DevKitC (115200 Baud) ausgegeben. Der USB-Anschluss ist nur nutzbar, solange das DevKit nicht auf der Platine steckt, weil das Relais K1 davor steht.
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3 (GPIO22). Dafür wird ein Widerstand mit 4,7 kΩ zwischen J4 Stift 3 und J4 Stift 1 (3,3 V) benötigt oder ein Sensormodul mit diesem Widerstand. In der Konfiguration ist die Option nicht aktiv.
- **DMX-Baustein ISO3082 (V1.1.0 bis V1.4.0):** Laut Datenblatt ist er für 200 kbit/s ausgelegt. DMX512 verwendet 250 kbit/s (siehe die [bekannten Fehler dieser Fassung](../README.md#bekannte-fehler)). Die V2.0.0 verwendet den ISO3088.
- **Buchse J7 auf der V1.1.0 bis V1.4.0:** Die Konfiguration betreibt den Infrarot-Sender mit einem Tastverhältnis von 50 %. Mit einem externen Sender an J7 wird R7 beim Senden über seine Belastbarkeit von 0,1 W hinaus belastet: etwa 0,30 W auf der V1.1.0 (22 Ω) und etwa 0,12 W auf der V1.2.0 bis V1.4.0 (56 Ω). Auf der V1.2.0 bis V1.4.0 wird `carrier_duty_percent` von `ir_tx` in der YAML-Datei auf 25 % gestellt, wenn an J7 ein externer Sender steckt (etwa 0,06 W). Auf der V1.1.0 reichen 25 % nicht (etwa 0,15 W). Dort wird J7 nur für kurze Sendungen verwendet, oder R7 wird durch einen Widerstand mit 56 Ω, Bauform 0603, 0,25 W ersetzt (zum Beispiel Panasonic ERJ-PA3F56R0V wie ab V2.0.0). Der Kommentar in der YAML-Datei beschreibt das.
- **IR-Sendezeit:** Die Firmware begrenzt den Infrarotsender auf 30 s in jeweils 60 s und auf 60 s in jeweils 10 Minuten. Dauersenden würde die Platine im geschlossenen Gehäuse zu warm werden lassen. Gezählt wird die Länge eines Codes mit Pausen und Wiederholungen, gleich ob er aus den Speicherplätzen oder aus Home Assistant kommt. Ein üblicher Fernbedienungscode dauert 0,05 bis 0,15 s. Ein Code, der eine Grenze überschreiten würde, wird nicht gesendet; das Protokoll zeigt eine Warnung, und „IR send limit“ ist eine Minute lang an. Nach einem Neustart beginnen die Zähler bei 0.
- **Warnung beim Übersetzen:** ESPHome zeigt „dmx: transmitter mode without rts_pin“. Sie trifft hier nicht zu, weil der Schalter „DMX OUT transmitter“ die Richtung steuert.
- Die Namen der Entitäten sind englisch (Abschnitt „Änderungen“).

<a name="pin-belegung" id="pin-belegung"></a>

<details>
<summary><b>Pin-Belegung</b></summary>

Aus den Netzlisten in den Fertigungsdaten der Fassungen V1.1.0, V1.2.0, V1.3.0 und V2.0.0 übernommen. Die V1.4.0 hat dieselben Bauteile an denselben Stellen wie die V1.3.0.

| GPIO | Funktion | Hinweis |
|---|---|---|
| 34 | Taster SW1, gedrückt = low | nur Eingang; Pull-up R13 (10 kΩ) und C13 (100 nF) auf der Platine |
| 35 | Infrarot-Empfänger U5 (TSOP4838) | nur Eingang |
| 13 | Infrarot-Sender (Transistor Q1) | |
| 32 | Funkmodul 433 MHz, GDO0 (Sendedaten) | |
| 33 | Funkmodul 433 MHz, GDO2 (Empfangsdaten) | |
| 25 | Funkmodul 868 MHz, GDO0 (Sendedaten) | |
| 26 | Funkmodul 868 MHz, GDO2 (Empfangsdaten) | |
| 18, 19, 23 | SPI-Takt, MISO und MOSI beider Funkmodule | |
| 5 | Chip-Select des Funkmoduls 433 MHz | Strapping-Pin |
| 21 | Chip-Select des Funkmoduls 868 MHz | |
| 27 | Relais K1 (Transistor Q2) | |
| 14 | Status-LED S1 | |
| 15 | Status-LED S2 | Strapping-Pin (MTDO) |
| 17 | DMX-Sendedaten (U7, Pin D) | |
| 16 | DMX-Empfangsdaten (U7, Pin R) | Pull-up R17 (10 kΩ); von der Konfiguration nicht verwendet |
| 4 | DMX-Treiberfreigabe (U7, Pins DE und /RE) | Pull-down R16 (10 kΩ) |
| 22 | Erweiterungsanschluss J4 Stift 3 | frei; Option für einen Temperatursensor DS18B20 |
| 36 | Erweiterungsanschluss J4 Stift 4 | nur Eingang; frei |
| 39 | Erweiterungsanschluss J4 Stift 5 | nur Eingang; frei |
| 1, 3 | UART0 des DevKitC (USB-Seriell-Wandler) | auf der Platine nicht angeschlossen; Ausgabe des Protokolls |
| 0, 12 | auf der Platine nicht angeschlossen | Strapping-Pins |
| 2 | auf der Platine nicht angeschlossen | Strapping-Pin |

Erweiterungsanschluss J4: Stift 1 = 3,3 V, Stift 2 = GND, Stift 3 = GPIO22, Stift 4 = GPIO36, Stift 5 = GPIO39.

</details>

<a name="änderungen" id="änderungen"></a>

<details>
<summary><b>Änderungen</b></summary>

- Dezember 2026 (Ausfall von Home Assistant): Die Firmware startet wegen einer fehlenden Verbindung nicht mehr neu. DMX OUT sendet weiter; nach der Haltezeit wird der Nebel ausgeschaltet, und alle Kanäle werden auf 0 gesetzt. Der Schalter „Fog“ wird nicht mehr als eingeschaltet angezeigt, wenn sein Start gesperrt war; vorher konnte eine Änderung der Nebeldichte den Nebel dann ohne Höchstdauer einschalten. Eine zweite Prüfung schaltet Nebel aus, der nicht durch die Höchstdauer begrenzt ist.
- Dezember 2026 (DMX, Infrarot): Der DMX-Sender verwendet die Komponente `dmx` des ESPHome-Pull-Requests #23521 statt `dmx512`; die Rahmen enthalten jetzt immer alle 512 Kanäle. BREAK 176 µs und MAB 20 µs statt der Mindestwerte der Norm (ANSI E1.11-2024). Zu Beginn eines OTA-Updates wird der Treiber nach dem letzten Rahmen abgeschaltet. Begrenzung der IR-Sendezeit. Auf einer Platine dieser Fassung wurde das nicht getestet.
- Dezember 2026: Die Namen der Entitäten, die Optionen der Auswahlfelder, die Statusmeldungen und die Kommentare der YAML-Datei sind englisch, und die internen IDs der Konfiguration haben englische Namen. Home Assistant bildet die Entity-IDs aus den Namen der Entitäten, deshalb ändern sich auch die Entity-IDs. Automationen, Skripte und Dashboards, die die bisherigen Entity-IDs verwenden, müssen angepasst werden. Nach einem Update von der bisherigen Konfiguration übernimmt die Platine ihre gespeicherten Einstellungen (zum Beispiel Nebeldichte, Aufheizzeit und die Namen der IR-Tasten) und die auf der Platine angelernten IR-Codes nicht. Die Einstellungen werden neu eingegeben, und die IR-Codes werden neu angelernt.
- Dezember 2026 (Funk): Die beiden Funkmodule werden abgestimmt (siehe „Funktionen“), und `output_power` ist ausdrücklich auf 10 dBm gesetzt. Die Empfangsreichweite ändert sich nicht. Das ist auf einer Platine nicht erprobt; das Verhalten des ruhenden Empfängers und die ersten empfangenen Symbole nach der Rückkehr in den Empfang müssen an der Hardware geprüft werden.
- 31.12.2026 (Funkmodule): Beide Funkmodule werden als erste Aktion nach jedem Start zurückgesetzt (siehe „Betrieb“). Vorher geschah das erst später im Startvorgang, und im abgesicherten Modus von ESPHome (5 Minuten lang nach 10 unvollständigen Starts in Folge) gar nicht. Der ESP32 treibt die Datenleitungen GDO0 nur noch, während er sendet (`gdo0_pin`). Platinen mit einer früheren Firmware sollten diese Aktualisierung erhalten. Die Änderung ist auf keiner Platine erprobt.

</details>

## Quellen und Lizenzen

| Teil | Quelle | Lizenz |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), Paket `esphome` auf PyPI | C++-Laufzeit GPLv3, Python-Code MIT |
| DMX-OUT-Komponenten `dmx` und `uart` | [KoenBreeman/ESPHome_fork](https://github.com/KoenBreeman/ESPHome_fork/tree/c3f867583da1f37d1c1bf1ecd1fdf863885e7350), Commit `c3f86758` (Pull Request [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521)) | wie ESPHome: C++-Laufzeit GPLv3, Python-Code MIT |
| DMX-Bibliothek `esp_dmx` 4.2.0 | [KoenBreeman/esp_dmx](https://github.com/KoenBreeman/esp_dmx/tree/v4.2.0), Fork von [someweisguy/esp_dmx](https://github.com/someweisguy/esp_dmx) | MIT, Lizenztext in [`LICENSE-esp_dmx`](LICENSE-esp_dmx) |
| ESP-IDF | [espressif/esp-idf](https://github.com/espressif/esp-idf) (von ESPHome 2026.12.2 verwendete Version: 6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., Lizenztext in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

Die Firmware-Abbilder enthalten diese Teile in übersetzter Form. Ihr Quelltext ist unter den obigen Adressen verfügbar; die Konfigurationsdateien in diesem Ordner ergänzen den zugehörigen Quelltext.

</details>
