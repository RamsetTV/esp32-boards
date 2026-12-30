// Closed frames around connectors, base and hood together. Version 1.14.
// Include after gehaeuse_lib.scad. The base carries the lower half of the opening, the hood the upper half; the joint runs through
// the middle of the connector. No view into the inside, no slot at the joint.
//
// Wall view: u = position along the wall (board coordinate), z = height above the board TOP side, d = distance from the board edge
// inwards (negative = outside the board; outer wall face = -c - t, inner wall face = -c).
// The hood is fitted from above and printed upside down, the base is printed flat: every cut of the hood is open downwards, every
// cut of the base open upwards. No supports.
fr_version = "1.14";
fr_gap   = 0.2;    // clearance around a connector, per side
fr_side  = 0.2;    // clearance beside the base wall in the hood, per side
fr_joint = 0.2;    // horizontal joint between base wall and hood (half of it on each side of the parting height)
fr_board = 0.3;    // clearance of every base part that stands in front of the board edge (the board is put in from above)
fr_air   = 0.3;    // clearance of hood parts above the board
fr_web   = 1.2;    // smallest thickness of a wall that carries a frame
fr_front = 0.4;    // a frame stands at most this far in front of the connector face when a plug grip has to reach it
fr_lip   = 0.3;    // only for the recessed RJ45 (rr_*, older boards): the 45 degree flare starts this far behind the socket face. Flush RJ45: see fr_schraeg
fr_cover = 1.0;    // the skirt behind the joint overlaps the vertical joints by this much

// ---------- Contours of the connectors (nominal size, without clearance) ----------
//   ["usb",  uc, zc, w, h, r]       USB-C shell: centre, width, height, corner radius (see fr_usb_*)
//   ["rund", uc, zc, d]             round: XLR nose, DC jack barrel, 3.5 mm jack, SMA, lying LED
//   ["eck",  uc, z0, w, h, r]       rectangle from z0 up: terminal block, DC jack body, slide switch, button (r may be 0)
//   ["poly", uc, z0, [[u, z], ..]]  any CONVEX outline: XT60
//   One more element [flare] at the end: the opening gets wider inwards by this much (shield springs of a flush RJ45, see fr_schraeg).
function fr_usb_hx(u)     = ["usb", u, 1.68, 8.94, 3.26, 1.17];     // HX TYPE-C 16P L10.0 (C41427495)
function fr_usb_cx90b2(u) = ["usb", u, 1.60, 8.94, 3.17, 1.25];     // Hirose CX90B2-24P (+-0.15)
function fr_xlr(u)        = ["rund", u, 12.5, 21.6];                // Neutrik NC3FAH1 / NC5FAH / NC3MAAH: nose
fr_rj45 = [16.0, 13.95, 1.3];                                       // HanRun HY931147C: body width, height, springs per side
fr_grip = [12.8, 6.8, 2.0];                                         // room for the overmould of a USB-C plug (at most 12.35 x 6.5 mm, specification)

module fr_2d(k, g = fr_gap) {
  if (k[0] == "usb")  translate([k[1], k[2]]) offset(r = k[5] + g, $fn = 64) square([k[3] - 2 * k[5], k[4] - 2 * k[5]], center = true);
  if (k[0] == "rund") translate([k[1], k[2]]) circle(d = k[3] + 2 * g, $fn = 120);
  if (k[0] == "eck")  translate([k[1] - k[3] / 2 - g, k[2] - g])
    if (k[5] > 0) translate([k[5], k[5]]) offset(r = k[5], $fn = 48) square([k[3] + 2 * g - 2 * k[5], k[4] + 2 * g - 2 * k[5]]);
    else square([k[3] + 2 * g, k[4] + 2 * g]);
  if (k[0] == "poly") translate([k[1], k[2]]) offset(delta = g) polygon(k[3]);
}
module fr_ab(k, g = fr_gap)  { hull() { fr_2d(k, g); translate([0, -60]) fr_2d(k, g); } }      // open downwards (hood)
module fr_auf(k, g = fr_gap) { hull() { fr_2d(k, g); translate([0,  60]) fr_2d(k, g); } }      // open upwards (base)
function fr_flare(k) = let(l = k[len(k) - 1]) is_list(l) && len(l) == 1 ? l[0] : 0;

// Extrudes a wall view (u, z) from d0 to d1
module fr_y(side, d0, d1) {
  if (side == "B") translate([0, d1, z_pcb_top])      rotate([90, 0, 0])  linear_extrude(d1 - d0) children();
  if (side == "T") translate([0, BY - d0, z_pcb_top]) rotate([90, 0, 0])  linear_extrude(d1 - d0) children();
  if (side == "L") translate([d0, 0, z_pcb_top])      rotate([90, 0, 90]) linear_extrude(d1 - d0) children();
  if (side == "R") translate([BX - d1, 0, z_pcb_top]) rotate([90, 0, 90]) linear_extrude(d1 - d0) children();
}
module fr_box(side, u0, u1, d0, d1, z0, z1) { fr_y(side, d0, d1) translate([u0, z0]) square([u1 - u0, z1 - z0]); }

