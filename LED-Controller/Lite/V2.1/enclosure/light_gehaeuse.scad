// Enclosure for the LED-Controller V2 Lite (file and part names use "light")
// platine = "V2.0" (boards V2.0 .. V2.3) | "V2.4" (XT60 + DC socket further out, smaller cutouts) | "V2.5" (like V2.4, microphone 3.43 mm further left) - see below
// teil = "boden" | "boden_steckdose" | "boden_v2" | "deckel_flach" | "deckel_flach_v2" | "schieber" | "knopf" | "deckel_luefter" | "lichtleiter_flach" | "lichtleiter_luefter" | "stopfen" | "alles"
// (boden = base, boden_steckdose = base with wall-socket frame, deckel_flach = flat hood, deckel_luefter = fan hood, schieber = slider,
//  knopf = push button, lichtleiter = light pipe, stopfen = blanking plug, alles = everything / preview; *_v2 = closed flat hood, see below)
// Usage: openscad -o light_boden.stl -D "teil=\"boden\"" -D "platine=\"V2.4\"" light_gehaeuse.scad
// Further values of teil for preview and checks are listed at the end of the file.
// Base walls under all cutouts, blanking plug for the J11 cutout.
// Heat sources (approx. 3 W at 12 A load): reverse-polarity protection MOSFETs Q1/Q2 + main fuse F1 + shunt (top left),
// output fuses F3-F6 (bottom), voltage regulator U10/L2 (centre right), ESP32.
// Wall mounting: outputs facing DOWN -> air enters at the bottom / sides and leaves at the top (chimney effect).
include <gehaeuse_lib.scad>

teil = "alles";

// ---- Heights (datasheet values, verify on the real parts) ----
H_flach   = 25;    // inner height above the board: tallest part = fuse holder XF-505P/XF-506P with a mini blade fuse, worst case
                   // 21.0 mm (holder 8.70 mm per XFCN drawing, fuse 16.3 mm seated 4.0 mm deep) -> 4.0 mm clearance (fan frame: 3.5 mm)
fan       = 40;    // fan 40 x 40 x 10 mm, 5 V, 4-pin PWM (e.g. Noctua NF-A4x10 5V PWM)
fan_h     = 10;
H_luefter = H_flach + fan_h;
fan_c     = [34, 64.5];   // fan above the power section (Q1/Q2, F1, shunt, electrolytic capacitors)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// ---- Board revision ----
// "V2.0" (valid up to V2.3): XT60 and DC socket end 1.6 / 1.4 mm beyond the board edge, the plug enters the wall.
// "V2.4": both sit 1.06 / 1.25 mm further out - front face 2.65 mm beyond the edge = 0.15 mm behind the outer wall face.
//         The plug therefore stays completely outside; the cutouts are only as large as the sockets themselves:
//         XT60PW-M 15.5 +-0.3 wide (y 77.26 .. 92.76), 8.4 +-0.3 high; DC-005K-5A-2.0 9.0 +-0.2 wide (y 67.09 .. 76.09), 11.0 +-0.2 high.
// Call for this revision:  openscad -D "teil=\"boden\"" -D "platine=\"V2.4\"" ...
// "V2.5": sockets as V2.4. The microphone headers J8/J9 sit 3.43 mm further left (centre x = 55.12 instead of 58.55) so that the round
//         INMP441 module (14 - 15 mm) fits beside the socketed ESP32. Only the flat hood changes (sound opening); base and fan hood = V2.4.
platine = "V2.0";
p25 = platine == "V2.5";
p24 = platine == "V2.4" || p25;

openings = [
  p24 ? ["L", 76.7, 93.3,  9.5] : ["L", 76.3, 93.7, 10.5],    // XT60 (J1)
  p24 ? ["L", 66.6, 76.7, 12.0] : ["L", 65.0, 76.3, 12.5],    // DC socket 5.5/2.1 (J2)
  ["B",  2.0, 68.2, 11.0],    // 4 output terminal blocks (J12-J15)
  ["T", 28.7, 60.3,  9.0],    // LED switch (SW1), button (SW2), IR receiver (U16)
  ["R",  7.0, 24.0, 16.0],    // PIR cable (J11)
];

