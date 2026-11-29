// Enclosure for the IR-RF-Controller
// teil = "boden" | "deckel" | "deckel_v2" | "led_huelse" | "boden_v21" | "deckel_v21" | "stoessel" | "lichtleiter" | "stopfen" | "alles"
// (boden = base, deckel = hood, led_huelse = LED spacer sleeve, stoessel = button plunger, lichtleiter = light pipe,
//  stopfen = blanking plug, alles = everything / preview)
// Usage: openscad -o irrf_boden_v21.stl -D "teil=\"boden_v21\"" irrf_gehaeuse.scad
// Further values of teil for preview and checks are listed at the end of the file.
// Board V1.x: "boden" + "deckel".  Board V2.0 (never built): "deckel_v2" + "led_huelse".
// Board V2.1 .. V2.5: "boden_v21" + "deckel_v21" (IR receiver top left, all four IR LEDs horizontal in one row, no upright LED).
// As configured these parts match board V2.5: USB-C socket 10 mm long and jack socket PJ-3200 (collar 3.0 mm), both flush with the
// outer wall face; antenna sockets with a 17 mm threaded section, secured with a nut on the outside.
// Finger notch above the PUSH tab of DMX OUT, wall window for the horizontal IR LEDs (V1.x),
// base walls under all cutouts, blanking plug for the J4 cutout.
// Low heat (~1 W: ESP32, B0505S, AMS1117, relay coil) -> a few slots are sufficient.
// Antennas are outside (SMA) and the lid is plastic -> WLAN/BLE are not shielded.
include <gehaeuse_lib.scad>

teil = "alles";

// ---- Heights (datasheet values, verify on the real parts) ----
H = 29;           // inner height: Neutrik XLR flange (axis ~12 mm, flange 31 mm high -> ~27.5 mm)
xlr_axis = 12;    // XLR axis height above the board
sma_axis = 6.5;   // SMA axis height above the board, measured on a built V1.1 board (see below)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// Jack socket: [centre, hole diameter, axis height]. V1.x: the collar of the socket ends 2.6 mm behind the outer face -> hole sized for the plug grip.
// V2.1: socket 2.1 mm further out, its collar (5.0 mm diameter, 2.0 mm long) sits in the wall -> hole only 5.6 mm.
klinke     = [62.2, 6.5, 2.6];
klinke_v21 = [62.23, 5.6, 2.5];
// Antenna holes for V1.x: [centre, diameter, axis height]. The diameters (868 MHz 14.4 mm, 433 MHz 15.0 mm) leave
// clearance all round the antenna base.
sma868 = [71.1, 14.4, sma_axis];
sma433 = [82.8, 15.0, sma_axis];
// Board V2.5: Kinghelm KH-SMA-KWE17-G, threaded section 17 mm (1/4"-36, 6.35 mm diameter). The thread protrudes 9.1 mm from the wall and is
// secured against the wall on the outside with a nut (8 mm across flats) and a toothed washer. Hole 7.0 mm. Axis 6.5 mm above the board:
// measured on a built V1.1 board (top of the socket cube 9.6 mm, the cube is 6.2 mm high) and as in the datasheet (13 - 3.5 - 3.0).
// The same axis height applies to V1.x (sma_axis above); the large holes remain there because the nut of the
// antenna base sits inside the wall with the short sockets.
// Fourth element = shoulder: the block in the base is 1.0 mm wider than the hole on each side and reaches up to 0.2 mm below the axis
// -> full semicircular recess in the base, semicircle in the hood, horizontal joint at axis height.
sma868_v25 = [71.12, 7.0, 6.5, 1.0];
sma433_v25 = [82.80, 7.0, 6.5, 1.0];
fuge_luft = 0.2;   // vertical gap between base block and hood at the joint
// The jack hole is split in the same way. Left shoulder 1.0 mm; the right one extends to the block of the 868 MHz socket (1.59 mm) -
// with 1.0 mm a 0.6 mm thin, 9 mm long wall web would remain between the two slots in the hood. The base carries one continuous
// block with a step there: 2.3 mm high below the jack, 6.3 mm high below the antenna socket (above the board top side).
klinke_v25 = [klinke_v21[0], klinke_v21[1], klinke_v21[2],
              [1.0, (sma868_v25[0] - sma868_v25[1] / 2 - sma868_v25[3]) - (klinke_v21[0] + klinke_v21[1] / 2)]];

