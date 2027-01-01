// Enclosure for the LED-Controller Max V2.7.9 (board 100 x 100 mm)
// V2.7.8: the RJ45 socket J22 stands 2.8 mm further out, its front is flush with the outer wall face; the recess in front of it is gone. This
// enclosure fits V2.7.8 and V2.7.9 (same outline and parts). The base and the lids of the enclosures for V2.7 .. V2.7.7 do not fit V2.7.8.
// part = "base" | "lid_flat" | "lid_fan" | "light_pipe_flat" | "light_pipe_fan" | "light_pipe_led4_flat" | "light_pipe_led4_fan" | "all"
// Usage: openscad -o max_base.stl -D "part=\"base\"" max_gehaeuse.scad
// Further values of part for previews and checks are listed at the end of the file.
//
// Same construction as the Lite enclosure (shared library gehaeuse_lib.scad): base + hood, four M3 x 16 socket head cap screws
// from below into the screw posts of the hood, support ribs from the lid onto the connectors, shafts over the pin headers,
// ventilation slots. Positions are taken from the manufacturing data of V2.7 (placement file, Gerber), heights from the
// datasheets (body model max_bauteile.scad, parts at their V2.7.2 positions).
//  - left wall:   DC socket J2, screw terminal J21 (wires enter horizontally through the wall), XT60 J1 - one closed frame each
//  - bottom wall: output terminals J12 .. J15, sill in the base just below the wires, one opening of the hood per block, open downwards (screwdriver holes in the lid)
//  - right wall:  output terminals J16 .. J19, the same, and RJ45 socket J22, its front flush with the outer wall face
//  - top wall:    USB-C J20 (0.08 mm behind the outer wall face), IR receiver U16, buttons and switch SW3, SW1, SW2
//  Every frame stands 0.2 mm beside its connector. Connectors that reach over the board edge: lower half of the frame in the base,
//  upper half in the hood. Connectors at or behind the board edge: the hood carries the whole frame.
//  - lid:         shaft over JP3 (fan mode jumper), shaft over the sensor header J11
//                 (the cable leaves through the lid), sound opening over the microphone module, LED holes, screwdriver holes;
//                 fan lid: fan frame and a cable notch towards J10
// Three board holes have only a locating pin (no screw): pins standing in the base, no screw post in the hood.
// Wall mounting: outputs facing DOWN -> air enters at the bottom and leaves at the top.
// The ESP32-S3 module U18 lies at the top left with its antenna towards the left board edge: no wall tab and no screw near it.
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>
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

// ---- Connector geometry (V2.7 placement file, unchanged up to V2.7.7) and closed frames (library fr_*, tw_*) ----
// Left wall, joint 4.2 mm above the board (middle of the XT60):
//   J2 DC-005K: axis y 24.526, body 9.0 wide, 11.01 high, front 2.665 beyond the board edge
//   J1 XT60PW-M: centre y 53.868, front 15.5 x 8.4, 2.725 beyond the board edge
//   J21 DG636: body y 29.37 .. 45.19, face at the board edge, vertical up to 11.25 above the board. Wire entries y 30.67 .. 36.27 and
//     38.29 .. 43.89, 4.0 .. 10.5 above the board. Window 30.45 .. 44.30 x 3.0 .. 11.2: smaller than the body, the body closes it.
j2_y = 24.526;  j1_y = 53.868;  j21_win = [30.45, 44.30, 3.0, 11.2];  l_joint = 4.2;
frame_l = ["L", 17.9, 63.4, l_joint, [["eck", j2_y, 0, 9.0, 11.01, 0], ["eck", j1_y, 0, 15.5, 8.4, 0],
           ["eck", (j21_win[0] + j21_win[1]) / 2, j21_win[2] + fr_gap, j21_win[1] - j21_win[0] - 2 * fr_gap, j21_win[3] - j21_win[2] - 2 * fr_gap, 0]], 0, 0, 0];
// J20 USB-C HX TYPE-C 16P L10.0: centre x = 31.877, front 2.717 beyond the board edge = 0.08 mm behind the outer wall face
usb_x = 31.877;  usb_axis = 1.68;
frame_usb = ["T", 24.9, 38.05, usb_axis, [fr_usb_hx(usb_x)], 0, 0, [-0.3, 0.9, usb_axis + 1.5]];      // joint at the same height on both sides, skirt 1.2 mm thick
// SW3 / SW2 B3F-3152: collar d 3.5 around the plunger, axis 4.0 above the board, collar up to 2.06, plunger up to 3.86 beyond the board edge.
// SW1 SK12D07VG4: lever 2 x 2, axis 2.55 above the board, travel 2 mm -> slot 4.4 x 2.4. Behind the joints stand the switch bodies.
sw_x = [61.798, 82.550];  sw1_x = 72.136;
frame_sw = concat([for (x = sw_x) ["T", x - 3.45, x + 3.45, 4.0, [["rund", x, 4.0, 3.5]], 0, 0, 0]],
                  [["T", sw1_x - 3.75, sw1_x + 3.75, 2.55, [["eck", sw1_x, 1.55, 4.0, 2.0, 0]], 0, 0, 0]]);
