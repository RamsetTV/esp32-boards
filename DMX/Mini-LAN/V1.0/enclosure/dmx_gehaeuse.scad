// Enclosure for the DMX boards DMX Nano USB, DMX Mini USB and DMX Mini LAN, board revision V1.0 (switch: board)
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
//  - XLR sockets: screwed to the front wall and supported by the hood on all sides (see "XLR sockets" below), the hood is fitted
//    from above
//  - every connector (XLR, RJ45, USB-C) is supported from the lid on its top and behind its rear face; the supports come from the
//    library by connector type (cs_xlr_fah, cs_rj45_hy931147c, cs_usbc_hx_l10), a further board gets them automatically
//  - button plunger, light wells above the status LEDs, shaft above the termination jumper
//
// A further board (e.g. a Nano LAN) is added as one more record in the section "Board records" and one entry in the list
// "boards" below it; no other change is needed.
// The library exists with German and with English identifiers. This file uses only names that both variants share and
// calls the library modules with positional arguments, so it builds with either variant.

part  = "all";
board = "nano_usb";     // "nano_usb" | "mini_usb" | "mini_lan"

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
//   lid_slots   ventilation slots in the lid [x0, y0, x1, y1] (slots run in y direction, 2 mm wide, 4 mm pitch)
//   wall_slots  ventilation slots in the walls [side, from, to, z0, z1] (heights above the board)
//   parts       envelope boxes of tall parts [x0, x1, y0, y1, z0, z1] (z above the board top side) - checks and preview only
//   usb_behind  (optional) parts behind the USB-C socket for its support blocks, see cs_usbc_hx_l10 in the library
//   rj45_behind (optional) height of the parts behind the RJ45 socket, see cs_rj45_hy931147c in the library

// DMX Nano USB V1.0: XLR3 (J2) and USB-C (J1) on the bottom edge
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
  ["leds",   [[30.3, 27.7], [30.3, 21.0]]],
  ["lid_slots",  [[35, 18, 47, 30]]],
  ["wall_slots", [["R", 12, 40, 4, 16], ["T", 8, 30, 4, 16], ["L", 7, 24, 4, 16], ["B", 38, 44, 4, 16]]],
  ["parts",  [[2.13, 4.67, 30.46, 35.54, 0, 11.0],      // JP1 with jumper
              [20.6, 26.6, 34.3, 45.9, 0, 10.16],       // U12 DC/DC converter (SIP-4)
              [6.85, 17.15, 34.95, 45.25, 0, 2.65],     // U11 transceiver (SOIC-16 wide)
              [33.23, 49.83, 17.4, 30.6, 0, 2.4],       // U9 ESP32-C3-MINI-1
              [40.84, 44.86, 38.13, 42.13, 0, 3.0],     // L1
              [36.05, 38.75, 1.6, 6.6, 0, 2.4]]],       // D1
];

// DMX Mini USB V1.0: XLR5 (J3), XLR3 (J2) and USB-C (J1) on the bottom edge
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
  ["parts",  [[15.96, 21.04, 31.73, 34.27, 0, 11.0],    // JP1 with jumper
              [41.4, 47.4, 32.7, 44.3, 0, 10.16],       // U12 DC/DC converter (SIP-4)
              [27.85, 38.15, 33.35, 43.65, 0, 2.65],    // U11 transceiver
              [56.45, 74.45, 24.18, 49.69, 0, 3.1],     // U9 ESP32-S3-WROOM-1
              [20.09, 24.11, 43.81, 47.81, 0, 3.0],     // L1
              [64.15, 66.85, 1.6, 6.6, 0, 2.4]]],       // D1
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

boards = [["nano_usb", nano_usb], ["mini_usb", mini_usb], ["mini_lan", mini_lan]];   // a further board: one more entry here
sel  = [for (b = boards) if (b[0] == board) b[1]];
assert(len(sel) == 1, str("board: one of ", [for (b = boards) b[0]]));
data = sel[0];
function field(key) = let(r = [for (e = data) if (e[0] == key) e[1]]) len(r) > 0 ? r[0] : [];

// The board record is selected above the include: the library assigns BX, BY and MH first, and OpenSCAD evaluates a
// reassignment at the position of the first assignment.
include <gehaeuse_lib.scad>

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

