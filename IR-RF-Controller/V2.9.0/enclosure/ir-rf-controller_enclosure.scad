// Enclosure for the IR-RF-Controller V2.9.0 (board 56 x 50 mm). Design, not printed yet.
// part = "base" | "lid" | "button" | "boot_button" | "light_pipe" | "all" | "check_lid" | "check_base"
// Coordinates as on the board: x to the right, y from the rear wall (sockets) to the front, z = 0 is the top side of the board.
// Material: ASA or ABS. Four countersunk screws M3 x 12 from below, four threaded inserts M3 (outer diameter 4.6 mm, 5.7 mm long) in the lid.
part = "all";
brand = true;                                   // small lettering "RamsetTV" on the lid; false only for the preview picture
$fn = 64; e = 0.01;
W = 56; D = 50; pcb = 1.6;                      // board
gap = 0.4; wall = 2.6; lap = 1.2;               // clearance to the board, wall, inner half of the joint (outer half 1.25 mm)
o = gap + wall;                                 // outer face: 3.0 mm outside the board edge, USB-C and 3.5 mm socket end 0.2 mm inside
floor_t = 2.0; stand = 4.0; top_z = 17.4; lid_t = 2.0;
zp = 1.63;                                      // joint: middle of the USB-C shell (3.26 mm high)
zb = -pcb - stand - floor_t;                    // underside
fit = 0.15;                                     // clearance between base and lid
op = 0.20;                                      // clearance of every opening to its part, per side
screws = [[3.6, 4], [52.4, 4], [3.75, 30.4], [52.25, 30.4]];
usb = [22.7, 8.94, 3.26];                       // J1: centre, width, height of the shell
jack = [34.4, 5.0, 2.5];                        // J7: centre, collar diameter, axis height
sma = [10.8, 45.2]; sma_z = 6.5; sma_d = 6.35; cube_y = 4.94;   // J5, J6: axis height, thread, front face of the cube
rx = [4.9, 5.55];                               // U5: centre, height of the lens axis
leds = [[1.75, 38.1, 270], [2.45, 42.8, 230], [11.55, 48.45, 195], [16.42, 48.5, 180], [47.78, 48.5, 180], [52.6, 48.4, 165], [53.55, 42.8, 130], [54.25, 38.1, 90]];
key = [15.75, 28.57]; boot = [44.21, 35.04]; sw_h = 1.5;
lamps = [[13.6, 38.3], [42.99, 28.73]]; lamp_h = 1.1;
font = "Fira Sans Condensed:style=Bold";

module slab(g, z0, z1, r) translate([0, 0, z0]) linear_extrude(z1 - z0) offset(r) translate([-g + r, -g + r]) square([W + 2 * g - 2 * r, D + 2 * g - 2 * r]);
module at(p) translate([p[0], p[1], 0]) children();
// light opening of one IR LED: starts at the lens, widens by 25 degrees to each side
module beam(l) translate([l[0], l[1], 1.15]) rotate([0, 0, l[2] + 180]) hull() {
  translate([-1.45, 0.9, -1.15]) cube([2.9, 0.1, 2.3 + op]);
  translate([-1.25 - 2.8, 6.9, -1.15 - 1.6]) cube([2.5 + 5.6, 0.1, 2.3 + 3.2]); }
module rear(x, z, d, y0 = -o - 1, y1 = 0) translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0);
module openings() {
  translate([usb[0] - usb[1] / 2 - op, -o - 1, -op]) cube([usb[1] + 2 * op, 6, usb[2] + 2 * op]);
  rear(jack[0], jack[2], jack[1] + 2 * op);
  for (x = sma) rear(x, sma_z, sma_d + 2 * op, y1 = cube_y + 1);
  translate([rx[0], D - 1, rx[1]]) rotate([-90, 0, 0]) cylinder(d = 5.0 + 2 * op, h = 5);
  translate([rx[0] - 3 - op, D - 1, 1.1]) cube([6 + 2 * op, 2.1 + op, 7.4]);           // pocket for the body of the receiver, 1.7 mm wall remains
  for (l = leds) beam(l);
  for (x = [13.03, 51.12]) translate([x - 0.8, D + gap - 1, -op]) cube([1.6, 1.1, 2.3 + 2 * op]);           // corners of the two turned LEDs, 0.1 mm into the inner wall
  translate([jack[0] - 3.3, -gap - 0.2, -op]) cube([6.6, 1, 5.2 + op]); }              // 0.2 mm more room in front of the body of J7
// raised parts of the base wall: they close the lower half of the round holes
module cheeks(c) {
  for (x = sma) translate([x - 4.6 - c, -o - e, zp - 2]) cube([9.2 + 2 * c, wall + 2 * e, sma_z - zp + 2 + c]);
  translate([jack[0] - 3.9 - c, -o - e, zp - 2]) cube([7.8 + 2 * c, wall + 2 * e, jack[2] - zp + 2 + c]);
  translate([rx[0] - 4.4 - c, D + gap - e, zp - 2]) cube([8.8 + 2 * c, wall + 2 * e, rx[1] - zp + 2 + c]); }

