// Shared enclosure library for the LED-Controller V2 Lite Dev, Mini, Nano and the IR-RF-Controller.
// Rectangular boards (Mini, Nano): the device file sets BX, BY, R, MH (and SUPPORT_POSTS if needed) AFTER the include.
// Lite Dev / IR-RF board: 93.98 x 93.98 mm, corner radius 3.05 mm, 4 mounting holes (same positions on both boards).
// Coordinates are board coordinates in mm (origin bottom left, outputs / XLR at the bottom edge).
//
// Structure: base (flat plate, standoffs, mounting tabs) + hood (walls and lid).
// At each mounting hole an M3 x 16 socket head cap screw goes in from below through base and board into the screw boss
// of the hood (2.7 mm hole, self-tapping); its head is recessed in the base. The board is clamped between standoff and boss.
// Printing: base flat; hood upside down (lid face on the print bed), without supports.
$fn = 48;

B      = 93.98;   // board size Lite Dev / IR-RF (square)
BX     = B;       // board width (x) - device files for rectangular boards override BX and BY
BY     = B;       // board height (y)
R      = 3.05;    // board corner radius
c      = 0.6;     // clearance board -> inner wall
t      = 2.2;     // wall thickness
top_t  = 2.0;     // lid thickness
base_t = 3.0;     // base thickness
so_h   = 5.0;     // standoff height (room for THT pins below the board)
pcb_t  = 1.6;
sp     = 0.3;     // clearance base wall -> hood cutout, per side
chamfer_l = 0.8;     // blanking plug: straight step at the outer end of the chamfer

z_pcb_bot = base_t + so_h;
z_pcb_top = z_pcb_bot + pcb_t;

MH = [[3.81, 27.94], [26.54, 90.17], [89.66, 4.32], [62.48, 90.17]];   // mounting holes [x, y]
SUPPORT_POSTS = [];      // additional support posts without screw: [x, y] or [x, y, d] (e.g. for boards with only 2 mounting holes)

screw_clear = 3.4;  // M3 clearance hole
screw_core  = 2.7;  // core hole in the boss (M3 self-tapping; for an M3 threaded insert: 4.0)
dome_d      = 6.0;
// The bosses sit flush on the board (with a gap, tightening the screws distorts the hood). The hood therefore rests on the
// board and not on the base: its wall ends one print layer (0.2 mm) above the base.
dome_gap    = 0;      // gap boss -> board top side
wall_gap   = 0.2;    // gap hood wall -> base
// Screws from below: "cylinder" = M3 socket head cap screw (ISO 4762 / DIN 912: head 5.5 mm x 3.0 mm), recessed in the base
//                     "countersunk"     = M3 countersunk screw
screw_head = "cylinder";
head_d = 6.2;            // counterbore: head diameter 5.5 mm + clearance
head_t = 3.4;            // counterbore depth: the 3.0 mm head sits 0.4 mm below the base surface
bridge_layer = 0.2;   // layer height; used for the two bridging layers above the counterbore (printing without supports)

// ---------- 2D primitives ----------
module rsq(x0, y0, x1, y1, r) {
  hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r);
}
module cavity2d() { rsq(-c, -c, BX + c, BY + c, R + c); }
module outer2d()  { rsq(-c - t, -c - t, BX + c + t, BY + c + t, R + c + t); }

// Mounting tab: [side "L"/"R"/"T"/"B", centre along that side]
module tab2d(tb) {
  w = 16; l = 12;
  if (tb[0] == "L") translate([-c - t - l, tb[1] - w / 2]) rsq(0, 0, l + 3, w, 3);
  if (tb[0] == "R") translate([BX + c + t - 3, tb[1] - w / 2]) rsq(0, 0, l + 3, w, 3);
  if (tb[0] == "T") translate([tb[1] - w / 2, BY + c + t - 3]) rsq(0, 0, w, l + 3, 3);
  if (tb[0] == "B") translate([tb[1] - w / 2, -c - t - l]) rsq(0, 0, w, l + 3, 3);
}
function tab_hole(tb) =
  tb[0] == "L" ? [-c - t - 6, tb[1]] :
  tb[0] == "R" ? [BX + c + t + 6, tb[1]] :
  tb[0] == "T" ? [tb[1], BY + c + t + 6] : [tb[1], -c - t - 6];

// ---------- Helpers for wall features ----------
module ring2d(inset = 0) { difference() { outer2d(); offset(-inset) cavity2d(); } }

