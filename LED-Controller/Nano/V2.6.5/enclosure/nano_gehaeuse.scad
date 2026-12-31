// Enclosure for the LED-Controller V2 Nano (board 45.72 x 36.83 mm), all board revisions V2.1 .. V2.6 (switch: board)
// part = "base" (base) | "lid" (hood) | "plunger" (button plunger) | "all" (everything, preview)
// Usage: openscad -o nano_lid.stl -D "part=\"lid\"" -D "board=\"V2.6\"" nano_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
// All connectors are on the BOTTOM edge: USB-C, output terminal block, DC socket.
// The BOOT/WLED button is an SMD button on the board -> plunger through the lid.
// Only 2 mounting holes (diagonal); in the other two corners the board rests on support posts.
// Positions are taken from the PCB layout data, heights from datasheets -> verify on the real parts.
//
// Construction (same as Lite Dev and IR-RF, shared library gehaeuse_lib.scad):
//  - base walls under all cutouts (cover the board underside and the solder joints)
//  - screws: M3 x 16 socket head cap screws, head recessed in the base
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>     // closed frames around the connectors (V2.5, V2.6)

part = "all";

// ---- Board revision ----
// "V2.1" (also "V2.2", "V2.3"): DC socket J1 2.77 mm further in - front face 0.12 mm BEHIND the board edge, 2.92 mm behind the
//         outer wall face. A round pocket (dc_recess_d) passes through the wall; its floor is a plate on the hood, flush with the
//         socket front, with a cutout only as large as the socket. The plug seats fully on the socket, the cutout into the
//         enclosure stays as small as for V2.4. USB-C TYPE-C-31-M-12 (short) as V2.4.
// "V2.4": DC socket front face 2.65 mm beyond the board edge = 0.15 mm behind the outer wall face -> the plug stays outside.
//         USB-C socket TYPE-C-31-M-12 (short, ends 0.16 mm BEHIND the board edge; drawing C165948: front 6.28 mm in front of the
//         pegs): the plug (overmould up to 12.35 x 6.5 mm, USB-C specification) reaches 2.96 mm into the wall cutout, the base
//         wall below it is lower (usb_wall_to). The overmould reaches below the board top side and stops at the board edge 0.16 mm
//         before its end position (within the +-0.2 mm of the specification; a property of the board, not of the enclosure).
// "V2.5": DC socket as V2.4. USB-C HX TYPE-C 16P L10.0 (10 mm long): ends 2.72 mm beyond the board edge = 0.08 mm behind the
//         outer wall face; the cutout is only as large as the metal shell.
board  = "V2.6";
p21      = board == "V2.1" || board == "V2.2" || board == "V2.3";
usb_long = board == "V2.5" || board == "V2.6";
assert(p21 || usb_long || board == "V2.4", "board: V2.1, V2.2, V2.3, V2.4, V2.5 or V2.6");

BX = 45.72;
BY = 36.83;
R  = 2.03;
MH = [[3.30, 13.21], [42.16, 33.53]];
// Support posts without screw [x, y, d]. Bottom right: between the board corner and the solder pads of the DC socket
// (V2.4 / V2.5 pin 2: x 37.66 .. 41.16 / y 4.1 .. 5.6; pin 3: x 43.66 .. 45.16 / y 6.4 .. 9.9) -> 1.6 mm clearance to the copper;
// on V2.1 .. V2.3 the pads lie 2.77 mm further in.
SUPPORT_POSTS = [[44.0, 1.8, 4], [3.0, 33.8, 5]];

// ---- Heights (datasheet values, verify on the real parts) ----
H        = 22;     // inner height above the board: tallest part = fuse holder XF-506P with a mini blade fuse. No drawing of the
                   // XF-506P was found - assumed as XF-505P (XFCN drawing: 8.70 mm; fuse 16.3 mm seated 4.0 mm deep in the worst
                   // case) = 21.0 mm + 1.0 mm clearance to the lid
h_terminal = 11.0;   // top edge of the cutout, output terminal block (5.08 mm pitch)
h_dc     = 12.5;   // top edge of the cutout, DC socket (socket 11.0 mm high)
h_usb    = usb_long ? 3.7 : 6.5;   // top edge of the USB-C cutout: V2.5 metal shell 3.26 mm + 0.45 mm clearance;
                                   // V2.1 .. V2.4 plug overmould up to 6.5 mm above the board
