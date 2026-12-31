# Firmware for the IR-RF-Controller V2.9.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the ESPHome configuration for revision V2.9.0 and a ready-made firmware image.

**Status:** this revision has the status design. The configuration passes the check `esphome config`. The ready-made image was compiled with ESPHome 2026.12.2. It has not been run on this board revision.

**Licence:** a firmware compiled from these files contains the C++ runtime of ESPHome, which is licensed under the GNU General Public License version 3 (GPLv3). The files in this folder are therefore licensed under the **GPLv3** (see [`LICENSE`](LICENSE) in this folder). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Files

| File | Use |
|---|---|
| `ir-rf-controller_v2.9.0_board.yaml` | All functions of the board, without network data and keys. It is included by the next two files. |
| `ir-rf-controller_v2.9.0.yaml` | Own configuration: adds the network data and the keys from `secrets.yaml` |
| `ir-rf-controller_v2.9.0_neutral.yaml` | Configuration of the ready-made firmware image. It does not need the file `secrets.yaml`. |
| `wlan_sicherheitsnetz.yaml` | Package: thermal safety net for the Wi-Fi transmit power |
| `components/cc1101_early_reset/` | Own ESPHome component: reset of both radio modules as the first action after every start |
| `components/ir_tx_limit/` | Own ESPHome component: limit of the infrared send time and control of the current limiter |
| `components/rf_tx_limit/` | Own ESPHome component: limit of the radio air time |
| `secrets.yaml.example` | Template for the file `secrets.yaml`, with placeholders |
| `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_factory.bin` | Ready-made firmware image for the first installation through USB |
| `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_ota.bin` | The same firmware as file for an OTA update |
| `SHA256SUMS` | Checksums of the two image files |
| `LICENSE-esp-idf` | Licence text of ESP-IDF (Apache License 2.0), which is contained in the firmware images |

## Functions

- Radio modules for 433 MHz and 868 MHz (CC1101): sending and receiving, learning and playback from Home Assistant (component `ir_rf_proxy`, marked as experimental by ESPHome).
- Infrared transmitter and receiver, 12 memory slots for codes that are learned on the board.
- Push button, power LED and status LED; both LEDs can be dimmed.
- Bluetooth proxy for Home Assistant.

## First installation

The ready-made image contains no network data and no encryption key. It is intended only for the first setup.

