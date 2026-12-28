# Third-party components / Fremdkomponenten

The ready-made images in this folder (`*_factory.bin`, `*_ota_with_rcp_image.bin`, `*_rcp-esp32h2_factory.bin`) are built from the sources in this folder together with the components listed below. The exact versions are recorded in `dependencies.lock` and in the `sdkconfig_*` files. The licence texts are in the folder [`licenses/`](licenses/).

## Source code of the images

| Component | Version | Source | Licence |
|---|---|---|---|
| ESP-IDF | v5.5.6 (commit `880a203ae603d08a94d06aa01e0d6761958e5e9e`) | https://github.com/espressif/esp-idf/tree/v5.5.6 | Apache-2.0, see `licenses/ESP-IDF_Apache-2.0.txt`; contained third-party code see below and `licenses/ESP-IDF_COPYRIGHT.rst` |
| ESP Thread Border Router SDK (components `esp_ot_br_server`, `esp_rcp_update`, example `basic_thread_border_router`) | main, commit `19fa16788f4a098563f66cbdcdf3cb8fd3505413` | https://github.com/espressif/esp-thread-br | Apache-2.0 (example code CC0-1.0), see `licenses/esp-thread-br_Apache-2.0.txt` |
| espressif/esp_ot_cli_extension | 2.0.3 | https://components.espressif.com/components/espressif/esp_ot_cli_extension | Apache-2.0, see `licenses/esp_ot_cli_extension_Apache-2.0.txt` |
| espressif/mdns | 1.16.0 | https://components.espressif.com/components/espressif/mdns | Apache-2.0, see `licenses/mdns_Apache-2.0.txt` |
| espressif/esp-serial-flasher | 1.11.0 (git tag `v1.11.0`, commit `71bac88f810728e178782c58aa73523356dfb48f`) | https://github.com/espressif/esp-serial-flasher/tree/v1.11.0 | Apache-2.0, see `licenses/esp-serial-flasher_Apache-2.0.txt` |
| espressif/iperf, espressif/iperf-cmd | 1.0.5 | https://components.espressif.com/components/espressif/iperf | Apache-2.0 |

## Third-party code contained in ESP-IDF and linked into the images

| Component | Copyright | Licence | Licence text |
|---|---|---|---|
| OpenThread | The OpenThread Authors | BSD-3-Clause | `licenses/OpenThread_BSD-3-Clause.txt` |
| lwIP | Swedish Institute of Computer Science | BSD-3-Clause | `licenses/lwIP_BSD-3-Clause.txt` |
| Mbed TLS | The Mbed TLS Contributors | Apache-2.0 (dual licence Apache-2.0 or GPL-2.0-or-later; used under Apache-2.0) | `licenses/MbedTLS_Apache-2.0_or_GPL-2.0.txt` |
| FreeRTOS kernel | Amazon.com, Inc. or its affiliates | MIT | `licenses/FreeRTOS-Kernel_MIT.txt` |
| Newlib (C library) | various parties | BSD-style licences | `licenses/newlib_COPYING.NEWLIB.txt` |
| cJSON | Dave Gamble and cJSON contributors | MIT | `licenses/cJSON_MIT.txt` |
| SPIFFS | Peter Andersson | MIT | `licenses/SPIFFS_MIT.txt` |
| argtable3 | Stewart Heitmann and others | BSD-3-Clause (and the licences named in the text) | `licenses/argtable3_BSD-3-Clause.txt` |
| linenoise | Salvatore Sanfilippo, Pieter Noordhuis | BSD-2-Clause | `licenses/linenoise_BSD-2-Clause.txt` |
| HTTP parser | Igor Sysoev, Joyent, Inc. and other Node contributors | MIT | `licenses/http_parser_MIT.txt` |
| wpa_supplicant | Jouni Malinen and contributors | BSD-3-Clause | `licenses/wpa_supplicant_BSD-3-Clause.txt` |
| TLSF allocator | Matthew Conte | BSD-3-Clause | `licenses/TLSF_BSD-3-Clause.txt` |
| Xtensa header files, Wi-Fi and PHY libraries and the other parts listed by Espressif | see the file | see the file | `licenses/ESP-IDF_COPYRIGHT.rst` |

The Ethernet images contain parts of the Wi-Fi libraries as well (referenced by the mDNS component), but they never start Wi-Fi.

## Changes to Espressif files

Files taken from Espressif and changed for this board carry a note on the changes in their head (`host/main/tbr_main.c`, `host/components/tbr_border_router/`). Files taken over unchanged are marked as copies in the README. The network update server in `host/components/tbr_board/tbr_ota.c` follows the logic of `esp_br_http_ota.c` of the ESP Thread Border Router SDK (Apache-2.0); this is noted in the head of the file.

<details>
<summary>Deutsch</summary>

Die fertigen Abbilder in diesem Ordner (`*_factory.bin`, `*_ota_with_rcp_image.bin`, `*_rcp-esp32h2_factory.bin`) entstehen aus dem Quelltext in diesem Ordner zusammen mit den oben aufgeführten Bestandteilen. Die genauen Fassungen stehen in `dependencies.lock` und in den Dateien `sdkconfig_*`. Die Lizenztexte liegen im Ordner [`licenses/`](licenses/).

Die Tabellen oben nennen für jeden Bestandteil Fassung, Quelle, Urheber und Lizenz. Mbed TLS steht unter der Doppellizenz Apache-2.0 oder GPL-2.0-or-later und wird hier unter Apache-2.0 verwendet. Die Ethernet-Abbilder enthalten auch Teile der WLAN-Bibliotheken (vom mDNS-Baustein referenziert), starten das WLAN aber nie.

Von Espressif übernommene und für diese Platine geänderte Dateien tragen im Kopf einen Hinweis auf die Änderungen (`host/main/tbr_main.c`, `host/components/tbr_border_router/`). Unverändert übernommene Dateien sind im README als Kopien gekennzeichnet. Der Server für Netzwerk-Updates in `host/components/tbr_board/tbr_ota.c` folgt der Logik von `esp_br_http_ota.c` aus dem ESP Thread Border Router SDK (Apache-2.0); das steht im Kopf der Datei.

</details>
