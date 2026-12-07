# IR-RF-Controller V1.3

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V1.3 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-18.

## Changes from V1.2

- The text printed on the board is larger.
- The pin names of the ESP32 module are printed on the board.

Known faults of this revision that are corrected in a later revision concern the DMX transceiver ISO3082, the switch U2 (LM66100), the power LED and the rating of R7 (0.1 W) with an external infrared transmitter at J7. Details are on the page of the IR-RF-Controller: [Known issues of V1.1](../README.md#known-issues-of-v11).

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V1.2](../V1.2/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V1.2. Schematic of V1.2: [`../V1.2/schematic/`](../V1.2/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1 (same pin assignment): ESPHome configuration and ready-made firmware images (image files in the `firmware` folder of [V2.0](../V2.0/firmware/README.md)); the firmware compiles but has not been run on this board revision |
