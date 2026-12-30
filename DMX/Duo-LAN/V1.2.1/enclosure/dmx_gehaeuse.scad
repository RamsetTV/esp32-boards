// DMX Duo LAN V1.2.1: record "duo_lan_v121" (XLR and LAN sockets further out, closed frames around the connectors, library rahmen_lib.scad).
// DMX Duo LAN V1.1: same record as V1.0, other ventilation slots in the lid.
// Enclosure for the DMX boards DMX Nano USB, DMX Mini USB and DMX Mini LAN (board revisions V1.0, V1.1 and V1.2) and DMX Nano LAN
// (board revisions V1.0 and V1.1), DMX Duo USB V1.0 and DMX Duo LAN V1.0 (switch: board; the records of V1.0 .. V1.2 are the same except the Mini LAN shaft ->
// "mini_lan_v11" for Mini LAN V1.1 and V1.2). The records follow V1.2 / Nano LAN V1.1; the changes against the earlier
// revisions are noted at the records, the enclosure still fits the earlier boards.
// Material: ASA or ABS (heat resistance; the board reaches up to 80 degC locally), not PLA.
// Markings (ANSI E1.11-2024, engraved, switch: markings): "ISO" below every XLR socket on the front (the DMX port is isolated
// against ground loops - not a mains isolation) and the termination jumper positions next to the shaft above JP1, with the
// same wording as the board silk.
// part = "base" (base) | "lid" (hood) | "plunger" (button plunger) | "light_pipe" (optional) | "all" (everything, preview)
// Usage: openscad -o dmx_duo_lan_v121_lid.stl -D "part=\"lid\"" -D "board=\"duo_lan_v121\"" dmx_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
//
// Board coordinates in mm: origin at the bottom left board corner, XLR sockets on the bottom edge (y = 0).
// Positions are taken from the manufacturing data of the boards (placement list, drill files), part dimensions from the
// datasheets -> verify on the real parts.
//
// Construction (shared library gehaeuse_lib.scad, same scheme as the enclosure of the IR-RF-Controller):
//  - base with standoffs, hood with screw bosses; M3 x 16 socket head cap screws from below, heads recessed in the base
//  - every connector is enclosed by a closed frame, lower part in the base, upper part in the hood (library rahmen_lib.scad)
//  - XLR sockets: the front wall is the front panel, each socket is screwed to it as Neutrik intends (library module xp_*, see
//    "XLR sockets" below) and supported by the hood on top and behind; the hood is fitted from above
//  - every connector (XLR, RJ45, USB-C) is supported from the lid on its top and behind its rear face; the supports come from the
//    library by connector type (cs_xlr_fah, cs_rj45_hy931147c, cs_usbc_hx_l10), a further board gets them automatically
//  - button plunger, light wells above the status LEDs, shaft above the termination jumper
//
// A further board is added as one more record in the section "Board records" and one entry in the list "boards" below it;
// no other change is needed.
// The library exists with German and with English identifiers. This file uses only names that both variants share and
// calls the library modules with positional arguments, so it builds with either variant.

part  = "all";
board = "duo_lan_v121";  // "duo_lan_v121" | "duo_usb_v131" | "nano_usb" | "mini_usb" | "mini_lan" | "mini_lan_v11" | "nano_lan" | "duo_usb" | "duo_lan"
extra_h = 0;             // 0 = standard lid | 10 = high lid (DMX Nano USB, Nano LAN, Duo LAN): lid, plunger and light pipe 10 mm longer, same base

// ---------------- Board records ----------------
// One record per board: list of [key, value]. Keys a board does not need are left out.
//   size        board [width x, depth y]; all boards have a corner radius of 2.0 mm
//   holes       M3 mounting holes [x, y]
//   posts       support posts without screw [x, y, d]: under board areas without a mounting hole, clear of solder joints
//   tabs        wall mounting tabs of the base [side "L"/"R"/"T"/"B", centre along that side]
//   xlr         XLR sockets on the bottom edge [axis x, flange block from x, flange block to x]
//               (from = -0.8: joined to the left wall; to = axis + 9: no leg on the right of the socket)
//   usb         USB-C socket [side "B"/"T", centre along that side]
//   rj45        RJ45 socket [centre x, cutout from x, cutout to x]
//   rj45_relief (optional) parts on the board beside the RJ45 socket, see reliefs of rr_* in rahmen_lib.scad
//   rj45_side   (optional) board edge of the RJ45 socket "B" / "T", default "B"
//   shaft       shaft above the termination jumper [x0, y0, x1, y1, wall, bottom, recesses] (see shaft_walls; x0 = -0.6:
//               the left enclosure wall is that side of the shaft); wall = one number or [left, front, right, back] - with a
//               list the inner opening is kept clear over its whole height (a connector support may not reach into it)
//   jumpers     (optional) number of jumper headers in the shaft (the first entries of parts), default 1
//   dome_flats  (optional) boxes in which a screw boss keeps clear of a part beside it [[x0, y0, x1, y1, h], ...]: the boss is cut
//               back there up to h above the board
//   wall_recess (optional) boxes cut from the inner wall face of the hood beside a part [[x0, x1, y0, y1, z0, z1], ...]
//   button      BOOT button [x, y]
//   leds        status LEDs [[x, y], ...]
//   led_bore    (optional) bore of the light wells, default led_bore_d (for LEDs closer than 6 mm to each other)
//   led_tube    (optional) outer diameter of the light wells, default 5.2
//   light_pipe  (optional) light pipe [stem diameter, foot diameter], default [2.8, 4.4]
//   collar      (optional) collar diameter of the button plunger, default 9
//   lid_slots   ventilation slots in the lid [x0, y0, x1, y1] (slots run in y direction, 2 mm wide, 4 mm pitch)
//   wall_slots  ventilation slots in the walls [side, from, to, z0, z1] (heights above the board)
//   lid_slots_high, wall_slots_high  (optional) the same two lists for the high lid (extra_h > 0); without them the standard lists apply.
//               High lid: the upper row of wall slots reaches up to 2 mm below the lid (22.5 .. 37 mm)
//   parts       envelope boxes of tall parts [x0, x1, y0, y1, z0, z1] (z above the board top side) - checks and preview only
//   round_parts (optional) the same for round parts [x, y, d, z0, z1]
//   usb_behind  (optional) parts behind the USB-C socket for its support blocks, see cs_usbc_hx_l10 in the library
//   rj45_behind (optional) height of the parts behind the RJ45 socket, see cs_rj45_hy931147c in the library
//   iso_marks   markings below the XLR sockets on the front [[axis x, text], ...] (same text as the board silk)
//   term_mark   centre [x, y] of the first line of the jumper marking on the lid (lines: term_text, see "Markings")
//   term_lines  (optional) lines of the jumper marking, default as term_text
//   lid_marks   (optional) further markings on the lid [[text, x, y, size, halign], ...]

