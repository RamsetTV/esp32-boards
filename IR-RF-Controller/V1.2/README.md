# IR-RF-Controller V1.2

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

<img src="../images/IR-RF-Controller_V1.2_3d.png" alt="3D view of the IR-RF-Controller, revision V1.2" width="640">

*3D view of the design, shown without the ESP32 DevKit.*

V1.2 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-08.

## Changes from V1.1

- R7 is changed to 56 Ω.
- The antenna tracks are revised.
- The text "Min. Supply: V:5 A:1.5" (minimum supply 5 V, 1.5 A) is added to the printing on the board, and some designators are moved.

Known faults of this revision that are corrected in a later revision concern the DMX transceiver ISO3082, the switch U2 (LM66100), the power LED and the rating of R7 (0.1 W) with an external infrared transmitter at J7. Details are on the page of the IR-RF-Controller: [Known issues of V1.1](../README.md#known-issues-of-v11).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller_V1.2_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V1.2_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller_V1.2_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V1.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1 (same pin assignment): ESPHome configuration and ready-made firmware images (image files in the `firmware` folder of [V2.0](../V2.0/firmware/README.md)); the firmware compiles but has not been run on this board revision |
