// Enclosure for the LED-Controller Lite V2.7, V2.8 and V2.8.1 (switch: board)
// part = "base" | "lid_flat" | "lid_fan" | "plug" | "light_pipe_flat" | "light_pipe_fan" | "all"
// Usage: openscad -o lite_base.stl -D "part=\"base\"" lite_gehaeuse.scad                      (board V2.8.1, the default)
//        openscad -o lite_base.stl -D "part=\"base\"" -D "board=\"V2.8\"" lite_gehaeuse.scad   (board V2.7 or V2.8)
// Further values of part for previews and checks are listed at the end of the file.
//
// Board revisions:
// "V2.7", "V2.8": same outline, mounting holes and connector positions; the enclosure is the same for both.
// "V2.8.1": outline and all connectors, switches, buttons, fuse holders, headers and LEDs as V2.8. One mounting hole is moved
//           from 62.48 / 90.17 to 64.567 / 81.636 (it leaves the 15 mm zone in front of the ESP32 antenna). The screw boss of the
//           lid and the spacer of the base move with it. An enclosure for V2.7 / V2.8 therefore does not fit V2.8.1, and the
//           V2.8.1 enclosure does not fit V2.7 / V2.8.
//
// The board has the outline, the mounting holes and - apart from the ESP32 area - the connector positions of the Lite Dev V2.5
// (same footprint coordinates for J1, J2, J8 .. J15, JP3, F1, F3 .. F6, SW1, SW2, U16 and the LEDs). The enclosure therefore uses
// the Lite Dev V2.5 openings and adds what is new on the Lite:
//  - right wall: USB-C socket J3 (flush with the outer wall face, flat wall around it) and RESET button SW3,
//  - fuse F2 for the DC socket at the left board edge (inside, no opening; reachable with the lid removed like F1, F3 .. F6),
//  - soldered ESP32-S3-WROOM-1 module (3.1 mm high) instead of the plug-in DevKit,
//  - 12 V fan supply on J10 (fan lid unchanged).
// Jumper JP3 (fan mode) is set before the lid is fitted: no lid opening and no shaft above JP3 (the board carries the text
// "Set JP3 before lid"). A shaft would overlap the microphone module and the fan frame.
// Wall mounting: outputs facing DOWN -> air enters at the bottom / sides and leaves at the top.
// board and p281 stand before the include: MH below replaces the library value at the position of the library assignment,
// so everything it uses must already be defined there.
board = "V2.8.1";
p281  = board == "V2.8.1";
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>     // closed frames around the connectors
include <lite_bauteile.scad>   // body model of the V2.8.1 board, used only by the checks

assert(p281 || board == "V2.8" || board == "V2.7", "board: V2.7, V2.8 or V2.8.1");
// Mounting holes [x, y]. V2.7 / V2.8: the library values. V2.8.1: the hole at the top right of the microphone moves to
// 64.567 / 81.636 (2542 / 3214 mil). The screw boss there (d 6.0) keeps 0.40 mm from the microphone module (taken as d 15 on
// its 8.5 mm sockets), 2.5 mm from the sound holes of the fan lid and 5.9 mm from the fan frame.
MH = p281 ? [[3.81, 27.94], [26.54, 90.17], [89.66, 4.32], [64.567, 81.636]]
          : [[3.81, 27.94], [26.54, 90.17], [89.66, 4.32], [62.48, 90.17]];

// ---- Corner top right: smaller radius (board outline: 1.016 mm = 40 mil), the other three corners keep R ----
// This block overrides the library modules cavity2d() and outer2d(). It depends on these two module names in gehaeuse_lib.scad;
// gehaeuse_lib.scad itself stays unchanged. If the library renames them, the override has no effect and the check "check_board" is no longer empty.
// The ESP32-S3-WROOM-1 body (18 x 25.5 mm) would otherwise overhang the rounded corner by 0.30 mm (nominal).
// Redefinition of the library modules (the shared library stays unchanged): corner radii [bottom left, bottom right, top right, top left]
R_tr = 1.016;
function radii(extra = 0) = [R + extra, R + extra, R_tr + extra, R + extra];
module rsq4(x0, y0, x1, y1, rr) {
  hull() {
    translate([x0 + rr[0], y0 + rr[0]]) circle(rr[0]);
    translate([x1 - rr[1], y0 + rr[1]]) circle(rr[1]);
    translate([x1 - rr[2], y1 - rr[2]]) circle(rr[2]);
    translate([x0 + rr[3], y1 - rr[3]]) circle(rr[3]);
  }
}
module cavity2d() { rsq4(-c, -c, BX + c, BY + c, radii(c)); }
module outer2d()  { rsq4(-c - t, -c - t, BX + c + t, BY + c + t, radii(c + t)); }

