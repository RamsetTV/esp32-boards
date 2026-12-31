// Enclosure for the Multi-Controller Pro (up to V3.1.3: IR-RF-Controller Pro). The parts of the older boards are kept as a reference.
// teil = "boden" | "deckel" | "deckel_v2" | "led_huelse" | "boden_v21" | "deckel_v21" | "deckel_v26" | "boden_v3" | "deckel_v3" | "stoessel" | "lichtleiter" | "stopfen" | "alles"
// (boden = base, deckel = hood, led_huelse = LED spacer sleeve, stoessel = button plunger, lichtleiter = light pipe,
//  stopfen = blanking plug, alles = everything / preview)
// Usage: openscad -o multi-controller-pro_base_V3.1.6.stl -D "teil=\"boden_v3\"" multi_controller_enclosure.scad
// Further values of teil for preview and checks are listed at the end of the file.
// Board V1.x: "boden" + "deckel".  Board V2.0 (never built): "deckel_v2" + "led_huelse".
// Board V2.1 .. V2.5: "boden_v21" + "deckel_v21" (IR receiver top left, all four IR LEDs horizontal in one row, no upright LED).
// Board V2.6: "boden_v21" + "deckel_v26" (as V2.5, plus shafts in the lid down to the switch SW2 and the jumper JP1).
// Boards Pro V3.1.4, V3.1.5 and V3.1.6: "boden_v3" + "deckel_v3" + two plungers "stoessel" (RJ45 in the right wall, shafts over SW3 and J4). The sockets J10 and J12
// are further out than on Pro V3.0 .. V3.1.3: for those boards use the files in the folders of their revisions.
// With fassung = "V2.5" (default, see below) these parts match board V2.5: USB-C socket 10 mm long and jack socket PJ-3200 (collar 3.0 mm), both flush with the
// outer wall face; antenna sockets with a 17 mm threaded section, secured with a nut on the outside.
// Finger notch above the PUSH tab of DMX OUT, wall window for the horizontal IR LEDs (V1.x),
// base walls under all cutouts, blanking plug for the J4 cutout.
// From board V2.1 (parts boden_v21 / deckel_v21 / deckel_v26 / boden_v3 / deckel_v3) both XLR sockets are screwed to the front
// wall as Neutrik intends (library module xp_*, see "XLR sockets screwed to the front wall" below); V1.x and V2.0 unchanged.
// Markings (ANSI E1.11-2024, engraved, switch: markings): "DMX OUT / ISO" and "DMX IN / ISO" below the XLR sockets on the
// front (boden_v21, boden_v3), slide switch positions "<TERM ON | OFF>" next to the SW2 / SW3 shaft (deckel_v26, deckel_v3),
// see "Markings" below.
// Low heat (~1 W: ESP32, B0505S, AMS1117, relay coil) -> a few slots are sufficient.
// Antennas are outside (SMA) and the lid is plastic -> WLAN/BLE are not shielded.
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>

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

// ---- Board revision for the parts "boden_v21" / "deckel_v21" (and the base under "deckel_v26") ----
// The revisions V2.1 .. V2.5 differ only at the left wall (fabrication data compared part by part):
//   J5 / J6 antenna sockets: V2.1 .. V2.4 BWSMA-KWE-Z001 (short, 8.5 mm threaded section, as on V1.x) -> large holes as V1.x
//                            (sma868 / sma433, axis 6.5 mm); V2.5 and later KH-SMA-KWE17-G -> 7.0 mm holes with a nut outside
//   J7 jack socket:          V2.1 .. V2.3 PJ-320A at x = 7.04 (collar ends 0.52 mm inside the wall -> recess, see mulde);
//                            V2.4 and later PJ-3200 at x = 5.80 (collar flush with the outer wall face)
//   J1 USB-C:                V2.1 / V2.2 TYPE-C-31-M-12 (ends 2.2 mm behind the outer face -> usb_alt);
//                            V2.3 and later HX TYPE-C 16P L10.0 (flush -> usb_v23)
// V2.6 uses the V2.5 base and its own hood "deckel_v26".
fassung = "V2.5";
assert(fassung == "V2.1" || fassung == "V2.2" || fassung == "V2.3" || fassung == "V2.4" || fassung == "V2.5" || fassung == "V2.6",
       "fassung: V2.1 .. V2.6");
f_sma_kurz = fassung == "V2.1" || fassung == "V2.2" || fassung == "V2.3" || fassung == "V2.4";
f_pj320    = fassung == "V2.1" || fassung == "V2.2" || fassung == "V2.3";
f_usb_alt  = fassung == "V2.1" || fassung == "V2.2";
usb_f      = f_usb_alt ? usb_alt : usb_v23;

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
xlr_f      = [19.05, cs_xlr_flange - 5.20];       // DMX OUT: axis x, flange front face y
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
// (boards V2.1 / V2.2 keep the V1.x rib: same socket type at the same position)
halter_v21 = f_usb_alt ? halter : [for (i = [0 : len(halter) - 1]) i == 4 ? rippen("L", 48.26, [0], halter_wand, 6.2, 3.31 + halter_luft)[0] : halter[i]];
// ---- XLR sockets screwed to the front wall (boards V2.1 and later; library module xp_*) ----
// The front wall is the front panel (2.0 mm in front of the flange, gap 0.2 mm), each socket is held by an A-SCREW-1-8
// (PLASTITE 2.9 x 8) through the panel into its ear:
//   DMX OUT J10 NC3FAH1, axis x = 19.05, flange 4.885 mm behind the board edge: block from the inner wall face to the panel,
//       pocket in front of it (nose, plug and PUSH tab sit in it), finger notch above the tab through the lid; one screw into
//       the top left ear (the bottom right ear lies below the nose 2.6 mm above the board: no panel possible there).
//   DMX IN J9 NC3MAAH, axis x = 46.23, flange at the board edge: pad 0.4 mm on the inside of the wall, pocket 0.6 mm on the
//       outside; two screws - top left through the hood, bottom right through the base wall (pad also in the base).
// The axis height is 12.5 mm (dimension drawings; the V1.x parts keep their 12 mm openings).
// Supports on top and behind (halter / halter_v21) unchanged.
xlr_neu = [["fah",  xlr_f[0], xlr_f[1], xlr_f[0] - 14.0, xlr_f[0] + 13.3],    // block ends 1.2 mm before the J9 flange
           ["maah", xlr_m[0], xlr_m[1],      xlr_m[0] - 14.0, xlr_m[0] + 14.0]];
