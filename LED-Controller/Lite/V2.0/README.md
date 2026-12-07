# LED-Controller Lite V2.0

*Deutsche Fassung: [README.de.md](README.de.md)*

**Status: hardware-verified revision (partly), deprecated.** The known issues of V2.0 and the functions that have been tested are listed on the page of the Lite: [Known issues of V2.0](../README.md#known-issues-of-v20), [What has been tested on V2.0](../README.md#what-has-been-tested-on-v20). The revisions of the Lite with a plug-in ESP32 DevKit are not developed further.

V2.0 is the first revision of the [LED-Controller Lite](../README.md) with a plug-in ESP32 DevKitC (38 pins). Date of the revision: 2026-11-02.

## Files

| Folder | Content |
|---|---|
| [`schematic/`](schematic/) | Schematic as two PDFs: the drawn sheets in A4 ([`LED-Controller-Lite_V2.0_schematic_sheets_A4.pdf`](schematic/LED-Controller-Lite_V2.0_schematic_sheets_A4.pdf)) and the overview page in A3 ([`LED-Controller-Lite_V2.0_schematic_overview_A3.pdf`](schematic/LED-Controller-Lite_V2.0_schematic_overview_A3.pdf)) |
| [`manufacturing/`](manufacturing/) | Manufacturing data: Gerber archive, and BOM and CPL in two sets. The files without a suffix are the complete export from EasyEDA Pro: the CPL lists all 126 parts, the BOM the 104 surface-mounted parts. The files with the suffix `_JLC` contain only the columns that JLCPCB requires for the upload. Their BOM and CPL list the 105 parts for the assembly by the manufacturer: the 104 surface-mounted parts and the XT60 connector J1. These are the files from which the tested boards were manufactured |
| [`firmware/`](firmware/README.md) | WLED build settings for this revision, patches and ready-made firmware images (README in English) |