H = 29;            // inner height above the board: XLR flange 25.3 mm, release tab 29.2 mm (it lies in the wall notch)
wall_to = -0.3;    // base walls: top edge relative to the board top side

// ---------------- XLR sockets (Neutrik NC3FAH1 and NC5FAH, same housing) ----------------
// Dimensions from the Neutrik dimension drawings (vector drawings, approx. +-0.2 mm):
//   axis 12.5 mm above the board; flange front face 4.885 mm BEHIND the board edge (pin 1 lies 12.7 mm behind the flange
//   front face); flange 25.3 x 25.3 mm, 3.9 mm thick; nose d 21.9 mm, 2.7 mm in front of the flange; rear face 19.5 mm
//   behind the flange front face; curved roof, apex 24.9 mm above the board; release tab ("PUSH") 5.8 .. 6.9 mm in front
//   of the flange, 10 mm wide, top edge 29.2 mm above the board, its lever passes through the top of the flange.
// The flange lies 4.885 mm behind the board edge, inside the enclosure. The hood holds the socket like a front panel:
//   - flange block: the front wall is thickened on the inside up to the flange front face (pull on the plug); its slot around
//     the nose is the panel cutout (Neutrik: d >= 22)
//   - one M3 screw through the front wall into the top left flange ear (see "Mounting screw")
//   - stop plate behind the rear face (insertion force) and a rib on the roof apex (lever forces upwards): library cs_xlr_fah
//   - the slot around the nose is open downwards, so the hood is fitted from above
// The plug passes through a round wall opening; the wall and the lid are open above the release tab.
xlr_axis      = 12.5;
xlr_flange    = cs_xlr_flange;   // y of the flange front face (4.885, library)
xlr_depth     = cs_xlr_depth;    // rear face behind the flange front face (19.5)
xlr_roof      = cs_xlr_roof;     // roof apex above the board (24.9)
xlr_open_d    = 24;      // wall opening for the plug
xlr_cradle_d  = 24.6;    // recess in the base wall below the opening
xlr_slot_d    = 22.6;    // slot in the flange block around the nose
xlr_front_gap = 0.2;     // clearance flange block -> flange front face
xlr_notch_l   = 6.2;     // finger clearance above the release tab (tab 10 mm wide): from axis - 6.2 (screw head on the left) ...
xlr_notch_r   = 9.0;     // ... to axis + 9.0
xlr_notch_to  = 3.6;     // the notch reaches this far behind the inner wall face (the lid is open there as well)
xlr_lever_w   = 11;      // gap in the flange block for the lever of the release tab (tab 10 mm wide)

// Mounting screw: the flange has two ears with d 3.2 holes on a diagonal, 19.8 x 19.8 mm (Neutrik panel cutout: d 22 + 2 x d 3.2).
// Seen from the front the ears sit top left (axis - 9.9 / + 9.9) and bottom right (axis + 9.9 / - 9.9). The ears are 4.5 mm thick
// (flange plate 3.8 mm; measured in the vector drawing). The top left ear is screwed to the front wall: M3 x 16 socket head cap
// screw from the front through the wall and the flange block, through the ear, into a boss of the hood behind the ear (core hole
// 2.7 mm, thread-forming as in the screw bosses). The boss hangs from the lid and is joined over the top of the flange to the
// flange block, so the ear is clamped between block and boss. The bottom right ear lies 2.6 mm above the board behind the
// socket body and the contact carrier: neither a nut nor a boss fits behind it, it stays free.
xlr_ear       = [-9.9, 9.9];   // screwed ear relative to the axis [x, z]
xlr_ear_t     = 4.5;           // ear thickness from the flange front face
xlr_ear_d     = 5.4;           // ring around the ear hole
xlr_screw_d   = 3.2;           // clearance hole in wall and flange block
xlr_core_d    = screw_core;    // core hole in the boss (library value 2.7 mm)
xlr_cbore_d   = 5.8;           // counterbore for the screw head (d 5.5), flat seat also on the rounded corner
xlr_cbore_t   = 1.5;           // its depth -> head seat 1.3 mm behind the outer wall face
xlr_screw_l   = 16;            // M3 x 16, the same screw as for the board
xlr_boss_gap  = 0.2;           // clearance boss -> back face of the ear
xlr_boss_w    = 6.0;           // boss width
xlr_boss_l    = 6.4;           // boss depth (core hole 0.5 mm shorter)
xlr_body_r    = 11.3;          // the boss keeps this distance from the socket axis (round body d 21.9 + 0.35 mm)
xlr_flange_h  = 25.3;          // flange top above the board
xlr_boss_z    = cs_bottom(xlr_flange_h, H);   // the boss passes over the flange top: bottom edge on a layer boundary (25.6, gap 0.3)

