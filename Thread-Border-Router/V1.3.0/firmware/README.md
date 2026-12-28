<a name="firmware-for-thread-border-router-v13" id="firmware-for-thread-border-router-v13"></a>

# Firmware for Thread Border Router V1.3.0

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This folder contains the firmware sources and ready-made images for revision V1.3.0. The firmware is the same as for V1.2.0: the sources and the content of the images are unchanged, only the file names of the images carry the new revision. The comments in the sources and the name of the settings menu still say V1.2.0.

**Status:** design. The firmware compiles with ESP-IDF 5.5.6 and the ESP Thread Border Router SDK (commit see "Sources and licences"); the images in this folder are the result of this build. The firmware has not been run on this board or on any other hardware. Everything below describes the intended behaviour.

**Licence:** the files written for this board are licensed under the **Apache License 2.0** (see [`LICENSE`](LICENSE)). The files taken from Espressif keep their licence (Apache License 2.0 or CC0-1.0, noted in the head of each file). The ready-made images contain further components; their licences are listed in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md). The licence of the boards (CC BY-NC-SA 4.0) does not apply to this folder.

## Choice of the firmware

The board follows the hardware reference of Espressif for a Thread border router: an ESP32-S3 runs the border router, an ESP32-H2 works as radio co-processor (RCP), both connected through a UART, two lines for reset and boot of the ESP32-H2, four lines for the radio coexistence, and a W5500 for Ethernet on the same GPIOs as the Sub-Ethernet board of Espressif. The firmware is therefore built from the official software for this hardware:

