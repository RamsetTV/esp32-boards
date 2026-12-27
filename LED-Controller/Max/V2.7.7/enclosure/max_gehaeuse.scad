// Enclosure for the LED-Controller Max V2.7, V2.7.1 and V2.7.2 (board 100 x 100 mm)
// V2.7.1 has the outline, mounting holes and connector positions of V2.7; the fuse holders F7 .. F10 sit 1.143 mm further left
// (no wall or lid opening near them). One change in the lid: capacitor C93 (1206, 1.8 mm high) moves under the lower wall of the
// JP3 shaft, the wall gets a recess there (C93 + 0.3 mm per side, up to 2.1 mm above the board). The V2.7.1 enclosure therefore
// also fits V2.7, the V2.7 lid does not fit V2.7.1.
// V2.7.2: same outline, holes and connectors; small parts moved by up to 0.7 mm, terminal blocks J16 .. J19 0.051 mm to the right.
// Three changes in the lid, each also covering the V2.7.1 position: recesses for D17 and C32 in the wall of the J11 shaft,
// screwdriver slots of J16 .. J19 from the new pin row (x 94.717). Base unchanged. The V2.7.2 enclosure therefore also fits
// V2.7.1 and V2.7. The body model max_bauteile.scad used by the checks describes V2.7.2.
// part = "base" | "lid_flat" | "lid_fan" | "light_pipe_flat" | "light_pipe_fan" | "light_pipe_led4_flat" | "light_pipe_led4_fan" | "all"
// Usage: openscad -o max_base.stl -D "part=\"base\"" max_gehaeuse.scad
// Further values of part for previews and checks are listed at the end of the file.
//
// Same construction as the Lite enclosure (shared library gehaeuse_lib.scad): base + hood, four M3 x 16 socket head cap screws
// from below into the screw posts of the hood, support ribs from the lid onto the connectors, shafts over the pin headers,
// ventilation slots. Positions are taken from the manufacturing data of V2.7 (placement file, Gerber), heights from the
// datasheets (body model max_bauteile.scad, parts at their V2.7.2 positions).
//  - left wall:   DC socket J2, screw terminal J21 (wires enter horizontally through the wall), XT60 J1 - one common opening
//  - bottom wall: output terminals J12 .. J15 (screwdriver holes in the lid)
//  - right wall:  output terminals J16 .. J19 and RJ45 socket J22 - one common opening
//  - top wall:    USB-C J20 (0.08 mm behind the outer wall face), IR receiver U16, buttons and switch SW3, SW1, SW2
//  - lid:         shaft over JP3 (fan mode jumper; the RJ45 body is one wall of the shaft), shaft over the sensor header J11
//                 (the cable leaves through the lid), sound opening over the microphone module, LED holes, screwdriver holes;
//                 fan lid: fan frame and a cable notch towards J10
// Three board holes have only a locating pin (no screw): pins standing in the base, no screw post in the hood.
// Wall mounting: outputs facing DOWN -> air enters at the bottom and leaves at the top.
// The ESP32-S3 module U18 lies at the top left with its antenna towards the left board edge: no wall tab and no screw near it.
include <gehaeuse_lib.scad>
include <max_bauteile.scad>

part = "all";

// ---- Board ----
BX = 100.0;  BY = 100.0;     // board 100 x 100 mm, corner radius R = 3.05 mm (Gerber outline)
MH = [[96.19, 3.81], [96.19, 96.19], [51.003, 96.19], [16.51, 37.567]];   // M3 mounting holes (3.2 mm)
pin_d = 3.0;  pin_h = 3.0;   // locating pin: standing in its support post, 3.0 mm long (board 1.6 mm -> 1.4 mm above the board)
SUPPORT_POSTS = [[54.102, 45.212, 5.0], [42.926, 24.638, 5.0], [50.292, 70.866, 5.0]];   // 3.2 mm holes for the locating pins: post d 5.0 below each
PINS = [for (s = SUPPORT_POSTS) [s[0], s[1]]];

// ---- Heights (datasheet values, see max_bauteile.scad) ----
H_flat   = 25;    // inner height above the board: tallest parts = screw terminal J21 (21.57 mm incl. screw heads) and the fuse
                   // holders with a mini blade fuse (21.0 mm worst case) -> 3.43 mm / 4.0 mm clearance