// The V2.x / V3 lists are built from the V1.x lists; their XLR entries (round openings at 19.3 / 46.05, axis 12, notch) are
// replaced here - filtered at the point of use so that the entry indices used above (5, 6) stay unchanged.
function ohne_xlr_oeffnung(l) = [for (o = l) if (!(o[0] == "B" && len(o) > 4 && o[4] == "round")) o];
function mit_xp_mauern(l) = concat([for (m = l) if (!(m[0] == "B" && len(m) > 4 && is_list(m[4]) && m[4][0] == "rund")) m], xp_mauern(xlr_neu));
module boden_xp(mauern_liste) {
  difference() {
    union() { base(tabs, mit_xp_mauern(mauern_liste)); xp_base_add(xlr_neu); }
    xp_base_cuts(xlr_neu);
    mulde_klinke();
    front_markings();
  }
}

// ---- Markings (ANSI E1.11-2024: isolated port 10.4, termination state 4.9 / 10.3), boards V2.1 and later ----
// Engraved with the library modules wall_marking / lid_marking (Fira Sans Condensed Bold, 0.6 mm deep, at least 3.0 mm).
//   Front: two lines centred below each XLR socket on the base wall (it closes the cutout below the socket; the round recess
//          for the socket starts 0.2 mm above the board in the middle): "DMX OUT" / "ISO" below J10, "DMX IN" / "ISO" below J9.
//          On every base with the screwed XLR sockets (boden_v21 for boards V2.1 .. V2.8.x, boden_v3 for the Pro boards); the
//          DMX ports of these boards are isolated (ISO3088 + B0505S) against ground loops - not a mains isolation.
//   Lid:   slide switch positions below the shaft opening above SW2 (Dev V2.6 and later) / SW3 (Pro): sw_text[0] right-aligned
//          left of the knob centre, a bar at the knob centre, sw_text[1] left-aligned right of it (lid deckel_v26 / deckel_v3).
//          Slider to the left = TERM ON (120 ohm on DMX IN), to the right = OFF (THRU) - read from the switch drawing, still to be
//          confirmed on a real switch. If it is the other way round:
//          sw_text = ["<OFF", "TERM ON>"] (and the board silk accordingly).
markings   = true;                          // false: no text (geometry otherwise unchanged)
mark_size  = 3.5;                           // text size (capitals 3.2 mm)
iso_text   = [[xlr_f[0], ["DMX OUT", "ISO"]], [xlr_m[0], ["DMX IN", "ISO"]]];   // [axis x, lines]
iso_z      = [-2.6, -7.0];                  // centre heights of the two lines relative to the board top side
sw_text    = ["<TERM ON", "OFF>"];          // [left of the knob, right of the knob]
sw_knob_x  = 53.85;                         // centre of SW2 / SW3 (body and knob)
sw_text_y  = 18.1;                          // text centre: 1.5 mm below the shaft opening (y 21.32)
sw_gap     = 1.2;                           // gap between the bar and each text
module front_markings() {
  if (markings) for (e = iso_text, i = [0 : len(e[1]) - 1]) wall_marking(["B", e[0], iso_z[i], e[1][i], mark_size]);
}
module sw_markings() {
  if (markings) {
    lid_marking([sw_text[0], sw_knob_x - sw_gap, sw_text_y, mark_size, "right"], H);
    lid_marking(["|", sw_knob_x, sw_text_y, mark_size, "center"], H);
    lid_marking([sw_text[1], sw_knob_x + sw_gap, sw_text_y, mark_size, "left"], H);
  }
}

// Recess on the outside around the jack hole: only for boards V2.1 .. V2.3 (PJ-320A, collar 2.0 mm, ending 0.6 mm inside the wall).
// From V2.4 the PJ-3200 is fitted; its 3.0 mm collar ends flush with the outer wall face -> depth 0 = no recess.
// [diameter, depth]; set by the revision switch fassung.
mulde = [9.5, f_pj320 ? 0.6 : 0.0];
module mulde_klinke() {
  if (mulde[1] > 0) translate([-c - t - 0.01, klinke_v21[0], z_pcb_top + klinke_v21[2]]) rotate([0, 90, 0]) cylinder(d = mulde[0], h = mulde[1] + 0.01, $fn = 96);
}
module boden_v21() { boden_xp(mauern_v21); }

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
// V2.1 .. V2.4: jack and antenna holes as V1.x (overlapping holes, one common cradle wall); V2.5 and later: separate cradles
openings_v21 = concat(ohne_fenster(f_sma_kurz ? oeffnungen(klinke_v21, usb_f, sma868, sma433) : oeffnungen(klinke_v25, usb_f, sma868_v25, sma433_v25)), [for (x = led_v21) ["T", x, led_d, led_achse, "round"]], [["T", tsop_v21[0], tsop_v21[1], 8.0]]);
mauern_v21   = concat(ohne_fenster(f_sma_kurz ? mauern_f(klinke_v21, usb_f, sma868, sma433, false) : mauern_f(klinke_v25, usb_f, sma868_v25, sma433_v25, true)), [for (x = led_v21) ["T", x - led_d / 2, x + led_d / 2, led_achse, ["rund", x, led_d, led_achse]]],
                      [["T", tsop_v21[0], tsop_v21[1], wand_bis]]);