// USB-C J1: [from, to, top edge of the cutout, top edge of the base wall].
// Board V1.x .. V2.2 (TYPE-C-31-M-12): the socket ends 2.2 mm behind the outer wall face -> cutout sized for the plug with its overmould.
// Board V2.3 and later (HX TYPE-C 16P L10.0, 10 mm long): front face flush with the outer wall face -> cutout only as large as the
// metal shell (8.94 x 3.26 mm around y = 48.26), the base wall below it reaches up to the board.
usb_alt = [41.5, 55.0, 6.0, -2.2];
usb_v23 = [43.41, 53.11, 3.7, -0.2];

function oeffnungen(k, u = usb_alt, s8 = sma868, s4 = sma433) = [
  // Jack socket IR emitter (J7) + SMA 868 MHz (J6) + SMA 433 MHz (J5): three SEPARATE round holes,
  // each half in the base (cradle in the base wall) and half in the hood
  ["L", [k, s8, s4], 0, 0, "einzeln"],
  ["L", u[0], u[1], u[2]],               // USB-C (J1)
  ["B", 19.3, 24, xlr_axis, "round"],    // XLR DMX OUT (J10)
  ["B", 46.05, 24, xlr_axis, "round"],   // XLR DMX IN (J9)
  ["B", 65.0, 81.5, 11.0],               // relay terminal block (J8)
  ["T", 29.5, 57.8, 8.0],                // IR LEDs LED2/LED3, IR receiver (U5), IR LED LED4 (LEDs horizontal, pointing outwards)
  ["R", 10.5, 25.0, 16.0],               // cable of expansion header J4 (e.g. DS18B20)
];
openings = oeffnungen(klinke);

// Finger clearance above the PUSH tab of the XLR socket DMX OUT (J10): 18 mm wide, open at the top.
// The gap reaches 3.6 mm behind the inner wall face, so the lid is open above the tab and it can be pressed.
kerben = [["B", 19.3 - 9, 19.3 + 9, xlr_axis + 4, 3.6]];

// Base walls: [side, from, to, top edge relative to the board top side, special form]
wand_bis = -0.2;   // "at board level": 0.2 mm below it, so that a wall printed slightly too high does not lift an LED
// getrennt = true (board V2.5): the holes do not overlap -> each antenna socket gets its own cradle
function mauern_f(k, u = usb_alt, s8 = sma868, s4 = sma433, getrennt = false) = concat([
  // Antennas: wall up to the axis, with recesses = lower halves of the holes (the jack recess is cut as well where the holes overlap)
  getrennt ? ["L", s8[0] - s8[1] / 2 - s8[3], s8[0] + s8[1] / 2 + s8[3], s8[2] - fuge_luft, ["rund", [s8]]]
           // V1.x: starts exactly at the hole edge. A wall starting before it would leave a 0.3 mm thin free-standing
           // sliver above the jack hole beside the recess.
           : ["L", s8[0] - s8[1] / 2, 90.3, s8[2], ["rund", [k, s8, s4]]],
  ["L", u[0], u[1], u[3]],                                             // USB-C (lower up to V2.2: the plug grip reaches below the board)
  ["B", 7.3, 31.3, xlr_axis - 7, ["rund", 19.3, 24.6, xlr_axis]],      // XLR DMX OUT: recess
  ["B", 34.05, 58.05, xlr_axis - 7, ["rund", 46.05, 24.6, xlr_axis]],  // XLR DMX IN: recess
  ["B", 65.0, 81.5, -0.3],                                             // relay terminal block
  ["T", 29.5, 57.8, wand_bis],                                         // IR LEDs + IR receiver: ends level with the board top side
  ["R", 10.5, 25.0, -0.3, "stopfen"],                                  // J4, can be closed with the blanking plug
  // Jack: cradle up to the axis (appended last so that entries 5 and 6 keep their index). With shoulder (fourth element, board V2.5):
  // block up to 0.2 mm below the axis, on the right extending into the block of the 868 MHz socket (2 x clearance + 0.1 mm overlap).
  (getrennt && len(k) > 3)
    ? ["L", k[0] - k[1] / 2 - schulter_l(k), k[0] + k[1] / 2 + schulter_r(k) + 2 * sp + 0.1, k[2] - fuge_luft, ["rund", [k]]]
    : ["L", k[0] - k[1] / 2, k[0] + k[1] / 2, k[2], ["rund", getrennt ? [k] : [k, s8]]],
], getrennt ? [["L", s4[0] - s4[1] / 2 - s4[3], s4[0] + s4[1] / 2 + s4[3], s4[2] - fuge_luft, ["rund", [s4]]]] : []);
mauern = mauern_f(klinke);
stopfen_m = mauern[6];  stopfen_h = 16.0;

