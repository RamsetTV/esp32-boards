# LED-Controller Lite V2.2

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design, deprecated.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

V2.2 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-18.

## Changes from V2.1

- The text printed on the board is larger.
- The outputs are also labelled on the bottom side.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diode D8, the fan jumper JP3 and the position of the microphone connectors. Details are on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.1](../V2.1/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.1. Schematic of V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
