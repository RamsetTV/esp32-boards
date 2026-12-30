// Bending and soldering jig for the horizontal IR LEDs of the Multi-Controller Pro (up to V3.1.3: IR-RF-Controller Pro)
// Boards: Dev V2.0 .. V2.8, Pro V3.0 / V3.1 (IR LEDs lying flat, pointing out over the top board edge)
// group = "V3.1.4" (Multi-Controller Pro V3.1.4 and later): the jig also holds the IR receiver U5, whose leads are bent 1.55 mm outwards
//
// part = "bend_block"        bending block for one 5 mm IR LED (TSAL6100, TSAL6400 and IR333-A), print as modelled (top up)
//        "solder_jig"        soldering jig for all horizontal IR LEDs of one board, print pose (top face on the bed)
//        "solder_jig_fitted" soldering jig in board coordinates (for views and checks)
//        "receiver_bend"     bending tool for the leads of the receiver: die, clamp and punch, all in print position
//        "receiver_bend_closed" die, clamp and punch in working position (view, checks)
//        "view_bend"         bending block with a bent LED
//        "view_board"        board edge with LEDs, receiver and soldering jig
//        "leds"              bent LEDs in board coordinates (checks)
// group = "V2.1" (boards V2.1 .. V2.8, Pro V3.0 / V3.1: four LEDs) or "V2.0" (board V2.0: three LEDs, receiver between LED3 and LED4)
// Usage: openscad -o ir_solder_jig_v314.stl -D "part=\"solder_jig\"" -D "group=\"V3.1.4\"" ir_led_jig.scad
//
// Board coordinates as in the fabrication data (CPL) and in multi_controller_enclosure.scad: x, y on the board (0 .. 93.98 mm),
// z = 0 on the board top side. The LEDs point in +y, over the top board edge (y = 93.98).

part  = "view_board";
group = "V2.1";
assert(group == "V2.0" || group == "V2.1" || group == "V3.1.4", "group: V2.0, V2.1 or V3.1.4");

$fn = 64;

// ---------------- Data sheet values ----------------
// IR333-A (Everlight, DIR-0000930 V5): body 5.0 +-0.2, flange 5.9 +-0.3, flange 1.0 +-0.2, flange to tip 8.6 +-0.3,
//   leads 0.5 mm square, 2.54 mm pitch, 25.4 mm min.
// TSAL6100 (Vishay, doc. 81009): same package as TSAL6400.
// TSAL6400 (Vishay, doc. 81011): body 5.0 +-0.15, flange 5.8 +-0.15, flange to tip 8.7 +-0.3 (7.7 without flange), dome R 2.49,
//   leads 0.5 mm square, 2.54 mm pitch, 26.4 mm; resin under the flange up to 0.7 mm ("area not plane");
//   soldering 260 C for max. 5 s at 2 mm from the case.
led_d      = 5.0;    // body
led_d_max  = 5.2;
fl_d       = 5.9;    // flange (IR333-A nominal; TSAL6400 5.8)
fl_d_max   = 6.2;
fl_t       = 1.0;    // flange thickness
led_len    = 8.6;    // flange rear face to tip (IR333-A; TSAL6400 8.7)
lead_w     = 0.5;
pitch      = 2.54;

// ---------------- Bend ----------------
// Lead forming: the straight lead between the flange rear face and the start of the bend is bend_free = 3.0 mm
// (Everlight lamp guideline: bend at least 3 mm from the base of the epoxy; the Vishay data sheet allows soldering at 2 mm).
// Inner bend radius = edge radius of the bending block.
bend_free  = 3.0;
bend_r     = 0.5;
// Resulting offset: flange rear face -> centre line of the vertical lead = pad row -> flange rear face on the board
lead_off   = bend_free + bend_r + lead_w / 2;   // 3.75 mm
springback = 3;      // degrees: the vertical faces of the bending block lean back so the leads can be bent slightly past 90 degrees

