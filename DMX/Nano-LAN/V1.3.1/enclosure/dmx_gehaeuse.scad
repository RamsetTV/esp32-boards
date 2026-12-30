// DMX Nano USB V1.4.1: record "nano_usb_v141"; DMX Nano LAN V1.3.1: record "nano_lan_v131" (sockets further out, closed frames around the connectors, library rahmen_lib.scad).
// Enclosure for the DMX boards DMX Nano USB, DMX Mini USB and DMX Mini LAN (board revisions V1.0, V1.1 and V1.2) and DMX Nano LAN
// (board revisions V1.0 and V1.1) (switch: board; the records of V1.0 .. V1.2 are the same except the Mini LAN shaft ->
// "mini_lan_v11" for Mini LAN V1.1 and V1.2). The records follow V1.2 / Nano LAN V1.1; the changes against the earlier
// revisions are noted at the records, the enclosure still fits the earlier boards.
// Material: ASA or ABS (heat resistance; the board reaches up to 80 degC locally), not PLA.
// Markings (ANSI E1.11-2024, engraved, switch: markings): "ISO" below every XLR socket on the front (the DMX port is isolated
// against ground loops - not a mains isolation) and the termination jumper positions next to the shaft above JP1, with the
// same wording as the board silk.
// part = "base" (base) | "lid" (hood) | "plunger" (button plunger) | "light_pipe" (optional) | "all" (everything, preview)
// Usage: openscad -o dmx_mini_lan_lid.stl -D "part=\"lid\"" -D "board=\"mini_lan\"" dmx_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
//
// Board coordinates in mm: origin at the bottom left board corner, XLR sockets on the bottom edge (y = 0).
// Positions are taken from the manufacturing data of the boards (placement list, drill files), part dimensions from the
// datasheets -> verify on the real parts.
//
// Construction (shared library gehaeuse_lib.scad, same scheme as the enclosure of the IR-RF-Controller):
//  - base with standoffs, hood with screw bosses; M3 x 16 socket head cap screws from below, heads recessed in the base
//  - base walls under all wall openings (cover the board underside and the solder joints)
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
board = "nano_lan_v131";     // "nano_usb_v141" | "nano_lan_v131" | "nano_usb" | "mini_usb" | "mini_lan" | "mini_lan_v11" | "nano_lan"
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
//   rj45        RJ45 socket on the bottom edge [centre x, cutout from x, cutout to x]
//   shaft       shaft above the termination jumper [x0, y0, x1, y1, wall, bottom, recesses] (see shaft_walls; x0 = -0.6:
//               the left enclosure wall is that side of the shaft)
//   button      BOOT button [x, y]
//   leds        status LEDs [[x, y], ...]
//   led_bore    (optional) bore of the light wells, default led_bore_d (for LEDs closer than 6 mm to each other)
//   light_pipe  (optional) light pipe [stem diameter, foot diameter], default [2.8, 4.4]
//   lid_slots   ventilation slots in the lid [x0, y0, x1, y1] (slots run in y direction, 2 mm wide, 4 mm pitch)
//   wall_slots  ventilation slots in the walls [side, from, to, z0, z1] (heights above the board; 2 mm wide, 4.5 mm pitch)
//               Nano USB / Nano LAN: lower row up to 20 mm (air inlet) and upper row 22.5 .. 27 mm (air outlet), 2.5 mm web between.
//               The lower row starts at 2 mm; at 4 mm where parts of the PoE line side, the isolation barrier, the USB input or an
//               LED lie behind the wall. No lid slot lies above the isolation barrier of the DMX port (transceiver, DC/DC
//               converter, 1812 capacitor, copper gap) or closer to the PoE line side than the slots above the PoE module.
//   lid_slots_high, wall_slots_high  (optional) the same two lists for the high lid (extra_h > 0); without them the standard lists apply.
//               High lid: the upper row of wall slots reaches up to 2 mm below the lid (22.5 .. 37 mm)
//   out         (optional) sockets further out than on the earlier revisions [XLR, RJ45] in mm: closed frames for the new position
//   xlr_frames  (optional) frame entries for the XLR socket in place of the standard entry
//   frames      (optional) further frame entries for fr_* (rahmen_lib.scad) in place of the standard frame of the USB-C socket
//   parts       envelope boxes of tall parts [x0, x1, y0, y1, z0, z1] (z above the board top side) - checks and preview only
//   usb_behind  (optional) parts behind the USB-C socket for its support blocks, see cs_usbc_hx_l10 in the library
//   rj45_behind (optional) height of the parts behind the RJ45 socket, see cs_rj45_hy931147c in the library
//   iso_marks   markings below the XLR sockets on the front [[axis x, text], ...] (same text as the board silk)
//   term_mark   centre [x, y] of the first line of the jumper marking on the lid (lines: term_text, see "Markings")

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
  // above the ESP32-C3, the 3.3 V converter and the USB input; not above U11, U12 and C48 (isolation barrier)
  ["lid_slots",  [[35, 18, 47, 30], [31, 31.5, 41, 40], [43, 31.5, 49, 42.5], [36.5, 1, 42.5, 16.5], [44.5, 7.5, 46.5, 16.5]]],
  // rear wall x 8 .. 28 (behind it U11 and U12) and front wall (D1): lower edge 4 mm
  ["wall_slots", [["R", 7.5, 43, 2, 20], ["T", 8, 28, 4, 20], ["T", 30.5, 43, 2, 20], ["L", 7, 24, 2, 20], ["B", 38, 44, 4, 20],
                  ["R", 7.5, 43, 22.5, 27], ["T", 8, 28, 22.5, 27], ["T", 30.5, 43, 22.5, 27], ["L", 7, 24, 22.5, 27], ["B", 38, 44, 22.5, 27]]],
  ["lid_slots_high",  [[35, 18, 47, 30], [31, 31.5, 41, 40], [43, 31.5, 49, 42.5], [36.5, 1, 42.5, 16.5], [44.5, 7.5, 46.5, 16.5]]],
  ["wall_slots_high", [["R", 7.5, 43, 2, 20], ["T", 8, 28, 4, 20], ["T", 30.5, 43, 2, 20], ["L", 7, 24, 2, 20], ["B", 38, 44, 4, 20],
                       ["R", 7.5, 43, 22.5, 37], ["T", 8, 28, 22.5, 37], ["T", 30.5, 43, 22.5, 37], ["L", 7, 24, 22.5, 37], ["B", 38, 44, 22.5, 37]]],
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
  // above W5500, PoE module, ESP32-C3 (not above the antenna), 5 V input switch, USB input, crystal and 3.3 V converter;
  // not above U11, U12 and C47 (isolation barrier) and not above the RJ45 socket
  ["lid_slots",  [[31, 35, 41, 45], [47, 7, 60, 26], [51, 47, 61, 58],
                  [43, 28.5, 65, 44.5], [47, 47, 49, 58], [17.5, 48.3, 27.5, 55.5], [31, 47, 33, 57.5], [35, 56, 45, 62]]],
  // right, front and left wall (PoE side, LEDs): lower edge 4 mm as before
  ["wall_slots", [["R", 3.5, 42, 4, 20], ["T", 31.5, 42.5, 2, 20], ["T", 44, 60, 2, 20], ["L", 7, 24, 4, 20], ["L", 50, 52, 4, 20], ["B", 46, 66, 4, 20],
                  ["R", 3.5, 42, 22.5, 27], ["T", 31.5, 42.5, 22.5, 27], ["T", 44, 60, 22.5, 27], ["L", 7, 24, 22.5, 27], ["L", 50, 52, 22.5, 27], ["B", 46, 66, 22.5, 27]]],
  ["iso_marks",  [[12.6, "DMX ISO"]]],
  ["term_mark",  [12.5, 25.2]],
  ["lid_slots_high",  [[31, 35, 41, 45], [47, 7, 60, 26], [51, 47, 61, 58],
                       [43, 28.5, 65, 44.5], [47, 47, 49, 58], [17.5, 48.3, 27.5, 55.5], [31, 47, 33, 57.5], [35, 56, 45, 62]]],
  ["wall_slots_high", [["R", 3.5, 42, 4, 20], ["T", 31.5, 42.5, 2, 20], ["T", 44, 60, 2, 20], ["L", 7, 24, 4, 20], ["L", 50, 52, 4, 20], ["B", 46, 66, 4, 20],
                       ["R", 3.5, 42, 22.5, 37], ["T", 31.5, 42.5, 22.5, 37], ["T", 44, 60, 22.5, 37], ["L", 7, 24, 22.5, 37], ["L", 50, 52, 22.5, 37], ["B", 46, 66, 22.5, 37]]],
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

