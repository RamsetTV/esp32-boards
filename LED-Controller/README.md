# LED-Controller

*Deutsche Fassung: [README.de.md](README.de.md)*

The LED controllers control addressable LED strips. The firmware is WLED and the connection is Wi-Fi. The variants differ in size and in the number of outputs. The smallest variant is the Nano and the largest variant is the Max.

**Prototypes, work in progress.** Only the Lite has a revision that is verified in hardware (V2.0, partly). All other variants and revisions have the status design and have not been tested in hardware.

The variants with a soldered ESP module are developed further: Nano, Mini, Lite S3 and Max S3. The variants with a plug-in ESP32 DevKit are deprecated: Lite, Max Eco and Max. They are not developed further.

## Variants that are developed further

| Variant | Short description | State |
|---|---|---|
| [Nano](Nano/) | 1 output, 5 to 24 V, soldered ESP32-C3 module | Revisions V2.1 to V2.5, all with the status design. Schematics, manufacturing data and ready-made firmware images are available. |
| [Mini](Mini/) | 2 outputs, 5 to 24 V, soldered ESP32-S3 module | Revisions V2.1 to V2.6, all with the status design. Schematics, manufacturing data and ready-made firmware images are available. |
| Lite S3 | variant of the Lite with a soldered ESP32-S3 module instead of the plug-in DevKit | (coming soon) |
| Max S3 | successor of the Max with a soldered ESP32-S3 module instead of the plug-in DevKit (see "In development") | (coming soon) |

**In development** (not published yet): the next revisions of these variants are being designed for a supply voltage of 12 to 24 V. Mini, Lite S3 and Max S3 get a switching regulator for the 3.3 V supply; the Nano already has one. The Max S3 gets 8 outputs with the supply voltage, no outputs with 5 V and a board size of 100 × 100 mm. LED strips with 5 V then need an external 5 V power supply; the data line and GND come from the board.

| | Nano | Mini |
|---|:---:|:---:|
| Preview | <img src="images/LED-Controller-Nano_V2.5_3d.png" width="100" alt="LED-Controller Nano V2.5, 3D view"> | <img src="images/LED-Controller-Mini_V2.6_3d.png" width="100" alt="LED-Controller Mini V2.6, 3D view"> |
| Revision in this table | V2.5 | V2.6 |
| Status | design | design |
| Outputs with the supply voltage | 1 | 2 |
| Additional outputs with 5 V | ❌ | ❌ |
| Supply voltage | 5–24 V | 5–24 V |
| LED strip voltage | 5–24 V | 5–24 V |
| Maximum total current at the input | 5 A | 10 A |
| Separate 5 V supply for LED strips | ❌ | ❌ |
| Power supply via USB-C Power Delivery | ❌ | ❌ |
| Voltage and current measurement | ❌ | ✅ |
| Temperature sensor | ❌ | ✅ |
| Fan connector | ❌ | ❌ |
| Microphone connector | ❌ | ✅ |
| Infrared receiver | ❌ | ✅ |
| Push button | ✅ | ✅ |
| Status LEDs that can be switched off | ❌ | ✅ |
| ESP module | ESP32-C3, soldered | ESP32-S3, soldered |
| USB-C port (firmware only, no supply) | onboard | onboard |
| Copper layers | 2 | 4 |
| Size in mm | 45.7 × 36.8 | 94 × 61 |

Lite S3 and Max S3 are added to this table when their files are published.

## Variants with a plug-in ESP32 DevKit (deprecated)

| Variant | Short description | State |
|---|---|---|
| [Lite](Lite/) | 4 outputs, 12 to 24 V, plug-in ESP32 DevKitC | Deprecated. V2.0 is partly verified in hardware and has known faults. V2.1 to V2.5 contain the corrections and have the status design. Ready-made firmware images are available for every revision. |
| Max Eco | 4 outputs with the supply voltage and 4 outputs with 5 V, 12 to 24 V, plug-in ESP32 DevKitC | Deprecated. |
| Max | same as Max Eco, with an additional input for USB-C Power Delivery and an input for an external 5 V supply | Deprecated. |

| | Lite | Max Eco | Max |
|---|:---:|:---:|:---:|
| Preview | <img src="images/LED-Controller-Lite_V2.5_3d.png" width="100" alt="LED-Controller Lite V2.5, 3D view"> | <img src="images/LED-Controller-Max-Eco_V2.5_3d.png" width="100" alt="LED-Controller Max Eco V2.5, 3D view"> | <img src="images/LED-Controller-Max_V2.5_3d.png" width="100" alt="LED-Controller Max V2.5, 3D view"> |
| Revision in this table | V2.5 | V2.5 (not published) | V2.5 (not published) |
| Status | design, deprecated (**V2.0: hardware-verified revision (partly)**) | design, deprecated | design, deprecated |
| Outputs with the supply voltage | 4 | 4 | 4 |
| Additional outputs with 5 V | ❌ | ✅ 4 | ✅ 4 |
| Supply voltage | 12–24 V | 12–24 V | 12–24 V |
| LED strip voltage | 12–24 V | 12–24 V and 5 V | 12–24 V and 5 V |
| Maximum total current at the input | 12 A | 12 A | 12 A |
| Separate 5 V supply for LED strips | ❌ | ✅ 4 A | ✅ 4 A, or 12 A with an external 5 V supply |
| Power supply via USB-C Power Delivery | ❌ | ❌ | ✅ separate onboard USB-C port |
| Voltage and current measurement | ✅ | ✅ on Input & 5 V | ✅ on Input & 5 V |
| Temperature sensor | ✅ | ✅ | ✅ |
| Fan connector | ✅ | ✅ | ✅ |
| Microphone connector | ✅ | ✅ | ✅ |
| Infrared receiver | ✅ | ✅ | ✅ |
| Push button | ✅ | ✅ | ✅ |
| Status LEDs that can be switched off | ✅ | ✅ | ✅ |
| ESP module | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in | ESP32 DevKitC, plug-in |
| USB-C port (firmware only, no supply) | on DevKit | on DevKit | on DevKit |
| Copper layers | 4 | 4 | 4 |
| Size in mm | 94 × 94 | 139.7 × 94 | 139.7 × 94 |

LED strips with 5 V can be used on the Lite only with an external 5 V power supply for the strips. The data line and GND come from the board; the plus terminal of the output carries 12 to 24 V and stays unconnected.

## Notes on the tables

- The values in the tables are design values of the revision in the row "Revision in this table". The preview pictures are 3D views of these revisions. Lite, Max Eco and Max are shown without the plug-in ESP32 DevKit. A click on a picture opens the larger view.
- In these revisions, Nano, Mini, Lite, Max Eco and Max use the same reverse polarity protection and the same fuse holders. Mini, Lite, Max Eco and Max use the same eight-channel level shifter. The Nano has a single-channel level shifter.

## Licence

The board files are licensed under CC BY-NC-SA 4.0 (see the [main page](../README.md)). The `firmware` folders are derived from WLED and are licensed under the EUPL 1.2.