// DMX Nano USB V1.2 (V1.0 / V1.1: LED2 at 30.3 / 21.0, the light well and the light pipe at 20.75 still cover it):
// XLR3 (J2) and USB-C (J1) on the bottom edge
nano_usb = [
  ["size",   [50.0, 50.0]],
  ["holes",  [[3.3, 46.7], [46.7, 46.7], [46.7, 3.3]]],
  ["posts",  [[3.0, 3.0, 5], [22.5, 3.0, 5]]],
  ["tabs",   [["L", 25], ["R", 25]]],
  ["xlr",    [[12.6, -0.8, 25.7]]],
  ["usb",    ["B", 30.56]],
  // JP1 at 3.4 / 33.0 (pins 3.4 / 31.73 and 3.4 / 34.27); recess above the transceiver U11 (2.65 mm high)
  ["shaft",  [-0.6, 28.46, 6.67, 37.54, 1.6, 1.5, [[6.4, 34.6, 8.5, 39.4, 3.1]]]],
  ["button", [36.0, 45.6]],
  // LED2 0.25 mm lower since V1.2 (spacing to C48, 1812 at 26.5 / 23.7)
  ["leds",   [[30.3, 27.7], [30.3, 20.75]]],
  // light pipe foot d 3.4 instead of 4.4: the 4.4 mm foot reached into C48 (1812, 1.6 mm high) beside LED2
  ["light_pipe", [2.8, 3.4]],
  ["iso_marks",  [[12.6, "DMX ISO"]]],
  ["term_mark",  [12.5, 25.2]],
  ["lid_slots",  [[35, 18, 47, 30]]],
  ["wall_slots", [["R", 12, 40, 4, 16], ["T", 8, 30, 4, 16], ["L", 7, 24, 4, 16], ["B", 38, 44, 4, 16]]],
  ["parts",  [[2.13, 4.67, 30.46, 35.54, 0, 11.0],      // JP1 with jumper
              [20.6, 26.6, 34.3, 45.9, 0, 10.16],       // U12 DC/DC converter (SIP-4)
              [6.85, 17.15, 34.95, 45.25, 0, 2.65],     // U11 transceiver (SOIC-16 wide)
              [33.23, 49.83, 17.4, 30.6, 0, 2.4],       // U9 ESP32-C3-MINI-1
              [40.84, 44.86, 38.13, 42.13, 0, 3.0],     // L1
              [36.05, 38.75, 1.6, 6.6, 0, 2.4]]],       // D1
];

// DMX Mini USB V1.2 (V1.0 / V1.1: D1 0.075 mm further left, only the check box differs):
// XLR5 (J3), XLR3 (J2) and USB-C (J1) on the bottom edge
mini_usb = [
  ["size",   [75.6, 50.0]],
  ["holes",  [[3.3, 46.7], [3.3, 30.0], [72.3, 3.3]]],
  ["posts",  [[3.0, 3.0, 5], [25.2, 3.0, 5], [48.6, 3.0, 5], [72.3, 40.0, 5]]],
  ["tabs",   [["L", 25], ["R", 25]]],
  ["xlr",    [[12.6, -0.8, 25.7], [37.8, 24.4, 50.9]]],
  ["usb",    ["B", 58.76]],
  // JP1 at 18.5 / 33.0 (pins 17.23 / 33.0 and 19.77 / 33.0)
  ["shaft",  [13.96, 29.73, 23.04, 36.27, 1.6, 1.5, []]],
  ["button", [71.0, 19.42]],
  ["leds",   [[15.0, 41.3], [7.5, 41.3]]],
  ["lid_slots",  [[58, 26, 74, 42]]],
  ["wall_slots", [["R", 26, 48, 4, 16], ["T", 28, 56, 4, 16], ["L", 7, 24, 4, 16], ["R", 8, 22, 4, 16], ["B", 66, 74, 4, 16]]],
  ["iso_marks",  [[12.6, "5-PIN ISO"], [37.8, "3-PIN ISO"]]],   // J3 (XLR5), J2 (XLR3)
  ["term_mark",  [18.5, 26.5]],
  ["parts",  [[15.96, 21.04, 31.73, 34.27, 0, 11.0],    // JP1 with jumper
              [41.4, 47.4, 32.7, 44.3, 0, 10.16],       // U12 DC/DC converter (SIP-4)
              [27.85, 38.15, 33.35, 43.65, 0, 2.65],    // U11 transceiver
              [56.45, 74.45, 24.18, 49.69, 0, 3.1],     // U9 ESP32-S3-WROOM-1
              [20.09, 24.11, 43.81, 47.81, 0, 3.0],     // L1
              [64.225, 66.925, 1.6, 6.6, 0, 2.4]]],     // D1 (V1.2: 65.575 / 4.1)
];

// DMX Mini LAN V1.0: XLR5 (J3), XLR3 (J2) and RJ45 (J4) on the bottom edge, USB-C (J1) on the top edge
mini_lan = [
  ["size",   [86.5, 64.0]],
  ["holes",  [[3.3, 60.7], [3.3, 30.0], [44.5, 60.7], [66.5, 37.3]]],
  ["posts",  [[3.0, 3.0, 5], [25.2, 3.0, 5], [48.6, 3.0, 5], [69.6, 3.0, 5], [83.5, 3.0, 5]]],
  ["tabs",   [["L", 7], ["L", 57], ["R", 7], ["R", 57]]],
  ["xlr",    [[12.6, -0.8, 25.7], [37.8, 24.4, 46.8]]],   // no leg on the right of J2: the RJ45 socket follows directly
  ["usb",    ["T", 33.0]],
  ["rj45",   [58.9, 49.4, 67.2]],
  ["shaft",  [13.96, 29.73, 23.04, 36.27, 1.6, 1.5, []]],
  ["button", [56.75, 37.75]],
  ["leds",   [[15.0, 41.6], [7.5, 41.6]]],
  ["lid_slots",  [[42, 44.5, 56, 57], [62, 44, 80, 58], [72, 8, 86, 26]]],   // above LAN controller, ESP32-S3, PoE module
  ["wall_slots", [["B", 70, 85, 4, 16], ["R", 8, 58, 4, 16], ["T", 50, 86, 4, 16], ["T", 8, 26, 4, 16]]],
  ["iso_marks",  [[12.6, "5-PIN ISO"], [37.8, "3-PIN ISO"]]],   // J3 (XLR5), J2 (XLR3)
  ["term_mark",  [18.5, 26.5]],
  ["parts",  [[15.96, 21.04, 31.73, 34.27, 0, 11.0],    // JP1 with jumper
              [41.4, 47.4, 32.7, 44.3, 0, 10.16],       // U12 DC/DC converter (SIP-4)
              [27.85, 38.15, 33.35, 43.65, 0, 2.65],    // U11 transceiver
              [60.77, 86.27, 42.2, 60.2, 0, 3.1],       // U9 ESP32-S3-WROOM-1
              [71.74, 85.66, 5.9, 27.1, 0, 13.4],       // U7 PoE module
              [15.15, 22.95, 46.74, 53.34, 0, 7.7],     // C13
              [79.3, 85.9, 27.9, 35.7, 0, 7.7],         // C8
              [9.94, 13.94, 49.81, 53.83, 0, 3.0],      // L1
              [64.15, 69.45, 22.62, 26.18, 0, 2.4]]],   // D2
];

// DMX Mini LAN V1.1 and V1.2: as V1.0, only the shaft above JP1 ends higher over C48 (1812, 1.60 +-0.20 mm high, below the
// shaft corner): 2.3 mm = 0.5 mm above its maximum height (was 1.9 mm, only 0.1 mm clearance at maximum height); still lower
// than a jumper (2.5 mm), which therefore cannot slip under the wall.
mini_lan_v11 = [for (e = mini_lan) e[0] == "shaft" ? ["shaft", [13.96, 29.73, 23.04, 36.27, 1.6, 1.5, [[21.7, 35.85, 25.5, 38.2, 2.3]]]] : e];

