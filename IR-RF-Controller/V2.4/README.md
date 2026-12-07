# IR-RF-Controller V2.4

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.4 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-22.

## Changes from V2.3

- The 3.5 mm socket is replaced by another type.

## Circuit

This revision has no schematic PDF of its own. The circuit is the same as in [V2.1](../V2.1/README.md), with the parts of another type listed below. Apart from the connections of these parts, the netlist in the manufacturing data agrees with that of V2.1. Schematic of V2.1: [`../V2.1/schematic/`](../V2.1/schematic/)

| Designator | V2.1 | V2.4 | Note |
|---|---|---|---|
| J1 | TYPE-C-31-M-12 | HX TYPE-C 16P L10.0 | longer USB-C socket of another type; same nets, except that the old type has four pins (1 to 4) on GND and the new type one pin (1) |
| J7 | PJ-320A | PJ-3200 | 3.5 mm socket of another type; the pin numbers differ, the socket is connected to the same nets (IR_EXT through R7, IR_DRV at transistor Q1) |

## Files

| Folder | Content |
|---|---|
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V2.1 (same pin assignment): ESPHome configuration and ready-made firmware images (image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)); the firmware compiles but has not been run on this board revision |