frames_c = concat([frame_l, frame_usb], frame_sw);
// Output terminals 1729131, 15.24 x 10.0, faces 1.27 / 1.22 behind the board edge: sill in the base up to 0.6 mm above
// the board, below the plastic collar of a 1.5 mm2 ferrule (d 4.0, axis 2.75 above the board: lower edge 0.75); above it the hood with a lining up to 0.2 mm in front of the faces, open downwards. The hood lifts
// straight up with all wires connected. Openings 0.3 mm smaller than the blocks at the sides and at the top. The sill on the right runs on below
// the RJ45 socket.
windows = [["B", 1.27, [for (x = [10.16, 26.67, 43.18, 59.69]) [x, 15.24, 10.0]]],
           ["R", 1.22, [for (y = [15.265, 31.775, 48.285, 64.795]) [y, 15.24, 10.0]]]];
out_z = [0.7, 0.8, 9.5];       // joint, lower and upper edge of the outline above the board
function out_eck(w) = [for (b = w[2]) ["eck", b[0], out_z[1], b[1] - 1.0, out_z[2] - out_z[1], 0]];
// J19 beside the RJ45 socket: upper edge of the opening at y 72.115 (full size 72.115); between the two openings 1.28 mm of wall stay, 2.58 mm outside
j19_eck = let(u0 = 64.795 - 7.32, u1 = 72.115) ["eck", (u0 + u1) / 2, out_z[1], u1 - u0 - 2 * fr_gap, out_z[2] - out_z[1], 0];
frames_out = [["B", 1.0, 68.9, out_z[0], out_eck(windows[0]), 0, 0, [-0.3, 1.07, 1.6, 0.2, 69.5]],
              ["R", 6.1, 74.5, out_z[0], concat([for (i = [0 : 2]) out_eck(windows[1])[i]], [j19_eck]), 0, 0, [-0.3, 1.02, 1.6, 5.3, 73.3]]];
// J22 RJ45 HY931147C (tab down): front flush with the outer wall face. Joint at the height of the terminal joint: below it the base with the lower
// edge of the opening, above it the hood, open downwards - the hood lifts straight up with the LAN plug connected. The opening gets wider behind the lip for the
// shield springs. The latch of the plug lies completely in front of the wall.
rj_y = 82.896;  rj_front = -2.800;
frame_rj = ["R", rj_y - 9.0, rj_y + 11.0, out_z[0], [["eck", rj_y, 0, fr_rj45[0], fr_rj45[1], 0, [fr_rj45[2]]]], rj_front, 0, [-0.3, 0.9, out_z[0] + 1.5, rj_y + 8.2, rj_y + 12.0]];
frames = concat(frames_c, frames_out, [frame_rj]);
// U16 TSOP4838 standing upright, leads seated on their bend (Vishay 82459): body 1.30 .. 8.25 above the board, lens R 2.5, axis 5.55 above the
// board, reaches 1.25 beyond the board edge. The outer 1.35 mm of the wall carry a round window d 4.7, smaller than the lens and bevelled to the
// outside; behind it a groove, open downwards, lets the hood pass over the lens. The receiver must not be bent towards the wall.
ir = ["rund", 41.206, 5.55, 4.3];  ir_tip = -1.25;
module ir_cuts_() {
  fr_y("T", ir_tip - fr_gap, -c + 0.1) fr_ab(ir);
  fr_y("T", -c - t - 1, ir_tip) fr_2d(ir);
  hull() { fr_y("T", -c - t - 0.01, -c - t) fr_2d(ir, 1.0); fr_y("T", -c - t + 0.79, -c - t + 0.8) fr_2d(ir); }
  fr_box("T", 38.0, 39.0, ir_tip - fr_gap, -c + 0.2, base_t - z_pcb_top - 1, usb_axis + fr_joint / 2);      // no 0.8 mm rib between the USB-C joint and this groove
  fr_box("T", 38.0, 44.5, -c + 0.1, 1.5, base_t - z_pcb_top, 10.6);      // body of U16 beside the skirt of the USB-C frame
}
// J21: lining between the wall and the face of the terminal block (base 0.3 mm, hood 0.2 mm in front of it)
module j21_lining_base_() { fr_box("L", 29.3, 45.9, -c - 0.01, -fr_board, base_t - z_pcb_top - 0.01, l_joint - fr_joint / 2); }
module j21_lining_hood_() { hull() { fr_box("L", 29.3, 45.9, -c - 0.2, -fr_gap, l_joint + fr_joint / 2, 12.4); fr_box("L", 29.3, 45.9, -c - 0.2, -c - 0.1, l_joint + fr_joint / 2, 12.9); } }
module closed_base_add() { fr_base_add(frames); j21_lining_base_(); }
module closed_base_cuts() { fr_base_cuts(frames); }
module closed_hood_add(Hin) {
  fr_hood_add(frames); tw_hood_add(windows); j21_lining_hood_();
  intersection() {                                                       // skirts behind the ends of the joint in the left wall
    union() { fr_schuerze(["L", 17.9, 18.6, l_joint], [-0.3, 0.9, l_joint + 1.5]); fr_schuerze(["L", 63.05, 63.4, l_joint], [-0.3, 0.9, l_joint + 1.5]); }
    translate([0, 0, z_pcb_top]) linear_extrude(200) offset(delta = 0.2) cavity2d();
  }
}
module closed_hood_cuts(Hin) { fr_hood_cuts(frames); ir_cuts_();
  fr_box("L", j21_win[0], j21_win[1], -c - 0.3, 0.1, j21_win[2], j21_win[3]); }      // window through the lining of J21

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
// s = [x0, y0, x1, y1, wall, bottom, recesses]; the walls end 1.4 mm above the board; next to and above taller small parts they end higher.
// Every recess goes through the full wall thickness and leaves at least 0.4 mm around the part, for the positions of V2.7 .. V2.7.7.
// JP3 header x 69.85 .. 77.47, y 75.18 .. 77.72; plier room 2.0 mm left, 1.46 mm below, 2.0 mm above, 1.5 mm right. Four walls of its own: the body of
// J22 starts 0.59 mm to the right of the right wall.
shaft_jp3 = [67.85, 73.18, 79.00, 79.72, 1.6, 1.4,
  [[77.90, 71.30, 82.30, 74.20, 2.35],     // C93 (1.8 mm)
   [63.90, 70.10, 67.90, 74.05, 2.15],     // U20
   [57.00, 79.30, 67.90, 89.40, 2.10]]];   // U23
