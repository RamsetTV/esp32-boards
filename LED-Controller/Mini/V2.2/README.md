# LED-Controller Mini V2.2

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.2 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1). Date of the revision: 2026-11-21.

## Changes from V2.1

- After a check against the datasheets, two points are corrected: the enable pin of U12 is connected to the output of the part, and the inductor L2 has a higher saturation current.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Mini_V2.2_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.2_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Mini_V2.2_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.2_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