// ---------- Frame in the outer wall ----------
// e = [side, u0, u1, zs, contours, front, pocket, skirt, mulde, tongues]       everything after contours is optional
//   u0 .. u1   width of the base wall that rises to the parting height; at least 1.5 mm more than the contours on each side.
//              Several connectors side by side: ONE entry with several contours (one straight joint, no thin webs).
//   zs         parting height = middle of the connector
//   contours   list of contours, see above
//   front      face of the connector (d). Needed only with a pocket or a flare; otherwise 0.
//   pocket     [w, h, r] or [w, h, r, zc]: room for the grip of a plug in front of a connector that stands behind the outer face; it
//              reaches to fr_front in front of the connector. USB-C: fr_grip. 0 = none. Only the "usb" contours of an entry get it.
//   skirt      [d0, d1, z1] or [d0, d1, z1, ua, ub] (own range along the wall) rib of the hood behind the joint, from fr_air above the board up to z1; closes the view through the
//              joint. Left out = default. 0 = none (something else closes the joint, or a part is in the way).
//   mulde      [u0, u1, z0, z1, d] long shallow recess of the outer face down to d, for grips larger than the specification (Smart Hub)
//   tongues    [left, right] 1 = tongue of the base behind the hood at the vertical joint u0 / u1 (0.8 x 0.8 mm; 1.2 mm of the hood wall stay): no view
//              through this joint. Default [0, 0]. Not where the joint lies in the rounded corner of the enclosure.
//   Example, USB-C in the rear wall, shell flush with the outer face (DMX):      ["T", 26, 40, 1.68, [fr_usb_hx(33)]]
//   Example, four ports, 0.5 mm in front of the board edge, with grip pockets:
//            ["B", 17.5, 82.5, 1.6, [for (x = ports) fr_usb_cx90b2(x)], -0.5, fr_grip]
//            LED holes in the same joint: add ["rund", 34, 2.0, 1.4] to the contours (1.4 + 2 x 0.2 = 1.8 mm hole)
//   Example, terminal block, body 15.24 x 10.06:                                 ["B", 0.6, 19.8, 5, [["eck", 10.16, 0, 15.24, 10.06, 0]]]
// Use: base  difference() { union() { base(..); fr_base_add(E); } fr_base_cuts(E); }
//      hood  hood(..) { union() { .. fr_hood_add(E); } union() { .. fr_hood_cuts(E); } }       no entry in openings / mauern any more
function fr_opt(e, i, v) = len(e) > i ? e[i] : v;
function fr_tasche(e) = is_list(fr_opt(e, 6, 0));
function fr_dp(e)     = fr_opt(e, 5, 0) - fr_front;            // bottom of the pocket (d)
function fr_skirt(e)  = fr_opt(e, 7, [fr_tasche(e) ? 0 : -0.3, fr_tasche(e) ? 1.0 : 0.8, e[3] + 1.5]);
function fr_pad(e)    = max(fr_dp(e) + fr_web, is_list(fr_skirt(e)) ? fr_skirt(e)[1] : -9);        // rear face of the hood part of a pocket frame
module fr_p2d(e, k) { p = e[6]; translate([k[1], len(p) > 3 ? p[3] : k[2]]) offset(r = p[2], $fn = 48) square([p[0] - 2 * p[2], p[1] - 2 * p[2]], center = true); }
// Room for the shield springs of a flush RJ45 (HanRun HY931147C, drawing REV.A/1: two springs per side, two on top, folded at the front edge). No thin lip:
// the side of the opening leans away from the front edge by fr_fs per mm of depth, only over the height of the side springs; above and below the
// wall is full. On top there are only two pockets 4 mm wide, open 0.25 mm more at the front, everywhere else the wall is full.
// Spring outline (largest size, calculated as an arc from the front edge, highest 3.4 mm behind it): side 1.24 - 0.107 (3.4 - x)^2, top 1.76 - 0.152 (3.4 - x)^2.
fr_fs    = 0.44;                                    // side: 0.2 mm at the front, 0.55 at 0.8 mm depth, 1.17 at the inner wall face; the springs reach 0.52 and 1.09
fr_fz    = [2.3, 11.8];                             // height of the side springs above the board, +-0.6 (read from the drawing: 2.9 .. 5.4 and 8.65 .. 11.15)
fr_fu    = [1.0, 5.0];                              // top springs, distance from the centre on both sides, +-0.35 (read from the drawing: 1.35 .. 4.65)
fr_ft    = [[-0.02, 0.25], [0.45, 0.25], [0.8, 0.55], [1.4, 1.0], [2.2, 1.45], [2.95, 1.66]];      // top: [depth, height above the opening]
module fr_schraeg(e, k, unten) {
  f = fr_flare(k);
  if (f > 0) {                                      // "eck" contours only; round ones in the same entry have no k[4]
    v = fr_opt(e, 5, 0); b = k[3] / 2 + fr_gap; h = k[2] + k[4] + fr_gap; l = f / fr_fs; z = unten ? [k[2] + fr_fz[0], 60] : [-60, k[2] + fr_fz[1]];
    hull() { fr_box(e[0], k[1] - b, k[1] + b, v, v + 0.001, z[0], z[1]); fr_box(e[0], k[1] - b - f, k[1] + b + f, v + l, v + l + 0.01, z[0], z[1]); }
    fr_box(e[0], k[1] - b - f, k[1] + b + f, v + l, v + 5.6, z[0], z[1]);
    if (!unten) {
      for (s = [-1, 1]) for (i = [0 : len(fr_ft) - 2]) hull() for (q = [fr_ft[i], fr_ft[i + 1]])
        fr_box(e[0], k[1] + min(s * fr_fu[0], s * fr_fu[1]), k[1] + max(s * fr_fu[0], s * fr_fu[1]), v + q[0], v + q[0] + 0.001, h - 1, h + q[1] + 0.001);
      fr_box(e[0], k[1] - b, k[1] + b, -c + 0.001, v + 5.6, h - 1, h + 1.66);      // behind the wall: skirts
    }
  }
}
module fr_tongues(e, cut) {
  g = cut ? 0.2 : 0; q = fr_opt(e, 9, [0, 0]);
  for (i = [0, 1]) if (q[i]) { u = e[1 + i];
    fr_box(e[0], i == 0 ? u - 0.8 - g : u - 0.6, i == 0 ? u + 0.6 : u + 0.8 + g, -c - 0.8 - g, cut ? -c + 0.05 : -c, base_t - z_pcb_top - (cut ? 1 : 0.01), e[3] + (cut ? 0.5 : -0.5) * fr_joint); }
}
// Entries with a flare (flush RJ45): the flare also removes the skirt beside the socket. There the joint rises by 0.45 mm at 45 degree right behind the
// outer face, base and hood alike: no straight line passes it.
fr_step = 0.45;
function fr_flared(e) = len([for (k = e[4]) if (fr_flare(k) > 0) 1]) > 0;
module fr_stufe(e, cut) {
  z = e[3] + (cut ? 0.5 : -0.5) * fr_joint; s = cut ? 0 : fr_side; zu = base_t - z_pcb_top - 0.01;
  if (fr_flared(e)) hull() {
    fr_box(e[0], e[1] + s, e[2] - s, -c - t - (cut ? 0.01 : 0), -c - t + 0.001, zu, z);
    fr_box(e[0], e[1] + s, e[2] - s, -c - t + fr_step, cut ? -c + 0.2 : -c, zu, z + fr_step);
  }
}
module fr_base_add(es) {
  for (e = es) intersection() { translate([0, 0, base_t - 0.01]) linear_extrude(60) ring2d(); fr_stufe(e, false); }
  for (e = es) fr_tongues(e, false);
  for (e = es) {
    top = e[3] - fr_joint / 2; zf = base_t - z_pcb_top;
    intersection() {
      translate([0, 0, base_t - 0.01]) union() { linear_extrude(60) ring2d(); linear_extrude(2) ring2d(0.35); }
      fr_box(e[0], e[1] + fr_side, e[2] - fr_side, -c - t - 1, -c + 0.7, zf - 1, top);
    }
    if (fr_tasche(e)) for (k = e[4]) if (k[0] == "usb") fr_box(e[0], k[1] - e[6][0] / 2 - 1, k[1] + e[6][0] / 2 + 1, -c - 0.01, -fr_board, zf - 0.01, top);
  }
}
module fr_mulde(e) { m = fr_opt(e, 8, 0); if (is_list(m)) fr_box(e[0], m[0], m[1], -c - t - 1, m[4], m[2], m[3]); }
module fr_base_cuts(es) {
  for (e = es) fr_mulde(e);
  for (e = es) for (k = e[4]) {
    fr_y(e[0], -c - t - 1, 0) fr_auf(k);
    fr_schraeg(e, k, true);
    if (fr_tasche(e) && k[0] == "usb") fr_y(e[0], -c - t - 1, fr_dp(e)) fr_p2d(e, k);
  }
}
module fr_hood_add(es) {
  for (e = es) {
    s = fr_skirt(e); z0 = e[3] + fr_joint / 2;
    intersection() {
      union() {
        if (is_list(s)) fr_schuerze(e, s);
        if (fr_tasche(e)) for (k = e[4]) if (k[0] == "usb") {
          b = e[6][0] / 2 + 1; h = (len(e[6]) > 3 ? e[6][3] : k[2]) + e[6][1] / 2 + 1; w = fr_pad(e) + c;
          hull() { fr_box(e[0], k[1] - b, k[1] + b, -c - 0.2, fr_pad(e), z0, h); fr_box(e[0], k[1] - b, k[1] + b, -c - 0.2, -c - 0.1, z0, h + w); }
        }
      }
      translate([0, 0, z_pcb_top]) linear_extrude(200) offset(delta = 0.2) cavity2d();
    }
  }
}
// Skirt: joined to the wall above the joint; its upper end is a 45 degree face (it looks towards the print bed)
module fr_schuerze(e, s) {
  u0 = len(s) > 3 ? s[3] : e[1] - fr_cover; u1 = len(s) > 3 ? s[4] : e[2] + fr_cover; z0 = e[3] + fr_joint / 2; zt = max(s[2], z0 + 0.4);
  fr_box(e[0], u0, u1, s[0], s[1], fr_air, zt);
  hull() { fr_box(e[0], u0, u1, -c - 0.2, s[1], z0, zt); fr_box(e[0], u0, u1, -c - 0.2, -c - 0.1, z0, zt + s[1] + c); }
}
module fr_hood_cuts(es) {
  for (e = es) { fr_mulde(e); fr_tongues(e, true); fr_stufe(e, true); }
  for (e = es) {
    s = fr_skirt(e); de = max(is_list(s) ? s[1] : -c, fr_tasche(e) ? fr_pad(e) : -9) + 0.1;
    fr_box(e[0], e[1], e[2], -c - t - 1, -c + 0.05, base_t - z_pcb_top - 1, e[3] + fr_joint / 2);
    intersection() {                                // rounded corners of the enclosure: 0.2 mm behind the base wall
      translate([0, 0, base_t - 1]) linear_extrude(80) ring2d(0.2);
      fr_box(e[0], e[1], e[2], -c - t - 1, 4, base_t - z_pcb_top - 1, e[3] + fr_joint / 2);
    }
    for (k = e[4]) {
      fr_y(e[0], -c - t - 1, de) fr_ab(k);
      fr_schraeg(e, k, false);
      if (fr_tasche(e) && k[0] == "usb") fr_y(e[0], -c - t - 1, fr_dp(e)) fr_p2d(e, k);
    }
  }
}

