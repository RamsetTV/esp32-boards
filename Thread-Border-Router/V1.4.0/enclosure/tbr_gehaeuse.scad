// Enclosure for the Thread Border Router, board revision V1.4.0 (60 x 64 mm)
// part = "base" | "lid" (hood, print orientation) | "plunger" (BOOT button extension) | "all" (preview)
// Usage: openscad -o tbr_v14_lid.stl -D "part=\"lid\"" tbr_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
//
// Board coordinates in mm: origin at the bottom left board corner, RJ45 and USB-C on the bottom edge (y = 0).
// All exported parts are in board coordinates (the board lies at x 0..60, y 0..64, its bottom face at z = 8.0).
// Positions as in the manufacturing data of the board revision V1.4.0 (placement file and Gerber), part dimensions from
// the datasheets (maximum sizes where the datasheet gives them); not measured on a real board.
//
// Construction (shared library gehaeuse_lib.scad, same scheme as the DMX and IR-RF enclosures):
//  - base with standoffs and support posts, hood with screw bosses; M3 x 16 socket head cap screws from below at the
//    three mounting holes H1..H3, heads recessed in the base
//  - closed frames around the sockets (rahmen_lib.scad): USB-C half in the base, half in the hood, joint at the middle of the
//    shell; RJ45 half in the base, half in the hood, its face flush with the outer wall (plug latch free in front of the wall)
//  - RJ45 and USB-C are supported from the lid on their top and behind their rear face (library cs_rj45_hy931147c,
//    cs_usbc_hx_l10)
//  - button plunger above SW1 (BOOT); no opening for LED1
//  - antennas: the left wall stands s3_clear mm in front of the PCB antenna of the ESP32-S3 module (the cavity is
//    extended to the left, the board keeps its position), no metal part within 15 mm of either antenna area;
//    the right wall carries a hole for an RP-SMA bulkhead jack (external antenna of the ESP32-H2-MINI-1U)
// The library is used with positional arguments and names that the German and the English variant share.

part = "all";

// ---------------- Board V1.4.0 ----------------
PCB_W  = 60.0;
PCB_H  = 64.0;
HOLES  = [[56.7, 3.3], [34.45, 60.7], [56.7, 30.2]];        // H1, H2, H3 (M3, plated, GND)
S3_ANT = [0.17, 44.7, 6.17, 62.7];                           // PCB antenna area of the ESP32-S3-WROOM-1 (U5) [x0, y0, x1, y1]
H2_ANT = [54.43, 48.85, 59.83, 62.05];                       // antenna area of an ESP32-H2-MINI-1 (only if fitted instead of MINI-1U)
RJ45_C = 9.6;            // J3 HanRun HY931147C, centre x on the bottom edge
USB_C  = 48.2;           // J1 HX TYPE-C 16P L10.0, centre x on the bottom edge
BUTTON = [30.226, 54.864];   // SW1 TS-1187A (5.1 x 5.1 x 1.5)
UFL    = [53.53, 60.35];     // antenna connector of the ESP32-H2-MINI-1U (3rd generation: W.FL / MHF III / AMC)
// support posts without screw [x, y, d]: board underside, clear of the pin holes of J3
POSTS  = [[9.6, 3.0, 5], [20.0, 3.0, 5], [3.0, 26.5, 5], [18.0, 50.0, 5], [30.226, 54.864, 5]];

// ---------------- Antenna clearance ----------------
// Espressif (hardware design guidelines, "Positioning a Module on a Base Board"): at least 15 mm clearance around the
// PCB antenna inside the housing. Metal: no screw, insert or tab within 15 mm of an antenna area (checked in "data").
// Plastic: the wall in front of the S3 antenna stands s3_clear mm from the outer end of the antenna area.
s3_clear = 15;
OX = s3_clear - S3_ANT[0] - 0.6;   // cavity extension to the left (library frame = board frame shifted by OX)

// The library works in its own frame: "board" from 0 to BX. Here that frame is the board extended to the left by OX.
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>

BX = PCB_W + OX;
BY = PCB_H;
R  = 2.0;
MH = [for (h = HOLES) [h[0] + OX, h[1]]];
STUETZEN      = [for (p = POSTS) [p[0] + OX, p[1], p[2]]];
SUPPORT_POSTS = STUETZEN;
function px(x) = x + OX;           // board x -> library x

