// Enclosure for the Smart Hub, board 100 x 100 x 1.6 mm, with a 60 x 60 x 15 mm fan in the lid.
// Material: ASA or ABS (heat resistance), not PLA.
// part = "base" | "base_deep" (8 mm deeper, for heatsinks on the underside of the board) | "lid" | "plunger" | "all" (preview) | "lid_pos" (assembled position) | "plunger_pos" | "check" (must be empty)
// Usage: openscad -o smart_hub_lid.stl -D "part=\"lid\"" smart_hub.scad
//
// Board coordinates in mm: origin at the front left board corner, ports 1 to 4 on the front edge (y = 0),
// PD IN, HOST and PROG on the rear edge (y = 100).
//
// Air path: the fan blows from above onto the middle of the board, where there are no parts. The air flows outwards over the
// converters. One part leaves through the slots in the side walls and in the rear wall, the other part flows through the gap
// at the left and right board edge under the board and leaves through the slots in the base. The enclosure therefore needs
// feet of at least 5 mm height; it must not stand on a carpet.
//
// Construction as the other enclosures (gehaeuse_lib.scad): base with standoffs, hood with screw bosses, four M3 x 16
// socket head cap screws from below. Printing: base flat, hood upside down, no supports.
include <gehaeuse_lib.scad>
part = "all";

BX = 100; BY = 100; R = 2;
MH = [[4, 4], [96, 4], [4, 96], [96, 96]];
STUETZEN = [];
Hin = 27;                 // inner height above the board: 12 mm air + 15 mm fan
cs  = 3.6;                // air gap at the left and right board edge (front and rear: c = 0.6)

// The library uses the same gap on all sides. These two definitions replace the ones of the library.
module cavity2d() { rsq(-cs, -c, BX + cs, BY + c, R + c); }
module outer2d()  { rsq(-cs - t, -c - t, BX + cs + t, BY + c + t, R + c + t); }

// ---------- Connectors ----------
ports = [26, 42, 58, 74];                      // J101 ... J401
leds  = [34, 50, 66, 82];
rear  = [[13.8, "PD IN"], [45.2, "HOST"], [88, "PROG"]];
usb_w = 9.7;  usb_h = 3.7;                     // opening: shell 8.94 x 3.3
web   = 1.0;                                   // wall in front of the receptacles
pz0 = -3.5; pz1 = 6.8;                         // recess for the grip of the plug, axis at 1.65
pocket_front = [17.5, 86.5];
pocket_rear  = [for (r = rear) [max(r[0] - 8.5, 3), min(r[0] + 8.5, 97)]];
// openings: front as one cut per port, from the lower edge of the hood; the base wall closes them below the board
openings = concat([for (x = ports) ["B", x - usb_w / 2, x + usb_w / 2, usb_h]], [for (r = rear) ["T", r[0] - usb_w / 2, r[0] + usb_w / 2, usb_h]]);
mauern   = [for (o = openings) [o[0], o[1], o[2], -0.25]];
module recess(side, x0, x1) {                  // pocket for the grips, cut from hood and base
  y = side == "B" ? -c - t - 1 : BY + c + web;
  translate([x0, y, z_pcb_top + pz0]) cube([x1 - x0, t - web + 1, pz1 - pz0]);
}
module recesses() { recess("B", pocket_front[0], pocket_front[1]); for (p = pocket_rear) recess("T", p[0], p[1]); }

// ---------- Status LEDs: opening in the front wall, a sloped face above the LED reflects the light forwards ----------
module led_body(x) {
  translate([x + 2.4, 0, z_pcb_top]) rotate([0, -90, 0]) linear_extrude(4.8)
    polygon([[1.1, 3.9], [2.0, 3.9], [6.6, -0.7], [1.1, -0.7]]);          // (height, y), 45 degree towards the lid
}
module led_cut(x) {
  hull() {
    translate([x - 1.7, -c - 0.01, z_pcb_top - 0.05]) cube([3.4, 0.01, 4.0]);
    translate([x - 1.7, 3.2, z_pcb_top - 0.05]) cube([3.4, 0.01, 1.25]);
  }
  translate([x, -c + 1, z_pcb_top + 2.0]) rotate([90, 0, 0]) cylinder(d = 2.6, h = t + 2, $fn = 32);
}

