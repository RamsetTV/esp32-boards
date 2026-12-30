// Flat enclosure for the USB-C Smart Plug 100 / 240: tray, plate, grille and lid. Uses the modules of smart_plug_lib.scad.
// The tray carries the lower half of the receptacle opening, the heat sinks and, with fan_bay = true, a fan 30 x 30 x 6.5 to 7.5 mm
// that lies below the cable plug. The fan blows into the tray; the air leaves through the slots in the long side at the large heat sinks.
// The plate lies between heat sinks and board. It sets the distance of 1.25 mm for the thermal pads.
// Printing: tray, plate and grille flat, lid upside down. No supports.
zf   = -sink_hs - 0.2;                 // top of the floor of the tray
zb   = zf - 1.05;                      // lowest face
fan_s = 30; fan_t = 6.5;               // Sunon MF30060V1-1000U-G99: 30 +-0.5 x 6.5 +-0.3 mm; also Same Sky CFM-3007CF-085-264-20: 30 +-0.3 x 7.5 +-0.3 mm
bay_top = -0.3;                        // stays below cable plugs up to 8 mm high
gr_t = 1.0;                            // grille
bay_w = 1.2;
fx1 = -1.9; fx0 = fx1 - fan_s - 0.6;   // room for the fan
bx0 = fx0 - bay_w;                     // outer end of the fan bay
fcx = (fx0 + fx1) / 2; fcy = 15;
fan_z = bay_top - gr_t - fan_t;        // lower face of the fan
gaps = [for (i = [0 : 3]) (sink_x[i] + sink_a + sink_x[i + 1]) / 2];
module fan2d(e = 0) { rsq(bx0 + e, yo0 + e, 8, yo1 - e, 2.0); }
module bay_solid() { hull() { translate([0, 0, zb]) linear_extrude(0.01) fan2d(fase); translate([0, 0, zb + fase]) linear_extrude(bay_top - zb - fase - 0.3) fan2d(); translate([0, 0, bay_top - 0.01]) linear_extrude(0.01) fan2d(0.3); } }
module tray() {
  difference() {
    union() {
      difference() {
        union() { cham(zb, z_lap, true, false); if (fan_bay) intersection() { bay_solid(); box3(bx0 - 1, -50, -50, xo0 + 4, 80, 50); } }
        translate([0, 0, zf]) linear_extrude(60) cav2d();
        box3(80, 20.3, zf, 81.15, 29.8, 0);                                        // the small heat sink reaches 0.8 mm below the end wall
        if (fan_bay) {
          box3(fx0, fcy - 15.65, zf, xo0 - 0.0, fcy + 15.65, 20);
          for (y = [[fcy - 15.65, 6.2], [7.8, 22.2], [23.8, fcy + 15.0]]) box3(xo0 - 1, y[0], zf, 0, y[1], -0.7);      // passage below the end wall, two pillars
        }
      }
      base_upper();
      // ribs between the large heat sinks: carry the plate and close the gaps for the air
      for (x = gaps) box3(x - 0.6, -c_y - 0.1, zf - 0.1, x + 0.6, 15.4, 0);
      for (x = [-c_x - 0.1, BX + c_x - 0.65]) box3(x, -c_y - 0.1, zf - 0.1, x + 0.75, 2.2, 0);
      for (x = [13, 30, 63.5]) box3(x - 0.6, 28.8, zf - 0.1, x + 0.6, BY + c_y + 0.1, 0);
      // rests of the heat sinks
      for (x = sink_x) for (d = [2.0, 11.4]) box3(x + d, 1.5, zf - 0.1, x + d + 0.6, 14, -sink_hs + 0.1);
      for (x = kb_x) for (d = [1.6, 5.6]) box3(x + d, 24.0, zf - 0.1, x + d + 1.6, 25.4, -kb_h + 0.1);
      box3(kb_x[0] + kb + 0.35, 23.9, zf - 0.1, kb_x[0] + kb + 1.95, 25.5, -2);
      box3(kb_x[1] - 1.95, 27.4, zf - 0.1, kb_x[1] - 0.35, 29.0, -2);
      for (x = sink_x) for (d = [1.0, 11.4]) box3(x + d, 15.1, zf - 0.1, x + d + 1.6, 16.3, -sink_hs + 3);
      if (fan_bay) {
        for (x = [fx0 - 0.1, fx1 - 3.4]) for (y = [fcy - 15.75, fcy + 12.25]) box3(x, y, zf - 0.1, x + 3.5, y + 3.5, bay_top - gr_t - 8.2);      // posts: room for fans up to 7.5 +-0.3 mm; foam 1 mm below a fan of 7.5 mm, 2 mm below a fan of 6.5 mm
        for (x = [20, 38, 57]) for (y = [25.2, 28.2]) box3(x, y, zf - 0.1, x + 1.2, y + 0.9, zf + 3.5);                            // guide of the wires
        translate([fx0, fcy - 6, bay_top - 0.55]) rotate([-90, 0, 0]) linear_extrude(12) polygon([[-0.1, -0.35], [0.3, 0], [-0.1, 0.4]]);   // ridge that holds the grille
      }
    }
    openings();
    j1_x(xo0 - 1, 0) fr_auf(j1_k);
    // air slots at the large heat sinks, in line with the gaps between the pins
    for (x = sink_x) for (i = [0 : 3]) box3(x + 1.5 + 3.125 * i - 0.15, yo0 - 1, zf + 0.4, x + 1.5 + 3.125 * i + 1.775, -c_y + 0.01, -0.8);
    if (!fan_bay) for (x = [12, 16.4, 20.8, 25.2, 32.4, 36.8, 62, 66.4]) box3(x, BY + c_y - 0.01, zf + 0.4, x + 2.4, yo1 + 1, -0.8);
    if (!fan_bay) for (x = sink_x) for (i = [0 : 3]) box3(x + 1.5 + 3.125 * i, 1.0, zb - 1, x + 1.5 + 3.125 * i + 1.6, 14.5, zf + 0.01);
  }
}
module plate() {
  difference() {
    union() {
      linear_extrude(floor_t) offset(-0.15) cav2d();
      intersection() { union() { for (r = rails) box3(r[0], r[1], floor_t - 0.01, r[2], r[3], z_pb); box3(-1, j1_y - 7, floor_t - 0.01, 0.3, j1_y + 7, z_pb); } linear_extrude(9) offset(-0.15) cav2d(); }
    }
    pad_windows();
    for (p = pockets) box3(p[0], p[1], floor_t - 0.4, p[2], p[3], 50);
    for (p = pockets_deep) box3(p[0], p[1], floor_t - 0.6, p[2], p[3], 50);
  }
}
module grille() {
  z0 = bay_top - gr_t;
  difference() {
    union() {
      box3(fx0 + 0.15, fcy - 15.5, z0, xo0 - 0.1, fcy + 15.5, bay_top);
      for (y = [[1, 5.8], [8.2, 21.8], [24.2, 29.0]]) box3(xo0 - 0.2, y[0], z0, xo0 + 0.8, y[1], z0 + 0.5);      // tongues below the end wall
    }
    translate([fx0, fcy - 6.4, bay_top - 0.55]) rotate([-90, 0, 0]) linear_extrude(12.8) polygon([[-0.1, -0.5], [0.4, 0], [-0.1, 0.5]]);
    intersection() { translate([fcx, fcy, z0 - 1]) cylinder(d = 28, h = 5, $fn = 90); for (i = [-6 : 6]) for (k = [-2 : 1]) box3(fcx + k * 7.2 + 0.6, fcy + i * 2.4 - 0.8, z0 - 1, fcx + k * 7.2 + 6.6, fcy + i * 2.4 + 0.8, 5); }
  }
}
module fan_ref() { translate([fcx, fcy, fan_z]) { difference() { translate([-15, -15, 0]) cube([30, 30, fan_t]); translate([0, 0, -1]) cylinder(d = 28.4, h = 20); } translate([0, 0, 0.3]) cylinder(d = 16.6, h = fan_t - 0.5); for (a = [0 : 51.43 : 359]) rotate(a) translate([7.5, -2, 1.2]) rotate([28, 0, 0]) cube([6.2, 5, 0.7]); } }
module sinks_ref() {
  for (x = sink_x) { box3(x, sink_y, -1.6, x + 14, sink_y + 14, 0); for (i = [0 : 4]) for (j = [0 : 4]) box3(x + 3.125 * i, sink_y + 3.125 * j, -sink_hs, x + 3.125 * i + 1.5, sink_y + 3.125 * j + 1.5, -1); }
  for (x = kb_x) { box3(x, kb_y, -1.5, x + kb, kb_y + kb, 0); for (i = [0 : 4]) for (j = [0 : 2]) box3(x + 2 * i, kb_y + 3.4 * j, -kb_h, x + 2 * i + 0.8, kb_y + 3.4 * j + 2, -1); }
}
module out_flat(part) {
  if (part == "tray") translate([0, 0, -zb]) tray();
  if (part == "tray_pos") tray();
  if (part == "plate" || part == "plate_pos") plate();
  if (part == "grille") translate([0, 0, gr_t - bay_top]) grille();
  if (part == "grille_pos") grille();
  if (part == "lid") lid_print();
  if (part == "lid_pos") lid();
  if (part == "fan") fan_ref();
  if (part == "sinks") sinks_ref();
  if (part == "check_a") intersection() { tray(); union() { plate(); lid(); if (fan_bay) { grille(); fan_ref(); } } }
  if (part == "check_b") intersection() { tray(); sinks_ref(); }
  if (part == "check_c") intersection() { union() { plate(); if (fan_bay) grille(); } union() { sinks_ref(); lid(); if (fan_bay) fan_ref(); } }
}