module deckel_v21() {
  hood(H, ohne_xlr_oeffnung(openings_v21), holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 30, 88, 4, 22], ["B", 84, 91, 2, 10]],
       label = [], kerben = [], halter = halter_v21) {
    xp_hood_add(xlr_neu, H);                    // XLR: block / pad up to the panel
    union() { mulde_klinke(); xp_hood_cuts(xlr_neu, H); }   // recess around the jack (only V2.1 .. V2.3, see mulde); XLR pockets
  }
}

// ---- Board V2.6 (separate DMX IN / OUT): all connectors at the V2.5 positions -> base "boden_v21", hood "deckel_v26" ----
// Additionally reached through the lid (36 mm apart -> two shafts, see schacht_wand in the library):
//   SW2 = XKB SS-22E01-L5, slide switch, positions printed "<TERM" and "THRU>": body 11.0 x 6.2 x 5.5 mm around 53.85 / 26.42, long side along x,
//         knob 5 mm above the body (top approx. 10.5 mm above the board), travel 2.5 mm along x -> set with a small screwdriver or pen.
//         Shaft 2 mm around the body. The left wall passes over U8 (ISO3088, SOIC-16 wide, max. 2.65 mm high, x up to 46.81,
//         y from 28.12) and ends 0.4 mm above the chip there; elsewhere only flat SMD parts (0603, SOT-23 D2) lie under the walls.
//   JP1 = 3-pin header PZ254V-11-03P at x 90.17, pins y 28.19 / 30.73 / 33.27; the jumper selects GPIO36 (5 V measurement or
//         J4 pin 4 "EXT"). Shaft: right side = enclosure wall (3.16 mm beside the header), left 2 mm (plier jaws on the long sides
//         of the jumper), top 2 mm above the header end, bottom wall between J4 and JP1 (body from y 26.92): inner face y 26.20
//         (0.72 mm to the header), only 1.2 mm thick above J4 -> outer face y 25.00, 0.62 mm clear of the J4 end (1x5 female
//         header, datasheet C54620386: 13.2 +-0.3 mm long -> y 11.18 .. 24.38, at most 24.53 -> 0.47 mm).
//         Where the blanking plug of the J4 cutout reaches behind the wall (x >= 92.98, y <= 26.0, up to 17.05 mm above the board)
//         the bottom wall ends higher; the remaining gap (1.8 mm wide) is narrower than a jumper.
// The ventilation slots in the right wall start at y = 40 (above the JP1 shaft).
schacht_sw2 = [46.35, 21.32, 61.35, 31.52, 1.6, 1.5, [[44.0, 27.8, 47.2, 34.0, 3.05]]];
schacht_jp1 = [86.92, 26.20, B + c, 36.54, 1.6, 1.2, [[92.8, 23.0, B + c + 0.1, 27.0, 17.4]]];
module jp1_wand_duenn_() { translate([80, 20, z_pcb_top - 1]) cube([92.8 - 80, 25.0 - 20, H + 5]); }   // bottom wall 1.2 mm above J4
wall_slots_v26 = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 40, 88, 4, 22], ["B", 84, 91, 2, 10]];

module deckel_v26() {
  hood(H, ohne_xlr_oeffnung(openings_v21), holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = wall_slots_v26, label = [], kerben = [], halter = halter_v21) {
    union() { schacht_wand(schacht_sw2, H); difference() { schacht_wand(schacht_jp1, H); jp1_wand_duenn_(); } xp_hood_add(xlr_neu, H); }
    union() { mulde_klinke(); schacht_loch(schacht_sw2, H); schacht_loch(schacht_jp1, H); xp_hood_cuts(xlr_neu, H); front_markings(); sw_markings(); }
  }
}
// Envelope bodies V2.6 (checks only): SW2 body + knob, JP1 header + jumper (with grip tab up to 14 mm), J4 header + Dupont plugs
module stecker_v26_() {
  q_(48.15, 59.55, 23.12, 29.72, 0, 5.5);         // SW2 body (11.0 x 6.2 x 5.5 mm, +0.2 per side)
  q_(51.10, 56.60, 24.92, 27.92, 5.5, 10.5);      // SW2 knob incl. travel
  q_(88.92, 91.42, 26.92, 34.54, 0, 2.5);         // JP1 insulator
  q_(88.90, 91.44, 26.90, 34.56, 2.5, 14.0);      // jumper on pins 1-2 or 2-3 (with grip tab)
  q_(88.90, 91.44, 11.03, 24.53, 0, 16.5);        // J4 header (13.2 +0.3 mm) with Dupont housings
  q_(64.35, 83.75, 18.77, 34.57, 0, 15.8);        // K1 relay SRD (Songle datasheet: 19.2 x 15.6 x 15.8 mm max., pin column 3.4 mm from the end)
}
// Access (checks only): tool above the SW2 knob, plier jaws beside the jumper - must be free up to the top of the lid
module zugang_v26_() {
  q_(50.60, 57.10, 24.40, 28.40, 10.5, H + top_t + 1);
  q_(87.00, 88.80, 26.90, 34.56, 2.5, H + top_t + 1);
  q_(91.60, 93.40, 26.90, 34.56, 2.5, H + top_t + 1);
}

