# IR-RF-Controller V2.1

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: design.** The information on this page describes the design. The automatic checks do not prove that the board works.

V2.1 is a revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-21.

## Changes from V2.0

- The infrared LEDs are arranged in one row.
- The infrared receiver is moved.
- The 3.5 mm socket is moved 2.1 mm toward the board edge.
- The power LED can be switched off and dimmed by the ESP32 (transistor Q3 at GPIO2; R3 is changed back to 1 kΩ).

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller_V2.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V2.1_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller_V2.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V2.1_schematic_overview_A3.pdf)) |
| [`docs/`](docs/) | Supplement to the calculations (in German): [`Durchrechnung_V2.1_Nachtrag.md`](docs/Durchrechnung_V2.1_Nachtrag.md) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, BOM and CPL, see the [README](manufacturing/README.md) |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V2.1 to V2.5 and ready-made firmware images (image files in the `firmware` folder of [V2.5](../V2.5/firmware/README.md)); the firmware compiles but has not been run on this board revision |
