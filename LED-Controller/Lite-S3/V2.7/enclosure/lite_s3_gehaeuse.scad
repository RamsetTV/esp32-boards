// Enclosure for the LED-Controller Lite S3 V2.7
// teil = "boden" | "deckel_flach" | "deckel_luefter" | "stopfen" | "lichtleiter_flach" | "lichtleiter_luefter" | "alles"
// (boden = base, deckel_flach = flat lid, deckel_luefter = fan lid, stopfen = blanking plug for the J11 cutout,
//  lichtleiter = light pipe, alles = overview, not for printing)
// Usage: openscad -o lite_s3_boden.stl -D "teil=\"boden\"" lite_s3_gehaeuse.scad
// Further values of teil for previews and checks are listed at the end of the file.
//
// The board has the outline, the mounting holes and - apart from the ESP32 area - the connector positions of the Lite V2.5
// (same footprint coordinates for J1, J2, J8 .. J15, JP3, F1, F3 .. F6, SW1, SW2, U16 and the LEDs). The enclosure therefore uses
// the Lite V2.5 openings and adds what is new on the Lite S3:
//  - right wall: USB-C socket J3 (flush with the outer wall face, shallow recess for the plug overmould) and RESET button SW3,
//  - fuse F2 for the DC socket at the left board edge (inside, no opening; reachable with the lid removed like F1, F3 .. F6),
//  - soldered ESP32-S3-WROOM-1 module (3.1 mm high) instead of the plug-in DevKit,
//  - 12 V fan supply on J10 (fan lid unchanged).
// Jumper JP3 (fan mode) is set before the lid is fitted: no lid opening and no shaft above JP3 (the board carries the text
// "Set JP3 before lid"). A shaft would overlap the microphone module and the fan frame.
// Wall mounting: outputs facing DOWN -> air enters at the bottom / sides and leaves at the top.
include <gehaeuse_lib.scad>
include <lite_s3_bauteile.scad>

// ---- Corner top right: smaller radius (board outline: 1.016 mm = 40 mil), the other three corners keep R ----
// This block overrides the library modules cavity2d() and outer2d(). It depends on these two module names in gehaeuse_lib.scad;
// gehaeuse_lib.scad itself stays unchanged. If the library renames them, the override has no effect and the check "pruef_platine" is no longer empty.
// The ESP32-S3-WROOM-1 body (18 x 25.5 mm) would otherwise overhang the rounded corner by 0.30 mm (nominal).
// Redefinition of the library modules (the shared library stays unchanged): corner radii [bottom left, bottom right, top right, top left]
R_tr = 1.016;
function radien(zus = 0) = [R + zus, R + zus, R_tr + zus, R + zus];
module rsq4(x0, y0, x1, y1, rr) {
  hull() {
    translate([x0 + rr[0], y0 + rr[0]]) circle(rr[0]);
    translate([x1 - rr[1], y0 + rr[1]]) circle(rr[1]);
    translate([x1 - rr[2], y1 - rr[2]]) circle(rr[2]);
    translate([x0 + rr[3], y1 - rr[3]]) circle(rr[3]);
  }
}
module cavity2d() { rsq4(-c, -c, BX + c, BY + c, radien(c)); }
module outer2d()  { rsq4(-c - t, -c - t, BX + c + t, BY + c + t, radien(c + t)); }

teil = "alles";

// ---- Heights (datasheet values, see lite_s3_bauteile.scad) ----
H_flach   = 25;    // inner height above the board: tallest parts = fuse holders XF-506P with a mini blade fuse, worst case 21.0 mm
                   // (holder 8.70 mm per XFCN drawing, fuse 16.3 mm seated 4.0 mm deep) -> 4.0 mm clearance (fan: 4.0 mm)
fan       = 40;    // fan 40 x 40 x 10 mm, 12 V (J10 supplies 12 V), 4-pin PWM or 3-pin (JP3)
fan_h     = 10;
H_luefter = H_flach + fan_h;
fan_c     = [34, 64.5];   // fan above the power section (Q1/Q2, F1, shunt, electrolytic capacitors)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// ---- Connectors at the walls ----
// XT60PW-M (J1) and DC-005K-5A-2.0 (J2): front face 2.65 mm beyond the board edge = 0.15 mm behind the outer wall face.
// USB-C J3 HX TYPE-C 16P L10.0: centre y = 48.26, metal shell 8.94 mm wide, top 3.31 mm above the board,
//   front 5.27 mm before the front pegs (x = 91.43) -> x = 96.71 = 0.07 mm behind the outer wall face (96.78).
// RESET button SW3 B3F-3152 (right angle) at y = 60.96: same footprint and offset as SW2 at the top wall, plunger 4.03 mm beyond
//   the board edge = 1.23 mm beyond the outer wall face, body 9.71 mm wide (outline of the footprint).
usb_y    = 48.26;
usb_oeff = [43.41, 53.11];        // shell 43.79 .. 52.73 + 0.38 mm per side
h_usb    = 3.7;                   // shell top 3.31 + 0.39
sw3_oeff = [55.7, 66.2];          // body 56.105 .. 65.815 + 0.4 mm per side
h_sw3    = 9.0;                   // as the SW1 / SW2 / U16 cutout of the top wall (button body 7.5 mm)