// ---- Supports from the lid onto the connectors ----
// The lid touches the connectors from above so that insertion and lever forces are taken by the enclosure;
// the DMX sockets are pushed inwards at the top during insertion -> additionally a stop BEHIND each socket.
// Neutrik socket dimensions are scaled from the dimension sheets (vector drawings, approx. +-0.2 mm) - VERIFY ON THE BOARD BEFORE PRINTING:
//   DMX OUT J10 = NC3FAH1 (with PUSH tab): axis x = 19.05, 12.5 mm above the board. The flange front face is 4.89 mm BEHIND the
//       board edge (pin 1 at y = 17.59, per dimension sheet 12.7 mm behind the flange). Curved roof, apex 24.9 mm above the
//       board, from y = 8.8 to the rear face at y = 24.39; rear face of the roof 18.5 .. 24.9 mm high.
//   DMX IN J9 = NC3MAAH: axis x = 46.23. Flange front face at the board edge (pins at y = 17.78 = 17.78 mm behind the flange).
//       Round body d 22 up to y = 11.76, on top a 6.9 mm wide block with its top face 23.8 mm above the board (y 6.25 .. 11.76);
//       behind it only the low contact carrier (up to 14.6 mm high).
xlr_luft   = 0.3;                 // clearance of the DMX supports upwards and to the rear (larger because the dimensions are scaled from drawings)
xlr_f      = [19.05, 4.89];       // DMX OUT: axis x, flange front face y
xlr_f_dach = 24.9;  xlr_f_tief = 19.5;
xlr_m      = [46.23, 0.0];        // DMX IN
xlr_m_dach = 23.8;  xlr_m_tief = 11.76;
xlr_anschlag = 19.0;              // bottom edge of the stop plate behind the socket (above the board)
xlr_platte   = 4.2;               // thickness of the stop plate: it hangs 10 mm free from the lid and must take the insertion force.
                                  // For this reason the lid ventilation slots start at y = 29.5; otherwise they would notch the root of the plate.
// USB-C J1 (left, centre y = 48.26): metal shell 3.26 mm high, x -0.65 .. 6.70. Jack socket J7 PJ-320A (axis y = 62.23): body 5.0 mm high,
// V1.x x 1.82 .. 14.02, V2.1 x -0.28 .. 11.92; from V2.4 PJ-3200: body 11 x 6 x 5 mm, x 0.20 .. 11.20 -> the rib from x = 2.4 to 8.4 fits all of them.
halter = concat(
  // DMX OUT: lengthwise rib on the roof apex (starts behind flange and PUSH gap) + stop plate behind the rear face
  rippen("B", xlr_f[0], [0], xlr_f[1] + 4.7, xlr_f[1] + xlr_f_tief + xlr_luft + 0.1, xlr_f_dach + xlr_luft),
  [["B", xlr_f[0] - 6.0, xlr_f[0] + 6.0, xlr_f[1] + xlr_f_tief + xlr_luft, xlr_f[1] + xlr_f_tief + xlr_luft + xlr_platte, xlr_anschlag]],
  // DMX IN: lengthwise rib on the top block + stop plate behind the body
  rippen("B", xlr_m[0], [0], xlr_m[1] + 6.6, xlr_m[1] + xlr_m_tief + xlr_luft + 0.1, xlr_m_dach + xlr_luft),
  [["B", xlr_m[0] - 6.0, xlr_m[0] + 6.0, xlr_m[1] + xlr_m_tief + xlr_luft, xlr_m[1] + xlr_m_tief + xlr_luft + xlr_platte, xlr_anschlag]],
  // USB-C: one rib, joined to the wall above the cutout (inside the cutout it is trimmed back to x = 0.4)
  rippen("L", 48.26, [0], halter_wand, 6.2, 3.26 + halter_luft),
  // Jack: rib on the socket body, joined to the wall above 7 mm
  rippen("L", 62.23, [0], 2.4, 8.4, 5.0 + halter_luft),
  rippen("L", 62.23, [0], halter_wand, 8.4, 7.0));