// ---- Board V3.0-Pro (ESP32-S3 module soldered on, LAN W5500 + PoE): base "boden_v3", hood "deckel_v3" ----
// Left, top and bottom walls as V2.5 (J1, J5, J6, J7, J8, J9, J10, IR LEDs, IR receiver, status LEDs at the same positions).
// Changes (fabrication data V3.0-Pro):
//   J12 RJ45 HY931147C (with magnetics, LEDs, tab down) at 80.52 / 48.26: front face 10.92 mm in front of the two locating pegs
//       (x = 82.92) -> x = 93.84, 0.14 mm behind the board edge, i.e. 2.94 mm behind the outer wall face. Body 16.0 mm wide,
//       13.95 mm high (max.), 21.6 mm long; shield springs up to 17.98 mm wide / 15.21 mm high in the front 6 mm.
//       Wall cutout 16.6 mm wide (whole front face incl. both LEDs) up to 14.3 mm above the board. Below the latch (tab down)
//       the base wall is lowered over 8 mm to 4.0 mm below the board top side so that a finger tip reaches under the latch.
//   J4 5-pin female header at 92.20 / 25.53 .. 38.73 (13.2 mm, datasheet C54620386; 14.35 mm further up than V2.x, 1.78 mm
//       from the board edge): no wall cutout
//       (the blanking plug of V2.x would sit on the header), instead a shaft in the lid; the cable leaves through the lid.
//       Shaft sides: right = enclosure wall (1.1 mm beside the header), top = RJ45 body (0.54 mm from its shield springs at
//       nominal size; the shaft wall ends 0.3 mm above the springs), left 2 mm, bottom 1.75 mm plier room. Under the left and bottom wall: Q2 (SOT-23), U14 (SOT-23-6), C30 (0805)
//       -> wall ends 1.9 mm above the board there, elsewhere 1.2 mm (0603 resistors).
//   SW2 BOOT button TS-1187A (1.5 mm high, same type as SW1) at 73.41 / 15.37: hole 5.4 mm + second plunger "stoessel".
//   SW3 slide switch SS-22E01-L5 (DMX, positions "<TERM" / "THRU>") at the position of V2.6 SW2 -> same shaft schacht_sw2
//       (neighbouring parts compared: D2, C56, TP10 .. TP13, TP17, U16 at the V2.6 positions).
//   U9 PoE module DP9900MTB: 22.21 x 14.92 mm, 13.90 mm high (max.) -> top 15.1 mm below the lid, nothing of the enclosure in
//       its keep-out area.
// Ventilation slots in the right wall: y 9 .. 21 (between the screw boss and the J4 shaft) and from y = 59 (above the RJ45 cutout).
// Heat (rough estimate, typical load on PoE): approx. 2.4 W in the enclosure, of which PoE module approx. 0.4 W, bridge rectifier
// 0.07 W, base load R32/R33 0.17 W, W5500 0.42 W, buck U11 0.13 W; open area of all slots approx. 890 mm2 (V2.6: 926 mm2,
// V2.5: 998 mm2).
rj45_v3 = [48.26, 16.6, 14.3];                                   // [centre y, cutout width, cutout top edge above the board]
schacht_j4 = [88.93, 23.78, B + c, 39.2, 1.6, 1.2,
              [[86.9, 20.9, 89.6, 22.9, 1.9],                    // C30 0805
               [87.0, 29.9, 89.1, 37.2, 1.9],                    // Q2, U14
               [87.2, 39.1, B + c + 0.1, 40.9, 16.0]]];          // on top of the RJ45 (springs up to 15.71 mm)
