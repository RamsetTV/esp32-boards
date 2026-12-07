# LED-Controller Lite V2.5

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design, deprecated.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

<img src="../../images/LED-Controller-Lite_V2.5_3d.png" alt="3D view of the LED-Controller Lite, revision V2.5" width="640">

*3D view of the design, shown without the ESP32 DevKit.*

V2.5 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-26.

## Changes from V2.4

- The microphone connectors and the fan connector are moved away from the ESP32 module, so that a round microphone module fits next to the module.

The limits that apply to all revisions (temperature sensor, protective resistors R47 to R50, fuses) are listed on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