// ---------- RJ45 behind the outer wall: recess with a closed frame ----------
// Present boards: the face of the HY931147C lies 0.15 mm BEHIND the board edge (IR-RF Pro 0.14, Max 0.0). No part of the base can
// stand beside it, because the board is put in from above. The hood therefore carries the frame beside and above the socket, the
// base a sill in front of the board edge below it.
// r = [side, uc, front, u0, u1, [low, high], reliefs]
//   uc, front    centre and face of the socket (d);   u0 .. u1  recess (room for finger and latch), at least uc -+ 8.4
//   [low, high]  side wall of the recess at u0 / at u1: 1 = own wall; 0 = the wall of the next connector follows directly;
//                2 = as 0, and the hood gets a web of 1.6 mm behind that wall (XLR beside RJ45: without it only a 0.2 mm sliver is left there)
//   reliefs      (optional) [[ua, ub, h, d0], ..] parts on the board beside the socket: from ua to ub the set-back wall starts h above the
//                board from depth d0 inwards; the front of the wall stays closed (d0 at least 0.5)
//   Example DMX Mini LAN: ["B", 58.9, 0.15, 50.5, 71.1, [2, 1]]
// Use: rr_base_add(R), rr_base_cuts(R), rr_hood_add(R, H), rr_hood_cuts(R, H) in the same places as fr_*.
// New boards (face at -2.80, flush with the outer wall): no recess, one entry of fr_* instead, base and hood half / half:
//   ["B", uc - 11, uc + 11, 7, [["eck", uc, 0, 16, 13.95, 0, [1.3]]], -2.8]
rr_w    = 1.6;     // thickness of the set-back wall and of the side walls
rr_sill = 1.4;     // thickness of the sill
rr_top  = 0.3;     // top of the sill above the board (LEDs of the socket start at 0.5)
rr_roof = 2.0;     // height of the frame above the socket
function rr_d(r)  = r[2] - 0.15;                            // outer face of the set-back wall
function rr_ds(r) = min(rr_d(r), 0) - fr_board;             // rear face of the sill
module rr_hood_add(rs, Hin) {
  for (r = rs) intersection() {
    fr_box(r[0], r[3] - (r[5][0] ? rr_w : 0), r[4] + (r[5][1] ? rr_w : 0), -c - 0.2, rr_d(r) + rr_w, 0.2, Hin + 0.1);
    linear_extrude(300) offset(0.2) cavity2d();
  }
}
module rr_hood_cuts(rs, Hin) {
  for (r = rs) {
    b = fr_rj45[0] / 2 + fr_gap; h = fr_rj45[1] + fr_gap; f = fr_rj45[2]; zu = base_t - z_pcb_top - 1; d = r[2] + fr_lip;
    fr_box(r[0], r[3], r[4], -c - t - 1, rr_d(r), zu, min(h + rr_roof, Hin));                      // recess
    fr_box(r[0], r[1] - b, r[1] + b, -c - t - 1, d + 0.01, zu, h);                                  // opening
    hull() {                                                                                        // side springs: 45 degree wider behind the lip
      fr_box(r[0], r[1] - b, r[1] + b, d, d + 0.01, zu, h);
      fr_box(r[0], r[1] - b - f, r[1] + b + f, d + f, d + f + 1, zu, h);
    }
    e = r[2] + 0.05;                                                                                // top springs: the lip above is made of layers, no full bead needed
    hull() { fr_box(r[0], r[1] - b, r[1] + b, e, e + 0.01, h - 1, h); fr_box(r[0], r[1] - b, r[1] + b, e + f, d + f + 1, h - 1, h + f); }
    for (s = [0, 1]) if (r[5][s] == 2) { v = r[3 + s] + (s == 0 ? -0.3 : 0.3);                      // web beside a neighbour: free of the sill
      fr_box(r[0], min(v, r[3 + s]) - (s == 0 ? fr_side : 0.01), max(v, r[3 + s]) + (s == 0 ? 0.01 : fr_side), -c - t - 1, rr_ds(r) + fr_side, zu, rr_top + fr_joint); }
    for (q = fr_opt(r, 6, [])) fr_box(r[0], q[0], q[1], q[3], rr_d(r) + rr_w + 0.1, zu, q[2]);
  }
}
module rr_base_add(rs) {
  for (r = rs) {
    a = r[3] + (r[5][0] == 1 ? fr_side : -0.3); b = r[4] - (r[5][1] == 1 ? fr_side : -0.3); zf = base_t - z_pcb_top - 0.01;
    fr_box(r[0], a, b, rr_ds(r) - rr_sill, rr_ds(r), zf, rr_top);
    intersection() {
      fr_box(r[0], a, b, rr_ds(r) - 0.01, rr_d(r) + rr_w, zf, -pcb_t - 0.3);                        // foot below the board
      linear_extrude(200) offset(-0.3) cavity2d();
    }
  }
}
module rr_base_cuts(rs) {                                                                           // room in front of the sill, bevelled floor
  for (r = rs) { zf = base_t - z_pcb_top; d = rr_ds(r) - rr_sill;
    fr_box(r[0], r[3], r[4], -c - t - 1, d, zf, 60);
    hull() { fr_box(r[0], r[3], r[4], -c - t - 1, d - 0.2, zf, zf + 1); fr_box(r[0], r[3], r[4], -c - t - 1, -c - t, zf - 1, zf); }
  }
}

