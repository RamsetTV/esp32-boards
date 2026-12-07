# LED-Controller Nano V2.4

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.4 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.3

- The DC socket J1 is moved outward by 2.77 mm, so that its front face is level with the outer side of the enclosure wall.

The open points of the current revision V2.5 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air. These points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
