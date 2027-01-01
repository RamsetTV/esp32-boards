// Enclosure for the LED-Controller V2 Mini (board 93.98 x 60.96 mm), all board revisions V2.1 .. V2.6, V2.8 and V2.8.1 (switch: board)
// part = "base" (base) | "lid" (hood) | "plug" (blanking plug for the J11 cutout) | "light_pipe" (light pipe) | "all" (everything, preview)
// Usage: openscad -o mini_lid.stl -D "part=\"lid\"" -D "board=\"V2.8.1\"" mini_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
// All connectors are on the BOTTOM edge: outputs 1+2, input terminal block, DC socket, USB-C.
// Top edge: IR receiver (socketed), LED slide switch, BOOT/WLED and RESET buttons. Left edge: cable cutout for pin header J11.
// Wall mounting with the connectors facing DOWN -> air enters at the bottom and leaves at the top (chimney effect).
// Heat sources: reverse-polarity protection Q1/Q2, main fuse F1, shunt RS1 (bottom centre), converter U10/L2 (top left).
// Positions are taken from the PCB layout data, heights from datasheets -> verify on the real parts.
//
// Construction (same as Lite Dev and IR-RF, shared library gehaeuse_lib.scad):
//  - base walls under all cutouts up to the board top side (cover the board underside and the solder joints)
//  - screws: M3 x 16 socket head cap screws, head recessed in the base
//  - input terminal block and DC socket share ONE cutout (a 0.6 mm web between them would break off)
//  - pin header J11 (sensor cable): cutout in the left wall, closed by the blanking plug when J11 is not used
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>     // closed frames around the connectors (V2.8.1)
include <mini_bauteile.scad>   // body model of the V2.8.1 board, used only by the checks

part = "all";

// ---- Board revision ----
// "V2.1" (also "V2.2", "V2.3"): DC socket J2 1.25 mm further in - front face 1.40 mm beyond the board edge, 1.40 mm inside the
//         outer wall face. A round recess (dc_recess_d) in the outer wall face around the socket axis, 1.40 mm deep, ends flush
//         with the socket front: the plug seats fully on the socket. The cutout into the enclosure stays as small as for V2.4.
//         USB-C socket TYPE-C-31-M-12 (short, ends 0.25 mm beyond the board edge) -> cutout with room for the plug, as V2.4.
// "V2.4": DC socket front face 2.65 mm beyond the board edge = 0.15 mm behind the outer wall face -> the plug stays outside.
//         USB-C TYPE-C-31-M-12 as V2.1: the plug (overmould up to 12.35 x 6.5 mm, USB-C specification) reaches 2.55 mm into the
//         wall cutout (socket front from the drawing C165948: 6.28 mm in front of the pegs),
//         the base wall below it is lower (usb_wall_to).
// "V2.5": DC socket as V2.4. USB-C HX TYPE-C 16P L10.0 (10 mm long): ends 2.72 mm beyond the board edge = 0.08 mm behind the
//         outer wall face; the cutout is only as large as the metal shell, the base wall below it reaches up to the board.
// "V2.6": as V2.5; microphone headers J8/J9 3.81 mm further right (x 31.75), so that the round INMP441 module does not sit above J11.
// "V2.8": outline, mounting holes and all connectors, switches, buttons, fuse holders F1, F3, F4, the microphone headers and J11
//         as V2.6 (V2.7 does not exist). New: fuse holder F2 behind the DC socket (inside, reachable with the lid removed),
//         LED2 1.016 mm further right (x 72.136), buttons SW2 / SW3 with the Omron hole pattern (same part B3F-3152, same position).
//         Screwdriver holes as slots from the pin row to the screw axis (terminal blocks 1729131: axis 0.6 mm behind the pin row,
//         KF128-7.5-2P: 1.2 mm behind the pin row, body models from the datasheets).
// "V2.8.1": as V2.8, with three changes:
//         - input terminal block J1 DEGSON DG636-7.62-02P (as J21 on the Max) instead of the KF128-7.5-2P: 21.5 mm high (screw heads
//           21.57 mm), pins x 42.672 / 50.292, y 6.655. Inner height 25 mm instead of 22 mm. Its front (wire entry) lies 1.255 mm
//           beyond the board edge up to 11.5 mm above the board; above that the body is set back (side view of the DEGSON drawing).
//           The wall cutout above J1 therefore reaches 14.0 mm (the rest of the input cutout stays 12.5 mm). Screwdriver holes
//           d 5.0 above the screw axes 1.2 mm in front of the pin row (y 5.455), each with a tube (inner d 5.0, wall 1.2 mm) from the
//           lid down to 22.0 mm above the board.
//         - RESET button SW3 removed (antenna zone): top cutout for slide switch and button x 39.8 .. 59.6.
//         - BOOT/WLED button SW2 1.5 mm further left (x 54.381).
//         Outline, mounting holes and all other connectors as V2.8.
board  = "V2.8.1";
p21      = board == "V2.1" || board == "V2.2" || board == "V2.3";
p281     = board == "V2.8.1";
p28      = board == "V2.8" || p281;      // V2.8 properties that V2.8.1 keeps
usb_long = board == "V2.5" || board == "V2.6" || p28;
assert(p21 || usb_long || board == "V2.4", "board: V2.1, V2.2, V2.3, V2.4, V2.5, V2.6, V2.8 or V2.8.1");