fan       = 40;    // fan 40 x 40 x 10 mm, 12 V (J10)
fan_h     = 10;
H_fan = H_flat + fan_h;
fan_c     = [44.3, 59.0];  // fan above the power section; the frame ends 0.30 mm left of the JP3 shaft wall

// Wall mounting tabs: bottom left, top middle (away from the antenna of U18 at the left edge), right at both corners
tabs = [["L", 10], ["T", 51], ["R", 3], ["R", 97]];

// ---- Connector geometry (V2.7 placement file) ----
// J20 USB-C HX TYPE-C 16P L10.0: centre x = 31.877, metal shell 8.94 wide, top 3.31 mm, front = front pegs (y 97.447) + 5.27 = 102.717
//     = 0.08 mm behind the outer wall face (102.8)
usb_x    = 31.877;
usb_opening = [usb_x - 4.85, usb_x + 4.85];   // shell + 0.38 mm per side
h_usb    = 3.7;                            // shell top 3.31 + 0.39
// U16 TSOP4838 (pins y 97.16 .. 97.20): standing upright the body is 6.0 wide (x 38.21 .. 44.21), 10.34 high and reaches 1.25 mm
//     beyond the board edge; bent towards the wall (as on the Lite) it is lower. The window is high enough for both.
ir_opening  = [usb_opening[1], 45.54];           // continues the USB-C cutout without a web
h_ir     = 10.8;
// SW3 / SW1 / SW2: bodies x 58.15 .. 86.20, B3F plungers 1.06 mm beyond the outer wall face
sw_opening  = [56.56, 87.82];
// J22 RJ45 HY931147C (tab down): centre y 82.296, body 16.0 wide, 21.6 long, 13.95 high, front face at the board edge (x 99.99)
rj_y = 82.296;  rj_w = 16.6;  rj_h = 14.3;
// Left wall: J2 axis y 24.526, J21 body y 29.37 .. 45.19 (wire entries y 30.67 .. 36.27 / 38.29 .. 43.89, 4.0 .. 10.5 mm above the board),
// J1 centre y 53.868 (opening widths around J1 and J2 as on the Lite)
l_j2 = [19.55, 29.6];  l_j21 = [29.6, 45.55];  l_j1 = [45.55, 62.17];
// Right wall: terminals J16 .. J19 y 7.64 .. 72.42
r_t = [7.0, 74.0];  r_rj = [rj_y - rj_w / 2, rj_y + rj_w / 2];

openings = [
  ["L", l_j2[0],  l_j2[1],  12.0],     // DC socket (J2)
  ["L", l_j21[0], l_j21[1], 11.5],     // screw terminal J21, wires horizontal
  ["L", l_j1[0],  l_j1[1],  9.5],      // XT60 (J1)
  ["B",  2.0, 68.2, 11.0],             // output terminals J12 .. J15
  ["R", r_t[0], r_t[1], 11.0],         // output terminals J16 .. J19
  ["R", r_rj[0], r_rj[1], rj_h],       // RJ45 (J22)
  ["T", usb_opening[0], usb_opening[1], h_usb],  // USB-C (J20)
  ["T", ir_opening[0], ir_opening[1], h_ir],     // IR receiver (U16)
  ["T", sw_opening[0], sw_opening[1], 9.0],      // SW3, SW1, SW2
];

// Base walls
base_walls = [
  ["L", l_j2[0], l_j1[1], -0.3],
  ["B",  2.0, 68.2, -0.3],
  ["R", r_t[0], r_rj[1], -0.3, ["step", [[rj_y - 4.0, rj_y + 4.0, -4.0]]]],   // lower below the RJ45 latch (room for the finger)
  ["T", usb_opening[0], ir_opening[1], -0.3],
  ["T", sw_opening[0], sw_opening[1], -0.3],
];

// Recess around the USB-C cutout on the outer wall face (plug overmould up to 12.35 x 6.5 mm, as on the Lite)
usb_axis = 1.63;
usb_recess = [13.15, 7.3, 0.5];
module usb_recess_() {
  translate([usb_x, BY + c + t - usb_recess[2], z_pcb_top + usb_axis]) rotate([-90, 0, 0])
    linear_extrude(usb_recess[2] + 1) offset(r = 1.0) offset(delta = -1.0) square([usb_recess[0], usb_recess[1]], center = true);
}