h_button = 1.5;    // height of the SMD button above the board
button   = [28.70, 33.78];
wall_to = -0.3;   // base walls: top edge relative to the board top side
usb_wall_to  = -2.2;   // V2.1 .. V2.4: base wall under the USB-C cutout lower - the plug overmould reaches below the board top side

tabs = [["L", 24], ["R", 18]];

// DC socket DC-005K-5A-2.0 (J1): body 9.0 mm wide, 11.01 mm high, axis x = 39.41 (-> 34.91 .. 43.91), 6.41 mm above the board;
// 0.5 mm clearance per side in the cutout.
dc_x       = 39.41;
dc_axis   = 6.41;
dc_front   = p21 ? -0.12 : 2.65;   // front face of J1 beyond the board edge (negative = behind the edge)
dc_recess_d = 13.0;                 // pocket for the DC plug (V2.1 .. V2.3): plug overmould up to 12.5 mm diameter
pocket_w   = 1.2;                  // wall thickness of the pocket (ring and floor plate)

// USB-C J3, centre x = 9.40. V2.5: metal shell 8.94 mm wide -> 4.93 .. 13.87, just under 0.4 mm clearance per side;
// the cutout extends to the terminal block cutout (a 1 mm wide, 4 mm high web between them would break off).
// V2.1 .. V2.4: the plug with overmould (USB-C specification: 12.35 mm max) needs 3.225 .. 15.575; cutout 13.3 mm wide
// (2.75 .. 16.05, centred on the socket), it merges with the terminal block cutout (J2 body from x 15.75).
// ---- V2.5 / V2.6: closed frames without gaps (rahmen_lib.scad) ----
// Output terminal block J2 (face 0.12 mm behind the board edge): sill in the base up to 0.6 mm above the board,
// upper part in the hood, open downwards: the hood lifts off with the wires connected. USB-C J3: half oval in base and hood.
// DC socket J1: joint at half height of the body. j2_pocket keeps the skirt of the USB-C frame clear of the terminal block.
TW = usb_long ? [["B", 0.116, [[23.368, 15.24, 10.06]]]] : [];
FR = usb_long ? [
  ["B", 14.6, 33.8, 1.1, [["eck", 23.368, 0.8, 14.24, 8.76, 0]], 0, 0, [-0.3, -0.084, 1.6, 14.6, 33.8]],
  ["B", 3.2, 15.2, 1.68, [fr_usb_hx(9.398)]],
  ["B", 33.2, 45.6, 5.5, [["eck", dc_x, 0.1, 9.0, 10.91, 0]]],
] : [];
module j2_pocket() { if (usb_long) fr_box("B", 15.748 - fr_gap, 30.988 + fr_gap, 0.116 - fr_gap, 1.5, -1, 10.06 + fr_gap); }

openings = usb_long ? [] : [
  usb_long ? ["B", 4.5, 15.3, h_usb] : ["B", 2.75, 16.05, h_usb],   // USB-C (J3)
  ["B", 15.3, 31.5, h_terminal],   // output terminal block + / DATA / GND (J2)
  ["B", 34.4, 44.4, h_dc],       // DC socket 5.5/2.1 (J1)
];

// Base walls: [side, from, to, top edge relative to the board top side, special form]
base_walls = usb_long ? [] : [
  usb_long ? ["B", 4.5, 31.5, wall_to]                                    // USB-C + output terminal block in one cutout
           : ["B", 2.75, 31.5, wall_to, ["step", [[2.0, 16.05, usb_wall_to]]]], // the same, lower under the USB-C plug
  ["B", 34.4, 44.4, wall_to],                                             // DC socket
];

// Supports from the lid onto DC socket and USB-C: ribs across the wall, joined to the wall above the cutout.
// DC-005K-5A-2.0: top face 11.0 +-0.2 mm; the ribs end 6.0 mm behind the board edge and fit all revisions.
// USB-C V2.5 (HX L10.0, y -2.72 .. 7.28): the rib sits directly behind the wall (the plug stays outside).
// USB-C V2.1 .. V2.4 (TYPE-C-31-M-12, y 0.0 .. 7.35): the rib starts only 0.8 mm behind the board edge (behind the end of the
// inserted plug); above the cutout the same web continues to the wall.
supports = concat(ribs("B", dc_x, [-2.4, 2.4], support_wall, 6.0, 11.01 + support_gap),
                usb_long ? ribs("B", 9.40, [0], support_wall, 6.4, 3.31 + support_gap)
                         : concat(ribs("B", 9.40, [0], 0.8, 6.8, 3.26 + support_gap),
                                  ribs("B", 9.40, [0], support_wall, 6.8, h_usb + 0.5)));