// Base walls: [side, from, to, top edge relative to the board top side, special form]
mauern = [
  ["L", p24 ? 66.6 : 65.0, p24 ? 93.3 : 93.7, -0.3],   // XT60 + DC socket
  ["B",  2.0, 68.2, -0.3],              // output terminal blocks
  ["T", 28.7, 60.3, -0.3],              // switch, button, IR receiver
  ["R",  7.0, 24.0, -0.3, "stopfen"],   // J11, can be closed with the blanking plug
];
stopfen_m = mauern[3];  stopfen_h = 16.0;

// Supports from the lid onto XT60 and DC socket: two ribs each across the wall, joined to the wall, 6 mm deep.
// They fit all board revisions (the sockets are only moved outwards) and lie to the left of the lid slots (which start at x = 8).
// XT60PW-M: centre y = 85.01, top face 8.4 +-0.3 mm. DC-005K-5A-2.0: axis y = 71.59, top face 11.0 +-0.2 mm.
halter = concat(rippen("L", 85.01, [-4.0, 4.0], halter_wand, 6.0, 8.4 + 0.2),
                rippen("L", 71.59, [-2.4, 2.4], halter_wand, 6.0, 11.01 + halter_luft));

term_screws = [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77]) [x, 5.33, 4.6]];
leds = [[19.35, 91.7, 2.6], [10.85, 62.75, 2.6], [45.35, 38.85, 2.6],
        [6.75, 20.3, 2.6], [23.25, 20.3, 2.6], [39.75, 20.3, 2.6], [56.25, 20.3, 2.6]];
// Sound opening: 7 holes d 1.5, six of them on a circle of radius 2.3 -> bars of 0.80 mm between the holes (printable with a 0.4 mm
// nozzle; until 2026-12-08 radius 1.8 = bars of 0.30 mm).
mic_x = p25 ? 55.12 : 58.55;      // centre between J8 and J9
mic  = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), 76.2 + 2.3 * sin(a), 1.5], [mic_x, 76.2, 1.5]];
// Fan hood: the holes stay right of the fan frame, whose wall ends at x = 55.65 - at 55.12 it would lie exactly under the holes.
// Centre x = 59.2: the outer holes end at x = 56.15, 0.5 mm clear of the frame wall (at 58.55 the larger circle would cut into it).
// The microphone sits a good 20 mm below the lid there; the offset (0.65 mm on V2.0 .. V2.4, 4.1 mm on V2.5) does not matter for the sound.
mic_luefter_x = 59.2;
mic_luefter = [for (a = [0 : 60 : 300]) [mic_luefter_x + 2.3 * cos(a), 76.2 + 2.3 * sin(a), 1.5], [mic_luefter_x, 76.2, 1.5]];

// J11 (pin header bottom right): pin 1 is at y = 8.89 - header and plug reach to y = 7.62, the screw boss (89.66 / 4.32, d 6) to 7.32.
// That is only 0.30 mm clearance. For board V2.5 the boss is flattened by 0.5 mm on this side (-> 0.80 mm); 1.15 mm of wall remains around the core hole.
module j11_frei() { translate([88.5, 6.82, z_pcb_top - 0.01]) cube([3.4, 3.6, 17.5]); }

wall_slots = [
  ["T",  3, 26, 6, 22], ["T", 63, 91, 6, 22],   // top: exhaust air
  ["R", 28, 88, 3, 20],                         // right (ESP side)
  ["L",  5, 60, 3, 20],                         // left
  ["B", 71, 91, 2, 10],                         // bottom: intake air
];
label = [];   // no label on the lid; entry format: ["text", x, y, size]

module deckel_flach() { difference() { deckel_flach_roh(); if (p25) j11_frei(); } }
module deckel_flach_roh() {
  hood(H_flach, openings, concat(term_screws, leds, mic),
       lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter);
}