BX = 93.98;
BY = 60.96;
R  = 3.05;
MH = [[3.81, 27.94], [3.30, 57.66], [70.61, 5.08], [36.32, 57.66]];

// ---- Heights (datasheet values, verify on the real parts) ----
H        = p281 ? 25 : 22;   // inner height above the board: V2.1 .. V2.8: tallest part = fuse holder XF-505P/XF-506P
                   // (8.70 mm, XFCN drawing) with a mini blade fuse (16.3 mm, seated 4.0 mm deep in the worst case) = 21.0 mm + 1.0 mm
                   // clearance to the lid. V2.8.1: terminal block DG636 21.57 mm incl. screw heads + 3.43 mm clearance.
h_terminal = 11.0;   // top edge of the cutout, output terminal blocks (5.08 mm pitch)
h_input   = 12.5;   // top edge of the cutout, input terminal block (7.5 mm pitch) and DC socket (socket 11.0 mm high)
h_usb    = usb_long ? 3.7 : 6.5;   // top edge of the USB-C cutout: V2.5 / V2.6 metal shell 3.26 mm + 0.45 mm clearance;
                                   // V2.1 .. V2.4 plug overmould up to 6.5 mm above the board
h_ir     = 18.0;   // top edge of the IR receiver window (TSOP4838 in a socket)
h_button   = 9.0;    // top edge of the cutout for slide switch and buttons
h_j11    = 18.0;   // top edge of the J11 cable cutout (see below)
wall_to = -0.3;   // base walls: top edge relative to the board top side
usb_wall_to  = -2.2;   // V2.1 .. V2.4: base wall under the USB-C cutout lower - the plug overmould reaches below the board top side

tabs = [["L", 14], ["L", 44], ["R", 20], ["R", 47]];

// DC socket DC-005K-5A-2.0 (J2): body 9.0 mm wide, 11.01 mm high, axis x = 60.24 (-> 55.74 .. 64.74), 6.41 mm above the board;
// just under 0.5 mm clearance per side in the cutout.
dc_x      = 60.24;
dc_axis  = 6.41;
dc_front  = p21 ? 1.40 : 2.65;   // front face of J2 beyond the board edge
dc_recess_d = 13.0;               // recess around the DC socket (V2.1 .. V2.3): plug overmould up to 12.5 mm diameter
// USB-C (J3), centre x = 82.55. V2.5 / V2.6: metal shell 8.94 mm wide, just under 0.4 mm clearance per side.
// V2.1 .. V2.4: cutout 13.3 mm wide = plug overmould (USB-C specification: 12.35 mm max) + 0.475 mm per side.
usb_opening  = usb_long ? [77.7, 87.4] : [75.9, 89.2];