H = 17;            // inner height above the board: RJ45 shield springs 15.71 max, PoE module 13.90 max
wall_to = -0.3;    // base walls: top edge relative to the board top side

// Wall mounting tabs: left and right next to the cable side, one at the top; all > 15 mm from both antenna areas
tabs = [["L", 10], ["R", 10], ["T", px(30)]];

// ---------------- USB-C socket HX TYPE-C 16P L10.0 (as DMX) ----------------
usb_w   = 8.94 + 2 * fr_gap;           // opening width (shell 8.94 mm)
usb_top = 1.68 + 1.63 + fr_gap;        // top edge of the opening above the board (shell 3.31 max)

// ---------------- RJ45 socket HanRun HY931147C (as DMX) ----------------
rj45_front    = -2.80;          // face of the socket: flush with the outer wall face (2.95 mm further out than on V1.0 to V1.3)
rj45_from     = RJ45_C - fr_rj45[0] / 2 - fr_gap;   // opening: body 16.0 wide, both LEDs free
rj45_to       = RJ45_C + fr_rj45[0] / 2 + fr_gap;
rj45_top      = fr_rj45[1] + fr_gap;

// ---------------- RP-SMA bulkhead jack in the right wall ----------------
// For the external antenna of the H2 module: common pigtail "MHF III (W.FL) to RP-SMA female bulkhead" + 2.4 GHz antenna
// with RP-SMA plug. Thread 1/4"-36 UNS (6.35 mm), nut 8 mm across flats. Round hole: fits threads with and without flats.
// The wall stays 2.2 mm thick at the hole, so enough thread remains outside the nut for the antenna.
// Position: in the free strip below the H2 module (antenna zone of the board, no parts), between H3 and the module.
// An antenna with its own cable (connector 2 x 2 mm) passes through the same hole.
sma_y      = 41.0;    // board y of the axis
sma_z      = 8.0;     // axis above the board top side
sma_hole_d = 6.6;

// ---------------- Button ----------------
button_h      = 1.5;     // TS-1187A: actuator top above the board
button_hole_d = 5.4;     // lid hole for the plunger (d 5.0)

// ---------------- Ventilation ----------------
// Lid: above the PoE module (main heat source) and the W5500. Walls: inlet low on the cable side and the side walls,
// outlet in the top wall (wall mounting with the cables downwards) and in the lid. Board coordinates.
LID_SLOTS  = [[23, 8, 37, 26], [29, 33.5, 37, 41.5], [41, 33.5, 53, 46]];   // PoE module, W5500, buck/eFuse side
WALL_SLOTS = [["B", 25.5, 42, 3, 13], ["R", 7, 27, 3, 13], ["T", 9, 31, 3, 13], ["T", 38, 52, 3, 13], ["L", 5, 25, 3, 13]];
function lslots(l) = [for (s = l) [px(s[0]), s[1], px(s[2]), s[3]]];
function wslots(l) = [for (w = l) (w[0] == "B" || w[0] == "T") ? [w[0], px(w[1]), px(w[2]), w[3], w[4]] : w];

// ---------------- Closed frames, supports (library frame) ----------------
// USB-C: the shell ends flush with the outer wall face (0.01 mm behind it)
fr_list = [["B", px(USB_C) - 7, px(USB_C) + 7, 1.68, [fr_usb_hx(px(USB_C))], 0, 0, [-0.3, 0.9, 3.18], 0, [1, 1]]];      // skirt behind the joint 1.2 mm thick
// RJ45: body 16 x 13.95, joint 7 mm above the board; room for the shield springs beside and above the socket: fr_schraeg in rahmen_lib.scad
rj_e = ["B", px(RJ45_C) - 11.2, px(RJ45_C) + 11.2, 7, [fr_rj(px(RJ45_C))], rj45_front, 0, [-0.3, 0.9, 8.5], 0, [1, 1]];
frames = concat(fr_list, [rj_e]);
// Supports of the library cs_rj45_hy931147c: same socket, further out
cs_rj45_front  = -2.80;                            // = rj45_front (numbers, because the library values are replaced before rj45_front is set)
cs_rj45_rear   = -2.80 + 21.60;
cs_rj45_spring = [-2.80 + 6.7 + 0.5, 15.21 + 0.5];