// DMX Nano LAN V1.1 (V1.0: D1 0.15 mm further right, SMA instead of SOD-123FL; C13 0.025 mm lower - only the check boxes
// differ): XLR3 (J2) and RJ45 (J4) on the bottom edge, USB-C (J1) on the top edge.
// Positions from the placement plan of the board (manufacturing data not yet exported -> check against the placement list).
// ESP32-C3 module in the top right corner, antenna x 62.2 .. 67.63 / y 46.0 .. 59.2: no metal screw (mounting hole, wall tab)
// closer than 15 mm to it, no lid slot, rib or post above or below it; the right wall stands about 1.2 mm in front of the module,
// as on the other DMX enclosures (the top wall 4.4 mm).
// The two LEDs are only 2.9 mm apart: bores d 1.9 (web 1.0 mm between the two wells) and a thinner light pipe.
nano_lan = [
  ["size",   [68.2, 63.0]],
  ["holes",  [[3.3, 59.7], [27.4, 59.7], [64.5, 16.5]]],
  ["posts",  [[3.0, 3.0, 5], [22.5, 3.0, 5], [44.0, 3.0, 5], [65.5, 3.0, 5], [50.0, 61.0, 5]]],
  ["tabs",   [["L", 10], ["L", 53], ["R", 8], ["T", 40]]],   // no tab on the right next to the antenna
  ["xlr",    [[12.6, -0.8, 21.6]]],                       // no leg on the right of J2: the RJ45 socket follows directly
  ["usb",    ["T", 12.0]],
  ["rj45",   [33.7, 24.2, 42.0]],
  // JP1 at 3.4 / 33.0 (pins 3.4 / 31.73 and 3.4 / 34.27); recess above the transceiver U11 (2.65 mm high, same place as on the
  // Nano USB: leads from y 34.95)
  ["shaft",  [-0.6, 28.46, 6.67, 37.54, 1.6, 1.5, [[6.4, 34.6, 8.5, 39.4, 3.1]]]],
  ["button", [40.4, 50.4]],
  ["leds",   [[3.2, 43.4], [3.2, 46.3]]],
  ["led_bore",   1.9],
  ["light_pipe", [1.6, 2.6]],
  ["lid_slots",  [[31, 35, 41, 45], [47, 7, 60, 26], [51, 47, 61, 58]]],   // above W5500, PoE module, ESP32-C3 (not above the antenna)
  ["wall_slots", [["R", 8, 28, 4, 16], ["T", 44, 60, 4, 16], ["L", 7, 24, 4, 16], ["B", 46, 66, 4, 16]]],
  ["iso_marks",  [[12.6, "DMX ISO"]]],
  ["term_mark",  [12.5, 25.2]],
  ["parts",  [[2.15, 4.65, 30.46, 35.54, 0, 11.0],      // JP1 with jumper
              [19.32, 26.75, 34.13, 46.32, 0, 10.16],   // U12 DC/DC converter (SIP-4)
              [6.85, 17.15, 34.95, 45.25, 0, 2.65],     // U11 transceiver (with leads)
              [51.03, 67.63, 46.0, 59.2, 0, 2.4],       // U9 ESP32-C3-MINI-1
              [46.59, 60.49, 5.45, 26.65, 0, 13.4],     // U7 PoE module
              [24.38, 30.98, 49.265, 55.865, 0, 7.7],   // C13 (V1.1: 27.683 / 52.565)
              [52.7, 59.3, 35.3, 41.9, 0, 7.7],         // C8
              [31.6, 35.6, 56.6, 60.6, 0, 3.0],         // L1
              [39.35, 43.95, 22.59, 26.21, 0, 2.4],     // D2
              [17.35, 19.95, 55.76, 60.06, 0, 2.4]]],   // D1 (V1.1: SOD-123FL at 18.646 / 57.912; box of the larger SMA kept)
];

// DMX Duo USB V1.0: two isolated DMX ports with one XLR5 and one XLR3 each on the bottom edge (port 1: J3, J2; port 2: J5, J4),
// USB-C (J1) on the top edge. Positions from the placement plan and the routing draft of the board (manufacturing data not yet
// exported -> check against the placement list).
//  - ESP32-S3 module in the top left corner, antenna x 0.3 .. 6.3 / y 45.9 .. 63.9: no metal screw (mounting hole, wall tab) closer
//    than 15 mm to it, no slot, rib or post above, below or beside it
//  - one shaft above JP1 and JP2. Its front wall stands between the rear faces of the XLR sockets and the headers (1.0 mm thick, the
//    headers start 1.7 mm behind the sockets); behind JP1 the DC/DC converter U12 (10.2 mm high) is the lower part of the shaft wall.
//    On the left the wall ends 2.1 mm above the board (0805 capacitors C42, C44, 1.45 mm at maximum height), lower than a jumper (2.5 mm)
//  - three LEDs 3.8 mm apart: bores d 2.4 (web 1.4 mm between the wells) and a thinner light pipe
duo_xlr   = [[12.3, -0.8, 25.4], [37.5, 24.1, 50.6], [62.3, 48.9, 75.4], [87.5, 74.1, 100.8]];
duo_shaft = [42.1, 25.685, 54.3, 32.64, [1.6, 1.0, 2.1, 1.6], 1.5, [[40.4, 24.6, 42.2, 32.25, 2.1], [40.4, 32.2, 47.6, 34.4, 11.0]]];
// screw bosses at 19.0 / 31.0 and 69.0 / 31.0: cut back beside the TVS diodes D3 and D5 (SOT-23, 1.2 mm high) for 0.5 mm of room
duo_flats = [[19.85, 24.8, 23.7, 28.85, 1.9], [69.85, 24.8, 73.7, 28.85, 1.9]];
// the flange of J3 ends 0.5 mm beyond the left board edge (axis 12.3): recess of 0.5 mm in the 2.2 mm wall, open downwards
// (the hood is fitted from above); 0.6 mm of room beside the flange
duo_recess = [[-1.1, 0, 4.685, 12.2, -7, 25.8]];
duo_iso   = [[12.3, "DMX 1 ISO"], [37.5, "DMX 1 ISO"], [62.3, "DMX 2 ISO"], [87.5, "DMX 2 ISO"]];
duo_term  = ["JP1/JP2", "TERM 120R", "JMP:ON", "OPEN:OFF"];
duo_marks = [["DMX 1", 40.3, 29.2, 3.5, "right"], ["DMX 2", 56.2, 29.2, 3.5, "left"]];
duo_parts = [[44.08, 46.62, 26.06, 31.14, 0, 11.0],     // JP1 with jumper
             [49.78, 52.32, 26.06, 31.14, 0, 11.0],     // JP2 with jumper
             [41.1, 47.1, 32.7, 44.3, 0, 10.5],         // U12 DC/DC converter port 1 (SIP-4)
             [91.1, 97.1, 32.7, 44.3, 0, 10.5],         // U22 DC/DC converter port 2
             [27.55, 37.85, 33.35, 43.65, 0, 2.75],     // U11 transceiver port 1
             [77.55, 87.85, 33.35, 43.65, 0, 2.75],     // U21 transceiver port 2
             [23.4, 26.6, 36.25, 40.75, 0, 1.8],        // C48 (1812)
             [73.4, 76.6, 36.25, 40.75, 0, 1.8],        // C68 (1812)
             [41.2, 42.62, 26.08, 28.28, 0, 1.45],      // C42
             [38.73, 40.93, 29.26, 30.68, 0, 1.45],     // C44
             [40.0, 41.7, 31.04, 31.95, 0, 0.9],        // C43
             [42.29, 46.31, 45.6, 49.6, 0, 3.0],        // L2
             [92.29, 96.31, 45.6, 49.6, 0, 3.0]];       // L3