// ---------------- USB-C socket HX TYPE-C 16P L10.0 ----------------
// Metal shell 8.94 x 3.26 mm, 10 mm long, top face 3.31 mm above the board. Its front ends 2.79 mm beyond the board edge
// = 0.01 mm behind the outer wall face: the plug stays outside, the cutout is only as large as the shell.
usb_w   = 9.7;     // cutout width (shell 8.94 mm)
usb_top = 3.7;     // top edge of the cutout above the board

// ---------------- RJ45 socket HanRun HY931147C ----------------
// Body 16.0 mm wide, 13.95 mm high, front face 0.15 mm behind the board edge (10.92 mm in front of the two locating pegs);
// LEDs in the lower corners of the front face, latch of the plug downwards. The cutout leaves the whole front face free.
rj45_top      = 14.3;    // top edge of the cutout above the board
rj45_latch_w  = 8;       // the base wall is lowered over this width below the latch
rj45_latch_to = -4.0;    // ... down to this height relative to the board top side

// ---------------- Button, LEDs ----------------
button_h      = 1.5;     // TS-1187A: actuator top above the board
button_hole_d = 5.4;     // lid hole for the plunger (d 5.0)
led_h         = 1.1;     // LED 0805: top above the board
led_bore_d    = 3.2;     // light well: bore through lid and tube
led_tube_d    = 5.2;     // outer diameter of the tube
led_tube_to   = 2.6;     // the tube ends this far above the board

// ---------------- Wall openings, base walls, supports ----------------
usb_u0 = len(usb) > 0 ? usb[1] - usb_w / 2 : 0;
usb_u1 = len(usb) > 0 ? usb[1] + usb_w / 2 : 0;

openings = concat(
  [for (x = xlr) ["B", x[0], xlr_open_d, xlr_axis, "round"]],
  len(usb) > 0 ? [[usb[0], usb_u0, usb_u1, usb_top]] : [],
  len(rj45) > 0 ? [["B", rj45[1], rj45[2], rj45_top]] : []);

// Finger clearance above the release tab: open from 4 mm above the axis to beyond the lid edge
notches = [for (x = xlr) ["B", x[0] - xlr_notch_l, x[0] + xlr_notch_r, xlr_axis + 4, xlr_notch_to]];

// Base walls [side, from, to, top edge relative to the board top side]. The recesses below the XLR openings and below the
// RJ45 latch are cut in base_part(). The RJ45 wall starts 0.4 mm before its cutout and overlaps the wall of the XLR next to it.
base_walls = concat(
  [for (x = xlr) ["B", x[0] - xlr_open_d / 2, x[0] + xlr_open_d / 2, xlr_axis - 7]],
  len(usb) > 0 ? [[usb[0], usb_u0, usb_u1, wall_to]] : [],
  len(rj45) > 0 ? [["B", rj45[1] - 0.4, rj45[2], wall_to]] : []);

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
// Flange block of one XLR socket x = [axis, from, to]: fills the space between the inner wall face and the flange front face,
// from 0.3 mm above the board up to the lid. Slot around the nose, open downwards; gap for the lever of the release tab.
module flange_block(x) {
  y1 = xlr_flange - xlr_front_gap;
  intersection() {
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 + c + 0.2) difference() {
      translate([x[1], z_pcb_top + 0.3]) square([x[2] - x[1], H - 0.3 + 0.01]);
      hull() {
        translate([x[0], z_pcb_top + xlr_axis]) circle(d = xlr_slot_d, $fn = 120);
        translate([x[0] - xlr_slot_d / 2, z_pcb_top]) square([xlr_slot_d, 1]);
      }
      translate([x[0] - xlr_lever_w / 2, z_pcb_top + xlr_axis]) square([xlr_lever_w, H]);
    }
    translate([0, 0, z_pcb_top]) linear_extrude(H + 0.01) offset(delta = 0.2) cavity2d();   // 0.2 mm into the wall
  }
}