// ---------------- Board ----------------
B        = 93.98;    // board size (square), corner radius 3.05
pcb_t    = 1.6;
pad_y    = 86.36;    // pad row of all horizontal IR LEDs (V2.0 .. V2.8, V3.0, V3.1)
MH       = [[26.54, 90.17], [62.48, 90.17]];   // the two upper mounting holes (3.2 mm), same on all IR-RF boards
leds_v21 = [33.02, 40.132, 47.244, 54.356];    // LED7, LED2, LED3, LED4 (V2.1 .. V2.8, Pro V3.0 / V3.1)
leds_v20 = [33.02, 39.624, 54.356];            // LED2, LED3, LED4 (V2.0; LED7 stands upright at 50.8 / 78.74)
tsop_v20 = [46.99, 91.17];                     // U5 TSOP4838 on V2.0: pin row, lens towards +y (4.3 mm in front of the pins)
tsop_v21 = [18.288, 91.17];                    // U5 on V2.1 and later
leds     = group == "V2.0" ? leds_v20 : leds_v21;

axis     = fl_d / 2;   // LED axis above the board: the flange rests on the board -> 2.95 mm (TSAL6400: 2.9 mm)
fl_rear  = pad_y + lead_off;                   // y of the flange rear face: 90.11
tip_y    = fl_rear + led_len;                  // y of the dome tip: 98.71 (TSAL6400 98.81)

// ---------------- Soldering jig ----------------
tol      = 0.2;
slot_w   = led_d + 2 * tol;      // 5.4: slot for the LED body, open downwards, round top
roof_z   = group == "V3.1.4" ? 5.80 : 3.1 + led_d_max / 2 + 0.02;  // 5.72: underside of the round slot top; a nominal LED (axis 2.95) has 0.27 mm play, the largest LED (flange 6.2, body 5.2) just touches
jig_top  = group == "V3.1.4" ? 13.25 : 8.0;   // V3.1.4: 1.6 mm above the receiver = 8 layers of 0.2 mm, so that the pocket has its exact depth when printed
roof_y0  = 91.9;                 // the roof starts 0.79 mm in front of the flange front face (flange front at 91.11, worst case 91.61)
edge_gap = 0.3;                  // gap between board edge and the part of the jig that reaches below the board top side
bar_y1   = 97.5;                 // outer face: the domes protrude 1.2 mm (check of the bend for all LEDs)
bar_z0   = -pcb_t;               // the bar ends level with the board bottom side
tooth_z0 = 0.3;                  // teeth and roof stay 0.3 mm above the board top side
boss_d   = 6.0;                  // as the screw bosses of the enclosure hood at the same holes
core_d   = 2.7;                  // M3 self-tapping, as the enclosure hood
jx0      = MH[0][0] - boss_d / 2;
jx1      = MH[1][0] + boss_d / 2;
// receiver U5 on V2.0: body 6.0 +-0.2 wide, lens 4.3 mm in front of the pin row, 1.3 mm behind it; clearance 0.2 / 0.5 mm
tsop_cut = [tsop_v20[0] - 3.4, tsop_v20[0] + 3.4, tsop_v20[1] - 1.3 - 0.5, tsop_v20[1] + 4.3 + 0.5];

label1 = group == "V2.0" ? "IR-RF Dev V2.0" : group == "V2.1" ? "IR-RF Dev V2.1-V2.8 / Pro V3" : "Multi-Controller Pro V3.1.4";
label2 = "IR LED 5 mm  solder jig";