// Pin header J11 (PZ2.54-1X6P-H25, LCSC datasheet: insulator 2.50 mm, pins 6.00 mm above it -> 8.5 mm above the board) at x = 21.08,
// pins y = 39.37 .. 52.07. Connection with single female Dupont wires (housing approx. 14 mm -> top approx. 16.5 mm above the board,
// 5.5 mm below the lid). The wires run to the left over the converter (only flat SMD parts) and leave through the left wall.
j11_opening  = [37.0, 54.0];

// Top cutout for slide switch and buttons: V2.8.1 without SW3 (RESET) -> ends at x 59.6 (SW2 body 49.54 .. 59.25)
button_to = p281 ? 59.6 : 72.9;

// ---- V2.8.1: closed frames without gaps (rahmen_lib.scad) ----
// Outputs J12 / J13 (face 1.27 mm behind the board edge): sill in the base up to 0.6 mm above the board (below the wires and the collar of a 1.5 mm2 ferrule); above it the
// hood with a lining up to 0.2 mm in front of the face, open downwards: the hood lifts off with all wires connected.
TW = p281 ? [["B", 1.27, [[10.16, 15.24, 10.06], [26.67, 15.24, 10.06]]]] : [];
// J1 + J2 share one entry, joint 5.5 mm above the board (half height of the DC socket). J1: the wall in front of the block is 1.35 mm
// thick and covers the edge of its front face; behind it a pocket for the body, whose front leans back above 11.5 mm (j1_pocket).
// USB-C J3: half oval in base and hood. SW1: slot for the lever (2 x 2 mm, travel 2 mm); SW2: collar d 3.5, both in a recess 0.9 mm
// deep for the finger; the bodies of the switches stand directly behind the wall and close the joint (no skirt).
sw_recess = [40.0, 59.0, -1.0, 7.6, -1.9];
FR = p281 ? [
  ["B", 1.0, 37.5, 1.1, [for (u = [10.16, 26.67]) ["eck", u, 1.2, 14.24, 8.36, 0]], 0, 0, [-0.3, 1.07, 1.6, 0.2, 36.5]],
  ["B", 36.9, 66.4, 5.5, [["eck", 46.482, 1.2, 14.4, 9.6, 0], ["eck", dc_x, 0.1, 9.0, 10.91, 0]], 0, 0, [-0.3, 0.9, 7.0]],
  ["B", 74.8, 90.3, 1.68, [fr_usb_hx(82.55)], 0, 0, [-0.3, 0.9, 3.18]],
  ["T", 41.0, 50.0, 2.55, [["eck", 44.704, 1.55, 4.2, 2.0, 0]], 0, 0, 0, sw_recess],
  ["T", 49.0, 57.7, 4.0, [["rund", 54.381, 4.0, 3.5]], 0, 0, 0, sw_recess],
] : [];
// base only: output entry (first of FR) with the joint at 0.7, so that the sill ends 0.6 above the board (the lid keeps the joint at 1.1)
FR_BASE = p281 ? [for (n = [0 : len(FR) - 1]) n == 0 ? [for (i = [0 : len(FR[0]) - 1]) i == 3 ? 0.7 : FR[0][i]] : FR[n]] : [];
j1_front = -1.255;
module j1_pocket() { if (p281) fr_box("B", 38.572 - fr_gap, 54.392 + fr_gap, j1_front - fr_gap, 1.0, -fr_gap, 14.2); }
// IR receiver in socket J4 (body x 24.94 .. 30.94, 9.5 .. 16.45 mm above the board): closed window, 0.3 mm around the receiver,
// widened outwards by 0.8 mm at 45 degrees (viewing angle)
ir_win = [24.64, 31.24, 9.2, 16.75];
module ir_window() {
  if (p281) { d = -c - t;
    fr_box("T", ir_win[0], ir_win[1], d - 1, -c + 0.5, ir_win[2], ir_win[3]);
    hull() { fr_box("T", ir_win[0], ir_win[1], d + 0.79, d + 0.8, ir_win[2], ir_win[3]); fr_box("T", ir_win[0] - 0.9, ir_win[1] + 0.9, d - 0.1, d - 0.09, ir_win[2] - 0.9, ir_win[3] + 0.9); }
  }
}

