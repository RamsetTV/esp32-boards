// Enclosure for the LED-Controller V2 Mini (board 93.98 x 60.96 mm), all board revisions V2.1 .. V2.6 (switch: platine)
// teil = "boden" (base) | "deckel" (hood) | "stopfen" (blanking plug for the J11 cutout) | "lichtleiter" (light pipe) | "alles" (everything, preview)
// Usage: openscad -o mini_deckel.stl -D "teil=\"deckel\"" -D "platine=\"V2.6\"" mini_gehaeuse.scad
// Further values of teil for preview and checks are listed at the end of the file.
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

teil = "alles";

// ---- Board revision ----
// "V2.1" (also "V2.2", "V2.3"): DC socket J2 1.25 mm further in - front face 1.40 mm beyond the board edge, 1.40 mm inside the
//         outer wall face. A round recess (dc_mulde_d) in the outer wall face around the socket axis, 1.40 mm deep, ends flush
//         with the socket front: the plug seats fully on the socket. The cutout into the enclosure stays as small as for V2.4.
//         USB-C socket TYPE-C-31-M-12 (short, ends 0.25 mm beyond the board edge) -> cutout with room for the plug, as V2.4.
// "V2.4": DC socket front face 2.65 mm beyond the board edge = 0.15 mm behind the outer wall face -> the plug stays outside.
//         USB-C TYPE-C-31-M-12 as V2.1: the plug (overmould up to 12.35 x 6.5 mm, USB-C specification) reaches 2.55 mm into the
//         wall cutout (socket front from the drawing C165948: 6.28 mm in front of the pegs),
//         the base wall below it is lower (usb_bis).
// "V2.5": DC socket as V2.4. USB-C HX TYPE-C 16P L10.0 (10 mm long): ends 2.72 mm beyond the board edge = 0.08 mm behind the
//         outer wall face; the cutout is only as large as the metal shell, the base wall below it reaches up to the board.
// "V2.6": as V2.5; microphone headers J8/J9 3.81 mm further right (x 31.75), so that the round INMP441 module does not sit above J11.
platine  = "V2.6";
p21      = platine == "V2.1" || platine == "V2.2" || platine == "V2.3";
usb_lang = platine == "V2.5" || platine == "V2.6";
assert(p21 || usb_lang || platine == "V2.4", "platine: V2.1, V2.2, V2.3, V2.4, V2.5 or V2.6");

BX = 93.98;
BY = 60.96;
R  = 3.05;
MH = [[3.81, 27.94], [3.30, 57.66], [70.61, 5.08], [36.32, 57.66]];

// ---- Heights (datasheet values, verify on the real parts) ----
H        = 22;     // inner height above the board: tallest part = fuse holder XF-505P/XF-506P (8.70 mm, XFCN drawing) with a
                   // mini blade fuse (16.3 mm, seated 4.0 mm deep in the worst case) = 21.0 mm + 1.0 mm clearance to the lid
h_klemme = 11.0;   // top edge of the cutout, output terminal blocks (5.08 mm pitch)
h_eing   = 12.5;   // top edge of the cutout, input terminal block (7.5 mm pitch) and DC socket (socket 11.0 mm high)
h_usb    = usb_lang ? 3.7 : 6.5;   // top edge of the USB-C cutout: V2.5 / V2.6 metal shell 3.26 mm + 0.45 mm clearance;
                                   // V2.1 .. V2.4 plug overmould up to 6.5 mm above the board
h_ir     = 18.0;   // top edge of the IR receiver window (TSOP4838 in a socket)
h_tast   = 9.0;    // top edge of the cutout for slide switch and buttons
h_j11    = 18.0;   // top edge of the J11 cable cutout (see below)
wand_bis = -0.3;   // base walls: top edge relative to the board top side
usb_bis  = -2.2;   // V2.1 .. V2.4: base wall under the USB-C cutout lower - the plug overmould reaches below the board top side

tabs = [["L", 14], ["L", 44], ["R", 20], ["R", 47]];

// DC socket DC-005K-5A-2.0 (J2): body 9.0 mm wide, 11.01 mm high, axis x = 60.24 (-> 55.74 .. 64.74), 6.41 mm above the board;
// just under 0.5 mm clearance per side in the cutout.
dc_x      = 60.24;
dc_achse  = 6.41;
dc_front  = p21 ? 1.40 : 2.65;   // front face of J2 beyond the board edge
dc_mulde_d = 13.0;               // recess around the DC socket (V2.1 .. V2.3): plug overmould up to 12.5 mm diameter
// USB-C (J3), centre x = 82.55. V2.5 / V2.6: metal shell 8.94 mm wide, just under 0.4 mm clearance per side.
// V2.1 .. V2.4: cutout 13.3 mm wide = plug overmould (USB-C specification: 12.35 mm max) + 0.475 mm per side.
usb_oeff  = usb_lang ? [77.7, 87.4] : [75.9, 89.2];