term_screws = [for (x = [18.29, 23.37, 28.45]) [x, 4.17, 4.6]];
button_hole = [[button[0], button[1], usb_long ? 3.6 : 3.8]];   // plunger d 3.2

lid_slots  = [[33, 17, 44, 29]];            // above the reverse-polarity protection MOSFET
wall_slots = usb_long ? [["T", 22, 38, 4, 20], ["R", 10, 30, 4, 20]]      // larger: replaces the air inlet through the former gaps at the connectors
                      : [["T", 22, 38, 4, 16], ["R", 18, 30, 4, 16]];
label = [];   // no label on the lid; entry format: ["text", x, y, size]

// Pocket for the DC plug (only V2.1 .. V2.3): the wall is thickened on the inside above the board edge, from the right edge of the
// terminal block cutout (x 31.5) to the right wall, up to the socket front + pocket_w (floor plate). The round pocket goes through
// wall and block down to the socket front; the floor plate keeps a cutout only as large as the socket. Without the block only a
// 1.4 mm web would remain between the terminal block cutout and the pocket. Everything at least 0.2 mm above the board
// (no parts on the board at x > 30, y < 3.5).
// The top of the block is chamfered at 45 degrees up to the wall: printed upside down it would otherwise be a free overhang of
// 1.92 mm. Nothing lies there (DC supports from 11.16 mm upwards are joined to it, J2 ends at x = 30.99).
yf = -dc_front;                    // y of the socket front
module dc_pocket_margin() {
  zt = dc_axis + dc_recess_d / 2 + pocket_w;   // top of the block above the board (14.11 mm)
  y1 = yf + pocket_w;                          // inner face of the block
  if (p21) hull() {
    translate([31.5, -c - 0.2, z_pcb_top + 0.2]) cube([BX + c + 0.01 - 31.5, y1 + c + 0.2, zt - 0.2]);
    translate([31.5, -c - 0.2, z_pcb_top + 0.2]) cube([BX + c + 0.01 - 31.5, 0.2, zt - 0.2 + y1 + c]);   // 45 degrees
  }
}
module dc_pocket_cut() {
  if (p21) {
    translate([dc_x, -c - t - 0.01, z_pcb_top + dc_axis]) rotate([-90, 0, 0]) cylinder(d = dc_recess_d, h = c + t + yf + 0.01, $fn = 96);
    translate([34.4, yf - 0.01, base_t - 1]) cube([44.4 - 34.4, pocket_w + 0.02, z_pcb_top + 11.5 - base_t + 1]);   // socket cutout in the floor plate
  }
}

module lid_part() {
  hood(H, openings, concat(term_screws, button_hole), lid_slots = lid_slots, wall_slots = wall_slots, label = label, supports = supports) {
    union() { dc_pocket_margin(); fr_hood_add(FR); tw_hood_add(TW); }
    union() { dc_pocket_cut(); fr_hood_cuts(FR); j2_pocket(); seam_hood_cut(); }
  }
}

module base_part() { difference() { union() { base(tabs, base_walls); fr_base_add(FR); seam_base_add(); } fr_base_cuts(FR); } }

// Plunger: stands on the button, protrudes 1 mm from the lid
plunger_len = H - h_button + top_t + 1.0;

if (part == "base")    base_part();
if (part == "lid")   print_pose(H) lid_part();
if (part == "plunger") plunger(plunger_len, 3.2);
if (part == "all") { base_part(); %lid_part(); translate([button[0], button[1], z_pcb_top + h_button]) plunger(plunger_len, 3.2); }