openings = p281 ? [["L", j11_opening[0], j11_opening[1], h_j11]] : concat([
  ["B",  2.0, 34.8, h_terminal],                 // outputs 1 + 2 (J12, J13)
  ["B", 37.5, 65.2, h_input],                   // 2-pin input terminal block (J1) + DC socket 5.5/2.1 (J2)
  ["B", usb_opening[0], usb_opening[1], h_usb],      // USB-C (J3)
  ["T", 24.4, 31.5, h_ir],                     // IR receiver in socket J4
  ["T", 39.8, button_to, h_button],              // slide switch SW1, buttons SW2 (BOOT/WLED), SW3 (RESET, up to V2.8)
  ["L", j11_opening[0], j11_opening[1], h_j11],      // sensor cable (J11)
]);

// Base walls: [side, from, to, top edge relative to the board top side, special form]
base_walls = p281 ? [["L", j11_opening[0], j11_opening[1], wall_to, "blanking_plug"]] : [
  ["B",  2.0, 34.8, wall_to],                          // output terminal blocks
  ["B", 37.5, 65.2, wall_to],                          // input terminal block + DC socket
  ["B", usb_opening[0], usb_opening[1], usb_long ? wall_to : usb_wall_to],   // USB-C
  ["T", 24.4, 31.5, wall_to],                          // IR receiver
  ["T", 39.8, button_to, wall_to],                     // switch, buttons
  ["L", j11_opening[0], j11_opening[1], wall_to, "blanking_plug"], // J11, can be closed with the blanking plug
];
// Plugs for the J11 cutout, held in two rails of the hood (one of them is always fitted): closed, or with a notch for the cable (6 wires).
// The notch is open downwards: the hood with the plug comes down over the cable.
j11_plug  = ["L", j11_opening[0], j11_opening[1], wall_to, h_j11, -1];     // side, cutout from, to, top edge of the base wall, top of the cutout, snap hook at the lower end
j11_notch = [45.72, 5.6, 4.0];                                            // centre, width, upper edge above the board

// Supports from the lid onto DC socket and USB-C: ribs across the wall, joined to the wall above the cutout.
// DC-005K-5A-2.0: top face 11.0 +-0.2 mm; the ribs end 6.0 mm behind the board edge and fit all revisions.
// USB-C: one rib, top of the metal shell 3.26 mm (V2.1 .. V2.4) / 3.31 mm (V2.5 / V2.6). Inside the cutout the rib is trimmed back
// to 0.4 mm behind the board edge (V2.1 .. V2.4: behind the end of the inserted plug).
supports = concat(ribs("B", dc_x, [-2.4, 2.4], support_wall, 6.0, 11.01 + support_gap),
                ribs("B", 82.55, [0], support_wall, 6.4, (usb_long ? 3.31 : 3.26) + support_gap));

// Recess in the outer wall face around the DC socket axis, only where the socket front lies inside the wall (V2.1 .. V2.3)
module dc_recess() {
  depth = c + t - dc_front;
  if (depth > 0.2) translate([dc_x, -c - t - 0.01, z_pcb_top + dc_axis]) rotate([-90, 0, 0]) cylinder(d = dc_recess_d, h = depth + 0.01, $fn = 96);
}

// Screwdriver holes above the terminal screws
term_screws = p28 ? [] : concat(
  [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75]) [x, 5.33, 4.6]],   // outputs
  [for (x = [42.73, 50.23]) [x, 6.65, 5.0]]);                             // input terminal block
// V2.8: slots [[pin row], [screw axis], d]
term_slots = p28 ? concat(
  [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75]) [[x, 5.334], [x, 5.934], 4.6]],   // outputs (1729131)
  p281 ? [] : [for (x = [42.732, 50.232]) [[x, 6.655], [x, 7.855], 5.0]]) : [];         // input terminal block (KF128-7.5-2P, V2.8)