// Parts behind the connectors on this board (see cs_* in the library):
//   USB-C: R1/R2 0603 (0.55) directly behind the rear face, U6 SOT-23-6 (1.45 max) from 1.75 mm behind it -> library default
//   RJ45:  D2 SMB (2.44 max), C8 1206, R12/R34 1206 (0.7 max) behind the rear face -> library default 2.45
//   Exception: the electrolytic capacitor C5 (6.6 x 6.6 base, 8.0 max) stands left behind the USB-C socket and reaches
//   0.87 mm into the width of the rear blocks -> those blocks start keep_gap to the right of C5 (clip_left below).
// Tall parts next to the supports [x0, x1, y0, y1, top] (board coordinates, maximum sizes)
KEEP = [[41.3 - 3.3, 41.3 + 3.3, 13.0 - 3.3, 13.0 + 3.3, 8.0]];   // C5 OVZ221M1CTR-0608 (base 6.6 x 6.6, 7.7 + 0.3)
keep_gap = 0.3;
// A support on the bottom side that overlaps a keep box (plan view, below its top) starts keep_gap to the right of it
function clip1(e, k) = (e[0] == "B" && e[1] < px(k[1]) + keep_gap && e[2] > px(k[0]) && e[3] < k[3] && e[4] > k[2] && e[5] < k[4] + keep_gap)
                       ? [e[0], px(k[1]) + keep_gap, e[2], e[3], e[4], e[5]] : e;
function clip_left(e, ks, i = 0) = i >= len(ks) ? e : clip_left(clip1(e, ks[i]), ks, i + 1);
supports = [for (e = concat(cs_usbc_hx_l10("B", px(USB_C), H), cs_rj45_hy931147c("B", px(RJ45_C), H))) clip_left(e, KEEP)];
holes = [[px(BUTTON[0]), BUTTON[1], button_hole_d]];

module sma_hole() {
  translate([BX + c - 1, sma_y, z_pcb_top + sma_z]) rotate([0, 90, 0]) cylinder(d = sma_hole_d, h = t + 2, $fn = 64);
}

// Reliefs in the standoffs for solder joints on the board underside [x0, y0, x1, y1] (board coordinates)
RELIEF = [[52.52 - 0.555 - 0.5, 2.476 - 0.955 - 0.5, 52.52 + 0.555 + 0.5, 2.476 + 0.955 + 0.5]];

// ---------------- Parts (library frame) ----------------
module base_lib() {
  difference() {
    union() { base(tabs, []); fr_base_add(frames); }
    fr_base_cuts(frames);
    // relief in the top of the standoff at H1 for the solder joint of the USB-C shell leg (slot pad 1.11 x 1.91 at
    // 52.52 / 2.476, its edge 0.13 mm from the standoff edge): 0.5 mm around the pad, 1.2 mm deep
    for (r = RELIEF) translate([px(r[0]), r[1], z_pcb_bot - 1.2]) cube([r[2] - r[0], r[3] - r[1], 1.3]);
  }
}
module lid_lib() {
  hood(H, [], holes, lslots(LID_SLOTS), wslots(WALL_SLOTS), [], 0, [], [], supports) {
    fr_hood_add(frames);
    union() { sma_hole(); fr_hood_cuts(frames); }
  }
}

// Exported parts in board coordinates
module base_part() { translate([-OX, 0, 0]) base_lib(); }
module lid_part()  { translate([-OX, 0, 0]) lid_lib(); }
Ht = z_pcb_top + H + top_t;
module print_orientation() { translate([0, 0, Ht]) rotate([180, 0, 0]) children(); }

// Button plunger (as DMX, smaller collar): rests on the button, protrudes 1.5 mm from the lid; collar below the lid, cone below it
plunger_len = H + top_t - button_h + 1.5;
plunger_collar = 7.6;    // collar below the lid (DMX: 9); the screw boss of H2 stands 7.2 mm from SW1 -> 0.4 mm gap
module plunger_part() {
  cylinder(d = 5.0, h = plunger_len);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 1.0]) cylinder(d = plunger_collar, h = 1.0);
  translate([0, 0, plunger_len - 1.5 - top_t - 0.3 - 3.0]) cylinder(d1 = 5.0, d2 = plunger_collar, h = 2.01);
}

if (part == "base")    base_part();
if (part == "lid")     print_orientation() lid_part();
if (part == "plunger") plunger_part();
if (part == "all") { base_part(); %lid_part(); plunger_(); }