// ---------------- Receiver U5 with bent leads (V3.1.4) ----------------
// TSOP4838 (Vishay 82459): body 6.0 x 6.95 x 4.1 mm, lens R 2.5, 5.6 deep with the lens, back 1.3 mm behind the leads (0.5 thick)
u5      = [18.288, 91.18];       // lead row
u5_out  = 1.55;                  // double bend of the leads outwards
u5_zb   = 4.70;                  // bottom of the body above the board
u5_back = u5[1] + u5_out - 1.55; // back of the body (y)
u5_axis = u5_zb + 4.25;          // lens axis
u5_top  = u5_zb + 6.95;          // top of the body: rests against the roof of the pocket when the board is turned over
module tsop_bent() {
  y = u5_back;
  translate([u5[0] - 3, y, u5_zb]) cube([6, 3.9, 6.95]);
  translate([u5[0] - 2.64, y + 3.8, u5_zb]) cube([5.28, 0.3, 1.65]);
  intersection() { translate([u5[0], y + 3.1, u5_axis]) sphere(r = 2.5); translate([u5[0] - 3, y + 3.85, u5_zb]) cube([6, 3, 7]); }
  for (i = [-1, 0, 1]) {
    translate([u5[0] + i * 2.54 - 0.32, u5[1], 0]) rotate([90, 0, 90]) linear_extrude(0.64)
      polygon([[-0.25, -3], [-0.25, 0.60], [1.30, 2.15], [1.30, u5_zb - 0.65], [1.80, u5_zb - 0.65], [1.80, 1.95], [0.25, 0.40], [0.25, -3]]);
    translate([u5[0] + i * 1.92 - 0.32, u5[1] + u5_out - 0.25, u5_zb - 1.3]) cube([0.64, 0.5, 1.35]);
    if (i != 0) translate([u5[0] + i * 2.23 - 0.63, u5[1] + u5_out - 0.25, u5_zb - 1.3]) cube([1.26, 0.5, 0.65]);
  }
}
// Holder at the left end of the jig, open downwards: roof on the top of the body, 0.2 mm beside and behind the body, 0.1 mm in front of it
module receiver_holder_() {
  x0 = u5[0] - 4.6; w = jx0 + 0.5 - x0;
  difference() {
    union() {
      translate([x0, u5_back - 1.4, 3.0]) cube([w, B + edge_gap - u5_back + 1.41, jig_top - 3.0]);
      translate([x0, B + edge_gap, bar_z0]) cube([w, bar_y1 - B - edge_gap, jig_top - bar_z0]);
    }
    translate([u5[0] - 3.2, u5_back - 0.2, bar_z0 - 1]) cube([6.4, 4.1 + 0.3, u5_top - bar_z0 + 1]);
    translate([u5[0] - 2.7, u5_back + 4, bar_z0 - 1]) cube([5.4, 10, u5_axis - bar_z0 + 1]);
    translate([u5[0], u5_back + 4, u5_axis]) rotate([-90, 0, 0]) cylinder(r = 2.7, h = 10, $fn = 96);
  }
}

module slot(x) {
  translate([x - slot_w / 2, 80, bar_z0 - 1]) cube([slot_w, 30, roof_z - slot_w / 2 - bar_z0 + 1]);
  translate([x, 80, roof_z - slot_w / 2]) rotate([-90, 0, 0]) cylinder(d = slot_w, h = 30, $fn = 96);
}