// V2.8.1: input terminal block DG636-7.62-02P: screw axes 1.2 mm in front of the pin row (as Max J21), holes d 5.0 [x, y, d];
// each hole continues as a tube (inner d 5.0, wall j1_tube_wall) from the lid down to j1_tube_to above the board
// (DG636 top 21.5 mm, screw heads 21.57 mm -> 0.43 mm below the tube). The tube guides the screwdriver onto the screw.
j1_screws    = p281 ? [[42.672, 5.455, 5.0], [50.292, 5.455, 5.0]] : [];
j1_tube_wall = 1.2;
j1_tube_to   = 22.0;
module j1_tubes_() {
  for (s = j1_screws) translate([s[0], s[1], z_pcb_top + j1_tube_to])
    difference() { cylinder(d = s[2] + 2 * j1_tube_wall, h = H - j1_tube_to + 0.01, $fn = 48); translate([0, 0, -1]) cylinder(d = s[2], h = H + 2, $fn = 48); }
}
// V2.8 only: recess around the USB-C cutout on the outer wall face, kept so that the V2.8 print files stay the same. V2.8.1: flat wall, no
// recess needed. HX TYPE-C 16P L10.0: the overmould of a fully inserted plug stands at least 1.06 mm in front of the socket (calculated:
// 6.51 mm free plug shell, USB-C specification, minus 5.45 mm socket depth, scaled from the datasheet section; not measured).
usb_recess = [13.15, 7.3, 0.5];    // width, height, depth; corner radius 1.0
module usb_recess_() {
  if (p28 && !p281) translate([82.55, -c - t - 1, z_pcb_top + 1.63]) rotate([-90, 0, 0])
    linear_extrude(usb_recess[2] + 1) offset(r = 1.0) offset(delta = -1.0) square([usb_recess[0], usb_recess[1]], center = true);
}
// Light pipe foot above the board: V2.8 / V2.8.1 1.4 mm (the collar clears the parts beside LED1 and LED2), earlier revisions 1.1 mm
pipe_foot = p28 ? 1.4 : 1.1;
module slot(s) { hull() { translate([s[0][0], s[0][1], 0]) cylinder(d = s[2], h = 1); translate([s[1][0], s[1][1], 0]) cylinder(d = s[2], h = 1); } }
module term_holes_() { Ht = z_pcb_top + H + top_t; for (s = term_slots) translate([0, 0, Ht - top_t - 1]) scale([1, 1, top_t + 2]) slot(s); }
// Status LEDs: output 1, output 2, VIN, reverse polarity (2x)
// V2.8: LED2 at x = 72.136
leds = [[6.86, 20.32, 2.6], [23.37, 20.32, 2.6], [33.02, 34.29, 2.6], [38.61, 14.02, 2.6], [p28 ? 72.136 : 71.12, 13.21, 2.6]];
// Sound opening for the INMP441 microphone module (plugs onto J8/J9): centre x = 31.75 on V2.6, 27.94 on V2.1 .. V2.5
// 7 holes d 1.5, six of them on a circle of radius 2.3 -> bars of 0.80 mm between the holes (printable with a 0.4 mm nozzle)
mic_x = (board == "V2.6" || p28) ? 31.75 : 27.94;
mic = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), 45.72 + 2.3 * sin(a), 1.5], [mic_x, 45.72, 1.5]];

lid_slots = [
  [40, 15, 67, 34],     // reverse-polarity protection, main fuse, shunt
  [ 8, 24, 23, 34],     // electrolytic capacitors (starts at x = 8: 1.2 mm clear of the screw boss at 3.81 / 27.94)
  [ 6, 36, 18, 54],     // converter U10 / L2
];
wall_slots = [
  ["T",  7, 22, 5, 17],          // top left: exhaust air
  ["T", 76, 91, 5, 17],          // top right (ESP side)
  ["L",  8, 33, 3, p281 ? 23 : 17],   // left, below the J11 cutout; V2.8.1 longer: replaces the air inlet through the former gaps at the connectors
  ["R", 10, 32, 3, p281 ? 23 : 17],   // bottom right
];
label = [];   // no label on the lid; entry format: ["text", x, y, size]