// J11 header x 71.25 .. 73.79, y 29.34 .. 44.58 (6 pins); inner opening 6.0 x 17.4 mm
shaft_j11 = [69.5, 28.4, 75.5, 45.8, 1.6, 1.4,
  [[70.25, 45.70, 77.20, 50.50, 3.20],     // C32, C33 (2.5 mm)
   [65.20, 34.50, 69.60, 36.90, 1.90],     // C73
   [65.20, 36.80, 69.60, 39.90, 1.75],     // Q26
   [67.80, 28.75, 70.90, 32.45, 1.75],     // D17
   [65.00, 26.70, 69.60, 30.20, 1.75],     // Q17
   [74.40, 36.80, 78.00, 40.90, 1.75],     // Q20
   [75.40, 40.80, 79.85, 43.20, 1.75],     // D41
   [62.00, 45.70, 70.30, 51.70, 2.00]]];   // U10

// ---- Ventilation ----
wall_slots = [
  ["T", 8, 24, 6, 22],          // top, beside the ESP32 module (plastic only, no metal in the antenna zone)
  ["L", 65, 73, 3, 20],         // left, above the XT60 frame
  ["B", 71, 91, 2, 10],         // bottom: intake air (right of the terminals)
];
grille = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // fan grille, centre
          [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // left (corners stay solid for the fan screws)
          [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12]];  // right
label = [];

module base_part() {
  difference() {
    union() {
      base(tabs, []);
      closed_base_add();
      for (p = PINS) translate([p[0], p[1], base_t + so_h - 0.01]) cylinder(d = pin_d, h = pin_h + 0.01);   // locating pins
    }
    closed_base_cuts();
  }
}

// Cable notch in the fan frame towards J10 (free end of the frame wall, no overhang when printed upside down)
module fan_notch_() {
  fp = fan + 0.5; fw = 1.4;
  Ht = z_pcb_top + H_fan + top_t;
  translate([fan_c[0] + fp / 2 - 1, 61.0, Ht - top_t - fan_h - 0.5 - 1]) cube([fw + 2, 12.0, 1 + 8.0]);
}

module lid_flat_part() {
  hood(H_flat, [], concat(j21_screws, leds, mic),
       lid_slots = grille, wall_slots = wall_slots, label = label, supports = supports) {
    union() { closed_hood_add(H_flat); shaft_wall(shaft_jp3, H_flat); shaft_wall(shaft_j11, H_flat); }
    union() { closed_hood_cuts(H_flat); shaft_hole(shaft_jp3, H_flat); shaft_hole(shaft_j11, H_flat); term_holes_(H_flat); }
  }
}

