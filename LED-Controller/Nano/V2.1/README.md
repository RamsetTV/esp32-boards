# LED-Controller Nano V2.1

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.1 is the first revision of the [LED-Controller Nano](../README.md). The module ESP32-C3 (ESP32-C3-MINI-1) is soldered onto the board. Date of the revision: 2026-11-10.

## Changes from the first state of 2026-11-09

- The step-down converter is an LMR51610 for an input voltage of up to 65 V.
- The push button is moved away from the antenna.
- The power areas have additional vias.

Known faults of this revision that are corrected in a later revision concern the inductor L1 and the title on the bottom side, which is printed mirrored. Details are on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
