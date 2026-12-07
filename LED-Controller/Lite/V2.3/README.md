# LED-Controller Lite V2.3

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design, deprecated.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

V2.3 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-21.

## Changes from V2.2

- After a check against the datasheets, four points are corrected: the enable pin of U12 is connected to the output of the part, the inductor L2 has a higher saturation current, the Schottky diode D8 is a PMEG4030ER for 3 A instead of a B5819W, and the diode D11 replaces the resistor R57 in the speed signal line of the fan.
- The fuse values for both inputs are printed on the board.

The manufacturing data of V2.3 in this repository already contain the change of V2.4: the XT60 connector J1 lies 1.06 mm and the DC socket J2 1.25 mm further outward than in V2.2. Apart from the revision number in the title printed on the board, the manufacturing data of V2.3 and V2.4 are the same. The schematic of V2.3 is not affected.

A known fault of this revision that is corrected in a later revision concerns the position of the microphone connectors. Details are on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Lite_V2.3_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.3_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Lite_V2.3_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.3_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