openings = [
  ["L", 76.7, 93.3,  9.5],        // XT60 (J1)
  ["L", 66.6, 76.7, 12.0],        // DC socket 5.5/2.1 (J2)
  ["B",  2.0, 68.2, 11.0],        // 4 output terminal blocks (J12 .. J15)
  ["T", 28.7, 60.3,  9.0],        // LED switch (SW1), button / BOOT (SW2), IR receiver (U16)
  ["R",  7.0, 24.0, 16.0],        // sensor cable (J11)
  ["R", usb_oeff[0], usb_oeff[1], h_usb],   // USB-C (J3)
  ["R", sw3_oeff[0], sw3_oeff[1], h_sw3],   // RESET (SW3)
];

// Base walls: [side, from, to, top edge relative to the board top side, special form]
mauern = [
  ["L", 66.6, 93.3, -0.3],                  // XT60 + DC socket
  ["B",  2.0, 68.2, -0.3],                  // output terminal blocks
  ["T", 28.7, 60.3, -0.3],                  // switch, button, IR receiver
  ["R",  7.0, 24.0, -0.3, "stopfen"],       // J11, can be closed with the blanking plug
  ["R", usb_oeff[0], usb_oeff[1], -0.3],    // USB-C
  ["R", sw3_oeff[0], sw3_oeff[1], -0.3],    // RESET
];
stopfen_m = mauern[3];  stopfen_h = 16.0;

// Recess around the USB-C cutout on the outer wall face: the plug overmould (USB-C specification: up to 12.35 x 6.5 mm, axis
// 1.63 mm above the board) would otherwise meet the wall 0.07 mm before the plug is fully inserted.
usb_achse = 1.63;
usb_mulde = [13.15, 7.3, 0.5];    // width, height, depth; corner radius 1.0 (a square 12.35 x 6.5 box still fits)
module usb_mulde_() {
  translate([BX + c + t - usb_mulde[2], usb_y, z_pcb_top + usb_achse]) rotate([0, 90, 0])
    linear_extrude(usb_mulde[2] + 1) offset(r = 1.0) offset(delta = -1.0) square([usb_mulde[1], usb_mulde[0]], center = true);
}

// Supports from the lid onto the connectors: ribs across the wall, joined to the wall.
// XT60PW-M: centre y = 85.01, top face 8.4 +-0.3 mm. DC-005K-5A-2.0: axis y = 71.59, top face 11.0 +-0.2 mm.
// USB-C: one rib above the shell (top 3.31 mm), 6.2 mm deep; inside the cutout it is trimmed back to 0.4 mm behind the board edge.
halter = concat(rippen("L", 85.01, [-4.0, 4.0], halter_wand, 6.0, 8.4 + 0.2),
                rippen("L", 71.59, [-2.4, 2.4], halter_wand, 6.0, 11.01 + halter_luft),
                rippen("R", usb_y, [0], halter_wand, 6.2, 3.31 + halter_luft));

// Lid holes: screwdriver holes above the terminal screws, holes above the 7 LEDs, sound opening above the microphone module
term_screws = [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77]) [x, 5.33, 4.6]];
// LED1, LED2, LED4, LED8 .. LED11 (component positions of the layout)
leds = [[19.431, 91.694, 2.6], [10.922, 62.738, 2.6], [45.466, 38.862, 2.6],
        [6.858, 20.32, 2.6], [23.368, 20.32, 2.6], [39.878, 20.32, 2.6], [56.388, 20.32, 2.6]];
// Sound opening: 7 holes d 1.5, six of them on a circle of radius 2.3 (bars of 0.80 mm). Centre between J8 and J9.
mic_x = 55.118;  mic_y = 76.2;
mic  = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), mic_y + 2.3 * sin(a), 1.5], [mic_x, mic_y, 1.5]];
// Fan lid: the holes stay right of the fan frame, whose wall ends at x = 55.65 (0.5 mm clear at x = 59.2).
mic_luefter_x = 59.2;
mic_luefter = [for (a = [0 : 60 : 300]) [mic_luefter_x + 2.3 * cos(a), mic_y + 2.3 * sin(a), 1.5], [mic_luefter_x, mic_y, 1.5]];