// --- preview and checks only ---
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, BX, BY, R); }
// Envelope bodies of the parts that reach into or through the wall - for checks only.
// Lateral sizes with upper tolerance; heights of DC socket and USB-C at NOMINAL size (the lid supports must just clear them at nominal size).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module connectors_() {
  q_(34.81, 44.01, -dc_front - 0.10, 14.41 - dc_front + 0.10, 0, 11.01);   // DC socket J1 (9.0 +-0.2 wide, 14.41 long, 11.01 high)
  if (usb_long) translate([0, 7.28, z_pcb_top]) rotate([90, 0, 0]) linear_extrude(10) fr_2d(fr_usb_hx(9.398), 0);   // USB-C J3, corner radius 1.17, HX L10.0 (metal shell 8.94 x 3.26 mm)
  else {
    q_(4.93, 13.87, 0.16, 7.35, 0, 3.26);                                  // USB-C J3 TYPE-C-31-M-12 (metal shell)
    q_(3.225, 15.575, -3.20, 0.0, -1.62, 4.88);                            // USB-C plug, overmould 12.35 x 6.5 mm (specification maximum), axis 1.63 mm
                                                                           // above the board, stopped by the board edge (y = 0)
  }
  if (usb_long) q_(15.748, 30.988, 0.116, 8.216, 0, 10.06);   // output terminal block J2, nominal
  else q_(15.62, 31.11, 0.0, 8.34, 0, 10.2);         // output terminal block J2
}
// DC plug: overmould 12.5 mm diameter, 12 mm long, resting on the socket front (worst case). Only V2.1 .. V2.3.
module dc_plug_() {
  translate([dc_x, -dc_front - 0.01, z_pcb_top + dc_axis]) rotate([90, 0, 0]) cylinder(d = 12.5, h = 12, $fn = 96);
}
// Solder pads of the DC socket on the board underside including pin protrusion - must touch neither support post nor centring rim.
// Pins per datasheet drawing approx. 3.8 mm below the socket body -> 2.2 mm below the 1.6 mm board; 2.5 mm is used here.
// (Pin 3 is 1.3 mm from the right board edge, above the centring rim of the base: the top edge of the rim is 3 mm below the board.)
module solder_joints_() {
  dy = 2.65 - dc_front;
  for (p = [[37.66, 41.16, 10.4, 11.9], [37.66, 41.16, 4.1, 5.6], [43.66, 45.16, 6.4, 9.9]])
    translate([p[0], p[2] + dy, z_pcb_bot - 2.5]) cube([p[1] - p[0], p[3] - p[2], 2.5]);
}
if (part == "fitted_lid")       lid_part();
if (part == "board")             pcb_body_();
if (part == "envelopes")             { connectors_(); solder_joints_(); if (p21) dc_plug_(); }
if (part == "check_base_lid")  intersection() { base_part(); lid_part(); }
if (part == "check_base_board") intersection() { base_part(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, BX, BY, R); }
if (part == "check_lid_board") intersection() { lid_part(); pcb_body_(); }
if (part == "check_plugs")       intersection() { union() { base_part(); lid_part(); } union() { connectors_(); solder_joints_(); } }
if (part == "check_dc_plugs")    intersection() { union() { base_part(); lid_part(); } dc_plug_(); }
if (part == "view")       { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") connectors_(); color([0.72, 0.73, 0.76]) lid_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") connectors_(); }

// Mating parts outside: USB-C grip 12.35 x 6.5 mm from the socket face, DC plug d 12.5 mm, wires d 3.6 mm into the terminal block
module mating_plugs_() {
  translate([9.398 - 12.35 / 2, -2.81 - 12, z_pcb_top + 1.68 - 6.5 / 2]) cube([12.35, 12, 6.5]);
  translate([dc_x, -c - t - 0.001, z_pcb_top + dc_axis]) rotate([90, 0, 0]) cylinder(d = 12.5, h = 20, $fn = 64);
  for (x = [18.288, 23.368, 28.448]) translate([x, -20, z_pcb_top + 2.95]) rotate([-90, 0, 0]) cylinder(d = 3.6, h = 20.1, $fn = 24);
}
if (part == "check_plugs_outside") intersection() { union() { base_part(); lid_part(); } mating_plugs_(); }
// Moving in: board with connectors lifted against the base; hood lifted against board and base (lift = mm above the final position)
lift = 0;
if (part == "check_in_board") intersection() { base_part(); translate([0, 0, lift]) { connectors_(); translate([0, 0, 0.01]) pcb_body_(); } }
if (part == "check_in_hood")  intersection() { translate([0, 0, lift]) lid_part(); union() { base_part(); connectors_(); } }
if (part == "check_lift_wired") intersection() { translate([0, 0, lift]) lid_part(); mating_plugs_(); }      // hood off with wires and plugs connected
