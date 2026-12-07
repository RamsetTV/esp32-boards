# IR-RF-Controller V2.2

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.2 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-22.

## Changes from V2.1

- The version label on the board is changed. Apart from this label, the manufacturing data agree with those of V2.1.

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.1](../V2.1/README.md): the netlist in the manufacturing data and the parts in BOM and CPL agree with those of V2.1. Schematic of V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V2.1 (same pin assignment): ESPHome configuration and ready-made firmware images (image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)); the firmware compiles but has not been run on this board revision |
