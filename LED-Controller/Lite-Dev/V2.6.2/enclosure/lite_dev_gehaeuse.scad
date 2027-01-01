// Enclosure for the LED-Controller V2 Lite Dev
// board = "V2.0" (boards V2.0 .. V2.3) | "V2.4" (XT60 + DC socket further out, smaller cutouts) | "V2.5" (like V2.4, microphone 3.43 mm further left) | "V2.6" (like V2.5) - see below
// part = "base" | "base_socket" | "lid_flat" | "lid_fan" | "light_pipe_flat" | "light_pipe_fan" | "plug" | "all"
// Usage: openscad -o lite_dev_base.stl -D "part=\"base\"" -D "board=\"V2.6\"" lite_dev_gehaeuse.scad
// Further values of part for preview and checks are listed at the end of the file.
// Base walls under all cutouts, blanking plug for the J11 cutout.
// Heat sources (approx. 3 W at 12 A load): reverse-polarity protection MOSFETs Q1/Q2 + main fuse F1 + shunt (top left),
// output fuses F3-F6 (bottom), voltage regulator U10/L2 (centre right), ESP32.
// Wall mounting: outputs facing DOWN -> air enters at the bottom / sides and leaves at the top (chimney effect).
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>     // closed frames around the connectors, boards V2.4 and later

part = "all";

// ---- Heights (datasheet values, verify on the real parts) ----
H_flat   = 25;    // inner height above the board: tallest part = fuse holder XF-505P/XF-506P with a mini blade fuse, worst case
                   // 21.0 mm (holder 8.70 mm per XFCN drawing, fuse 16.3 mm seated 4.0 mm deep) -> 4.0 mm clearance (fan frame: 3.5 mm)
fan       = 40;    // fan 40 x 40 x 10 mm, 5 V, 4-pin PWM (e.g. Noctua NF-A4x10 5V PWM)
fan_h     = 10;
H_fan = H_flat + fan_h;
fan_c     = [34, 64.5];   // fan above the power section (Q1/Q2, F1, shunt, electrolytic capacitors)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// ---- Board revision ----
// "V2.0" (valid up to V2.3): XT60 and DC socket end 1.6 / 1.4 mm beyond the board edge, the plug enters the wall.
// "V2.4": both sit 1.06 / 1.25 mm further out - front face 2.65 mm beyond the edge = 0.15 mm behind the outer wall face.
//         The plug therefore stays completely outside; the cutouts are only as large as the sockets themselves:
//         XT60PW-M 15.5 +-0.3 wide (y 77.26 .. 92.76), 8.4 +-0.3 high; DC-005K-5A-2.0 9.0 +-0.2 wide (y 67.09 .. 76.09), 11.0 +-0.2 high.
// Call for this revision:  openscad -D "part=\"base\"" -D "board=\"V2.4\"" ...
// "V2.5": sockets as V2.4. The microphone headers J8/J9 sit 3.43 mm further left (centre x = 55.12 instead of 58.55) so that the round
//         INMP441 module (14 - 15 mm) fits beside the socketed ESP32. Only the flat hood changes (sound opening); base and fan hood = V2.4.
board = "V2.6";
p25 = board == "V2.5" || board == "V2.6";
p24 = board == "V2.4" || p25;

assert(p24, "The closed frames fit the boards from V2.4 on; for V2.0 to V2.3 use the enclosure folder of that board.");
// Only the J11 opening is a plain cutout; all connectors have closed frames (FR, TW below).
openings = [["R",  7.0, 24.0, 16.0]];                     // PIR cable (J11), closed with one of the two plugs
base_walls = [["R",  6.9, 24.1, -0.3, "blanking_plug"]];    // 0.2 mm beside the hood