// --- preview and checks only (board coordinates) ---
module plunger_() { translate([BUTTON[0], BUTTON[1], z_pcb_top + button_h]) plunger_part(); }
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, PCB_W, PCB_H, R); }
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

// Envelope bodies (maximum sizes of the datasheets)
module parts_() {
  fr_y("B", -2.79, 7.21) fr_2d(fr_usb_hx(USB_C), 0);                              // J1 shell 8.94 x 3.26
  q_(RJ45_C - 8.0, RJ45_C + 8.0, rj45_front, rj45_front + 21.6, 0, 13.95);                          // J3 body (21.60 / 13.95 max)
  // J3 shield springs, largest size of the drawing REV.A/1 (see fr_schraeg in rahmen_lib.scad): [depth behind the face, distance from the body]; heights and widths with +-0.6 / +-0.35 mm
  sp_ = function(a, q) concat([[0, -0.1]], [for (x = [0 : 0.2 : 3.4]) [x, a - q * pow(3.4 - x, 2)]], [[6.7, 0.9], [6.7, -0.1]]);
  for (z = [2.3, 8.05]) translate([RJ45_C, rj45_front, z_pcb_top + z]) linear_extrude(3.7) for (s = [1, -1]) scale([s, 1]) translate([8.0, 0]) polygon([for (q = sp_(1.24, 0.107)) [q[1], q[0]]]);
  for (s = [1, -1]) translate([RJ45_C + s * 3 - 1.99, rj45_front, z_pcb_top + 13.95]) rotate([90, 0, 90]) linear_extrude(3.98) polygon(sp_(1.76, 0.152));   // 0.01 mm less per side: the largest spring is exactly as wide as its pocket
  q_(29.4 - 7.66, 29.4 + 7.66, 16.5 - 11.305, 16.5 + 11.305, 0, 13.90);           // U2 DP9900MTB keep-out J 22.61 x K 15.32 x L 13.90
  q_(16.56 - 16.39, 16.56 + 9.11, 53.7 - 9.0, 53.7 + 9.0, 0, 3.25);               // U5 WROOM-1 18 x 25.5 x 3.25 (3.1 +0.15), turned 90 deg
  q_(48.83 - 6.25, 48.83 + 6.25, 55.45 - 6.6, 55.45 + 6.6, 0, 2.55);              // U9 MINI-1U 12.5 x 13.2 x 2.55 (2.4 +0.15)
  translate([UFL[0], UFL[1], z_pcb_top + 0.8]) cylinder(d = 2.4, h = 1.6, $fn = 24);   // mated MHF III plug, 1.6 max above the module PCB
  for (p = [[41.3, 13.0], [55.8, 20.4]]) q_(p[0] - 3.3, p[0] + 3.3, p[1] - 3.3, p[1] + 3.3, 0, 8.0);   // C5, C11 6.3 x 7.7 (+0.3)
  q_(BUTTON[0] - 2.55, BUTTON[0] + 2.55, BUTTON[1] - 2.55, BUTTON[1] + 2.55, 0, button_h);   // SW1
}
// Outside / access: RJ45 plug with boot, USB-C plug overmould, RP-SMA bulkhead (inside: hex flange 8 mm A/F + body,
// outside: lock washer + nut + antenna hinge), plunger
module access_() {
  q_(RJ45_C - 7.0, RJ45_C + 7.0, -25, rj45_front, 1, 12);
  hull() { q_(RJ45_C - 3.2, RJ45_C + 3.2, rj45_front - 0.01, rj45_front, 1.0, 2); q_(RJ45_C - 3.2, RJ45_C + 3.2, rj45_front - 12, rj45_front - 11.9, -2.1, 2); }   // latch lever, 14.5 degree (assumed)
  q_(USB_C - 6.175, USB_C + 6.175, -25, -c - t - 0.05, -1.57, 4.93);
  sma_();
}
module sma_() {
  translate([PCB_W + c - 0.05, sma_y, z_pcb_top + sma_z]) rotate([0, -90, 0]) {
    cylinder(d = 9.3, h = 3.0, $fn = 6);                                           // hex flange
    cylinder(d = 6.5, h = 15.0, $fn = 32);                                         // body + crimp ferrule
  }
  translate([PCB_W + c + t + 0.05, sma_y, z_pcb_top + sma_z]) rotate([0, 90, 0]) {
    cylinder(d = 9.3, h = 3.2, $fn = 6);                                           // washer + nut
    translate([0, 0, 3.2]) cylinder(d = 10, h = 12, $fn = 32);                     // antenna coupling nut / hinge
  }
}