duo_usb = [
  ["size",   [100.0, 65.0]],
  ["holes",  [[19.0, 31.0], [69.0, 31.0], [96.7, 61.7], [40.0, 61.7]]],
  ["posts",  [[3.0, 3.0, 5], [24.9, 3.0, 5], [49.9, 3.0, 5], [74.9, 3.0, 5], [97.0, 3.0, 5], [24.0, 62.0, 5], [54.0, 62.0, 5], [70.5, 62.0, 5]]],
  ["tabs",   [["L", 12], ["R", 12], ["R", 53], ["T", 24]]],   // no tab on the left next to the antenna
  ["xlr",    duo_xlr],
  ["usb",    ["T", 62.0]],
  ["shaft",  duo_shaft],
  ["dome_flats", duo_flats],
  ["wall_recess", duo_recess],
  ["jumpers", 2],
  ["button", [30.6, 57.0]],
  ["collar", 7.0],
  ["leds",   [[29.0, 50.6], [32.8, 50.6], [36.6, 50.6]]],
  ["led_bore", 2.4], ["led_tube", 4.4], ["light_pipe", [2.0, 2.9]],
  // ESP32-S3 (not above the antenna), USB input, 3.3 V converter and the area right of it
  // no slot above the isolation barriers (transceivers, DC/DC converters, 1812 capacitors, copper gaps)
  ["lid_slots",  [[9, 47, 23, 62], [41, 46.7, 55, 56], [64, 46, 66, 54], [68, 46.7, 82, 62], [84, 46.7, 90, 62], [92, 46.7, 94, 58], [96, 46.7, 98, 57.5]]],
  ["wall_slots", [["L", 7, 34, 4, 16], ["R", 7, 57, 4, 16], ["T", 12, 53, 4, 16], ["T", 71, 92, 4, 16]]],
  ["iso_marks",  duo_iso],
  ["term_mark",  [48.2, 20.6]],
  ["term_lines", duo_term],
  ["lid_marks",  duo_marks],
  ["parts",  concat(duo_parts, [
              [0.32, 25.81, 45.85, 63.85, 0, 3.1],      // U9 ESP32-S3-WROOM-1
              [73.39, 77.41, 45.0, 49.0, 0, 3.0],       // L1
              [53.81, 56.51, 58.4, 63.4, 0, 2.4],       // D1
              [78.4, 81.1, 46.3, 49.75, 0, 2.7]])],     // C18
];

// DMX Duo LAN V1.0: bottom edge as the Duo USB; RJ45 (J6) and USB-C (J1) on the top edge. Positions from the placement plan and the
// routing draft of the board (manufacturing data not yet exported -> check against the placement list).
//  - ESP32-S3 module on the right, antenna x 93.8 .. 99.8 / y 56.2 .. 74.2: no wall tab closer than 15 mm to it, no slot, rib or
//    post above, below or beside it (the mounting hole at 80.0 / 51.3 lies 14.7 mm away, given by the board)
//  - LED2 stands beside the electrolytic capacitor C8 (7.7 mm high): thinner light well (d 4.4)
//  - the mounting hole at 71.1 / 44.9 lies 6.9 mm beside SW1: plunger with a collar of d 7.0
duo_lan = [
  ["size",   [100.0, 78.0]],
  ["holes",  [[19.0, 31.0], [69.0, 31.0], [71.1, 44.9], [58.0, 74.7], [80.0, 51.3]]],
  ["posts",  [[3.0, 3.0, 5], [24.9, 3.0, 5], [49.9, 3.0, 5], [74.9, 3.0, 5], [97.0, 3.0, 5], [3.0, 40.0, 5], [3.0, 75.0, 5], [38.8, 75.0, 4], [84.0, 75.0, 5]]],
  ["tabs",   [["L", 12], ["L", 66], ["R", 12], ["T", 72]]],   // no tab on the right next to the antenna
  ["xlr",    duo_xlr],
  ["usb",    ["T", 46.5]],
  ["rj45",   [27.2, 17.7, 36.7]],
  ["rj45_side", "T"],
  ["rj45_relief", [[36.6, 40.1, 1.5, 0.8]]],   // Q2 (0.95 mm high, from 1.0 mm behind the board edge) beside the socket: the wall is 0.8 mm thick there up to 1.5 mm
  ["shaft",  duo_shaft],
  ["dome_flats", duo_flats],
  ["wall_recess", duo_recess],
  ["jumpers", 2],
  ["button", [70.25, 51.75]],
  ["collar", 7.0],
  ["leds",   [[22.65, 44.71], [7.18, 41.51], [57.2, 41.6]]],
  ["led_bore", 2.4], ["led_tube", 4.4], ["light_pipe", [2.0, 2.9]],
  // PoE module, 5 V input switch, USB input, 3.3 V converter, W5500, base load R10 / R11, ESP32-S3 (not above the antenna); none above the RJ45 socket
  // no slot above the isolation barriers (transceivers, DC/DC converters, 1812 capacitors, copper gaps)
  ["lid_slots",  [[2, 53, 16, 72], [10, 46.7, 20, 51.5], [39, 46.7, 53, 61], [39, 62.5, 41, 75.5], [52.5, 62.5, 54.5, 71],
                 [57.5, 45.5, 64, 54], [57, 58, 59, 70], [61, 58, 63, 72], [65, 58, 67, 76], [70, 57, 72, 73], [75, 55.5, 91, 76], [84.5, 47, 99, 53.5]]],
  ["wall_slots", [["L", 7, 72, 4, 16], ["R", 7, 46, 4, 16], ["T", 3, 11, 4, 16], ["T", 55, 90, 4, 16]]],
  ["iso_marks",  duo_iso],
  ["term_mark",  [48.2, 20.6]],
  ["term_lines", duo_term],
  ["lid_marks",  duo_marks],
  ["wall_slots_high", [["L", 7, 72, 4, 20], ["R", 7, 46, 4, 20], ["T", 3, 11, 4, 20], ["T", 55, 90, 4, 20],
                       ["L", 7, 72, 22.5, 37], ["R", 7, 46, 22.5, 37], ["T", 3, 11, 22.5, 37], ["T", 55, 90, 22.5, 37]]],
  ["parts",  concat(duo_parts, [
              [74.27, 99.76, 56.2, 74.2, 0, 3.1],       // U9 ESP32-S3-WROOM-1
              [0.44, 14.36, 50.9, 72.1, 0, 13.4],       // U7 PoE module
              [0.2, 6.8, 42.9, 49.5, 0, 1.2],           // C8, plastic base (the can: round_parts)
              [47.29, 53.89, 43.51, 51.31, 0, 7.7],     // C13
              [47.82, 51.84, 53.03, 57.03, 0, 3.0],     // L1
              [16.65, 21.95, 51.82, 55.38, 0, 2.44],    // D2
              [48.22, 50.92, 62.3, 67.3, 0, 2.4]])],    // D1
  ["round_parts", [[3.5, 46.2, 6.8, 0, 7.9]]],              // C8, can d 6.3 +0.5
];