module lid_fan_part() {
  Ht = z_pcb_top + H_fan + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  hood(H_fan, [], concat(j21_screws, leds, mic, fan_holes),
       lid_slots = grille, wall_slots = wall_slots, label = label, supports = supports) {
    union() {
      // fan frame hangs from the lid into the enclosure
      translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
        difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
      shaft_wall(shaft_jp3, H_fan); shaft_wall(shaft_j11, H_fan); closed_hood_add(H_fan);
    }
    union() { closed_hood_cuts(H_fan); shaft_hole(shaft_jp3, H_fan); shaft_hole(shaft_j11, H_fan); fan_notch_(); term_holes_(H_fan); }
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
// socket front; RJ45 plug with boot 14 mm wide, 1 .. 12 mm above the board, 25 mm long, from the socket front; XT60 plug (outline of the
// socket, 15.5 wide, top 8.7) and USB-C overmould from the outer wall face (0.08 mm in front of the sockets); DC plug: overmould d 12.5 (axis 6.41 above the board) from the outer wall face,
// 0.13 mm in front of the socket front (as on the Lite and the Mini);
// J21: two wires d 5.5 mm (4 mm2 with ferrule) 6 mm above the board; output terminals: d 4.0 mm (plastic collar of a 1.5 mm2 ferrule), 2.75 mm above the board
module sweep_(s) { hull() { children(); translate([0, 0, -s]) children(); } }
module mating_plugs_(s = 0) {
  sweep_(s) translate([usb_x - 12.35 / 2, 102.801, z_pcb_top + usb_axis - 6.5 / 2]) cube([12.35, 12, 6.5]);
  sweep_(s) translate([BX - rj_front + 0.02, rj_y - 7, z_pcb_top + 1.0]) cube([25, 14, 11]);
  sweep_(s) translate([-30, 53.868 - 7.75, z_pcb_top]) cube([30 - 2.801, 15.5, 8.7]);
  sweep_(s) translate([-c - t - 0.001, 24.526, z_pcb_top + 6.41]) rotate([0, -90, 0]) cylinder(d = 12.5, h = 20, $fn = 64);   // rests on the outer wall face
  for (y = [33.47, 41.09]) sweep_(s) translate([-30, y, z_pcb_top + 6.0]) rotate([0, 90, 0]) cylinder(d = 5.5, h = 30, $fn = 32);
  for (x = term_x) sweep_(s) translate([x, 1.27, z_pcb_top + 2.75]) rotate([90, 0, 0]) cylinder(d = 4.0, h = 30, $fn = 32);
  for (y = term_y) sweep_(s) translate([98.78, y, z_pcb_top + 2.75]) rotate([0, 90, 0]) cylinder(d = 4.0, h = 30, $fn = 32);
}
// Finger at the latch of the LAN plug: 16 mm wide, 6.5 mm high below the plug, from the wall outwards (assumed finger tip)
module finger_() { translate([BX - rj_front + 0.5, rj_y - 8, z_pcb_top + 1.0 - 6.5]) cube([20, 16, 6.5]); }
if (part == "check_finger")        intersection() { finger_(); enclosure_all_(); }
// Free room around J10: plug with cable bend up to the lid (x 71.3 .. 81.8, y 63.99 .. 70.67)
module free_j10_(h) { translate([71.3, 63.99, z_pcb_top]) cube([81.8 - 71.3, 70.67 - 63.99, h - 0.02]); }
// Screwdriver shafts d 4.0 from above onto the screw axes (terminal blocks 10.06 mm, DG636 21.57 mm)
module tools_(h_top) {
  for (s = term_slots) translate([s[1][0], s[1][1], z_pcb_top + 10.1]) cylinder(d = 4.0, h = h_top, $fn = 24);
  for (j = j21_screws) translate([j[0], j[1], z_pcb_top + 21.6]) cylinder(d = 4.0, h = h_top, $fn = 24);
}
// Plier room JP3 = inner opening of the shaft from the top of the jumper to the lid; J11: six Dupont housings and the cable up to the lid
module pliers_jp3_(h_top) { translate([67.85, 73.18, z_pcb_top + 9.0]) cube([79.00 - 67.85, 79.72 - 73.18, h_top]); }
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
// Hood lifted straight up by 0 .. 35 mm with all wires and plugs connected: the path of every plug and wire, seen from the hood
module plugs_swept_() { mating_plugs_(35); }
if (part == "check_lift_flat")     intersection() { plugs_swept_(); lid_flat_part(); }
if (part == "check_lift_fan")      intersection() { plugs_swept_(); lid_fan_part(); }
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