// Extrudes a 2D profile drawn in wall view (u = position along the wall, z = height) through the wall
// (1 mm overhang outside, `inside` mm inside)
module wall_profile(side, inside = 1) {
  dd = t + 1 + inside;
  if (side == "B") translate([0, -c + inside, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (side == "T") translate([0, BY + c + t + 1, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (side == "L") translate([-c - t - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
  if (side == "R") translate([BX + c - inside, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
}

// Sweeps a 2D cross-section (d = distance from the OUTER wall face inwards, z = height) along the wall from u0 to u1
module cross_sweep(side, u0, u1) {
  if (side == "L") translate([-c - t, u1, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (side == "R") translate([BX + c + t, u1, 0]) mirror([1, 0, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (side == "B") translate([u0, -c - t, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
  if (side == "T") translate([u0, BY + c + t, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
}

// ---------- Base walls ("base_walls") ----------
// Close the lower part of a hood cutout (cover the board underside and the solder joints).
// m = [side, from, to, top edge relative to the board top side]             straight wall
//     [side, from, to, top, ["round", centre, diameter, axis height]]          with a round recess (e.g. XLR)
//     [side, from, to, top, ["round", [[centre, diameter, axis height], ...]]] with several recesses (antennas, horizontal LEDs)
//     [side, from, to, top, "blanking_plug"]                                        with a chamfer for the blanking plug
//     [side, from, to, top, ["step", [[from, to, top], ...]]]                lower in sections (e.g. USB-C next to a terminal block
//                                                                             in ONE shared cutout)
module base_wall_raw(m) {
  zo = z_pcb_top + m[3];
  kind = len(m) > 4 ? m[4] : 0;
  intersection() {
    translate([0, 0, base_t - 0.01]) union() {
      linear_extrude(60) ring2d();
      linear_extrude(2) ring2d(0.35);          // foot: joins the wall to the centring rim
    }
    wall_profile(m[0], 0.7) difference() {
      translate([m[1] + sp, 0]) square([m[2] - m[1] - 2 * sp, zo]);
      // one recess ["round", centre, diameter, axis height] or several ["round", [[centre, diameter, axis height], ...]]
      if (is_list(kind) && kind[0] == "round") {
        if (is_list(kind[1])) for (k = kind[1]) translate([k[0], z_pcb_top + k[2]]) circle(d = k[1], $fn = 120);
        else translate([kind[1], z_pcb_top + kind[3]]) circle(d = kind[2], $fn = 120);
      }
      if (is_list(kind) && kind[0] == "step") for (s = kind[1]) translate([s[0], z_pcb_top + s[2]]) square([s[1] - s[0], 100]);
    }
  }
}
module base_wall(m) {
  kind = len(m) > 4 ? m[4] : 0;
  if (kind == "blanking_plug") {
    zo = z_pcb_top + m[3];
    intersection() {
      base_wall_raw(m);
      cross_sweep(m[0], m[1] - 1, m[2] + 1)
        polygon([[-2, 0], [-2, zo - (t - chamfer_l)], [chamfer_l, zo - (t - chamfer_l)], [t, zo], [t + 2, zo], [t + 2, 0]]);
    }
  } else base_wall_raw(m);
}

// ---------- Blanking plug ----------
// Closes the rest of a cutout above a "blanking_plug" wall. It is neither glued nor screwed:
//  - at the bottom its chamfer rests on the base wall (cannot slide inwards),
//  - a bevelled collar reaches behind the hood wall on the inside (cannot move outwards),
//  - a foot rests on the board edge (cannot tilt inwards).
// It is captive once base and hood are screwed together. m = wall entry, h_top = top edge of the cutout above the board
module blanking_plug(m, h_top, foot = 1.9) {
  g = 0.15; sps = 0.2; ov = 1.2;
  zo = z_pcb_top + m[3]; zl = zo - (t - chamfer_l); zt = z_pcb_top + h_top;
  u0 = m[1] + sps; u1 = m[2] - sps;
  zf = z_pcb_top + 0.4;
  cross_sweep(m[0], u0, u1) polygon([[0, zl + g], [chamfer_l, zl + g], [t, zo + g], [t, zt - g], [0, zt - g]]);
  hull() {
    cross_sweep(m[0], u0, u1) polygon([[t - 0.01, zf], [t, zf], [t, zt - g], [t - 0.01, zt - g]]);
    cross_sweep(m[0], u0 - ov, u1 + ov) polygon([[t + ov, zf], [t + ov + 0.4, zf], [t + ov + 0.4, zt - g + ov], [t + ov, zt - g + ov]]);
  }
  cross_sweep(m[0], u0 + 1, u1 - 1)
    polygon([[t - 0.01, z_pcb_top + 0.15], [t + c + foot, z_pcb_top + 0.15], [t + c + foot, z_pcb_top + 1.8], [t - 0.01, z_pcb_top + 1.8]]);
}
// Print orientation: outer face on the print bed, no supports
module blanking_plug_print(m, h_top) {
  if (m[0] == "R") translate([0, 0, BX + c + t]) rotate([0, 90, 0]) blanking_plug(m, h_top);
  if (m[0] == "L") translate([0, 0, c + t]) rotate([0, -90, 0]) blanking_plug(m, h_top);
  if (m[0] == "B") translate([0, 0, c + t]) rotate([90, 0, 0]) blanking_plug(m, h_top);
  if (m[0] == "T") translate([0, 0, BY + c + t]) rotate([-90, 0, 0]) blanking_plug(m, h_top);
}

// ---------- Wall-socket frame (mounting without drilling) ----------
// Flat plate at the top edge of the base, as wide as the base. It lies on the wall around the insert of a flush-mounted
// wall socket; the cover frame of the socket clamps it with its rim. The enclosure hangs below it.
// The visible margin around the cover has the same width on all sides, visible edges are chamfered, corners are rounded
// (outside like the enclosure, inside 1.5 mm), with a ramp down to the base. Use together with base([], base_walls).
//   opening       edge length of the square opening (the metal ring passes through, the cover frame rests on the rim)
//   cover  outer size of the cover frame (only for the uniform margin; the opening defines the fit)
//   gap      visible strip between cover frame and enclosure
//   thickness      plate thickness, chamfer = chamfer on the visible edges
module wall_socket_frame(opening = 76, cover = 80.8, gap = 3, thickness = 2, chamfer = 0.8, cable = [], tunnel_h = 0, side_h = 0, side_to = -c - t) {
  // side_h > 0: SIDE CHANNEL - the tunnel does not end at the left enclosure edge but runs in an arc around the
  //         top left corner and down the left side of the enclosure to y = side_to (default: bottom edge of the base).
  //         side_h = clear height there (choose it so that the roof stays below the plugs on the left side).
  //         Same construction as the top tunnel: open only towards the wall, 0.3 mm gap to the hood, joined to the base at the bottom.
  // cable = [x_centre, width] (centre, width): cable channel. The cables come out of the flush-mounted box (inside the opening),
  //         pass at x_centre under the lower rim of the cover frame and turn LEFT into the strip between cover frame and
  //         enclosure (width = gap). There the plate is cut out up to the left edge: the cables lie on the wall.
  //         [] = no channel.
  // tunnel_h > 0: the channel is CLOSED towards the front - a rounded tunnel (clear height tunnel_h, clear width gap - 3)
  //         with a round cap over the bend. It is open only towards the wall (cables with their plugs are laid in from behind,
  //         nothing has to be threaded through) and opens only at the left enclosure edge. tunnel_h = 0: open channel.
  x0 = -c - t; x1 = BX + c + t;
  xm = BX / 2;
  y0 = BY + c + t;
  overlap_w = (cover - opening) / 2;                 // overlap of the cover frame on the plate
  rs = (x1 - x0 - cover) / 2;              // visible margin left/right -> same width at the top
  distance = overlap_w + gap;                        // top edge of the enclosure to the opening
  y1 = y0 + distance + opening + overlap_w + rs;
  re = R + c + t;
  with_channel = len(cable) == 2;
  tw = 1.2;                                    // tunnel wall thickness
  tl = 0.3;                                    // gap to the hood and to the cover frame
  margin = (tunnel_h > 0) ? tl + tw : 1;         // plate strip beside the cutout (foot of the tunnel walls)
  ta = (gap - 2 * margin) / 2;                 // half clear width
  yc = y0 + gap / 2;                         // centre line of the channel
  xl = with_channel ? cable[0] - cable[1] / 2 : 0;   // passage under the cover frame: left / right edge
  xr = with_channel ? cable[0] + cable[1] / 2 : 0;
  xe = xr - ta - 1.2;                          // the round cap starts here
  zs = 2.5;                                    // tunnel wall is vertical up to here, arch above
  module outline() hull() {
    translate([x0, y0 - 8]) square([x1 - x0, 1]);
    for (x = [x0 + re, x1 - re]) translate([x, y1 - re]) circle(re, $fn = 64);
  }
  module channel2d() {
    xa = (tunnel_h > 0) ? x0 - 1 : xm - opening / 2 + 3;   // tunnel: cutout up to the left edge; open channel: the left bar of the frame stays complete
    ro = distance - margin;                       // outer arc: from the edge of the opening to the channel floor
    ri = 5;                                    // inner arc
    offset(r = -ri) offset(r = ri) difference() {
      union() {
        translate([xl, y0 + gap - margin - 0.01]) square([cable[1], margin + overlap_w + 1.5]);
        translate([xa, y0 + margin]) square([xr - xa, gap - 2 * margin]);
      }
      translate([xr - ro, y0 + margin]) difference() {      // keep the outer corner -> round outer arc
        translate([0, -0.01]) square([ro + 0.01, ro + 0.01]);
        translate([0, ro]) circle(ro, $fn = 96);
      }
    }
  }
  // Tunnel cross-section (one half, r >= 0): vertical wall up to zs, elliptical arch above
  module half_profile(half_w, peak_h) {
    square([half_w, zs]);
    translate([0, zs]) intersection() { scale([half_w, peak_h - zs]) circle(1, $fn = 96); square([half_w + 1, peak_h]); }
  }
  // ---- Side channel: dimensions ----
  with_side = with_channel && tunnel_h > 0 && side_h > 0;
  xk = x0 + re; yk = y0 - re;                  // arc centre = corner centre of the hood (top left)
  rc = re + tl + tw + ta;                      // centre-line radius: 0.3 mm gap to the hood corner on the inside; meets yc exactly at the top
  xs = xk - rc;                                // centre line of the vertical run
  transition_len = 8;                                     // transition length from the height of the top tunnel to that of the side channel
  xt0 = with_side ? xk + transition_len : x0;             // the straight top tunnel starts here
  module profile(half_w, peak_h) { half_profile(half_w, peak_h); mirror([1, 0]) half_profile(half_w, peak_h); }
  module tunnel_body(half_w, peak_h, overhang) {     // straight run + round cap; overhang = overhang on the left
    translate([xt0 - overhang, yc, 0]) rotate([90, 0, 90]) linear_extrude(xe - xt0 + overhang) profile(half_w, peak_h);
    translate([xe, yc, 0]) rotate([0, 0, -90]) rotate_extrude(angle = 180, $fn = 96) half_profile(half_w, peak_h);
  }
  // Side channel: transition (top height -> side height), quarter arc around the corner, straight run downwards; overhang = overhang at the bottom
  module side_body(half_w, h_top, h_side, overhang) {
    hull() {
      translate([xk + transition_len, yc, 0]) rotate([90, 0, 90]) linear_extrude(1) profile(half_w, h_top);   // 1 mm coincident with the straight tunnel
      translate([xk - 0.01, yc, 0]) rotate([90, 0, 90]) linear_extrude(0.02) profile(half_w, h_side);
    }
    translate([xk, yk, 0]) rotate([0, 0, 89.8]) rotate_extrude(angle = 90.4, $fn = 120) translate([rc, 0]) profile(half_w, h_side);
    translate([xs, yk + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(yk - side_to + overhang + 0.01) profile(half_w, h_side);
  }
  module frame_raw() {
  difference() {
    union() {
      linear_extrude(thickness - chamfer) outline();
      hull() {                                  // chamfered visible edge
        translate([0, 0, thickness - chamfer - 0.01]) linear_extrude(0.01) outline();
        translate([0, 0, thickness - 0.01]) linear_extrude(0.01) offset(delta = -chamfer) outline();
      }
      hull() {                                  // ramp from the base thickness up to the plate
        translate([x0 + re, y0 - 1, 0]) cube([x1 - x0 - 2 * re, 1, base_t]);
        translate([x0 + re, y0 + max(0.5, min(gap - 1, 3)), 0]) cube([x1 - x0 - 2 * re, 0.01, thickness]);   // ends 1 mm before the cover frame
      }
    }
    translate([xm, y0 + distance + opening / 2, -1]) linear_extrude(base_t + 2) rsq(-opening / 2, -opening / 2, opening / 2, opening / 2, 1.5);
    if (with_channel) translate([0, 0, -1]) linear_extrude(base_t + 2) channel2d();
    // Side channel: also cut the plate in the arc (the channel stays open towards the wall)
    if (with_side) for (dz = [0, -1]) translate([0, 0, dz]) side_body(ta, tunnel_h, side_h, 1);
  }
  // Side channel: foot in base thickness - joins the inner channel wall to the base over its whole length (the 0.3 mm gap is only to the hood
  // above it) and fills the rounded base corner at the bottom left so that the channel runs through to the bottom edge
  if (with_side) linear_extrude(base_t) {
    translate([xs + ta, side_to]) square([x0 + 0.2 - (xs + ta), yk - side_to]);
    translate([x0, side_to]) square([re, max(0.01, min(re, -c - t + re - side_to))]);
  }
  if (with_channel && tunnel_h > 0) difference() {
    union() {
      tunnel_body(ta + tw, tunnel_h + tw, 0);
      if (with_side) side_body(ta + tw, tunnel_h + tw, side_h + tw, 0);
    }
    tunnel_body(ta, tunnel_h, with_side ? 0 : 1);
    if (with_side) for (dz = [0, -1]) translate([0, 0, dz]) side_body(ta, tunnel_h, side_h, 1);
    translate([with_side ? xk : x0 - 2, yc - ta, -1]) cube([xe - (with_side ? xk : x0 - 2), 2 * ta, 1 + zs]);   // interior down to the wall
    // Inlet: open towards the cover frame where the cables emerge from under the frame
    // (ends 1 mm before the cap: the cap wall supports the roof over the inlet during printing - a 12 mm bridge)
    translate([xl + 1, yc + 1.5, -1]) cube([xr - xl - 2, gap, 1 + min(tunnel_h - 1.2, 5.4)]);
  }
  }
  // The plate overlaps the base by 8 mm (outline starts at y0 - 8) and would otherwise close the two upper screw holes
  // (y = 90.17) including their counterbores in the lowest 2 mm. The same holes are therefore cut from the frame as well.
  difference() { frame_raw(); base_screws(); }
}

// ---------- Base ----------
// Cutting body for the screws from below: clearance hole + counterbore (+ bridging layers).
// Must be cut from the base AND from everything that overlaps the base (see wall_socket_frame).
module base_screws() {
  for (m = MH) translate([m[0], m[1], -0.01]) {
    cylinder(d = screw_clear, h = 50);
    if (screw_head == "countersunk") cylinder(d1 = 6.8, d2 = screw_clear, h = (6.8 - screw_clear) / 2);   // countersink for an M3 countersunk screw
    else {
      cylinder(d = head_d, h = head_t);                                         // counterbore for the cap screw head
      // two bridging layers: first a slot, then a square -> the ceiling of the counterbore can be printed as a bridge
      translate([0, 0, head_t - 0.01]) linear_extrude(bridge_layer + 0.01) intersection() { circle(d = head_d); square([head_d + 1, screw_clear], center = true); }
      translate([0, 0, head_t + bridge_layer - 0.01]) linear_extrude(bridge_layer + 0.01) square(screw_clear, center = true);
    }
  }
}

module base(tabs, base_walls = []) {
  difference() {
    union() {
      linear_extrude(base_t) union() { outer2d(); for (tb = tabs) tab2d(tb); }
      // centring rim for the hood
      translate([0, 0, base_t - 0.01]) linear_extrude(2)
        difference() { offset(-0.3) cavity2d(); offset(-1.8) cavity2d(); }
      // standoffs
      for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d = 7, h = so_h + 0.01);
      // support posts without screw
      for (m = SUPPORT_POSTS) translate([m[0], m[1], base_t - 0.01]) cylinder(d = len(m) > 2 ? m[2] : 5, h = so_h + 0.01);
      // Cap screw: the counterbore goes through the whole base -> widen the foot of the standoffs so that it carries them.
      // Only the lower 2.5 mm (above that, solder joints are close to the hole) and only inside the hood.
      if (screw_head == "cylinder") intersection() {
        union() for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d1 = head_d + 4.4, d2 = 7, h = 2.5);
        translate([0, 0, base_t - 0.02]) linear_extrude(3) offset(-0.3) cavity2d();
      }
      for (m = base_walls) base_wall(m);
    }
    base_screws();
    // wall mounting: 4.5 mm hole + countersink (4 mm chipboard screw)
    for (tb = tabs) translate([each tab_hole(tb), -0.01]) {
      cylinder(d = 4.5, h = 10);
      translate([0, 0, base_t - 2.2]) cylinder(d1 = 4.5, d2 = 8.6, h = 2.21);
    }
  }
}

// ---------- Stepped joint in the rounded corners ----------
// In the rounded corners a line of sight can pass through the joint between base and hood without meeting the centring rim. There the base
// carries a step (seam_h high, 45 degrees) and the hood has the matching recess. Clearance: wall_gap upwards, sp sideways.
seam_h   = 0.6;    // height of the step
seam_lip = 0.6;    // distance of the step from the outer face at its foot; the lip of the hood in front of it is 0.5 mm thick at its lower end
module seam_corners(more = 0) {
  w = R + c + t + 1 + more;
  for (x = [-c - t - 1, BX + c + t + 1 - w - 1], y = [-c - t - 1, BY + c + t + 1 - w - 1]) translate([x, y, base_t - 1]) cube([w + 1, w + 1, 4]);
}
module seam_wedge(lip, z, inner) {
  difference() {
    hull() { translate([0, 0, z]) linear_extrude(0.001) offset(delta = -lip) outer2d(); translate([0, 0, z + seam_h - 0.001]) linear_extrude(0.001) offset(delta = -lip - seam_h) outer2d(); }
    translate([0, 0, z - 1]) linear_extrude(4) offset(delta = -inner) cavity2d();
  }
}
module seam_base_add() { intersection() { union() { seam_wedge(seam_lip, base_t, -0.02); translate([0, 0, base_t - 0.01]) linear_extrude(0.02) difference() { offset(delta = -seam_lip) outer2d(); cavity2d(); } } seam_corners(); } }
module seam_hood_cut() { intersection() { union() { seam_wedge(seam_lip + wall_gap - sp, base_t + wall_gap, 0.05); translate([0, 0, base_t - 0.5]) linear_extrude(0.5 + wall_gap + 0.001) difference() { offset(delta = -seam_lip - wall_gap + sp) outer2d(); offset(delta = -0.05) cavity2d(); } } seam_corners(sp); } }

// ---------- Hood ----------
// Hin      : inner height above the board top side
// openings : [side "L"/"R"/"T"/"B", from, to, top edge above the board]         rectangle from the bottom edge
//            [side, centre, diameter, axis height above the board, "round"]       round, open downwards
//            [side, [[centre, diameter, axis height], ...], 0, 0, "hull"]          several round holes joined into ONE slot
//            [side, [[centre, diameter, axis height], ...], 0, 0, "separate"]       several round holes, each separate (counterpart: base wall with recesses up to the axis = half base, half hood)
// notches   : [side, from, to, from height above the board, (depth inwards)]  wall open from there to beyond the lid edge (finger clearance);
//            with the 5th value the gap reaches that many mm behind the inner wall face - the lid is open there as well
// holes    : [x, y, d]  holes in the lid
// lid_slots: [x0, y0, x1, y1]  ventilation slots in the lid (slots run in y direction, 2 mm wide)
// wall_slots: [side, from, to, z0, z1]  ventilation slots in the wall (heights above the board)
// hold_downs: [x, y]  hold-down pins from the lid to just above the board (keep it on the supports)
// supports   : [side, u0, u1, d0, d1, bottom edge above the board]  supports from the lid down onto the connectors (see support_block)
module hood(Hin, openings = [], holes = [], lid_slots = [], wall_slots = [], label = [], extra_top_h = 0, notches = [], hold_downs = [], supports = []) {
  Ht = z_pcb_top + Hin + top_t;
  difference() {
    union() {
      translate([0, 0, base_t + wall_gap]) linear_extrude(Ht - base_t - wall_gap) difference() { outer2d(); cavity2d(); }
      translate([0, 0, Ht - top_t]) linear_extrude(top_t) outer2d();
      for (m = MH) translate([m[0], m[1], z_pcb_top + dome_gap]) cylinder(d = dome_d, h = Ht - z_pcb_top - dome_gap);
      for (n = hold_downs) translate([n[0], n[1], z_pcb_top + 0.3]) cylinder(d = 4, h = Ht - z_pcb_top - 0.3);
      for (e = supports) support_block(e, Hin);
      if ($children > 0) children(0);          // 1st child: additions (e.g. fan frame, front extension)
    }
    for (m = MH) translate([m[0], m[1], z_pcb_top]) cylinder(d = screw_core, h = 14);
    for (o = openings) wall_cut(o);
    for (k = notches) wall_profile(k[0], len(k) > 4 ? k[4] : 0.2) translate([k[1], z_pcb_top + k[3]]) square([k[2] - k[1], 100]);
    for (h = holes) translate([h[0], h[1], Ht - top_t - 1]) cylinder(d = h[2], h = top_t + 2);
    for (s = lid_slots) for (x = [s[0] : 4 : s[2] - 2]) translate([x, s[1], Ht - top_t - 1]) cube([2, s[3] - s[1], top_t + 2]);
    for (w = wall_slots) wall_slot(w);
    if ($children > 1) children(1);            // 2nd child: additional cutouts (also through the additions)
    for (l = label) translate([l[1], l[2], Ht - 0.6]) linear_extrude(1)
      text(l[0], size = l[3], font = "Fira Sans Condensed:style=Bold", halign = "center", valign = "center");
  }
}

// ---------- Connector supports ----------
// Ribs and plates that reach from the lid down onto the top of a connector (or behind its rear face).
// Insertion force, pull on the cable or side load is then taken by the enclosure instead of levering
// on the solder joints. The hood is fitted from above: everything runs vertically, there are no undercuts.
// Printed upside down like the hood: the supports grow upwards from the lid, no support structures needed.
//   e = [side, u0, u1, d0, d1, h]
//       u0 .. u1  position along the wall (board coordinate)
//       d0 .. d1  distance from the board edge inwards; d0 = support_wall -> joined to the inner wall face
//                 (inside a wall cutout the cutout trims the rib back to 0.4 mm behind the edge)
//       h         bottom edge above the board top side = top of the connector + clearance
support_gap  = 0.15;        // clearance between support and connector top at nominal size (0 = rests on it)
support_thickness = 2.4;         // rib thickness
support_wall  = -c - 0.2;    // d0 for "joined to the wall" (0.2 mm into the wall)
module support_block(e, Hin) {
  zb = z_pcb_top + e[5]; zt = z_pcb_top + Hin + 0.01;
  if (e[0] == "B") translate([e[1], e[3], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "T") translate([e[1], BY - e[4], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "L") translate([e[3], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
  if (e[0] == "R") translate([BX - e[4], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
}
// Ribs across the wall: one at centre + a for each a in offsets
function ribs(side, centre, offsets, d0, d1, h, thickness = support_thickness) = [for (a = offsets) [side, centre + a - thickness / 2, centre + a + thickness / 2, d0, d1, h]];

// Shoulder width of a single hole [centre, diameter, axis height, shoulder]: one number (same on both sides) or [left, right]
function shoulder_l(k) = len(k) > 3 ? (is_list(k[3]) ? k[3][0] : k[3]) : 0;
function shoulder_r(k) = len(k) > 3 ? (is_list(k[3]) ? k[3][1] : k[3]) : 0;

module wall_cut(o) {
  big = 10;
  if (len(o) > 4 && o[4] == "hull") {
    wall_profile(o[0], 1) hull() for (k = o[1]) {
      translate([k[0] - k[1] / 2, base_t - 1]) square([k[1], 1]);
      translate([k[0], z_pcb_top + k[2]]) circle(d = k[1]);
    }
  } else if (len(o) > 4 && o[4] == "separate") {
    // several round holes, each open downwards on its own (no shared slot)
    // fourth element = shoulder width: below the axis the slot is wider by the shoulder on both sides. The counterpart in the base
    // (wall from centre - d/2 - shoulder to centre + d/2 + shoulder, top edge just below the axis, recess "round") then carries a full
    // semicircular recess: the hole is exactly half in the base and half in the hood, the joint is horizontal at axis height.
    wall_profile(o[0], 1) for (k = o[1]) {
      hull() {
        translate([k[0] - k[1] / 2, base_t - 1]) square([k[1], 1]);
        translate([k[0], z_pcb_top + k[2]]) circle(d = k[1]);
      }
      // the shoulder may also be [left, right] (different widths) - e.g. where the block of the next connector follows directly
      // on the right and only a thin wall web would otherwise remain between two slots.
      if (len(k) > 3) translate([k[0] - k[1] / 2 - shoulder_l(k), base_t - 1]) square([k[1] + shoulder_l(k) + shoulder_r(k), z_pcb_top + k[2] - base_t + 1]);
    }
  } else if (len(o) > 4 && o[4] == "round") {
    zc = z_pcb_top + o[3]; r = o[2] / 2;
    if (o[0] == "B" || o[0] == "T") {
      y0 = o[0] == "B" ? -c - t - 1 : BY + c - 1;
      hull() {
        translate([o[1] - r, y0, base_t - 1]) cube([2 * r, t + 2, 1]);
        translate([o[1], y0, zc]) rotate([-90, 0, 0]) cylinder(r = r, h = t + 2);
      }
    } else {
      x0 = o[0] == "L" ? -c - t - 1 : BX + c - 1;
      hull() {
        translate([x0, o[1] - r, base_t - 1]) cube([t + 2, 2 * r, 1]);
        translate([x0, o[1], zc]) rotate([0, 90, 0]) cylinder(r = r, h = t + 2);
      }
    }
  } else {
    zt = z_pcb_top + o[3];
    if (o[0] == "B") translate([o[1], -c - t - 1, base_t - 1]) cube([o[2] - o[1], t + 2, zt - base_t + 1]);
    if (o[0] == "T") translate([o[1], BY + c - 1, base_t - 1]) cube([o[2] - o[1], t + 2, zt - base_t + 1]);
    if (o[0] == "L") translate([-c - t - 1, o[1], base_t - 1]) cube([t + 2, o[2] - o[1], zt - base_t + 1]);
    if (o[0] == "R") translate([BX + c - 1, o[1], base_t - 1]) cube([t + 2, o[2] - o[1], zt - base_t + 1]);
  }
}

module wall_slot(w) {
  z0 = z_pcb_top + w[3]; z1 = z_pcb_top + w[4];
  for (p = [w[1] : 4.5 : w[2] - 2]) {
    if (w[0] == "B") translate([p, -c - t - 1, z0]) cube([2, t + 2, z1 - z0]);
    if (w[0] == "T") translate([p, BY + c - 1, z0]) cube([2, t + 2, z1 - z0]);
    if (w[0] == "L") translate([-c - t - 1, p, z0]) cube([t + 2, 2, z1 - z0]);
    if (w[0] == "R") translate([BX + c - 1, p, z0]) cube([t + 2, 2, z1 - z0]);
  }
}

// ---------- Shaft from the lid down to a pin header / jumper / switch ----------
// A lid opening above a header is always a shaft down to just above the board: a jumper can be set with pliers and can only fall
// back onto its header, never into the enclosure.
//   s = [x0, y0, x1, y1, wall, bottom, recesses]
//       x0 .. x1, y0 .. y1  inner opening (board coordinates); a side may end at the inner wall face (x1 = BX + c etc.):
//                           the enclosure wall is then that side of the shaft
//       wall                wall thickness (approx. 1.6 mm)
//       bottom              lower end of the walls above the board top side (1 .. 1.5 mm: passes over tracks and flat SMD parts,
//                           no jumper (approx. 2.5 mm) can slip under it)
//       recesses            [[x0, y0, x1, y1, h], ...]: inside these boxes the wall ends only h above the board (over taller parts)
// The walls are clipped to the cavity, they never reach through the outer wall.
module shaft_wall(s, Hin) {
  difference() {
    intersection() {
      translate([s[0] - s[4], s[1] - s[4], z_pcb_top + s[5]]) cube([s[2] - s[0] + 2 * s[4], s[3] - s[1] + 2 * s[4], Hin - s[5] + 0.01]);
      translate([0, 0, z_pcb_top]) linear_extrude(Hin + 0.01) cavity2d();
    }
    translate([s[0], s[1], z_pcb_top - 1]) cube([s[2] - s[0], s[3] - s[1], Hin + 2]);
    if (len(s) > 6) for (a = s[6]) translate([a[0], a[1], z_pcb_top - 1]) cube([a[2] - a[0], a[3] - a[1], a[4] + 1]);
  }
}
// Matching opening in the lid (2nd child of hood)
module shaft_hole(s, Hin) {
  translate([s[0], s[1], z_pcb_top + Hin - 1]) cube([s[2] - s[0], s[3] - s[1], top_t + 2]);
}

// Light pipe for SMD LEDs (optional, clear / transparent filament)
module light_pipe(len) {
  cylinder(d = 2.7, h = len);
  cylinder(d = 4.0, h = 1.2);   // collar on the inside, keeps it from falling out
}

// Button extension (plunger): pin through the wall / lid, collar on the inside
module plunger(len, d = 3.2) {
  cylinder(d = d, h = len);
  cylinder(d = d + 2, h = 1.2);
}

// Print orientation: hood upside down, lid face on the print bed at z = 0
module print_pose(Hin) {
  Ht = z_pcb_top + Hin + top_t;
  translate([0, 0, Ht]) rotate([180, 0, 0]) children();
}
