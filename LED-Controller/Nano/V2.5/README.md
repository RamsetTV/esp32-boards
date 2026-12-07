# LED-Controller Nano V2.5

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../../images/LED-Controller-Nano_V2.5_3d.png" alt="3D view of the LED-Controller Nano, revision V2.5" width="640">

*3D view of the design.*

V2.5 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.4

- The onboard USB-C socket J3 is longer (10.0 mm instead of 7.35 mm), so that its front face is level with the outer side of the enclosure wall.

The open points of this revision and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md), with the parts of another type listed below. Apart from the connections of these parts, the netlist in the manufacturing data agrees with that of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

| Designator | V2.3 | V2.5 | Note |
|---|---|---|---|
| J3 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English) |