module lid_part() {
  hood(H, openings, concat(term_screws, j1_screws, leds, mic), lid_slots = lid_slots, wall_slots = wall_slots, label = label, supports = supports) {
    union() { j1_tubes_(); fr_hood_add(FR); tw_hood_add(TW); ph_hood_add(j11_plug); }   // additions: V2.8.1 screwdriver tubes above J1, frames (empty up to V2.8)
    union() { dc_recess(); term_holes_(); usb_recess_(); fr_hood_cuts(FR); j1_pocket(); ir_window(); }   // recess around the DC socket (only V2.1 .. V2.3), V2.8 screwdriver slots and USB-C recess
  }
}
// Optional cover for the IR window when no receiver is fitted: pressed in from outside, 0.1 mm clearance, its rim rests in the 45 degree chamfer
module ir_plug() {
  d = -c - t; g = 0.1;
  fr_box("T", ir_win[0] + g, ir_win[1] - g, d + 0.79, -c + 0.01, ir_win[2] + g, ir_win[3] - g);
  hull() { fr_box("T", ir_win[0] + g, ir_win[1] - g, d + 0.8, d + 0.81, ir_win[2] + g, ir_win[3] - g); fr_box("T", ir_win[0] - 0.8 + g, ir_win[1] + 0.8 - g, d, d + 0.01, ir_win[2] - 0.8 + g, ir_win[3] + 0.8 - g); }
}
module base_part() { difference() { union() { base(tabs, base_walls); fr_base_add(FR_BASE); } dc_recess(); usb_recess_(); fr_base_cuts(FR_BASE); j1_pocket(); } }

if (part == "base")       base_part();
if (part == "lid")      print_pose(H) lid_part();
if (part == "plug")     ph_plug_print(j11_plug);
if (part == "cable_plug") ph_plug_print(j11_plug, j11_notch);
if (part == "ir_plug") translate([0, 0, BY + c + t]) rotate([-90, 0, 0]) ir_plug();
if (part == "fitted_ir_plug") ir_plug();
if (part == "ir_receiver") q_(24.94, 30.94, 55.62, 61.22, 8.5, 16.45);
if (part == "light_pipe") light_pipe(H + top_t - pipe_foot);
if (part == "all") { base_part(); %lid_part(); color("orange") ph_plug(j11_plug); }

