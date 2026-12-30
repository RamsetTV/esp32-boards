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
//  - Smart Plug 100 / 240: the base is an open frame; the heat sink sits below the board and is held by clips.
// All horizontal faces lie on layer boundaries (first layer 0.25, then 0.20 mm).
// Printing: base flat, lid upside down (roof on the bed), clips lying on their side. No supports.

c_y    = 0.25;    // clearance board edge -> side wall
c_x    = 0.20;    // clearance board edge -> end walls
lap_i  = 0.85;    // inner lap (base)
lap_g  = 0.10;    // gap between the laps
lap_o  = 0.85;    // outer skirt (lid)
wall_y = lap_i + lap_g + lap_o;
tong_n = 1.2;     // antenna nose: tongue of the base, reaches into the lid and closes the joint
wall_n = tong_n + lap_g + 1.2;     // antenna nose: tongue, gap, wall of the lid
air_n  = 1.5;     // air around the antenna (sides and front)
floor_t = 1.25;
roof_t  = 1.25;
pcb_h   = 1.0;
fase    = 0.4;    // chamfer of the outer edges at floor and roof
joint_z = 0.15;   // vertical gap between base and lid at the end walls
snap_h  = 0.30;   // height of the snap ridge (overlap = snap_h - lap_g)
snap_l  = 10;
j1_wall = 1.0;    // end wall at the receptacle; the receptacle face stays at most 1.2 mm behind it
// recess around the receptacle opening: rounded rectangle centred on the receptacle, for cable plugs up to 12.35 x 6.5 mm (USB Type-C specification)
rec_w = 12.8; rec_h = 6.8; rec_r = 2.0;
rec_ch   = 0.3;                                  // chamfer of the outer edge
rec_gap  = fr_front;                             // the receptacle face lies this far behind the bottom of the recess
rec_lip  = 0.7;                                  // smallest wall between the recess and the edge of the board
lip_g    = 0.1;                                  // gap between the end wall of the base and the lip of the lid behind it
j1_corner = 1.0;                                 // radius of the two outer corners at the receptacle end: keeps the end face flat beside the recess

z_pb = heatsink ? 3.05 : 1.85;      // board bottom side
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
      if (!heatsink) box3(tp[0] - 1.65, tp[1] - 1.65, floor_t - 0.01, tp[0] + 12.7 + 1.65, tp[1] + 1.65, z_pb - 0.2);     // shaft around the programming holes
      if (heatsink) sink_rim();
    }
    openings();
    j1_x(xo0 - 1, 0) fr_auf(j1_k);                              // lower half of the receptacle opening, open upwards
    if (heatsink) sink_opening();
    for (p = pockets) box3(p[0], p[1], floor_t - 0.4, p[2], p[3], 50);
    if (!heatsink) prog_holes(-1, z_pb + 2);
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
          // light shaft
          difference() {
            translate([led[0], led[1], z_pt + 1.2]) cylinder(d = 3.4, h = H_in);
            box3(ant_x - 7.1, ant_yb - 0.4, 0, ant_x + 7.1, 60, 50);
          }
        }
        linear_extrude(60) offset(-0.15) cav2d();
      }
    }
    openings();
    j1_x(xo0 - 1, 1) fr_ab(j1_k);                               // upper half of the receptacle opening, open downwards
    translate([led[0], led[1], z_pt]) cylinder(d = 1.8, h = 60, $fn = 32);
    for (v = vents) for (x = [v[0] : 3 : v[2]]) hull() for (y = [v[1], v[3]]) translate([x, y, z_ri - 0.5]) cylinder(d = 1.4, h = 5, $fn = 24);
    for (l = labels) { assert(l[3] >= marking_min); translate([l[1], l[2], z_top - marking_depth]) linear_extrude(1) text(l[0], size = l[3], font = marking_font, halign = "center", valign = "center", $fn = 12); }
    // thumb-nail recess in the lower edge of the skirt
    translate([nail_x - 4, yo0 - 1, z_skirt - 1]) cube([8, 1.5, 1.7]);
    if (heatsink) { prog_holes(z_ri - 1, 5); translate([tp[0] - 2.8, tp[1], z_top - 0.4]) linear_extrude(1) circle(r = 1.0, $fn = 3);
      for (x = clips) for (s = [0, 1]) box3(x - 2.75, s == 0 ? yo0 - 1 : yo1 - 1.75, z_top - 0.6, x + 2.75, s == 0 ? yo0 + 1.75 : yo1 + 1, z_top + 1); }
  }
}

// ---------- Heat sink (Smart Plug 100 / 240) ----------
// 25 x 80 x 20 mm with a cutout towards the antenna (x 28.9 .. 72.1, y 15 .. 25), thermal pad 1.0 mm.
pad_t = 1.0; pad_c = 0.85; sink_h = 20;           // pad_c: thickness of the compressed pad
z_sink_top = z_pb - pad_c;
module sink2d(e = 0) { offset(delta = e) polygon([[0, 0], [80, 0], [80, 25], [72.1, 25], [72.1, 15], [28.9, 15], [28.9, 25], [0, 25]]); }
module sink_opening() { translate([0, 0, -1]) linear_extrude(40) intersection() { sink2d(0.25); translate([-c_x, -0.25]) square([80 + 2 * c_x, 60]); } }
// rim around the opening: carries the board at y > 25.5, stays 0.5 mm below the data pairs in the cutout
module sink_rim() {
  intersection() {
    difference() { linear_extrude(z_pb) sink2d(1.45); }
    union() {
      box3(-c_x - 0.05, 25.2, 0, BX + c_x + 0.05, 27, z_pb);
      linear_extrude(z_pb - 0.6) square([80, 25.3]);
    }
  }
}
// spring clip: goes around base, lid and heat sink from below, snaps over the two upper edges of the lid
clip_w = 5; clip_g = 0.25; clip_post = 2.0; clip_bar = 3.0; clip_pre = 0.5;
module clip2d() {                                  // drawn in y / z
  z_b = z_sink_top - sink_h;                       // fin tips
  yl = yo0 - clip_g; yr = yo1 + clip_g; zh = z_top - 0.6 + 0.1;
  difference() {
    translate([yl - clip_post, z_b - 0.3 - clip_bar]) square([yr - yl + 2 * clip_post, zh + 1.6 - z_b + 0.3 + clip_bar]);
    translate([yl, z_b - 0.3]) square([yr - yl, 100]);
  }
  for (s = [0, 1]) translate([s == 0 ? yl : yr, 0]) mirror([s, 0]) polygon([[-0.01, zh], [1.6, zh], [1.6, zh + 0.5], [0.4, zh + 1.6], [-0.01, zh + 1.6]]);
  translate([12.5, z_b - 0.31]) polygon([[-5, 0], [5, 0], [3, 0.3 + clip_pre], [-3, 0.3 + clip_pre]]);   // preloads the bar by clip_pre
}
module clip3d(x) { translate([x - clip_w / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(clip_w) clip2d(); }
module clip_print() { linear_extrude(clip_w) clip2d(); }

// ---------- Output ----------
module lid_print() { translate([0, 0, z_top]) mirror([0, 0, 1]) mirror([0, 1, 0]) lid(); }
module out(part) {
  if (part == "base") base();
  if (part == "lid") lid_print();
  if (part == "lid_pos") lid();
  if (part == "clip") clip_print();
  if (part == "clips_pos") for (x = clips) clip3d(x);
  if (part == "all") { base(); translate([0, 0, 25]) lid(); }
  if (part == "check") intersection() { base(); lid(); }
  if (part == "check_clip") intersection() { union() { base(); lid(); } for (x = clips) clip3d(x); }
}
