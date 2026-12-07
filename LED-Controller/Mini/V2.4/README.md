# LED-Controller Mini V2.4

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.4 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1). Date of the revision: 2026-11-22.

## Changes from V2.3

- The DC socket J2 is moved outward by 1.25 mm, so that its front face is level with the outer side of the enclosure wall.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