module deckel_luefter() { difference() { deckel_luefter_roh(); if (p25) j11_frei(); } }
module deckel_luefter_roh() {
  Ht = z_pcb_top + H_luefter + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  hood(H_luefter, openings, concat(term_screws, leds, mic_luefter, fan_holes),
       lid_slots = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // fan grille, centre
                    [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // left (corners stay solid
                    [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12],   //  for the fan screws)
                    [57, 40, 68, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter)
    // fan frame hangs from the lid into the enclosure
    translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
      difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
}

// ---- Flat hood V2: the operating side at the top is CLOSED ----
// Instead of the open window for switch / button / IR receiver there is a small front extension with
//  - slider      (printed part, grips the lever of slide switch SW1 with a fork),
//  - push button (printed part, presses on the plunger of button SW2),
//  - window for the IR receiver U16.
// Slider and push button are inserted into the extension from the INSIDE before the hood is fitted.
// NOT compatible with the wall-socket frame (its cable tunnel is in the same place).
// Component positions: x from the PCB layout data, heights measured from a photo of the assembled board.
// Two values should be verified on the real board: v2_hebel_b and v2_taster_vor.
v2_x0 = 26.7;  v2_x1 = 60.3;     // extension inside from / to (x)
v2_tiefe = 4.5;                  // clear depth of the extension in front of the hood wall
v2_w  = 1.6;                     // wall thickness of the extension
v2_h  = 9.5;                     // clear height above the board top side
v2_sw_x = 34.6;                  // centre of slide switch SW1
v2_hebel_b = 2.4;                // width of the switch lever in sliding direction             <-- VERIFY
v2_hebel_z = [1.0, 5.0];         // the fork covers this height range above the board (lever approx. 1.5 .. 3.8)
v2_weg = 2.0;                    // travel of the slide switch
v2_stiel = [4.0, 2.4];           // slider grip: length in x, height
v2_ta_x = 45.43; v2_ta_z = 4.0;  // button SW2: centre x, plunger centre above the board
v2_taster_vor = 2.2;             // distance the button plunger protrudes from the hood wall   <-- VERIFY
v2_ir_x = 55.37; v2_ir_z = [1.5, 8.5]; v2_ir_b = 9;   // IR window: centre x, height from/to, width

v2_yA = B + c + t;                           // outer face of the hood wall
v2_yI = v2_yA + v2_tiefe;                    // inner face of the extension front wall
v2_plat = [11.0, 1.2];                       // retaining plate of the slider: length in x, thickness

module v2_vorbau_plus() {                    // body of the extension, top chamfered at 45 degrees (printable without supports)
  zT = z_pcb_top + v2_h + v2_w;
  translate([v2_x0 - v2_w, 0, 0]) rotate([90, 0, 90]) linear_extrude(v2_x1 - v2_x0 + 2 * v2_w)
    polygon([[v2_yA - 1, base_t], [v2_yI + v2_w, base_t], [v2_yI + v2_w, zT], [v2_yA - 1, zT + v2_tiefe + v2_w + 1]]);
}
module v2_vorbau_minus() {
  zT = z_pcb_top + v2_h;
  // interior (ceiling also at 45 degrees)
  translate([v2_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(v2_x1 - v2_x0)
    polygon([[v2_yA - 0.01, base_t - 1], [v2_yI, base_t - 1], [v2_yI, zT], [v2_yA - 0.01, zT + v2_tiefe]]);
  // slot for the slider grip
  translate([v2_sw_x - (v2_stiel[0] + v2_weg + 0.4) / 2, v2_yI - 1, z_pcb_top + v2_hebel_z[0] - 0.15])
    cube([v2_stiel[0] + v2_weg + 0.4, v2_w + 2, v2_stiel[1] + 0.3]);
  // hole for the push button
  translate([v2_ta_x, v2_yI - 1, z_pcb_top + v2_ta_z]) rotate([-90, 0, 0]) cylinder(d = 5.4, h = v2_w + 2);
  // window for the IR receiver (rounded corners)
  translate([v2_ir_x, v2_yI - 1, 0]) rotate([-90, 0, 0]) linear_extrude(v2_w + 2)
    hull() for (dx = [-v2_ir_b / 2 + 1.5, v2_ir_b / 2 - 1.5], z = [v2_ir_z[0] + 1.5, v2_ir_z[1] - 1.5]) translate([dx, -(z_pcb_top + z)]) circle(1.5);
}
module deckel_flach_v2() { difference() { deckel_flach_v2_roh(); if (p25) j11_frei(); } }
module deckel_flach_v2_roh() {
  hood(H_flach, openings, concat(term_screws, leds, mic),
       lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter) { v2_vorbau_plus(); v2_vorbau_minus(); }
}
// Base V2: tongue under the extension (closes it towards the wall)
module boden_v2() {
  base(tabs, mauern);
  linear_extrude(base_t) hull() {
    translate([v2_x0 - v2_w, v2_yA - 2]) square([v2_x1 - v2_x0 + 2 * v2_w, 1]);
    for (x = [v2_x0 - v2_w + 1.5, v2_x1 + v2_w - 1.5]) translate([x, v2_yI + v2_w - 1.5]) circle(1.5);
  }
}
// Slider in installed position. Prismatic in z throughout -> lies flat when printed, no supports.
module schieber(lage = 0) {
  z0 = z_pcb_top + v2_hebel_z[0]; h = v2_hebel_z[1] - v2_hebel_z[0];
  yp = v2_yI - 0.15 - v2_plat[1];              // rear face of the retaining plate
  translate([v2_sw_x + lage, 0, z0]) {
    translate([-v2_plat[0] / 2, yp, 0]) cube([v2_plat[0], v2_plat[1], h]);                          // retaining plate on the inside of the front wall
    hull() {                                                                                        // grip through the slot, rounded on the outside
      translate([-v2_stiel[0] / 2, yp, 0]) cube([v2_stiel[0], v2_plat[1] + 0.15 + v2_w + 1.4, v2_stiel[1]]);
      translate([0, yp + v2_plat[1] + 0.15 + v2_w + 2.4, 0]) scale([v2_stiel[0] / 2.4, 1, 1]) cylinder(d = 2.4, h = v2_stiel[1], $fn = 32);
    }
    for (sx = [-1, 1]) translate([sx * (v2_hebel_b / 2 + 0.2 + 0.6) - 0.6, B + 1.6, 0])              // fork around the lever
      cube([1.2, yp - (B + 1.6) + 0.01, h]);
  }
}
module schieber_druck() { translate([-v2_sw_x, -(B + 1.6), -(z_pcb_top + v2_hebel_z[0])]) schieber(0); }
// Push button in installed position: rests on the plunger of the button inside, protrudes 2 mm from the extension
module knopf() {
  yt = v2_yA + v2_taster_vor;                  // plunger tip
  yf = v2_yI - 0.8;                            // front edge of the collar (0.8 mm gap to the front wall)
  translate([v2_ta_x, 0, z_pcb_top + v2_ta_z]) rotate([-90, 0, 0]) {
    translate([0, 0, yt + 0.1]) cylinder(d = 7.0, h = yf - yt - 0.1, $fn = 48);                    // collar (presses on the plunger)
    translate([0, 0, yf - 0.01]) cylinder(d = 5.0, h = 0.8 + v2_w + 2.0, $fn = 48);                // pin through the wall, 2 mm protrusion
  }
}
module knopf_druck() { translate([0, 0, -(v2_yA + v2_taster_vor + 0.1)]) rotate([90, 0, 0]) translate([-v2_ta_x, 0, -(z_pcb_top + v2_ta_z)]) knopf(); }

if (teil == "deckel_flach_v2") druck_lage(H_flach) deckel_flach_v2();
if (teil == "boden_v2")        boden_v2();
if (teil == "schieber")        schieber_druck();
if (teil == "knopf")           knopf_druck();
if (teil == "einbau_deckel_v2")   deckel_flach_v2();
if (teil == "einbau_schieber")    schieber(-v2_weg / 2);
if (teil == "einbau_knopf")       knopf();
if (teil == "pruef_v2")           intersection() { union() { schieber(-v2_weg / 2); schieber(v2_weg / 2); knopf(); boden_v2(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } deckel_flach_v2(); }
if (teil == "boden")               base(tabs, mauern);
if (teil == "deckel_flach")        druck_lage(H_flach) deckel_flach();
if (teil == "deckel_luefter")      druck_lage(H_luefter) deckel_luefter();
if (teil == "lichtleiter_flach")   light_pipe(H_flach + top_t - 1.1);
if (teil == "lichtleiter_luefter") light_pipe(H_luefter + top_t - 1.1);
if (teil == "stopfen")             stopfen_druck(stopfen_m, stopfen_h);

// ---- Wall-socket frame (mounting without drilling): base without mounting tabs + flat frame plate extending upwards ----
st_loch      = 72.5;   // square opening: metal ring of the wall socket (standard grid 71 mm) + 0.75 mm clearance per side
st_abdeckung = 80.2;   // outer size of the cover with frame, measured (Gira)
st_kanal_b   = 9.5;    // clear width of the cable tunnel (two cables up to approx. 4.5 mm side by side)
st_kanal_h   = 8.8;    // clear height of the cable tunnel (10 mm outside: largely fills the gap between cover and hood,
                       // but stays below the lever of the slide switch; 0 = open channel without roof)
st_spalt     = st_kanal_b + 3;   // strip between cover frame and enclosure (tunnel + walls + clearance)
st_dicke     = 2;      // plate thickness
st_kabel     = [B / 2, 14];   // cable passage under the cover frame: centre x (from the left board edge), width; [] = no channel
                       // centred on the wall socket: the top tunnel therefore reaches to the centre of the socket
st_seite_h   = 8.0;    // side channel: the tunnel runs around the corner and down the left side to the bottom edge; clear height there.
                       // Roof outside 9.2 mm -> stays below the plugs of XT60 and DC socket (board top side at 9.6 mm). 0 = tunnel ends at the top left
if (teil == "boden_steckdose") { base([], mauern); steckdosen_rahmen(st_loch, st_abdeckung, st_spalt, st_dicke, kabel = st_kabel, tunnel_h = st_kanal_h, seite_h = st_seite_h); }
if (teil == "alles") { base(tabs, mauern); translate([0, 0, 0]) %deckel_flach(); color("orange") stopfen(stopfen_m, stopfen_h); translate([120, 0, 0]) deckel_luefter(); }
// --- preview and checks only ---
if (teil == "einbau_deckel")  deckel_flach();
if (teil == "einbau_stopfen") stopfen(stopfen_m, stopfen_h);
if (teil == "platine")        translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R);
if (teil == "pruef_boden_deckel")  intersection() { base(tabs, mauern); deckel_flach(); }
if (teil == "pruef_boden_luefter") intersection() { base(tabs, mauern); deckel_luefter(); }
if (teil == "pruef_stopfen")       intersection() { stopfen(stopfen_m, stopfen_h); union() { base(tabs, mauern); deckel_flach(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } }
if (teil == "pruef_steckdose_deckel") intersection() { union() { base([], mauern); steckdosen_rahmen(st_loch, st_abdeckung, st_spalt, st_dicke, kabel = st_kabel, tunnel_h = st_kanal_h, seite_h = st_seite_h); } deckel_flach(); }
if (teil == "pruef_boden_platine") intersection() { base(tabs, mauern); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, B, B, R); }
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); }
// Envelope bodies of the parts that reach into or through the wall - for checks only.
// Lateral sizes with upper tolerance, heights at NOMINAL size (the lid supports must just clear them at nominal size).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module stecker_() {
  xt = p24 ? -2.65 : -1.59;  dc = p24 ? -2.65 : -1.40;      // front face beyond the board edge
  q_(xt - 0.1, xt + 18.2, 77.11, 92.91, 0, 8.4);            // XT60 J1
  q_(dc - 0.1, dc + 14.41, 66.99, 76.19, 0, 11.01);         // DC socket J2
  q_(29.74, 39.44, 89.37, 96.67, 0, 5.0);                   // slide switch SW1 with lever
  q_(40.59, 50.30, 87.50, 98.01, 0, 7.5);                   // button SW2
  q_(51.50, 59.31, 89.48, 95.34, 0, 8.5);                   // IR receiver U16
  q_(2.41, 67.44, 1.16, 9.51, 0, 10.2);                     // output terminal blocks J12-J15
}
if (teil == "pruef_stecker")       intersection() { union() { base(tabs, mauern); deckel_flach(); } stecker_(); }
if (teil == "pruef_stecker_luefter") intersection() { union() { base(tabs, mauern); deckel_luefter(); } stecker_(); }
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_flach(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_ohne")  { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_flach(); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