module base() difference() {
  union() {
    difference() { slab(o, zb, zp, 3); slab(gap, zb + floor_t, zp + 1, 0.6); slab(gap + lap + fit, zp - 1.5 - fit, zp + 1, 1.7); }
    for (s = screws) at(s) translate([0, 0, zb + 1]) cylinder(d = 7.0, h = floor_t + stand - 1);
    intersection() { cheeks(0); slab(o, zb, 20, 3); } }
  openings();
  for (s = screws) at(s) { translate([0, 0, zb - 1]) cylinder(d = 3.4, h = 20); translate([0, 0, zb - e]) cylinder(d1 = 6.6, d2 = 3.4, h = 1.7); } }

module lid() difference() {
  union() {
    difference() { union() { slab(o, zp, top_z, 3); slab(gap + lap, zp - 1.5, zp + 1, 1.7); } slab(gap, zp - 3, top_z - lid_t, 0.6); }
    for (s = screws) at(s) translate([0, 0, 0.05]) cylinder(d = 6.4, h = top_z - 1);
    // columns stand against the side walls
    for (s = screws) translate([s[0] < W / 2 ? -gap - 1 : s[0], s[1] - 1.5, zp + 1]) cube([s[0] < W / 2 ? s[0] + gap + 1 : W - s[0] + gap + 1, 3, top_z - zp - 2]);
    // support in front of the SMA cubes: takes the force of the nut
    for (x = sma) translate([x - 4.6, -gap - 0.5, sma_z]) cube([9.2, cube_y - op + gap + 0.5, top_z - sma_z - 1]);
    // hold-down on USB-C and 3.5 mm socket
    translate([usb[0] - 3, -gap - 0.5, usb[2] + 0.2]) cube([6, 4.5, top_z - usb[2] - 1]);
    translate([jack[0] - 2, -gap - 0.5, 5.2]) cube([4, 5, top_z - 6]);
    at(key) translate([0, 0, 4.2]) cylinder(d = 11.2, h = top_z - 5);
    at(boot) translate([0, 0, 4.2]) cylinder(d = 9.2, h = top_z - 5);
    for (l = lamps) at(l) translate([0, 0, 4.2]) cylinder(d = 6.2, h = top_z - 5); }
  difference() { cheeks(fit); translate([0, 0, 0]) for (x = [0]) cube(0); }
  openings();
  for (s = screws) at(s) { translate([0, 0, -1]) cylinder(d = 4.0, h = 7.7); translate([0, 0, -1]) cylinder(d = 3.4, h = 11); }
  at(key) { translate([0, 0, 0]) cylinder(d = 6.4, h = 30); translate([0, 0, 0]) cylinder(d = 8.6, h = 9.4); }
  at(boot) { translate([0, 0, 0]) cylinder(d = 4.4, h = 30); translate([0, 0, 0]) cylinder(d = 6.6, h = 9.4); }
  for (l = lamps) at(l) { translate([0, 0, 0]) cylinder(d = 3.0 + 2 * op, h = 30); }
  engraving(); }

module engraving() {
  if (brand) translate([W - 0.5, 0.5, top_z - 0.5]) linear_extrude(2) text("RamsetTV", size = 3, font = font, halign = "right", valign = "baseline");
  translate([W / 2, 12, top_z - 0.5]) linear_extrude(2) text("IR-RF-Controller", size = 4, font = font, halign = "center", valign = "center");
  translate([key[0], key[1] - 7.2, top_z - 0.5]) linear_extrude(2) text("BUTTON", size = 2.8, font = font, halign = "center", valign = "center");
  translate([boot[0], boot[1] + 5.8, top_z - 0.5]) linear_extrude(2) text("BOOT", size = 2.8, font = font, halign = "center", valign = "center");
  translate([lamps[0][0] - 3.2, lamps[0][1], top_z - 0.5]) linear_extrude(2) text("PWR", size = 2.8, font = font, halign = "right", valign = "center");
  translate([lamps[1][0] + 3.2, lamps[1][1], top_z - 0.5]) linear_extrude(2) text("STATUS", size = 2.8, font = font, halign = "left", valign = "center");
  // size 2.2 and the outer texts moved outwards by 0.8 mm: at least 1.3 mm between the four texts
  for (t = [[sma[0] - 0.8, "433 MHz"], [usb[0], "USB-C 5 V"], [jack[0], "IR OUT"], [sma[1] + 0.8, "868 MHz"]])
    translate([t[0], -o + 0.5, 14.2]) rotate([90, 0, 0]) linear_extrude(2) text(t[1], size = 2.2, font = font, halign = "center", valign = "center"); }

// plungers: inserted into the lid from below, held by the collar
module button() { cylinder(d = 6.0, h = top_z + 0.8 - sw_h - 0.15); cylinder(d = 8.2, h = 7.0); }
module boot_button() { cylinder(d = 4.0, h = top_z - 0.8 - sw_h - 0.15); cylinder(d = 6.2, h = 7.0); }      // 0.8 mm below the surface: press with a pen
module light_pipe() { cylinder(d = 3.0, h = top_z - lamp_h - 0.4); cylinder(d = 4.6, h = 2.5); }

if (part == "base") base();
if (part == "lid") lid();
if (part == "button") button();
if (part == "boot_button") boot_button();
if (part == "light_pipe") light_pipe();
if (part == "all") { color("dimgray") base(); color("lightgray", 0.6) lid(); }