// New revisions with the sockets further out: XLR 5.20 mm, RJ45 2.95 mm (Nano LAN also 2.0 mm to the right). "out" = [XLR, RJ45]
function neu_(alt, aus) = concat([for (e = alt) if (len([for (n = aus) if (n[0] == e[0]) 1]) == 0) e], aus);
// Nano USB: the joint lies at half height of the USB-C shell on both sides of the port. Between XLR ring and port there are only 2.2 mm (26.09 - 23.5
// minus the clearances): the collar of the base ends 9.2 mm above the board on the right of the ring, where the ring has already receded, so that the
// collar (1.25 mm) and the wall of the hood beside the port (1.24 mm) both keep more than 1.2 mm. The skirt starts beside the flange of the XLR socket (up to 25.25).
// Small soldered parts keep at least 0.4 mm to base and lid (a printed part varies by about 0.2 mm): the support blocks behind the USB-C socket start
// 0.9 and 2.0 mm above the board (0603 resistors, SOT-23-6), the recess of the shaft above the transceiver at 3.2 mm. "skirt_relief": see the hood cuts.
klein_ = [["usb_behind", [[1.3, 0.65], [1.6, 1.75]]], ["shaft", [-0.6, 28.46, 6.67, 37.54, 1.6, 1.5, [[6.4, 34.6, 8.5, 39.4, 3.2]]]]];
nano_usb_v141 = neu_(nano_usb, concat(klein_, [["out", [5.20, 0]],
  ["xlr_frames", [["B", 0.1, 23.2, 12.5, [["rund", 12.6, 12.5, 21.8]], -2.8, 0, 0], ["B", 13, 24.65, 9.3, [["rund", 12.6, 12.5, 21.8]], -2.8, 0, 0]]],
  ["frames", [["B", 24, 37.56, 1.68, [["usb", 30.56, 1.68, 8.94, 3.26, 1.17]], 0, 0, [-0.3, 0.8, 3.18, 25.46, 38.5], 0, [0, 1]]]]]));