// Screw boss behind the top left ear of one XLR socket x = [axis, from, to], joined over the flange top to the flange block
xlr_boss_y = xlr_flange + xlr_ear_t + xlr_boss_gap;     // front face of the boss
function ear_x(x) = x[0] + xlr_ear[0];
ear_z = xlr_axis + xlr_ear[1];
module xlr_boss(x) {
  y0 = xlr_flange - xlr_front_gap - 0.5;               // 0.5 mm into the flange block
  difference() {
    intersection() {
      union() {
        translate([ear_x(x) - xlr_boss_w / 2, xlr_boss_y, z_pcb_top + ear_z - xlr_boss_w / 2]) cube([xlr_boss_w, xlr_boss_l, H - ear_z + xlr_boss_w / 2 + 0.01]);
        translate([ear_x(x) - xlr_boss_w / 2, y0, z_pcb_top + xlr_boss_z]) cube([xlr_boss_w, xlr_boss_y + xlr_boss_l - y0, H - xlr_boss_z + 0.01]);
      }
      translate([0, 0, z_pcb_top]) linear_extrude(H + 0.01) offset(delta = 0.2) cavity2d();   // 0.2 mm into the wall
    }
    translate([x[0], 0, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) cylinder(r = xlr_body_r, h = 40, $fn = 120);
  }
}
module xlr_screw_holes(x) {
  translate([ear_x(x), 0, z_pcb_top + ear_z]) rotate([-90, 0, 0]) {
    translate([0, 0, -c - t - 1]) cylinder(d = xlr_cbore_d, h = xlr_cbore_t + 1, $fn = 40);
    translate([0, 0, -c - t - 1]) cylinder(d = xlr_screw_d, h = c + t + 1 + xlr_flange, $fn = 32);
    translate([0, 0, xlr_flange]) cylinder(d = xlr_core_d, h = xlr_boss_y + xlr_boss_l - 0.5 - xlr_flange, $fn = 32);
  }
}
// head seat and screw tip (y), for the feature list
xlr_head_y = -c - t + xlr_cbore_t;
xlr_tip_y  = xlr_head_y + xlr_screw_l;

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

// ---------------- Parts ----------------
module base_part() {
  difference() {
    base(tabs, base_walls);
    // round recess below each XLR opening
    for (x = xlr) translate([x[0], -c - t - 1, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) cylinder(d = xlr_cradle_d, h = t + 2, $fn = 120);
    // lowered wall below the latch of the RJ45 plug
    if (len(rj45) > 0) translate([rj45[0] - rj45_latch_w / 2, -c - t - 1, z_pcb_top + rj45_latch_to]) cube([rj45_latch_w, t + 2, 20]);
  }
}

module lid_part() {
  hood(H, openings, holes, field("lid_slots"), field("wall_slots"), [], 0, notches, [], supports) {
    union() {
      for (x = xlr) { flange_block(x); xlr_boss(x); }
      if (len(shaft) > 0) shaft_walls(shaft);
      led_tubes();
    }
    union() {
      for (x = xlr) xlr_screw_holes(x);
      if (len(shaft) > 0) shaft_opening(shaft);
      led_bores();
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
module plunger_part() {
  cylinder(d = 5.0, h = plunger_len);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 1.0]) cylinder(d = 9, h = 1.0);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 3.0]) cylinder(d1 = 5.0, d2 = 9, h = 2.01);
}

// Light pipe (optional, clear filament): stands in the light well, the foot below the tube keeps it from falling out.
// Its top is flush with the lid when it stands 0.2 mm above the LED.
light_pipe_len = H + top_t - led_h - 0.2;
module light_pipe_part() {
  cylinder(d = 2.8, h = light_pipe_len, $fn = 32);
  cylinder(d = 4.4, h = 1.0, $fn = 32);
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

// Envelope bodies of the connectors per dimension drawing (nominal size)
module xlr_() {
  for (x = xlr) {
    translate([x[0], 0, z_pcb_top + xlr_axis]) rotate([-90, 0, 0]) {
      translate([0, 0, xlr_flange - 2.7]) cylinder(d = 21.9, h = 2.71, $fn = 96);            // nose in front of the flange
      translate([0, 0, xlr_flange]) cylinder(d = 21.9, h = 17.5, $fn = 96);                  // round body
      intersection() {                                                                         // curved roof up to the rear face
        translate([0, 0, xlr_flange + 3.9]) cylinder(r = 12.4, h = xlr_depth - 3.9, $fn = 120);
        translate([-6.2, -13, 0]) cube([12.4, 13 - 6.0, 60]);
      }
    }
    q_(x[0] - 12.8, x[0] + 12.5, xlr_flange, xlr_flange + 3.9, 0, 25.3);                     // flange (full square)
    for (s = [1, -1]) translate([x[0] + s * xlr_ear[0], xlr_flange, z_pcb_top + xlr_axis + s * xlr_ear[1]]) rotate([-90, 0, 0])
      cylinder(d = xlr_ear_d, h = xlr_ear_t, $fn = 40);                                       // the two ears, 4.5 mm thick
    q_(x[0] - 5.0, x[0] + 5.0, xlr_flange - 6.9, xlr_flange - 5.8, 22.4, 29.3);              // release tab in front of the socket
    q_(x[0] - 5.0, x[0] + 5.0, xlr_flange - 6.9, xlr_flange, 22.3, 23.7);                    // its lever up to the flange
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
    q_(rj45[0] - 8.0, rj45[0] + 8.0, 0.15, 21.75, 0, 13.95);                                 // body
    q_(rj45[0] - 9.24, rj45[0] + 9.24, 0.15, 0.15 + 6.7, 0, 15.71);                          // shield springs (6.7 mm from the front, maximum size)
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
  if (len(rj45) > 0) q_(rj45[0] - 7.0, rj45[0] + 7.0, -25, 0.15, 1, 12);
  if (len(usb) > 0 && usb[0] == "B") q_(usb[1] - 6.175, usb[1] + 6.175, -25, -c - t - 0.05, -1.57, 4.93);
  if (len(usb) > 0 && usb[0] == "T") q_(usb[1] - 6.175, usb[1] + 6.175, BY + c + t + 0.05, BY + 25, -1.57, 4.93);
  if (len(parts) > 0) q_(parts[0][0] - 0.3, parts[0][1] + 0.3, parts[0][2] - 0.3, parts[0][3] + 0.3, 0, H + top_t + 5);
  // XLR screw: head (d 5.5 x 3) and shank (d 3.0) up to the flange front face; the part in the ear and the boss is not checked
  for (x = xlr) translate([ear_x(x), 0, z_pcb_top + ear_z]) rotate([-90, 0, 0]) {
    translate([0, 0, xlr_head_y - 3]) cylinder(d = 5.5, h = 3, $fn = 40);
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
if (part == "check_moving")     intersection() { union() { translate([0, 0, 0.02]) plunger_(); light_pipes_(); } union() { connectors_(); for (p = parts) q_(p[0], p[1], p[2], p[3], p[4], p[5]); } }
if (part == "view")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } color([0.72, 0.73, 0.76]) lid_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") { connectors_(); parts_(); } }
// Feature list for the check script
if (part == "data") echo(BX = BX, BY = BY, H = H, c = c, t = t, top_t = top_t, base_t = base_t, z_pcb_top = z_pcb_top, holes = MH, posts = posts,
                         xlr = xlr, xlr_axis = xlr_axis, xlr_flange = xlr_flange, xlr_open_d = xlr_open_d, xlr_slot_d = xlr_slot_d,
                         usb = usb, usb_w = usb_w, usb_top = usb_top, rj45 = rj45, rj45_top = rj45_top, shaft = shaft, button = button,
                         button_hole_d = button_hole_d, leds = leds, led_bore_d = led_bore_d, led_tube_d = led_tube_d, led_tube_to = led_tube_to,
                         openings = openings, supports = supports, lid_slots = field("lid_slots"), wall_slots = field("wall_slots"),
                         xlr_ear = xlr_ear, xlr_ear_t = xlr_ear_t, xlr_boss_y = xlr_boss_y, xlr_boss_l = xlr_boss_l, xlr_head_y = xlr_head_y,
                         xlr_tip_y = xlr_tip_y, xlr_core_end = xlr_boss_y + xlr_boss_l - 0.5, notch = [xlr_notch_l, xlr_notch_r]);