module solder_jig_fitted() {
  difference() {
    union() {
      translate([jx0, B + edge_gap, bar_z0]) cube([jx1 - jx0, bar_y1 - B - edge_gap, jig_top - bar_z0]);   // bar outside the board edge
      translate([jx0, roof_y0, tooth_z0]) cube([jx1 - jx0, B + edge_gap - roof_y0 + 0.01, jig_top - tooth_z0]);   // roof and teeth over the board
      for (m = MH) {
        translate([m[0], m[1], 0]) cylinder(d = boss_d, h = jig_top);                                     // boss on the board
        translate([m[0] - boss_d / 2, m[1], 0]) cube([boss_d, B + edge_gap - m[1] + 0.01, jig_top]);      // web to the bar
      }
    }
    for (x = leds) slot(x);
    for (m = MH) translate([m[0], m[1], -1]) cylinder(d = core_d, h = jig_top + 2);
    if (group == "V2.0") translate([tsop_cut[0], tsop_cut[2], bar_z0 - 1]) cube([tsop_cut[1] - tsop_cut[0], tsop_cut[3] - tsop_cut[2], jig_top - bar_z0 + 2]);
    // engraved labels on the top face (read from above when fitted)
    translate([(jx0 + jx1) / 2, 95.75, jig_top - 0.5]) linear_extrude(1) text(label1, size = 2.0, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    translate([(jx0 + jx1) / 2, 93.0, jig_top - 0.5]) linear_extrude(1) text(label2, size = 1.6, halign = "center", valign = "center", font = "Liberation Sans");
  }
  if (group == "V3.1.4") receiver_holder_();
}

// print pose: top face on the bed, slots open upwards -> no supports
module solder_jig_print() {
  translate([group == "V3.1.4" ? 4.6 - u5[0] : -jx0, bar_y1, jig_top]) rotate([180, 0, 0]) solder_jig_fitted();
}

// ---------------- Bent LED (board coordinates) ----------------
// worst = true: largest body, flange and length (for checks)
module bent_led(x, worst = false, dy = 0) {
  bd = worst ? led_d_max : led_d;  fd = worst ? fl_d_max : fl_d;  ft = worst ? 1.2 : fl_t;  ln = worst ? 8.9 : led_len;
  a  = fd / 2;  y0 = fl_rear + dy;
  translate([x, 0, a]) rotate([-90, 0, 0]) {
    translate([0, 0, y0]) cylinder(d = fd, h = ft);
    translate([0, 0, y0 + ft - 0.01]) cylinder(d = bd, h = ln - ft - bd / 2 + 0.01);
    translate([0, 0, y0 + ln - bd / 2]) sphere(d = bd);
  }
  // leads: horizontal at the axis, bend with centre-line radius bend_r + lead_w / 2, vertical down through the board
  rc = bend_r + lead_w / 2;
  for (s = [-1, 1]) translate([x + s * pitch / 2, 0, 0]) {
    translate([-lead_w / 2, pad_y + rc + dy, a - lead_w / 2]) cube([lead_w, y0 - pad_y - rc + 0.01, lead_w]);
    translate([0, pad_y + rc + dy, a - rc]) rotate([0, 90, 0]) rotate_extrude_quarter(rc);
    translate([-lead_w / 2, pad_y - lead_w / 2 + dy, -pcb_t - 1.5]) cube([lead_w, lead_w, a - rc + pcb_t + 1.5]);
  }
}
module rotate_extrude_quarter(rc) {
  // quarter torus around the x axis (after the rotation above), square lead cross-section
  rotate([0, 0, 180]) rotate_extrude(angle = 90, $fn = 24) translate([rc - lead_w / 2, -lead_w / 2]) square(lead_w);
}

// ---------------- Board and neighbouring parts (views and checks) ----------------
module board() {
  difference() {
    translate([0, 0, -pcb_t]) linear_extrude(pcb_t) offset(r = 3.05) offset(delta = -3.05) square(B);
    for (m = MH) translate([m[0], m[1], -5]) cylinder(d = 3.2, h = 10);
    for (x = leds) for (s = [-1, 1]) translate([x + s * pitch / 2, pad_y, -5]) cylinder(d = 1.0, h = 10, $fn = 16);
  }
}
module tsop(p) {   // TSOP4838 upright, lens towards +y (data sheet: 6.0 wide, 5.6 deep incl. lens, 8.25 high incl. 1 mm stand-off)
  translate([p[0] - 3.0, p[1] - 1.3, 1.0]) cube([6.0, 4.1, 6.95]);
  translate([p[0], p[1] + 2.8, 1.0 + 5.3]) rotate([-90, 0, 0]) cylinder(r = 2.5, h = 1.5);
}
module neighbours() {
  if (group == "V3.1.4") tsop_bent(); else tsop(group == "V2.0" ? tsop_v20 : tsop_v21);
  translate([12.00, 91.7, 0]) cube([1.56, 0.85, 0.8]);              // C12 beside the receiver
  translate([64.26, 39.37, 0]) cube([2.54, 46.99, 8.5]);            // J2 DevKit socket (Dev boards), 19 pins, ends at y = 86.36
  if (group != "V3.1.4") translate([62.96, 60, 11.0]) cube([28.0, 34.5, 1.6]);   // plugged DevKit PCB (Dev boards), 11 mm above the board; the V3.1.4 jig is used without the DevKit
  translate([59.08, 79.885, 0]) cube([6.6, 6.6, 7.7]);              // C28 (Pro V3.1) electrolytic capacitor 6.3 x 7.7 incl. base
  translate([66.28, 86.97, 0]) cube([1.6, 0.81, 0.55]);             // R44 (Pro V3.1) 0603
  translate([74.31, 64.67, 0]) cube([18.0, 25.5, 3.3]);             // U12 ESP32-S3-WROOM-1 (Pro)
  for (m = MH) translate([m[0], m[1], -pcb_t - 3.0]) cylinder(d = 5.5, h = 3.0);   // M3 screw heads below the board
}

// ---------------- Bending block ----------------
// Block coordinates: x across, y along the LED (+y = towards the bend, the LED points in -y), z up. The flange rear face rests against the stop at y = 0.
// The block frame is the board frame turned by 180 degrees: the anode (long lead, square pad = left pad on the board) lies in the channel at +x ("A").
// The LED axis lies at z = -0.1, the leads rest on the channel floor at z = -0.35 (lead centre on the axis).
bb_x    = 10;      // half width
bb_y0   = -12;     // open end of the LED groove
bb_z0   = -14;     // bottom
ch_w    = lead_w + 2 * 0.15;   // lead channel 0.8 mm
ch_z    = -0.35;               // channel floor
top_z   = 0.10;                // top face next to the channels
ch_y    = bend_free + bend_r;  // 3.5: vertical channel floor (lead centre at 3.75 = lead_off)
face_y  = ch_y + (top_z - ch_z);   // 3.95: front face of the block
led_ax  = -0.1;

function profile(yf, zt) = [[bb_y0, bb_z0], [yf - tan(springback) * (zt - bb_z0), bb_z0], [yf, zt], [bb_y0, zt]];
module rounded_profile(yf, zt) {
  // rounds the bend edge (radius bend_r); offset(r) after offset(delta) rounds only the convex corners
  offset(r = bend_r, $fn = 48) offset(delta = -bend_r) polygon(profile(yf, zt));
}
module prism(x0, x1, yf, zt) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) rounded_profile(yf, zt); }

