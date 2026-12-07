# LED-Controller Lite V2.4

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design, deprecated.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

V2.4 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-22.

## Changes from V2.3

- The XT60 connector J1 and the DC socket J2 are moved outward, so that their front faces are nearly level with the outer side of the enclosure wall (0.15 mm behind it). The manufacturing data of [V2.3](../V2.3/README.md) in this repository already contain this change. Apart from the revision number in the title printed on the board, the manufacturing data of V2.3 and V2.4 are the same.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.3](../V2.3/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.3. Schematic of V2.3: [`../V2.3/schematic/`](../V2.3/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
