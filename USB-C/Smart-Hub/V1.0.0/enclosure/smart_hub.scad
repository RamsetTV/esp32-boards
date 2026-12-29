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
include <rahmen_lib.scad>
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
// Every opening is closed around its connector: lower half in the base, upper half in the hood, 0.2 mm clearance (rahmen_lib.scad).
// The receptacles end 0.5 mm in front of the board edge. A shallow recess, 1.0 mm deep, gives room for thick plugs; inside it a pocket
// (12.8 x 6.8 mm) lets the grip of a plug (up to 12.35 x 6.5 mm, USB Type-C specification) reach the receptacle.
// PORT 1 to 4, HOST and PD IN: Hirose CX90B2-24P. PROG: HRO TYPE-C-31-M-12 (shell from 0.06 to 3.26 mm above the board).
function usb_m12(u) = ["usb", u, 1.66, 8.94, 3.20, 1.28];
zj = 1.6;                                      // parting line of the front: middle of the receptacles and of the LED holes
pz0 = -3.5; pz1 = 6.8; pd = -1.8;              // recess: lower and upper edge, depth (leaves 1.2 mm of the wall)
front_u = [17.5, 86.5];
frames = [
  ["B", front_u[0], front_u[1], zj, concat([for (x = ports) fr_usb_cx90b2(x)], [for (x = leds) ["rund", x, zj, 1.4]]), -0.5, fr_grip, 0, [front_u[0], front_u[1], pz0, pz1, pd]],
  ["T", 5.3, 22.3, zj, [fr_usb_cx90b2(rear[0][0])], -0.5, fr_grip, 0, [5.3, 22.3, pz0, pz1, pd]],
  ["T", 36.7, 53.7, zj, [fr_usb_cx90b2(rear[1][0])], -0.5, fr_grip, [0, 1.0, 3.1], [36.7, 53.7, pz0, pz1, pd]],
  ["T", 79.5, 96.5, 1.66, [usb_m12(rear[2][0])], -0.5, fr_grip, [0, 1.2, 3.2], [79.5, 96.5, pz0, pz1, pd]]];
// Ribs behind the joint: [side, from, to, depth]. Front: between the receptacles and the light chambers of the LEDs.
// PD IN: beside the receptacle; thinner in front of the diode D1, which stands 0.7 mm behind the board edge.
ribs = concat([for (x = ports) each [["B", x - (x == ports[0] ? 9.1 : 5.7), x - 4.7, 0.9], ["B", x + 4.7, x + 5.7, 0.9]]], [["B", leds[3] + 2.3, 87.1, 0.9]],
              [["T", 4.3, 9.1, 1.0], ["T", 18.5, 20.3, 1.0], ["T", 20.2, 23.3, 0.5]]);
module joint_ribs() { for (q = ribs) fr_schuerze([q[0], q[1] + fr_cover, q[2] - fr_cover, zj, []], [0, q[3], 3.1]); }
// Vertical joints at the ends of the frames: a tongue of the base stands behind the wall of the hood, so nobody looks through them.
// Wall 2.2 mm: 1.2 mm hood, 0.2 mm gap, 0.8 mm tongue.
module tongues(cut = false) {
  g = cut ? 0.2 : 0;
  for (e = frames, u = [e[1], e[2]]) {
    a = u == e[1] ? u - 0.8 - g : u - 0.6; b = u == e[1] ? u + 0.6 : u + 0.8 + g;
    fr_box(e[0], a, b, -c - 0.8 - g, cut ? -c + 0.05 : -c, base_t - z_pcb_top - (cut ? 1 : 0.01), e[3] + (cut ? fr_joint / 2 : -fr_joint / 2));
  }
}

// ---------- Status LEDs: round hole in the joint of the front wall, a sloped face above the LED reflects the light forwards ----------
module led_body(x) {
  translate([x + 2.4, 0, z_pcb_top]) rotate([0, -90, 0]) linear_extrude(4.8)
    polygon([[0.3, 4.05], [2.0, 4.05], [6.75, -0.7], [1.1, -0.7], [1.1, 3.25], [0.3, 3.25]]);     // (height, y), 45 degree towards the lid; closed behind the LED
}
module led_cut(x) {                            // light chamber; the hole in the wall belongs to the frame
  hull() {
    translate([x - 1.7, -c - 0.01, z_pcb_top - 0.05]) cube([3.4, 0.01, 4.0]);
    translate([x - 1.7, 3.2, z_pcb_top - 0.05]) cube([3.4, 0.01, 1.25]);
  }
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
    union() { base([], []); fr_base_add(frames); tongues(); }
    base_slots();
    feet_marks();
    fr_base_cuts(frames);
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
      fr_base_add(frames);
      tongues();
    }
    translate([0, 0, -deep]) { boden_schrauben(); feet_marks(); }
    base_slots_deep();
    fr_base_cuts(frames);
  }
}
module hub_lid() {
  hood(Hin, [], halter = halter) {
    union() { for (x = leds) led_body(x); tubes(); joint_ribs(); fr_hood_add(frames); }
    union() { grille(); side_slots(); fr_hood_cuts(frames); tongues(true); fr_box("B", front_u[0], front_u[1], -c - t - 1, -0.1, base_t - z_pcb_top - 1, zj + fr_joint / 2); for (x = leds) led_cut(x); tube_holes(); marks(); }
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
