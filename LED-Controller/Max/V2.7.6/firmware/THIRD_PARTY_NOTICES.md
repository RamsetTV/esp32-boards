# Third-party notices

*Deutsche Fassung: [unten zum Aufklappen](#deutsch).*

This file applies to the ready-made firmware images in this folder:

- `LED-Controller-Max_V2.7.6_WLED-16.0.1_full.bin`
- `LED-Controller-Max_V2.7.6_WLED-16.0.1_update.bin`

## Licence of the images

The images are built from WLED 16.0.1, which is licensed under the EUPL 1.2, with my patches and build settings in this folder. They also contain the libraries and parts of the platform listed below. The library arduinoFFT is licensed under the GNU General Public License version 3 (GPLv3). The library QuickEspNow also states the GPLv3 as its licence in its package description, while its licence file contains the MIT licence. The EUPL 1.2 allows this combination (compatibility clause in Article 5; the GPLv3 is one of the compatible licences listed in its appendix). The images as a whole are therefore distributed under the terms of the GPLv3. Each component keeps its own licence.

The licence texts are in the folder [`licenses`](licenses/). The EUPL 1.2 is in the file [`LICENSE`](LICENSE). The licence CC BY-SA 3.0 of Timezone is available at https://creativecommons.org/licenses/by-sa/3.0/legalcode.

## Source code

The images were built from the following sources:

| Part | Version | Source |
|---|---|---|
| WLED | 16.0.1, commit `29b389df1c1aaec6ff53aea742d17063b985906c` | https://github.com/wled/WLED/tree/29b389df1c1aaec6ff53aea742d17063b985906c |
| My changes to WLED | dates in the header of each patch | this folder: `patches/ina226_shunt_microohm.patch`, `patches/temperature_sensor_clone.patch`, `patches/tx_power_default.patch`, `patches/led_controller_board_usermod.patch`, `patches/w5500_ethernet.patch` |
| Build settings | status 2026-12-31 | this folder: `platformio_override.ini`, build environment `led_controller_max` |
| Libraries | versions in the table "Components" | addresses in the table "Components" |
| PlatformIO platform | tasmota/platform-espressif32 2024.06.00 | https://github.com/tasmota/platform-espressif32/releases/tag/2024.06.00 |
| Compiler | toolchain-xtensa-esp32s3 8.4.0+2021r2-patch5 | https://github.com/espressif/crosstool-NG/releases/tag/esp-2021r2-patch5 |
| Copy of the complete source code | WLED 16.0.1 with my changes in the state of the patches in this folder, including the extended version of `patches/led_controller_board_usermod.patch` and `patches/w5500_ethernet.patch`, and the build settings of this revision (folder `esp32-boards/LED-Controller-Max_V2.7.8`): tag `esp32-boards-wled-16.0.1-r11`. Source code of the libraries: file `esp32-boards_WLED-16.0.1_library-sources.zip` in the release of the tag `esp32-boards-wled-16.0.1`. The build settings of this revision take the platform and the libraries (`platform`, `lib_deps`) from the same unchanged `platformio.ini` as the images of that tag, so the file applies to this image as well. | https://github.com/RamsetTV/WLED/tree/esp32-boards-wled-16.0.1-r11 ; https://github.com/RamsetTV/WLED/releases/tag/esp32-boards-wled-16.0.1 |

The steps for building are described in [`README.md`](README.md), section "Compiling the firmware". The optional patch `patches/optional_ir_code_display.patch` is not contained in the images.

## Components

| Component | Version | Licence | Copyright | Source |
|---|---|---|---|---|
| WLED | 16.0.1, commit `29b389df` | EUPL-1.2 | Christian Schwinne and individual WLED contributors | https://github.com/wled/WLED/tree/29b389df1c1aaec6ff53aea742d17063b985906c |
| WLED usermods: AudioReactive, PIR_sensor_switch, INA226_v2, Temperature, PWM_fan | part of WLED 16.0.1 | EUPL-1.2 | WLED contributors | WLED source code, folder `usermods` |
| ArduinoJson (contained in WLED) | 6 | MIT | Copyright Benoit Blanchon 2014-2021 | WLED: `wled00/src/dependencies/json` |
| ESPAsyncE131 / ESPAsyncDDP (contained in WLED) | - | own licence text (see below) | Copyright (c) 2019 Shelby Merrick; Copyright (c) 2019 Daniel Kulp | WLED: `wled00/src/dependencies/e131` |
| Espalexa (contained in WLED) | - | MIT | Copyright (c) 2017 Christian Schwinne | WLED: `wled00/src/dependencies/espalexa` |
| FastLED, reduced (contained in WLED) | - | MIT | Copyright (c) 2013 FastLED, modified by @dedehai | WLED: `wled00/src/dependencies/fastled_slim` |
| Time (contained in WLED) | - | LGPL-2.1-or-later | Copyright (c) Michael Margolis 2009-2014 | WLED: `wled00/src/dependencies/time` |
| Timezone (contained in WLED) | 1.0 | CC BY-SA 3.0 | Jack Christensen | WLED: `wled00/src/dependencies/timezone`; licence: https://creativecommons.org/licenses/by-sa/3.0/ |
| Toki (contained in WLED) | - | MIT | Copyright (c) 2021 Christian Schwinne | WLED: `wled00/src/dependencies/toki` |
| WS2812FX, effect base (contained in WLED) | - | MIT | Copyright (c) 2016 Harm Aldick | WLED: `wled00/src/dependencies/ws2812fx` |
| iro.js (web interface) | 5.5.2 | MPL-2.0 | 2016-2021 James Daniel | WLED: `wled00/data/iro.js`; https://github.com/jaames/iro.js |
| RangeTouch (web interface) | 2.0.1 | MIT | Sam Potts | WLED: `wled00/data/rangetouch.js`; https://github.com/sampotts/rangetouch |
| omggif (web interface) | - | MIT | (c) Dean McNamee, 2013 | WLED: `wled00/data/pixelforge/omggif.js`; https://github.com/deanm/omggif |
| IRremoteESP8266 | 2.8.2 | LGPL-2.1 | Copyright 2009 Ken Shirriff, Copyright 2015 Mark Szabo, David Conran and contributors | https://github.com/crankyoldgit/IRremoteESP8266/tree/v2.8.2 |
| NeoPixelBus | 2.8.4, commit `1d7ff38f` | LGPL-3.0 | Michael C. Miller (Makuna) and contributors | https://github.com/Makuna/NeoPixelBus/tree/1d7ff38f14d04a976f9c6e365c83a232bcba04fc |
| ESPAsyncWebServer (WLED version) | 2.4.2, commit `39b830c8` | LGPL-2.1-or-later (file headers; the package description says LGPL-3.0) | Copyright (c) 2016 Hristo Gochkov and contributors | https://github.com/Aircoookie/ESPAsyncWebServer/tree/39b830c852054444ea12a8b5d7fcb4fa004a89d7 |
| AsyncTCP | 3.4.7 | LGPL-3.0 | Copyright 2016-2025 Hristo Gochkov, Mathieu Carbou, Emil Muratov | https://github.com/ESP32Async/AsyncTCP/tree/v3.4.7 |
| AsyncMqttClient | 0.9.0 | MIT | Copyright (c) 2015-2021 Marvin Roger | https://github.com/marvinroger/async-mqtt-client/tree/v0.9.0 |
| QuickEspNow (version of blazoncek, branch `optional-debug`) | 0.8.1, commit `2985a4a6` | GPL-3.0-or-later according to `library.json`; the file `LICENSE.md` contains the MIT licence (Copyright (c) 2022 gmag11). Treated here as GPL-3.0-or-later. | gmag11, blazoncek | https://github.com/blazoncek/QuickEspNow/tree/2985a4a6eb67b9f3bc07e7b6b267716ac1b0c4b9 |
| AnimatedGIF | 1.4.7 | Apache-2.0 | Copyright 2020 BitBank Software, Inc. | https://github.com/bitbank2/AnimatedGIF/tree/1.4.7 |
| GifDecoder (WLED version) | 1.1.0, commit `bc3af189` | MIT | Copyright (c) 2014 Craig A. Lindley | https://github.com/Aircoookie/GifDecoder/tree/bc3af189b6b1e06946569f6b4287f0b79a860f8e |
| esp_dmx | 3.1.1, commit `47db25d8` | MIT | Copyright (c) 2020 Mitch Weisbrod | https://github.com/someweisguy/esp_dmx/tree/47db25d8c515e76fabcf5fc5ab0b786f98eeade0 |
| arduinoFFT (for the usermod AudioReactive) | 2.0.1 | GPL-3.0 | Copyright (C) 2010 Didier Longueville, Copyright (C) 2014 Enrique Condes | https://github.com/kosme/arduinoFFT/tree/v2.0.1 |
| INA226_WE (for the usermod INA226_v2) | 1.2.12 | MIT | Copyright (c) 2020 Wolfgang (Wolle) Ewald | https://github.com/wollewald/INA226_WE/tree/1.2.12 |
| OneWire (for the usermod Temperature) | 2.3.8 | own licence text, MIT type (see below) | Copyright (c) 2007 Jim Studt and contributors; Paul Stoffregen; parts Copyright (C) 2000 Dallas Semiconductor Corporation | https://github.com/PaulStoffregen/OneWire/tree/v2.3.8 |
| arduino-esp32 (Tasmota build) with `boot_app0.bin` | 2.0.18 (package 2.0.18+sha.8ba0dc0) | LGPL-2.1-or-later | Espressif Systems and contributors | https://github.com/tasmota/arduino-esp32/releases/tag/2.0.18 |
| W5500 Ethernet driver (files `esp_eth_mac_w5500.c`, `esp_eth_phy_w5500.c`, `w5500.h`, added to WLED by the patch `patches/w5500_ethernet.patch`, one define added) | ESP-IDF v4.4.8 | Apache-2.0 | Copyright 2020 Espressif Systems (Shanghai) PTE LTD | https://github.com/espressif/esp-idf/tree/v4.4.8/components/esp_eth/src |
| ESP-IDF (Tasmota build) with the bootloader in `_full.bin` | 4.4.8 (release v4.4.8.240628) | Apache-2.0; some components use other licences (for example FreeRTOS: MIT, lwIP: BSD-3-Clause, newlib: BSD-type licences), see the list of Espressif | Espressif Systems and the authors of the components | https://github.com/tasmota/esp-idf/releases/tag/v4.4.8.240628; list of licences: https://docs.espressif.com/projects/esp-idf/en/v4.4.8/esp32/COPYRIGHT.html |
| Run-time libraries of the GCC compiler (libgcc, libstdc++) | GCC 8.4.0, esp-2021r2-patch5 | GPL-3.0 with GCC Runtime Library Exception | Free Software Foundation | https://github.com/espressif/crosstool-NG/releases/tag/esp-2021r2-patch5 |

The usermod `LED_Controller_board` is my own work (Copyright (c) 2026 RamsetTV) and is licensed under the EUPL 1.2. It is added to WLED by the patch `patches/led_controller_board_usermod.patch`. The W5500 support (files `w5500_eth.cpp`, `w5500_eth.h`, `w5500_glue.c`, `w5500_glue.h` and the changes to WLED files) is my own work (Copyright (c) 2026 RamsetTV) and is licensed under the EUPL 1.2. It is added to WLED by the patch `patches/w5500_ethernet.patch`.

## Licence notices

### MIT licence

The components marked "MIT" in the table above are licensed under the MIT licence. Their copyright notices are listed in the table. The licence text is:

```
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### ESPAsyncE131 / ESPAsyncDDP

```
This program is provided free for you to use in any way that you wish,
subject to the laws and regulations where you are using it.  Due diligence
is strongly suggested before using this code.  Please give credit where due.

The Author makes no warranty of any kind, express or implied, with regard
to this program or the documentation contained in this document.  The
Author shall not be liable in any event for incidental or consequential
damages in connection with, or arising out of, the furnishing, performance
or use of these programs.
```

### OneWire

```
Copyright (c) 2007, Jim Studt (original old version - many contributors since)

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

Much of the code was inspired by Derek Yerger's code, though I don't
think much of that remains.  In any event that was..
    (copyleft) 2006 by Derek Yerger - Free to distribute freely.

The CRC code was excerpted and inspired by the Dallas Semiconductor
sample code bearing this copyright.
//---------------------------------------------------------------------------
// Copyright (C) 2000 Dallas Semiconductor Corporation, All Rights Reserved.
//
// Permission is hereby granted, free of charge, to any person obtaining a
// copy of this software and associated documentation files (the "Software"),
// to deal in the Software without restriction, including without limitation
// the rights to use, copy, modify, merge, publish, distribute, sublicense,
// and/or sell copies of the Software, and to permit persons to whom the
// Software is furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included
// in all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS
// OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
// MERCHANTABILITY,  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
// IN NO EVENT SHALL DALLAS SEMICONDUCTOR BE LIABLE FOR ANY CLAIM, DAMAGES
// OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
// ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
// OTHER DEALINGS IN THE SOFTWARE.
//
// Except as contained in this notice, the name of Dallas Semiconductor
// shall not be used except as stated in the Dallas Semiconductor
// Branding Policy.
//--------------------------------------------------------------------------
```

---

<a name="deutsch" id="deutsch"></a>

<details>
<summary><b>Deutsch</b></summary>

# Hinweise zu Fremdkomponenten

Diese Datei gilt für die fertigen Firmware-Images in diesem Ordner. Die Tabellen und Lizenzhinweise oben sind englisch, weil die Lizenztexte englisch sind.

## Lizenz der Images

Die Images werden aus WLED 16.0.1, das unter der EUPL 1.2 steht, mit meinen Patches und Build-Einstellungen in diesem Ordner gebaut. Sie enthalten außerdem die oben aufgeführten Bibliotheken und Teile der Plattform. Die Bibliothek arduinoFFT steht unter der GNU General Public License Version 3 (GPLv3). Die Bibliothek QuickEspNow gibt in ihrer Paketbeschreibung ebenfalls die GPLv3 an; ihre Lizenzdatei enthält dagegen die MIT-Lizenz. Die EUPL 1.2 erlaubt diese Verbindung (Kompatibilitätsklausel in Artikel 5; die GPLv3 gehört zu den kompatiblen Lizenzen in ihrem Anhang). Die Images als Ganzes werden deshalb unter den Bedingungen der GPLv3 weitergegeben. Jede Komponente behält ihre eigene Lizenz.

Die Lizenztexte liegen im Ordner [`licenses`](licenses/). Die EUPL 1.2 steht in der Datei [`LICENSE`](LICENSE). Die Lizenz CC BY-SA 3.0 von Timezone ist unter https://creativecommons.org/licenses/by-sa/3.0/legalcode abrufbar.

## Quellcode

Die Images wurden aus WLED 16.0.1 (Commit `29b389df1c1aaec6ff53aea742d17063b985906c`), den Patches in diesem Ordner und mit den Build-Einstellungen in `platformio_override.ini` gebaut. Die Bibliotheken und die Plattform stehen mit Version und Adresse in den Tabellen oben. Die Schritte zum Bauen beschreibt [`README.md`](README.md#deutsch), Abschnitt „Firmware übersetzen“.
Eine Kopie des Quellcodes liegt bei RamsetTV/WLED: WLED 16.0.1 mit meinen Änderungen im Stand der Patches dieses Ordners, also mit der erweiterten Fassung von `patches/led_controller_board_usermod.patch` sowie mit `patches/w5500_ethernet.patch` und mit den Build-Einstellungen dieser Fassung (Ordner `esp32-boards/LED-Controller-Max_V2.7.8`) im Tag [`esp32-boards-wled-16.0.1-r11`](https://github.com/RamsetTV/WLED/tree/esp32-boards-wled-16.0.1-r11). Der Quellcode der Bibliotheken liegt als Datei `esp32-boards_WLED-16.0.1_library-sources.zip` im [Release des Tags `esp32-boards-wled-16.0.1`](https://github.com/RamsetTV/WLED/releases/tag/esp32-boards-wled-16.0.1). Die Build-Einstellungen dieser Fassung übernehmen Plattform und Bibliotheken (`platform`, `lib_deps`) aus derselben unveränderten `platformio.ini` wie die Images dieses Tags; die Datei gilt deshalb auch für dieses Image.

</details>