// Newer board revisions: XLR sockets 5.20 mm and RJ45 socket 2.95 mm further out,
// everything else as in the record above. The nose of the XLR and the RJ45 body then pass through the outer wall: closed frame, lower half in
// the base, upper half in the hood, no recess. An entry in front of the old record replaces the same entry of the old record.
//   xlr_out, rj45_out   how far the sockets moved towards the outside
//   screw2_off          axes of the XLR sockets without a second screw: 37.5 is the last socket of DMX 1, beside it stands DMX 2
//   usb_behind          0.2 mm more than the default: at least 0.4 mm between the support blocks and the soldered parts below them
//   usb_skirt           (optional) rear face of the lip behind the USB-C frame, d behind the board edge (default 0.8)
duo_usb_v131 = concat([["usb_behind", [[1.3, 0.75], [1.6, 1.75]]], ["xlr_out", 5.20], ["screw2_off", [37.5]], ["wall_recess", [[-0.7, 1.2, 3.7, 6.6, -0.3, 25.8]]]], duo_usb);
duo_lan_v121 = concat([["usb_behind", [[1.3, 0.75], [1.6, 1.75]]], ["usb_skirt", 0.6], ["xlr_out", 5.20], ["screw2_off", [37.5]], ["rj45_out", 2.95], ["wall_recess", [[-0.7, 1.2, 3.7, 6.6, -0.3, 25.8]]],
                      ["wall_slots", [["L", 7, 72, 4, 16], ["R", 7, 46, 4, 16], ["T", 3, 15, 4, 16], ["T", 55, 90, 4, 16]]],
                      ["wall_slots_high", [["L", 7, 72, 4, 20], ["R", 7, 46, 4, 20], ["T", 3, 15, 4, 20], ["T", 55, 90, 4, 20],
                                           ["L", 7, 72, 22.5, 37], ["R", 7, 46, 22.5, 37], ["T", 3, 15, 22.5, 37], ["T", 55, 90, 22.5, 37]]]], duo_lan);

boards = [["duo_usb_v131", duo_usb_v131], ["duo_lan_v121", duo_lan_v121], ["nano_usb", nano_usb], ["mini_usb", mini_usb], ["mini_lan", mini_lan], ["mini_lan_v11", mini_lan_v11], ["nano_lan", nano_lan], ["duo_usb", duo_usb], ["duo_lan", duo_lan]];   // a further board: one more entry here
sel  = [for (b = boards) if (b[0] == board) b[1]];
assert(len(sel) == 1, str("board: one of ", [for (b = boards) b[0]]));
data = sel[0];
function field(key) = let(r = [for (e = data) if (e[0] == key) e[1]]) len(r) > 0 ? r[0] : [];

// The board record is selected above the include: the library assigns BX, BY and MH first, and OpenSCAD evaluates a
// reassignment at the position of the first assignment.
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>

BX = field("size")[0];
BY = field("size")[1];
R  = 2.0;
MH = field("holes");
posts = field("posts");
STUETZEN      = field("posts");    // name of the support post list in the library with German identifiers
SUPPORT_POSTS = field("posts");    // the same list for the library with English identifiers

tabs   = field("tabs");
xlr    = field("xlr");
usb    = field("usb");
rj45   = field("rj45");
rj45_side = is_string(field("rj45_side")) && len(field("rj45_side")) == 1 ? field("rj45_side") : "B";
shaft  = field("shaft");
button = field("button");
leds   = field("leds");
parts  = field("parts");

H_std = 29;        // inner height of the standard lid
H = H_std + extra_h;   // inner height above the board: XLR flange 25.3 mm, release tab 29.13 mm (it lies in the finger notch)

// ---------------- XLR sockets (Neutrik NC3FAH1 and NC5FAH, same housing) ----------------
// Dimensions from the Neutrik drawings and 3D models: axis 12.5 mm above the board; flange front face 4.885 mm BEHIND the board
// edge (pin 1 lies 12.7 mm behind it); flange 25.3 x 25.3 mm; nose d 21.6 mm, 2.7 mm in front of the flange; rear face 19.5 mm
// behind the flange front face; curved roof, apex 24.9 mm above the board; release tab ("PUSH") 5.8 .. 6.6 mm in front of the
// flange, 10 mm wide, 22.65 .. 29.13 mm above the board, pressed towards the flange (about 3 mm travel).
// The front wall is the front panel (library module xp_*): in front of the flange it is 2.0 mm thick (gap 0.2 mm); in front of
// it a pocket reaches back to the panel, the nose stands 0.5 mm out of the panel, the release tab lies in the pocket and is
// pressed from the front or from above (finger notch through the lid). One A-SCREW-1-8 (PLASTITE 2.9 x 8) from the front through
// the panel into the top left ear; the bottom right ear lies below the nose 2.6 mm above the board, it stays free.
// Supports: stop plate behind the rear face and a rib on the roof apex (library cs_xlr_fah).
xlr_axis      = xp_axis;         // 12.5
xlr_out       = is_num(field("xlr_out")) ? field("xlr_out") : 0;       // socket moved out by this much (record)
rj45_out      = is_num(field("rj45_out")) ? field("rj45_out") : 0;
rj45_front    = cs_rj45_front - rj45_out;
xlr_flange    = cs_xlr_flange - xlr_out;   // y of the flange front face (library 4.885)
xlr_depth     = cs_xlr_depth;    // rear face behind the flange front face (19.5)
xlr_open_d    = xp_open_d;       // plug opening / pocket (24)
xlr_slot_d    = xp_slot_d;       // slot in the panel around the nose (22.6)
xlr_ear       = [-xp_ear, xp_ear];   // screwed ear relative to the axis [x, z]
// sockets for the library module: [type, axis, flange front face, block from, block to]
xp_list = [for (x = xlr) ["fah", x[0], xlr_flange, x[1], x[2]]];

// ---------------- USB-C socket HX TYPE-C 16P L10.0 ----------------
// Metal shell 8.94 x 3.26 mm, 10 mm long, top face 3.31 mm above the board. Its front ends 2.79 mm beyond the board edge
// = 0.01 mm behind the outer wall face: the plug stays outside, the frame encloses the shell with 0.2 mm of clearance.

// ---------------- RJ45 socket HanRun HY931147C ----------------
// Body 16.0 mm wide, 13.95 mm high, front face 0.15 mm behind the board edge (10.92 mm in front of the two locating pegs);
// LEDs in the lower corners of the front face, latch of the plug downwards.

// ---------------- Button, LEDs ----------------
button_h      = 1.5;     // GT-TW084A-H015-L1: actuator top above the board
button_hole_d = 5.4;     // lid hole for the plunger (d 5.0)
led_h         = 1.1;     // LED 0805: top above the board
led_bore_d    = is_num(field("led_bore")) ? field("led_bore") : 3.2;   // light well: bore through lid and tube
led_tube_d    = is_num(field("led_tube")) ? field("led_tube") : 5.2;     // outer diameter of the tube
led_tube_to   = 2.6;     // the tube ends this far above the board

// ---------------- Wall openings, base walls, supports ----------------