boot_v3 = [73.41, 15.37];
function ohne_j4(liste) = [for (i = [0 : len(liste) - 1]) if (i != 5) liste[i]];   // entry 5 of openings_v21 / mauern_v21 = J4 cutout
openings_v3 = ohne_j4(openings_v21);
mauern_v3   = ohne_j4(mauern_v21);
wall_slots_v3 = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 9, 21, 4, 22], ["R", 63.5, 88, 4, 22], ["B", 84, 91, 2, 10]];
module v3_pruefen() { assert(fassung == "V2.5" || fassung == "V2.6", "V3.0-Pro uses the V2.5 left wall: leave fassung at V2.5"); }
// ---- Closed frames around the connectors (library rahmen_lib.scad), boards Dev V2.8.4 and Pro V3.1.4 and later ----
// These boards have J10 5.20 mm (and J12 2.95 mm) further out than the revisions before: J10 flange 0.315 mm in front of the board
// edge, nose about flush with the outer wall face; J12 face flush with the outer wall face, no recess.
// Every connector is framed directly, the base carries the lower half, the hood the upper half; 0.2 mm clearance per side.
//   left:   USB-C J1 (oval, joint at half height of the shell); jack J7 and antenna sockets J6 / J5 (joints at 2.5 and 6.5 mm,
//           one wall of the base over all of them with two steps, no strip of the hood between them)
//   front:  DMX OUT J10 and DMX IN J9 in one ring wall up to the axis (12.5 mm), two screws each; relay terminal J8: sill of the base up to
//           1.0 mm above the board, just below the wires, above it the hood, which covers the edge of the body by 0.3 mm and is open
//           downwards: the hood lifts off with all wires connected
//   top:    four horizontal IR LEDs in one row, joint at the LED axis; IR receiver U5: its leads are bent 1.55 mm outwards, so that the lens
//           stands in a round window, flush with the outer wall face; joint at the lens axis. The body stands in a pocket of the wall, a bar
//           of the hood behind it takes the force when the lens is pushed
//   right:  Pro: RJ45 J12, joint at 7 mm. Dev: closed wall, the expansion header J4 is reached through the lid (common shaft with JP1)
led_f     = [5.2, 2.95];      // IR LEDs: largest body diameter (datasheet 5.0 + 0.15), axis (2.9 mm; up to 0.27 mm higher after the soldering jig)
led_bevel = 0.3;              // bevel at the outer edge of the LED holes: here the hole is as wide as the former 6 mm hole
// IR receiver TSOP4838 (Vishay 82459): body 6.0 wide, 6.95 high, 4.1 deep, lens R 2.5, 5.6 deep with the lens. Board d of the lead holes 2.80 mm.
u5_x   = 18.29;               // centre
u5_out = 1.55;                // double bend of the leads outwards: lens tip at the outer wall face (d -2.80)
u5_zb  = 4.70;                // bottom of the body above the board: 0.5 straight + 2.2 double bend + 2.0 between bend and body (Vishay 80068: >= 1.5)
u5_za  = u5_zb + 4.25;        // lens axis 8.95
u5_zt  = u5_zb + 6.95;        // top of the body 11.65
u5_d   = [-c - t + 1.3, 2.80 + 0.2];   // front face of the pocket (0.2 mm in front of the body), front face of the bar (0.2 mm behind it)
// Entries: [side, from, to, joint height, contours, front, pocket, skirt, recess, tongues at the vertical joints] - see rahmen_lib.scad
fr_all = [
  ["L", 41.26, 55.26, 1.68, [fr_usb_hx(48.26)], 0, 0, [-0.3, 0.8, 3.18], 0, [1, 0]],
  ["L", 54.76, 66.85, 2.5, [["rund", 62.23, 2.5, 5.0]], 0, 0, 0, 0, [0, 0]],              // no skirt: the body of J7 stands right behind the joint
  ["L", 66.35, 87.7, 6.5, [["rund", 71.12, 6.5, 6.35], ["rund", 82.804, 6.5, 6.35]], 0, 0, [-0.3, 0.8, 8.0], 0, [0, 1]],
  [for (i = [0 : 9]) i == 9 ? [1, 1] : rn_e(6.5, 61.2, [xlr_f[0], xlr_m[0]])[i]],
  ["B", 64.2, 82.1, 1.1, [["eck", 73.152, 1.2, 14.24, 8.36, 0]], 0, 0, [-0.3, 0.7, 1.6, 63.4, 82.9], 0, [1, 1]],
  ["T", 28.6, 58.8, led_f[1], [for (x = led_v21) ["rund", x, led_f[1], led_f[0]]], 0, 0, [-0.3, 0.8, led_f[1] + 1.5], 0, [1, 1]],
  ["T", u5_x - 5.2, u5_x + 5.2, u5_za, [["rund", u5_x, u5_za, 5.0]], 0, 0, 0, 0, [1, 1]],
];
relay_window = [["B", 0.9, [[73.152, 15.24, 10.06]]]];   // lining in front of J8: face 0.90 mm behind the board edge, body 15.24 x 10.06 (largest value)
module led_bevels_() { for (x = led_v21) translate([x, BY + c + t - led_bevel, z_pcb_top + led_f[1]]) rotate([-90, 0, 0])
  cylinder(d1 = led_f[0] + 2 * fr_gap, d2 = led_f[0] + 2 * fr_gap + 2 * led_bevel + 0.02, h = led_bevel + 0.01, $fn = 96); }
// Pocket for the body (0.2 mm per side, 0.3 mm below and above) and 45 degree bevel of the window, in base and hood alike
module u5_pocket_() {
  fr_box("T", u5_x - 3.2, u5_x + 3.2, u5_d[0], -c + 0.3, u5_zb - 0.3, u5_zt + 0.3);
  translate([u5_x, BY + c + t - 1.1, z_pcb_top + u5_za]) rotate([-90, 0, 0]) cylinder(d1 = 5.4, d2 = 5.4 + 2.22, h = 1.11, $fn = 96);
}
// Hood: bar behind the body on two webs beside it, open downwards (the hood lifts off), 45 degree towards the wall (no supports);
// outside of the webs two strips behind the joint
module u5_holder_() {
  z0 = 6.0; z1 = 12.0; w = 1.2; d1 = u5_d[1] + w;
  fr_box("T", u5_x - 3.2 - w, u5_x + 3.2 + w, u5_d[1], d1, z0, z1);
  for (s = [-1, 1]) {
    a = u5_x + s * (3.2 + w / 2) - w / 2; b = a + w; u = u5_x + s * 5.25 - 0.95; v = u + 1.9;
    hull() { fr_box("T", a, b, d1 - 0.01, d1, z0, z1); fr_box("T", a, b, -c + 0.3, -c + 0.31, z0, z1 + d1 + c - 0.3); }
    fr_box("T", a, b, -c - 0.2, -c + 0.31, u5_za + 0.6, z1 + d1 + c - 0.3);
    fr_box("T", u, v, -c + 0.3, 0.8, u5_za - 1.5, u5_za + 1.5);
    hull() { fr_box("T", u, v, -c - 0.2, 0.8, u5_za + fr_joint / 2, u5_za + 1.5); fr_box("T", u, v, -c - 0.2, -c - 0.1, u5_za + fr_joint / 2, u5_za + 1.5 + 0.8 + c); }
  }
}
// Below the joint the pads for the screws belong to the base -> no hood pad there. A tongue of the hood between the two flanges closes the
// view through the joint; everywhere else the flanges stand behind it.
module xlr_base_pad_free_() {
  for (u = [[4.9, 31.9], [33.2, 61.3]]) fr_box("B", u[0], u[1], -c - 0.05, 0.1, -20, xp_axis + fr_joint / 2);
  fr_box("B", 31.8, 33.3, -c - 0.05, 0.1, -20, 7.99);           // below the tongue
}
module xlr_tongue_() { fr_box("B", 31.95, 33.2, -c - 0.2, 0.8, 8, 17); }

// Relay terminal: the sill of the base reaches up to 0.3 mm in front of the board edge, between the ends of the lining of the hood (7.32 mm from the
// centre). The strip of board in front of the body (0.9 mm) stays visible from steeply above: the hood is open there for the wires.
module relay_sill_() { fr_box("B", 73.152 - 7.1, 73.152 + 7.1, -c - 0.1, -fr_board, base_t - z_pcb_top - 0.01, 1.0); }

