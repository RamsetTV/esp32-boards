# LED-Controller Mini V2.1

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.1 is the oldest available revision of the [LED-Controller Mini](../README.md). The module ESP32-S3 (ESP32-S3-WROOM-1) is soldered onto the board. Date of the revision: 2026-11-08.

## Changes from the first state (V2.0)

- The INA226 has separate measuring lines to the measuring resistor.
- The capacitor C34 sits directly at the input of the 5 V converter.

Known faults of this revision that are corrected in a later revision concern U12 (LM66100), the inductor L2 and the position of the microphone connectors. Details are on the page of the LED-Controller Mini: [Known issues](../README.md#known-issues).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4, with the overview page as the last page ([`LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_sheets_A4.pdf)), and the overview page in A3 ([`LED-Controller-Mini_V2.1_schematic_overview_A3.pdf`](schematic/LED-Controller-Mini_V2.1_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English; image files in the `firmware` folder of [V2.6](../V2.6/firmware/README.md)) |
