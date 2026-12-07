# LED-Controller Lite V2.1

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design, deprecated.** The information on this page describes the design. The automatic checks do not prove that the board works. The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

V2.1 is a revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-08.

## Changes from V2.0

- The current measurement has separate measuring lines from the INA226 to the measuring resistor.
- The capacitor C34 (100 nF) is moved directly to the input of the 5 V converter U10.
- The fuse holders F1 and F3 to F6 are the part XF-506P (LCSC C492610) instead of XF-505P. Both types have the same pin pattern. In the placement file (CPL), the columns "Device" and "Footprint" still show the name XF-505P.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2, the diode D8, the fan jumper JP3 and the position of the microphone connectors. Details are on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Lite_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Lite_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