part = "all";

// ---- Heights (datasheet values, see lite_bauteile.scad) ----
H_flat   = 25;    // inner height above the board: tallest parts = fuse holders XF-506P with a mini blade fuse, worst case 21.0 mm
                   // (holder 8.70 mm per XFCN drawing, fuse 16.3 mm seated 4.0 mm deep) -> 4.0 mm clearance (fan: 4.0 mm)
fan       = 40;    // fan 40 x 40 x 10 mm, 12 V (J10 supplies 12 V), 4-pin PWM or 3-pin (JP3)
fan_h     = 10;
H_fan = H_flat + fan_h;
fan_c     = [34, 64.5];   // fan above the power section (Q1/Q2, F1, shunt, electrolytic capacitors)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// ---- Connectors at the walls ----
// XT60PW-M (J1) and DC-005K-5A-2.0 (J2): front face 2.65 mm beyond the board edge = 0.15 mm behind the outer wall face.
// USB-C J3 HX TYPE-C 16P L10.0: centre y = 48.26, metal shell 8.94 mm wide, top 3.31 mm above the board,
//   front 5.27 mm before the front pegs (x = 91.43) -> x = 96.71 = 0.07 mm behind the outer wall face (96.78).
// RESET button SW3 B3F-3152 (right angle) at y = 60.96: same footprint and offset as SW2 at the top wall, plunger 4.03 mm beyond
//   the board edge = 1.23 mm beyond the outer wall face, body 9.71 mm wide (outline of the footprint).
usb_y    = 48.26;

// Only the J11 opening is a plain cutout; all connectors have closed frames (FR, TW below).
openings = [["R",  7.0, 24.0, 16.0]];                     // sensor cable (J11), closed with one of the two plugs
base_walls = [["R",  6.9, 24.1, -0.3, "blanking_plug"]];    // 0.2 mm beside the hood

// The wall is flat around the USB-C socket, no recess for the grip of the plug: the grip of a fully inserted plug stands at least
// 1.06 mm in front of this socket (6.51 mm free plug shell, USB Type-C specification R2.0 figure 3-3; 5.45 mm from the socket front to the
// base of the tongue, scaled from section B-B of the datasheet C41427495). With all tolerances added up 0.28 mm remain (tolerances assumed).
usb_axis = 1.63;
usb_grip = 1.06;         // smallest distance from the socket front to the grip

// ---- Closed frames around the connectors (library rahmen_lib.scad: base = lower half, hood = upper half) ----
// Positions and faces: component bodies on the board. Joint height = middle of the connector.
// XT60 and DC socket stand 1.17 mm apart: the web between them is 0.77 mm thick, 2.2 mm (base) and 3.6 mm (hood) deep.
SW1_X = 34.59;  SW2_X = 45.425;  U16_X = 55.37;
FR = [
  ["L", 65.5, 94.5, 4.2, [["eck", 71.59, 0, 9.0, 11.01, 0], ["eck", 85.01, 0, 15.5, 8.4, 0]], 0, 0, [-0.3, 0.9, 5.7, 64.5, 92.0]],     // DC socket J2, XT60 J1
  ["T", SW1_X - 4.0, SW1_X + 4.0, 2.55, [["eck", SW1_X, 1.45, 4.2, 2.2, 0]], 0, 0, 0],                          // slide switch SW1: lever 2 x 2, travel 2
  ["T", SW2_X - 3.2, SW2_X + 3.4, 4.0, [["rund", SW2_X, 4.0, 3.5]], 0, 0, 0],                                // button SW2: collar d 3.5
  ["T", U16_X - 4.9, U16_X + 4.8, 5.55, [["rund", U16_X, 5.55, 5.2]], 0, 0, 0],                               // IR receiver U16: lens d 5.0
  ["R", 41.3, 55.2, 1.68, [fr_usb_hx(usb_y)], 0, 0, [-0.3, 0.9, 3.18]],                                                        // USB-C J3
  ["R", 60.96 - 3.4, 60.96 + 3.4, 4.0, [["rund", 60.96, 4.0, 3.5]], 0, 0, 0],                          // RESET SW3: collar d 3.5
];
// Output terminals J12 .. J15 (1729131, 15.24 x 10.0, faces 1.27 behind the board edge), same values as on the Max: sill in the base up
// to 0.6 mm above the board (below the wires and below the collar of a 1.5 mm2 ferrule); above it the hood with a lining up to 0.2 mm in front of the faces, open downwards.
// The hood lifts straight up with all wires connected. Openings 0.3 mm smaller than the blocks at the sides and at the top.
TW = [["B", 1.27, [for (u = [10.16, 26.67, 43.18, 59.69]) [u, 15.24, 10.0]]]];
out_z = [1.1, 1.2, 9.5];       // joint, lower and upper edge of the outline above the board
FR_OUT = [["B", 1.0, 68.9, out_z[0], [for (b = TW[0][2]) ["eck", b[0], out_z[1], b[1] - 1.0, out_z[2] - out_z[1], 0]], 0, 0, [-0.3, 1.07, 1.6, 0.2, 69.5]]];
// base only: same entry with the joint at 0.7, so that the sill ends 0.6 above the board (the lids keep the joint at out_z[0])
FR_OUT_BASE = [[for (i = [0 : len(FR_OUT[0]) - 1]) i == 3 ? 0.7 : FR_OUT[0][i]]];