module bend_block() {
  difference() {
    union() {
      difference() {
        prism(-bb_x, bb_x, face_y, top_z);
        for (s = [-1, 1]) translate([s * pitch / 2 - ch_w / 2, bb_y0 - 1, bb_z0 - 1]) cube([ch_w, 30, -bb_z0 + 3]);   // channels on top and down the front face
      }
      for (s = [-1, 1]) prism(s * pitch / 2 - ch_w / 2, s * pitch / 2 + ch_w / 2, ch_y, ch_z);   // channel floor with the bend edge
    }
    // LED body groove (d 5.4) and flange pocket (d 6.6, 1.5 long); stop face at y = 0
    translate([0, bb_y0 - 1, led_ax + 0.2]) rotate([-90, 0, 0]) cylinder(d = led_d + 0.4, h = -bb_y0 + 1 - 1.5 + 0.01, $fn = 96);
    translate([0, -1.5, led_ax + 0.1]) rotate([-90, 0, 0]) cylinder(d = fl_d_max + 0.4, h = 1.5, $fn = 96);
    // relief around the leads at the stop (resin under the flange up to 0.7 mm)
    translate([-2.1, -0.01, -1.0]) cube([4.2, 0.8, 2]);
    // engravings on the top face: anode side (long lead, square pad) and cathode side (flat on the flange)
    translate([ 5.3, 1.6, top_z - 0.5]) linear_extrude(1) text("A", size = 2.4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    translate([-5.3, 1.6, top_z - 0.5]) linear_extrude(1) text("K", size = 2.4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    translate([-6.6, -6.3, top_z - 0.5]) rotate([0, 0, 90]) linear_extrude(1) text("IR-RF V2.0+", size = 1.5, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    translate([ 6.6, -6.3, top_z - 0.5]) rotate([0, 0, 90]) linear_extrude(1) text("5 mm  L 3.75", size = 1.5, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
  }
}

// ---------------- Bending tool for the receiver (die, clamp, punch) ----------------
// The receiver lies on its back in the die, lens up, leads towards +y. The clamp holds the first 2.4 mm of the leads on the ridge, so that the
// body takes no force. Then the punch presses the leads down by 1.55 mm behind the ridge (45 degree). Leads at most 0.5 mm thick.
rb_a = 2.55;                          // start of the slope on the lower side of the leads, measured from the body
rb_s = 0.2;                           // shift of the slope on the upper side of the leads
module rb_yz(w) { rotate([90, 0, 90]) translate([0, 0, -w / 2]) linear_extrude(w) children(); }
module rb_die() {
  rb_yz(10.6) offset(r = 0.5, $fn = 48) offset(delta = -0.5) polygon([[0, -6], [0, 1.30], [rb_a, 1.30], [rb_a + u5_out, 1.30 - u5_out], [16, 1.30 - u5_out], [16, -6]]);
  translate([-7.2, -9, -6]) cube([14.4, 9.6, 6]);                                       // floor under the body
  for (s = [-1, 1]) translate([s * 6.2 - 1, 0, -6]) cube([2, 16, 11]);                  // guides for clamp and punch
  for (s = [-1, 1]) translate([s * 5.2 - 2, -9, -0.5]) cube([4, 9.01, 3]);              // 0.2 mm beside the body
}
module rb_clamp() { translate([-5, 0.2, 1.8]) cube([10, 2.2, 12]); }
module rb_punch() { rb_yz(10) polygon([[2.6, 9], [2.6, 1.85], [rb_a + rb_s, 1.85], [rb_a + rb_s + u5_out, 1.85 - u5_out], [15.8, 1.85 - u5_out], [15.8, 9]]); }
module tsop_in_die() { rotate([90, 0, 0]) translate([-u5[0], -u5_back, -u5_zb]) tsop_bent(); }

// LED in the bending block, leads already bent (view only)
module bent_led_in_block() {
  translate([0, 0, led_ax]) rotate([0, 0, 180]) translate([0, -fl_rear, -axis]) bent_led(0);
}

if (part == "bend_block")        translate([0, 0, -bb_z0]) bend_block();   // print pose: bottom on the bed, LED groove open upwards
if (part == "receiver_bend") {   // print pose: die bottom, side of the clamp and top of the punch on the bed
  translate([0, 0, 6]) rb_die();
  translate([14, 16, 9]) rotate([180, 0, 0]) rb_punch();
  translate([26, 2, 0]) cube([10, 12, 2.2]);          // clamp, lying flat
}
if (part == "receiver_bend_closed") { color([0.30, 0.45, 0.70]) rb_die(); color([0.95, 0.55, 0.15]) rb_punch(); color([0.35, 0.65, 0.35]) rb_clamp(); }
if (part == "solder_jig")        solder_jig_print();
if (part == "solder_jig_fitted") solder_jig_fitted();
if (part == "leds")              for (x = leds) bent_led(x);
if (part == "leds_worst")        for (x = leds, dy = [-0.3, 0.3]) bent_led(x, true, dy);
if (part == "neighbours")        neighbours();
if (part == "board")             board();
if (part == "view_bend") {
  color([0.30, 0.45, 0.70]) bend_block();
  color([0.55, 0.55, 0.85, 0.9]) bent_led_in_block();
}
if (part == "view_board") {
  color("SeaGreen") board();
  color([0.25, 0.25, 0.45]) for (x = leds) bent_led(x);
  color([0.15, 0.15, 0.15]) if (group == "V3.1.4") tsop_bent(); else tsop(group == "V2.0" ? tsop_v20 : tsop_v21);
  color([0.95, 0.55, 0.15]) solder_jig_fitted();
}
if (part == "view_board_nojig") {
  color("SeaGreen") board();
  color([0.25, 0.25, 0.45]) for (x = leds) bent_led(x);
  color([0.15, 0.15, 0.15]) if (group == "V3.1.4") tsop_bent(); else tsop(group == "V2.0" ? tsop_v20 : tsop_v21);
}
// checks: each must be empty
if (part == "check_jig_leds")       intersection() { solder_jig_fitted(); for (x = leds) bent_led(x); }
if (part == "check_jig_leds_worst") intersection() { solder_jig_fitted(); for (x = leds, dy = [-0.3, 0.3]) bent_led(x, true, dy); }
if (part == "check_jig_board")      intersection() { solder_jig_fitted(); translate([0, 0, -0.01]) board(); }
if (part == "check_receiver_bend")  intersection() { union() { rb_die(); rb_punch(); rb_clamp(); } tsop_in_die(); }
if (part == "check_jig_neighbours") intersection() { solder_jig_fitted(); neighbours(); }