module base_framed_(more = []) {
  relay_sill_();
  difference() {
    union() { base(tabs, []); fr_base_add(concat(fr_all, more)); xp_base_add([xlr_neu[1]]);   // pad only at DMX IN, the flange of DMX OUT stands closer
    }
    fr_base_cuts(concat(fr_all, more)); xp_base_cuts(xlr_neu); rn_flange_cuts(xlr_neu);
    led_bevels_(); u5_pocket_(); front_markings();
  }
}
module frames_add_(more = []) { u5_holder_(); xp_hood_add(xlr_neu, H); fr_hood_add(concat(fr_all, more)); xlr_tongue_(); tw_hood_add(relay_window); }
// Small soldered parts keep at least 0.4 mm to the lid (a printed part varies by about 0.2 mm): higher shaft ends above and beside them
function shaft_relief_(s, r) = [s[0], s[1], s[2], s[3], s[4], s[5], concat(len(s) > 6 ? s[6] : [], r)];
relief_sw2 = [[44.0, 27.6, 47.7, 34.0, 3.25], [44.0, 21.4, 48.4, 25.6, 1.8]];     // ISO3088 (top 2.75 mm), D2 (1.2 mm)
relief_j4_v3 = [[87.0, 29.4, 89.1, 37.6, 2.1]];                                   // Q2 (1.2 mm), U14 (1.55 mm)
relief_j4_jp1 = [[85.0, 30.6, 87.0, 33.5, 1.4]];                                  // C22 (0.8 mm)
module frames_cut_(more = []) { fr_hood_cuts(concat(fr_all, more)); rx_hood_cuts(xlr_neu, H); rn_flange_cuts(xlr_neu, true); tw_hood_cuts(relay_window); led_bevels_(); u5_pocket_(); xlr_base_pad_free_(); }

// Dev V2.8.4: J4 and JP1 in ONE shaft (J4 end 11.03 .. 24.53, JP1 26.92 .. 34.54): left 2 mm, ends 2.0 and 1.7 mm (0.3 mm to J3 / J11), right = enclosure wall
shaft_j4_jp1 = [86.92, 9.0, B + c, 36.2, 1.6, 1.2];
// Ventilation: slots of the right and the rear wall higher than in V2.6 .. V2.8, in place of the air that came in through the former gaps
// Above the IR receiver five slots with the same open area as before: some start higher, all end 1.5 mm higher
slots_u5 = [["T", 3, 9.6, 10, 27.5], ["T", 11, 13.1, 10.4, 27.5], ["T", 15.3, 17.4, 13.5, 27.5], ["T", 19.3, 21.4, 13.5, 27.5]];
wall_slots_v284 = [each slots_u5, ["T", 60, 91, 10, 26], ["R", 40, 88, 4, 26], ["B", 84, 91, 2, 10]];
module boden_v28() { base_framed_(); }
module deckel_v28() {
  hood(H, [], holes, lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = wall_slots_v284, label = [], kerben = [], halter = halter_v21) {
    union() { schacht_wand(shaft_relief_(schacht_sw2, relief_sw2), H); schacht_wand(shaft_relief_(shaft_j4_jp1, relief_j4_jp1), H); frames_add_(); }
    union() { schacht_loch(schacht_sw2, H); schacht_loch(shaft_j4_jp1, H); frames_cut_(); front_markings(); sw_markings(); }
  }
}