// Pin header J11 (PZ2.54-1X6P-H25, LCSC datasheet: insulator 2.50 mm, pins 6.00 mm above it -> 8.5 mm above the board) at x = 21.08,
// pins y = 39.37 .. 52.07. Connection with single female Dupont wires (housing approx. 14 mm -> top approx. 16.5 mm above the board,
// 5.5 mm below the lid). The wires run to the left over the converter (only flat SMD parts) and leave through the left wall.
j11_oeff  = [37.0, 54.0];

openings = [
  ["B",  2.0, 34.8, h_klemme],                 // outputs 1 + 2 (J12, J13)
  ["B", 37.5, 65.2, h_eing],                   // 2-pin input terminal block (J1) + DC socket 5.5/2.1 (J2)
  ["B", usb_oeff[0], usb_oeff[1], h_usb],      // USB-C (J3)
  ["T", 24.4, 31.5, h_ir],                     // IR receiver in socket J4
  ["T", 39.8, 72.9, h_tast],                   // slide switch SW1, buttons SW2 (BOOT/WLED), SW3 (RESET)
  ["L", j11_oeff[0], j11_oeff[1], h_j11],      // sensor cable (J11)
];

// Base walls: [side, from, to, top edge relative to the board top side, special form]
mauern = [
  ["B",  2.0, 34.8, wand_bis],                          // output terminal blocks
  ["B", 37.5, 65.2, wand_bis],                          // input terminal block + DC socket
  ["B", usb_oeff[0], usb_oeff[1], usb_lang ? wand_bis : usb_bis],   // USB-C
  ["T", 24.4, 31.5, wand_bis],                          // IR receiver
  ["T", 39.8, 72.9, wand_bis],                          // switch, buttons
  ["L", j11_oeff[0], j11_oeff[1], wand_bis, "stopfen"], // J11, can be closed with the blanking plug
];
stopfen_m = mauern[5];  stopfen_h = h_j11;

// Supports from the lid onto DC socket and USB-C: ribs across the wall, joined to the wall above the cutout.
// DC-005K-5A-2.0: top face 11.0 +-0.2 mm; the ribs end 6.0 mm behind the board edge and fit all revisions.
// USB-C: one rib, top of the metal shell 3.26 mm (V2.1 .. V2.4) / 3.31 mm (V2.5 / V2.6). Inside the cutout the rib is trimmed back
// to 0.4 mm behind the board edge (V2.1 .. V2.4: behind the end of the inserted plug).
halter = concat(rippen("B", dc_x, [-2.4, 2.4], halter_wand, 6.0, 11.01 + halter_luft),
                rippen("B", 82.55, [0], halter_wand, 6.4, (usb_lang ? 3.31 : 3.26) + halter_luft));

// Recess in the outer wall face around the DC socket axis, only where the socket front lies inside the wall (V2.1 .. V2.3)
module dc_mulde() {
  tiefe = c + t - dc_front;
  if (tiefe > 0.2) translate([dc_x, -c - t - 0.01, z_pcb_top + dc_achse]) rotate([-90, 0, 0]) cylinder(d = dc_mulde_d, h = tiefe + 0.01, $fn = 96);
}

// Screwdriver holes above the terminal screws
term_screws = concat(
  [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75]) [x, 5.33, 4.6]],   // outputs
  [for (x = [42.73, 50.23]) [x, 6.65, 5.0]]);                             // input terminal block
// Status LEDs: output 1, output 2, VIN, reverse polarity (2x)
leds = [[6.86, 20.32, 2.6], [23.37, 20.32, 2.6], [33.02, 34.29, 2.6], [38.61, 14.02, 2.6], [71.12, 13.21, 2.6]];
// Sound opening for the INMP441 microphone module (plugs onto J8/J9): centre x = 31.75 on V2.6, 27.94 on V2.1 .. V2.5
// 7 holes d 1.5, six of them on a circle of radius 2.3 -> bars of 0.80 mm between the holes (printable with a 0.4 mm nozzle)
mic_x = platine == "V2.6" ? 31.75 : 27.94;
mic = [for (a = [0 : 60 : 300]) [mic_x + 2.3 * cos(a), 45.72 + 2.3 * sin(a), 1.5], [mic_x, 45.72, 1.5]];

lid_slots = [
  [40, 15, 67, 34],     // reverse-polarity protection, main fuse, shunt
  [ 8, 24, 23, 34],     // electrolytic capacitors (starts at x = 8: 1.2 mm clear of the screw boss at 3.81 / 27.94)
  [ 6, 36, 18, 54],     // converter U10 / L2
];
wall_slots = [
  ["T",  7, 22, 5, 17],          // top left: exhaust air
  ["T", 76, 91, 5, 17],          // top right (ESP side)
  ["L",  8, 33, 3, 17],          // left, below the J11 cutout
  ["R", 10, 32, 3, 17],          // bottom right
];
label = [];   // no label on the lid; entry format: ["text", x, y, size]