// ---------- XLR (Neutrik, chassis shape A): replaces xp_mauern and xp_hood_cuts; xp_hood_add, screws and supports stay ----------
// Ring of 22.0 mm (nose 21.6) in the outer wall, lower half in the base, upper half in the hood. Several sockets: one entry.
//   fr_xlr_e(u0, u1, [axis, ..])  entry for fr_base_add, fr_base_cuts and fr_hood_cuts (side "B");  u at least axis -+ 12.5
//   rx_hood_cuts(xs, Hin)         with the list xs of xp_*: panel, slot, screw, finger notch
//   Example: XE = [fr_xlr_e(0.1, 50.5, [12.6, 37.8])];
rx_slot  = 22.2;         // slot of the panel behind the ring (Neutrik panel cutout: at least 22)
rx_lever = [7, 24.8];    // gap in the panel for the arm of the PUSH tab: width, top above the board; the flange (25.3) closes the view
                         // (arm 4.94 wide, up to 23.45, Neutrik 3D model)
rx_notch = 5.4;          // left edge of the finger notch from the axis (tab +-5.0): leaves a web of 1.4 mm beside the pocket of the screw head
function fr_xlr_e(u0, u1, axes) = ["B", u0, u1, xp_axis, [for (a = axes) fr_xlr(a)], 0, 0, 0];
// Lip of the base below the nose: covers the strip of board that is visible at an angle through the lower half of the ring. It reaches rx_lip over
// the board edge, underside 45 degree (no supports). The board then goes in slightly tilted, front edge first under the lip, then the rear down.
//   rx_base_add([axis, ..])   in the base, inside the union next to fr_base_add
rx_lip = [0.8, 7, 4];    // reach over the board edge, half width, upper end above the board
module rx_base_add(axes) {
  for (a = axes) intersection() {
    fr_y("B", -c - 0.3, rx_lip[0]) difference() {
      translate([a - rx_lip[1], -c]) square([2 * rx_lip[1], rx_lip[2] + c]);
      translate([a, xp_axis]) circle(d = fr_xlr(a)[3] + 2 * fr_gap, $fn = 120);
    }
    translate([a - 20, 0, z_pcb_top]) rotate([90, 0, 90]) linear_extrude(40) polygon([[-9, -9], [-c - 0.01, -c + fr_air], [rx_lip[0] + 1, rx_lip[0] + 1 + fr_air], [rx_lip[0] + 1, 60], [-9, 60]]);
  }
}
// ---------- NEW BOARDS (from 2026-12-30): XLR 5.20 mm and RJ45 2.95 mm further out ----------
// XLR flange front 0.315 mm in front of the board edge, nose face -3.0; RJ45 face -2.80 = outer wall face. The outer wall is the front panel; base and hood
// close half / half around the nose. ONE straight joint at the XLR axis (12.5) for XLR and RJ45 together, no steps, no thin tongues.
//   rn_e(u0, u1, [axis, ..], rj)   entry for fr_base_add, fr_base_cuts, fr_hood_add, fr_hood_cuts; rj = centre of an RJ45 on the same wall or [] (none)
//   xs as for xp_*, flange = 4.885 - 5.20:  xp_hood_add(xs, H), rx_hood_cuts(xs, H) in the hood; xp_base_cuts(xs) in the base (second screw, lower right ear); rn_flange_cuts(xs) in the base, rn_flange_cuts(xs, true) in the hood
//   In your file, after the includes:  cs_xlr_flange = 4.885 - 5.20;   cs_rj45_front = 0.15 - 2.95;  cs_rj45_rear = cs_rj45_front + 21.60;
//                                      cs_rj45_spring = [cs_rj45_front + 7.2, 15.71];      (supports of the lid follow the parts)
//   No xp_mauern, xp_base_add, rx_base_add, rr_*. The board goes straight in from above.
//   RJ45 alone (no XLR beside it): ["T", uc - 11, uc + 11, 7, [fr_rj(uc)], -2.8]        (11: the flare leaves a web of 1.3 mm at the inner face; 10 left only 0.3)
//   Example new DMX Mini LAN: [rn_e(0.1, 71.9, [12.6, 37.8], 60.9)]
fr_xlr_nose = 21.8;                                                  // nose in the Neutrik 3D model (r 10.90)
function fr_rj(u) = ["eck", u, 0, fr_rj45[0], fr_rj45[1], 0, [fr_rj45[2]]];
function rn_e(u0, u1, axes, rj = []) = let(q = is_num(rj)) ["B", u0, u1, xp_axis,
  concat([for (a = axes) ["rund", a, xp_axis, fr_xlr_nose]], q ? [fr_rj(rj)] : []), -2.8, 0, q ? [-0.3, 0.8, 14, rj + 8, u1 + 1] : 0, 0, [0, q ? 1 : 0]];