// Ribs from the lid onto the connectors (joined to the wall), clearances as on the Lite:
//   XT60 J1 top 8.4 (rib 8.6), DC J2 top 11.01 (+0.15), USB-C shell top 3.31 (+0.15), RJ45 shield springs 15.71 (+0.2)
supports = concat(ribs("L", 53.868, [-4.0, 4.0], support_wall, 6.0, 8.4 + 0.2),
                ribs("L", 24.526, [-2.4, 2.4], support_wall, 6.0, 11.01 + support_gap),
                ribs("T", usb_x, [0], support_wall, 6.2, 3.31 + support_gap),
                ribs("R", rj_y, [-4.5, 4.5], support_wall, 10.0, 15.71 + 0.2));

// ---- Lid holes ----
// Screwdriver holes above the terminal screws. Terminal block 1729131: the screw axis lies 0.6 mm behind the pin row (away from
// the wire entry, body model). The holes (d 4.6) are slots that reach from the pin row to the screw axis.
// J16 .. J19: pin row x 94.717 on V2.7.2 (94.666 on V2.7 / V2.7.1; that screw axis 94.066 still lies inside the slot end).
term_x  = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77];
term_y  = [for (yc = [15.265, 31.775, 48.285, 64.795]) for (d = [-5.08, 0, 5.08]) yc + d];
term_rx = 94.717;
term_slots = concat([for (x = term_x) [[x, 5.334], [x, 5.934], 4.6]], [for (y = term_y) [[term_rx, y], [term_rx - 0.6, y], 4.6]]);
// J21 DG636-7.62-02P: screw axes 1.2 mm in front of the pin row (x 7.91 - 1.2 = 6.71), y = pins 33.47 / 41.09 (drawing 200123374)
j21_screws = [[6.71, 33.47, 5.0], [6.71, 41.09, 5.0]];
module slot(s) { hull() { translate([s[0][0], s[0][1], 0]) cylinder(d = s[2], h = 1); translate([s[1][0], s[1][1], 0]) cylinder(d = s[2], h = 1); } }
module term_holes_(Hin) { Ht = z_pcb_top + Hin + top_t; for (s = term_slots) translate([0, 0, Ht - top_t - 1]) scale([1, 1, top_t + 2]) slot(s); }
// Indicator LEDs: LED1, LED2, LED4, LED8 .. LED15 (placement file). LED4 (37.97 / 25.02) lies 1.2 mm beside the microphone module
// (envelope d 15): its light pipe leans by led4_dx towards +x and the lid hole is moved by the same amount.
led4_dx = 3.0;
leds = [[12.83, 66.925, 2.6], [14.86, 29.59, 2.6], [37.97 + led4_dx, 25.015, 2.6], [17.14, 20.32, 2.6], [23.37, 20.32, 2.6], [39.88, 20.32, 2.6],
        [56.39, 20.32, 2.6], [80.015, 11.96, 2.6], [80.015, 28.47, 2.6], [80.015, 44.98, 2.6], [80.015, 61.49, 2.6]];
// Sound opening: 7 holes d 1.5, six on a circle r 2.3, centre above the microphone module (between J8 / J9)
mic_x = 34.925;  mic_y = 33.147;
mic = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), mic_y + 2.3 * sin(a), 1.5], [mic_x, mic_y, 1.5]];

// ---- Shafts: JP3 (fan mode jumper) and J11 (sensor header; plug and cable leave through the lid) ----
// s = [x0, y0, x1, y1, wall, bottom, recesses]; the walls end 1.2 mm above the board; above taller parts (top + 0.25 mm) they end higher.
// Recesses computed from max_bauteile.scad.
// JP3 header x 69.85 .. 77.47, y 75.18 .. 77.72; plier room 2.0 mm left, 1.46 mm below and 2.0 mm above, 0.94 mm right; the right side
// is the RJ45 body J22 (x 78.39), the shaft wall above it ends 0.25 mm above the RJ45 body.
shaft_jp3 = [67.85, 73.18, 78.41, 79.72, 1.6, 1.2,
  [[78.29, 74.2, 100.11, 90.4, 14.21],     // J22 RJ45 body 13.95
   [78.09, 71.46, 82.19, 74.20, 2.10],     // C93 (V2.7.1 export position, 1.8 mm; 0.3 mm air)
   [64.19, 70.44, 67.39, 73.73, 1.95],     // U20
   [57.33, 79.63, 66.73, 89.03, 1.9]]];    // U23