// Closed frames (rahmen_lib.scad): lower half in the base, upper half in the hood; no plain cutouts and no low base walls any more.
// All XLR sockets share one straight joint at the height of their axis; USB-C: joint in the middle of the shell.
// USB-C beside a flush RJ45: the low joint runs on up to the frame of the RJ45 (the two base walls join), no narrow strip of the hood between them.
usb_u0    = len(usb) == 0 ? 0 : len(rj45) > 0 && rj45_out > 0 && rj45_side == usb[0] && usb[1] > rj45[0] && usb[1] - rj45[0] < 21 ? rj45[0] + 11 - 2 * fr_side : usb[1] - 7;
fr_list   = concat(
  [xlr_out > 0 ? rn_e(xlr[0][0] - 12.7, xlr[len(xlr) - 1][0] + 13.0, [for (x = xlr) x[0]])
               : fr_xlr_e(xlr[0][0] - 12.5, xlr[len(xlr) - 1][0] + 12.5, [for (x = xlr) x[0]])],
  len(usb) > 0 ? [[usb[0], usb_u0, usb[1] + 7, 1.68, [fr_usb_hx(usb[1])], 0, 0, [-0.3, is_num(field("usb_skirt")) ? field("usb_skirt") : 0.8, 3.18, usb[1] - 8, usb[1] + 8], 0, [len(rj45) > 0 && rj45_side == usb[0] && abs(rj45[0] - usb[1]) < 21 ? 0 : 1, 1]]] : [],
  len(rj45) > 0 && rj45_out > 0 ? [[rj45_side, rj45[0] - 11, rj45[0] + 11, 7, [fr_rj(rj45[0])], rj45_front, 0, [-0.3, 0.6, 8.5]]] : []);
openings   = [];
base_walls = [];

// Supports from the lid on top of and behind every connector, from the library by connector type:
// [side, u0, u1, d0, d1, bottom edge above the board]; d = distance from the board edge inwards
//   XLR    rib on the roof apex + stop plate behind the rear face (gap 0.3)
//   RJ45   two ribs on the top (above the shield springs near the front, joined to the wall there) + block behind the rear face
//   USB-C  rib on the shell (joined to the wall above the cutout) + stepped blocks behind the rear face
// Gaps above a connector lie on a layer boundary (0.20 .. 0.40 mm, here 0.25 .. 0.30), behind a rear face 0.25 mm (XLR 0.3).
usb_behind  = field("usb_behind");
rj45_behind = field("rj45_behind");
// a support moves with its socket; what is joined to the wall stays joined to the wall
function moved(e, s) = [e[0], e[1], e[2], e[3] < 0 ? e[3] : e[3] - s, e[4] - s, e[5]];
supports = concat(
  [for (x = xlr) for (e = cs_xlr_fah("B", x[0], H)) moved(e, xlr_out)],
  len(usb)  > 0 ? (len(usb_behind) > 0 ? cs_usbc_hx_l10(usb[0], usb[1], H, usb_behind) : cs_usbc_hx_l10(usb[0], usb[1], H)) : [],
  len(rj45) > 0 ? [for (e = (is_num(rj45_behind) ? cs_rj45_hy931147c(rj45_side, rj45[0], H, rj45_behind) : cs_rj45_hy931147c(rj45_side, rj45[0], H))) moved(e, rj45_out)] : []);

holes = len(button) > 0 ? [[button[0], button[1], button_hole_d]] : [];

// RJ45: its face lies 2.95 mm behind the outer wall face. Recess in front of it, closed frame around the socket (rahmen_lib rr_*):
// the hood carries the frame beside and above the socket, the base a sill in front of the board edge.
rr_list = len(rj45) > 0 && rj45_out == 0 ? [[rj45_side, rj45[0], cs_rj45_front, rj45[0] - 12.2, rj45[0] + 11.2, [1, 1], field("rj45_relief")]] : [];

// ---------------- Hood additions ----------------
// XLR: block between inner wall face and panel, pocket, slot, screw hole - library xp_hood_add / xp_hood_cuts
// XLR screw: head seat on the panel front face, tip in the ear (feature list)
xlr_head_y = xp_front(xp_list[0]);
xlr_tip_y  = xlr_head_y + xp_screw_l;

// Shaft from the lid down to the jumper (same construction as the shaft of the library):
//   s = [x0, y0, x1, y1, wall, bottom, recesses]
//       x0 .. x1, y0 .. y1  inner opening, about 2 mm of room around the header for pliers
//       wall                wall thickness
//       bottom              lower end of the walls above the board top side (a jumper, 2.5 mm, cannot slip under it)
//       recesses            [[x0, y0, x1, y1, h], ...]: inside these boxes the wall ends only h above the board (over taller parts)
// The walls are clipped to the cavity, they never reach through the outer wall.
function shaft_wall(s, i) = is_list(s[4]) ? s[4][i] : s[4];     // i = 0 left, 1 front, 2 right, 3 back
module shaft_walls(s) {
  wl = shaft_wall(s, 0); wf = shaft_wall(s, 1); wr = shaft_wall(s, 2); wb = shaft_wall(s, 3);
  difference() {
    intersection() {
      translate([s[0] - wl, s[1] - wf, z_pcb_top + s[5]]) cube([s[2] - s[0] + wl + wr, s[3] - s[1] + wf + wb, H - s[5] + 0.01]);
      translate([0, 0, z_pcb_top]) linear_extrude(H + 0.01) cavity2d();
    }
    translate([s[0], s[1], z_pcb_top - 1]) cube([s[2] - s[0], s[3] - s[1], H + 2]);
    for (a = s[6]) translate([a[0], a[1], z_pcb_top - 1]) cube([a[2] - a[0], a[3] - a[1], a[4] + 1]);
  }
}
module shaft_opening(s) {
  zu = is_list(s[4]) ? 0 : H - 1;      // walls given as a list: keep the whole opening clear down to the board
  translate([s[0], s[1], z_pcb_top + zu]) cube([s[2] - s[0], s[3] - s[1], H - zu + top_t + 1]);
}

// Light wells: one tube per LED from the lid down to just above the board. The LED is visible through the bore; the tube keeps
// the light of the two LEDs apart. Two tubes are joined by a thin web. An optional light pipe fits into the bore.
module led_tubes() {
  for (p = leds) translate([p[0], p[1], z_pcb_top + led_tube_to]) cylinder(d = led_tube_d, h = H - led_tube_to + 0.01);
  if (len(leds) == 2) hull() for (p = leds) translate([p[0], p[1], z_pcb_top + led_tube_to]) cylinder(d = 1.0, h = H - led_tube_to + 0.01, $fn = 16);
}
module led_bores() {
  for (p = leds) translate([p[0], p[1], z_pcb_top]) cylinder(d = led_bore_d, h = H + top_t + 1);
}

