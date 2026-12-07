# LED-Controller Nano V2.3

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.3 is a revision of the [LED-Controller Nano](../README.md) with a soldered ESP32-C3 module (ESP32-C3-MINI-1). Date of the revision: 2026-11-22.

## Changes from V2.2

- The text printed on the board follows the scheme of the Lite: the output terminal is labelled "+ D −", the output and the fuse value are printed on the bottom side, and the title on the bottom side, which was printed mirrored, is corrected.
- Three ground vias are moved and one is removed, so that all ground vias have a distance of at least 10 mil (0.25 mm) to other copper.

The open points of the current revision V2.5 also apply to this revision: the small distance between C7 and U2, the name of U2 in the placement file and the inductor L1, which can only be soldered with hot air. These points and the limits that apply to all revisions are listed on the page of the LED-Controller Nano: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Nano_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Nano_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)) |