// Pro: J12 face at the outer wall face; springs 1.3 mm per side behind it. Skirt only on the side away from the
// pin header J4 (0.51 mm from the board edge): beside J4 it left 0.1 mm; there the stepped joint and the tongue of the base close the view
rj45_f3 = [["R", rj45_v3[0] - 11.2, rj45_v3[0] + 11.2, 7, [fr_rj(rj45_v3[0])], 0.14 - 2.95, 0, [-0.3, 0.9, 8.5, rj45_v3[0], rj45_v3[0] + 12.2], 0, [1, 1]]];
// Ventilation: 9 slots of the right wall 4 mm and 12 slots of the rear wall 2 mm higher than in V3.1, in place of the air that came in
// through the former gaps at the connectors
wall_slots_v314 = [each slots_u5, ["T", 60, 91, 10, 26], ["R", 9, 21, 4, 26], ["R", 63.5, 88, 4, 26], ["B", 84, 91, 2, 10]];
module boden_v3() { v3_pruefen(); base_framed_(rj45_f3); }
module deckel_v3() {
  v3_pruefen();
  hood(H, [], concat(holes, [[boot_v3[0], boot_v3[1], 5.4]]), lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = wall_slots_v314, label = [], kerben = [], halter = halter_v21) {
    union() { schacht_wand(shaft_relief_(schacht_sw2, relief_sw2), H); schacht_wand(shaft_relief_(schacht_j4, relief_j4_v3), H); frames_add_(rj45_f3); }
    union() { schacht_loch(schacht_sw2, H); schacht_loch(schacht_j4, H); frames_cut_(rj45_f3); front_markings(); sw_markings(); }
  }
}
// Shield springs of J12, largest size of the drawing REV.A/1 (see fr_schraeg in rahmen_lib.scad): [depth behind the face, distance from the body];
// heights with +-0.6 mm, widths with +-0.35 mm
module rj45_springs_v3_() {
  sp_ = function(a, q) concat([[0, -0.1]], [for (x = [0 : 0.2 : 3.4]) [-x, a - q * pow(3.4 - x, 2)]], [[-6.7, 0.9], [-6.7, -0.1]]);
  for (z = [2.3, 8.05]) translate([96.79, rj45_v3[0], z_pcb_top + z]) linear_extrude(3.7) for (s = [1, -1]) scale([1, s]) translate([0, 8.0]) polygon(sp_(1.24, 0.107));
  for (s = [1, -1]) translate([96.79, rj45_v3[0] + s * 3 + 2.0, z_pcb_top + 13.95]) rotate([90, 0, 0]) linear_extrude(4.0) polygon(sp_(1.76, 0.152));
}
// Envelope bodies V3.0-Pro (checks only, datasheet maximum values)
module stecker_v3_() {
  q_(75.19, 96.79, 40.26, 56.26, 0, 13.95);       // RJ45 body (V3.1.4: 2.95 mm further out)
  rj45_springs_v3_();
  q_(90.93, 93.47, 25.38, 38.88, 0, 16.5);        // J4 header (13.2 +0.3 mm) with Dupont housings
  q_(49.60, 71.82, 56.42, 71.34, 0, 13.90);       // U9 PoE module (22.21 x 14.92 x 13.90 mm max.)
  q_(64.35, 83.75, 18.77, 34.57, 0, 15.8);        // K1 relay SRD (Songle datasheet: 19.2 x 15.6 x 15.8 mm max., pin column 3.4 mm from the end)
  q_(74.31, 92.31, 64.67, 90.17, 0, 3.3);         // U12 ESP32-S3-WROOM-1 (18 x 25.5 x 3.1 mm)
  q_(70.86, 75.96, 12.82, 17.92, 0, 1.5);         // SW2 BOOT
  q_(48.15, 59.55, 23.12, 29.72, 0, 5.5);         // SW3 body
  q_(51.10, 56.60, 24.92, 27.92, 5.5, 10.5);      // SW3 knob incl. travel
}
// Outside / access (checks only): RJ45 plug with boot (13 mm wide, 1 .. 12 mm above the board), J4 cable through the lid,
// tool above SW3, plier jaws left of J4 and below J4, both plungers on SW1 / SW2
module zugang_v3_() {
  q_(96.85, 112, 48.26 - 6.5, 48.26 + 6.5, 1.0, 12.0);
  q_(90.93, 93.47, 25.53, 38.73, 16.5, H + top_t + 5);
  q_(50.60, 57.10, 24.40, 28.40, 10.5, H + top_t + 1);
  q_(89.00, 90.80, 25.53, 38.73, 2.5, H + top_t + 1);
  q_(90.93, 93.47, 23.90, 25.45, 2.5, H + top_t + 1);
}
// SMA sockets from V2.5 (checks only): Kinghelm KH-SMA-KWE17-G, drawing 2022-05-25: block 6 x 6 mm around the centre pin (x 8.13),
// thread 1/4-36UNS (6.35 mm) 17 mm long from the block front -> tip 20.0 mm in front of the centre pin (x = -11.87, 9.07 mm beyond the
// outer wall face); axis 13 - 3.5 - 3.0 = 6.5 mm above the board. Outside on the wall: toothed washer d 9.5 x 0.95, nut 8 AF x 1.8.
sma_d = 6.35;
module sma_v25_() {
  for (y = [71.12, 82.804]) {
    q_(5.13, 11.13, y - 3.0, y + 3.0, 0, 9.5);
    translate([-11.87, y, z_pcb_top + 6.5]) rotate([0, 90, 0]) cylinder(d = sma_d, h = 5.13 + 11.87, $fn = 48);
    translate([-c - t - 0.95, y, z_pcb_top + 6.5]) rotate([0, 90, 0]) cylinder(d = 9.5, h = 0.949, $fn = 64);
    translate([-c - t - 2.75, y, z_pcb_top + 6.5]) rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(d = 9.24, h = 1.8, $fn = 6);
  }
}
module stoessel_v3_() { for (p = [[39.37, 75.69], boot_v3]) translate([p[0], p[1], z_pcb_top + 1.5]) stoessel(); }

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
  if (v21 && !f_usb_alt) q_(-2.80, 7.20, 48.26 - 4.47, 48.26 + 4.47, 0.05, 3.31);         // USB-C J1, board V2.3 and later (10 mm long, flush)
  else                   q_(-0.65, 6.70, 48.26 - 4.47, 48.26 + 4.47, 0, 3.26);            // USB-C J1 up to V2.2
  // Jack J7: V1.x PJ-320A (body 12.2 x 6.2, collar 2.0 mm); board V2.4 PJ-3200 (body 11.0 x 6.0, collar 3.0 mm, tip at x = -2.80)
  //   boards V2.1 .. V2.3: PJ-320A at x = 7.04 -> body x -0.28 .. 11.92
  k3200 = v21 && !f_pj320;
  kx = k3200 ? 0.20 : (v21 ? -0.28 : 1.82);  kl = k3200 ? 11.0 : 12.2;  kb = k3200 ? 3.0 : 3.1;  kk = k3200 ? 3.0 : 2.0;
  q_(kx, kx + kl, 62.23 - kb, 62.23 + kb, 0, 5.0);                                        // body
  translate([kx - kk, 62.23, z_pcb_top + 2.5]) rotate([0, 90, 0]) cylinder(d = 5.0, h = kk + 0.01, $fn = 48);   // collar
  // Short antenna sockets BWSMA-KWE-Z001 (V1.x .. V2.4), datasheet: cube 6 x 6 mm, top 9.5 mm (measured 9.6 mm), axis 6.4 mm
  // (measured 6.5 mm), threaded section 8.5 mm -> tip at x = 8.13 - 3.0 - 8.5 = -3.37, 0.57 mm in front of the outer wall face
  if (!v21 || f_sma_kurz) for (s = [sma868, sma433]) {
    q_(8.13 - 3.1, 8.13 + 3.1, s[0] - 3.1, s[0] + 3.1, 0, 9.6);
    translate([8.13 - 3.0 - 8.5, s[0], z_pcb_top + s[2]]) rotate([0, 90, 0]) cylinder(d = 6.5, h = 8.5, $fn = 48);
  }
  if (v21 && !f_sma_kurz) for (s = [sma868_v25, sma433_v25]) {                            // antenna sockets J6 / J5, board V2.5
    q_(8.13 - 3.1, 8.13 + 3.1, s[0] - 3.1, s[0] + 3.1, 0, 9.6);                           //   base and cube (top edge 9.6 mm, measured)
    translate([8.13 - 3.0 - 17.0, s[0], z_pcb_top + s[2]]) rotate([0, 90, 0]) cylinder(d = 6.35, h = 17.0, $fn = 48);   //   threaded section 17 mm
  }
  q_(65.41, 80.90, 0.90, 9.26, 0, 10.2);                                                  // relay terminal block J8
  q_(14.0, 21.5, 26.5, 38.8, 0, 10.5);                                                    // converter U6 behind DMX OUT
}
// Mating parts at the left wall (checks only, nominal sizes): USB-C plug overmould 12.35 x 6.5 mm (maximum per USB-C specification)
// from the socket front outwards; 3.5 mm jack plug grip 9.0 mm from the socket collar outwards; SMA plug of the antenna
// (coupling nut 8 mm across flats = 9.3 mm across corners, 5.0 mm long) over the thread of the short socket - the nut reaches
// through the wall into the enclosure, which is why V1.x .. V2.4 have the large antenna holes.
module gegenstuecke_(v21 = false) {
  ux = (v21 && !f_usb_alt) ? -2.85 : -0.50;   // short socket TYPE-C-31-M-12: front 6.28 mm in front of the pegs (drawing C165948)
  q_(-14, ux, 48.26 - 6.18, 48.26 + 6.18, 1.63 - 3.25, 1.63 + 3.25);
  kf = (v21 && !f_pj320) ? -2.80 : (v21 ? -2.28 : 1.82 - 2.0);
  translate([-14, 62.23, z_pcb_top + 2.5]) rotate([0, 90, 0]) cylinder(d = 9.0, h = 14 + kf - 0.05, $fn = 64);
  if (!v21 || f_sma_kurz) for (s = [sma868, sma433])
    translate([-3.37, s[0], z_pcb_top + s[2]]) rotate([0, 90, 0]) cylinder(d = 9.3, h = 5.0, $fn = 6);
}
if (teil == "gegenstuecke_v21")  gegenstuecke_(true);
if (teil == "pruef_gegenstuecke_v21") intersection() { union() { boden_v21(); deckel_v21(); platine_(); } gegenstuecke_(true); }
if (teil == "pruef_stecker")     intersection() { union() { base(tabs, mauern); deckel(); } stecker_(false); }
if (teil == "pruef_stecker_v21") intersection() { union() { boden_v21(); deckel_v21(); } stecker_(true); }
if (teil == "deckel_v26")          druck_lage(H) deckel_v26();
if (teil == "einbau_deckel_v26")   deckel_v26();
if (teil == "pruef_sma_v25")       intersection() { union() { boden_v21(); deckel_v21(); } sma_v25_(); }
if (teil == "pruef_sma_v26")       intersection() { union() { boden_v21(); deckel_v26(); } sma_v25_(); }
if (teil == "pruef_sma_v3")        intersection() { union() { boden_v3(); deckel_v3(); } sma_v25_(); }
if (teil == "huellen_v26")         { stecker_(true); stecker_v26_(); }
if (teil == "zugang_v26")          zugang_v26_();
if (teil == "pruef_v26_boden_deckel") intersection() { boden_v21(); deckel_v26(); }
if (teil == "pruef_v26_stecker")   intersection() { union() { boden_v21(); deckel_v26(); } union() { stecker_(true); stecker_v26_(); } }
if (teil == "pruef_v26_zugang")    intersection() { deckel_v26(); zugang_v26_(); }
if (teil == "pruef_v26_stopfen")   intersection() { stopfen(stopfen_m, stopfen_h); union() { boden_v21(); deckel_v26(); platine_(); } }
if (teil == "pruef_v26_platine")   intersection() { deckel_v26(); platine_(); }
if (teil == "boden_v28")           boden_v28();
if (teil == "deckel_v28")          druck_lage(H) deckel_v28();
if (teil == "einbau_deckel_v28")   deckel_v28();
if (teil == "boden_v3")            boden_v3();
if (teil == "deckel_v3")           druck_lage(H) deckel_v3();
if (teil == "einbau_deckel_v3")    deckel_v3();
if (teil == "huellen_v3")          { stecker_(true); stecker_v3_(); }
if (teil == "zugang_v3")           { zugang_v3_(); stoessel_v3_(); }
if (teil == "pruef_v3_boden_deckel") intersection() { boden_v3(); deckel_v3(); }
if (teil == "pruef_v3_stecker")    intersection() { union() { boden_v3(); deckel_v3(); } union() { stecker_(true); stecker_v3_(); } }
if (teil == "pruef_v3_zugang")     intersection() { union() { boden_v3(); deckel_v3(); } union() { zugang_v3_(); stoessel_v3_(); } }
if (teil == "pruef_v3_stoessel")   intersection() { translate([0, 0, 0.02]) stoessel_v3_(); union() { stecker_(true); stecker_v3_(); } }
if (teil == "pruef_v3_platine")    intersection() { deckel_v3(); platine_(); }
if (teil == "ansicht_stecker")     { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("Gold") stecker_(false); }
if (teil == "einbau_stecker")      stecker_(false);
if (teil == "einbau_stecker_v21")  stecker_(true);
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_ohne")  { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