// ---------- Markings (ANSI E1.11-2024: isolated port 10.4, termination state 4.9 / 10.3) ----------
// Engraved with the library modules wall_marking / lid_marking (Fira Sans Condensed Bold, 0.6 mm deep, at least 3.0 mm).
//   Front: the text of iso_marks centred below each XLR socket on the base wall (it closes the cutout below the socket; the
//          round recess for the socket starts 0.2 mm above the board in the middle -> text centre 4.4 mm below the board top
//          side, capitals 3.2 mm high: 3.0 mm below the recess, 3.6 mm above the bottom face of the base).
//   Lid:   term_text below the shaft opening above JP1, first line at term_mark, the further lines below it.
markings   = true;                                    // false: no text (geometry otherwise unchanged)
mark_size  = 3.5;                                     // text size (capitals 3.2 mm)
iso_z      = -4.4;                                    // centre height of the front text relative to the board top side
term_text  = ["TERM 120R", "JMP:ON", "OPEN:OFF"];     // same wording as the board silk (jumper fitted = 120 ohm on)
term_lines = len(field("term_lines")) > 0 ? field("term_lines") : term_text;
term_pitch = 4.5;                                     // line pitch on the lid
module front_markings() {
  if (markings) for (m = field("iso_marks")) wall_marking(["B", m[0], iso_z, m[1], mark_size]);
}
module lid_markings() {
  tm = field("term_mark");
  if (markings) for (m = field("lid_marks")) lid_marking(m, H);
  if (markings && len(tm) == 2) for (i = [0 : len(term_lines) - 1])
    lid_marking([term_lines[i], tm[0], tm[1] - i * term_pitch, mark_size, "center"], H);
}

// ---------------- Parts ----------------
function screw2(u) = len([for (v = field("screw2_off")) if (abs(v - u) < 0.1) 1]) == 0
  && (len(rj45) == 0 || rj45_side != "B" || abs(rj45[0] - u) > 26) && (len(usb) == 0 || usb[0] != "B" || abs(usb[1] - u) > 26);
module base_part() {
  difference() {
    union() { base(tabs, base_walls); fr_base_add(fr_list); rr_base_add(rr_list); }
    // second screw (lower right ear), only for the moved sockets. Not beside an RJ45 or USB-C socket on the same wall (metal on the board ground) and not at
    // the border between DMX 1 and DMX 2 (screw2_off): the flange is plastic, but a screw there can touch the contact sheet behind it (isolated DMX ground).
    // DMX Duo: RJ45 and USB-C are on the rear wall.
    if (xlr_out > 0) { xp_base_cuts([for (x = xp_list) if (screw2(x[1])) x]); rn_flange_cuts(xp_list); }
    fr_base_cuts(fr_list);
    rr_base_cuts(rr_list);
    front_markings();
  }
}

// Slot list of the selected lid
function slots(key) = extra_h > 0 && len(field(str(key, "_high"))) > 0 ? field(str(key, "_high")) : field(key);

module lid_part() {
  hood(H, openings, holes, slots("lid_slots"), slots("wall_slots"), [], 0, [], [], supports) {
    union() {
      fr_hood_add(fr_list);
      rr_hood_add(rr_list, H);
      xp_hood_add(xp_list, H);
      if (len(shaft) > 0) shaft_walls(shaft);
      led_tubes();
      if (extra_h > 0) plunger_sleeve();
    }
    union() {
      fr_hood_cuts(fr_list);
      rr_hood_cuts(rr_list, H);
      rx_hood_cuts(xp_list, H_std);   // standard height also for the high lid: the gap for the release lever does not grow with the lid
      if (xlr_out > 0) rn_flange_cuts(xp_list, true);
      if (len(shaft) > 0) shaft_opening(shaft);
      led_bores();
      if (extra_h > 0 && len(button) > 0) translate([button[0], button[1], z_pcb_top + H_std - 1]) cylinder(d = button_hole_d, h = extra_h + top_t + 3);
      for (w = field("wall_recess")) q_(w[0], w[1], w[2], w[3], w[4], w[5]);
      for (f = field("dome_flats")) translate([f[0], f[1], z_pcb_top - 1]) cube([f[2] - f[0], f[3] - f[1], f[4] + 1]);
      front_markings();      // the front text lies on the base wall; cut from the hood as well in case it reaches it
      lid_markings();
    }
  }
}

// Print orientation of the hood: upside down, lid face on the print bed
module print_orientation() {
  translate([0, 0, z_pcb_top + H + top_t]) rotate([180, 0, 0]) children();
}

// Button plunger: rests on the button, protrudes 1.5 mm from the lid. The collar below the lid keeps it from falling out;
// its underside is a cone, so the plunger prints upright without supports.
plunger_len = H + top_t - button_h + 1.5;
collar_d    = is_num(field("collar")) ? field("collar") : 9;
// High lid: a sleeve of the length extra_h below the lid guides the plunger; the collar sits below the sleeve, at the same height above
// the board as in the standard enclosure.
module plunger_sleeve() { if (len(button) > 0) translate([button[0], button[1], z_pcb_top + H_std]) cylinder(d = collar_d, h = extra_h + 0.01); }
module plunger_part() {
  cylinder(d = 5.0, h = plunger_len);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 1.0 - extra_h]) cylinder(d = collar_d, h = 1.0);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 3.0 - extra_h]) cylinder(d1 = 5.0, d2 = collar_d, h = 2.01);
}

// Light pipe (optional, clear filament): stands in the light well, the foot below the tube keeps it from falling out.
// Its top is flush with the lid when it stands 0.2 mm above the LED.
light_pipe_len = H + top_t - led_h - 0.2;
light_pipe_d   = len(field("light_pipe")) == 2 ? field("light_pipe") : [2.8, 4.4];   // [stem, foot]
module light_pipe_part() {
  cylinder(d = light_pipe_d[0], h = light_pipe_len, $fn = 32);
  cylinder(d = light_pipe_d[1], h = 1.0, $fn = 32);
}

if (part == "base")       base_part();
if (part == "lid")        print_orientation() lid_part();
if (part == "plunger")    plunger_part();
if (part == "light_pipe") light_pipe_part();
if (part == "all") { base_part(); %lid_part(); plunger_(); light_pipes_(); }

// --- preview and checks only ---
module plunger_()     { if (len(button) > 0) translate([button[0], button[1], z_pcb_top + button_h]) plunger_part(); }
module light_pipes_() { for (p = leds) translate([p[0], p[1], z_pcb_top + led_h + 0.2]) light_pipe_part(); }
module pcb_body_()    { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, BX, BY, R); }
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

// the same with the depth d0 .. d1 measured from the board edge "B" or "T" inwards
module qs_(side, u0, u1, d0, d1, z0, z1) { if (side == "T") q_(u0, u1, BY - d1, BY - d0, z0, z1); else q_(u0, u1, d0, d1, z0, z1); }