// Room for the flange in base AND hood (0.2 mm all round): it reaches into the rounded inner corner of the enclosure and up to ribs beside it.
//   rn_flange_cuts(xs) in the cuts of the base, rn_flange_cuts(xs, true) in the cuts of the hood (open downwards: the hood passes the flange when it goes on)
rn_flange = [12.8, 12.65, 3.9, 25.3];                                // left and right of the axis, thickness, top above the board
module rn_flange_cuts(xs, hood = false) {
  for (x = xs) fr_box("B", x[1] - rn_flange[0] - 0.2, x[1] + rn_flange[1] + 0.2, xp_back(x), x[2] + rn_flange[2] + 0.2, hood ? base_t - z_pcb_top - 1 : -0.1, rn_flange[3] + 0.2);
}
module rx_hood_cuts(xs, Hin) {
  for (x = xs) {
    a = x[1]; za = xp_axis; k = xp_unten(x) ? ["rund", a, za, fr_xlr_nose] : fr_xlr(a); fah = x[0] == "fah"; dn = max(min(x[2] - 2.9, xp_front(x)), -c);          // up to the face of the nose
    fr_y("B", -c - t - 1, dn) fr_ab(k);                                                              // ring; behind the base wall open downwards
    fr_y("B", dn - 0.01, xp_back(x) + 1) hull() { translate([a, za]) circle(d = k[3] + 2 * fr_gap + (xp_unten(x) ? 0 : 0.2), $fn = 120); translate([a - rx_slot / 2, -30]) square([rx_slot, 1]); }
    fr_y("B", -c - t - 1, xp_front(x)) {
      translate([a - xp_ear, za + xp_ear]) circle(d = xp_head_d, $fn = 48);                          // screw head, upper left ear
      if (fah && !xp_unten(x)) translate([a - rx_notch, za + xp_notch[2]]) square([rx_notch + xp_notch[1], Hin + 20]);     // finger notch for PUSH
    }
    if (fah) fr_y("B", xp_unten(x) ? -c - t - 1 : xp_front(x) - 0.01, xp_back(x) + 1) translate([a - rx_lever[0] / 2, za]) square([rx_lever[0], rx_lever[1] - za]);
    fr_y("B", -c - t - 1, xp_back(x) + 0.5) translate([a - xp_ear, za + xp_ear]) circle(d = xp_hole_d, $fn = 32);
  }
}