// Pocket in the outer face around the lever of SW1 (room for the fingertip; the lever ends about 1 mm in front of the outer face).
// Floor 1.5 mm in front of the board edge, all sides 45 degrees. The wall is 0.3 mm thicker inside, so that 1.2 mm remain behind the floor.
sw1_floor = -1.5;
module sw1_pocket() {
  hull() { fr_box("T", SW1_X - 6.5, SW1_X + 6.5, sw1_floor - 0.01, sw1_floor, -1.0, 7.0); fr_box("T", SW1_X - 7.9, SW1_X + 7.9, -c - t - 0.1, -c - t + 0.01, -2.3, 8.3); }
}
module sw1_pad_base() { fr_box("T", SW1_X - 3.8, SW1_X + 3.8, -c - 0.3, -0.3, base_t - z_pcb_top - 0.01, 2.45); }
// The slot for the lever also goes through the pads behind the wall
module sw1_slot() { fr_box("T", SW1_X - 2.3, SW1_X + 2.3, -c - 0.4, -0.2, 1.25, 3.85); }
module sw1_pad_hood() {
  for (s = [-1, 1]) fr_box("T", SW1_X + (s < 0 ? -8.5 : 4.0), SW1_X + (s < 0 ? -4.0 : 8.5), -c - 0.2, -0.3, -2.5, 9);
  hull() { fr_box("T", SW1_X - 8.5, SW1_X + 8.5, -c - 0.2, -0.3, 2.65, 9); fr_box("T", SW1_X - 8.5, SW1_X + 8.5, -c - 0.2, -c - 0.1, 2.65, 9.4); }
}
// The receiver looks out of the wall at 45 degrees to all sides
module ir_cone() { translate([U16_X, BY + c + t + 0.01, z_pcb_top + 5.55]) rotate([90, 0, 0]) cylinder(d1 = 5.6 + 2 * 1.45, d2 = 5.6, h = 1.45, $fn = 120); }

module frames_hood_add()  { fr_hood_add(FR); corner_hood(); fr_hood_add(FR_OUT); tw_hood_add(TW); sw1_pad_hood(); }
module frames_hood_cuts() { fr_hood_cuts(FR); fr_hood_cuts(FR_OUT); sw1_pocket(); sw1_slot(); ir_cone();
  fr_box("T", SW2_X - 3.2, SW1_X + 8.6, -c - 0.25, -0.2, -3, 4.1);      // end of the pad of SW1 behind the base part of SW2: would be a film of 0.1 mm
 }
// Corner beside the XT60: the piece of the skirt behind the joint is deeper here, otherwise only a 0.2 mm splinter would be left in the rounded corner
module corner_hood() { intersection() { fr_schuerze(["L", 92.96, 95.5, 4.2], [-0.3, 3.6, 5.7, 92.96, 95.5]); translate([0, 0, z_pcb_top]) linear_extrude(200) offset(delta = 0.2) cavity2d(); } }
// Web between the DC socket and the XT60: the two bodies are only 1.17 mm apart, so the web is 0.80 mm thick (two print lines) with 0.185 mm of
// clearance on each side. In the hood it continues inwards as a rib between the bodies, with 45 degree ends.
web_u = [76.275, 77.075];
module web_base() { fr_box("L", web_u[0], web_u[1], -c - t, -c, base_t - z_pcb_top, 4.1); }
module web_hood() {
  module pr(pts) { hull() for (q = pts) fr_box("L", web_u[0], web_u[1], q[0], q[0] + 0.001, q[1], q[1] + 0.001); }
  fr_box("L", web_u[0], web_u[1], -c - t, -0.2, 4.3, 8.9);
  pr([[-0.3, 0.3], [0.8, 0.3], [3.0, 2.5], [3.0, 8.6], [-0.3, 11.9]]);
  pr([[-0.8, 8.0], [-0.8, 12.4], [-0.2, 11.8], [-0.2, 8.0]]);
}
module base_frames() {
  difference() {
    union() { base(tabs, base_walls); fr_base_add(FR); fr_base_add(FR_OUT_BASE); sw1_pad_base(); }
    fr_base_cuts(FR); fr_base_cuts(FR_OUT_BASE); sw1_pocket(); sw1_slot(); ir_cone();
  }
  web_base();
}