// ---------- Fan ----------
fan = 60; fan_h = 15; fan_c = [50, 50]; fan_hole = 50; fan_d = 57;
module grille() {
  translate([fan_c[0], fan_c[1], z_pcb_top + Hin - 1]) linear_extrude(top_t + 2) difference() {
    circle(d = fan_d, $fn = 96);
    for (d = [18 : 12 : fan_d - 4]) difference() { circle(d = d + 1.8, $fn = 96); circle(d = d - 1.8, $fn = 96); }
    circle(d = 9);
    for (a = [0 : 60 : 300]) rotate(a) translate([0, -1.2]) square([fan_d, 2.4]);
  }
  for (x = [-1, 1], y = [-1, 1]) translate([fan_c[0] + x * fan_hole / 2, fan_c[1] + y * fan_hole / 2, z_pcb_top + Hin - 1]) cylinder(d = 5.4, h = top_t + 2, $fn = 32);   // clearance for the usual self-tapping fan screws (5 mm)
}

// ---------- Air slots ----------
sl_z0 = 1.0; sl_z1 = 11.0;
module side_slots() {
  for (y = [24 : 4.5 : 94]) translate([-cs - t - 1, y, z_pcb_top + sl_z0]) cube([t + 2, 2, sl_z1 - sl_z0]);
  for (y = [28.5 : 4.5 : 94]) translate([BX + cs - 1, y, z_pcb_top + sl_z0]) cube([t + 2, 2, sl_z1 - sl_z0]);
  for (x = [57 : 4.5 : 76]) translate([x, BY + c - 1, z_pcb_top + sl_z0]) cube([2, t + 2, sl_z1 - sl_z0]);
}
module base_slots() { for (x = [25.5 : 5.5 : 73]) for (y = [27, 52]) translate([x, y, -1]) cube([2.8, 21, base_t + 2]); }
feet = [[17, 14], [83, 14], [17, 86], [83, 86]];
module feet_marks() { for (f = feet) translate([f[0], f[1], -0.01]) cylinder(d = 10.6, h = 0.45); }

// ---------- Buttons: BOOT (SW1) with plunger, RESET (SW2) through a narrow hole ----------
sw = [[96.6, 12], [96.6, 20]]; sw_h = 1.5;
tube_z = [4.2, 2.6];                           // lower end of the tubes above the board
module tubes() {
  intersection() {
    union() {
      translate([sw[0][0], sw[0][1], z_pcb_top + tube_z[0]]) cylinder(d = 6.4, h = Hin - tube_z[0] + 0.1);
      translate([sw[1][0], sw[1][1], z_pcb_top + tube_z[1]]) cylinder(d = 5.4, h = Hin - tube_z[1] + 0.1);
    }
    translate([0, 0, z_pcb_top]) linear_extrude(Hin + 0.1) cavity2d();
  }
}
module tube_holes() {
  translate([sw[0][0], sw[0][1], z_pcb_top]) cylinder(d = 3.7, h = Hin + top_t + 1);
  translate([sw[1][0], sw[1][1], z_pcb_top]) cylinder(d = 2.2, h = Hin + top_t + 1, $fn = 24);
}
plunger_l = Hin + top_t - sw_h - 0.2 + 1.0;    // 0.2 mm play above the button, 1 mm above the lid
module plunger() { stoessel(plunger_l, 3.2); }

// ---------- Supports from the lid onto the receptacles ----------
// Receptacle CX90B2: front face 0.5 mm in front of the board edge, 3.3 mm high, rear face 7.65 mm behind the edge
halter = concat([for (x = ports) ["B", x - 2.5, x + 2.5, halter_wand, 6.5, cs_bottom(3.35, Hin)]],
                [for (r = rear) ["T", r[0] - 2.5, r[0] + 2.5, halter_wand, 6.0, cs_bottom(3.35, Hin)]]);

