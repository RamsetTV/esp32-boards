# Firmware for Multi-Controller Pro V3.1.6

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision Pro V3.1.6. It is the configuration of [V3.1.5](../../V3.1.5/firmware/README.md) with changes for the new infrared circuit of this revision: duty cycle, send time and control of the current limiter (section [Changes](#changes)). The configuration is based on the configuration of [V3.0.0](../../V3.0.0/firmware/README.md). Two pins differ from V3.0.0: GPIO8 measures the driver current of DMX OUT, and GPIO3 supplies the LEDs of the LAN socket.

**Status:** this revision has the status design. The configuration passes the check `esphome config`. The ready-made image was compiled with ESPHome 2026.12.2. It has not been run on this board revision.

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `multi-controller-pro_v3.1.6_board.yaml` | All functions of the board (configuration of this revision), without network data and keys. It is included by the next two files. |
| `multi-controller-pro_v3.1.6.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `multi-controller-pro_v3.1.6_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys. It does not need the file `secrets.yaml`. |
| `dmx_stromwaechter.yaml` | Package: current guard of DMX OUT (included by the configuration) |
| `wlan_sicherheitsnetz.yaml` | Package: thermal safety net for the Wi-Fi transmit power (included by the configuration) |
| `dmx_haltezeit.yaml` | Package: behaviour of DMX OUT without Home Assistant, hold time (included by the configuration) |
| `dmx_startnull.yaml` | Package: value 0 on DMX OUT after a restart (included by the configuration) |
| `components/cc1101_early_reset/` | Own ESPHome component: reset of both radio modules as the first action after every start |
| `components/dmx512_rx/` | Own ESPHome component for DMX IN (receive only) |
| `components/ir_tx_limit/` | Own ESPHome component: limit of the infrared send time and control of the current limiter |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB (compiled from `multi-controller-pro_v3.1.6_neutral.yaml`) |
| `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |
| `LICENSE-esp_dmx` | Licence text of the DMX library esp_dmx (MIT), which is contained in the firmware images |

DMX OUT uses the component `dmx` of the open ESPHome pull request [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) with the library [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome downloads both during the compilation, the component fixed to one commit (entry `external_components` in the YAML file).

## Functions

- Network connection through LAN (W5500). Wi-Fi is used only while the LAN has no connection.
- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Coordination of the two radio modules: while one module transmits, the receiver of the other module is briefly set to idle, so that it reports no codes caused by crosstalk (the second harmonic of 433.92 MHz is 867.84 MHz). Transmissions are not delayed or dropped. Both modules return to receive 10 ms after the last running transmission has ended. The transmit power of both modules is set explicitly to 10 dBm (`output_power`, the previous default and the maximum of the E07 modules); a lower value reduces the range, the coupling and the harmonics.
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board. The send time is limited (section "Operation").
- DMX OUT: Example with 13 channels for a fog machine (fog and two LED groups), with warm-up lock, fog burst and automatic switch-off after a maximum time. The channel assignment and the entities are an example and have to be adapted to the connected device. The channel assignment is set in the section `substitutions` at the top of the YAML file.
- DMX IN: receive only.
- Relay, push button (short press: fog burst; press of 1 to 5 seconds: relay), power LED and two status LEDs. All three LEDs can be dimmed.
- Bluetooth proxy for Home Assistant.

## Firmware for the first setup

The ready-made image was compiled from `multi-controller-pro_v3.1.6_neutral.yaml`. It contains no network data and no encryption key. It is intended only for the first setup. It has not been tested on a board. As long as it is installed, the firmware accepts OTA updates without a key. Every device in the local network can install a different firmware. Right after the board has been added to Home Assistant, this firmware must be replaced with a custom configuration that has its own key (section "Compiling the firmware").

## First installation

The firmware is installed through the USB-C port of the board.

1. The board is connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port, "Install" installs the file `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_factory.bin`.
3. Alternatively a firmware is compiled from `multi-controller-pro_v3.1.6_neutral.yaml` with ESPHome and installed through USB, for example with `esphome run multi-controller-pro_v3.1.6_neutral.yaml`.

### Download mode

The download mode is needed only if esptool cannot connect over USB. Normally esptool switches the ESP32-S3 into download mode by itself through the built-in USB interface of the chip (USB-Serial/JTAG). This procedure is derived from the circuit and not yet tested on a board.

1. The BOOT button SW2 is held while the board is switched on. The ESP32-S3 then starts in download mode.
2. The BOOT button SW2 is released.

## Setup after the first start

1. The board connects to the LAN through the RJ45 socket and gets its address by DHCP.
2. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
3. This firmware is replaced with a custom configuration (section "Compiling the firmware").

## Update

Later updates are installed over the network (OTA update).

## Compiling the firmware

The configuration needs ESPHome 2026.12.0 or newer. The ready-made image was compiled with ESPHome 2026.12.2.

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. Every value in this file is replaced: name and password of the Wi-Fi network, password of the setup access point (at least 8 characters) and encryption key of the API. The file `secrets.yaml` is not published.
3. The file `multi-controller-pro_v3.1.6.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX OUT transmitter:** if the transmitter of DMX OUT was off before a start, it stays off, and nothing reaches the DMX line at J10. If it was on when the board restarted (crash, watchdog, supply dip, OTA update), the firmware sends the value 0 on all channels before Wi-Fi and Bluetooth start. "DMX OUT transmitter" is on for 10 seconds and then switches off; the previous values are not restored. Before that the firmware listens on the line (0.1 seconds after a crash, 1.3 seconds after switching on or a supply dip). If it recognises another DMX transmitter there, for example a console with SW3 in the position THRU, the driver stays off. In the 0.1 seconds after a crash a transmitter with a very low frame rate can be missed. The state is stored in flash each time the transmitter is switched on or off. An automation that needs the transmitter has to switch it on again after these 10 seconds. The substitution `dmx_start_zero_s` sets the time. I have checked this in a simulation, not on hardware. Nothing is sent while the board has no supply, while the firmware hangs (the watchdog restarts it after 5 seconds) and during the first moment of the start. A fog machine that holds the last values continues during this time. I therefore recommend the setting "off" (blackout) for the loss of the DMX signal on the fog machine, if it has one, and a way to disconnect it from the mains that does not depend on this board. The switch "DMX OUT transmitter" switches the transmitter on. When the switch is turned off, the firmware switches the fog off, sets all DMX OUT channels to 0, sends these values for 0.2 seconds and then switches the transmitter off.
- **Switch SW3 in position THRU:** there is no hardware lock, and the firmware cannot read the position of the switch. "DMX OUT transmitter" may be switched on only when SW3 is in position TERM. In position THRU the transmitter must stay off, because both transceivers are then connected to the same line.
- **Fog over DMX:** with the selector "Fog mode" in position DMX, the switch "Fog" is blocked while "DMX OUT transmitter" is off, and the log shows a warning. An automation that starts fog over DMX therefore has to switch "DMX OUT transmitter" on first, again after every restart of the board.
- **Loss of the connection:** when the connection to Home Assistant is lost, DMX OUT continues to send the last values, as long as "DMX OUT transmitter" is on. The firmware does not restart because of a missing connection. After 15 minutes without Home Assistant all DMX OUT channels are set to 0; "DMX OUT transmitter" stays on and the value 0 is sent. The time is set with the number "DMX hold time without Home Assistant" (0 to 1440 minutes, stored on the board); with 0 the last values are kept without a time limit. The substitution `dmx_hold_min` sets the value for the first installation. When Home Assistant connects again, the board can be operated at once and without a restart. If the time had expired, the lights of the fog machine are shown as off; the previous values are not restored. Only a connection of Home Assistant counts, a log connection of ESPHome does not. If the connection breaks without being closed (for example power failure of the Home Assistant computer), the board detects this after about 2.5 minutes at most, and the time starts then. The short pauses of the current guard remain. DMX IN is not affected. After a start without Home Assistant "DMX OUT transmitter" is off; the only exception is the 10 seconds with the value 0 after a restart while sending. The status LED S1 blinks while Home Assistant is not connected. **Fog:** every fog is limited by "Fog maximum duration DMX" (1 to 120 seconds, default 10 seconds). The limit runs on the board and also applies without Home Assistant; it has priority over the hold time. In addition, the firmware checks every second that fog is sent only while this limit is running. When the hold time has expired, the switch "Fog" is switched off, the light effects are set to "Off" and the effect speeds to 0. The fog is never switched on again by the return of Home Assistant. The push button on the board still starts a fog burst without Home Assistant, under the usual conditions. This behaviour has not been tested on hardware.
- **OTA update:** at the start of an OTA update the firmware switches the fog off, sends five more DMX frames with the value 0 on all channels, switches the driver off and then the switch "DMX OUT transmitter". During the transfer no DMX frames are sent and the current is not measured.
- <a name="radio-modules-after-a-restart" id="radio-modules-after-a-restart"></a>**Radio modules after a restart:**
  - Derived from the datasheets and the circuit: a CC1101 module keeps its state when the ESP32 restarts. If the ESP32 restarts while a module transmits (for example reset button or short dip of the supply), the module stays in transmit mode. After a hardware reset the pull-down resistors R85 and R86 of the board then hold the data lines GDO0 low, so that no carrier is sent. After a software restart or a crash, the ESP32-S3 can keep the state of its pins until the firmware sets them again, and a carrier is possible for that time if a module was transmitting; if the firmware hangs, for up to 5 seconds until the watchdog restarts the ESP32-S3. This has not been measured.
  - Function of the firmware: it resets both modules as the first action after every start, also in the safe mode of ESPHome, and switches on the internal pull-down resistors of the ESP32 at the data lines until the radio modules are set up. If a module is missing or defective, this action ends after at most about 10 ms per module, and the start continues. Before every regular restart the firmware switches both modules to idle.
  - Download mode: no firmware runs, and the modules are not reset. R85 and R86 hold the data lines low there as well. This is derived from the datasheet and the circuit and has not been measured.
  - Data lines during reception: a CC1101 module puts the received data on GDO0 as well. The firmware therefore drives each data line only while it transmits (option `gdo0_pin` of the ESPHome component `cc1101`, which needs ESPHome 2026.12.0 or newer). In earlier versions of this configuration the ESP32 also drove the lines during reception, so that both outputs worked against each other. This is derived from the datasheet and the source code of ESPHome and has not been measured on this board.
  - Tested: the reset sequence with simulated modules on a computer. Measured on a board: nothing so far.
- **Log:** the log is output through the USB-C port and through the network (ESPHome, Home Assistant). J4 pin 3 is connected to GPIO43 (TXD0). At every start the boot ROM writes its messages there (115200 baud). A device on J4 pin 3 must ignore these characters.
- **UART at J4:** the configuration sets up UART0 at J4 (TX GPIO43, RX GPIO44, 115200 baud) as the entry `j4_uart` for extensions. DMX OUT uses UART1 and DMX IN uses UART2.
- **Temperature sensor at J4 (option):** the YAML file contains a commented-out option for a temperature sensor DS18B20 at J4 pin 3. It is not active in the configuration.
- **DMX IN:** the received values are only reported as sensors ("DMX IN Signal", "DMX IN channel 1", frames per second, number of channels). They are not passed on to DMX OUT and do not switch any output. On the ESP32-S3 the component checks the start of a frame only by the level of the receive line. A frame that is not delimited correctly can therefore show wrong values in the sensors.
- **Infrared send time:** at most 9 s within any 60 s and 60 s within any 10 minutes. Continuous transmission would overheat the infrared LEDs in the closed enclosure. The length of a code counts with its pauses and repeats, no matter whether it comes from the memory slots or from Home Assistant. A usual remote control code takes 0.05 to 0.15 s. A code that would exceed a limit is not sent; the log shows a warning, and "IR send limit" is on for one minute. After a restart the first code is possible after about one minute.
- **Current limiter of the infrared LEDs:** U18 is switched on only while a code is sent. If it reports a fault, "IR output fault" is on and the next code is possible after 30 s. After the fourth fault in a row the output stays off until the next restart ("IR output off").
- **Duty cycle of the infrared carrier:** 26 %. Do not raise the value: from about 30 % on, the current limiter can switch the infrared LEDs off. Codes without a carrier and codes with a carrier below 30 kHz are not sent.
- **Warning during the compilation:** ESPHome shows "dmx: transmitter mode without rts_pin". It does not apply here, because the switch "DMX OUT transmitter" controls the direction.
- **Current guard of DMX OUT:** the current of the DMX OUT driver is measured at the shunt R_S1 / R_S2 (0.5 Ω) on GPIO8. Above 85 mA of extra current the firmware switches the transmitter off, reports "DMX OUT bus fault", switches the fog off and tries again every 30 seconds. After the start, and again every 10 minutes of continuous transmitting, the firmware pauses the transmitter for about 100 to 120 ms and measures the idle value.
- **LAN and Wi-Fi:** Wi-Fi is switched off as soon as the LAN is connected and switched on again when the LAN connection is lost. Without a stored Wi-Fi network the board then opens the access point "Multi-Controller Pro Setup". At a chip temperature of 81 °C and above the firmware lowers the Wi-Fi transmit power step by step.
- **LEDs of the LAN socket:** GPIO3 supplies both LEDs of the socket J12. The light "LAN LEDs" sets their brightness; it is on after the first start.
- The names of the entities are in English (section [Changes](#changes)).

<a name="pin-assignment-and-notes" id="pin-assignment-and-notes"></a>

<details>
<summary><b>Pin assignment and notes</b></summary>

The pin assignment is in the table [Pin assignment](../README.md#pin-assignment-esp32-s3) on the page of the revision. The notes in the section [Notes for the firmware](../README.md#notes-for-the-firmware) apply to this configuration.

</details>

<a name="changes" id="changes"></a>

<details>
<summary><b>Changes</b></summary>

- Compared with [V3.1.0](../../V3.1.0/firmware/README.md): current guard of DMX OUT on GPIO8, output for the LEDs of the LAN socket on GPIO3, Wi-Fi while the LAN has no connection, thermal safety net for the Wi-Fi transmit power.
- December 2026 (loss of Home Assistant): the firmware no longer restarts because of a missing connection. DMX OUT continues to send; after the hold time the fog is switched off and all channels are set to 0. The switch "Fog" is no longer shown as on when its start was blocked; before, a change of the fog density could then switch the fog on without the maximum time. A second check switches off fog that is not limited by the maximum time.
- December 2026 (restart while sending): if the board restarts while DMX OUT is sending, it sends the value 0 for 10 seconds and then switches the transmitter off. Before, the line stayed silent after a crash, and a device that holds the last values could continue to fog. At the start of an OTA update five frames with the value 0 are sent instead of one. Not tested on hardware.
- December 2026 (DMX, infrared): the DMX transmitter uses the component `dmx` of the ESPHome pull request #23521 instead of `dmx512`; the frames now always contain all 512 channels. BREAK 176 µs and MAB 20 µs instead of the minimum values of the standard (ANSI E1.11-2024). DMX IN reports a lost signal after 1.5 s instead of 1 s. At the start of an OTA update the driver is switched off after the last frame. Limit of the infrared send time. This has not been tested on a board of this revision.
- December 2026: the names of the entities, the options of the selectors, the status messages and the comments of the YAML file are in English, and the internal IDs of the configuration have English names. Home Assistant derives the entity IDs from the names of the entities, so the entity IDs change as well. Automations, scripts and dashboards that use the previous entity IDs have to be adapted. After an update from the previous configuration, the board does not take over its stored settings (for example fog density, warm-up time and the names of the IR keys) and the IR codes that were learned on the board. The settings are entered again, and the IR codes are learned again.
- December 2026 (radio): the two radio modules are coordinated (see "Functions") and `output_power` is set explicitly to 10 dBm. The reception range is not changed. This has not been tested on a board; the behaviour of the idle receiver and the first received symbols after the return to receive have to be checked on hardware.
- 2026-12-27 (infrared): the duty cycle of the infrared carrier is 33 % instead of 50 %. With 50 %, the pulse current of the infrared LEDs would exceed the limits of their datasheets in the worst case. Range and current have not been measured on a board.
- 31 December 2026 (radio modules): both radio modules are reset as the first action after every start (see "Operation"). Before, the reset followed later in the start, and in the safe mode of ESPHome (for 5 minutes after 10 incomplete starts in a row) it did not take place. The ESP32 drives the data lines GDO0 only while it transmits (`gdo0_pin`). Boards with an earlier firmware should receive this update. The change has not been tested on a board.
- V3.1.6 (infrared): duty cycle 26 % instead of 33 %, send time at most 9 s instead of 30 s within any 60 s. The current limiter U18 is switched on through GPIO46 only while a code is sent, and GPIO45 reads its fault output. "IR output fault" and "IR output off" are new. The change has not been tested on a board.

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

# Firmware für den Multi-Controller Pro V3.1.6

Dieser Ordner enthält die ESPHome-Konfiguration für die Fassung Pro V3.1.6. Es ist die Konfiguration der [V3.1.5](../../V3.1.5/firmware/README.md#deutsch) mit Änderungen für die neue Infrarotschaltung dieser Fassung: Tastverhältnis, Sendezeit und Steuerung des Strombegrenzers (Abschnitt „Änderungen“). Die Konfiguration baut auf der Konfiguration der [V3.0.0](../../V3.0.0/firmware/README.md#deutsch) auf. Zwei Pins unterscheiden sich von der V3.0.0: GPIO8 misst den Treiberstrom von DMX OUT, und GPIO3 versorgt die LEDs der LAN-Buchse.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration besteht die Prüfung `esphome config`. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt. Auf dieser Fassung der Platine wurde sie noch nicht betrieben.

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `multi-controller-pro_v3.1.6_board.yaml` | Alle Funktionen der Platine (Konfiguration dieser Fassung), ohne Netzwerkdaten und Schlüssel. Die beiden nächsten Dateien binden sie ein. |
| `multi-controller-pro_v3.1.6.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und die Schlüssel aus `secrets.yaml` |
| `multi-controller-pro_v3.1.6_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel. Sie braucht die Datei `secrets.yaml` nicht. |
| `dmx_stromwaechter.yaml` | Paket: Stromwächter von DMX OUT (wird von der Konfiguration eingebunden) |
| `wlan_sicherheitsnetz.yaml` | Paket: thermisches Sicherheitsnetz für die WLAN-Sendeleistung (wird von der Konfiguration eingebunden) |
| `dmx_haltezeit.yaml` | Paket: Verhalten von DMX OUT ohne Home Assistant, Haltezeit (wird von der Konfiguration eingebunden) |
| `dmx_startnull.yaml` | Paket: Wert 0 an DMX OUT nach einem Neustart (wird von der Konfiguration eingebunden) |
| `components/cc1101_early_reset/` | Eigene ESPHome-Komponente: Zurücksetzen beider Funkmodule als erste Aktion nach jedem Start |
| `components/dmx512_rx/` | Eigene ESPHome-Komponente für DMX IN (nur Empfang) |
| `components/ir_tx_limit/` | Eigene ESPHome-Komponente: Begrenzung der IR-Sendezeit und Steuerung des Strombegrenzers |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB (übersetzt aus `multi-controller-pro_v3.1.6_neutral.yaml`) |
| `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbild-Dateien |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Firmware-Abbildern enthalten ist |
| `LICENSE-esp_dmx` | Lizenztext der DMX-Bibliothek esp_dmx (MIT), die in den Firmware-Abbildern enthalten ist |

DMX OUT verwendet die Komponente `dmx` des offenen ESPHome-Pull-Requests [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) mit der Bibliothek [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome lädt beide beim Übersetzen herunter, die Komponente fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Netzwerkverbindung über LAN (W5500). WLAN wird nur verwendet, solange das LAN keine Verbindung hat.
- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Abstimmung der beiden Funkmodule: Während ein Modul sendet, wird der Empfänger des anderen Moduls kurz stillgelegt, damit er keine Codes durch Übersprechen meldet (die zweite Oberwelle von 433,92 MHz liegt bei 867,84 MHz). Sendungen werden nicht verzögert oder verworfen. Beide Module gehen 10 ms nach dem Ende der letzten laufenden Sendung wieder auf Empfang. Die Sendeleistung beider Module ist ausdrücklich auf 10 dBm gesetzt (`output_power`, der bisherige Standardwert und das Maximum der E07-Module); ein kleinerer Wert verringert Reichweite, Kopplung und Oberwellen.
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden. Die Sendezeit ist begrenzt (Abschnitt „Betrieb“).
- DMX OUT: Beispiel mit 13 Kanälen für eine Nebelmaschine (Nebel und zwei LED-Gruppen), mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung und die Entitäten sind ein Beispiel und müssen an das angeschlossene Gerät angepasst werden. Die Kanalbelegung steht im Abschnitt `substitutions` am Anfang der YAML-Datei.
- DMX IN: nur Empfang.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais), Betriebs-LED und zwei Status-LEDs. Alle drei LEDs lassen sich dimmen.
- Bluetooth-Proxy für Home Assistant.

## Firmware für die erste Einrichtung

Das fertige Abbild wurde aus `multi-controller-pro_v3.1.6_neutral.yaml` übersetzt. Es enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht. Auf einer Platine wurde es nicht getestet. Solange es installiert ist, nimmt die Firmware OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen. Gleich nachdem die Platine in Home Assistant eingebunden ist, muss diese Firmware durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“).

## Erste Installation

Die Firmware wird über den USB-C-Anschluss der Platine aufgespielt.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle, „Install“ spielt die Datei `Multi-Controller-Pro_V3.1.6_ESPHome-2026.12.2_factory.bin` auf.
3. Alternativ wird aus `multi-controller-pro_v3.1.6_neutral.yaml` mit ESPHome eine Firmware übersetzt und über USB aufgespielt, zum Beispiel mit `esphome run multi-controller-pro_v3.1.6_neutral.yaml`.

### Download-Modus

Der Download-Modus wird nur gebraucht, wenn esptool keine Verbindung über USB herstellen kann. Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle des Chips (USB-Serial/JTAG) selbst in den Download-Modus. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

1. Der Taster BOOT (SW2) wird gedrückt gehalten, während die Platine eingeschaltet wird. Der ESP32-S3 startet dann im Download-Modus.
2. Der Taster BOOT (SW2) wird losgelassen.

## Einrichtung nach dem ersten Start

1. Die Platine verbindet sich über die RJ45-Buchse mit dem LAN und bezieht ihre Adresse über DHCP.
2. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
3. Diese Firmware wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über das Netzwerk aufgespielt (OTA-Update).

## Firmware übersetzen

Die Konfiguration braucht ESPHome 2026.12.0 oder neuer. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. Alle Werte in dieser Datei werden ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `multi-controller-pro_v3.1.6.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **Sender von DMX OUT:** War der Sender von DMX OUT vor einem Start aus, bleibt er aus, und nichts gelangt auf die DMX-Leitung an J10. War er beim Neustart der Platine an (Absturz, Watchdog, Spannungseinbruch, OTA-Update), sendet die Firmware auf allen Kanälen den Wert 0, bevor WLAN und Bluetooth starten. „DMX OUT transmitter“ ist dann 10 Sekunden lang an und schaltet sich danach aus; die vorherigen Werte werden nicht wiederhergestellt. Vorher hört die Firmware die Leitung ab (0,1 Sekunden nach einem Absturz, 1,3 Sekunden nach dem Einschalten oder einem Spannungseinbruch). Erkennt sie dort einen anderen DMX-Sender, zum Beispiel ein Pult bei SW3 in der Stellung THRU, bleibt der Treiber aus. In den 0,1 Sekunden nach einem Absturz kann ein Sender mit sehr niedriger Rahmenrate übersehen werden. Der Zustand wird bei jedem Ein- und Ausschalten des Senders im Flash gespeichert. Eine Automation, die den Sender braucht, muss ihn nach diesen 10 Sekunden wieder einschalten. Die Substitution `dmx_start_zero_s` legt die Zeit fest. Ich habe das in einer Simulation geprüft, nicht an Hardware. Nichts gesendet wird, solange die Platine keine Versorgung hat, solange die Firmware hängt (der Watchdog startet sie nach 5 Sekunden neu) und im ersten Augenblick des Starts. Eine Nebelmaschine, die die letzten Werte hält, läuft in dieser Zeit weiter. Ich empfehle deshalb, an der Nebelmaschine für den Ausfall des DMX-Signals „Aus“ (Blackout) einzustellen, falls es diese Einstellung gibt, und einen Weg, sie unabhängig von dieser Platine vom Netz zu trennen. Der Schalter „DMX OUT transmitter“ schaltet den Sender ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle Kanäle von DMX OUT auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Sender aus.
- **Schalter SW3 in Stellung THRU:** Eine Sperre in der Hardware gibt es nicht, und die Firmware kann die Stellung des Schalters nicht lesen. „DMX OUT transmitter“ darf nur eingeschaltet werden, wenn SW3 in Stellung TERM steht. In Stellung THRU muss der Sender aus bleiben, weil dann beide Bausteine an derselben Leitung liegen.
- **Nebel über DMX:** Steht die Auswahl „Fog mode“ auf DMX, ist der Schalter „Fog“ gesperrt, solange „DMX OUT transmitter“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT transmitter“ einschalten, nach jedem Neustart der Platine erneut.
- **Ausfall der Verbindung:** Fällt die Verbindung zu Home Assistant aus, sendet DMX OUT die letzten Werte weiter, solange „DMX OUT transmitter“ eingeschaltet ist. Die Firmware startet wegen einer fehlenden Verbindung nicht neu. Nach 15 Minuten ohne Home Assistant werden alle Kanäle von DMX OUT auf 0 gesetzt; „DMX OUT transmitter“ bleibt eingeschaltet, und der Wert 0 wird gesendet. Die Zeit wird mit der Zahl „DMX hold time without Home Assistant“ eingestellt (0 bis 1440 Minuten, auf der Platine gespeichert); bei 0 bleiben die letzten Werte ohne Zeitgrenze stehen. Die Substitution `dmx_hold_min` legt den Wert für die erste Installation fest. Verbindet sich Home Assistant wieder, lässt sich die Platine sofort und ohne Neustart bedienen. War die Zeit abgelaufen, werden die Lichter der Nebelmaschine als ausgeschaltet angezeigt; die vorherigen Werte werden nicht wiederhergestellt. Es zählt nur eine Verbindung von Home Assistant, eine Protokollverbindung von ESPHome nicht. Reißt die Verbindung ab, ohne beendet zu werden (zum Beispiel bei einem Stromausfall des Home-Assistant-Rechners), erkennt die Platine das nach höchstens etwa 2,5 Minuten, und die Zeit beginnt dann. Die kurzen Pausen des Stromwächters bleiben. DMX IN ist nicht betroffen. Nach einem Start ohne Home Assistant ist „DMX OUT transmitter“ aus; die einzige Ausnahme sind die 10 Sekunden mit dem Wert 0 nach einem Neustart während des Sendens. Die Status-LED S1 blinkt, solange Home Assistant nicht verbunden ist. **Nebel:** Jeder Nebel wird durch „Fog maximum duration DMX“ begrenzt (1 bis 120 Sekunden, Voreinstellung 10 Sekunden). Die Begrenzung läuft auf der Platine und gilt auch ohne Home Assistant; sie hat Vorrang vor der Haltezeit. Zusätzlich prüft die Firmware jede Sekunde, dass Nebel nur gesendet wird, solange diese Begrenzung läuft. Nach Ablauf der Haltezeit wird der Schalter „Fog“ ausgeschaltet, die Lichteffekte werden auf „Off“ und die Effektgeschwindigkeiten auf 0 gesetzt. Durch die Rückkehr von Home Assistant wird der Nebel nie wieder eingeschaltet. Der Taster auf der Platine löst auch ohne Home Assistant weiterhin einen Nebelstoß aus, unter den üblichen Bedingungen. Dieses Verhalten wurde noch nicht an Hardware getestet.
- **OTA-Update:** Zu Beginn eines OTA-Updates schaltet die Firmware den Nebel aus, sendet noch fünf DMX-Rahmen mit dem Wert 0 auf allen Kanälen, schaltet den Treiber aus und danach den Schalter „DMX OUT transmitter“. Während der Übertragung werden keine DMX-Rahmen gesendet und der Strom wird nicht gemessen.
- <a name="funkmodule-nach-einem-neustart" id="funkmodule-nach-einem-neustart"></a>**Funkmodule nach einem Neustart:**
  - Aus den Datenblättern und der Schaltung abgeleitet: Ein CC1101-Modul behält seinen Zustand, wenn der ESP32 neu startet. Startet der ESP32 neu, während ein Modul sendet (zum Beispiel Reset-Taster oder kurzer Einbruch der Versorgung), bleibt das Modul im Sendebetrieb. Nach einem Hardware-Reset halten die Pull-down-Widerstände R85 und R86 der Platine dann die Datenleitungen GDO0 auf 0 V, so dass kein Träger gesendet wird. Nach einem Software-Neustart oder einem Absturz kann der ESP32-S3 den Zustand seiner Anschlüsse behalten, bis die Firmware sie neu setzt, und in dieser Zeit ist ein Träger möglich, wenn gerade ein Modul gesendet hat; bei hängender Firmware bis zu 5 Sekunden, bis der Watchdog den ESP32-S3 neu startet. Das ist nicht gemessen.
  - Funktion der Firmware: Sie setzt beide Module als erste Aktion nach jedem Start zurück, auch im abgesicherten Modus von ESPHome, und schaltet an den Datenleitungen die internen Pull-down-Widerstände des ESP32 ein, bis die Funkmodule eingerichtet sind. Fehlt ein Modul oder ist es defekt, endet diese Aktion nach höchstens etwa 10 ms je Modul, und der Start geht weiter. Vor jedem regulären Neustart schaltet die Firmware beide Module in den Ruhezustand.
  - Download-Modus: Es läuft keine Firmware, und die Module werden nicht zurückgesetzt. Auch dort halten R85 und R86 die Datenleitungen auf 0 V. Das ist aus Datenblatt und Schaltung abgeleitet und nicht gemessen.
  - Datenleitungen beim Empfang: Ein CC1101-Modul gibt die empfangenen Daten ebenfalls an GDO0 aus. Die Firmware treibt jede Datenleitung deshalb nur, während sie sendet (Option `gdo0_pin` der ESPHome-Komponente `cc1101`, dafür ist ESPHome 2026.12.0 oder neuer nötig). In früheren Fassungen dieser Konfiguration trieb der ESP32 die Leitungen auch beim Empfang, so dass beide Ausgänge gegeneinander arbeiteten. Das ist aus dem Datenblatt und dem Quelltext von ESPHome abgeleitet und an dieser Platine nicht gemessen.
  - Geprüft: der Ablauf des Zurücksetzens mit nachgebildeten Modulen am Computer. An einer Platine gemessen: bisher nichts.
- **Protokoll:** Das Protokoll wird über den USB-C-Anschluss und über das Netzwerk ausgegeben (ESPHome, Home Assistant). J4 Stift 3 ist mit GPIO43 (TXD0) verbunden. Bei jedem Start schreibt der ROM-Lader dort seine Meldungen (115200 Baud). Ein Gerät an J4 Stift 3 muss diese Zeichen übergehen.
- **UART an J4:** Die Konfiguration richtet UART0 an J4 (TX GPIO43, RX GPIO44, 115200 Baud) als Eintrag `j4_uart` für Erweiterungen ein. DMX OUT verwendet die UART1 und DMX IN die UART2.
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3. In der Konfiguration ist sie nicht aktiv.
- **DMX IN:** Die empfangenen Werte werden nur als Sensoren gemeldet („DMX IN Signal“, „DMX IN channel 1“, Rahmen pro Sekunde, Kanalzahl). Sie werden nicht an DMX OUT weitergegeben und schalten keinen Ausgang. Auf dem ESP32-S3 prüft die Komponente den Beginn eines Rahmens nur am Pegel der Empfangsleitung. Ein nicht sauber abgegrenzter Rahmen kann deshalb falsche Werte in den Sensoren zeigen.
- **Infrarot-Sendezeit:** höchstens 9 s innerhalb von 60 s und 60 s innerhalb von 10 Minuten. Dauersenden würde die Infrarot-LEDs im geschlossenen Gehäuse überhitzen. Die Länge eines Codes zählt mit Pausen und Wiederholungen, egal ob er aus den Speicherplätzen oder aus Home Assistant kommt. Ein üblicher Fernbedienungscode dauert 0,05 bis 0,15 s. Ein Code, der eine Grenze überschreiten würde, wird nicht gesendet; das Protokoll zeigt eine Warnung, und „IR send limit“ ist eine Minute lang an. Nach einem Neustart ist der erste Code nach etwa einer Minute möglich.
- **Strombegrenzer der Infrarot-LEDs:** U18 ist nur eingeschaltet, während ein Code gesendet wird. Meldet er einen Fehler, ist „IR output fault“ an, und der nächste Code ist nach 30 s möglich. Nach dem vierten Fehler in Folge bleibt der Ausgang bis zum nächsten Neustart aus („IR output off“).
- **Tastverhältnis des Infrarot-Trägers:** 26 %. Der Wert darf nicht erhöht werden: Ab etwa 30 % kann der Strombegrenzer die Infrarot-LEDs abschalten. Codes ohne Träger und Codes mit einem Träger unter 30 kHz werden nicht gesendet.
- **Warnung beim Übersetzen:** ESPHome zeigt „dmx: transmitter mode without rts_pin“. Sie trifft hier nicht zu, weil der Schalter „DMX OUT transmitter“ die Richtung steuert.
- **Stromwächter von DMX OUT:** Der Strom des DMX-OUT-Treibers wird am Shunt R_S1 / R_S2 (0,5 Ω) an GPIO8 gemessen. Über 85 mA zusätzlichem Strom schaltet die Firmware den Sender aus, meldet „DMX OUT bus fault“, schaltet den Nebel aus und versucht es alle 30 Sekunden erneut. Nach dem Start und danach alle 10 Minuten Dauersenden unterbricht die Firmware den Sender für etwa 100 bis 120 ms und misst den Ruhewert.
- **LAN und WLAN:** Das WLAN wird ausgeschaltet, sobald das LAN verbunden ist, und wieder eingeschaltet, wenn die LAN-Verbindung ausfällt. Ohne gespeichertes WLAN-Netz öffnet die Platine dann den Zugangspunkt „Multi-Controller Pro Setup“. Ab 81 °C Chiptemperatur senkt die Firmware die WLAN-Sendeleistung stufenweise.
- **LEDs der LAN-Buchse:** GPIO3 versorgt beide LEDs der Buchse J12. Das Licht „LAN LEDs“ stellt ihre Helligkeit ein; nach dem ersten Start ist es an.
- Die Namen der Entitäten sind englisch (Abschnitt „Änderungen“).

<a name="pin-belegung-und-hinweise" id="pin-belegung-und-hinweise"></a>

<details>
<summary><b>Pin-Belegung und Hinweise</b></summary>

Die Pin-Belegung steht in der Tabelle [Pin-Belegung](../README.md#deutsch) auf der Seite der Fassung. Die Hinweise im Abschnitt [Hinweise für die Firmware](../README.md#deutsch) gelten für diese Konfiguration.

</details>

<a name="änderungen" id="änderungen"></a>

<details>
<summary><b>Änderungen</b></summary>

- Gegenüber der [V3.1.0](../../V3.1.0/firmware/README.md#deutsch): Stromwächter von DMX OUT an GPIO8, Ausgang für die LEDs der LAN-Buchse an GPIO3, WLAN solange das LAN keine Verbindung hat, thermisches Sicherheitsnetz für die WLAN-Sendeleistung.
- Dezember 2026 (Ausfall von Home Assistant): Die Firmware startet wegen einer fehlenden Verbindung nicht mehr neu. DMX OUT sendet weiter; nach der Haltezeit wird der Nebel ausgeschaltet, und alle Kanäle werden auf 0 gesetzt. Der Schalter „Fog“ wird nicht mehr als eingeschaltet angezeigt, wenn sein Start gesperrt war; vorher konnte eine Änderung der Nebeldichte den Nebel dann ohne Höchstdauer einschalten. Eine zweite Prüfung schaltet Nebel aus, der nicht durch die Höchstdauer begrenzt ist.
- Dezember 2026 (Neustart während des Sendens): Startet die Platine neu, während DMX OUT sendet, sendet sie 10 Sekunden lang den Wert 0 und schaltet danach den Sender aus. Vorher blieb die Leitung nach einem Absturz still, und ein Gerät, das die letzten Werte hält, konnte weiternebeln. Zu Beginn eines OTA-Updates werden fünf Rahmen mit dem Wert 0 gesendet statt einem. An Hardware nicht getestet.
- Dezember 2026 (DMX, Infrarot): Der DMX-Sender verwendet die Komponente `dmx` des ESPHome-Pull-Requests #23521 statt `dmx512`; die Rahmen enthalten jetzt immer alle 512 Kanäle. BREAK 176 µs und MAB 20 µs statt der Mindestwerte der Norm (ANSI E1.11-2024). DMX IN meldet ein verlorenes Signal nach 1,5 s statt nach 1 s. Zu Beginn eines OTA-Updates wird der Treiber nach dem letzten Rahmen abgeschaltet. Begrenzung der IR-Sendezeit. Auf einer Platine dieser Fassung wurde das nicht getestet.
- Dezember 2026: Die Namen der Entitäten, die Optionen der Auswahlfelder, die Statusmeldungen und die Kommentare der YAML-Datei sind englisch, und die internen IDs der Konfiguration haben englische Namen. Home Assistant bildet die Entity-IDs aus den Namen der Entitäten, deshalb ändern sich auch die Entity-IDs. Automationen, Skripte und Dashboards, die die bisherigen Entity-IDs verwenden, müssen angepasst werden. Nach einem Update von der bisherigen Konfiguration übernimmt die Platine ihre gespeicherten Einstellungen (zum Beispiel Nebeldichte, Aufheizzeit und die Namen der IR-Tasten) und die auf der Platine angelernten IR-Codes nicht. Die Einstellungen werden neu eingegeben, und die IR-Codes werden neu angelernt.
- Dezember 2026 (Funk): Die beiden Funkmodule werden abgestimmt (siehe „Funktionen“), und `output_power` ist ausdrücklich auf 10 dBm gesetzt. Die Empfangsreichweite ändert sich nicht. Das ist auf einer Platine nicht erprobt; das Verhalten des ruhenden Empfängers und die ersten empfangenen Symbole nach der Rückkehr in den Empfang müssen an der Hardware geprüft werden.
- 27.12.2026 (Infrarot): Der Tastgrad des Infrarotträgers beträgt 33 % statt 50 %. Mit 50 % würde der Impulsstrom der Infrarot-LEDs im ungünstigsten Fall die Grenzen ihrer Datenblätter überschreiten. Reichweite und Strom sind an einer Platine nicht gemessen.
- 31.12.2026 (Funkmodule): Beide Funkmodule werden als erste Aktion nach jedem Start zurückgesetzt (siehe „Betrieb“). Vorher geschah das erst später im Startvorgang, und im abgesicherten Modus von ESPHome (5 Minuten lang nach 10 unvollständigen Starts in Folge) gar nicht. Der ESP32 treibt die Datenleitungen GDO0 nur noch, während er sendet (`gdo0_pin`). Platinen mit einer früheren Firmware sollten diese Aktualisierung erhalten. Die Änderung ist auf keiner Platine erprobt.
- V3.1.6 (Infrarot): Tastverhältnis 26 % statt 33 %, Sendezeit höchstens 9 s statt 30 s innerhalb von 60 s. Der Strombegrenzer U18 wird über GPIO46 nur während einer Sendung eingeschaltet, seinen Fehlerausgang liest GPIO45. Neu sind „IR output fault“ und „IR output off“. Die Änderung ist auf keiner Platine erprobt.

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