// --- preview and checks only ---
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, BX, BY, R); }
// Envelope bodies of the parts that reach into or through the wall - for checks only.
// Lateral sizes with upper tolerance; heights of DC socket and USB-C at NOMINAL size (the lid supports must just clear them at nominal size).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module connectors_() {
  q_(55.64, 64.84, -dc_front - 0.10, 14.41 - dc_front + 0.10, 0, 11.01);   // DC socket J2 (9.0 +-0.2 wide, 14.41 long, 11.01 high)
  if (usb_long) usb_shell(82.55, -2.72);                 // USB-C J3 HX L10.0 (metal shell 8.94 x 3.26 mm, corner radius 1.17)
  else {
    q_(78.08, 87.02, -0.25, 6.95, 0, 3.26);                                // USB-C J3 TYPE-C-31-M-12 (metal shell)
    q_(76.375, 88.725, -3.20, -0.25, -1.62, 4.88);                         // USB-C plug, overmould 12.35 x 6.5 mm (specification maximum), axis 1.63 mm above the board
  }
  if (!p281) q_(39.85, 49.55, 56.35, 63.65, 0, 5.0);       // slide switch SW1 with lever
  if (p281) switches_281();
  else q_(51.04, 60.75, 54.48, 64.99, 0, 7.5);       // button SW2
  if (!p281) q_(62.73, 72.44, 54.48, 64.99, 0, 7.5); // button SW3 (up to V2.8)
  q_(2.41, 34.42, 1.16, 9.51, 0, 10.2);         // output terminal blocks J12, J13
  if (p281) { j1_dg636(); q_(24.94, 30.94, 55.62, 61.22, 8.5, 16.45); }   // input terminal block J1 DG636 (stepped body from mini_bauteile.scad)
  else q_(37.98, 54.13, 1.17, 12.01, 0, 12.0);  // input terminal block J1
  q_(19.81, 22.35, 38.05, 53.39, 0, 16.5);      // pin header J11 with six Dupont housings (2.54 x 2.54 x 14 mm on the 2.5 mm insulator)
}
module usb_shell(u, y0) { translate([0, y0 + 10, z_pcb_top]) rotate([90, 0, 0]) linear_extrude(10) fr_2d(fr_usb_hx(u), 0); }
// Switches as stepped bodies (drawings SK12D07VG4 and B3F-3152); the lever is drawn over its whole travel of 2 +-0.2 mm
module switches_281() {
  q_(40.354, 49.054, 56.474, 60.874, 0, 4.7);
  q_(42.604, 46.804, 60.8, 64.874, 1.55, 3.55);
  q_(50.731, 58.031, 54.654, 60.904, 0, 7.4);
  translate([54.381, 60.8, z_pcb_top + 4.0]) rotate([-90, 0, 0]) cylinder(d = 3.5, h = 2.2, $fn = 64);
  q_(53.181, 55.581, 62.9, 64.804, 2.8, 5.2);
}
// Parts of the bottom and top edge, solid sum body for the moving-in checks (lift = mm above the final position)
lift = 0;
module lifted_() { translate([0, 0, lift]) { connectors_(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t - 0.02) rsq(0, 0, BX, BY, R); } }
// DC plug: overmould 12.5 mm diameter, 12 mm long, resting on the socket front (worst case; the 9.5 mm sleeve normally stops it
// about 0.5 mm earlier). Only V2.1 .. V2.3 - on V2.4 .. V2.6 the plug stays outside the wall.
module dc_plug_() {
  translate([dc_x, -dc_front - 0.01, z_pcb_top + dc_axis]) rotate([90, 0, 0]) cylinder(d = 12.5, h = 12, $fn = 96);
}
// Path of the J11 wires: bend above the Dupont housings (up to 0.1 mm below the lid), down behind the wall and out through the notch of the plug
module j11_cable_() {
  q_(19.81, 22.35, 38.57, 52.87, 16.5, H - 0.1); // bend above the housings (up to 0.1 mm below the lid underside)
  q_(5.0, 19.81, 40.9, 50.5, H - 1.8, H - 0.1);  // to the left, six wires d 1.6 side by side
  q_(3.2, 5.0, 40.9, 50.5, 3.0, H - 0.1);       // down behind the plug
  q_(-20.0, 5.0, 43.1, 48.34, -0.2, 3.8);       // bundled, out through the notch
}
if (part == "fitted_lid")       lid_part();
if (part == "fitted_plug")      ph_plug(j11_plug);
if (part == "fitted_cable_plug") ph_plug(j11_plug, j11_notch);
if (part == "board")             pcb_body_();
if (part == "envelopes")             { connectors_(); if (p21) dc_plug_(); }
if (part == "j11_cable")           j11_cable_();
if (part == "check_base_lid")  intersection() { base_part(); lid_part(); }
if (part == "check_base_board") intersection() { base_part(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, BX, BY, R); }
if (part == "check_plugs")       intersection() { union() { base_part(); lid_part(); ph_plug(j11_plug); } connectors_(); }
if (part == "check_dc_plugs")    intersection() { union() { base_part(); lid_part(); } dc_plug_(); }
if (part == "check_j11_cable")     intersection() { union() { base_part(); lid_part(); ph_plug(j11_plug, j11_notch); } j11_cable_(); }
if (part == "check_plug")       intersection() { ph_plug(j11_plug); union() { base_part(); lid_part(); pcb_body_(); } }
if (part == "view")       { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") connectors_(); color([0.72, 0.73, 0.76]) lid_part(); color("DarkOrange") ph_plug(j11_plug); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Gold") connectors_(); color("DarkOrange") ph_plug(j11_plug); }