// ---- Closed frames around the connectors (library rahmen_lib.scad: base = lower half, hood = upper half) ----
// Positions and faces: component bodies on the board. Joint height = middle of the connector.
// XT60 and DC socket stand 1.17 mm apart: the web between them is 0.77 mm thick, 2.2 mm (base) and 3.6 mm (hood) deep.
SW1_X = 34.59;  SW2_X = 45.425;  U16_X = 55.37;
FR = [
  ["L", 65.5, 94.5, 4.2, [["eck", 71.59, 0, 9.0, 11.01, 0], ["eck", 85.01, 0, 15.5, 8.4, 0]], 0, 0, [-0.3, 0.9, 5.7, 64.5, 92.0]],     // DC socket J2, XT60 J1
  ["T", SW1_X - 4.0, SW1_X + 4.0, 2.55, [["eck", SW1_X, 1.45, 4.2, 2.2, 0]], 0, 0, 0],                          // slide switch SW1: lever 2 x 2, travel 2
  ["T", SW2_X - 3.2, SW2_X + 3.4, 4.0, [["rund", SW2_X, 4.0, 3.5]], 0, 0, 0],                                // button SW2: collar d 3.5
  ["T", U16_X - 4.9, U16_X + 4.8, 5.55, [["rund", U16_X, 5.55, 5.2]], 0, 0, 0],                               // IR receiver U16: lens d 5.0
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
module base_frames(tb = tabs) {
  difference() {
    union() { base(tb, base_walls); fr_base_add(FR); fr_base_add(FR_OUT_BASE); sw1_pad_base(); }
    fr_base_cuts(FR); fr_base_cuts(FR_OUT_BASE); sw1_pocket(); sw1_slot(); ir_cone();
  }
  web_base();
}

// Plugs for the J11 opening, held in two rails of the lid (one of them is always fitted): closed, or with a notch for the cable
// (6 wires, bundle up to about d 4.5 mm). The notch is open downwards: the lid with the plug comes down over the cable.
j11_plug  = ["R", 7.0, 24.0, -0.3, 16.0, 1];     // side, cutout from, to, top edge of the base wall, top of the cutout, snap hook at the upper end
j11_notch = [15.24, 5.0, 4.7];                   // centre, width, upper edge above the board

// Supports from the lid onto XT60 and DC socket: two ribs each across the wall, joined to the wall, 6 mm deep.
// They fit all board revisions (the sockets are only moved outwards) and lie to the left of the lid slots (which start at x = 8).
// XT60PW-M: centre y = 85.01, top face 8.4 +-0.3 mm. DC-005K-5A-2.0: axis y = 71.59, top face 11.0 +-0.2 mm.
supports = concat(ribs("L", 85.01, [-4.0, 4.0], support_wall, 6.0, 8.4 + 0.2),
                ribs("L", 71.59, [-2.4, 2.4], support_wall, 6.0, 11.01 + support_gap));

term_screws = [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77], y = [5.33, 5.934]) [x, y, 4.6]];   // two holes = slot; the screw axis lies on the pin row (datasheet drawing), the slot leaves 0.6 mm more room behind it
leds = [[19.35, 91.7, 2.6], [10.85, 62.75, 2.6], [45.35, 38.85, 2.6],
        [6.75, 20.3, 2.6], [23.25, 20.3, 2.6], [39.75, 20.3, 2.6], [56.25, 20.3, 2.6]];
// Sound opening: 7 holes d 1.5, six of them on a circle of radius 2.3 -> bars of 0.80 mm between the holes (printable with a 0.4 mm
// nozzle; until 2026-12-08 radius 1.8 = bars of 0.30 mm).
mic_x = p25 ? 55.12 : 58.55;      // centre between J8 and J9
mic  = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), 76.2 + 2.3 * sin(a), 1.5], [mic_x, 76.2, 1.5]];
// Fan hood: the holes stay right of the fan frame, whose wall ends at x = 55.65 - at 55.12 it would lie exactly under the holes.
// Centre x = 59.2: the outer holes end at x = 56.15, 0.5 mm clear of the frame wall (at 58.55 the larger circle would cut into it).
// The microphone sits a good 20 mm below the lid there; the offset (0.65 mm on V2.0 .. V2.4, 4.1 mm on V2.5) does not matter for the sound.
mic_fan_x = 59.2;
mic_fan = [for (a = [0 : 60 : 300]) [mic_fan_x + 2.3 * cos(a), 76.2 + 2.3 * sin(a), 1.5], [mic_fan_x, 76.2, 1.5]];

// J11 (pin header bottom right): pin 1 is at y = 8.89 - header and plug reach to y = 7.62, the screw boss (89.66 / 4.32, d 6) to 7.32.
// That is only 0.30 mm clearance. For board V2.5 the boss is flattened by 0.5 mm on this side (-> 0.80 mm); 1.15 mm of wall remains around the core hole.
module j11_free() { translate([88.5, 6.82, z_pcb_top - 0.01]) cube([3.4, 3.6, 17.5]); }

wall_slots = [
  ["T",  3, 26, 6, 22], ["T", 63, 91, 6, 22],   // top: exhaust air
  ["R", 28, 88, 3, 20],                         // right (ESP side)
  ["L",  5, 60, 3, 20],                         // left
  ["B", 71, 91, 2, 10],                         // bottom: intake air
];
label = [];   // no label on the lid; entry format: ["text", x, y, size]

module lid_flat_part() { difference() { lid_flat_raw(); if (p25) j11_free(); } ph_hood_add(j11_plug); web_hood(); }
module lid_flat_raw() {
  hood(H_flat, openings, concat(term_screws, leds, mic),
       lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, supports = supports) { frames_hood_add(); frames_hood_cuts(); }
}

module lid_fan_part() { difference() { lid_fan_raw(); if (p25) j11_free(); } ph_hood_add(j11_plug); web_hood(); }
module lid_fan_raw() {
  Ht = z_pcb_top + H_fan + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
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
}