// ---------- Terminal blocks BEHIND the board edge: closed windows in the hood ----------
// The wall of the hood stays whole down to the base; each block gets a window, its lining reaches inwards to fr_gap in front of the face of
// the block and covers its edge by tw_ueber on all sides. No base part, no board edge visible. The lower edge of a window is a bridge
// when the hood is printed upside down (up to 15 mm). Several blocks: one entry, one common lining with posts between the windows.
// w = [side, front, [[uc, width, height], ..]]      front = face of the blocks (d, positive); size of the bodies
//   Example, four PHOENIX 1729131:  ["B", 1.27, [for (u = [10.16, 26.67, 43.18, 59.69]) [u, 15.24, 10.06]]]
// Use: tw_hood_add(W), tw_hood_cuts(W) in the hood; nothing in the base, nothing in openings / mauern.
tw_ueber = 0.3;
tw_w     = 1.6;      // lining around the windows
module tw_hood_add(ws) {
  for (w = ws) {
    u0 = min([for (b = w[2]) b[0] - b[1] / 2]) - tw_w; u1 = max([for (b = w[2]) b[0] + b[1] / 2]) + tw_w; h = max([for (b = w[2]) b[2]]) + tw_w; d = w[1] - fr_gap;
    intersection() {
      hull() { fr_box(w[0], u0, u1, -c - 0.2, d, fr_air, h); fr_box(w[0], u0, u1, -c - 0.2, -c - 0.1, fr_air, h + d + c); }
      translate([0, 0, z_pcb_top]) linear_extrude(200) offset(delta = 0.2) cavity2d();
    }
  }
}
module tw_hood_cuts(ws) {
  for (w = ws) for (b = w[2]) fr_box(w[0], b[0] - b[1] / 2 + tw_ueber, b[0] + b[1] / 2 - tw_ueber, -c - t - 1, w[1], fr_air + 0.8, b[2] - tw_ueber);
}