// J11 header x 71.25 .. 73.79, y 29.34 .. 44.58 (6 pins); inner opening 6.0 x 17.4 mm
shaft_j11 = [69.5, 28.4, 75.5, 45.8, 1.6, 1.2,
  [[70.58, 46.59, 73.50, 50.19, 2.96],     // C32 (V2.7.2 position +0.013 mm in x; recess also covers V2.7.1)
   [73.66, 46.59, 76.56, 50.19, 2.96],     // C33
   [65.6, 34.86, 68.0, 36.51, 1.7],        // C73
   [68.75, 29.04, 70.50, 32.05, 1.51],     // D17 (V2.7.2 position +0.102 / +0.102 mm; recess also covers V2.7.1)
   [76.66, 41.2, 79.55, 42.85, 1.51],      // D41
   [65.34, 27.0, 68.74, 29.9, 1.7],        // Q17
   [74.75, 37.18, 77.65, 40.58, 1.7],      // Q20
   [62.38, 46.12, 68.18, 51.42, 2.0]]];    // U10

// ---- Ventilation ----
wall_slots = [
  ["T", 8, 24, 6, 22],          // top, beside the ESP32 module (plastic only, no metal in the antenna zone)
  ["L", 64.5, 73, 3, 20],       // left, above the XT60 cutout
  ["B", 71, 91, 2, 10],         // bottom: intake air (right of the terminals)
];
grille = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // fan grille, centre
          [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // left (corners stay solid for the fan screws)
          [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12]];  // right
label = [];

module base_part() {
  difference() {
    union() {
      base(tabs, base_walls);
      for (p = PINS) translate([p[0], p[1], base_t + so_h - 0.01]) cylinder(d = pin_d, h = pin_h + 0.01);   // locating pins
    }
    usb_recess_();
  }
}

// Cable notch in the fan frame towards J10 (free end of the frame wall, no overhang when printed upside down)
module fan_notch_() {
  fp = fan + 0.5; fw = 1.4;
  Ht = z_pcb_top + H_fan + top_t;
  translate([fan_c[0] + fp / 2 - 1, 61.0, Ht - top_t - fan_h - 0.5 - 1]) cube([fw + 2, 12.0, 1 + 8.0]);
}

module lid_flat_part() {
  hood(H_flat, openings, concat(j21_screws, leds, mic),
       lid_slots = grille, wall_slots = wall_slots, label = label, supports = supports) {
    union() { shaft_wall(shaft_jp3, H_flat); shaft_wall(shaft_j11, H_flat); }
    union() { usb_recess_(); shaft_hole(shaft_jp3, H_flat); shaft_hole(shaft_j11, H_flat); term_holes_(H_flat); }
  }
}

module lid_fan_part() {
  Ht = z_pcb_top + H_fan + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  hood(H_fan, openings, concat(j21_screws, leds, mic, fan_holes),
       lid_slots = grille, wall_slots = wall_slots, label = label, supports = supports) {
    union() {
      // fan frame hangs from the lid into the enclosure
      translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
        difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
      shaft_wall(shaft_jp3, H_fan); shaft_wall(shaft_j11, H_fan);
    }
    union() { usb_recess_(); shaft_hole(shaft_jp3, H_fan); shaft_hole(shaft_j11, H_fan); fan_notch_(); term_holes_(H_fan); }
  }
}
// The fan itself in its installed position (checks and previews only)
module fan_body_() { translate([fan_c[0] - fan / 2, fan_c[1] - fan / 2, z_pcb_top + H_fan - fan_h]) cube([fan, fan, fan_h]); }

