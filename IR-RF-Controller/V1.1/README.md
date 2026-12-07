# IR-RF-Controller V1.1

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: hardware-verified revision (partly).** The known issues of V1.1 and the functions that have been tested are listed on the page of the IR-RF-Controller: [Known issues of V1.1](../README.md#known-issues-of-v11), [What has been tested on V1.1](../README.md#what-has-been-tested-on-v11).

<img src="../images/IR-RF-Controller_V1.1_photo.jpg" alt="Photo of the IR-RF-Controller, revision V1.1" width="640">

*Photo of revision V1.1 with the ESP32 module and the antennas.*

V1.1 is the first revision of the [IR-RF-Controller](../README.md) with a plug-in ESP32 DevKitC. Date of the revision: 2026-11-02.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`IR-RF-Controller_V1.1_schematic_sheets_A4.pdf`](schematic/IR-RF-Controller_V1.1_schematic_sheets_A4.pdf)) and the overview page in A3 ([`IR-RF-Controller_V1.1_schematic_overview_A3.pdf`](schematic/IR-RF-Controller_V1.1_schematic_overview_A3.pdf)). No schematic export of V1.1 is available; these PDFs are derived from those of V1.2, with the value of R7 and the version label changed |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets: the complete export from EasyEDA Pro and the files with the suffix `_JLC` with only the columns that JLCPCB requires for the upload |
| [`firmware/`](firmware/README.md) | ESPHome configuration for V1.1 to V2.0 and ready-made firmware images (image files in the `firmware` folder of [V2.0](../V2.0/firmware/README.md)); the firmware compiles but has not been run on a board |