if (part == "base")               base_frames();
if (part == "lid_flat")        print_pose(H_flat) lid_flat_part();
if (part == "lid_fan")      print_pose(H_fan) lid_fan_part();
if (part == "light_pipe_flat")   light_pipe(H_flat + top_t - 1.1);
if (part == "light_pipe_fan") light_pipe(H_fan + top_t - 1.1);
if (part == "plug_cable")       ph_plug_print(j11_plug, j11_notch);
if (part == "plug")             ph_plug_print(j11_plug);

// ---- Wall-socket frame (mounting without drilling): base without mounting tabs + flat frame plate extending upwards ----
st_opening      = 72.5;   // square opening: metal ring of the wall socket (standard grid 71 mm) + 0.75 mm clearance per side
st_cover = 80.2;   // outer size of the cover with frame, measured (Gira)
st_channel_w   = 9.5;    // clear width of the cable tunnel (two cables up to approx. 4.5 mm side by side)
st_channel_h   = 8.8;    // clear height of the cable tunnel (10 mm outside: largely fills the gap between cover and hood,
                       // but stays below the lever of the slide switch; 0 = open channel without roof)
st_gap     = st_channel_w + 3;   // strip between cover frame and enclosure (tunnel + walls + clearance)
st_thickness     = 2;      // plate thickness
st_cable     = [B / 2, 14];   // cable passage under the cover frame: centre x (from the left board edge), width; [] = no channel
                       // centred on the wall socket: the top tunnel therefore reaches to the centre of the socket
st_side_h   = 8.0;    // side channel: the tunnel runs around the corner and down the left side to the bottom edge; clear height there.
                       // Roof outside 9.2 mm -> stays below the plugs of XT60 and DC socket (board top side at 9.6 mm). 0 = tunnel ends at the top left
if (part == "base_socket") { base_frames([]); wall_socket_frame(st_opening, st_cover, st_gap, st_thickness, cable = st_cable, tunnel_h = st_channel_h, side_h = st_side_h); }
if (part == "all") { base_frames(); translate([0, 0, 0]) %lid_flat_part(); color("orange") ph_plug(j11_plug); translate([120, 0, 0]) lid_fan_part(); }
// --- preview and checks only ---
if (part == "fitted_lid")  lid_flat_part();
if (part == "fitted_plug_cable") ph_plug(j11_plug, j11_notch);
if (part == "fitted_plug") ph_plug(j11_plug);
if (part == "board")        translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R);
if (part == "check_base_lid")  intersection() { base_frames(); lid_flat_part(); }
if (part == "check_base_fan") intersection() { base_frames(); lid_fan_part(); }
if (part == "check_plug")       intersection() { ph_plug(j11_plug); union() { base_frames(); lid_flat_part(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } }
if (part == "check_socket_lid") intersection() { union() { base_frames([]); wall_socket_frame(st_opening, st_cover, st_gap, st_thickness, cable = st_cable, tunnel_h = st_channel_h, side_h = st_side_h); } lid_flat_part(); }
if (part == "check_base_board") intersection() { base_frames(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, B, B, R); }
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); }
// Envelope bodies of the parts that reach into or through the wall - for checks only.
// Lateral sizes with upper tolerance, heights at NOMINAL size (the lid supports must just clear them at nominal size).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module connectors_() {
  xt = p24 ? -2.65 : -1.59;  dc = p24 ? -2.65 : -1.40;      // front face beyond the board edge
  q_(xt - 0.1, xt + 18.2, 77.11, 92.91, 0, 8.4);            // XT60 J1
  q_(dc - 0.1, dc + 14.41, 66.99, 76.19, 0, 11.01);         // DC socket J2
  q_(29.74, 39.44, 89.37, 96.67, 0, 5.0);                   // slide switch SW1 with lever
  q_(40.59, 50.30, 87.50, 98.01, 0, 7.5);                   // button SW2
  q_(51.50, 59.31, 89.48, 95.34, 0, 8.5);                   // IR receiver U16
  q_(2.41, 67.44, 1.16, 9.51, 0, 10.2);                     // output terminal blocks J12-J15
}
if (part == "check_plugs")       intersection() { union() { base_frames(); lid_flat_part(); } connectors_(); }
if (part == "check_plugs_fan") intersection() { union() { base_frames(); lid_fan_part(); } connectors_(); }
if (part == "view")       { color([0.30, 0.45, 0.70]) base_frames(); color("SeaGreen") pcb_body_(); color([0.72, 0.73, 0.76]) lid_flat_part(); color("DarkOrange") ph_plug(j11_plug); }
if (part == "view_nolid")  { color([0.30, 0.45, 0.70]) base_frames(); color("SeaGreen") pcb_body_(); color([0.72, 0.73, 0.76]) lid_flat_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_frames(); color("SeaGreen") pcb_body_(); color("DarkOrange") ph_plug(j11_plug); }