// Plugs for the J11 opening, held in two rails of the lid (one of them is always fitted): closed, or with a notch for the cable
// (6 wires, bundle up to about d 4.5 mm). The notch is open downwards: the lid with the plug comes down over the cable.
j11_plug  = ["R", 7.0, 24.0, -0.3, 16.0, 1];     // side, cutout from, to, top edge of the base wall, top of the cutout, snap hook at the upper end
j11_notch = [15.24, 5.0, 4.7];                   // centre, width, upper edge above the board

// Supports from the lid onto the connectors: ribs across the wall, joined to the wall.
// XT60PW-M: centre y = 85.01, top face 8.4 +-0.3 mm. DC-005K-5A-2.0: axis y = 71.59, top face 11.0 +-0.2 mm.
// USB-C: one rib above the shell (top 3.31 mm), 6.2 mm deep; inside the cutout it is trimmed back to 0.4 mm behind the board edge.
supports = concat(ribs("L", 85.01, [-4.0, 4.0], support_wall, 6.0, 8.4 + 0.2),
                ribs("L", 71.59, [-2.4, 2.4], support_wall, 6.0, 11.01 + support_gap),
                ribs("R", usb_y, [0], support_wall, 6.2, 3.31 + support_gap));

// Lid holes: screwdriver holes above the terminal screws, holes above the 7 LEDs, sound opening above the microphone module
term_screws = [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77], y = [5.33, 5.934]) [x, y, 4.6]];   // two holes = slot; the screw axis lies on the pin row (datasheet drawing), the slot leaves 0.6 mm more room behind it
// LED1, LED2, LED4, LED8 .. LED11 (component positions of the layout)
leds = [[19.431, 91.694, 2.6], [10.922, 62.738, 2.6], [45.466, 38.862, 2.6],
        [6.858, 20.32, 2.6], [23.368, 20.32, 2.6], [39.878, 20.32, 2.6], [56.388, 20.32, 2.6]];
// Sound opening: 7 holes d 1.5, six of them on a circle of radius 2.3 (bars of 0.80 mm). Centre between J8 and J9.
mic_x = 55.118;  mic_y = 76.2;
mic  = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), mic_y + 2.3 * sin(a), 1.5], [mic_x, mic_y, 1.5]];
// Fan lid: the holes stay right of the fan frame, whose wall ends at x = 55.65 (0.5 mm clear at x = 59.2).
mic_fan_x = 59.2;
mic_fan = [for (a = [0 : 60 : 300]) [mic_fan_x + 2.3 * cos(a), mic_y + 2.3 * sin(a), 1.5], [mic_fan_x, mic_y, 1.5]];

// J11 (pin header bottom right): pin 1 at y = 8.89, header and plug reach to y = 7.62, the screw boss (89.66 / 4.32, d 6) to 7.32.
// The boss is flattened by 0.5 mm on this side (-> 0.80 mm clearance); 1.15 mm of wall remains around the core hole.
module j11_free() { translate([88.5, 6.82, z_pcb_top - 0.01]) cube([3.4, 3.6, 17.5]); }
// Relief at the foot of the screw post next to capacitor C120 (28.81 .. 29.61 / 86.07 .. 87.67, 0.8 mm high): at least 0.5 mm to the part
// instead of 0.39 mm, 1.3 mm of wall remain around the 2.7 mm screw hole.
module c120_free() { translate([28.31, 85.57, z_pcb_top - 0.01]) cube([1.8, 2.6, 1.61]); }