// Light pipes (optional, clear filament): d 2.7 in the lid hole d 2.6 (press fit, as on the Lite), foot pipe_foot above the board, top flush with the lid.
// The foot stays 1.4 mm above the board: collar and pipe pass over the low parts beside the LEDs instead of having cut-outs. On V2.7.2
// these are the SOD-323 diodes D1 (LED1, moved 0.51 mm under the collar on V2.7.2), D2 (LED2), D34 (LED4) and D42 (LED15), body model
// 1.26 mm high (0.14 mm air), and the 0603 resistors R112 (LED2), R115 (LED11), R117 .. R119 (LED13 .. LED15), 0.95 mm high (0.45 mm air).
// The collar at the foot (d 4.0, 1.2 mm high) is cut flat on the -x side (1.3 mm from the axis) and on the +y side (0.6 mm from the
// axis): the same pipe fits every LED position. LED4: the pipe leans by led4_dx between the LED and 5 mm below the lid top
// (8 degrees from vertical, printable standing), then runs vertically through the lid.
pipe_foot = 1.4;
module pipe_collar_() { intersection() { cylinder(d = 4.0, h = 1.2); translate([-1.3, -2.5, -1]) cube([3.8, 3.1, 4]); } }
module pipe_(h, d = 2.7) { cylinder(d = d, h = h); pipe_collar_(); }
module pipe_led4_(len, d = 2.7) {
  hull() { cylinder(d = d, h = 0.01); translate([led4_dx, 0, len - top_t - 3]) cylinder(d = d, h = 0.01); }
  translate([led4_dx, 0, len - top_t - 3 - 0.01]) cylinder(d = d, h = top_t + 3 + 0.01);
  pipe_collar_();
}

if (part == "base")                 base_part();
if (part == "lid_flat")             print_pose(H_flat) lid_flat_part();
if (part == "lid_fan")              print_pose(H_fan) lid_fan_part();
if (part == "light_pipe_flat")      pipe_(H_flat + top_t - pipe_foot);
if (part == "light_pipe_fan")       pipe_(H_fan + top_t - pipe_foot);
if (part == "light_pipe_led4_flat") pipe_led4_(H_flat + top_t - pipe_foot);
if (part == "light_pipe_led4_fan")  pipe_led4_(H_fan + top_t - pipe_foot);
if (part == "all") { base_part(); %lid_flat_part(); translate([130, 0, 0]) lid_fan_part(); }