// Nano LAN: post in the middle below the RJ45 socket (the one at 44.0 would touch its solder pins at the new position); the front wall slots start
// beside the frame of the RJ45 socket (it ends at 46.7, its skirt at 47.7).
// Post at 50.0: 0.2 mm further in than on V1.3, it stood only 0.1 mm from the lid.
function slots_(l) = [for (s = l) s[0] == "B" ? ["B", 50.5, s[2], s[3], s[4]] : s];
function von_(rec, key) = [for (e = rec) if (e[0] == key) e[1]][0];
nano_lan_v131 = neu_(nano_lan, concat(klein_, [["skirt_relief", ["T", 16.5, 21, 0.75]], ["out", [5.20, 2.95]], ["rj45", [35.7, 26.2, 44.0]],
  ["posts", [[3.0, 3.0, 5], [22.5, 3.0, 5], [35.7, 3.0, 5], [65.5, 3.0, 5], [50.0, 60.8, 5]]],
  ["wall_slots", slots_(von_(nano_lan, "wall_slots"))], ["wall_slots_high", slots_(von_(nano_lan, "wall_slots_high"))]]));
boards = [["nano_usb_v141", nano_usb_v141], ["nano_lan_v131", nano_lan_v131], ["nano_usb", nano_usb], ["mini_usb", mini_usb], ["mini_lan", mini_lan], ["mini_lan_v11", mini_lan_v11], ["nano_lan", nano_lan]];   // a further board: one more entry here
sel  = [for (b = boards) if (b[0] == board) b[1]];
assert(len(sel) == 1, str("board: one of ", [for (b = boards) b[0]]));
data = sel[0];
function field(key) = let(r = [for (e = data) if (e[0] == key) e[1]]) len(r) > 0 ? r[0] : [];

// The board record is selected above the include: the library assigns BX, BY and MH first, and OpenSCAD evaluates a
// reassignment at the position of the first assignment.
aus      = field("out");
neu      = len(aus) > 0;
xlr_aus  = neu ? aus[0] : 0;
rj45_aus = neu ? aus[1] : 0;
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
shaft  = field("shaft");
button = field("button");
leds   = field("leds");
parts  = field("parts");