// J11 (pin header bottom right): pin 1 at y = 8.89, header and plug reach to y = 7.62, the screw boss (89.66 / 4.32, d 6) to 7.32.
// The boss is flattened by 0.5 mm on this side (-> 0.80 mm clearance); 1.15 mm of wall remains around the core hole.
module j11_frei() { translate([88.5, 6.82, z_pcb_top - 0.01]) cube([3.4, 3.6, 17.5]); }

wall_slots = [
  ["T",  3,   26,   6, 22], ["T", 63, 91, 6, 22],   // top: exhaust air
  ["R", 28,   41,   3, 20],                         // right, below the USB-C cutout
  ["R", 68.5, 90.5, 3, 20],                         // right, beside the ESP32 module
  ["L",  5,   60,   3, 20],                         // left
  ["B", 71,   91,   2, 10],                         // bottom: intake air
];
label = [];

module boden() { difference() { base(tabs, mauern); usb_mulde_(); } }

module deckel_flach() {
  difference() {
    hood(H_flach, openings, concat(term_screws, leds, mic),
         lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
         wall_slots = wall_slots, label = label, halter = halter);
    j11_frei();
    usb_mulde_();
  }
}

module deckel_luefter() {
  Ht = z_pcb_top + H_luefter + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  difference() {
    hood(H_luefter, openings, concat(term_screws, leds, mic_luefter, fan_holes),
         lid_slots = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // fan grille, centre
                      [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // left (corners stay solid
                      [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12],   //  for the fan screws)
                      [57, 40, 68, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
         wall_slots = wall_slots, label = label, halter = halter)
      // fan frame hangs from the lid into the enclosure
      translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
        difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
    j11_frei();
    usb_mulde_();
  }
}
// The fan itself in its installed position (checks and previews only)
module luefter_() { translate([fan_c[0] - fan / 2, fan_c[1] - fan / 2, z_pcb_top + H_luefter - fan_h]) cube([fan, fan, fan_h]); }

if (teil == "boden")               boden();
if (teil == "deckel_flach")        druck_lage(H_flach) deckel_flach();
if (teil == "deckel_luefter")      druck_lage(H_luefter) deckel_luefter();
if (teil == "stopfen")             stopfen_druck(stopfen_m, stopfen_h);
if (teil == "lichtleiter_flach")   light_pipe(H_flach + top_t - 1.1);
if (teil == "lichtleiter_luefter") light_pipe(H_luefter + top_t - 1.1);
if (teil == "alles") { boden(); %deckel_flach(); color("orange") stopfen(stopfen_m, stopfen_h); translate([120, 0, 0]) deckel_luefter(); }

// --- previews and checks only ---
// Board with its four mounting holes (d 3.2 mm, copper ring d 6.0 mm in the layout; same positions as MH)
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) difference() { rsq4(0, 0, BX, BY, radien(0)); for (m = MH) translate(m) circle(d = 3.2); } }
// Mating parts outside the walls (nominal sizes): USB-C plug overmould 12.35 x 6.5 mm (maximum per USB-C specification),
// starting at the socket front; pressed RESET plunger (travel 0.25 mm, B3F) needs no room inside the wall.
module stecker_aussen_() {
  translate([96.706, usb_y - 12.35 / 2, z_pcb_top + usb_achse - 6.5 / 2]) cube([12, 12.35, 6.5]);
}
if (teil == "einbau_boden")         boden();
if (teil == "einbau_deckel_flach")  deckel_flach();
if (teil == "einbau_deckel_luefter") deckel_luefter();
if (teil == "einbau_stopfen")       stopfen(stopfen_m, stopfen_h);
if (teil == "einbau_luefter")       luefter_();
if (teil == "platine")              platine_();
if (teil == "bauteile")             bauteile();
if (teil == "pruef_boden_deckel")   intersection() { boden(); deckel_flach(); }
if (teil == "pruef_boden_luefter")  intersection() { boden(); deckel_luefter(); }
if (teil == "pruef_bauteile_flach")   intersection() { bauteile(); union() { boden(); deckel_flach(); } }
if (teil == "pruef_bauteile_luefter") intersection() { bauteile(); union() { boden(); deckel_luefter(); luefter_(); } }
if (teil == "pruef_platine")        intersection() { translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t - 0.02) rsq4(0, 0, BX, BY, radien(0)); union() { boden(); deckel_flach(); deckel_luefter(); } }
if (teil == "pruef_stopfen")        intersection() { stopfen(stopfen_m, stopfen_h); union() { boden(); deckel_flach(); deckel_luefter(); platine_(); bauteile(); } }
if (teil == "pruef_stecker")        intersection() { stecker_aussen_(); union() { boden(); deckel_flach(); deckel_luefter(); } }
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) boden(); color("SeaGreen") platine_(); color("Goldenrod") bauteile(); color([0.72, 0.73, 0.76]) deckel_flach(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) boden(); color("SeaGreen") platine_(); color("Goldenrod") bauteile(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