// --- checks against the body model of all components (mini_bauteile.scad = V2.8.1 board), only meaningful with board = "V2.8.1" ---
// Mating parts outside the bottom wall (nominal sizes): USB-C plug overmould 12.35 x 6.5 mm (maximum of the USB-C specification,
// axis 1.63 mm above the board), V2.8.1: 1.06 mm in front of the socket front (2.72 mm beyond the board edge), earlier: at it; DC plug overmould d 12.5 mm (axis 6.41 mm above
// the board) from the outer wall face, 0.13 mm in front of the socket front; wires d 4.5 mm (V2.8.1: outputs d 3.6 mm, width of the wire entry) into the terminal blocks (entry centre
// 2.8 mm above the board for 1729131 and 5.6 mm for KF128-7.5-2P, body models); V2.8.1: two wires d 5.5 mm (4 mm2 with ferrule)
// 6.0 mm above the board into the DG636 (wire entries 4.0 .. 10.5 mm, as Max J21), up to the body front 1.255 mm beyond the board edge.
module mating_plugs_() {
  translate([82.55 - 12.35 / 2, -2.72 - (p281 ? 1.06 : 0) - 12, z_pcb_top + 1.63 - 6.5 / 2]) cube([12.35, 12, 6.5]);      // V2.8.1: fully inserted, see usb_recess
  translate([dc_x, -c - t - 0.001, z_pcb_top + dc_axis]) rotate([90, 0, 0]) cylinder(d = 12.5, h = 20, $fn = 64);
  for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75]) translate([x, -20, z_pcb_top + 2.95]) rotate([-90, 0, 0]) cylinder(d = p281 ? 3.6 : 4.5, h = 21.2, $fn = 24);
  if (p281) for (x = [42.672, 50.292]) translate([x, -20, z_pcb_top + 6.0]) rotate([-90, 0, 0]) cylinder(d = 5.5, h = 20 - 1.255, $fn = 24);
  else for (x = [42.732, 50.232]) translate([x, -20, z_pcb_top + 5.6]) rotate([-90, 0, 0]) cylinder(d = 4.5, h = 21.4, $fn = 24);
}
// Screwdriver shafts d 4.0 from above onto the screw axes (1729131: top 10.06 mm, KF128: 14.07 mm, DG636: 21.57 mm)
module tools_() {
  for (s = term_slots) translate([s[1][0], s[1][1], z_pcb_top + (s[2] > 4.8 ? 14.1 : 10.1)]) cylinder(d = 4.0, h = H + top_t + 2, $fn = 24);
  for (s = j1_screws) translate([s[0], s[1], z_pcb_top + 21.6]) cylinder(d = 4.0, h = H + top_t + 2, $fn = 24);
}
// Light pipes in the installed position (foot 1.1 mm above the board)
module pipes_() { for (l = leds) translate([l[0], l[1], z_pcb_top + pipe_foot]) light_pipe(H + top_t - pipe_foot); }
// below the lid plate only (in the lid plate the pipe d 2.7 sits in the hole d 2.6 as a press fit, as on the Lite)
module below_lid_plate_() { translate([-50, -50, -50]) cube([BX + 100, BY + 100, 50 + z_pcb_top + H - 0.01]); }
module enclosure_() { base_part(); lid_part(); ph_plug(j11_plug); }
if (part == "parts")              components();
if (part == "fitted_pipes")       pipes_();
if (part == "check_parts")        intersection() { components(); enclosure_(); }
if (part == "check_pin_ends")     intersection() { pin_ends(); base_part(); }
if (part == "check_board")        intersection() { translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t - 0.02) difference() { rsq(0, 0, BX, BY, R); for (m = MH) translate(m) circle(d = 3.2); } enclosure_(); }
if (part == "check_plugs_outside") intersection() { mating_plugs_(); enclosure_(); }
if (part == "check_tools")        intersection() { tools_(); union() { lid_part(); components(); } }
if (part == "check_pipes")        intersection() { pipes_(); union() { components_no_led(); intersection() { enclosure_(); below_lid_plate_(); } } }
if (part == "view_v28")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); color([0.72, 0.73, 0.76]) lid_part(); color("DarkOrange") ph_plug(j11_plug); }
if (part == "view_open_v28") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); color("DarkOrange") ph_plug(j11_plug); }

// Moving in: board with connectors lifted against the base; hood lifted against board and base
if (part == "check_in_board") intersection() { base_part(); lifted_(); }
if (part == "check_in_hood")  intersection() { translate([0, 0, lift]) lid_part(); union() { base_part(); connectors_(); } }
if (part == "check_lift_wired") intersection() { translate([0, 0, lift]) lid_part(); mating_plugs_(); }      // hood off with wires and plugs connected