H_std = 29;        // inner height of the standard lid
H = H_std + extra_h;   // inner height above the board: XLR flange 25.3 mm, release tab 29.13 mm (it lies in the finger notch)
wall_to = -0.3;    // base walls: top edge relative to the board top side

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
// Boards with "out" (sockets further out): the flange stands 0.315 mm in front of the board edge, just behind the wall; the nose protrudes 0.2 mm from the wall.
cs_xlr_flange  = 4.885 - xlr_aus;                       // the supports of the library follow the sockets
cs_rj45_front  = 0.15 - rj45_aus;
cs_rj45_rear   = cs_rj45_front + 21.60;
cs_rj45_spring = [cs_rj45_front + 7.2, 15.71];
xlr_axis      = xp_axis;         // 12.5
xlr_flange    = cs_xlr_flange;   // y of the flange front face (4.885, library)
xlr_depth     = cs_xlr_depth;    // rear face behind the flange front face (19.5)
xlr_open_d    = xp_open_d;       // plug opening / pocket (24)
xlr_slot_d    = xp_slot_d;       // slot in the panel around the nose (22.6)
xlr_ear       = [-xp_ear, xp_ear];   // screwed ear relative to the axis [x, z]
// sockets for the library module: [type, axis, flange front face, block from, block to]
xp_list = [for (x = xlr) ["fah", x[0], cs_xlr_flange, x[1], x[2]]];

// ---------------- USB-C socket HX TYPE-C 16P L10.0 ----------------
// Metal shell 8.94 x 3.26 mm, 10 mm long, top face 3.31 mm above the board. Its front ends 2.79 mm beyond the board edge
// = 0.01 mm behind the outer wall face: the plug stays outside, the frame encloses the shell.
usb_w   = 9.34;    // opening of the frame (shell 8.94 x 3.26 mm, 0.2 mm clearance)
usb_top = 3.51;    // top edge of the frame opening above the board

// ---------------- RJ45 socket HanRun HY931147C ----------------
// Body 16.0 mm wide, 13.95 mm high, front face 0.15 mm behind the board edge (10.92 mm in front of the two locating pegs);
// LEDs in the lower corners of the front face, latch of the plug downwards. The frame leaves the whole front face free.
rj45_top      = 14.15;   // top edge of the frame opening above the board

// ---------------- Button, LEDs ----------------
button_h      = 1.5;     // GT-TW084A-H015-L1: actuator top above the board
button_hole_d = 5.4;     // lid hole for the plunger (d 5.0)
led_h         = 1.1;     // LED 0805: top above the board
led_bore_d    = is_num(field("led_bore")) ? field("led_bore") : 3.2;   // light well: bore through lid and tube
led_tube_d    = 5.2;     // outer diameter of the tube
led_tube_to   = 2.6;     // the tube ends this far above the board

// ---------------- Wall openings, base walls, supports ----------------
// Closed frames (rahmen_lib.scad): lower half in the base, upper half in the hood; no plain cutouts and no low base walls any more
xlr_to    = len(rj45) > 0 ? rj45[0] - 8.4 : xlr[len(xlr) - 1][0] + 12.5;    // boards without "out": the XLR block ends at the recess of the RJ45 socket
frames    = field("frames");
fr_list   = concat(
  len(field("xlr_frames")) > 0 ? field("xlr_frames") : [neu ? rn_e(xlr[0][0] - 12.5, len(rj45) > 0 ? rj45[0] + 11 : xlr_to, [for (x = xlr) x[0]], len(rj45) > 0 ? rj45[0] : []) : fr_xlr_e(xlr[0][0] - 12.5, xlr_to, [for (x = xlr) x[0]])],
  len(frames) > 0 ? frames : len(usb) > 0 ? [[usb[0], usb[1] - 7, usb[1] + 7, 1.68, [fr_usb_hx(usb[1])], 0, 0, [-0.3, 0.8, 3.18], 0, [usb[0] == "T" ? 1 : 0, 1]]] : []);