// --- previews and checks only ---
module pcb_body_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) difference() { rsq(0, 0, BX, BY, R); for (m = MH) translate(m) circle(d = 3.2); for (p = PINS) translate(p) circle(d = 3.2); } }
// Mating parts outside the walls (nominal sizes): USB-C plug overmould 12.35 x 6.5 mm (maximum of the USB-C specification) from the
// socket front; RJ45 plug 13 mm wide, 1 .. 12 mm above the board, 25 mm long, from the socket front; XT60 plug (outline of the
// socket, 15.5 wide, top 8.7) from the socket front; DC plug: overmould d 12.5 (axis 6.41 above the board) from the outer wall face,
// 0.13 mm in front of the socket front (as on the Lite and the Mini);
// J21: two wires d 5.5 mm (4 mm2 with ferrule) 6 mm above the board
module mating_plugs_() {
  translate([usb_x - 12.35 / 2, 102.717, z_pcb_top + usb_axis - 6.5 / 2]) cube([12.35, 12, 6.5]);
  translate([99.99, rj_y - 6.5, z_pcb_top + 1.0]) cube([25, 13, 11]);
  translate([-30, 53.868 - 7.75, z_pcb_top]) cube([30 - 2.725, 15.5, 8.7]);
  translate([-c - t - 0.001, 24.526, z_pcb_top + 6.41]) rotate([0, -90, 0]) cylinder(d = 12.5, h = 20, $fn = 64);   // rests on the outer wall face
  for (y = [33.47, 41.09]) translate([-30, y, z_pcb_top + 6.0]) rotate([0, 90, 0]) cylinder(d = 5.5, h = 30, $fn = 32);
}
// Free room around J10: plug with cable bend up to the lid (x 71.3 .. 81.8, y 63.99 .. 70.67)
module free_j10_(h) { translate([71.3, 63.99, z_pcb_top]) cube([81.8 - 71.3, 70.67 - 63.99, h - 0.02]); }
// Screwdriver shafts d 4.0 from above onto the screw axes (terminal blocks 10.06 mm, DG636 21.57 mm)
module tools_(h_top) {
  for (s = term_slots) translate([s[1][0], s[1][1], z_pcb_top + 10.1]) cylinder(d = 4.0, h = h_top, $fn = 24);
  for (j = j21_screws) translate([j[0], j[1], z_pcb_top + 21.6]) cylinder(d = 4.0, h = h_top, $fn = 24);
}
// Plier room JP3 = inner opening of the shaft from the top of the jumper to the lid; J11: six Dupont housings and the cable up to the lid
module pliers_jp3_(h_top) { translate([67.85, 73.18, z_pcb_top + 9.0]) cube([78.41 - 67.85, 79.72 - 73.18, h_top]); }
module j11_plug_(h_top) { translate([71.25, 29.34, z_pcb_top + 8.5]) cube([2.54, 15.24, h_top]); }
// Light pipes in the installed position
module pipes_(h_in = H_flat) {
  for (i = [0 : len(leds) - 1])
    if (i == 2) translate([37.97, 25.015, z_pcb_top + pipe_foot]) pipe_led4_(h_in + top_t - pipe_foot);
    else translate([leds[i][0], leds[i][1], z_pcb_top + pipe_foot]) pipe_(h_in + top_t - pipe_foot);
}
module enclosure_all_() { base_part(); lid_flat_part(); lid_fan_part(); }
if (part == "fitted_base")         base_part();
if (part == "fitted_lid_flat")     lid_flat_part();
if (part == "fitted_lid_fan")      lid_fan_part();
if (part == "fitted_fan")          fan_body_();
if (part == "board")               pcb_body_();
if (part == "parts")               components();
if (part == "fitted_pipes")        pipes_(H_flat);
if (part == "check_fan_lid")       intersection() { fan_body_(); lid_fan_part(); }
if (part == "check_base_lid")      intersection() { base_part(); lid_flat_part(); }
if (part == "check_base_fan")      intersection() { base_part(); lid_fan_part(); }
if (part == "check_parts_flat")    intersection() { components(); union() { base_part(); lid_flat_part(); } }
if (part == "check_parts_fan")     intersection() { components(); union() { base_part(); lid_fan_part(); fan_body_(); } }
if (part == "check_pin_ends")      intersection() { pin_ends(); base_part(); }
if (part == "check_board")         intersection() { translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t - 0.02) difference() { rsq(0, 0, BX, BY, R); for (m = MH) translate(m) circle(d = 3.2); for (q = PINS) translate(q) circle(d = 3.2); } enclosure_all_(); }
if (part == "check_plugs")         intersection() { mating_plugs_(); enclosure_all_(); }
if (part == "check_j10_flat")      intersection() { free_j10_(H_flat); union() { base_part(); lid_flat_part(); } }
if (part == "check_j10_fan")       intersection() { free_j10_(H_fan); union() { base_part(); lid_fan_part(); } }
if (part == "check_tools_flat")    intersection() { tools_(H_flat + top_t + 2); union() { base_part(); lid_flat_part(); components(); } }
if (part == "check_tools_fan")     intersection() { tools_(H_fan + top_t + 2); union() { base_part(); lid_fan_part(); components(); } }
if (part == "check_shafts_flat")   intersection() { union() { pliers_jp3_(H_flat); j11_plug_(H_flat); } union() { base_part(); lid_flat_part(); } }
if (part == "check_shafts_fan")    intersection() { union() { pliers_jp3_(H_fan); j11_plug_(H_fan); } union() { base_part(); lid_fan_part(); } }
module below_lid_plate_(h_in) { translate([-50, -50, -50]) cube([BX + 100, BY + 100, 50 + z_pcb_top + h_in - 0.01]); }
// below the lid plate only (in the lid plate the pipe sits as a press fit)
if (part == "check_pipes_flat")    intersection() { pipes_(H_flat); union() { components_no_led(); intersection() { union() { base_part(); lid_flat_part(); } below_lid_plate_(H_flat); } } }
if (part == "check_pipes_fan")     intersection() { pipes_(H_fan); union() { components_no_led(); intersection() { union() { base_part(); lid_fan_part(); fan_body_(); } below_lid_plate_(H_fan); } } }
if (part == "view")      { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); color([0.72, 0.73, 0.76]) lid_flat_part(); }
if (part == "view_open") { color([0.30, 0.45, 0.70]) base_part(); color("SeaGreen") pcb_body_(); color("Goldenrod") components(); }
