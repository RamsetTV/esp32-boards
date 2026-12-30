// Shared enclosure library for the USB-C Smart Plug boards (Smart Plug 60, Smart Plug 60 ECO, Smart Plug 100, Smart Plug 240).
// The device file includes gehaeuse_lib.scad first (primitives, marking values), then sets the parameters, then includes this file.
// Coordinates: board coordinates in mm (origin = board corner at the receptacle end, x along the board to the plug, y across),
// z = 0 is the outer bottom face of the base = print bed.
//
// Structure: base (tray with rails, lower half of the receptacle opening, collar of the plug) + lid (roof, skirt, upper half of the
// receptacle opening). Base and lid meet in the middle of the receptacle; together they enclose its shell with fr_gap per side.
//  - Side walls: half lap. The base carries the inner lap, the lid the outer skirt with snap ridges. No screws.
//  - Plug end: a closed collar in one piece with the base grips the steel shell of the plug; the lid presses on the rear part of
//    the shell and the board is clamped along its whole length between rails and lid pins.
//    A bending load at the plug goes shell -> collar -> enclosure -> board, not through the solder joints alone.
//  - Assembly: hold the board with the receptacle end raised by 2 to 4 degrees, slide the plug through the collar until the receptacle is
//    behind the end wall, lower the receptacle end into its half opening, then snap on the lid.
//  - Antenna nose: plastic only, air around the module antenna.
//  - Smart Plug 100 / 240 V1.1: seven stock heat sinks lie against the underside of the base, each on a thermal pad in its own window.
//    The duct leads the air from the long side through the pins of the large heat sinks into a chamber; a fan 40 x 40 x 10 mm draws
//    it out downwards. The stand holds the fan and keeps the outlet 5 mm above the table. Duct and stand snap on.
// All horizontal faces lie on layer boundaries (first layer 0.25, then 0.20 mm).
// Printing: base flat, lid upside down (roof on the bed), duct and stand on their flat side. No supports.

c_y    = 0.25;    // clearance board edge -> side wall
c_x    = 0.20;    // clearance board edge -> end walls
lap_i  = 0.85;    // inner lap (base)
lap_g  = 0.10;    // gap between the laps
lap_o  = 0.85;    // outer skirt (lid)
wall_y = lap_i + lap_g + lap_o;
tong_n = 1.2;     // antenna nose: tongue of the base, reaches into the lid and closes the joint
wall_n = tong_n + lap_g + 1.2;     // antenna nose: tongue, gap, wall of the lid
air_n  = 1.5;     // air around the antenna (sides and front)
floor_t = heatsink ? 0.85 : 1.25;
roof_t  = 1.25;
pcb_h   = 1.0;
fase    = 0.4;    // chamfer of the outer edges at floor and roof
joint_z = 0.15;   // vertical gap between base and lid at the end walls
snap_h  = 0.30;   // height of the snap ridge (overlap = snap_h - lap_g)
snap_l  = 10;
vent_w  = heatsink ? 0.8 : 1.4;     // slot width in the lid; 0.8 mm keeps a paper clip out
vent_p  = heatsink ? 2.0 : 3.0;     // slot pitch
j1_wall = 1.0;    // end wall at the receptacle; the receptacle face stays at most 1.2 mm behind it
// recess around the receptacle opening: rounded rectangle centred on the receptacle, for cable plugs up to 12.35 x 6.5 mm (USB Type-C specification)
rec_w = 12.8; rec_h = 6.8; rec_r = 2.0;
rec_ch   = 0.3;                                  // chamfer of the outer edge
rec_gap  = fr_front;                             // the receptacle face lies this far behind the bottom of the recess
rec_lip  = 0.7;                                  // smallest wall between the recess and the edge of the board
lip_g    = 0.1;                                  // gap between the end wall of the base and the lip of the lid behind it
j1_corner = 1.0;                                 // radius of the two outer corners at the receptacle end: keeps the end face flat beside the recess

