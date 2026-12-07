# LED-Controller Mini V2.3

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.3 is a revision of the [LED-Controller Mini](../README.md) with a soldered ESP32-S3 module (ESP32-S3-WROOM-1). Date of the revision: 2026-11-22.

## Changes from V2.2

- The resistor R25 has 24.9 kΩ instead of 24 kΩ. With this value, the 5 V supply of the control electronics is set to 5.0 V instead of 5.17 V.
- 240 vias in the power areas are removed.
- The text printed on the board follows the scheme of the Lite: the text is larger, the fuse values are printed, and the outputs are also labelled on the bottom side.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Mini_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
