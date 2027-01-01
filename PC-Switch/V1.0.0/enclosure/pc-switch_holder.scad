// PC-Switch V1.0.0 - holder with cover for mounting inside a computer case
// Two parts: tray and cover. All dimensions in mm. Licence: CC BY-NC-SA 4.0
// Origin: lower left corner of the board (x, y), underside of the tray (z).
//
//   openscad -o pc-switch_tray.stl  -D "part=\"tray\""  pc-switch_holder.scad
//   openscad -o pc-switch_cover.stl -D "part=\"cover\"" pc-switch_holder.scad

part = "all";            // "tray", "cover" (print orientation) or "all" (overview, not for printing)

$fn = 48;
// --- board
bw = 61.5;  bh = 38.0;  bt = 1.6;
holes = [[3.7, 3.7], [57.9, 19.0]];
// --- holder
gap    = 0.5;            // clearance around the board
wall   = 2.0;
floor_ = 2.0;
stand  = 4.0;            // distance between the board and the floor; the pins reach 1.9 below the board
zb     = floor_ + stand; // underside of the board
zt     = zb + bt;        // top side of the board
split_ = zt - 0.1;       // joint between tray and cover
inner  = 8.8;            // distance between the board and the plate of the cover
plate  = 2.0;
ht     = zt + inner + plate;
rc     = 2.0;            // radius of the outer corners
core   = 2.7;            // core hole, an M3 screw cuts its own thread
tab    = 13;             // length of the mounting tabs

module box(x0, y0, x1, y1, z0, z1) { translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module outline(o) { offset(r = rc) offset(delta = o - rc) square([bw, bh]); }
module ring(z0, z1) { translate([0, 0, z0]) linear_extrude(z1 - z0) difference() { outline(gap + wall); offset(delta = gap) square([bw, bh]); } }
module txt(x, y, t, s = 3, a = "center", r = 0)
  translate([x, y, ht - 0.6]) rotate(r) linear_extrude(1) text(t, size = s, font = "Liberation Sans:style=Bold", halign = a, valign = "center");

module tray() {
  difference() {
    union() {
      linear_extrude(floor_) outline(gap + wall);
      ring(0, split_);
      for (h = holes) translate([h[0], h[1], 0]) cylinder(d = 7, h = zb);
      // supports: two corners without a screw, lower right corner, and below the gaps between the pin headers
      for (c = [[-gap, bh - 2.2], [bw - 2.0, bh - 2.2], [bw - 2.0, -gap]]) box(c[0], c[1], c[0] + 2.5, c[1] + 2.7, 0, zb);
      box(-gap, 20.2, 1.4, 22, 0, zb);
      for (y = [5, 33]) translate([45.45, y, 0]) cylinder(d = 2.6, h = zb);
      // mounting tabs
      for (x = [-gap - wall - tab, bw + gap + wall - 4]) translate([x, 12, 0]) linear_extrude(3) offset(r = 3) offset(delta = -3) square([tab + 4, 14]);
    }
    for (h = holes) translate([h[0], h[1], -1]) { cylinder(d = 3.4, h = 20); }
    // recesses for the screw heads
    for (h = holes) translate([h[0], h[1], -1]) cylinder(d = 6.2, h = 4.2);
    for (x = [-gap - wall - tab / 2 - 0.5, bw + gap + wall + tab / 2 + 0.5]) translate([x, 19, -1]) cylinder(d = 4.5, h = 6);
    // ventilation
    for (i = [0:4]) { box(10 + 4 * i, bh, 12 + 4 * i, bh + 5, floor_ + 0.6, zb - 0.2); box(33 + 4 * i, -5, 35 + 4 * i, 0, floor_ + 0.6, zb - 0.2); }
  }
  // one layer of 0.2 mm closes the hole for printing without supports; the screw pierces it
  for (h = holes) translate([h[0], h[1], 3.2]) cylinder(d = 6.2, h = 0.2);
}

module cover_up() {
  difference() {
    union() {
      ring(split_ + 0.1, ht);
      translate([0, 0, ht - plate]) linear_extrude(plate) outline(gap + wall);
      for (h = holes) translate([h[0], h[1], zt + 0.1]) cylinder(d = 6.4, h = ht - zt - 0.1);
      for (x = [10.0, 15.6]) translate([x, 4.3, zt + 3.0]) cylinder(d = 6.2, h = inner - 2.5);
    }
    for (h = holes) translate([h[0], h[1], zt - 1]) cylinder(d = core, h = inner + 1.8);
    // pin headers J4, J6 (case) and J5, J7 (mainboard)
    for (y = [5, 33]) box(30.8, y - 3.4, 60.1, y + 3.4, zt + 3, ht + 1);
    // J1 and terminal J2, open to the left for the wires
    box(1.0, 10.5, 5.3, 17.3, zt + 3, ht + 1);
    box(-9, 22.5, 8.0, 31.1, zt - 1, ht + 1);
    // USB-C, open downwards
    box(24 - 4.47 - 0.3, -9, 24 + 4.47 + 0.3, 1, zt - 1, zt + 3.26 + 0.3);
    // antenna cable, open downwards
    box(24.8, bh - 0.5, 28.3, bh + 9, zt - 1, zt + 5.5);
    // push buttons RESET and BOOT, status LED
    for (x = [10.0, 15.6]) translate([x, 4.3, zt]) cylinder(d = 3.4, h = 20);
    translate([3, 8.9, zt + 3]) cylinder(d = 3.0, h = 20);
    // ventilation above the voltage regulator and the module, and in the walls
    for (i = [0:4]) box(13.0 + 3.6 * i, 12.5, 14.8 + 3.6 * i, 21.5, zt + 3, ht + 1);
    for (i = [0:3]) box(13.0 + 3.6 * i, 26.5, 14.8 + 3.6 * i, 35.5, zt + 3, ht + 1);
    for (i = [0:3]) box(8 + 4 * i, bh, 10 + 4 * i, bh + 5, zt + 1.5, ht - plate - 1.2);
    for (i = [0:5]) box(33 + 4.2 * i, -5, 35 + 4.2 * i, 0, zt + 1.5, ht - plate - 1.2);
    // labels
    txt(45.4, 26.9, "CASE", 3); txt(38, 22.8, "J4", 2.6); txt(51, 22.8, "J6 USB", 2.6);
    txt(44, 11.2, "MAINBOARD", 3); txt(38, 15.3, "J5", 2.6); txt(51, 15.3, "J7 USB", 2.6);
    for (y = [3.7, 31.7]) txt(29.1, y, "1", 2.6);
    txt(13.6, 9.6, "RESET BOOT", 1.9); txt(9.8, 15.2, "+", 3); txt(9.8, 11.9, "-", 3); txt(10.2, 28.6, "-", 3); txt(10.2, 25.0, "+", 3);
    txt(4.5, 20.2, "5VSB", 2.4);
  }
}
module cover() { translate([0, 0, ht]) rotate([180, 0, 0]) cover_up(); }

if (part == "tray") tray();
else if (part == "cover") cover();
else if (part == "cover_up") cover_up();
else { tray(); translate([0, -12, 0]) cover(); }