wall_slots = [
  ["T",  3,   26,   6, 22], ["T", 63, 91, 6, 22],   // top: exhaust air
  ["R", 28,   41,   3, 20],                         // right, below the USB-C cutout
  ["R", 68.5, 90.5, 3, 20],                         // right, beside the ESP32 module
  ["L",  5,   60,   3, 20],                         // left
  ["B", 71,   91,   2, 10],                         // bottom: intake air
];
label = [];

module base_part() { base_frames(); }

module lid_flat_part() {
  difference() {
    hood(H_flat, openings, concat(term_screws, leds, mic),
         lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
         wall_slots = wall_slots, label = label, supports = supports) { frames_hood_add(); frames_hood_cuts(); }
    j11_free(); c120_free();
  }
  ph_hood_add(j11_plug); web_hood();
}

module lid_fan_part() {
  Ht = z_pcb_top + H_fan + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  difference() {
    hood(H_fan, openings, concat(term_screws, leds, mic_fan, fan_holes),
         lid_slots = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // fan grille, centre
                      [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // left (corners stay solid
                      [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12],   //  for the fan screws)
                      [57, 40, 68, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
         wall_slots = wall_slots, label = label, supports = supports)
      { union() { frames_hood_add();
      // fan frame hangs from the lid into the enclosure
      translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
        difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
      } frames_hood_cuts(); }
    j11_free(); c120_free();
  }
  ph_hood_add(j11_plug); web_hood();
}
// The fan itself in its installed position (checks and previews only)
module fan_body_() { translate([fan_c[0] - fan / 2, fan_c[1] - fan / 2, z_pcb_top + H_fan - fan_h]) cube([fan, fan, fan_h]); }

if (part == "base")               base_part();
if (part == "lid_flat")        print_pose(H_flat) lid_flat_part();
if (part == "lid_fan")      print_pose(H_fan) lid_fan_part();
if (part == "plug")             ph_plug_print(j11_plug);
if (part == "plug_cable")       ph_plug_print(j11_plug, j11_notch);
if (part == "light_pipe_flat")   light_pipe(H_flat + top_t - 1.1);
if (part == "light_pipe_fan") light_pipe(H_fan + top_t - 1.1);
if (part == "all") { base_part(); %lid_flat_part(); color("orange") ph_plug(j11_plug); translate([120, 0, 0]) lid_fan_part(); }

// --- previews and checks only ---
// Board with its four mounting holes (d 3.2 mm, copper ring d 6.0 mm in the layout; same positions as MH)
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) difference() { rsq4(0, 0, BX, BY, radii(0)); for (m = MH) translate(m) circle(d = 3.2); } }
// Mating parts outside the walls (nominal sizes): USB-C plug overmould 12.35 x 6.5 mm (maximum per USB-C specification),
// starting usb_grip in front of the socket front; pressed RESET plunger (travel 0.25 mm, B3F) needs no room inside the wall.
module mating_plugs_() {
  translate([96.706 + usb_grip, usb_y - 12.35 / 2, z_pcb_top + usb_axis - 6.5 / 2]) cube([12, 12.35, 6.5]);
}
if (part == "fitted_base")         base_part();
if (part == "fitted_lid_flat")  lid_flat_part();
if (part == "fitted_lid_fan") lid_fan_part();
if (part == "fitted_plug")       ph_plug(j11_plug);
if (part == "fitted_plug_cable") ph_plug(j11_plug, j11_notch);
if (part == "fitted_fan")       fan_body_();
if (part == "board")              pcb_body_();
if (part == "parts")             components();
if (part == "check_base_lid")   intersection() { base_part(); lid_flat_part(); }
if (part == "check_base_fan")  intersection() { base_part(); lid_fan_part(); }
if (part == "check_parts_flat")   intersection() { components(); union() { base_part(); lid_flat_part(); } }
if (part == "check_parts_fan") intersection() { components(); union() { base_part(); lid_fan_part(); fan_body_(); } }
if (part == "check_board")        intersection() { translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t - 0.02) rsq4(0, 0, BX, BY, radii(0)); union() { base_part(); lid_flat_part(); lid_fan_part(); } }
if (part == "check_plug")        intersection() { ph_plug(j11_plug); union() { base_part(); lid_flat_part(); lid_fan_part(); pcb_body_(); components(); } }
if (part == "check_plugs")        intersection() { mating_plugs_(); union() { base_part(); lid_flat_part(); lid_fan_part(); } }
if (part == "view")       { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); color([0.72, 0.73, 0.76]) lid_flat_part(); color("DarkOrange") ph_plug(j11_plug); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); color("DarkOrange") ph_plug(j11_plug); }
