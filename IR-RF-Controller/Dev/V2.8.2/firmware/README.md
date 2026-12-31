# Firmware for IR-RF-Controller Dev V2.8.2

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision V2.8.2. It is the configuration of [V2.8.1](../../V2.8.1/firmware/README.md); only the file names, the comments with the revision and the revision number that the firmware reports to Home Assistant are changed. The two image files were compiled again for this reason. The configuration is based on the configuration of [V2.8.0](../../V2.8.0/firmware/README.md) and differs from it in eight points: the current measurement of DMX OUT (GPIO39 is shared by the push button and the measurement), the DMX timing, the safe handling of an OTA update, a thermal safety net for the Wi-Fi transmit power, a limit of the infrared send time, the component used for DMX OUT, the behaviour without Home Assistant, and the value 0 on DMX OUT after a restart. The pin assignment of the other GPIOs is the one of [V2.6.0](../../V2.6.0/README.md#pin-assignment-esp32-devkitc).

**Status:** this revision has the status design. The configuration passes the check `esphome config`. The ready-made image was compiled with ESPHome 2026.12.2. It has not been run on a board of this revision. The current measurement, its thresholds and the temperature threshold of the Wi-Fi safety net have to be checked on the first board (section "Notes for the first board").

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `ir-rf-controller_v2.8.2_board.yaml` | All functions of the board, without network data and keys. It is included by the next two files. |
| `ir-rf-controller_v2.8.2.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `ir-rf-controller_v2.8.2_neutral.yaml` | Configuration of the ready-made firmware image, without network data and keys. It does not need the file `secrets.yaml`. |
| `dmx_stromwaechter.yaml` | Package: current guard of DMX OUT (included by the configuration) |
| `wlan_sicherheitsnetz.yaml` | Package: thermal safety net for the Wi-Fi transmit power (included by the configuration) |
| `dmx_haltezeit.yaml` | Package: behaviour of DMX OUT without Home Assistant, hold time (included by the configuration) |
| `dmx_startnull.yaml` | Package: value 0 on DMX OUT after a restart (included by the configuration) |
| `components/cc1101_early_reset/` | Own ESPHome component: reset of both radio modules as the first action after every start |
| `components/dmx512_rx/` | Own ESPHome component for DMX IN (receive only) |
| `components/ir_tx_limit/` | Own ESPHome component: limit of the infrared send time |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB (compiled from `ir-rf-controller_v2.8.2_neutral.yaml`) |
| `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |
| `LICENSE-esp_dmx` | Licence text of the DMX library esp_dmx (MIT), which is contained in the firmware images |

DMX OUT uses the component `dmx` of the open ESPHome pull request [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) with the library [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome downloads both during the compilation, the component fixed to one commit (entry `external_components` in the YAML file).

## Functions

- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Coordination of the two radio modules: while one module transmits, the receiver of the other module is briefly set to idle, so that it reports no codes caused by crosstalk. Transmissions are not delayed or dropped. The transmit power of both modules is set explicitly to 10 dBm.
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board. The send time is limited (section "Operation").
- DMX OUT: example with 13 channels for a fog machine (fog and two LED groups), with warm-up lock, fog burst and automatic switch-off after a maximum time. The channel assignment and the entities are an example and have to be adapted to the connected device (section `substitutions` at the top of `ir-rf-controller_v2.8.2_board.yaml`; own values can be set in `ir-rf-controller_v2.8.2.yaml`). A complete packet with start code 0 is sent about every 30 ms, also when no value changes (BREAK 176 µs, MAB 20 µs).
- **Current guard of DMX OUT:** the current of the DMX OUT driver is measured at the shunt R_S1 / R_S2. Above 100 mA of extra current the firmware switches the transmitter off, reports "DMX OUT bus fault" and tries again every 30 seconds. The sensor "DMX OUT driver current" shows the measured extra current.
- DMX IN: receive only. The signal is reported as lost after 1.5 s without a valid packet.
- Relay, push button (short press: fog burst; press of 1 to 5 seconds: relay), power LED and two status LEDs. All three LEDs can be dimmed.
- Measurement of the 5 V supply (jumper JP1 in position 5V).
- Thermal safety net: the sensor "Chip temperature" is evaluated every 30 s. At 80 °C and above, the firmware lowers the Wi-Fi transmit power step by step (full / 17 / 14 / 11 / 8.5 dBm) and raises it again below 75 °C.
- Bluetooth proxy for Home Assistant.

## Firmware for the first setup

The ready-made image was compiled from `ir-rf-controller_v2.8.2_neutral.yaml`. It contains no network data and no encryption key. It is intended only for the first setup. As long as it is installed, the following applies:

- The setup access point "IR-RF-Controller Setup" has no password. Its setup page also accepts a firmware file. The access point is active at the first start and later each time the board has had no Wi-Fi connection for 90 seconds.
- The firmware accepts OTA updates without a key. Every device in the local network can install a different firmware.

Right after the board has been added to Home Assistant, this firmware must be replaced with a custom configuration that has its own key (section "Compiling the firmware"). The image has not been tested on a board.

## First installation

The firmware is installed through the USB port of the ESP32 DevKitC. While the DevKit is plugged into the board, the relay K1 stands directly in front of this port, and a USB plug cannot be inserted. For the first installation the DevKit is therefore taken out of its socket strips and plugged in again afterwards. Pulling the DevKit bends the pins of the socket strips a little; it should be done as rarely as possible. If the USB port of the DevKit is used while the DevKit is plugged into the board (for example with an angled extension), the USB-C port of the board must be supplied as well. Otherwise the pins of the ESP32 drive parts of the board that have no supply.

1. The DevKit is taken out of its socket strips and connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port, "Install" installs the file `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_factory.bin`.
3. Alternatively a firmware is compiled from `ir-rf-controller_v2.8.2_neutral.yaml` with ESPHome and installed through USB, for example with `esphome run ir-rf-controller_v2.8.2_neutral.yaml`.
4. The DevKit is plugged into the board again.

## Setup after the first start

1. The board opens the access point "IR-RF-Controller Setup". After a connection to this access point the setup page opens. On this page the Wi-Fi network is selected and its password is entered.
2. The board stores these data and connects to the Wi-Fi network.
3. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
4. This firmware is replaced with a custom configuration (section "Compiling the firmware").

A setup through the serial port (Improv over USB) is not possible on this board, because the logger of this configuration does not use a UART.

## Update

Later updates are installed over Wi-Fi (OTA update or setup page of the access point). The file `..._ota.bin` is the file for an OTA update.

## Compiling the firmware

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. Every value in this file is replaced: name and password of the Wi-Fi network, password of the setup access point (at least 8 characters) and encryption key of the API. The file `secrets.yaml` is not published.
3. The file `ir-rf-controller_v2.8.2.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

## Operation

- **DMX OUT transmitter:** if the transmitter of DMX OUT was off before a start, it stays off, and nothing reaches the DMX line at J10. If it was on when the board restarted (crash, watchdog, supply dip, OTA update), the firmware sends the value 0 on all channels before Wi-Fi and Bluetooth start. "DMX OUT transmitter" is on for 10 seconds and then switches off; the previous values are not restored. Before that the firmware listens on the line (0.1 seconds after a crash, 1.3 seconds after switching on or a supply dip). If it recognises another DMX transmitter there, for example a console with SW2 in the position THRU, the driver stays off. In the 0.1 seconds after a crash a transmitter with a very low frame rate can be missed. The state is stored in flash each time the transmitter is switched on or off. An automation that needs the transmitter has to switch it on again after these 10 seconds. The substitution `dmx_start_zero_s` sets the time. I have checked this in a simulation, not on hardware. Nothing is sent while the board has no supply, while the firmware hangs (the watchdog restarts it after 5 seconds) and during the first moment of the start. A fog machine that holds the last values continues during this time. I therefore recommend the setting "off" (blackout) for the loss of the DMX signal on the fog machine, if it has one, and a way to disconnect it from the mains that does not depend on this board. The switch "DMX OUT transmitter" switches the transmitter on. When the switch is turned off, the firmware switches the fog off, sets all DMX OUT channels to 0, sends these values for 0.2 seconds and then switches the transmitter off.
- **Switch SW2:** there is no hardware lock, and the firmware cannot read the position of the switch. "DMX OUT transmitter" may be switched on only when SW2 is in the position with termination of DMX IN and DMX OUT as a separate port (slider to the left; taken from the datasheet drawing of the switch, not measured, to be checked with a multimeter at the first build). In the position that connects DMX IN straight through to DMX OUT, the transmitter must stay off, because both transceivers are then connected to the same line.
- **Current guard:** after the start, and again every 10 minutes of continuous transmitting, the firmware pauses the transmitter for about 100 to 120 ms (DE low) and measures the idle value of the pin voltage. Receivers keep their last values during this pause. Three readings in a row above the limit switch the transmitter off. "DMX OUT bus fault" is then on, and the fog is switched off, so that the port does not send an old fog value after the waiting time. After 30 seconds the transmitter is switched on for a short test; if the current is still too high, it is switched off again at once, and if it stays below the limit for 0.5 s, the fault is cleared.
- **Several terminators:** a DMX line needs exactly one terminator, at its far end. With more terminators the driver current rises, and the current guard may switch the output off and report a bus fault.
- **Push button and current measurement on GPIO39:** the push button SW1 and the measurement share the pin. The firmware recognises the button from the voltage window of the pin; DMX OUT is not interrupted by a press. The ratio of the voltage while the button is pressed to the voltage while it is released is learned on the board and kept in flash. Until it is learned, the first press while the transmitter is on causes one short learning pause of about 120 ms.
- **Fog over DMX:** with the selector "Fog mode" in position DMX, the switch "Fog" is blocked while "DMX OUT transmitter" is off, and the log shows a warning. An automation that starts fog over DMX therefore has to switch "DMX OUT transmitter" on first, again after every restart of the board.
- **Loss of the connection:** when the connection to Home Assistant is lost, DMX OUT continues to send the last values, as long as "DMX OUT transmitter" is on. The firmware does not restart because of a missing connection. After 15 minutes without Home Assistant all DMX OUT channels are set to 0; "DMX OUT transmitter" stays on and the value 0 is sent. The time is set with the number "DMX hold time without Home Assistant" (0 to 1440 minutes, stored on the board); with 0 the last values are kept without a time limit. The substitution `dmx_hold_min` sets the value for the first installation. When Home Assistant connects again, the board can be operated at once and without a restart. If the time had expired, the lights of the fog machine are shown as off; the previous values are not restored. Only a connection of Home Assistant counts, a log connection of ESPHome does not. If the connection breaks without being closed (for example power failure of the Home Assistant computer), the board detects this after about 2.5 minutes at most, and the time starts then. The short pauses of the current guard remain. DMX IN is not affected. After a start without Home Assistant "DMX OUT transmitter" is off; the only exception is the 10 seconds with the value 0 after a restart while sending. The status LED S1 blinks while Home Assistant is not connected. **Fog:** every fog is limited by "Fog maximum duration DMX" (1 to 120 seconds, default 10 seconds). The limit runs on the board and also applies without Home Assistant; it has priority over the hold time. In addition, the firmware checks every second that fog is sent only while this limit is running. When the hold time has expired, the switch "Fog" is switched off, the light effects are set to "Off" and the effect speeds to 0. The fog is never switched on again by the return of Home Assistant. The push button on the board still starts a fog burst without Home Assistant, under the usual conditions. This behaviour has not been tested on hardware.
- **OTA update:** at the start of an OTA update through ESPHome or Home Assistant the firmware switches the fog off, sends five more DMX frames with the value 0 on all channels, switches the driver off and then the switch "DMX OUT transmitter". During the transfer no DMX frames are sent and the current is not measured. A firmware upload through the setup page of the access point does not include this step.
- <a name="radio-modules-after-a-restart" id="radio-modules-after-a-restart"></a>**Radio modules after a restart:**
  - Derived from the datasheets and the circuit: a CC1101 module keeps its state when the ESP32 restarts. If the ESP32 restarts while a module transmits (for example reset button or short dip of the supply), the module stays in transmit mode. The board has no pull-down resistors at the data lines GDO0 of the modules, so the module can then send a continuous carrier until it is reset.
  - Function of the firmware: it resets both modules as the first action after every start, also in the safe mode of ESPHome, and switches on the internal pull-down resistors of the ESP32 at the data lines until the radio modules are set up. If a module is missing or defective, this action ends after at most about 10 ms per module, and the start continues. Before every regular restart the firmware switches both modules to idle.
  - Estimated: until this first action, a carrier remains possible for about one second.
  - Download mode: no firmware runs, and the modules are not reset. If the download mode was started during a transmission, the carrier ends only when the board is disconnected from every supply, including USB. Only a pull-down resistor at each data line would prevent it.
  - Data lines during reception: a CC1101 module puts the received data on GDO0 as well. The firmware therefore drives each data line only while it transmits (option `gdo0_pin` of the ESPHome component `cc1101`, which needs ESPHome 2026.12.0 or newer). In earlier versions of this configuration the ESP32 also drove the lines during reception, so that both outputs worked against each other. This is derived from the datasheet and the source code of ESPHome and has not been measured on this board.
  - Tested: the reset sequence with simulated modules on a computer. Measured on a board: nothing so far.
- **Wi-Fi safety net:** the Wi-Fi transmit power is lowered only when the chip temperature reaches the threshold. Without a valid chip temperature for 5 minutes the firmware goes to the second step (14 dBm) and writes a warning to the log.
- **Log:** the logger has no serial output (`baud_rate: 0`). The log is available only through the network (ESPHome, Home Assistant). J4 pin 3 is connected to GPIO1 (TXD0). At every start the bootloader writes its messages there (115200 baud), and after a crash the error report appears there as well. A device on J4 pin 3 must ignore these characters.
- **UARTs:** DMX OUT uses UART1 and DMX IN uses UART2. UART0 stays free, because its transmit line is connected to J4 pin 3. During the compilation ESPHome shows the warning "dmx: transmitter mode without rts_pin"; it does not apply here, because the switch "DMX OUT transmitter" and the current guard control the direction.
- **Temperature sensor at J4 (option):** the YAML file contains a commented-out option for a temperature sensor DS18B20 at J4 pin 3. It is not active in the configuration.
- **DMX IN:** the received values are only reported as sensors ("DMX IN Signal", "DMX IN channel 1", frames per second, number of channels). They are not passed on to DMX OUT and do not switch any output. Only packets with start code 0 are evaluated. Slots with a faulty stop bit are not discarded.
- **Infrared send time:** the firmware limits the infrared transmitter to 30 s within any 60 s and to 60 s within any 10 minutes. Continuous transmission would overheat the board in the closed enclosure. The length of a code counts with its pauses and repeats, no matter whether it comes from the memory slots or from Home Assistant. A usual remote control code takes 0.05 to 0.15 s. A code that would exceed a limit is not sent; the log shows a warning, and "IR send limit" is on for one minute. The counters start at 0 after a restart.

## Notes for the first board

- Measure the sensor "Chip temperature" in the closed enclosure during continuous transmitting (about 45 °C inside is assumed) and set the threshold `temp_grenze_wlan` in the YAML file from it. The value of 80 °C is an assumption: the sensor of the classic ESP32 has no absolute calibration.
- Check the idle value and the extra current of the sensor "DMX OUT driver current" with a terminated line, and the trip with a short circuit between the two data lines for a short time only.
- The current measurement uses the ADC of the ESP32 on a pin that is shared with the push button. The error budget leaves a margin of 8.4 mA below the limit of 100 mA for load steps; it has been calculated, not measured.

<a name="pin-assignment-and-notes" id="pin-assignment-and-notes"></a>

<details>
<summary><b>Pin assignment and notes</b></summary>

The pin assignment is in the table [Pin assignment](../../V2.6.0/README.md#pin-assignment-esp32-devkitc) on the page of V2.6.0. The only difference is GPIO39: on V2.8.2 it carries the push button SW1 (through R_SW 100 kΩ) and the measurement of the driver current of DMX OUT (R13 470 kΩ to 3.3 V, R_F 100 kΩ from the shunt, C13 100 nF). The notes in the section [Notes for the firmware](../../V2.6.0/README.md#notes-for-the-firmware) apply to this configuration.

</details>

<a name="changes" id="changes"></a>

<details>
<summary><b>Changes</b></summary>

- Compared with [V2.8.0](../../V2.8.0/firmware/README.md): the names of the files and the project version refer to V2.8.2. Current guard of DMX OUT with the push button on GPIO39. BREAK 176 µs and MAB 20 µs instead of the minimum values of the standard (ANSI E1.11-2024), a DMX frame every 30 ms also without a change. DMX IN reports a lost signal after 1.5 s instead of 1 s. At the start of an OTA update the driver is switched off after the last frame. Thermal safety net for the Wi-Fi transmit power. Limit of the infrared send time. DMX OUT uses the component `dmx` of the ESPHome pull request #23521 instead of `dmx512`; the frames now always contain all 512 channels.
- December 2026 (loss of Home Assistant): the firmware no longer restarts because of a missing connection. DMX OUT continues to send; after the hold time the fog is switched off and all channels are set to 0. The switch "Fog" is no longer shown as on when its start was blocked; before, a change of the fog density could then switch the fog on without the maximum time. A second check switches off fog that is not limited by the maximum time.
- December 2026 (restart while sending): if the board restarts while DMX OUT is sending, it sends the value 0 for 10 seconds and then switches the transmitter off. Before, the line stayed silent after a crash, and a device that holds the last values could continue to fog. At the start of an OTA update five frames with the value 0 are sent instead of one. Not tested on hardware.
- 31 December 2026 (radio modules): both radio modules are reset as the first action after every start (see "Operation"). Before, the reset followed later in the start, and in the safe mode of ESPHome (for 5 minutes after 10 incomplete starts in a row) it did not take place. The ESP32 drives the data lines GDO0 only while it transmits (`gdo0_pin`). Boards with an earlier firmware should receive this update. The change has not been tested on a board.
- 31 December 2026 (infrared): the duty cycle of the infrared carrier is 33 % instead of 50 %. With 50 %, the infrared LEDs could exceed the limits of their datasheets at a supply voltage near 5.5 V. The calculated range is about 93 % of the previous one. Current and range have not been measured on a board.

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

# Firmware für den IR-RF-Controller Dev V2.8.2

Dieser Ordner enthält die ESPHome-Konfiguration für die Fassung V2.8.2. Es ist die Konfiguration der [V2.8.1](../../V2.8.1/firmware/README.md#deutsch); geändert sind nur die Dateinamen, die Kommentare mit der Fassung und die Fassungsnummer, die die Firmware an Home Assistant meldet. Die beiden Abbild-Dateien sind deshalb neu übersetzt. Die Konfiguration baut auf der Konfiguration der [V2.8.0](../../V2.8.0/firmware/README.md#deutsch) auf und unterscheidet sich in acht Punkten: die Strommessung von DMX OUT (GPIO39 teilen sich der Taster und die Messung), die DMX-Zeitwerte, der sichere Ablauf eines OTA-Updates, ein thermisches Sicherheitsnetz für die WLAN-Sendeleistung, eine Begrenzung der IR-Sendezeit, die Komponente für DMX OUT, das Verhalten ohne Home Assistant und der Wert 0 an DMX OUT nach einem Neustart. Die Pin-Belegung der übrigen GPIOs ist die der [V2.6.0](../../V2.6.0/README.md#deutsch).

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration besteht die Prüfung `esphome config`. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt. Auf einer Platine dieser Fassung wurde sie noch nicht betrieben. Die Strommessung, ihre Schwellen und die Temperaturschwelle des WLAN-Sicherheitsnetzes müssen an der ersten Platine geprüft werden (Abschnitt „Hinweise für die erste Platine“).

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller_v2.8.2_board.yaml` | Alle Funktionen der Platine, ohne Netzwerkdaten und Schlüssel. Die beiden nächsten Dateien binden sie ein. |
| `ir-rf-controller_v2.8.2.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und die Schlüssel aus `secrets.yaml` |
| `ir-rf-controller_v2.8.2_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds, ohne Netzwerkdaten und Schlüssel. Sie braucht die Datei `secrets.yaml` nicht. |
| `dmx_stromwaechter.yaml` | Paket: Stromwächter von DMX OUT (wird von der Konfiguration eingebunden) |
| `wlan_sicherheitsnetz.yaml` | Paket: thermisches Sicherheitsnetz für die WLAN-Sendeleistung (wird von der Konfiguration eingebunden) |
| `dmx_haltezeit.yaml` | Paket: Verhalten von DMX OUT ohne Home Assistant, Haltezeit (wird von der Konfiguration eingebunden) |
| `dmx_startnull.yaml` | Paket: Wert 0 an DMX OUT nach einem Neustart (wird von der Konfiguration eingebunden) |
| `components/cc1101_early_reset/` | Eigene ESPHome-Komponente: Zurücksetzen beider Funkmodule als erste Aktion nach jedem Start |
| `components/dmx512_rx/` | Eigene ESPHome-Komponente für DMX IN (nur Empfang) |
| `components/ir_tx_limit/` | Eigene ESPHome-Komponente: Begrenzung der IR-Sendezeit |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB (übersetzt aus `ir-rf-controller_v2.8.2_neutral.yaml`) |
| `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbild-Dateien |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Firmware-Abbildern enthalten ist |
| `LICENSE-esp_dmx` | Lizenztext der DMX-Bibliothek esp_dmx (MIT), die in den Firmware-Abbildern enthalten ist |

DMX OUT verwendet die Komponente `dmx` des offenen ESPHome-Pull-Requests [esphome/esphome#23521](https://github.com/esphome/esphome/pull/23521) mit der Bibliothek [esp_dmx](https://github.com/KoenBreeman/esp_dmx). ESPHome lädt beide beim Übersetzen herunter, die Komponente fest auf einen Commit eingestellt (Eintrag `external_components` in der YAML-Datei).

## Funktionen

- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Abstimmung der beiden Funkmodule: Während ein Modul sendet, wird der Empfänger des anderen Moduls kurz stillgelegt, damit er keine Codes durch Übersprechen meldet. Sendungen werden nicht verzögert oder verworfen. Die Sendeleistung beider Module ist ausdrücklich auf 10 dBm gesetzt.
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden. Die Sendezeit ist begrenzt (Abschnitt „Betrieb“).
- DMX OUT: Beispiel mit 13 Kanälen für eine Nebelmaschine (Nebel und zwei LED-Gruppen), mit Aufheizsperre, Nebelstoß und automatischer Abschaltung nach einer Höchstdauer. Die Kanalbelegung und die Entitäten sind ein Beispiel und müssen an das angeschlossene Gerät angepasst werden (Abschnitt `substitutions` am Anfang von `ir-rf-controller_v2.8.2_board.yaml`; eigene Werte lassen sich in `ir-rf-controller_v2.8.2.yaml` setzen). Etwa alle 30 ms wird ein vollständiges Paket mit Startcode 0 gesendet, auch wenn sich kein Wert ändert (BREAK 176 µs, MAB 20 µs).
- **Stromwächter von DMX OUT:** Der Strom des DMX-OUT-Treibers wird am Shunt R_S1 / R_S2 gemessen. Ab 100 mA Mehrstrom schaltet die Firmware den Sender ab, meldet „DMX OUT bus fault“ und versucht es alle 30 Sekunden erneut. Der Sensor „DMX OUT driver current“ zeigt den gemessenen Mehrstrom.
- DMX IN: nur Empfang. Das Signal wird nach 1,5 s ohne gültiges Paket als verloren gemeldet.
- Relais, Taster (kurz gedrückt: Nebelstoß; 1 bis 5 Sekunden gedrückt: Relais), Betriebs-LED und zwei Status-LEDs. Alle drei LEDs lassen sich dimmen.
- Messung der 5-V-Versorgung (Jumper JP1 in Stellung 5V).
- Thermisches Sicherheitsnetz: Der Sensor „Chip temperature“ wird alle 30 s ausgewertet. Ab 80 °C senkt die Firmware die WLAN-Sendeleistung schrittweise (voll / 17 / 14 / 11 / 8,5 dBm) und hebt sie unter 75 °C wieder an.
- Bluetooth-Proxy für Home Assistant.

## Firmware für die erste Einrichtung

Das fertige Abbild wurde aus `ir-rf-controller_v2.8.2_neutral.yaml` übersetzt. Es enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht. Solange es installiert ist, gilt:

- Der Einrichtungs-Zugangspunkt „IR-RF-Controller Setup“ hat kein Passwort. Seine Einrichtungsseite nimmt auch eine Firmware-Datei an. Der Zugangspunkt ist beim ersten Start aktiv und später jedes Mal, wenn die Platine 90 Sekunden lang keine WLAN-Verbindung hatte.
- Die Firmware nimmt OTA-Updates ohne Schlüssel an. Jedes Gerät im lokalen Netzwerk kann eine andere Firmware aufspielen.

Gleich nachdem die Platine in Home Assistant eingebunden ist, muss diese Firmware durch eine eigene Konfiguration mit eigenem Schlüssel ersetzt werden (Abschnitt „Firmware übersetzen“). Das Abbild wurde auf einer Platine nicht getestet.

## Erste Installation

Die Firmware wird über den USB-Anschluss des ESP32 DevKitC aufgespielt. Solange das DevKit auf der Platine steckt, steht das Relais K1 direkt vor diesem Anschluss, und ein USB-Stecker lässt sich nicht einstecken. Für die erste Installation wird das DevKit deshalb aus den Buchsenleisten gezogen und danach wieder gesteckt. Beim Ziehen werden die Stifte der Buchsenleisten etwas verbogen; es sollte so selten wie möglich geschehen. Wird der USB-Anschluss des DevKits benutzt, während es auf der Platine steckt (zum Beispiel mit einer Winkelverlängerung), muss auch der USB-C-Anschluss der Platine versorgt sein. Sonst treiben die Pins des ESP32 Bauteile der Platine, die keine Versorgung haben.

1. Das DevKit wird aus den Buchsenleisten gezogen und über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle, „Install“ spielt die Datei `IR-RF-Controller-Dev_V2.8.2_ESPHome-2026.12.2_factory.bin` auf.
3. Alternativ wird aus `ir-rf-controller_v2.8.2_neutral.yaml` mit ESPHome eine Firmware übersetzt und über USB aufgespielt, zum Beispiel mit `esphome run ir-rf-controller_v2.8.2_neutral.yaml`.
4. Das DevKit wird wieder auf die Platine gesteckt.

## Einrichtung nach dem ersten Start

1. Die Platine öffnet den Zugangspunkt „IR-RF-Controller Setup“. Nach dem Verbinden mit diesem Zugangspunkt öffnet sich die Einrichtungsseite. Dort werden das WLAN ausgewählt und sein Passwort eingegeben.
2. Die Platine speichert diese Daten und verbindet sich mit dem WLAN.
3. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
4. Diese Firmware wird durch eine eigene Konfiguration ersetzt (Abschnitt „Firmware übersetzen“).

Eine Einrichtung über die serielle Schnittstelle (Improv über USB) ist auf dieser Platine nicht möglich, weil der Logger dieser Konfiguration keine UART verwendet.

<a name="update-1" id="update-1"></a>

## Update

Spätere Updates werden über WLAN aufgespielt (OTA-Update oder Einrichtungsseite des Zugangspunkts). Die Datei `..._ota.bin` ist die Datei für ein OTA-Update.

## Firmware übersetzen

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. In dieser Datei wird jeder Wert ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller_v2.8.2.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

## Betrieb

- **Sender von DMX OUT:** War der Sender von DMX OUT vor einem Start aus, bleibt er aus, und nichts gelangt auf die DMX-Leitung an J10. War er beim Neustart der Platine an (Absturz, Watchdog, Spannungseinbruch, OTA-Update), sendet die Firmware auf allen Kanälen den Wert 0, bevor WLAN und Bluetooth starten. „DMX OUT transmitter“ ist dann 10 Sekunden lang an und schaltet sich danach aus; die vorherigen Werte werden nicht wiederhergestellt. Vorher hört die Firmware die Leitung ab (0,1 Sekunden nach einem Absturz, 1,3 Sekunden nach dem Einschalten oder einem Spannungseinbruch). Erkennt sie dort einen anderen DMX-Sender, zum Beispiel ein Pult bei SW2 in der Stellung THRU, bleibt der Treiber aus. In den 0,1 Sekunden nach einem Absturz kann ein Sender mit sehr niedriger Rahmenrate übersehen werden. Der Zustand wird bei jedem Ein- und Ausschalten des Senders im Flash gespeichert. Eine Automation, die den Sender braucht, muss ihn nach diesen 10 Sekunden wieder einschalten. Die Substitution `dmx_start_zero_s` legt die Zeit fest. Ich habe das in einer Simulation geprüft, nicht an Hardware. Nichts gesendet wird, solange die Platine keine Versorgung hat, solange die Firmware hängt (der Watchdog startet sie nach 5 Sekunden neu) und im ersten Augenblick des Starts. Eine Nebelmaschine, die die letzten Werte hält, läuft in dieser Zeit weiter. Ich empfehle deshalb, an der Nebelmaschine für den Ausfall des DMX-Signals „Aus“ (Blackout) einzustellen, falls es diese Einstellung gibt, und einen Weg, sie unabhängig von dieser Platine vom Netz zu trennen. Der Schalter „DMX OUT transmitter“ schaltet den Sender ein. Beim Ausschalten des Schalters schaltet die Firmware den Nebel aus, setzt alle Kanäle von DMX OUT auf 0, sendet diese Werte 0,2 Sekunden lang und schaltet danach den Sender aus.
- **Schalter SW2:** Eine Sperre in der Hardware gibt es nicht, und die Firmware kann die Stellung des Schalters nicht lesen. „DMX OUT transmitter“ darf nur eingeschaltet werden, wenn SW2 in der Stellung mit Abschluss von DMX IN und DMX OUT als eigenem Anschluss steht (Schieber links; aus der Datenblattzeichnung des Schalters entnommen, nicht gemessen, beim ersten Aufbau mit dem Multimeter prüfen). In der Stellung, die DMX IN direkt zu DMX OUT durchschleift, muss der Sender aus bleiben, weil dann beide Bausteine an derselben Leitung liegen.
- **Stromwächter:** Nach dem Start und danach alle 10 Minuten Dauersenden pausiert die Firmware den Sender etwa 100 bis 120 ms (DE low) und misst den Ruhewert der Pin-Spannung. Die Empfänger behalten in dieser Pause ihre letzten Werte. Drei Messwerte in Folge über der Grenze schalten den Sender ab. „DMX OUT bus fault“ ist dann an, und der Nebel wird ausgeschaltet, damit der Anschluss nach der Wartezeit keinen alten Nebelwert sendet. Nach 30 Sekunden wird der Sender kurz zum Test eingeschaltet; ist der Strom noch zu hoch, wird er sofort wieder abgeschaltet, und bleibt er 0,5 s unter der Grenze, wird die Störung gelöscht.
- **Mehrere Abschlusswiderstände:** Eine DMX-Leitung braucht genau einen Abschlusswiderstand, an ihrem fernen Ende. Bei mehreren steigt der Treiberstrom, und der Stromwächter kann den Ausgang abschalten und einen Busfehler melden.
- **Taster und Strommessung an GPIO39:** Der Taster SW1 und die Messung teilen sich den Pin. Die Firmware erkennt den Taster am Spannungsfenster des Pins; DMX OUT wird durch einen Tastendruck nicht unterbrochen. Das Verhältnis der Spannung bei gedrücktem Taster zur Spannung bei losgelassenem Taster wird auf der Platine gelernt und im Flash gespeichert. Bis es gelernt ist, löst der erste Tastendruck bei eingeschaltetem Sender eine kurze Lernpause von etwa 120 ms aus.
- **Nebel über DMX:** Steht die Auswahl „Fog mode“ auf DMX, ist der Schalter „Fog“ gesperrt, solange „DMX OUT transmitter“ aus ist, und das Protokoll zeigt eine Warnung. Eine Automation, die Nebel über DMX auslöst, muss deshalb zuerst „DMX OUT transmitter“ einschalten, nach jedem Neustart der Platine erneut.
- **Ausfall der Verbindung:** Fällt die Verbindung zu Home Assistant aus, sendet DMX OUT die letzten Werte weiter, solange „DMX OUT transmitter“ eingeschaltet ist. Die Firmware startet wegen einer fehlenden Verbindung nicht neu. Nach 15 Minuten ohne Home Assistant werden alle Kanäle von DMX OUT auf 0 gesetzt; „DMX OUT transmitter“ bleibt eingeschaltet, und der Wert 0 wird gesendet. Die Zeit wird mit der Zahl „DMX hold time without Home Assistant“ eingestellt (0 bis 1440 Minuten, auf der Platine gespeichert); bei 0 bleiben die letzten Werte ohne Zeitgrenze stehen. Die Substitution `dmx_hold_min` legt den Wert für die erste Installation fest. Verbindet sich Home Assistant wieder, lässt sich die Platine sofort und ohne Neustart bedienen. War die Zeit abgelaufen, werden die Lichter der Nebelmaschine als ausgeschaltet angezeigt; die vorherigen Werte werden nicht wiederhergestellt. Es zählt nur eine Verbindung von Home Assistant, eine Protokollverbindung von ESPHome nicht. Reißt die Verbindung ab, ohne beendet zu werden (zum Beispiel bei einem Stromausfall des Home-Assistant-Rechners), erkennt die Platine das nach höchstens etwa 2,5 Minuten, und die Zeit beginnt dann. Die kurzen Pausen des Stromwächters bleiben. DMX IN ist nicht betroffen. Nach einem Start ohne Home Assistant ist „DMX OUT transmitter“ aus; die einzige Ausnahme sind die 10 Sekunden mit dem Wert 0 nach einem Neustart während des Sendens. Die Status-LED S1 blinkt, solange Home Assistant nicht verbunden ist. **Nebel:** Jeder Nebel wird durch „Fog maximum duration DMX“ begrenzt (1 bis 120 Sekunden, Voreinstellung 10 Sekunden). Die Begrenzung läuft auf der Platine und gilt auch ohne Home Assistant; sie hat Vorrang vor der Haltezeit. Zusätzlich prüft die Firmware jede Sekunde, dass Nebel nur gesendet wird, solange diese Begrenzung läuft. Nach Ablauf der Haltezeit wird der Schalter „Fog“ ausgeschaltet, die Lichteffekte werden auf „Off“ und die Effektgeschwindigkeiten auf 0 gesetzt. Durch die Rückkehr von Home Assistant wird der Nebel nie wieder eingeschaltet. Der Taster auf der Platine löst auch ohne Home Assistant weiterhin einen Nebelstoß aus, unter den üblichen Bedingungen. Dieses Verhalten wurde noch nicht an Hardware getestet.
- **OTA-Update:** Zu Beginn eines OTA-Updates über ESPHome oder Home Assistant schaltet die Firmware den Nebel aus, sendet noch fünf DMX-Rahmen mit dem Wert 0 auf allen Kanälen, schaltet den Treiber aus und danach den Schalter „DMX OUT transmitter“. Während der Übertragung werden keine DMX-Rahmen gesendet und der Strom wird nicht gemessen. Ein Firmware-Upload über die Einrichtungsseite des Zugangspunkts enthält diesen Schritt nicht.
- <a name="funkmodule-nach-einem-neustart" id="funkmodule-nach-einem-neustart"></a>**Funkmodule nach einem Neustart:**
  - Aus den Datenblättern und der Schaltung abgeleitet: Ein CC1101-Modul behält seinen Zustand, wenn der ESP32 neu startet. Startet der ESP32 neu, während ein Modul sendet (zum Beispiel Reset-Taster oder kurzer Einbruch der Versorgung), bleibt das Modul im Sendebetrieb. Die Platine hat an den Datenleitungen GDO0 der Module keine Pull-down-Widerstände, deshalb kann das Modul dann einen Dauerträger senden, bis es zurückgesetzt wird.
  - Funktion der Firmware: Sie setzt beide Module als erste Aktion nach jedem Start zurück, auch im abgesicherten Modus von ESPHome, und schaltet an den Datenleitungen die internen Pull-down-Widerstände des ESP32 ein, bis die Funkmodule eingerichtet sind. Fehlt ein Modul oder ist es defekt, endet diese Aktion nach höchstens etwa 10 ms je Modul, und der Start geht weiter. Vor jedem regulären Neustart schaltet die Firmware beide Module in den Ruhezustand.
  - Geschätzt: Bis zu dieser ersten Aktion bleibt ein Träger etwa eine Sekunde lang möglich.
  - Download-Modus: Es läuft keine Firmware, und die Module werden nicht zurückgesetzt. Wurde der Download-Modus während einer Sendung gestartet, endet der Träger erst, wenn die Platine von jeder Versorgung getrennt wird, auch von USB. Verhindern würde ihn nur ein Pull-down-Widerstand an jeder Datenleitung.
  - Datenleitungen beim Empfang: Ein CC1101-Modul gibt die empfangenen Daten ebenfalls an GDO0 aus. Die Firmware treibt jede Datenleitung deshalb nur, während sie sendet (Option `gdo0_pin` der ESPHome-Komponente `cc1101`, dafür ist ESPHome 2026.12.0 oder neuer nötig). In früheren Fassungen dieser Konfiguration trieb der ESP32 die Leitungen auch beim Empfang, so dass beide Ausgänge gegeneinander arbeiteten. Das ist aus dem Datenblatt und dem Quelltext von ESPHome abgeleitet und an dieser Platine nicht gemessen.
  - Geprüft: der Ablauf des Zurücksetzens mit nachgebildeten Modulen am Computer. An einer Platine gemessen: bisher nichts.
- **WLAN-Sicherheitsnetz:** Die WLAN-Sendeleistung wird nur gesenkt, wenn die Chip-Temperatur die Schwelle erreicht. Ohne gültige Chip-Temperatur über 5 Minuten geht die Firmware auf die zweite Stufe (14 dBm) und schreibt eine Warnung ins Protokoll.
- **Protokoll:** Der Logger hat keine serielle Ausgabe (`baud_rate: 0`). Das Protokoll ist nur über das Netzwerk verfügbar (ESPHome, Home Assistant). J4 Stift 3 ist mit GPIO1 (TXD0) verbunden. Bei jedem Start schreibt der Bootloader dort seine Meldungen (115200 Baud), und nach einem Absturz erscheint dort auch der Fehlerbericht. Ein Gerät an J4 Stift 3 muss diese Zeichen übergehen.
- **UARTs:** DMX OUT verwendet die UART1, DMX IN die UART2. Die UART0 bleibt frei, weil ihre Sendeleitung an J4 Stift 3 liegt. Beim Übersetzen zeigt ESPHome die Warnung „dmx: transmitter mode without rts_pin“; sie trifft hier nicht zu, weil der Schalter „DMX OUT transmitter“ und der Stromwächter die Richtung steuern.
- **Temperatursensor an J4 (Option):** Die YAML-Datei enthält eine auskommentierte Option für einen Temperatursensor DS18B20 an J4 Stift 3. In der Konfiguration ist sie nicht aktiv.
- **DMX IN:** Die empfangenen Werte werden nur als Sensoren gemeldet („DMX IN Signal“, „DMX IN channel 1“, Rahmen pro Sekunde, Kanalzahl). Sie werden nicht an DMX OUT weitergegeben und schalten keinen Ausgang. Ausgewertet werden nur Pakete mit Startcode 0. Kanäle mit fehlerhaftem Stoppbit werden nicht verworfen.
- **IR-Sendezeit:** Die Firmware begrenzt den Infrarotsender auf 30 s in jeweils 60 s und auf 60 s in jeweils 10 Minuten. Dauersenden würde die Platine im geschlossenen Gehäuse zu warm werden lassen. Gezählt wird die Länge eines Codes mit Pausen und Wiederholungen, gleich ob er aus den Speicherplätzen oder aus Home Assistant kommt. Ein üblicher Fernbedienungscode dauert 0,05 bis 0,15 s. Ein Code, der eine Grenze überschreiten würde, wird nicht gesendet; das Protokoll zeigt eine Warnung, und „IR send limit“ ist eine Minute lang an. Nach einem Neustart beginnen die Zähler bei 0.

## Hinweise für die erste Platine

- Den Sensor „Chip temperature“ im geschlossenen Gehäuse beim Dauersenden messen (angenommen sind etwa 45 °C Innentemperatur) und die Schwelle `temp_grenze_wlan` in der YAML-Datei daraus festlegen. Der Wert 80 °C ist eine Annahme: Der Fühler des klassischen ESP32 ist nicht absolut abgeglichen.
- Ruhewert und Mehrstrom des Sensors „DMX OUT driver current“ an einer abgeschlossenen Leitung prüfen, und das Auslösen mit einem Kurzschluss zwischen den beiden Datenadern nur kurz.
- Die Strommessung verwendet den ADC des ESP32 an einem Pin, den sich der Taster teilt. Das Fehlerbudget lässt unter der Grenze von 100 mA einen Abstand von 8,4 mA für Laststufen; er ist berechnet, nicht gemessen.

<a name="pin-belegung-und-hinweise" id="pin-belegung-und-hinweise"></a>

<details>
<summary><b>Pin-Belegung und Hinweise</b></summary>

Die Pin-Belegung steht in der Tabelle [Pin-Belegung](../../V2.6.0/README.md#deutsch) auf der Seite der V2.6.0. Der einzige Unterschied ist GPIO39: Bei der V2.8.2 liegen dort der Taster SW1 (über R_SW 100 kΩ) und die Messung des Treiberstroms von DMX OUT (R13 470 kΩ nach 3,3 V, R_F 100 kΩ vom Shunt, C13 100 nF). Die Hinweise im Abschnitt [Hinweise für die Firmware](../../V2.6.0/README.md#deutsch) gelten für diese Konfiguration.

</details>

<a name="änderungen" id="änderungen"></a>

<details>
<summary><b>Änderungen</b></summary>

- Gegenüber der [V2.8.0](../../V2.8.0/firmware/README.md#deutsch): Die Dateinamen und die Projektversion beziehen sich auf die V2.8.2. Stromwächter von DMX OUT mit dem Taster an GPIO39. BREAK 176 µs und MAB 20 µs statt der Mindestwerte der Norm (ANSI E1.11-2024), alle 30 ms ein DMX-Rahmen auch ohne Änderung. DMX IN meldet ein verlorenes Signal nach 1,5 s statt nach 1 s. Zu Beginn eines OTA-Updates wird der Treiber nach dem letzten Rahmen abgeschaltet. Thermisches Sicherheitsnetz für die WLAN-Sendeleistung. Begrenzung der IR-Sendezeit. DMX OUT verwendet die Komponente `dmx` des ESPHome-Pull-Requests #23521 statt `dmx512`; die Rahmen enthalten jetzt immer alle 512 Kanäle.
- Dezember 2026 (Ausfall von Home Assistant): Die Firmware startet wegen einer fehlenden Verbindung nicht mehr neu. DMX OUT sendet weiter; nach der Haltezeit wird der Nebel ausgeschaltet, und alle Kanäle werden auf 0 gesetzt. Der Schalter „Fog“ wird nicht mehr als eingeschaltet angezeigt, wenn sein Start gesperrt war; vorher konnte eine Änderung der Nebeldichte den Nebel dann ohne Höchstdauer einschalten. Eine zweite Prüfung schaltet Nebel aus, der nicht durch die Höchstdauer begrenzt ist.
- Dezember 2026 (Neustart während des Sendens): Startet die Platine neu, während DMX OUT sendet, sendet sie 10 Sekunden lang den Wert 0 und schaltet danach den Sender aus. Vorher blieb die Leitung nach einem Absturz still, und ein Gerät, das die letzten Werte hält, konnte weiternebeln. Zu Beginn eines OTA-Updates werden fünf Rahmen mit dem Wert 0 gesendet statt einem. An Hardware nicht getestet.
- 31.12.2026 (Funkmodule): Beide Funkmodule werden als erste Aktion nach jedem Start zurückgesetzt (siehe „Betrieb“). Vorher geschah das erst später im Startvorgang, und im abgesicherten Modus von ESPHome (5 Minuten lang nach 10 unvollständigen Starts in Folge) gar nicht. Der ESP32 treibt die Datenleitungen GDO0 nur noch, während er sendet (`gdo0_pin`). Platinen mit einer früheren Firmware sollten diese Aktualisierung erhalten. Die Änderung ist auf keiner Platine erprobt.
- 31.12.2026 (Infrarot): Der Tastgrad des Infrarotträgers beträgt 33 % statt 50 %. Mit 50 % könnten die Infrarot-LEDs bei einer Versorgung nahe 5,5 V die Grenzen ihrer Datenblätter überschreiten. Die gerechnete Reichweite beträgt etwa 93 % der bisherigen. Strom und Reichweite sind an keiner Platine gemessen.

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