// ---------- Side plug in rails (closes a plain cutout of the hood, e.g. above a pin header) ----------
// The plug is pushed into two rails on the inner face of the hood wall from below while the hood is off, up to a stop. A snap hook in the
// hood holds it there: it cannot fall inwards, outwards or down and is lifted together with the hood. With the hood in place the base wall
// ("blanking_plug" wall in base_walls, unchanged) closes the way down. The outer face is flush, a collar covers the gap all round.
// The cable notch is open DOWNWARDS: the cable lies on the base wall, the hood comes down over it and lifts off with the cable connected.
// p = [side, u0, u1, zb, h, hook]     u0..u1, h = cutout in the hood (as in openings), zb = top edge of the base wall (as in base_walls),
//                                     hook = 1: snap hook at u1, -1: at u0. Room needed inside: 2.5 mm beside the cutout, 3.6 mm behind the wall.
// Use: ph_hood_add(p) in the additions of the hood; ph_plug_print(p) and ph_plug_print(p, [uc, width, height]) for the two plugs.
// Print: hood upside down, plug with the outer face down, no supports.
ph_side = 0.2;     // clearance beside and above the plug = joint seen from outside
ph_ov   = 0.8;     // the collar reaches this far behind the wall, its 45 degree face keeps 0.21 mm to the edge of the wall
ph_dc   = 2.1;     // rear face of the collar behind the inner wall face
ph_top  = 1.4;     // the upper edge of the collar is only this deep between the rails: room for the wires of a header close to the wall
ph_lip  = 2.35;    // front face of the rail lip (0.25 mm behind the collar)
ph_lt   = 1.2;     // thickness of lip and snap hook
ph_bw   = 1.6;     // width of the rail beside the collar
ph_low  = 0.6;     // lower end of the rails above the board
ph_fix  = 15.0;    // the snap hook is free below this height: long and thin, because its layers lie across the bending direction
ph_hz   = 2.6;     // lower edge of the collar above the snap nose
ph_nose = 0.9;     // the nose stands out this far
module ph_box(p, u0, u1, a, b, z0, z1) { fr_box(p[0], u0, u1, -c + a, -c + b, z0, z1); }     // a, b = depth behind the inner wall face
module ph_prism(p, u0, u1, pts) {                                                          // convex profile [depth, height], extruded along the wall
  hull() for (q = pts) ph_box(p, u0, u1, q[0], q[0] + 0.001, q[1], q[1] + 0.001);
}
module ph_hood_add(p) {
  ua = p[1] + ph_side; ub = p[2] - ph_side; k = p[5];
  e = ph_ov + ph_side; r = ph_lip + ph_lt; zs = p[4] + ph_ov;       // stop
  difference() { union() {
  // rail without hook (at u0 when the hook is at u1)
  a0 = k > 0 ? ua - e - ph_bw : ub + e;  a1 = a0 + ph_bw;
  l0 = k > 0 ? a0 : ub + 0.15;           l1 = k > 0 ? ua - 0.15 : a1;
  ph_box(p, a0, a1, -0.2, r, ph_low, zs + 0.01);
  ph_prism(p, l0, l1, [[ph_lip, zs + 0.01], [ph_lip, ph_low + 0.6], [ph_lip + 0.4, ph_low], [r, ph_low], [r, zs + 0.01]]);
  // rail with the snap hook
  b0 = k > 0 ? ub + e : ua - e - ph_bw;  b1 = b0 + ph_bw;
  h0 = k > 0 ? ub + 0.15 : b0;           h1 = k > 0 ? b1 : ua - 0.15;
  ph_box(p, b0, b1, -0.2, ph_lip - 0.4, ph_low + 0.7, zs + 0.01);
  ph_box(p, b0, b1, -0.2, r, ph_fix, zs + 0.01);
  ph_box(p, h0, h1, ph_lip, r, ph_fix, zs + 0.01);
  ph_box(p, h0, h1, ph_lip, r, ph_low, ph_fix + 0.01);
  ph_prism(p, h0, h1, [[ph_lip + 0.01, ph_hz - 0.15], [ph_lip - ph_nose, ph_hz - 0.8], [ph_lip - ph_nose, ph_hz - 1.1], [ph_lip + 0.01, ph_low]]);
  // stops above both ends of the collar, 45 degrees up to the wall; the middle stays free for wires that come over the collar
  for (s = [[min(a0, b0), ua + 1.7], [ub - 1.7, max(a1, b1)]])
    hull() { ph_box(p, s[0], s[1], -0.2, r, zs, zs + 1.2); ph_box(p, s[0], s[1], -0.2, -0.1, zs, zs + 1.2 + r + 0.1); }
  }
  for (m = MH) translate([m[0], m[1], z_pcb_top - 1]) cylinder(d = screw_core, h = 15); }     // screw holes stay free
}
module ph_plug(p, notch = 0) {
  ua = p[1] + ph_side; ub = p[2] - ph_side; g = 0.2; zt = p[4] - g; zi = p[3] + g; q = 0.083; k = p[5];     // q: the 45 degree faces keep the same distance as the straight ones
  difference() {
    union() {
      ph_prism(p, ua, ub, [[-t, zt], [-t, zi - t + chamfer_l], [-t + chamfer_l - q, zi - t + chamfer_l], [0, zi + q], [0, zt]]);
      ph_box(p, ua, ub, -0.01, 0.11, 0.4, zt);
      hull() { ph_box(p, ua, ub, 0.1, 0.11, 0.4, zt); ph_box(p, ua - ph_ov, ub + ph_ov, ph_ov + 0.1, ph_dc, 0.4, zt + ph_ov); }
    }
    ph_box(p, ua + 1.8, ub - 1.8, 0, 9, -9, zt - 1.8);                                                   // room for the wires behind the plug
    ph_box(p, ua + 1.8, ub - 1.8, ph_top, 9, -9, zt + 9);
    if (k > 0) ph_box(p, ub - 0.1, ub + 9, -0.2, 9, -9, ph_hz); else ph_box(p, ua - 9, ua + 0.1, -0.2, 9, -9, ph_hz);     // corner for the nose
    if (is_list(notch)) fr_y(p[0], -c - t - 1, 9) hull() { for (s = [-1, 1]) translate([notch[0] + s * (notch[1] / 2 - 0.5), notch[2] - 0.5]) circle(r = 0.5, $fn = 32); translate([notch[0] - notch[1] / 2, -9]) square([notch[1], 1]); }
  }
}
module ph_plug_print(p, notch = 0) {
  if (p[0] == "R") translate([0, 0, BX + c + t]) rotate([0, 90, 0])  ph_plug(p, notch);
  if (p[0] == "L") translate([0, 0, c + t])      rotate([0, -90, 0]) ph_plug(p, notch);
  if (p[0] == "B") translate([0, 0, c + t])      rotate([90, 0, 0])  ph_plug(p, notch);
  if (p[0] == "T") translate([0, 0, BY + c + t]) rotate([-90, 0, 0]) ph_plug(p, notch);
}