// ---------- Markings ----------
module marks() {
  for (i = [0 : 3]) wall_marking(["B", ports[i], 11, str(i + 1), 5]);
  for (r = rear) wall_marking(["T", r[0], 14.5, r[1], 3.6]);
  wall_marking(["T", 13.8, 10.0, "20V 5A", 3.0]);
  lid_marking(["SMART HUB", 50, 11, 6], Hin);
  lid_marking(["BOOT", 91.5, 12, 3, "right"], Hin);
  lid_marking(["RESET", 91.5, 20, 3, "right"], Hin);
}

module hub_base() {
  difference() {
    base([], mauern);
    base_slots();
    feet_marks();
    recesses();
  }
}
// ---------- Deep base ("base_deep"): replaces the base if heatsinks (14 x 14 x 10 mm) are attached to the underside of the board ----------
// The hood and the plunger stay the same. The floor is 8 mm lower: 13 mm under the board, 10.3 mm for heatsink and tape, 2.7 mm air.
// The air enters through the gap at the left and right board edge, passes the heatsinks and leaves through the slots in the floor.
// Screws: M3 x 25 instead of M3 x 16. Printing: flat on the floor, no supports.
deep = 8;
module base_slots_deep() {
  for (x = [25.5 : 5.5 : 73]) for (y = [[8, 15], [27, 21], [52, 21], [77, 16]]) translate([x, y[0], -deep - 1]) cube([2.8, y[1], base_t + 2]);
}
module hub_base_deep() {
  difference() {
    union() {
      translate([0, 0, -deep]) linear_extrude(base_t) outer2d();
      translate([0, 0, -deep + base_t - 0.01]) linear_extrude(deep + 0.01) ring2d();
      // ledge for the centring rim, 45 degree on its lower side
      difference() {
        translate([0, 0, 0.2]) linear_extrude(base_t - 0.2) offset(0.01) cavity2d();
        hull() {
          translate([0, 0, 0.19]) linear_extrude(0.01) cavity2d();
          translate([0, 0, 2.0]) linear_extrude(0.01) offset(-1.8) cavity2d();
        }
        translate([0, 0, 1.99]) linear_extrude(base_t) offset(-1.8) cavity2d();
      }
      translate([0, 0, base_t - 0.01]) linear_extrude(2) difference() { offset(-0.3) cavity2d(); offset(-1.8) cavity2d(); }
      for (m = MH) translate([m[0], m[1], -deep + base_t - 0.01]) { cylinder(d = 7, h = so_h + deep + 0.01); intersection() { cylinder(d1 = kopf_d + 4.4, d2 = 7, h = 2.5); translate([-m[0], -m[1], 0]) linear_extrude(3) offset(-0.3) cavity2d(); } }
      for (m = mauern) mauer(m);
    }
    translate([0, 0, -deep]) { boden_schrauben(); feet_marks(); }
    base_slots_deep();
    recesses();
  }
}
module hub_lid() {
  hood(Hin, openings, halter = halter) {
    union() { for (x = leds) led_body(x); tubes(); }
    union() { grille(); side_slots(); recesses(); for (x = leds) led_cut(x); tube_holes(); marks(); }
  }
}
module plunger_pos() { translate([sw[0][0], sw[0][1], z_pcb_top + sw_h + 0.2]) plunger(); }

if (part == "base") hub_base();
if (part == "base_deep") translate([0, 0, deep]) hub_base_deep();
if (part == "check_deep") intersection() { hub_base_deep(); hub_lid(); }
if (part == "lid") druck_lage(Hin) hub_lid();
if (part == "lid_pos") hub_lid();
if (part == "plunger") plunger();
if (part == "plunger_pos") plunger_pos();
if (part == "all") { hub_base(); translate([0, 0, 40]) hub_lid(); translate([0, 0, 20]) plunger_pos(); }
if (part == "check") { intersection() { hub_base(); hub_lid(); } intersection() { hub_lid(); plunger_pos(); } }
