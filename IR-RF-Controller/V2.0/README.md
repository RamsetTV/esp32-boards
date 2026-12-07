# IR-RF-Controller V2.0

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.0 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-20.

## Changes from V1.3

- The circuit of the infrared transmitter is redesigned.
- The DMX transceiver is changed to the ISO3088.
- The switching of the supply is corrected.
- A minimum load is added for the isolated DC/DC converter.
- The power LED is dimmed: R3 is changed from 1 kΩ to 22 kΩ.

A known fault of this revision that is corrected in a later revision concerns the power LED, which cannot be switched off. Details are on the page of the IR-RF-Controller: [Known issues of V1.1](../README.md#known-issues-of-v11).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller_V2.0_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller_V2.0_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.0_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Calculations (in German): [`Durchrechnung_V2.0.md`](docs/Durchrechnung_V2.0.md) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | Copy of the firmware of V1.1 (same pin assignment): ESPHome configuration and ready-made firmware images; the firmware compiles but has not been run on this board revision |