- **ESP32-S3:** example `basic_thread_border_router` of the [ESP Thread Border Router SDK](https://github.com/espressif/esp-thread-br) (esp-thread-br), with the changes for this board described below.
- **ESP32-H2:** example `ot_rcp` of [ESP-IDF](https://github.com/espressif/esp-idf/tree/v5.5.6/examples/openthread/ot_rcp).

Reasons:

- Espressif documents that its border router offers the same REST API as the OpenThread border router ot-br-posix and can be added to Home Assistant with the integration "OpenThread Border Router" ([documentation](https://docs.espressif.com/projects/esp-thread-br/en/latest/codelab/home_assistant.html)). Home Assistant can then read and set the Thread network of the board.
- The SDK supports Ethernet with the W5500 as backbone, the update of the ESP32-H2 by the ESP32-S3 and the external coexistence (PTA) between Wi-Fi and Thread.

Alternatives that were checked:

- **ESPHome** (component `openthread` with `border_router`, source of December 2026): it supports an external RCP and an Ethernet backbone. It offers no REST API for the Home Assistant integration "OpenThread Border Router", it cannot update the firmware of the ESP32-H2, and it has no setting for the external coexistence with an RCP. It is therefore not used.
- **Home Assistant add-on "OpenThread Border Router" with the board as radio only:** the add-on would then be the border router, and the board would only pass the radio data to it over the network. Espressif offers no firmware for this, and the functions of the board (Ethernet, PoE, coexistence) would remain unused. This way is not used either.

## Two builds: Ethernet or Wi-Fi

| Build | Backbone | Wi-Fi of the ESP32-S3 | External coexistence |
|---|---|---|---|
| `eth` (default) | Ethernet through the RJ45 socket J3 (W5500), supply through PoE or USB-C | not started | off on both chips |
| `wifi` | Wi-Fi of the ESP32-S3 | on, maximum transmit power 20 dBm (default of ESP-IDF) | on, 4 wires, ESP32-S3 leader, ESP32-H2 follower |

Each build contains its own RCP image for the ESP32-H2. The ESP32-S3 compares the version of the RCP image in its flash with the firmware running on the ESP32-H2 at every start and updates the ESP32-H2 if they differ. A change from one build to the other therefore also changes the firmware of the ESP32-H2.

## Files

| File | Use |
|---|---|
| `Thread-Border-Router_V1.3.0_eth_factory.bin` | Ready-made image for the first installation through USB-C, Ethernet build. Written to address 0x0. Contains bootloader, partition table, application, web interface and the RCP image. |
| `Thread-Border-Router_V1.3.0_eth_ota_with_rcp_image.bin` | The same firmware as update file for the network update (application of the ESP32-S3 and RCP image) |
| `Thread-Border-Router_V1.3.0_eth_rcp-esp32h2_factory.bin` | RCP image of the Ethernet build as complete image for the ESP32-H2 (address 0x0). Only needed for a manual installation on the ESP32-H2; normally the ESP32-S3 installs it. |
| `Thread-Border-Router_V1.3.0_wifi_*.bin` | The same three files for the Wi-Fi build |
| `SHA256SUMS` | SHA-256 check sums of the images and the partition tables |
| `host/` | Sources of the ESP32-S3 firmware (ESP-IDF project) |
| `rcp/` | Sources of the ESP32-H2 firmware (ESP-IDF project) |
| `build.ps1` | Build script (Windows PowerShell) for both chips and both builds |
| `scan_images.py` | Check of files for user folders, private addresses and further strings (option `--patterns <file>`) before publishing |
| `dependencies.lock` | Versions of the components that the ESP-IDF component manager used for the images (local paths shortened to `<...>`) |
| `sdkconfig_*` | Complete configuration of each image (local build path shortened to `<...>`) |
| [`LICENSE`](LICENSE), [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md), [`licenses/`](licenses/) | Licence texts |

The images contain no Wi-Fi network, no Thread network key and no password. A new Thread network is formed with random keys at the first start (section "Thread network and channel").

<a name="pin-assignment" id="pin-assignment"></a>

<details>
<summary><b>Pin assignment</b></summary>

ESP32-S3-WROOM-1-N8R2 (U5) and ESP32-H2-MINI-1U (U9), net names as in the schematic of the board.

| ESP32-S3 GPIO | Net | Function | ESP32-H2 |
|---|---|---|---|
| 17 | RCP_RX | UART RX of the S3, data from the H2 (R52 220 ohm) | TXD0 (GPIO24) |
| 18 | RCP_TX | UART TX of the S3, data to the H2 (R51 220 ohm), 460800 baud | RXD0 (GPIO23) |
| 7 | RCP_RST | Reset of the H2 (R47) | EN |
| 8 | RCP_BOOT | Download mode of the H2 (R50) | GPIO9 |
| 12 | COEX_REQ | Coexistence request (Wi-Fi build only) | GPIO0 |
| 13 | COEX_GRANT | Coexistence grant (Wi-Fi build only) | GPIO1 |
| 10 | COEX_PRI | Coexistence priority (Wi-Fi build only) | GPIO2 |
| 11 | COEX_TX | Coexistence Wi-Fi transmit line (Wi-Fi build only) | GPIO3 |
| 21 | ETH_SCK_M | W5500 SPI clock (R25 33 ohm), 36 MHz | – |
| 45 | ETH_MOSI_M | W5500 MOSI (R26 33 ohm). Strapping pin. | – |
| 38 | ETH_MISO | W5500 MISO (R29 33 ohm) | – |
| 41 | ETH_CS | W5500 chip select | – |
| 39 | ETH_INT | W5500 interrupt | – |
| 40 | ETH_RST | W5500 reset | – |
| 48 | LED_STAT | Status LED LED1 (R22 330 ohm), PWM | – |
| 47 | LAN_LED | Anodes of both LEDs of the RJ45 socket J3, PWM, never below 5 % | – |
| 19 / 20 | USB_DN / USB_DP | USB-C J1 (USB-Serial/JTAG): console, log and first installation | – |
| 0 | BOOT | BOOT button SW1, test pad TP3. Strapping pin. Not used by the firmware. | – |
| 43 / 44 | U0TX / U0RX | UART0, test pads TP5 / TP6. Boot messages of the ROM. Not used by the firmware. | – |

</details>

## Functions

- Thread border router: bidirectional IPv6 between the Thread network and the backbone, service registration (SRP) and mDNS proxy, multicast forwarding, NAT64 (functions of the SDK).
- Web interface and REST API on port 80 (`http://<address>/` or `http://thread-br-xxxx.local/`, where `xxxx` are the last four hex digits of the MAC address). Home Assistant uses the REST API.
- Status LED, dimmable LEDs of the RJ45 socket, console command `tbr` for the board settings, network update with password.

## Thread network and channel

At the first start (no stored Thread network) the board forms a new Thread network: random network key, random PAN ID and extended PAN ID, network name `TBR-XXXX`, **channel 25**.

The channel can be changed in three ways:

- **When the network is formed:** the console command `tbr channel <11-26>` sets the channel that the board uses when it forms a new network (no stored network). The web interface of the board can also form a new network with a chosen channel.
- **Through Home Assistant:** for a network of the integration "OpenThread Border Router", Home Assistant offers a channel change in its Thread settings. It sends a pending dataset through the REST API (`PUT /node/dataset/pending`), which the SDK supports; the devices of the network follow after the delay set in the dataset. This has not been tried with this board.
- **Joining a network:** if the board joins an existing Thread network (for example the preferred network of Home Assistant), the channel of that network applies.

Why channel 25: Thread uses the 2.4 GHz band like Wi-Fi. A Wi-Fi channel occupies about 20 MHz, a Thread channel 2 MHz. In most places Wi-Fi uses the non-overlapping channels 1, 6 and 11 (2401 to 2423, 2426 to 2448 and 2451 to 2473 MHz). Thread channel 25 (2475 MHz) lies above Wi-Fi channel 11 and therefore outside all three of them, with the largest distance to the channels 1 and 6. Channels 15 (2425 MHz) and 20 (2450 MHz) lie in the gaps between the Wi-Fi channels 1, 6 and 11 and are an alternative. Where Wi-Fi uses channel 12 or 13, channel 15 or 20 is the better choice. The channel should be chosen from the Wi-Fi channels actually used at the place of installation. The 25-MHz crystal of the W5500 has harmonics at 2425, 2450 and 2475 MHz (channels 15, 20 and 25); the effect on the reception has not been measured.

## Transmit power

Both radios get an explicitly set transmit power. The default is the standard value of the modules, as on the other boards; a lower value is an option only after a measurement of the radiated power with the antenna used. The values are switches in `host/sdkconfig.defaults` and `host/sdkconfig.defaults.wifi` (menu "Thread Border Router V1.2.0 board") and can also be changed at run time:

- **ESP32-H2 (Thread): 20 dBm** (`CONFIG_TBR_THREAD_TX_POWER_DBM`). This is the value that the ESP32-H2 uses without a setting (top step of its power table, as in `ot_rcp` and esp-thread-br). The ESP32-S3 sends the value to the RCP after every start and after every reset of the RCP. Change: `tbr txpower thread <-24..20>`. The radio uses the next step of its power table. The gain of the antenna connected to the U.FL socket adds to this value; the permitted radiated power (EIRP) at the place of use must not be exceeded.
- **ESP32-S3 (Wi-Fi, Wi-Fi build only): 20 dBm** maximum, the default of ESP-IDF (`CONFIG_ESP_PHY_MAX_WIFI_TX_POWER` and `CONFIG_TBR_WIFI_TX_POWER_DBM`, applied at run time after every Wi-Fi start). Change: `tbr txpower wifi <2..20>`. In the Ethernet build Wi-Fi is not started.

## Radio coexistence

In the Wi-Fi build both chips transmit in the same band. The external coexistence of Espressif (PTA) is switched on with 4 wires: the ESP32-S3 is the leader, the ESP32-H2 the follower. The settings (names checked in the source of ESP-IDF 5.5.6):

- both chips: `CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE=y`, `CONFIG_EXTERNAL_COEX_WIRE_TYPE=3` (4 wires)
- ESP32-S3: `CONFIG_EXTERNAL_COEX_WORK_MODE_LEADER=y`, request 12, grant 13, priority 10, tx line 11
- ESP32-H2: `CONFIG_EXTERNAL_COEX_WORK_MODE_FOLLOWER=y`, request 0, grant 1, priority 2, tx line 3

The generated configuration also contains `CONFIG_EXTERNAL_COEX_ENABLE=y`; this is the older name of `CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE`, which ESP-IDF keeps for compatibility (`sdkconfig.rename`).

In the Ethernet build the coexistence is off on both chips, because the Wi-Fi of the ESP32-S3 does not transmit.

## LEDs

- **Status LED LED1:** short flash once per second: no backbone connection (no IP address). On 0.5 s, off 0.5 s: backbone connected, Thread network not joined. Steady on: Thread network active (child, router or leader). Fast flashing: network update running. Two short flashes per second: service mode (see Restart after a hang). Brightness: `tbr led stat <0-100>` (default 30 %).
- **LEDs of the RJ45 socket:** driven by the W5500 (link and activity); the firmware sets only their brightness through GPIO47: `tbr led lan <5-100>` (default 30 %). The value cannot be set below 5 %, because GPIO47 must not stay low: with GPIO47 low and a W5500 output high, the LEDs of the socket would see a reverse voltage.

The LED is not visible from outside the enclosure (no opening in the lid).

## First installation

The firmware is installed through the USB-C port J1. The ESP32-H2 needs no separate installation: at the first start the ESP32-S3 finds no matching firmware on the ESP32-H2 and installs the RCP image itself through the lines RCP_RST and RCP_BOOT. This procedure is derived from the circuit and the SDK and is not yet tested on a board.

1. The board is connected to the computer with a USB cable. PoE is not connected during the installation.
2. The file `Thread-Border-Router_V1.3.0_eth_factory.bin` is written to address 0x0, for example with esptool (`esptool.py --chip esp32s3 write_flash 0x0 Thread-Border-Router_V1.3.0_eth_factory.bin`) or in a browser with Web Serial support on the page [ESP Tool](https://espressif.github.io/esptool-js/).
3. The first start takes longer, because the ESP32-S3 installs the firmware of the ESP32-H2. The log on the USB console shows the progress.

### Download mode

Normally esptool switches the ESP32-S3 into download mode through the built-in USB interface (USB-Serial/JTAG). If that fails: the BOOT button SW1 is held while the USB cable is plugged in, then released. The board has no reset button; the reset line is available at test pad TP2 (EN).

## Setup in Home Assistant

Requirement: the board and Home Assistant are in the same network segment. Router advertisements (IPv6) and mDNS do not pass routers or VLAN boundaries.

1. The board is connected to the network through the RJ45 socket and gets its IPv4 address by DHCP. The address is shown in the router or in the log on the USB console.
2. In Home Assistant: Settings, Devices & services, Add integration, "OpenThread Border Router". As URL `http://<address>:80` is entered.
3. In the integration "Thread" the network of the board can be selected as preferred network. If Home Assistant already has a preferred Thread network, the board can be moved into that network from the Thread settings of Home Assistant; it then uses the channel of that network.

These steps follow the documentation of Espressif and Home Assistant and have not been carried out with this board.

**Security note:** the web interface and the REST API on port 80 have no access control (design of the SDK). Every device in the local network can read and change the Thread network through them.

### Wi-Fi build

The Wi-Fi build contains no Wi-Fi network. At the first start the board waits until the Wi-Fi network is entered on the USB console with `tbr wifi <network> <password>` (for an open network without password). The board stores the network in its flash (NVS), connects and then starts the border router. If the stored network cannot be reached, the board restarts after 10 seconds and tries again; in this time a different network can be entered with `tbr wifi` or the stored one deleted with `tbr wifi --clear`. The setup page of the SDK through an open access point is not used. For the setup in Home Assistant the address in the Wi-Fi network applies.

## Network update

The board accepts the update file `..._ota_with_rcp_image.bin` over the network (Ethernet or Wi-Fi). The file contains the application of the ESP32-S3 and the RCP image; after the update the board restarts and updates the ESP32-H2 if necessary.

1. Once, on the USB console: a computer is connected to the USB-C port and a serial terminal is opened on the new port. The command `tbr ota-password <password>` stores the password (8 to 64 characters). Without a password the board refuses every update with the answer `403 Forbidden`, also in service mode. A board that is only connected to the network can therefore not be updated before this step has been done once.
2. Upload, for example with curl:
   `curl -u ota:<password> --data-binary @Thread-Border-Router_V1.3.0_eth_ota_with_rcp_image.bin http://<address>:8032/ota`
3. The board answers when the file is written and restarts after about 1.5 seconds. If the ESP32-H2 needs its new firmware, the board restarts once more.
4. The new firmware runs on trial for the first 5 minutes. It counts as good when it has run for 5 minutes, the board has an IP address and the update server answers. If the board crashes or loses its supply before that, the previous firmware starts again, including the matching firmware of the ESP32-H2. The supply is therefore not switched off during these 5 minutes. If the board cannot be reached after an update, switching the supply off and on brings the previous firmware back. In the Wi-Fi build, waiting for a missing Wi-Fi network does not end the trial; the board then tries again at growing intervals of up to 15 minutes, and at once after new credentials have been entered with `tbr wifi`. During the trial the board refuses a further update (`409 Conflict`). `http://<address>:8032/ota` shows whether the trial is still running.

The return to the previous firmware is done by the bootloader. The bootloader is only installed over USB-C, not with a network update. A board that was installed with the firmware V1.1.0 and updated over the network runs the new firmware without this protection; it needs one installation of the `factory` image over USB-C. This installation deletes the stored Thread network and the Wi-Fi credentials.

The connection is not encrypted (plain HTTP with basic authentication). The update server is meant for a trusted local network. `tbr ota-password --clear` deletes the password and switches the network update off. If the update fails, the running firmware stays active.

## Restart after a hang

- **Watchdog:** if a program part occupies a processor core of the ESP32-S3 or the ESP32-H2 for longer than 30 seconds, this chip restarts. The time is longer than every step of the normal operation that is known from the source code (network update, start of the Thread network, restart of the Ethernet chip). A program part that only waits without occupying the core is not detected.
- **Service mode:** after three restarts in a row caused by the watchdog or a crash, each within 5 minutes after the start, the ESP32-S3 starts only the backbone (Ethernet or Wi-Fi) and the update server. Thread, the web interface and the console commands are off. A new firmware can be installed over the network, provided that a password for the network update is stored. After 15 minutes the board restarts and tries the normal start again. Switching the supply off and on also ends the service mode.
- The values are in the menu of the board (`idf.py menuconfig`) and in `host/sdkconfig.defaults`.

## Damaged storage

If the storage of the ESP32-S3 cannot be read, the board tries it a second time, then erases it and creates it again. The board keeps copies in a separate storage area: the data of the active Thread network, the password of the network update, the settings of the command `tbr` and the Wi-Fi credentials. After the repair it takes the Thread network from the copy, so the Thread devices do not have to be added again.

- The copy of the Thread network is only written when the network data change. It has a check value and the version time of the network data; `tbr` shows this time, never the network key.
- The copy is only used after such a repair. An existing network is never replaced by it.
- If the network is deleted on purpose (`ot factoryreset`, installation of the `factory` image), the copy is deleted at the next start and the board forms a new network.
- `tbr factory-reset` deletes everything that is stored, including the copies and the password, and restarts the board. `tbr ota-password --clear` and `tbr wifi --clear` delete single entries. The password, the settings and the copy of the Wi-Fi credentials stay stored when the `factory` image is installed over USB-C. The board is reset with `tbr factory-reset` before it is given away.
- The copies, like the storage itself, are not encrypted. A person who has the board can read them.
- On a board that was installed with the firmware V1.1.0 and updated over the network the separate area does not exist. There everything is lost when the storage is damaged, and a new Thread network is formed.

## Console

The USB-C port provides a console (USB-Serial/JTAG; the baud rate setting of the terminal has no effect). Commands of OpenThread start with `ot` (for example `ot state`, `ot dataset active`, `ot txpower`). The command `tbr` shows and changes the board settings; all values are stored in the flash and survive a restart and an update:

| Command | Effect |
|---|---|
| `tbr` | shows firmware, backbone and all settings |
| `tbr led stat <0-100>` | brightness of the status LED |
| `tbr led lan <5-100>` | brightness of the LEDs of the RJ45 socket |
| `tbr txpower thread <-24..20>` | transmit power of the ESP32-H2 in dBm |
| `tbr txpower wifi <2..20>` | maximum transmit power of the Wi-Fi in dBm (Wi-Fi build only) |
| `tbr channel <11-26>` | channel for a new Thread network formed by the board |
| `tbr ota-password <password>` / `--clear` | password of the network update |
| `tbr factory-reset` | deletes everything that is stored and restarts the board |
| `tbr wifi <network> [<password>]` / `--clear` | stores or deletes the Wi-Fi network (Wi-Fi build only) |

The OpenThread command `ot txpower` changes the transmit power only until the next start.

## Supply: change from PoE to USB-C

When the board is supplied through PoE and USB-C at the same time, PoE has priority. If PoE fails, the board changes to USB-C; during this change the supply is interrupted for a few milliseconds and **the board restarts**. This follows from the priority circuit of the two electronic fuses (see the documentation of the board). The firmware starts again by itself; the Thread network is kept.

## Compiling the firmware

Versions used for the images: ESP-IDF 5.5.6 (as recommended by the SDK at this commit), esp-thread-br commit `19fa16788f4a098563f66cbdcdf3cb8fd3505413` of the branch `main` (16 December 2026), component versions as in `dependencies.lock`.

Why no release of esp-thread-br: the newest release `v1.3` (January 2026) recommends ESP-IDF 5.5.2 and does not build with ESP-IDF 5.5.6. Its component `esp_ot_cli_extension` 1.5.0 requires `espressif/iperf` 0.1.x, while `ot_examples_common` of ESP-IDF 5.5.6 requires `espressif/iperf-cmd` 1.0.x and with it `espressif/iperf` 1.0.x; the component manager finds no solution. ESP-IDF 5.5.6 is used for its newer fixes, so the commit of `main` that recommends this version is used instead.

1. ESP-IDF 5.5.6 is installed for the targets esp32s3 and esp32h2 (`install.bat esp32s3,esp32h2`).
2. The script is started in PowerShell:
   `.\build.ps1 -IdfPath <ESP-IDF folder> -WorkDir <work folder> -OutDir <output folder>`
   Option `-Variants eth` or `-Variants wifi` builds only one build. The script clones esp-thread-br at the commit above and esp-serial-flasher at tag `v1.11.0`, builds the RCP for the ESP32-H2 first and then the border router for the ESP32-S3 with this RCP image. A build takes 3 to 6 minutes per build on a current PC.
   On Windows the work folder and the component cache need short paths (for example `C:\tbr\work`), because ESP-IDF builds exceed the Windows path limit of 260 characters otherwise. For the same reason esp-serial-flasher is taken from its git tag: the archive of version 1.11.0 in the component registry contains test files with very long paths.
3. The settings are in `host/sdkconfig.defaults` (common), `host/sdkconfig.defaults.eth` and `host/sdkconfig.defaults.wifi` (backbone), `rcp/sdkconfig.defaults*` and in the menu "Thread Border Router V1.2.0 board" (`idf.py menuconfig`).

<a name="changes-against-the-examples-of-espressif" id="changes-against-the-examples-of-espressif"></a>

<details>
<summary><b>Changes against the examples of Espressif</b></summary>

- Ethernet build as default, with the W5500 pins of this board (identical to the Sub-Ethernet board of Espressif); Wi-Fi is not started.
- Wi-Fi build with external coexistence on both chips; no Wi-Fi network in the image, setup through the console command `tbr wifi` instead of the open setup access point; no immediate restart loop while no network is stored.
- Fixed channel for a new Thread network instead of a random one, network name `TBR-XXXX`.
- Explicitly set transmit power for both radios (module defaults, switch in the configuration).
- LEDC dimming of LED_STAT (GPIO48) and LAN_LED (GPIO47) with status patterns.
- Network update through HTTP upload with password; the command `ot ota` (download from an HTTPS server with a certificate built into the image) is switched off.
- Watchdog with restart, and a service mode against an endless restart loop (see above).
- Trial of a new firmware with a return to the previous one, and a separate storage area for the settings of the board (see above).
- mDNS host name with the MAC address, so that several boards in one network have different names.

</details>

## Not tested

The revision has the status design. Not tested is therefore everything that needs hardware, in particular: start of the firmware, Ethernet with the W5500 at 36 MHz on this board, the installation of the ESP32-H2 by the ESP32-S3, the coexistence, the transmit power settings, the LED patterns, the watchdog and the service mode, the network update with the trial and the return to the previous firmware, the repair of a damaged storage, the Wi-Fi setup through the console and the use in Home Assistant.

## Sources and licences

| Part | Version | Source | Licence |
|---|---|---|---|
| ESP Thread Border Router SDK (esp-thread-br): example `basic_thread_border_router`, components `esp_ot_br_server` (web interface, REST API) and `esp_rcp_update` (1.7.0) | commit `19fa1678` | [espressif/esp-thread-br](https://github.com/espressif/esp-thread-br/tree/19fa16788f4a098563f66cbdcdf3cb8fd3505413) | Apache-2.0; example code CC0-1.0 |
| ESP-IDF, example `ot_rcp`, component `ot_examples_common`, `protocol_examples_common` | v5.5.6 | [espressif/esp-idf](https://github.com/espressif/esp-idf/tree/v5.5.6) | Apache-2.0; example code CC0-1.0; contained third-party components see `THIRD_PARTY_NOTICES.md` |
| Components from the ESP component registry (`esp_ot_cli_extension`, `mdns`, `iperf`, `iperf-cmd`) | versions in `dependencies.lock` | [components.espressif.com](https://components.espressif.com) | Apache-2.0 |
| esp-serial-flasher | tag `v1.11.0` | [espressif/esp-serial-flasher](https://github.com/espressif/esp-serial-flasher/tree/v1.11.0) | Apache-2.0 |
| Files written for this board (`host/components/tbr_board`, `build.ps1`, `scan_images.py`) and the changes in `host/main/tbr_main.c` | this folder | this folder | Apache-2.0 |
| Changes in `host/components/tbr_border_router` (copy of the CC0 example code) | this folder | this folder | CC0-1.0, like the original |

The images in this folder were built from exactly these sources with `build.ps1`.

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

<a name="firmware-für-den-thread-border-router-v13" id="firmware-für-den-thread-border-router-v13"></a>

# Firmware für den Thread Border Router V1.3.0

Dieser Ordner enthält die Quellen der Firmware und fertige Abbilder für die Fassung V1.3.0. Die Firmware ist dieselbe wie für die V1.2.0: Quellen und Inhalt der Abbilder sind unverändert, nur die Dateinamen der Abbilder tragen die neue Fassung. Die Kommentare in den Quellen und der Name des Einstellungsmenüs nennen weiter die V1.2.0.

**Status:** Entwurf. Die Firmware lässt sich mit ESP-IDF 5.5.6 und dem ESP Thread Border Router SDK bauen (Commit siehe „Quellen und Lizenzen“); die Abbilder in diesem Ordner sind das Ergebnis dieses Baus. Die Firmware ist weder auf dieser Platine noch auf anderer Hardware gelaufen. Alles Folgende beschreibt das vorgesehene Verhalten.

**Lizenz:** Die für diese Platine geschriebenen Dateien stehen unter der **Apache License 2.0** (siehe [`LICENSE`](LICENSE)). Die von Espressif übernommenen Dateien behalten ihre Lizenz (Apache License 2.0 oder CC0-1.0, im Kopf jeder Datei angegeben). Die fertigen Abbilder enthalten weitere Bestandteile; deren Lizenzen stehen in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md). Die Lizenz der Platinen (CC BY-NC-SA 4.0) gilt für diesen Ordner nicht.

## Wahl der Firmware

Die Platine folgt der Hardware-Referenz von Espressif für einen Thread Border Router: Ein ESP32-S3 betreibt den Border Router, ein ESP32-H2 arbeitet als Funk-Coprozessor (RCP). Beide sind über einen UART verbunden, dazu kommen zwei Leitungen für Reset und Boot des ESP32-H2, vier Leitungen für die Funk-Koexistenz und ein W5500 für Ethernet an denselben GPIOs wie bei der Sub-Ethernet-Platine von Espressif. Die Firmware entsteht deshalb aus der offiziellen Software für diese Hardware:

- **ESP32-S3:** Beispiel `basic_thread_border_router` des [ESP Thread Border Router SDK](https://github.com/espressif/esp-thread-br) (esp-thread-br), mit den unten beschriebenen Änderungen für diese Platine.
- **ESP32-H2:** Beispiel `ot_rcp` aus [ESP-IDF](https://github.com/espressif/esp-idf/tree/v5.5.6/examples/openthread/ot_rcp).

Gründe:

- Laut Espressif bietet der Border Router dieselbe REST-API wie der OpenThread Border Router ot-br-posix und lässt sich in Home Assistant mit der Integration „OpenThread Border Router“ einbinden ([Dokumentation](https://docs.espressif.com/projects/esp-thread-br/en/latest/codelab/home_assistant.html)). Home Assistant kann das Thread-Netz der Platine dann lesen und setzen.
- Das SDK unterstützt Ethernet mit dem W5500 als Backbone, das Aktualisieren des ESP32-H2 durch den ESP32-S3 und die externe Koexistenz (PTA) zwischen WLAN und Thread.

Geprüfte Alternativen:

- **ESPHome** (Komponente `openthread` mit `border_router`, Quelltext vom Dezember 2026): unterstützt einen externen RCP und Ethernet als Backbone. Es bietet keine REST-API für die Home-Assistant-Integration „OpenThread Border Router“, kann die Firmware des ESP32-H2 nicht aktualisieren und hat keine Einstellung für die externe Koexistenz mit einem RCP. Daher nicht verwendet.
- **Home-Assistant-Add-on „OpenThread Border Router“ mit der Platine nur als Funkteil:** Dann wäre das Add-on der Border Router, und die Platine würde nur die Funkdaten über das Netz weiterreichen. Espressif bietet dafür keine Firmware, und die Funktionen der Platine (Ethernet, PoE, Koexistenz) blieben ungenutzt. Auch dieser Weg wird nicht verwendet.

## Zwei Varianten: Ethernet oder WLAN

| Variante | Backbone | WLAN des ESP32-S3 | Externe Koexistenz |
|---|---|---|---|
| `eth` (Standard) | Ethernet über die RJ45-Buchse J3 (W5500), Versorgung über PoE oder USB-C | wird nicht gestartet | auf beiden Chips aus |
| `wifi` | WLAN des ESP32-S3 | an, höchstens 20 dBm Sendeleistung (Vorgabe von ESP-IDF) | an, 4 Leitungen, ESP32-S3 Leader, ESP32-H2 Follower |

Jede Variante enthält ihr eigenes RCP-Abbild für den ESP32-H2. Der ESP32-S3 vergleicht bei jedem Start die Version des RCP-Abbilds in seinem Flash mit der Firmware auf dem ESP32-H2 und aktualisiert den ESP32-H2, wenn sie abweichen. Ein Wechsel der Variante ändert deshalb auch die Firmware des ESP32-H2.

## Dateien

| Datei | Verwendung |
|---|---|
| `Thread-Border-Router_V1.3.0_eth_factory.bin` | Fertiges Abbild für die Erstinstallation über USB-C, Ethernet-Variante. Wird an Adresse 0x0 geschrieben. Enthält Bootloader, Partitionstabelle, Anwendung, Weboberfläche und das RCP-Abbild. |
| `Thread-Border-Router_V1.3.0_eth_ota_with_rcp_image.bin` | Dieselbe Firmware als Datei für die Aktualisierung über das Netz (Anwendung des ESP32-S3 und RCP-Abbild) |
| `Thread-Border-Router_V1.3.0_eth_rcp-esp32h2_factory.bin` | RCP-Abbild der Ethernet-Variante als vollständiges Abbild für den ESP32-H2 (Adresse 0x0). Nur für eine Installation von Hand auf dem ESP32-H2; normalerweise installiert es der ESP32-S3. |
| `Thread-Border-Router_V1.3.0_wifi_*.bin` | Dieselben drei Dateien für die WLAN-Variante |
| `SHA256SUMS` | SHA-256-Prüfsummen der Abbilder und der Partitionstabellen |
| `host/` | Quellen der Firmware des ESP32-S3 (ESP-IDF-Projekt) |
| `rcp/` | Quellen der Firmware des ESP32-H2 (ESP-IDF-Projekt) |
| `build.ps1` | Bauskript (Windows PowerShell) für beide Chips und beide Varianten |
| `scan_images.py` | Prüfung von Dateien auf Benutzerordner, private Adressen und weitere Zeichenketten (Option `--patterns <Datei>`) vor dem Veröffentlichen |
| `dependencies.lock` | Versionen der Komponenten, die der ESP-IDF-Komponentenmanager für die Abbilder verwendet hat (lokale Pfade zu `<...>` gekürzt) |
| `sdkconfig_*` | Vollständige Konfiguration jedes Abbilds (lokaler Baupfad zu `<...>` gekürzt) |
| [`LICENSE`](LICENSE), [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md), [`licenses/`](licenses/) | Lizenztexte |

Die Abbilder enthalten kein WLAN, keinen Thread-Netzwerkschlüssel und kein Passwort. Beim ersten Start entsteht ein neues Thread-Netz mit zufälligen Schlüsseln (Abschnitt „Thread-Netz und Kanal“).

<a name="pinbelegung" id="pinbelegung"></a>

<details>
<summary><b>Pinbelegung</b></summary>

ESP32-S3-WROOM-1-N8R2 (U5) und ESP32-H2-MINI-1U (U9), Netznamen wie im Schaltplan der Platine.

| ESP32-S3 GPIO | Netz | Funktion | ESP32-H2 |
|---|---|---|---|
| 17 | RCP_RX | UART RX des S3, Daten vom H2 (R52 220 Ohm) | TXD0 (GPIO24) |
| 18 | RCP_TX | UART TX des S3, Daten zum H2 (R51 220 Ohm), 460800 Baud | RXD0 (GPIO23) |
| 7 | RCP_RST | Reset des H2 (R47) | EN |
| 8 | RCP_BOOT | Download-Modus des H2 (R50) | GPIO9 |
| 12 | COEX_REQ | Koexistenz Anforderung (nur WLAN-Variante) | GPIO0 |
| 13 | COEX_GRANT | Koexistenz Freigabe (nur WLAN-Variante) | GPIO1 |
| 10 | COEX_PRI | Koexistenz Priorität (nur WLAN-Variante) | GPIO2 |
| 11 | COEX_TX | Koexistenz WLAN sendet (nur WLAN-Variante) | GPIO3 |
| 21 | ETH_SCK_M | W5500 SPI-Takt (R25 33 Ohm), 36 MHz | – |
| 45 | ETH_MOSI_M | W5500 MOSI (R26 33 Ohm). Strapping-Pin. | – |
| 38 | ETH_MISO | W5500 MISO (R29 33 Ohm) | – |
| 41 | ETH_CS | W5500 Chip Select | – |
| 39 | ETH_INT | W5500 Interrupt | – |
| 40 | ETH_RST | W5500 Reset | – |
| 48 | LED_STAT | Status-LED LED1 (R22 330 Ohm), PWM | – |
| 47 | LAN_LED | Anoden beider LEDs der RJ45-Buchse J3, PWM, nie unter 5 % | – |
| 19 / 20 | USB_DN / USB_DP | USB-C J1 (USB-Serial/JTAG): Konsole, Log und Erstinstallation | – |
| 0 | BOOT | Taster BOOT SW1, Testpad TP3. Strapping-Pin. Von der Firmware nicht genutzt. | – |
| 43 / 44 | U0TX / U0RX | UART0, Testpads TP5 / TP6. Startmeldungen des ROM. Von der Firmware nicht genutzt. | – |

</details>

## Funktionen

- Thread Border Router: IPv6 in beide Richtungen zwischen Thread-Netz und Backbone, Dienstregistrierung (SRP) und mDNS-Proxy, Multicast-Weiterleitung, NAT64 (Funktionen des SDK).
- Weboberfläche und REST-API auf Port 80 (`http://<Adresse>/` oder `http://thread-br-xxxx.local/`, dabei sind `xxxx` die letzten vier Hex-Ziffern der MAC-Adresse). Home Assistant nutzt die REST-API.
- Status-LED, dimmbare LEDs der RJ45-Buchse, Konsolenbefehl `tbr` für die Einstellungen der Platine, Aktualisierung über das Netz mit Passwort.

## Thread-Netz und Kanal

Beim ersten Start (kein gespeichertes Thread-Netz) bildet die Platine ein neues Thread-Netz: zufälliger Netzwerkschlüssel, zufällige PAN-ID und erweiterte PAN-ID, Netzname `TBR-XXXX`, **Kanal 25**.

Der Kanal lässt sich auf drei Wegen ändern:

- **Beim Bilden des Netzes:** Der Konsolenbefehl `tbr channel <11-26>` setzt den Kanal, den die Platine beim Bilden eines neuen Netzes verwendet (kein gespeichertes Netz). Auch die Weboberfläche der Platine kann ein neues Netz mit gewähltem Kanal bilden.
- **Über Home Assistant:** Für ein Netz der Integration „OpenThread Border Router“ bietet Home Assistant in den Thread-Einstellungen einen Kanalwechsel an. Dabei wird ein Pending-Datensatz über die REST-API gesendet (`PUT /node/dataset/pending`), den das SDK unterstützt; die Geräte des Netzes folgen nach der im Datensatz gesetzten Verzögerung. Mit dieser Platine ist das nicht ausprobiert.
- **Beitritt zu einem Netz:** Tritt die Platine einem bestehenden Thread-Netz bei (zum Beispiel dem bevorzugten Netz von Home Assistant), gilt der Kanal dieses Netzes.

Warum Kanal 25: Thread nutzt wie WLAN das 2,4-GHz-Band. Ein WLAN-Kanal belegt etwa 20 MHz, ein Thread-Kanal 2 MHz. Meist nutzt WLAN die überlappungsfreien Kanäle 1, 6 und 11 (2401 bis 2423, 2426 bis 2448 und 2451 bis 2473 MHz). Thread-Kanal 25 (2475 MHz) liegt oberhalb von WLAN-Kanal 11 und damit außerhalb aller drei, mit dem größten Abstand zu den Kanälen 1 und 6. Die Kanäle 15 (2425 MHz) und 20 (2450 MHz) liegen in den Lücken zwischen den WLAN-Kanälen 1, 6 und 11 und sind eine Alternative. Wo WLAN Kanal 12 oder 13 nutzt, ist Kanal 15 oder 20 die bessere Wahl. Der Kanal sollte nach den WLAN-Kanälen gewählt werden, die am Einsatzort tatsächlich genutzt werden. Der 25-MHz-Quarz des W5500 hat Oberwellen bei 2425, 2450 und 2475 MHz (Kanäle 15, 20 und 25); die Wirkung auf den Empfang ist nicht gemessen.

## Sendeleistung

Beide Funkteile bekommen eine ausdrücklich gesetzte Sendeleistung. Vorgabe ist wie bei den anderen Platinen der Standardwert der Module; ein niedrigerer Wert ist nur eine Option nach einer Messung der abgestrahlten Leistung mit der verwendeten Antenne. Die Werte sind Schalter in `host/sdkconfig.defaults` und `host/sdkconfig.defaults.wifi` (Menü „Thread Border Router V1.2.0 board“) und lassen sich auch zur Laufzeit ändern:

- **ESP32-H2 (Thread): 20 dBm** (`CONFIG_TBR_THREAD_TX_POWER_DBM`). Das ist der Wert, den der ESP32-H2 ohne Einstellung verwendet (oberste Stufe seiner Leistungstabelle, wie in `ot_rcp` und esp-thread-br). Der ESP32-S3 sendet den Wert nach jedem Start und nach jedem Reset des RCP an den RCP. Ändern: `tbr txpower thread <-24..20>`. Der Funkteil nimmt die nächste Stufe seiner Leistungstabelle. Der Gewinn der Antenne an der U.FL-Buchse kommt zu diesem Wert hinzu; die am Einsatzort erlaubte abgestrahlte Leistung (EIRP) darf nicht überschritten werden.
- **ESP32-S3 (WLAN, nur WLAN-Variante): höchstens 20 dBm**, die Vorgabe von ESP-IDF (`CONFIG_ESP_PHY_MAX_WIFI_TX_POWER` und `CONFIG_TBR_WIFI_TX_POWER_DBM`, zur Laufzeit nach jedem WLAN-Start gesetzt). Ändern: `tbr txpower wifi <2..20>`. In der Ethernet-Variante wird das WLAN nicht gestartet.

## Funk-Koexistenz

In der WLAN-Variante senden beide Chips im selben Band. Die externe Koexistenz von Espressif (PTA) ist mit 4 Leitungen eingeschaltet: Der ESP32-S3 ist Leader, der ESP32-H2 Follower. Die Einstellungen (Namen am Quelltext von ESP-IDF 5.5.6 geprüft):

- beide Chips: `CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE=y`, `CONFIG_EXTERNAL_COEX_WIRE_TYPE=3` (4 Leitungen)
- ESP32-S3: `CONFIG_EXTERNAL_COEX_WORK_MODE_LEADER=y`, Request 12, Grant 13, Priority 10, TX-Line 11
- ESP32-H2: `CONFIG_EXTERNAL_COEX_WORK_MODE_FOLLOWER=y`, Request 0, Grant 1, Priority 2, TX-Line 3

Die erzeugte Konfiguration enthält außerdem `CONFIG_EXTERNAL_COEX_ENABLE=y`; das ist der ältere Name von `CONFIG_ESP_COEX_EXTERNAL_COEXIST_ENABLE`, den ESP-IDF zur Verträglichkeit weiterführt (`sdkconfig.rename`).

In der Ethernet-Variante ist die Koexistenz auf beiden Chips aus, weil das WLAN des ESP32-S3 nicht sendet.

<a name="leds-1" id="leds-1"></a>

## LEDs

- **Status-LED LED1:** kurzes Blitzen einmal pro Sekunde: keine Backbone-Verbindung (keine IP-Adresse). 0,5 s an, 0,5 s aus: Backbone verbunden, Thread-Netz nicht beigetreten. Dauerlicht: Thread-Netz aktiv (Child, Router oder Leader). Schnelles Blinken: Aktualisierung über das Netz läuft. Zwei kurze Blitze pro Sekunde: Dienstbetrieb (siehe Neustart nach einem Hänger). Helligkeit: `tbr led stat <0-100>` (Standard 30 %).
- **LEDs der RJ45-Buchse:** vom W5500 geschaltet (Verbindung und Aktivität); die Firmware stellt über GPIO47 nur die Helligkeit ein: `tbr led lan <5-100>` (Standard 30 %). Unter 5 % lässt sich der Wert nicht stellen, weil GPIO47 nicht dauerhaft Low sein darf: Bei GPIO47 Low und einem W5500-Ausgang High läge an den LEDs der Buchse eine Sperrspannung.

Die LED ist von außen nicht sichtbar (keine Öffnung im Deckel).

## Erstinstallation

Die Firmware wird über die USB-C-Buchse J1 installiert. Der ESP32-H2 braucht keine eigene Installation: Beim ersten Start findet der ESP32-S3 keine passende Firmware auf dem ESP32-H2 und installiert das RCP-Abbild selbst über die Leitungen RCP_RST und RCP_BOOT. Dieser Ablauf ist aus der Schaltung und dem SDK abgeleitet und an einer Platine noch nicht geprüft.

1. Die Platine wird mit einem USB-Kabel an den Rechner angeschlossen. PoE ist während der Installation nicht angeschlossen.
2. Die Datei `Thread-Border-Router_V1.3.0_eth_factory.bin` wird an Adresse 0x0 geschrieben, zum Beispiel mit esptool (`esptool.py --chip esp32s3 write_flash 0x0 Thread-Border-Router_V1.3.0_eth_factory.bin`) oder in einem Browser mit Web-Serial-Unterstützung auf der Seite [ESP Tool](https://espressif.github.io/esptool-js/).
3. Der erste Start dauert länger, weil der ESP32-S3 die Firmware des ESP32-H2 installiert. Das Log an der USB-Konsole zeigt den Fortschritt.

### Download-Modus

Normalerweise schaltet esptool den ESP32-S3 über die eingebaute USB-Schnittstelle (USB-Serial/JTAG) in den Download-Modus. Falls das nicht gelingt: Der Taster BOOT SW1 wird gehalten, während das USB-Kabel eingesteckt wird, dann losgelassen. Die Platine hat keinen Reset-Taster; die Reset-Leitung liegt am Testpad TP2 (EN).

## Einrichtung in Home Assistant

Voraussetzung: Platine und Home Assistant liegen im selben Netzsegment. Router Advertisements (IPv6) und mDNS gehen nicht über Router oder VLAN-Grenzen.

1. Die Platine wird über die RJ45-Buchse ans Netz angeschlossen und bezieht ihre IPv4-Adresse per DHCP. Die Adresse zeigt der Router oder das Log an der USB-Konsole.
2. In Home Assistant: Einstellungen, Geräte & Dienste, Integration hinzufügen, „OpenThread Border Router“. Als URL wird `http://<Adresse>:80` eingetragen.
3. In der Integration „Thread“ lässt sich das Netz der Platine als bevorzugtes Netz wählen. Hat Home Assistant bereits ein bevorzugtes Thread-Netz, lässt sich die Platine aus den Thread-Einstellungen von Home Assistant in dieses Netz holen; sie nutzt dann dessen Kanal.

Diese Schritte folgen der Dokumentation von Espressif und Home Assistant und sind mit dieser Platine nicht durchgeführt.

**Sicherheitshinweis:** Weboberfläche und REST-API auf Port 80 haben keine Zugangskontrolle (Aufbau des SDK). Jedes Gerät im lokalen Netz kann darüber das Thread-Netz lesen und ändern.

### WLAN-Variante

Die WLAN-Variante enthält kein WLAN-Netz. Beim ersten Start wartet die Platine, bis das WLAN an der USB-Konsole mit `tbr wifi <Netz> <Passwort>` eingegeben wird (bei einem offenen Netz ohne Passwort). Die Platine speichert das Netz in ihrem Flash (NVS), verbindet sich und startet dann den Border Router. Ist das gespeicherte Netz nicht erreichbar, startet die Platine nach 10 Sekunden neu und versucht es wieder; in dieser Zeit lässt sich mit `tbr wifi` ein anderes Netz eingeben oder das gespeicherte mit `tbr wifi --clear` löschen. Die Einrichtungsseite des SDK über einen offenen Zugangspunkt wird nicht verwendet. Für die Einrichtung in Home Assistant gilt die Adresse im WLAN.

## Aktualisierung über das Netz

Die Platine nimmt die Datei `..._ota_with_rcp_image.bin` über das Netz an (Ethernet oder WLAN). Die Datei enthält die Anwendung des ESP32-S3 und das RCP-Abbild; nach der Aktualisierung startet die Platine neu und aktualisiert bei Bedarf den ESP32-H2.

1. Einmalig an der USB-Konsole: Ein Rechner wird an die USB-C-Buchse angeschlossen und ein serielles Terminal auf dem neuen Anschluss geöffnet. Der Befehl `tbr ota-password <Passwort>` speichert das Passwort (8 bis 64 Zeichen). Ohne Passwort lehnt die Platine jede Aktualisierung mit der Antwort `403 Forbidden` ab, auch im Dienstbetrieb. Eine Platine, die nur am Netz hängt, lässt sich deshalb erst aktualisieren, wenn dieser Schritt einmal erledigt ist.
2. Hochladen, zum Beispiel mit curl:
   `curl -u ota:<Passwort> --data-binary @Thread-Border-Router_V1.3.0_eth_ota_with_rcp_image.bin http://<Adresse>:8032/ota`
3. Die Platine antwortet, sobald die Datei geschrieben ist, und startet nach etwa 1,5 Sekunden neu. Braucht der ESP32-H2 seine neue Firmware, startet die Platine ein weiteres Mal neu.
4. Die neue Firmware läuft in den ersten 5 Minuten auf Probe. Sie gilt als gut, wenn sie 5 Minuten gelaufen ist, die Platine eine IP-Adresse hat und der Update-Server antwortet. Stürzt die Platine vorher ab oder verliert sie die Versorgung, startet wieder die vorherige Firmware, einschließlich der passenden Firmware des ESP32-H2. Die Versorgung wird deshalb in diesen 5 Minuten nicht ausgeschaltet. Ist die Platine nach einer Aktualisierung nicht erreichbar, holt Aus- und Einschalten die vorherige Firmware zurück. In der WLAN-Fassung beendet das Warten auf ein fehlendes WLAN die Probe nicht; die Platine versucht es dann in wachsenden Abständen bis 15 Minuten erneut, und sofort, wenn mit `tbr wifi` neue Zugangsdaten eingegeben werden. Während der Probe lehnt die Platine eine weitere Aktualisierung ab (`409 Conflict`). `http://<Adresse>:8032/ota` zeigt, ob die Probe noch läuft.

Den Rückfall auf die vorherige Firmware macht der Bootloader. Er wird nur über USB-C aufgespielt, nicht mit einer Aktualisierung über das Netz. Eine Platine, die mit der Firmware V1.1.0 eingerichtet und über das Netz aktualisiert wurde, hat diesen Schutz nicht; sie braucht einmal die Installation des Abbilds `factory` über USB-C. Diese Installation löscht das gespeicherte Thread-Netz und die WLAN-Zugangsdaten.

Die Verbindung ist nicht verschlüsselt (einfaches HTTP mit Basic-Authentifizierung). Der Update-Server ist für ein vertrauenswürdiges lokales Netz gedacht. `tbr ota-password --clear` löscht das Passwort und schaltet die Aktualisierung über das Netz ab. Schlägt die Aktualisierung fehl, bleibt die laufende Firmware aktiv.

## Neustart nach einem Hänger

- **Watchdog:** Belegt ein Programmteil einen Prozessorkern des ESP32-S3 oder des ESP32-H2 länger als 30 Sekunden, startet dieser Chip neu. Die Zeit ist länger als jeder aus dem Quelltext bekannte Schritt des Normalbetriebs (Aktualisierung über das Netz, Start des Thread-Netzes, Neustart des Ethernet-Bausteins). Ein Programmteil, der nur wartet und den Kern nicht belegt, wird nicht erkannt.
- **Dienstbetrieb:** Nach drei Neustarts in Folge durch den Watchdog oder einen Absturz, jeweils innerhalb von 5 Minuten nach dem Start, startet der ESP32-S3 nur noch den Backbone (Ethernet oder WLAN) und den Update-Server. Thread, die Weboberfläche und die Konsolenbefehle sind aus. Eine neue Firmware lässt sich über das Netz aufspielen, sofern ein Passwort für die Aktualisierung gespeichert ist. Nach 15 Minuten startet die Platine neu und versucht wieder den normalen Start. Aus- und Einschalten der Versorgung beendet den Dienstbetrieb ebenfalls.
- Die Werte stehen im Menü der Platine (`idf.py menuconfig`) und in `host/sdkconfig.defaults`.

## Beschädigter Speicher

Lässt sich der Einstellungsspeicher des ESP32-S3 nicht lesen, versucht es die Platine ein zweites Mal, löscht ihn dann und legt ihn neu an. In einem eigenen Speicherbereich hält die Platine Kopien: die Daten des aktiven Thread-Netzes, das Passwort für die Aktualisierung über das Netz, die Einstellungen des Befehls `tbr` und die WLAN-Zugangsdaten. Nach der Reparatur übernimmt sie das Thread-Netz aus der Kopie; die Thread-Geräte müssen deshalb nicht neu angemeldet werden.

- Die Kopie des Thread-Netzes wird nur geschrieben, wenn sich die Netzdaten ändern. Sie hat eine Prüfsumme und die Versionszeit der Netzdaten; `tbr` zeigt diese Zeit, nie den Netzschlüssel.
- Die Kopie wird nur nach einer solchen Reparatur benutzt. Ein vorhandenes Netz ersetzt sie nie.
- Wird das Netz absichtlich gelöscht (`ot factoryreset`, Installation des Abbilds `factory`), wird die Kopie beim nächsten Start gelöscht, und die Platine bildet ein neues Netz.
- `tbr factory-reset` löscht alles Gespeicherte, auch die Kopien und das Passwort, und startet die Platine neu. `tbr ota-password --clear` und `tbr wifi --clear` löschen einzelne Einträge. Das Passwort, die Einstellungen und die Kopie der WLAN-Zugangsdaten bleiben gespeichert, wenn das Abbild `factory` über USB-C aufgespielt wird. Vor einer Weitergabe wird die Platine mit `tbr factory-reset` zurückgesetzt.
- Die Kopien sind wie der Speicher selbst nicht verschlüsselt. Wer die Platine besitzt, kann sie auslesen.
- Auf einer Platine, die mit der Firmware V1.1.0 eingerichtet und über das Netz aktualisiert wurde, gibt es den eigenen Bereich nicht. Dort geht bei einem Speicherschaden alles verloren, und es entsteht ein neues Thread-Netz.

## Konsole

Die USB-C-Buchse stellt eine Konsole bereit (USB-Serial/JTAG). Befehle von OpenThread beginnen mit `ot` (zum Beispiel `ot state`, `ot dataset active`, `ot txpower`). Der Befehl `tbr` zeigt und ändert die Einstellungen der Platine; alle Werte werden im Flash gespeichert und bleiben bei Neustart und Aktualisierung erhalten:

| Befehl | Wirkung |
|---|---|
| `tbr` | zeigt Firmware, Backbone und alle Einstellungen |
| `tbr led stat <0-100>` | Helligkeit der Status-LED |
| `tbr led lan <5-100>` | Helligkeit der LEDs der RJ45-Buchse |
| `tbr txpower thread <-24..20>` | Sendeleistung des ESP32-H2 in dBm |
| `tbr txpower wifi <2..20>` | höchste Sendeleistung des WLAN in dBm (nur WLAN-Variante) |
| `tbr channel <11-26>` | Kanal für ein neues Thread-Netz, das die Platine bildet |
| `tbr ota-password <Passwort>` / `--clear` | Passwort der Aktualisierung über das Netz |
| `tbr factory-reset` | löscht alles Gespeicherte und startet die Platine neu |
| `tbr wifi <Netz> [<Passwort>]` / `--clear` | speichert oder löscht das WLAN (nur WLAN-Variante) |

Der OpenThread-Befehl `ot txpower` ändert die Sendeleistung nur bis zum nächsten Start.

## Versorgung: Wechsel von PoE auf USB-C

Wird die Platine gleichzeitig über PoE und USB-C versorgt, hat PoE Vorrang. Fällt PoE aus, wechselt die Platine auf USB-C; bei diesem Wechsel ist die Versorgung für einige Millisekunden unterbrochen, und **die Platine startet neu**. Das folgt aus der Vorrangschaltung der beiden elektronischen Sicherungen (siehe Dokumentation der Platine). Die Firmware startet von selbst wieder; das Thread-Netz bleibt erhalten.

## Firmware bauen

Für die Abbilder verwendete Versionen: ESP-IDF 5.5.6 (Empfehlung des SDK bei diesem Commit), esp-thread-br Commit `19fa16788f4a098563f66cbdcdf3cb8fd3505413` des Zweigs `main` (16. Dezember 2026), Komponentenversionen wie in `dependencies.lock`.

Warum kein Release von esp-thread-br: Das neueste Release `v1.3` (Januar 2026) empfiehlt ESP-IDF 5.5.2 und lässt sich mit ESP-IDF 5.5.6 nicht bauen. Seine Komponente `esp_ot_cli_extension` 1.5.0 verlangt `espressif/iperf` 0.1.x, `ot_examples_common` aus ESP-IDF 5.5.6 dagegen `espressif/iperf-cmd` 1.0.x und damit `espressif/iperf` 1.0.x; der Komponentenmanager findet keine Lösung. ESP-IDF 5.5.6 wird wegen seiner neueren Korrekturen verwendet, deshalb der Commit von `main`, der diese Version empfiehlt.

1. ESP-IDF 5.5.6 wird für die Ziele esp32s3 und esp32h2 installiert (`install.bat esp32s3,esp32h2`).
2. Das Skript wird in PowerShell gestartet:
   `.\build.ps1 -IdfPath <ESP-IDF-Ordner> -WorkDir <Arbeitsordner> -OutDir <Ausgabeordner>`
   Mit `-Variants eth` oder `-Variants wifi` wird nur eine Variante gebaut. Das Skript klont esp-thread-br auf den oben genannten Commit und esp-serial-flasher auf den Tag `v1.11.0`, baut zuerst den RCP für den ESP32-H2 und dann den Border Router für den ESP32-S3 mit diesem RCP-Abbild. Ein Bau dauert auf einem aktuellen PC 3 bis 6 Minuten je Variante.
   Unter Windows brauchen Arbeitsordner und Komponenten-Cache kurze Pfade (zum Beispiel `C:\tbr\work`), sonst überschreiten ESP-IDF-Bauten die Windows-Pfadgrenze von 260 Zeichen. Aus demselben Grund kommt esp-serial-flasher aus seinem Git-Tag: Das Archiv der Version 1.11.0 in der Component Registry enthält Testdateien mit sehr langen Pfaden.
3. Die Einstellungen stehen in `host/sdkconfig.defaults` (gemeinsam), `host/sdkconfig.defaults.eth` und `host/sdkconfig.defaults.wifi` (Backbone), `rcp/sdkconfig.defaults*` und im Menü „Thread Border Router V1.2.0 board“ (`idf.py menuconfig`).

<a name="änderungen-gegenüber-den-beispielen-von-espressif" id="änderungen-gegenüber-den-beispielen-von-espressif"></a>

<details>
<summary><b>Änderungen gegenüber den Beispielen von Espressif</b></summary>

- Ethernet-Variante als Standard, mit den W5500-Pins dieser Platine (gleich der Sub-Ethernet-Platine von Espressif); das WLAN wird nicht gestartet.
- WLAN-Variante mit externer Koexistenz auf beiden Chips; kein WLAN im Abbild, Einrichtung über den Konsolenbefehl `tbr wifi` statt über den offenen Einrichtungs-Zugangspunkt; keine sofortige Neustartschleife, solange kein Netz gespeichert ist.
- Fester Kanal für ein neues Thread-Netz statt eines zufälligen, Netzname `TBR-XXXX`.
- Ausdrücklich gesetzte Sendeleistung beider Funkteile (Modulvorgaben, Schalter in der Konfiguration).
- LEDC-Dimmung von LED_STAT (GPIO48) und LAN_LED (GPIO47) mit Statusmustern.
- Aktualisierung über das Netz per HTTP-Upload mit Passwort; der Befehl `ot ota` (Download von einem HTTPS-Server mit einem im Abbild eingebauten Zertifikat) ist abgeschaltet.
- Watchdog mit Neustart und ein Dienstbetrieb gegen eine endlose Neustartschleife (siehe oben).
- Probelauf einer neuen Firmware mit Rückfall auf die vorherige und ein eigener Speicherbereich für die Einstellungen der Platine (siehe oben).
- mDNS-Hostname mit MAC-Adresse, damit mehrere Platinen in einem Netz verschiedene Namen haben.

</details>

## Nicht getestet

Die Fassung hat den Status Entwurf. Nicht getestet ist deshalb alles, was Hardware braucht, insbesondere: Start der Firmware, Ethernet mit dem W5500 bei 36 MHz auf dieser Platine, die Installation des ESP32-H2 durch den ESP32-S3, die Koexistenz, die Einstellungen der Sendeleistung, die LED-Muster, der Watchdog und der Dienstbetrieb, die Aktualisierung über das Netz mit Probelauf und Rückfall, das Neuanlegen eines beschädigten Speichers, die WLAN-Einrichtung über die Konsole und der Einsatz in Home Assistant.

## Quellen und Lizenzen

| Teil | Version | Quelle | Lizenz |
|---|---|---|---|
| ESP Thread Border Router SDK (esp-thread-br): Beispiel `basic_thread_border_router`, Komponenten `esp_ot_br_server` (Weboberfläche, REST-API) und `esp_rcp_update` (1.7.0) | Commit `19fa1678` | [espressif/esp-thread-br](https://github.com/espressif/esp-thread-br/tree/19fa16788f4a098563f66cbdcdf3cb8fd3505413) | Apache-2.0; Beispielcode CC0-1.0 |
| ESP-IDF, Beispiel `ot_rcp`, Komponenten `ot_examples_common`, `protocol_examples_common` | v5.5.6 | [espressif/esp-idf](https://github.com/espressif/esp-idf/tree/v5.5.6) | Apache-2.0; Beispielcode CC0-1.0; enthaltene Fremdkomponenten siehe `THIRD_PARTY_NOTICES.md` |
| Komponenten aus der ESP Component Registry (`esp_ot_cli_extension`, `mdns`, `iperf`, `iperf-cmd`) | Versionen in `dependencies.lock` | [components.espressif.com](https://components.espressif.com) | Apache-2.0 |
| esp-serial-flasher | Tag `v1.11.0` | [espressif/esp-serial-flasher](https://github.com/espressif/esp-serial-flasher/tree/v1.11.0) | Apache-2.0 |
| Für diese Platine geschriebene Dateien (`host/components/tbr_board`, `build.ps1`, `scan_images.py`) und die Änderungen in `host/main/tbr_main.c` | dieser Ordner | dieser Ordner | Apache-2.0 |
| Änderungen in `host/components/tbr_border_router` (Kopie des CC0-Beispielcodes) | dieser Ordner | dieser Ordner | CC0-1.0, wie das Original |

Die Abbilder in diesem Ordner sind mit `build.ps1` aus genau diesen Quellen gebaut.

</details>