module deckel() {
  hood(H, openings, concat(term_screws, leds, mic), lid_slots = lid_slots, wall_slots = wall_slots, label = label, halter = halter) {
    union() {}       // no additions
    dc_mulde();      // recess around the DC socket (only V2.1 .. V2.3)
  }
}
module boden() { difference() { base(tabs, mauern); dc_mulde(); } }

if (teil == "boden")       boden();
if (teil == "deckel")      druck_lage(H) deckel();
if (teil == "stopfen")     stopfen_druck(stopfen_m, stopfen_h);
if (teil == "lichtleiter") light_pipe(H + top_t - 1.1);
if (teil == "alles") { boden(); %deckel(); color("orange") stopfen(stopfen_m, stopfen_h); }

// --- preview and checks only ---
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, BX, BY, R); }
// Envelope bodies of the parts that reach into or through the wall - for checks only.
// Lateral sizes with upper tolerance; heights of DC socket and USB-C at NOMINAL size (the lid supports must just clear them at nominal size).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module stecker_() {
  q_(55.64, 64.84, -dc_front - 0.10, 14.41 - dc_front + 0.10, 0, 11.01);   // DC socket J2 (9.0 +-0.2 wide, 14.41 long, 11.01 high)
  if (usb_lang) q_(78.08, 87.02, -2.72, 7.28, 0.05, 3.31);                 // USB-C J3 HX L10.0 (metal shell 8.94 x 3.26 mm)
  else {
    q_(78.08, 87.02, -0.25, 6.95, 0, 3.26);                                // USB-C J3 TYPE-C-31-M-12 (metal shell)
    q_(76.375, 88.725, -3.20, -0.25, -1.62, 4.88);                         // USB-C plug, overmould 12.35 x 6.5 mm (specification maximum), axis 1.63 mm above the board
  }
  q_(39.85, 49.55, 56.35, 63.65, 0, 5.0);       // slide switch SW1 with lever
  q_(51.04, 60.75, 54.48, 64.99, 0, 7.5);       // button SW2
  q_(62.73, 72.44, 54.48, 64.99, 0, 7.5);       // button SW3
  q_(2.41, 34.42, 1.16, 9.51, 0, 10.2);         // output terminal blocks J12, J13
  q_(37.98, 54.13, 1.17, 12.01, 0, 12.0);       // input terminal block J1
  q_(19.81, 22.35, 38.05, 53.39, 0, 16.5);      // pin header J11 with six Dupont housings (2.54 x 2.54 x 14 mm on the 2.5 mm insulator)
}
// DC plug: overmould 12.5 mm diameter, 12 mm long, resting on the socket front (worst case; the 9.5 mm sleeve normally stops it
// about 0.5 mm earlier). Only V2.1 .. V2.3 - on V2.4 .. V2.6 the plug stays outside the wall.
module dc_stecker_() {
  translate([dc_x, -dc_front - 0.01, z_pcb_top + dc_achse]) rotate([90, 0, 0]) cylinder(d = 12.5, h = 12, $fn = 96);
}
// Path of the J11 wires: bend above the Dupont housings (up to 0.1 mm below the lid), then to the left and out through the cutout
module j11_kabel_() {
  q_(19.81, 22.35, 38.57, 52.87, 16.5, H - 0.1); // bend above the housings (up to 0.1 mm below the lid underside)
  q_(-4.0, 22.35, 38.57, 52.87, 14.0, 17.8);    // wires to the left, out through the cutout (wire centres y 39.37 .. 52.07, 1.6 mm wire)
}
if (teil == "einbau_deckel")       deckel();
if (teil == "einbau_stopfen")      stopfen(stopfen_m, stopfen_h);
if (teil == "platine")             platine_();
if (teil == "huellen")             { stecker_(); if (p21) dc_stecker_(); }
if (teil == "j11_kabel")           j11_kabel_();
if (teil == "pruef_boden_deckel")  intersection() { boden(); deckel(); }
if (teil == "pruef_boden_platine") intersection() { boden(); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, BX, BY, R); }
if (teil == "pruef_stecker")       intersection() { union() { boden(); deckel(); stopfen(stopfen_m, stopfen_h); } stecker_(); }
if (teil == "pruef_dc_stecker")    intersection() { union() { boden(); deckel(); } dc_stecker_(); }
if (teil == "pruef_j11_kabel")     intersection() { union() { boden(); deckel(); } j11_kabel_(); }
if (teil == "pruef_stopfen")       intersection() { stopfen(stopfen_m, stopfen_h); union() { boden(); deckel(); platine_(); } }
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) boden(); color("SeaGreen") platine_(); color("Gold") stecker_(); color([0.72, 0.73, 0.76]) deckel(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) boden(); color("SeaGreen") platine_(); color("Gold") stecker_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