// Board V2.3 and later: the USB-C rib sits directly behind the wall (the plug stays outside), top of the socket 3.31 mm
halter_v21 = [for (i = [0 : len(halter) - 1]) i == 4 ? rippen("L", 48.26, [0], halter_wand, 6.2, 3.31 + halter_luft)[0] : halter[i]];
// Recess on the outside around the jack hole: only for boards V2.1 .. V2.3 (PJ-320A, collar 2.0 mm, ending 0.6 mm inside the wall).
// From V2.4 the PJ-3200 is fitted; its 3.0 mm collar ends flush with the outer wall face -> depth 0 = no recess.
// [diameter, depth]; for V2.1 .. V2.3 use [9.5, 0.6].
mulde = [9.5, 0.0];
module mulde_klinke() {
  if (mulde[1] > 0) translate([-c - t - 0.01, klinke_v21[0], z_pcb_top + klinke_v21[2]]) rotate([0, 90, 0]) cylinder(d = mulde[0], h = mulde[1] + 0.01, $fn = 96);
}
module boden_v21() { difference() { base(tabs, mauern_v21); mulde_klinke(); } }

holes = [
  [20.2, 57.15, 2.6], [31.35, 40.85, 2.0], [31.35, 43.25, 2.0],  // LEDs PWR / S1 / S2
  [68.07, 5.08, 4.6], [73.15, 5.08, 4.6], [78.23, 5.08, 4.6],    // relay terminal screws
  [39.37, 75.7, 5.4],                                             // button (plunger)
];

// ---- Board V2.0: third IR LED LED7 (TSAL6400) is UPRIGHT and emits upwards through the lid ----
// TSAL6400 datasheet: body 5.0 mm, collar 5.8 mm, package 8.7 mm high, total length 35.1 mm -> leads 26.4 mm.
// The LED sits on a printed spacer sleeve: the collar rests on top, the dome ends 0.8 mm below the outer
// lid face (a chamfer in the hole clears the beam). Lead length needed: 21.5 + 1.6 board + 1 = 24.1 mm.
led7      = [50.8, 78.7];   // centre per layout V2.0 (2000 / 3100 mil)
led7_h    = 21.5;           // sleeve length = height of the LED collar above the board
led7_loch = 5.6;            // hole in the lid: LED body 5.0 mm + clearance

module deckel(v2 = false) {
  hood(H, openings, v2 ? concat(holes, [[led7[0], led7[1], led7_loch]]) : holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 30, 88, 4, 22], ["B", 84, 91, 2, 10]],
       label = [], kerben = kerben, halter = halter)   /* no label on the lid */ {
    union() {}                                  // no additions
    // V2.0: 45 degree chamfer on the outside of the LED7 hole (1 mm deep) so that the lid does not clip the beam
    if (v2) translate([led7[0], led7[1], z_pcb_top + H + top_t - 1.0]) cylinder(d1 = led7_loch, d2 = led7_loch + 2.2, h = 1.1);
  }
}

// ---- Board V2.1: IR receiver U5 sits top left above the 433 MHz module (centre 720 mil = 18.3 mm) ----
// The four IR LEDs are in one row from 29.5 to 58.0 mm.
tsop_v21     = [14.3, 22.3];                                              // wall window for the receiver (body 6 mm + 1 mm clearance per side)
// Each horizontal IR LED has its own hole, half in the base and half in the hood: a cradle in the base wall
// below, and above it a slot with a round top that is open downwards (the hood is fitted from
// above over the soldered LEDs). Positions per layout V2.1: LED7, LED2, LED3, LED4 at x = 33.02 / 40.13 / 47.24 / 54.36 mm.
// A horizontal 5 mm LED rests with its collar (5.8 mm) on the board -> axis at least 2.9 mm above the board.
led_v21   = [33.02, 40.13, 47.24, 54.36];
led_d     = 6.0;    // hole: body 5.0 mm + 0.5 mm clearance all round; a 1.1 mm web remains between two holes
led_achse = 3.1;    // hole centre above the board (LED axis 2.9 to 3.5 mm) -> the cradle starts 0.1 mm above the board top side
function ohne_fenster(liste) = [for (i = [0 : len(liste) - 1]) if (i != 5) liste[i]];   // entry 5 = large IR window / its base wall
openings_v21 = concat(ohne_fenster(oeffnungen(klinke_v25, usb_v23, sma868_v25, sma433_v25)), [for (x = led_v21) ["T", x, led_d, led_achse, "round"]], [["T", tsop_v21[0], tsop_v21[1], 8.0]]);
mauern_v21   = concat(ohne_fenster(mauern_f(klinke_v25, usb_v23, sma868_v25, sma433_v25, true)), [for (x = led_v21) ["T", x - led_d / 2, x + led_d / 2, led_achse, ["rund", x, led_d, led_achse]]],
                      [["T", tsop_v21[0], tsop_v21[1], wand_bis]]);