z_pb = heatsink ? 1.25 : 1.85;      // board bottom side
z_pt = z_pb + pcb_h;                // board top side
z_ri = z_pt + H_in;                 // roof underside
z_top = z_ri + roof_t;
z_lap = z_pb + 0.4;                 // the lap starts here
z_skirt = z_lap + 0.2;              // lower edge of the skirt
z_snap = z_skirt + 0.7;

plug_over = plug == "GCT" ? 12.7 : 11.2;         // plug tip beyond the board edge
plug_free = 7.5;                                 // free length of the plug shell
slide_in  = plug_over + 0.5;                     // travel of the board when it is slid into the collar
z_s2 = z_ri - 0.2;                               // the base carries the whole end wall at the plug
xo0 = -c_x - j1_wall;
rec_x = min(j1_face - rec_gap, -c_x - rec_lip);  // bottom of the recess
rec_z = z_pt + j1_zc;                            // centre of the recess = centre of the receptacle
xo1 = BX + plug_over - plug_free;
yo0 = -c_y - wall_y;
z_j = z_pt + j1_zc;                              // joint between base and lid at the receptacle end = middle of the shell
j1_k = ["usb", j1_y, j1_zc, 8.94, 2 * (j1_top - j1_zc), 1.25];      // shell of the receptacle, corner radius scaled from the drawings
yo1 = BY + c_y + wall_y;
nx0 = ant_x - 6.6 - air_n;  nx1 = ant_x + 6.6 + air_n;
ny1 = BY + 5.4 + air_n;