// Envelope bodies of the connectors per dimension drawing and Neutrik 3D model (nominal size)
module xlr_() {
  for (x = xlr) {
    translate([x[0], 0, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) {
      translate([0, 0, xlr_flange - 2.7]) cylinder(d = 21.6, h = 2.71, $fn = 96);            // nose in front of the flange
      translate([0, 0, xlr_flange]) cylinder(d = 21.9, h = 17.5, $fn = 96);                  // round body
      intersection() {                                                                         // curved roof up to the rear face
        translate([0, 0, xlr_flange + 3.9]) cylinder(r = 12.4, h = xlr_depth - 3.9, $fn = 120);
        translate([-6.2, -13, 0]) cube([12.4, 13 - 6.0, 60]);
      }
    }
    q_(x[0] - 12.8, x[0] + 12.5, xlr_flange, xlr_flange + 3.9, 0, 25.3);                     // flange (full square)
    for (s = [1, -1]) translate([x[0] + s * xlr_ear[0], xlr_flange, z_pcb_top + xlr_axis + s * xlr_ear[1]]) rotate([-90, 0, 0]) {
      cylinder(d = 5.4, h = 4.5, $fn = 40);                                                   // ear plate 4.5 mm
      cylinder(d = 5.16, h = 6.5, $fn = 40);                                                  // and its tube up to 6.5 mm
    }
    q_(x[0] - 5.0, x[0] + 5.0, xlr_flange - 6.6, xlr_flange - 5.8, 22.65, 29.13);            // release tab in front of the socket
    q_(x[0] - 2.47, x[0] + 2.47, xlr_flange - 6.6, xlr_flange, 22.43, 23.45);                // its arm up to the flange
  }
}
module usb_() {
  if (len(usb) > 0) {
    if (usb[0] == "B") q_(usb[1] - 4.47, usb[1] + 4.47, -2.79, 7.21, 0.05, 3.31);
    if (usb[0] == "T") q_(usb[1] - 4.47, usb[1] + 4.47, BY - 7.21, BY + 2.79, 0.05, 3.31);
  }
}
module rj45_() {
  if (len(rj45) > 0) {
    qs_(rj45_side, rj45[0] - 8.0, rj45[0] + 8.0, rj45_front, rj45_front + 21.6, 0, 13.95);                     // body
    if (rj45_out == 0) qs_(rj45_side, rj45[0] - 9.24, rj45[0] + 9.24, rj45_front, rj45_front + 6.7, 0, 15.71);              // shield springs (6.7 mm from the front, maximum size)
    // flush socket: shield springs, largest size of the drawing REV.A/1 (see fr_schraeg in rahmen_lib.scad): [depth behind the face, distance from the body]; heights and widths with +-0.6 / +-0.35 mm
    sp_ = function(a, q) concat([[0, -0.1]], [for (x = [0 : 0.2 : 3.4]) [x, a - q * pow(3.4 - x, 2)]], [[6.7, 0.9], [6.7, -0.1]]);
    if (rj45_out > 0) translate([0, rj45_side == "T" ? BY : 0, 0]) mirror([0, rj45_side == "T" ? 1 : 0, 0]) {
      for (z = [2.3, 8.05]) translate([rj45[0], rj45_front, z_pcb_top + z]) linear_extrude(3.7) for (s = [1, -1]) scale([s, 1]) translate([8.0, 0]) polygon([for (q = sp_(1.24, 0.107)) [q[1], q[0]]]);
      for (s = [1, -1]) translate([rj45[0] + s * 3 - 2.0, rj45_front, z_pcb_top + 13.95]) rotate([90, 0, 90]) linear_extrude(4.0) polygon(sp_(1.76, 0.152));
    }
  }
}
module round_parts_() { for (p = field("round_parts")) translate([p[0], p[1], z_pcb_top + p[3]]) cylinder(d = p[2], h = p[4] - p[3]); }
module parts_() {
  round_parts_();
  for (p = parts) q_(p[0], p[1], p[2], p[3], p[4], p[5]);
  if (len(button) > 0) q_(button[0] - 2.55, button[0] + 2.55, button[1] - 2.55, button[1] + 2.55, 0, button_h);
  for (p = leds) q_(p[0] - 1.0, p[0] + 1.0, p[1] - 0.65, p[1] + 0.65, 0, led_h);
}
module connectors_() { xlr_(); usb_(); rj45_(); }

// Outside / access: XLR plug (d 20 mm), RJ45 plug with boot (14 mm wide, 1 .. 12 mm above the board),
// USB-C plug (overmould 12.35 x 6.5 mm, in front of the wall), jumper pulled upwards through the shaft
module access_() {
  for (x = xlr) translate([x[0], -25, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) cylinder(d = 20, h = 25 + xlr_flange, $fn = 96);
  if (len(rj45) > 0) qs_(rj45_side, rj45[0] - 7.0, rj45[0] + 7.0, -25, rj45_front, 1, 12);
  if (len(usb) > 0 && usb[0] == "B") q_(usb[1] - 6.175, usb[1] + 6.175, -25, -c - t - 0.05, -1.57, 4.93);
  if (len(usb) > 0 && usb[0] == "T") q_(usb[1] - 6.175, usb[1] + 6.175, BY + c + t + 0.05, BY + 25, -1.57, 4.93);
  jn = is_num(field("jumpers")) ? field("jumpers") : 1;
  if (len(parts) > 0) for (i = [0 : jn - 1]) q_(parts[i][0] - 0.3, parts[i][1] + 0.3, parts[i][2] - 0.3, parts[i][3] + 0.3, 0, H + top_t + 5);
  // XLR screw (A-SCREW-1-8, DIN 7981 ST2.9 x 9.5 as the larger head): head d 5.6 x 2.4 in front of the panel and screwdriver
  // d 5.0 in front of it, shank d 3.0 up to the flange front face; the part in the ear is not checked
  for (x = xlr) translate([x[0] + xlr_ear[0], 0, z_pcb_top + xlr_axis + xlr_ear[1]]) rotate([-90, 0, 0]) {
    translate([0, 0, xlr_head_y - 2.4]) cylinder(d = 5.6, h = 2.4, $fn = 40);
    translate([0, 0, -25]) cylinder(d = 5.0, h = xlr_head_y - 2.4 + 25, $fn = 40);
    translate([0, 0, xlr_head_y - 0.01]) cylinder(d = 3.0, h = xlr_flange - xlr_head_y, $fn = 32);
  }
}

if (part == "fitted_lid")       lid_part();
if (part == "board")            pcb_body_();
if (part == "envelopes")        { connectors_(); parts_(); }
if (part == "access")           { access_(); plunger_(); light_pipes_(); }
if (part == "check_base_lid")   intersection() { base_part(); lid_part(); }
if (part == "check_base_board") intersection() { base_part(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, BX, BY, R); }
if (part == "check_lid_board")  intersection() { lid_part(); translate([0, 0, -0.01]) pcb_body_(); }   // the bosses rest on the board
if (part == "check_parts")      intersection() { union() { base_part(); lid_part(); } union() { connectors_(); parts_(); } }
if (part == "check_access")     intersection() { union() { base_part(); lid_part(); } union() { access_(); translate([0, 0, 0.02]) plunger_(); light_pipes_(); } }
if (part == "check_moving")     intersection() { union() { translate([0, 0, 0.02]) plunger_(); light_pipes_(); } union() { connectors_(); round_parts_(); for (p = parts) q_(p[0], p[1], p[2], p[3], p[4], p[5]); } }
if (part == "view")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } color([0.72, 0.73, 0.76]) lid_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } }
// Feature list for the check script
if (part == "data") echo(BX = BX, BY = BY, H = H, extra_h = extra_h, collar_d = collar_d, c = c, t = t, top_t = top_t, base_t = base_t, z_pcb_top = z_pcb_top, holes = MH, posts = posts,
                         xlr = xlr, xlr_axis = xlr_axis, xlr_flange = xlr_flange, xlr_open_d = xlr_open_d, xlr_slot_d = xlr_slot_d,
                         usb = usb, rj45 = rj45, rj45_side = rj45_side, jumpers = field("jumpers"), shaft = shaft, button = button,
                         button_hole_d = button_hole_d, leds = leds, led_bore_d = led_bore_d, light_pipe_d = light_pipe_d, led_tube_d = led_tube_d, led_tube_to = led_tube_to,
                         openings = openings, supports = supports, lid_slots = slots("lid_slots"), wall_slots = slots("wall_slots"),
                         xlr_ear = xlr_ear, xlr_panel = [xp_panel, xp_gap], xlr_head_y = xlr_head_y, xlr_tip_y = xlr_tip_y, notch = xp_notch);