module deckel_v21() {
  hood(H, openings_v21, holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 30, 88, 4, 22], ["B", 84, 91, 2, 10]],
       label = [], kerben = kerben, halter = halter_v21) {
    union() {}                                  // no additions
    mulde_klinke();                             // recess around the jack (only V2.1 .. V2.3, see mulde)
  }
}

// Spacer sleeve for LED7 (V2.0): stands on the board around the two leads, the LED rests on top with its collar.
// The bore is wider over the bottom 1.2 mm (room for solder on the board top side). Print upright.
module led_huelse() {
  difference() {
    cylinder(d = 6.6, h = led7_h, $fn = 64);
    translate([0, 0, -0.1]) cylinder(d = 4.0, h = led7_h + 0.2, $fn = 48);
    translate([0, 0, -0.01]) cylinder(d = 4.8, h = 1.2, $fn = 48);
  }
}

// Button plunger: rests on SW1 (1.5 mm high), protrudes 1.5 mm from the lid
module stoessel() {
  L = H + top_t - 1.5 + 1.5;
  cylinder(d = 5.0, h = L);
  translate([0, 0, L - 1.5 - top_t - 1.5 - 0.3]) cylinder(d = 9, h = 1.5);
}

if (teil == "boden")       base(tabs, mauern);
if (teil == "deckel")      druck_lage(H) deckel();
if (teil == "deckel_v2")   druck_lage(H) deckel(true);
if (teil == "led_huelse")  led_huelse();
if (teil == "boden_v21")   boden_v21();
if (teil == "deckel_v21")  druck_lage(H) deckel_v21();
if (teil == "einbau_deckel_v21") deckel_v21();
if (teil == "pruef_v21")   intersection() { boden_v21(); deckel_v21(); }
if (teil == "ansicht_v21") { color([0.30, 0.45, 0.70]) boden_v21(); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_v21(); }
if (teil == "ansicht_v21_offen") { color([0.30, 0.45, 0.70]) boden_v21(); color("SeaGreen") platine_(); }
if (teil == "stoessel")    stoessel();
if (teil == "lichtleiter") light_pipe(H + top_t - 1.1);
if (teil == "stopfen")     stopfen_druck(stopfen_m, stopfen_h);
if (teil == "alles") { base(tabs, mauern); %deckel(); color("orange") stopfen(stopfen_m, stopfen_h); }
// --- preview and checks only ---
if (teil == "einbau_deckel")  deckel();
if (teil == "einbau_deckel_v2") deckel(true);
if (teil == "einbau_led7")    translate([led7[0], led7[1], z_pcb_top]) { led_huelse(); translate([0, 0, led7_h]) { cylinder(d = 5.8, h = 1.0); cylinder(d = 5.0, h = 8.7 - 2.49); translate([0, 0, 8.7 - 2.49]) sphere(r = 2.49, $fn = 48); } }
if (teil == "pruef_led7")     intersection() { deckel(true); translate([led7[0], led7[1], z_pcb_top]) { led_huelse(); translate([0, 0, led7_h]) { cylinder(d = 5.8, h = 1.0); cylinder(d = 5.0, h = 8.7 - 2.49); translate([0, 0, 8.7 - 2.49]) sphere(r = 2.49, $fn = 48); } } }
if (teil == "einbau_stopfen") stopfen(stopfen_m, stopfen_h);
if (teil == "platine")        translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R);
if (teil == "pruef_boden_deckel")  intersection() { base(tabs, mauern); deckel(); }
if (teil == "pruef_stopfen")       intersection() { stopfen(stopfen_m, stopfen_h); union() { base(tabs, mauern); deckel(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } }
if (teil == "pruef_boden_platine") intersection() { base(tabs, mauern); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, B, B, R); }
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); }
// Envelope bodies of the connectors per dimension sheet (nominal size) - for checks and preview only
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module xlr_f_() {      // NC3FAH1 (DMX OUT)
  translate([xlr_f[0], 0, z_pcb_top + 12.5]) rotate([-90, 0, 0]) {
    translate([0, 0, xlr_f[1] - 2.7]) cylinder(d = 21.8, h = 2.71, $fn = 96);             // nose in front of the flange
    translate([0, 0, xlr_f[1]]) cylinder(d = 21.9, h = 17.5, $fn = 96);                   // round body
    intersection() {                                                                       // curved roof up to the rear face
      translate([0, 0, xlr_f[1] + 3.9]) cylinder(r = 12.4, h = xlr_f_tief - 3.9, $fn = 120);
      translate([-6.2, -13, 0]) cube([12.4, 13 - 6.0, 60]);
    }
  }
  q_(xlr_f[0] - 12.5, xlr_f[0] + 12.8, xlr_f[1], xlr_f[1] + 4.5, 0, 12.5 + 10.9);         // flange (without the two ears)
  q_(xlr_f[0] - 5.0, xlr_f[0] + 5.0, xlr_f[1] - 6.8, xlr_f[1] - 6.1, 22.6, 29.1);         // PUSH lever: tab in front of the socket
  q_(xlr_f[0] - 5.0, xlr_f[0] + 5.0, xlr_f[1] - 6.8, xlr_f[1], 22.4, 23.3);               //             arm up to the flange
}
module xlr_m_() {      // NC3MAAH (DMX IN)
  translate([xlr_m[0], 0, z_pcb_top + 12.5]) rotate([-90, 0, 0]) translate([0, 0, xlr_m[1] - 2.7]) cylinder(d = 22.0, h = 2.7 + xlr_m_tief, $fn = 96);
  q_(xlr_m[0] - 3.43, xlr_m[0] + 3.43, xlr_m[1] + 6.25, xlr_m[1] + xlr_m_tief, 12.5, xlr_m_dach);   // top block
  q_(xlr_m[0] - 8.0, xlr_m[0] + 8.0, xlr_m[1] + xlr_m_tief, xlr_m[1] + 18.5, 6.4, 14.6);            // contact carrier and pins
  q_(xlr_m[0] - 12.8, xlr_m[0] + 12.5, xlr_m[1], xlr_m[1] + 6.25, 0, 12.5 + 10.9);                  // flange (without the two ears)
}
module stecker_(v21 = false) {
  xlr_f_(); xlr_m_();
  if (v21) q_(-2.80, 7.20, 48.26 - 4.47, 48.26 + 4.47, 0.05, 3.31);                       // USB-C J1, board V2.3 and later (10 mm long, flush)
  else     q_(-0.65, 6.70, 48.26 - 4.47, 48.26 + 4.47, 0, 3.26);                          // USB-C J1 up to V2.2
  // Jack J7: V1.x PJ-320A (body 12.2 x 6.2, collar 2.0 mm); board V2.4 PJ-3200 (body 11.0 x 6.0, collar 3.0 mm, tip at x = -2.80)
  kx = v21 ? 0.20 : 1.82;  kl = v21 ? 11.0 : 12.2;  kb = v21 ? 3.0 : 3.1;  kk = v21 ? 3.0 : 2.0;
  q_(kx, kx + kl, 62.23 - kb, 62.23 + kb, 0, 5.0);                                        // body
  translate([kx - kk, 62.23, z_pcb_top + 2.5]) rotate([0, 90, 0]) cylinder(d = 5.0, h = kk + 0.01, $fn = 48);   // collar
  if (v21) for (s = [sma868_v25, sma433_v25]) {                                           // antenna sockets J6 / J5, board V2.5
    q_(8.13 - 3.1, 8.13 + 3.1, s[0] - 3.1, s[0] + 3.1, 0, 9.6);                           //   base and cube (top edge 9.6 mm, measured)
    translate([8.13 - 3.0 - 17.0, s[0], z_pcb_top + s[2]]) rotate([0, 90, 0]) cylinder(d = 6.35, h = 17.0, $fn = 48);   //   threaded section 17 mm
  }
  q_(65.41, 80.90, 0.90, 9.26, 0, 10.2);                                                  // relay terminal block J8
  q_(14.0, 21.5, 26.5, 38.8, 0, 10.5);                                                    // converter U6 behind DMX OUT
}
if (teil == "pruef_stecker")     intersection() { union() { base(tabs, mauern); deckel(); } stecker_(false); }
if (teil == "pruef_stecker_v21") intersection() { union() { boden_v21(); deckel_v21(); } stecker_(true); }
if (teil == "ansicht_stecker")     { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("Gold") stecker_(false); }
if (teil == "einbau_stecker")      stecker_(false);
if (teil == "einbau_stecker_v21")  stecker_(true);
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_ohne")  { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