// boards without "out": recess in front of the RJ45 socket (its face lies 2.95 mm behind the outer wall face)
rr_list   = len(rj45) > 0 && !neu ? [["B", rj45[0], cs_rj45_front, rj45[0] - 8.4, rj45[0] + 12.2, [2, 1]]] : [];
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
supports = concat(
  [for (x = xlr) for (e = cs_xlr_fah("B", x[0], H)) e],
  len(usb)  > 0 ? (len(usb_behind) > 0 ? cs_usbc_hx_l10(usb[0], usb[1], H, usb_behind) : cs_usbc_hx_l10(usb[0], usb[1], H)) : [],
  len(rj45) > 0 ? (is_num(rj45_behind) ? cs_rj45_hy931147c("B", rj45[0], H, rj45_behind) : cs_rj45_hy931147c("B", rj45[0], H)) : []);

holes = len(button) > 0 ? [[button[0], button[1], button_hole_d]] : [];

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
module shaft_walls(s) {
  difference() {
    intersection() {
      translate([s[0] - s[4], s[1] - s[4], z_pcb_top + s[5]]) cube([s[2] - s[0] + 2 * s[4], s[3] - s[1] + 2 * s[4], H - s[5] + 0.01]);
      translate([0, 0, z_pcb_top]) linear_extrude(H + 0.01) cavity2d();
    }
    translate([s[0], s[1], z_pcb_top - 1]) cube([s[2] - s[0], s[3] - s[1], H + 2]);
    for (a = s[6]) translate([a[0], a[1], z_pcb_top - 1]) cube([a[2] - a[0], a[3] - a[1], a[4] + 1]);
  }
}
module shaft_opening(s) {
  translate([s[0], s[1], z_pcb_top + H - 1]) cube([s[2] - s[0], s[3] - s[1], top_t + 2]);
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
term_pitch = 4.5;                                     // line pitch on the lid
module front_markings() {
  if (markings) for (m = field("iso_marks")) wall_marking(["B", m[0], iso_z, m[1], mark_size]);
}
module lid_markings() {
  tm = field("term_mark");
  if (markings && len(tm) == 2) for (i = [0 : len(term_text) - 1])
    lid_marking([term_text[i], tm[0], tm[1] - i * term_pitch, mark_size, "center"], H);
}

// ---------------- Parts ----------------
module base_part() {
  difference() {
    union() { base(tabs, base_walls); fr_base_add(fr_list); if (!neu) rx_base_add([for (x = xlr) x[0]]); rr_base_add(rr_list); }
    fr_base_cuts(fr_list);
    // No screw in the lower right ear of the XLR socket: a metal screw there can touch the ground contact of the socket (isolated DMX ground) and
    // would stand close to the metal of the RJ45 or USB-C socket beside it (board ground).
    if (neu) rn_flange_cuts(xp_list);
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
      rx_hood_cuts(xp_list, H_std);   // standard height also for the high lid
      if (neu) rn_flange_cuts(xp_list, true);
      // between flange and USB-C shell the skirt would be a 0.4 mm blade: it ends above the shell
      if (len(frames) > 0) fr_box("B", 25.3, 26.4, -0.45, 1, -1, 3.3);
      if (len(field("skirt_relief")) > 0) let(r = field("skirt_relief")) fr_box(r[0], r[1], r[2], -c, 1, -1, r[3]);   // [side, from, to, z]: the skirt of the USB-C frame ends higher above R3 and R4 (0.35 mm high)
      if (len(shaft) > 0) shaft_opening(shaft);
      led_bores();
      if (extra_h > 0 && len(button) > 0) translate([button[0], button[1], z_pcb_top + H_std - 1]) cylinder(d = button_hole_d, h = extra_h + top_t + 3);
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
collar_d    = 9;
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

// Envelope bodies of the connectors per dimension drawing and Neutrik 3D model (nominal size)
module xlr_() {
  for (x = xlr) {
    translate([x[0], 0, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) {
      translate([0, 0, xlr_flange - 2.7]) cylinder(d = neu ? 21.8 : 21.6, h = 2.71, $fn = 96);            // nose in front of the flange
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
module usb_() { if (len(usb) > 0) fr_y(usb[0], -2.79, 7.21) fr_2d(fr_usb_hx(usb[1]), 0); }      // rounded shell, corner radius 1.17
module rj45_() {
  if (len(rj45) > 0) {
    q_(rj45[0] - 8.0, rj45[0] + 8.0, cs_rj45_front, cs_rj45_rear, 0, 13.95);                                 // body
    // shield springs, largest size of the drawing REV.A/1 (see fr_schraeg in rahmen_lib.scad): [depth behind the face, distance from the body]; heights and widths with +-0.6 / +-0.35 mm
    sp_ = function(a, q) concat([[0, -0.1]], [for (x = [0 : 0.2 : 3.4]) [x, a - q * pow(3.4 - x, 2)]], [[6.7, 0.9], [6.7, -0.1]]);
    for (z = [2.3, 8.05]) translate([rj45[0], cs_rj45_front, z_pcb_top + z]) linear_extrude(3.7) for (s = [1, -1]) scale([s, 1]) translate([8.0, 0]) polygon([for (q = sp_(1.24, 0.107)) [q[1], q[0]]]);
    for (s = [1, -1]) translate([rj45[0] + s * 3 - 2.0, cs_rj45_front, z_pcb_top + 13.95]) rotate([90, 0, 90]) linear_extrude(4.0) polygon(sp_(1.76, 0.152));
  }
}
module parts_() {
  for (p = parts) q_(p[0], p[1], p[2], p[3], p[4], p[5]);
  if (len(button) > 0) q_(button[0] - 2.55, button[0] + 2.55, button[1] - 2.55, button[1] + 2.55, 0, button_h);
  for (p = leds) q_(p[0] - 1.0, p[0] + 1.0, p[1] - 0.65, p[1] + 0.65, 0, led_h);
}
module connectors_() { xlr_(); usb_(); rj45_(); }

// Outside / access: XLR plug (d 20 mm), RJ45 plug with boot (14 mm wide, 1 .. 12 mm above the board),
// USB-C plug (overmould 12.35 x 6.5 mm, in front of the wall), jumper pulled upwards through the shaft
module access_() {
  for (x = xlr) translate([x[0], -25, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) cylinder(d = 20, h = 25 + xlr_flange, $fn = 96);
  if (len(rj45) > 0) q_(rj45[0] - 7.0, rj45[0] + 7.0, -25, cs_rj45_front, 1, 12);
  if (len(usb) > 0 && usb[0] == "B") q_(usb[1] - 6.175, usb[1] + 6.175, -25, -c - t - 0.05, -1.57, 4.93);
  if (len(usb) > 0 && usb[0] == "T") q_(usb[1] - 6.175, usb[1] + 6.175, BY + c + t + 0.05, BY + 25, -1.57, 4.93);
  if (len(parts) > 0) q_(parts[0][0] - 0.3, parts[0][1] + 0.3, parts[0][2] - 0.3, parts[0][3] + 0.3, 0, H + top_t + 5);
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
// Putting together: board with connectors lowered into the base, hood lowered over base and board
if (part == "check_in_base")  intersection() { base_part(); for (dz = [0.02, 0.5, 1, 2, 4, 8]) translate([0, 0, dz]) { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, BX, BY, R); connectors_(); } }
if (part == "check_in_lid")   intersection() { lid_part(); for (dz = [0.02, 0.5, 1, 2, 4, 8]) translate([0, 0, -dz]) { base_part(); connectors_(); parts_(); } }
if (part == "check_moving")     intersection() { union() { translate([0, 0, 0.02]) plunger_(); light_pipes_(); } union() { connectors_(); for (p = parts) q_(p[0], p[1], p[2], p[3], p[4], p[5]); } }
if (part == "view")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } color([0.72, 0.73, 0.76]) lid_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } }
// Feature list for the check script
if (part == "data") echo(BX = BX, BY = BY, H = H, extra_h = extra_h, collar_d = collar_d, c = c, t = t, top_t = top_t, base_t = base_t, z_pcb_top = z_pcb_top, holes = MH, posts = posts,
                         xlr = xlr, xlr_axis = xlr_axis, xlr_flange = xlr_flange, xlr_open_d = xlr_open_d, xlr_slot_d = xlr_slot_d,
                         usb = usb, usb_w = usb_w, usb_top = usb_top, rj45 = rj45, rj45_top = rj45_top, shaft = shaft, button = button,
                         button_hole_d = button_hole_d, leds = leds, led_bore_d = led_bore_d, light_pipe_d = light_pipe_d, led_tube_d = led_tube_d, led_tube_to = led_tube_to,
                         openings = openings, supports = supports, lid_slots = slots("lid_slots"), wall_slots = slots("wall_slots"),
                         xlr_ear = xlr_ear, xlr_panel = [xp_panel, xp_gap], xlr_head_y = xlr_head_y, xlr_tip_y = xlr_tip_y, notch = xp_notch);