1. The board is connected to the computer with a USB cable.
2. The page [web.esphome.io](https://web.esphome.io) is opened in a browser with Web Serial support (for example Chrome or Edge). "Connect" selects the serial port, "Install" installs the file `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_factory.bin`.
3. The board opens the Wi-Fi access point "IR-RF-Controller Setup" without a password. After the connection to it, the setup page opens. There the Wi-Fi network is selected and its password is entered.
4. Home Assistant finds the board through the ESPHome integration. When the board is added, Home Assistant sets the encryption key of the API.
5. This firmware is replaced with a custom configuration (next section). Until then it accepts OTA updates without a key, so every device in the local network can install a different firmware.

**Download mode:** needed only if esptool cannot connect over USB. The BOOT button SW2 is held while the board is switched on, and is then released. This procedure is derived from the circuit and not yet tested on a board.

## Compiling the firmware

The configuration needs ESPHome 2026.12.0 or newer.

1. The file `secrets.yaml.example` is copied to `secrets.yaml` in the same folder.
2. Every value in this file is replaced: name and password of the Wi-Fi network, password of the setup access point (at least 8 characters) and encryption key of the API. The file `secrets.yaml` is not published.
3. The file `ir-rf-controller_v2.9.0.yaml` is compiled with ESPHome.
4. The firmware is installed, the first time through USB or as an OTA update. From then on, OTA updates use the encryption key of the API.

<a name="operation" id="operation"></a>

## Operation

- **Learning an infrared code:** "IR slot" selects the memory slot. "Learn IR", or the push button held for 3 to 10 seconds, starts the learning. The next complete code is stored. "IR key 01" to "IR key 12" send the codes; a short press of the push button sends the code of the selected slot.
- **Infrared send time:** at most 9 s within any 60 s and 60 s within any 10 minutes. The length of a code counts with its pauses and repeats, no matter whether it comes from the memory slots or from Home Assistant. A code that would exceed a limit is not sent; the log shows a warning, and "IR send limit" is on for one minute. After a restart the first code is possible after about one minute.
- **Current limiter of the infrared LEDs:** it is switched on only while a code is sent. If it reports a fault, "IR output fault" is on and the next code is possible after 30 s. After the fourth fault in a row the output stays off until the next restart ("IR output off").
- **Duty cycle of the infrared carrier:** 19 %. Do not raise the value: from about 22 % on, the current limiter can switch the infrared LEDs off. Codes without a carrier and codes with a carrier below 30 kHz are not sent.
- **Radio air time:** 330 s per hour at 433.92 MHz and 33 s per hour at 868.30 MHz, below the limits of ETSI EN 300 220-2 V3.1.1 for these bands. A code that would exceed the limit is not sent. "433 MHz air time" and "868 MHz air time" show how much is used.
- **Coordination of the radio modules:** while one module transmits, the receiver of the other module is set to idle, so that it reports no codes caused by crosstalk (the second harmonic of 433.92 MHz is 867.84 MHz).
- **Radio modules after a restart:** the firmware resets both modules as the first action after every start, also in the safe mode of ESPHome. After a software restart or a crash, the ESP32-S3 can keep the state of its pins until this first action, and a carrier is possible for that time if a module was transmitting; if the firmware hangs, for up to 5 seconds until the watchdog restarts the ESP32-S3. This has not been measured. In the download mode no firmware runs; there the pull-down resistors R15 and R16 of the board hold the data lines low. This is derived from the datasheet and the circuit and has not been measured.
- **Heat:** the processor runs at 160 MHz, Wi-Fi uses its power saving mode, and the Bluetooth proxy listens half of the time. At a chip temperature of 81 °C and above the firmware lowers the Wi-Fi transmit power step by step. This threshold is taken from the Multi-Controller Pro and has to be confirmed on the first board.
- **Loss of the connection:** the firmware does not restart because of a missing connection.

The [pin assignment](../README.md#pin-assignment-esp32-s3) and the [notes for the firmware](../README.md#notes-for-the-firmware) are on the page of the revision.

## Sources and licences

| Part | Source | Licence |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), package `esphome` on PyPI | C++ runtime GPLv3, Python code MIT |
| ESP-IDF | [espressif/esp-idf](https://github.com/espressif/esp-idf) (version used by ESPHome 2026.12.2: 6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., licence text in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

The firmware images contain these parts in compiled form. Their source code is available at the addresses above; the configuration files in this folder complete the corresponding source.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Firmware für den IR-RF-Controller V2.9.0

Dieser Ordner enthält die ESPHome-Konfiguration für die Fassung V2.9.0 und ein fertiges Firmware-Abbild.

**Status:** Diese Fassung hat den Status Entwurf. Die Konfiguration besteht die Prüfung `esphome config`. Das fertige Abbild wurde mit ESPHome 2026.12.2 übersetzt. Auf dieser Fassung der Platine wurde es noch nicht betrieben.

**Lizenz:** Eine aus diesen Dateien übersetzte Firmware enthält die C++-Laufzeit von ESPHome, die unter der GNU General Public License Version 3 (GPLv3) steht. Die Dateien in diesem Ordner stehen deshalb unter der **GPLv3** (siehe [`LICENSE`](LICENSE) in diesem Ordner). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Dateien

| Datei | Verwendung |
|---|---|
| `ir-rf-controller_v2.9.0_board.yaml` | Alle Funktionen der Platine, ohne Netzwerkdaten und Schlüssel. Die beiden nächsten Dateien binden sie ein. |
| `ir-rf-controller_v2.9.0.yaml` | Eigene Konfiguration: ergänzt die Netzwerkdaten und die Schlüssel aus `secrets.yaml` |
| `ir-rf-controller_v2.9.0_neutral.yaml` | Konfiguration des fertigen Firmware-Abbilds. Sie braucht die Datei `secrets.yaml` nicht. |
| `wlan_sicherheitsnetz.yaml` | Paket: thermisches Sicherheitsnetz für die WLAN-Sendeleistung |
| `components/cc1101_early_reset/` | Eigene ESPHome-Komponente: Zurücksetzen beider Funkmodule als erste Aktion nach jedem Start |
| `components/ir_tx_limit/` | Eigene ESPHome-Komponente: Begrenzung der Infrarot-Sendezeit und Steuerung des Strombegrenzers |
| `components/rf_tx_limit/` | Eigene ESPHome-Komponente: Begrenzung der Funk-Sendezeit |
| `secrets.yaml.example` | Vorlage für die Datei `secrets.yaml`, mit Platzhaltern |
| `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_factory.bin` | Fertiges Firmware-Abbild für die erste Installation über USB |
| `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_ota.bin` | Dieselbe Firmware als Datei für ein OTA-Update |
| `SHA256SUMS` | Prüfsummen der beiden Abbild-Dateien |
| `LICENSE-esp-idf` | Lizenztext von ESP-IDF (Apache License 2.0), das in den Firmware-Abbildern enthalten ist |

## Funktionen

- Funkmodule für 433 MHz und 868 MHz (CC1101): Senden und Empfangen, Anlernen und Abspielen aus Home Assistant (Komponente `ir_rf_proxy`, von ESPHome als experimentell gekennzeichnet).
- Infrarot-Sender und -Empfänger, 12 Speicherplätze für Codes, die auf der Platine angelernt werden.
- Taster, Betriebs-LED und Status-LED; beide LEDs lassen sich dimmen.
- Bluetooth-Proxy für Home Assistant.

## Erste Installation

Das fertige Abbild enthält keine Netzwerkdaten und keinen Schlüssel. Es ist nur für die erste Einrichtung gedacht.

1. Die Platine wird über ein USB-Kabel mit dem Computer verbunden.
2. Die Seite [web.esphome.io](https://web.esphome.io) wird in einem Browser mit Web-Serial-Unterstützung geöffnet (zum Beispiel Chrome oder Edge). „Connect“ wählt die serielle Schnittstelle, „Install“ spielt die Datei `IR-RF-Controller_V2.9.0_ESPHome-2026.12.2_factory.bin` auf.
3. Die Platine öffnet den WLAN-Zugangspunkt „IR-RF-Controller Setup“ ohne Passwort. Nach dem Verbinden öffnet sich die Einrichtungsseite. Dort wird das WLAN ausgewählt und das Passwort eingegeben.
4. Home Assistant findet die Platine über die ESPHome-Integration. Beim Hinzufügen setzt Home Assistant den Schlüssel für die Verschlüsselung der API.
5. Diese Firmware wird durch eine eigene Konfiguration ersetzt (nächster Abschnitt). Bis dahin nimmt sie OTA-Updates ohne Schlüssel an, jedes Gerät im lokalen Netzwerk kann also eine andere Firmware aufspielen.

**Download-Modus:** nur nötig, wenn esptool keine Verbindung über USB herstellen kann. Der Taster BOOT (SW2) wird gehalten, während die Platine eingeschaltet wird, und dann losgelassen. Dieser Ablauf ist aus der Schaltung abgeleitet und noch nicht an einer Platine getestet.

## Firmware übersetzen

Die Konfiguration braucht ESPHome 2026.12.0 oder neuer.

1. Die Datei `secrets.yaml.example` wird im selben Ordner nach `secrets.yaml` kopiert.
2. Alle Werte in dieser Datei werden ersetzt: Name und Passwort des WLANs, Passwort des Einrichtungs-Zugangspunkts (mindestens 8 Zeichen) und Schlüssel für die Verschlüsselung der API. Die Datei `secrets.yaml` wird nicht veröffentlicht.
3. Die Datei `ir-rf-controller_v2.9.0.yaml` wird mit ESPHome übersetzt.
4. Die Firmware wird aufgespielt, beim ersten Mal über USB oder als OTA-Update. Ab dann verwenden OTA-Updates den Schlüssel der API.

<a name="betrieb" id="betrieb"></a>

## Betrieb

- **Infrarotcode anlernen:** „IR slot“ wählt den Speicherplatz. „Learn IR“ oder ein Druck von 3 bis 10 Sekunden auf den Taster startet das Anlernen. Der nächste vollständige Code wird gespeichert. „IR key 01“ bis „IR key 12“ senden die Codes; ein kurzer Druck auf den Taster sendet den Code des gewählten Speicherplatzes.
- **Infrarot-Sendezeit:** höchstens 9 s innerhalb von 60 s und 60 s innerhalb von 10 Minuten. Die Länge eines Codes zählt mit Pausen und Wiederholungen, egal ob er aus den Speicherplätzen oder aus Home Assistant kommt. Ein Code, der eine Grenze überschreiten würde, wird nicht gesendet; das Protokoll zeigt eine Warnung, und „IR send limit“ ist eine Minute lang an. Nach einem Neustart ist der erste Code nach etwa einer Minute möglich.
- **Strombegrenzer der Infrarot-LEDs:** Er ist nur eingeschaltet, während ein Code gesendet wird. Meldet er einen Fehler, ist „IR output fault“ an, und der nächste Code ist nach 30 s möglich. Nach dem vierten Fehler in Folge bleibt der Ausgang bis zum nächsten Neustart aus („IR output off“).
- **Tastverhältnis des Infrarot-Trägers:** 19 %. Der Wert darf nicht erhöht werden: Ab etwa 22 % kann der Strombegrenzer die Infrarot-LEDs abschalten. Codes ohne Träger und Codes mit einem Träger unter 30 kHz werden nicht gesendet.
- **Funk-Sendezeit:** 330 s je Stunde bei 433,92 MHz und 33 s je Stunde bei 868,30 MHz, unter den Grenzen der ETSI EN 300 220-2 V3.1.1 für diese Bänder. Ein Code, der die Grenze überschreiten würde, wird nicht gesendet. „433 MHz air time“ und „868 MHz air time“ zeigen, wie viel verbraucht ist.
- **Abstimmung der Funkmodule:** Während ein Modul sendet, wird der Empfänger des anderen Moduls stillgelegt, damit er keine Codes durch Übersprechen meldet (die zweite Oberwelle von 433,92 MHz liegt bei 867,84 MHz).
- **Funkmodule nach einem Neustart:** Die Firmware setzt beide Module nach jedem Start als Erstes zurück, auch im abgesicherten Modus von ESPHome. Nach einem Software-Neustart oder einem Absturz kann der ESP32-S3 den Zustand seiner Anschlüsse bis zu dieser ersten Aktion behalten, und in dieser Zeit ist ein Träger möglich, wenn gerade ein Modul gesendet hat; bei hängender Firmware bis zu 5 Sekunden, bis der Watchdog den ESP32-S3 neu startet. Das ist nicht gemessen. Im Download-Modus läuft keine Firmware; dort halten die Widerstände R15 und R16 der Platine die Datenleitungen auf 0 V. Das ist aus Datenblatt und Schaltung abgeleitet und nicht gemessen.
- **Wärme:** Der Prozessor läuft mit 160 MHz, das WLAN nutzt seinen Stromsparmodus, und der Bluetooth-Proxy hört die halbe Zeit zu. Ab einer Chiptemperatur von 81 °C senkt die Firmware die WLAN-Sendeleistung schrittweise. Diese Schwelle stammt vom Multi-Controller Pro und muss an der ersten Platine bestätigt werden.
- **Ausfall der Verbindung:** Die Firmware startet wegen einer fehlenden Verbindung nicht neu.

Die [Pinbelegung](../README.md#pinbelegung-esp32-s3) und die [Hinweise zur Firmware](../README.md#hinweise-zur-firmware) stehen auf der Seite der Fassung.

## Quellen und Lizenzen

| Teil | Quelle | Lizenz |
|---|---|---|
| ESPHome 2026.12.2 | [esphome/esphome](https://github.com/esphome/esphome), Paket `esphome` auf PyPI | C++-Laufzeit GPLv3, Python-Code MIT |
| ESP-IDF | [espressif/esp-idf](https://github.com/espressif/esp-idf) (von ESPHome 2026.12.2 verwendete Version: 6.1.1) | Apache 2.0, Copyright Espressif Systems (Shanghai) Co., Ltd., Lizenztext in [`LICENSE-esp-idf`](LICENSE-esp-idf) |

Die Firmware-Abbilder enthalten diese Teile in übersetzter Form. Ihr Quelltext ist unter den Adressen oben verfügbar; die Konfigurationsdateien in diesem Ordner vervollständigen den zugehörigen Quelltext.

</details>