if (part == "fitted_lid")       lid_part();
if (part == "board")            pcb_body_();
if (part == "envelopes")        parts_();
if (part == "access")           { access_(); plunger_(); }
if (part == "check_base_lid")   intersection() { base_part(); lid_part(); }
if (part == "check_base_board") intersection() { base_part(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, PCB_W, PCB_H, R); }
if (part == "check_lid_board")  intersection() { lid_part(); translate([0, 0, -0.01]) pcb_body_(); }   // the bosses rest on the board
if (part == "check_parts")      intersection() { union() { base_part(); lid_part(); } parts_(); }
if (part == "check_access")     intersection() { union() { base_part(); lid_part(); } union() { access_(); translate([0, 0, 0.02]) plunger_(); } }
if (part == "check_moving")     intersection() { translate([0, 0, 0.02]) plunger_(); union() { parts_(); access_(); } }
if (part == "check_sma_parts")  intersection() { sma_(); parts_(); }
if (part == "view")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") parts_(); color([0.72, 0.73, 0.76]) lid_part(); }

// Metal within 15 mm of an antenna area (screws from below incl. head d 5.5, wall tab screws incl. head d 8.6):
// smallest 3D distance of each screw axis segment minus its radius to the antenna areas (board top side, z = z_pcb_top)
function seg_box(p0, p1, b) =   // distance of a vertical segment at (x, y), z0..z1 to a horizontal rectangle at z = z_pcb_top
  let(dx = max(b[0] - p0[0], 0, p0[0] - b[2]), dy = max(b[1] - p0[1], 0, p0[1] - b[3]),
      dz = max(p0[2] - z_pcb_top, 0, z_pcb_top - p1[2]))
  sqrt(dx * dx + dy * dy + dz * dz);
screw_lo = kopf_t - 3.0;                    // head bottom (head 3.0 mm, its top 0.4 mm below the base surface)
screw_hi = kopf_t + 16;                      // tip of the M3 x 16
metal = concat(
  [for (h = HOLES) [h[0], h[1], screw_lo, 2.75, screw_hi]],                               // [x, y, z0, r, z1]: head d 5.5
  [for (tb = tabs) let(p = tab_hole(tb)) [p[0] - OX, p[1], 0, 4.3, base_t]]);       // wall tab, countersunk head d 8.6
metal_s3 = [for (m = metal) seg_box([m[0], m[1], m[2]], [m[0], m[1], m[4]], S3_ANT) - m[3]];
metal_h2 = [for (m = metal) seg_box([m[0], m[1], m[2]], [m[0], m[1], m[4]], H2_ANT) - m[3]];
outer = [-OX - c - t, -c - t, PCB_W + c + t, PCB_H + c + t];

// Feature list for the check script (board coordinates)
if (part == "data") echo(BX = PCB_W, BY = PCB_H, H = H, c = c, t = t, top_t = top_t, base_t = base_t, z_pcb_top = z_pcb_top, holes = HOLES,
                         posts = POSTS, xlr = [], xlr_flange = 0, xlr_open_d = 0, xlr_slot_d = 0, usb = ["B", USB_C], usb_w = usb_w,
                         usb_top = usb_top, rj45 = [RJ45_C, rj45_from, rj45_to], rj45_top = rj45_top, shaft = [], button = BUTTON,
                         button_hole_d = button_hole_d, leds = [], led_bore_d = 0, led_tube_d = 0, led_tube_to = 0,
                         supports = [for (e = supports) [e[0], e[1] - OX, e[2] - OX, e[3], e[4], e[5]]],
                         lid_slots = LID_SLOTS, wall_slots = WALL_SLOTS, OX = OX, s3_clear = s3_clear, outer = outer, Ht = Ht,
                         left_wall_to_s3_antenna = S3_ANT[0] - (-OX - c), right_wall_to_h2_antenna = PCB_W + c - H2_ANT[2],
                         top_wall_to_s3_antenna = PCB_H + c - S3_ANT[3], lid_above_board = H,
                         sma = [sma_y, sma_z, sma_hole_d], metal = metal, metal_s3 = metal_s3, metal_h2 = metal_h2, tabs = tabs);
