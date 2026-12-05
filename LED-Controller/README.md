# LED-Controller

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED controllers control addressable LED strips. The firmware is WLED and the connection is WiFi. There are five variants in different sizes. The smallest variant is the Nano and the largest variant is the Max.

**Prototypes, work in progress.** Only the Lite has a revision that is verified in hardware (V2.0, partly). All other variants and revisions are design revisions and have not been tested in hardware.

## Variants

| Variant | Short description | State |
|---|---|---|
| [Nano](Nano/) | 1 output, 5 to 24 V | Design revisions only. Schematics and manufacturing data of all revisions are available. |
| [Mini](Mini/) | 2 outputs, 5 to 24 V | Design revisions only. Schematics and manufacturing data of all revisions are available. |
| [Lite](Lite/) | 4 outputs, 12 to 24 V | V2.0 is partly verified in hardware and has known faults. Newer revisions contain the corrections and are design revisions. Ready-made firmware images are available for every revision. |
| Max Eco | 4 outputs with the supply voltage and 4 outputs with 5 V, 12 to 24 V | (coming soon) |
| Max | same as Max Eco, with an additional input for USB-C Power Delivery and an input for an external 5 V supply | (coming soon) |

## Comparison

| | Nano | Mini | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D view"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D view"> | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D view"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D view"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D view"> |
| Status | design revision | design revision | **V2.0: hardware-verified revision (partly)** | design revision | design revision |
| Outputs with the supply voltage | 1 | 2 | 4 | 4 | 4 |
| Additional outputs with 5 V | ❌ | ❌ | ❌ | ✅ 4 | ✅ 4 |
| Supply voltage | 5–24 V | 5–24 V | 12–24 V | 12–24 V | 12–24 V |
| Maximum total current at the input | 5 A | 10 A | 12 A | 12 A | 12 A |
| Separate 5 V supply for LED strips | ❌ | ❌ | ❌ | ✅ 4 A | ✅ 4 A, or 12 A with an external 5 V supply |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ❌ | ❌ | ✅ separate onboard USB-C port |
| Voltage and current measurement | ❌ | ✅ | ✅ | ✅ on Input & 5 V | ✅ on Input & 5 V |
| Temperature sensor | ❌ | ✅ | ✅ | ✅ | ✅ |
| Fan connector | ❌ | ❌ | ✅ | ✅ | ✅ |
| Microphone connector | ❌ | ✅ | ✅ | ✅ | ✅ |
| Infrared receiver | ❌ | ✅ | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ❌ | ✅ | ✅ | ✅ | ✅ |
| ESP module | ESP32-C3, soldered | ESP32-S3, soldered | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in |
| USB-C port (firmware only, no supply) | onboard | onboard | on DevKit | on DevKit | on DevKit |
| Copper layers | 2 | 4 | 4 | 4 | 4 |
| Size in mm | 45.7 × 36.8 | 94 × 61 | 94 × 94 | 139.7 × 94 | 139.7 × 94 |

The preview pictures are 3D views of the current designs (Nano V2.5, Mini V2.6, Lite V2.5, Max Eco V2.5, Max V2.5). Lite, Max Eco and Max are shown without the plug-in ESP32 DevKit. A click on a picture opens the larger view.

All five variants use the same reverse polarity protection and the same fuse holders. Mini, Lite, Max Eco and Max use the same eight-channel level shifter. The Nano has a single-channel level shifter. The values in the table are design values. For Lite, Max Eco and Max there is an additional design with a soldered ESP32-S3 module instead of the plug-in DevKit.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders are derived from WLED and are licensed under the EUPL 1.2.