// ---------- 2D ----------
module cav2d() { translate([-c_x, -c_y]) square([BX + 2 * c_x, BY + 2 * c_y]); translate([nx0, BY - 1]) square([nx1 - nx0, ny1 - BY + 1]); }
module nose_in(w, r) { rsq(nx0 - w, BY - 1, nx1 + w, ny1 + w, r); }      // room in the nose, w wider than the room around the antenna
module body2d(e = 0) { hull() { rsq(xo0 + 2 + e, yo0 + e, xo1 - e, yo1 - e, 2.0); rsq(xo0 + e, yo0 + e, xo0 + 6 + e, yo1 - e, j1_corner); translate([xo1 - e - 3, yo0 + e]) square([1, 1]); } }
module nose2d(e = 0) { rsq(nx0 - wall_n + e, BY - 6 + e, nx1 + wall_n - e, ny1 + wall_n - e, 2.0); }
module cham(h0, h1, lo, hi) {      // prism with chamfered lower / upper edge
  for (k = [0, 1]) hull() {
    translate([0, 0, h0]) linear_extrude(0.01) if (k == 0) body2d(lo ? fase : 0); else nose2d(lo ? fase : 0);
    translate([0, 0, h0 + (lo ? fase : 0)]) linear_extrude(0.01) if (k == 0) body2d(); else nose2d();
    translate([0, 0, h1 - (hi ? fase : 0) - 0.01]) linear_extrude(0.01) if (k == 0) body2d(); else nose2d();
    translate([0, 0, h1 - 0.01]) linear_extrude(0.01) if (k == 0) body2d(hi ? fase : 0); else nose2d(hi ? fase : 0);
  }
}
module box3(x0, y0, z0, x1, y1, z1) { translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

// ---------- Connector openings (cut from base and lid) ----------
module slot_yz(x0, x1, yc, w, z0, z1, r) {
  translate([x0, yc, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) translate([0, 0]) rsq(-w / 2, z0, w / 2, z1, min(r, (z1 - z0) / 2 - 0.01));
}
module recess() {
  slot_yz(xo0 - 1, rec_x + 0.001, j1_y, rec_w, rec_z - rec_h / 2, rec_z + rec_h / 2, rec_r);
  hull() {
    slot_yz(xo0 + rec_ch, xo0 + rec_ch + 0.01, j1_y, rec_w, rec_z - rec_h / 2, rec_z + rec_h / 2, rec_r);
    slot_yz(xo0 - 0.51, xo0 - 0.5, j1_y, rec_w + 2 * rec_ch + 1, rec_z - rec_h / 2 - rec_ch - 0.5, rec_z + rec_h / 2 + rec_ch + 0.5, rec_r + rec_ch + 0.5);
  }
}
module j1_x(x0, x1) { translate([x0, 0, z_pt]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }      // extrudes a view of the end wall
module openings() {
  recess();
  if (plug == "GCT") {
    slot_yz(BX - 1, xo1 + 1, j2_y, 8.80 + 0.4, z_pt - 1.30 - 0.05, z_pt + 1.60 + 0.25, 0.6);
  } else {
    // shell 8.25 +-0.25 x 2.40: seat 0.05 below, 0.25 above (bridge in print); the 8.70 mm wide rear part ends 0.5 mm behind the board edge
    slot_yz(BX, xo1 + 1, j2_y, 8.25 + 0.4, z_pt - 0.95 - 0.05, z_pt + 1.45 + 0.25, 1.2);
    slot_yz(BX - 1, BX + 0.7, j2_y, 8.70 + 0.5, z_pt - 0.95 - 0.05, z_pt + 1.45 + 0.15, 0.4);
  }
}

// ---------- Base ----------
// part of the base above the lap line; g = growth for the counterpart in the lid
module base_end(g, gz) {                            // end wall at the receptacle up to the middle of the shell, tied to the inner laps
  intersection() { translate([0, 0, z_lap - 0.01]) linear_extrude(z_j - z_lap + gz + 0.01) body2d(); box3(xo0 - 1, yo0 - 1, 0, -c_x + g, yo1 + 1, 50); }
  for (y = [-c_y - lap_i, BY + c_y]) box3(-c_x - 0.1, y - g, z_lap - 0.01, 0.7, y + lap_i + g, z_j + gz);
}
// Light stops of one print layer in the joint between base and lid, in each outer corner: a bead 0.5 mm wide along the rounded edge and a
// rib along the diagonal. Every straight line of sight through the joint crosses one of them. They give way if the board is thicker than nominal.
module light_stop(p, d, l, r, z, h) {      // p = corner, d = direction into the body, l = length of the rib in x, r = radius of the corner
  translate([0, 0, z - 0.01]) linear_extrude(h + 0.01) intersection() {
    union() {
      hull() { translate(p) circle(d = 0.5, $fn = 16); translate(p + l * d) circle(d = 0.5, $fn = 16); }
      intersection() { difference() { light_outline(); offset(-0.5) light_outline(); } translate(p + (r + 0.3) / 2 * d) square(r + 0.3, center = true); }
    }
    light_outline();
    translate(p + (l + 0.2) / 2 * d) square(l + 0.2, center = true);
  }
}
module light_outline() { union() { body2d(); nose2d(); } }
module light_stops() {
  for (s = [[nx0 - wall_n, 1], [nx1 + wall_n, -1]]) light_stop([s[0], ny1 + wall_n], [s[1], -1], wall_n - tong_n + 0.3, 2.0, z_lap, z_skirt - z_lap);
  for (s = [[yo0, 1], [yo1, -1]]) {
    light_stop([xo0, s[0]], [1, s[1]], -c_x - xo0 - 0.2, j1_corner, z_j, joint_z);
    light_stop([xo1, s[0]], [-1, s[1]], xo1 - BX - c_x, 2.0, z_s2, joint_z);
  }
}
module base_upper(g = 0) {
  gz = g > 0 ? joint_z : 0;
  zt = z_ri - 0.2;
  difference() {
    for (s = [0, 1]) for (r = s == 0 ? [[0.6, BX + c_x + 0.05]] : [[0.6, nx0 - air_n - slide_in + 0.6], [nx1 + wall_n + 0.3, BX + c_x + 0.05]])
      if (r[1] - r[0] > 2)
        box3(r[0] - g * 2, s == 0 ? -c_y - lap_i - g : BY + c_y - (g > 0 ? 1 : 0), z_lap - 0.01,
             r[1] + g * 2, s == 0 ? -c_y + (g > 0 ? 1 : 0) : BY + c_y + lap_i + g, zt + (g > 0 ? 0.2 : 0));
    if (g == 0) for (n = snaps) snap(n, 0.05);
  }
  if (g == 0) light_stops();
  if (g == 0) translate([0, 0, z_lap - 0.01]) linear_extrude(z_skirt - z_lap + 0.81) intersection() { difference() { nose_in(tong_n, 0.7); cav2d(); } translate([nx0 - 5, BY + c_y]) square([nx1 - nx0 + 10, 20]); }      // tongue in the antenna nose, 0.8 mm inside the lid
  base_end(g, gz);
  // end wall at the plug
  intersection() { translate([0, 0, z_lap - 0.01]) linear_extrude(z_s2 - z_lap + gz) body2d(); box3(BX + c_x - g, yo0 - 1, 0, xo1 + 1, yo1 + 1, 50); }
}
// snap ridge n = [side 0 (y = 0) / 1 (y = BY), x centre]; e = extra size (groove)
module snap(n, e = 0) {
  y0 = n[0] == 0 ? -c_y - lap_i - lap_g : BY + c_y + lap_i + lap_g;
  d = n[0] == 0 ? 1 : -1;
  h = snap_h + e;
  translate([n[1] - snap_l / 2 - 3 * e, y0, z_snap]) rotate([90, 0, 90]) linear_extrude(snap_l + 6 * e)
    polygon([[-0.3 * d, -h - 0.3 - e], [-0.3 * d, h + 0.3 + e], [0, h + e], [h * d, e], [h * d, -e], [0, -h - e]]);
}
module base() {
  difference() {
    union() {
      difference() {
        cham(0, z_lap, true, false);
        translate([0, 0, heatsink ? floor_t : floor_t]) linear_extrude(50) cav2d();
      }
      intersection() { union() { for (r = rails) box3(r[0], r[1], floor_t - 0.01, r[2], r[3], z_pb); } translate([0, 0, 0]) linear_extrude(50) offset(0.05) cav2d(); }
      box3(-c_x - 0.01, max(0, j1_y - rec_w / 2 - 1), floor_t - 0.01, 0.3, min(BY, j1_y + rec_w / 2 + 1), z_pb);      // carries the end wall behind the recess
      base_upper();
    }
    openings();
    j1_x(xo0 - 1, 0) fr_auf(j1_k);                              // lower half of the receptacle opening, open upwards
    if (heatsink) pad_windows();
    for (p = pockets) box3(p[0], p[1], floor_t - 0.4, p[2], p[3], 50);
    for (p = pockets_deep) box3(p[0], p[1], floor_t - 0.6, p[2], p[3], 50);      // longest shell tabs of the plug, first layer stays closed
    if (!heatsink) prog_holes(-1, floor_t + 1);
    if (!heatsink) translate([tp[0] - 2.6, tp[1], -0.01]) linear_extrude(0.41) rotate(0) circle(r = 1.0, $fn = 3);   // arrow at pad 1 (GND)
  }
}
module prog_holes(z0, h) { for (i = [0 : 5]) translate([tp[0] + i * 2.54, tp[1], z0]) cylinder(d = 1.7, h = h, $fn = 24); }

// ---------- Lid ----------
module lid() {
  difference() {
    union() {
      difference() {
        cham(z_skirt, z_top, false, true);
        translate([0, 0, 0]) linear_extrude(z_ri) { cav2d(); nose_in(tong_n + lap_g, 0.8); }
        base_upper(lap_g);
      }
      for (n = snaps) snap(n);
      // lip behind the end wall of the base: closes the view through the joint and carries the wall behind the recess
      for (z = [[-c_x + lip_g, z_pt + 0.2], [-c_x - 0.01, z_j + joint_z]])
        box3(z[0], max(-c_y + 0.15, j1_y - rec_w / 2 - 1), z[1], lip_x, min(BY + c_y - 0.15, j1_y + rec_w / 2 + 1), z_ri + 0.1);
      box3(BX - 2.2, j2_y - 4.1, z_pt + (plug == "GCT" ? 1.60 : 1.45) + 0.15, BX + 0.05, j2_y + 4.1, z_ri + 0.1);
      // lip behind the end wall at the plug, 0.8 mm below the joint
      box3(BX - 0.9, -c_y + 0.15, z_s2 - 0.8, BX + c_x - 0.1, BY + c_y - 0.15, z_ri + 0.1);
      intersection() {
        union() {
          for (p = pins) translate([p[0], p[1], z_pt]) cylinder(d = p[2], h = H_in + 0.1);
          for (p = is_undef(blinds) ? [] : blinds) translate([p[0], p[1], z_pt + 0.5]) cylinder(d = p[2], h = H_in - 0.4);      // light stop beside the plug, 0.5 mm above the board
          // support above the receptacle and above the rear part of the plug shell
          box3(0.8, j1_y - 3, z_ri - (H_in - j1_top - 0.2), 5.8, j1_y + 3, z_ri + 0.1);
          // shaft around the programming holes
          box3(tp[0] - 1.65, tp[1] - 1.65, z_pt + 0.3, tp[0] + 12.7 + 1.65, tp[1] + 1.65, z_ri + 0.1);
          // light shaft
          difference() {
            translate([led[0], led[1], z_pt + 1.8]) cylinder(d = 3.4, h = H_in - 1.8 + 0.1);
            box3(ant_x - 7.1, ant_yb - 0.4, 0, ant_x + 7.1, 60, 50);
          }
        }
        linear_extrude(60) offset(-0.15) cav2d();
      }
    }
    openings();
    j1_x(xo0 - 1, 1) fr_ab(j1_k);                               // upper half of the receptacle opening, open downwards
    translate([led[0], led[1], z_pt]) cylinder(d = 1.8, h = 60, $fn = 32);
    for (v = vents) for (x = [v[0] : vent_p : v[2]]) hull() for (y = [v[1], v[3]]) translate([x, y, z_ri - 0.5]) cylinder(d = vent_w, h = 5, $fn = 24);
    for (l = labels) { assert(l[3] >= marking_min); translate([l[1], l[2], z_top - marking_depth]) linear_extrude(1) text(l[0], size = l[3], font = marking_font, halign = "center", valign = "center", $fn = 12); }
    // thumb-nail recess in the lower edge of the skirt
    translate([nail_x - 4, yo0 - 1, z_skirt - 1]) cube([8, 1.5, 1.7]);
    if (heatsink) { prog_holes(z_pt, 9); translate([tp[0] - 2.8, tp[1], z_top - 0.4]) linear_extrude(1) circle(r = 1.0, $fn = 3);
      for (x = arms) for (s = [0, 1]) box3(x - arm_w / 2 - 0.25, s == 0 ? yo0 - 1 : yo1 - 1.75, z_top - 0.6, x + arm_w / 2 + 0.25, s == 0 ? yo0 + 1.75 : yo1 + 1, z_top + 1); }
  }
}

// ---------- Heat sinks, air duct, fan (Smart Plug 100 / 240 V1.1) ----------
// The flat side of the heat sinks lies against the underside of the base (z = 0). The plastic sets the distance to the board:
// 1.25 mm for a thermal pad of 1.5 mm, which is pressed by about 17 %. The metal stays at least 15 mm away from the antenna.
sink_a = 14; sink_h = 10; sink_y = 0.75;            // 5 x 14 x 14 x 10 mm at the long edge
sink_x = [0.75, 16.875, 32.85, 49.125, 65.25];      // left edges, the same as the frames printed on the board
kb = 8.8; kb_h = 5; kb_y = 20.65; kb_x = [0.75, 72.0]; // 2 x 8.8 x 8.8 x 5 mm next to the connectors
win = 0.25;                                         // clearance around the pads
pads = concat([for (x = sink_x) [x + 0.5, 1.25, x + 13.5, 9.25]], [[1.25, 21.15, 9.05, 28.95], [72.5, 21.15, 79.7, 28.95]]);
wire = [65.3, 23.9, 71.6, 26.6];                    // window below the solder holes of the fan
module pad_windows() { for (p = pads) box3(p[0] - win, p[1] - win, -1, p[2] + win, p[3] + win, 40); box3(wire[0], wire[1], -1, wire[2], wire[3], z_pb + 1); }

arm_w = 5; arm_t = 1.6; arm_g = 0.25; arm_lip = 1.15;    // snap arms; the lip reaches over the recessed edge of the lid
fl_t = 1.65;                                        // floor of the duct
fl_z = -sink_h + 0.2;                               // top of the floor: presses the pins 0.2 mm towards the board
dz = fl_z - fl_t;                                   // lowest face of the duct = print bed = top of the fan
dw = 9.45;                                          // height of the walls of the duct, 0.35 mm below the base
wt = 1.6;
cx0 = xo0; cx1 = BX + 1.2;
fan_c = [34, 18]; fan_a = 40; fan_h = 10; fan_r = 18.8; pl = 20.8;     // fan: centre, size, radius of the opening, half size of the plate
module duct() {
  difference() {
    union() {
      box3(cx0, yo0, dz, cx1, yo1, fl_z);
      translate([fan_c[0] - pl, fan_c[1] - pl, dz]) cube([2 * pl, 2 * pl, fl_t]);
    }
    intersection() {                                // fan opening, only below the chamber
      translate([fan_c[0], fan_c[1], dz - 1]) cylinder(r = fan_r, h = 10, $fn = 96);
      box3(0, 16.7, dz - 2, BX, yo1 - wt, 0);
    }
    box3(62.0, 23.5, dz - 1, 65.0, 28.0, 0);        // wires of the fan
  }
  // spokes over the opening carry the floor
  for (x = [fan_c[0] - 9, fan_c[0], fan_c[0] + 9]) box3(x - 0.8, 16, dz, x + 0.8, yo1 - 0.5, fl_z);
  // chamber: closed towards the antenna side, inlets above the end walls at the two small heat sinks
  box3(cx0, yo1 - wt, dz, cx1, yo1, fl_z + dw);
  for (x = [cx0, cx1 - wt]) {
    box3(x, 15.1, dz, x + wt, yo1, -kb_h - 0.3);
    for (y = [[15.1, kb_y - 0.3], [kb_y + kb + 0.3, yo1]]) box3(x, y[0], dz, x + wt, y[1], fl_z + dw);
    for (y = [yo0, 6.99]) box3(x, y, dz, x + wt, y + wt, fl_z + dw);
  }
  // guides close the gaps between the large heat sinks; posts in front of the middle row of pins; low stops behind
  for (i = [0 : 3]) { m = (sink_x[i] + sink_a + sink_x[i + 1]) / 2; box3(m - 0.6, yo0, dz, m + 0.6, 15.4, fl_z + dw); }
  for (x = sink_x) { box3(x + 6.25, yo0, dz, x + 7.75, yo0 + wt, fl_z + dw); box3(x + 6.25, yo0, dz, x + 7.75, sink_y - 0.35, -6); box3(x + 6.25, 15.1, dz, x + 7.75, 16.7, -6); }
  // stops for the small heat sinks
  box3(kb_x[0] + kb + 0.35, 23.9, dz, kb_x[0] + kb + 1.95, 25.5, -2);
  box3(kb_x[1] - 1.95, 27.0, dz, kb_x[1] - 0.35, 28.6, -2);
  for (x = [4.4, 75.6]) for (y = [[kb_y - 1.95, kb_y - 0.35], [kb_y + kb + 0.35, yo1]]) box3(x, y[0], dz, x + 1.6, y[1], -2);
  // small heat sinks rest on two posts
  for (x = kb_x) for (d = [1.6, 5.6]) box3(x + d, 24.0, dz, x + d + 1.6, 25.4, -kb_h + 0.2);
  // snap arms to the lid
  for (x = arms) for (s = [0, 1]) translate([0, s == 0 ? 0 : BY, 0]) mirror([0, s, 0]) translate([x - arm_w / 2, yo0 - arm_g, 0]) rotate([90, 0, 90]) linear_extrude(arm_w) arm2d(dz, z_top - 0.5);
}
// arm in y / z: from z0 up to the lip at zh, inner face at y = 0
module arm2d(z0, zh, lip = arm_lip) {
  translate([-arm_t, z0]) square([arm_t, zh + 2.1 - z0]);
  translate([-arm_t, z0]) square([arm_t + arm_g + 1, fl_t]);
  polygon([[-0.01, zh], [lip, zh], [lip, zh + 0.4], [0.2, zh + 2.1], [-0.01, zh + 2.1]]);
}
// stand: grille, four corners that carry the fan, four arms that snap over the plate of the duct
out_h = 5;                                          // free height below the fan
sz = dz - fan_h - out_h - fl_t;                     // lowest face
f0 = [fan_c[0] - fan_a / 2 - 0.3, fan_c[1] - fan_a / 2 - 0.3]; f1 = [fan_c[0] + fan_a / 2 + 0.3, fan_c[1] + fan_a / 2 + 0.3];
module stand() {
  a = pl + 0.25;
  difference() {
    translate([fan_c[0] - pl - 1.4, fan_c[1] - pl - 1.4, sz]) cube([2 * pl + 2.8, 2 * pl + 2.8, fl_t]);
    for (i = [0 : 7]) for (j = [0 : 2]) translate([fan_c[0] - pl + 1.4 + i * 4.9, fan_c[1] - pl + 1.4 + j * 13.2, sz - 1]) cube([3.3, 12.0, 5]);
  }
  for (sx = [0, 1]) for (sy = [0, 1]) translate([fan_c[0], fan_c[1], 0]) mirror([sx, 0, 0]) mirror([0, sy, 0]) {
    box3(fan_a / 2 - 4.6, fan_a / 2 - 4.6, sz, pl + 1.4, pl + 1.4, dz - fan_h);
    difference() { box3(fan_a / 2 - 4.6, fan_a / 2 - 4.6, sz, pl + 1.4, pl + 1.4, dz - 2); box3(-50, -50, dz - fan_h, fan_a / 2 + 0.3, fan_a / 2 + 0.3, 0); }
  }
  for (x = [21.05, 44]) for (s = [0, 1]) translate([0, fan_c[1], 0]) mirror([0, s, 0]) translate([x - 2.3, -a, 0]) rotate([90, 0, 90]) linear_extrude(4.6) arm2d(sz, fl_z + 0.1, 0.95);
}
module fan_body() { difference() { translate([fan_c[0] - 20, fan_c[1] - 20, dz - fan_h]) cube([40, 40, fan_h]); translate([fan_c[0], fan_c[1], dz - 20]) cylinder(d = 38, h = 40, $fn = 64); } translate([fan_c[0], fan_c[1], dz - fan_h + 0.5]) cylinder(d = 20, h = fan_h - 1, $fn = 48); }

// ---------- Output ----------
module lid_print() { translate([0, 0, z_top]) mirror([0, 0, 1]) mirror([0, 1, 0]) lid(); }
module out(part) {
  if (part == "base") base();
  if (part == "lid") lid_print();
  if (part == "lid_pos") lid();
  if (part == "duct") translate([0, 0, -dz]) duct();
  if (part == "duct_pos") duct();
  if (part == "stand") translate([0, 0, -sz]) stand();
  if (part == "stand_pos") stand();
  if (part == "fan") fan_body();
  if (part == "all") { base(); translate([0, 0, 25]) lid(); }
  if (part == "check") intersection() { base(); lid(); }
  if (part == "check_duct") intersection() { union() { base(); lid(); } duct(); }
  if (part == "check_stand") intersection() { union() { base(); lid(); duct(); fan_body(); } stand(); }
}
