// Shared enclosure library for the LED-Controller V2 Lite, Mini, Nano, the IR-RF-Controller and the DMX boards.
// Rectangular boards (Mini, Nano): the device file sets BX, BY, R, MH (and STUETZEN if needed) AFTER the include.
// Lite / IR-RF board: 93.98 x 93.98 mm, corner radius 3.05 mm, 4 mounting holes (same positions on both boards).
// Coordinates are board coordinates in mm (origin bottom left, outputs / XLR at the bottom edge).
//
// Structure: base (flat plate, standoffs, mounting tabs) + hood (walls and lid).
// At each mounting hole an M3 x 16 socket head cap screw goes in from below through base and board into the screw boss
// of the hood (2.7 mm hole, self-tapping); its head is recessed in the base. The board is clamped between standoff and boss.
// Printing: base flat; hood upside down (lid face on the print bed), without supports.
$fn = 48;

B      = 93.98;   // board size Lite / IR-RF (square)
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
fase_l = 0.8;     // blanking plug: straight step at the outer end of the chamfer

z_pcb_bot = base_t + so_h;
z_pcb_top = z_pcb_bot + pcb_t;

MH = [[3.81, 27.94], [26.54, 90.17], [89.66, 4.32], [62.48, 90.17]];   // mounting holes [x, y]
STUETZEN = [];      // additional support posts without screw: [x, y] or [x, y, d] (e.g. for boards with only 2 mounting holes)

screw_clear = 3.4;  // M3 clearance hole
screw_core  = 2.7;  // core hole in the boss (M3 self-tapping; for an M3 threaded insert: 4.0)
dome_d      = 6.0;
// The bosses sit flush on the board (with a gap, tightening the screws distorts the hood). The hood therefore rests on the
// board and not on the base: its wall ends one print layer (0.2 mm) above the base.
dom_luft    = 0;      // gap boss -> board top side
wand_luft   = 0.2;    // gap hood wall -> base
// Screws from below: "zylinder" = M3 socket head cap screw (ISO 4762 / DIN 912: head 5.5 mm x 3.0 mm), recessed in the base
//                     "senk"     = M3 countersunk screw
schraubenkopf = "zylinder";
kopf_d = 6.2;            // counterbore: head diameter 5.5 mm + clearance
kopf_t = 3.4;            // counterbore depth: the 3.0 mm head sits 0.4 mm below the base surface
brueckenschicht = 0.2;   // layer height; used for the two bridging layers above the counterbore (printing without supports)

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
module ring2d(ein = 0) { difference() { outer2d(); offset(-ein) cavity2d(); } }

// Extrudes a 2D profile drawn in wall view (u = position along the wall, z = height) through the wall
// (1 mm overhang outside, `innen` mm inside)
module wand_profil(seite, innen = 1) {
  dd = t + 1 + innen;
  if (seite == "B") translate([0, -c + innen, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (seite == "T") translate([0, BY + c + t + 1, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (seite == "L") translate([-c - t - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
  if (seite == "R") translate([BX + c - innen, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
}

// Sweeps a 2D cross-section (d = distance from the OUTER wall face inwards, z = height) along the wall from u0 to u1
module quer(seite, u0, u1) {
  if (seite == "L") translate([-c - t, u1, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (seite == "R") translate([BX + c + t, u1, 0]) mirror([1, 0, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (seite == "B") translate([u0, -c - t, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
  if (seite == "T") translate([u0, BY + c + t, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
}

// ---------- Base walls ("Mauern") ----------
// Close the lower part of a hood cutout (cover the board underside and the solder joints).
// m = [side, from, to, top edge relative to the board top side]             straight wall
//     [side, from, to, top, ["rund", centre, diameter, axis height]]          with a round recess (e.g. XLR)
//     [side, from, to, top, ["rund", [[centre, diameter, axis height], ...]]] with several recesses (antennas, horizontal LEDs)
//     [side, from, to, top, "stopfen"]                                        with a chamfer for the blanking plug
//     [side, from, to, top, ["stufe", [[from, to, top], ...]]]                lower in sections (e.g. USB-C next to a terminal block
//                                                                             in ONE shared cutout)
module mauer_roh(m) {
  zo = z_pcb_top + m[3];
  typ = len(m) > 4 ? m[4] : 0;
  intersection() {
    translate([0, 0, base_t - 0.01]) union() {
      linear_extrude(60) ring2d();
      linear_extrude(2) ring2d(0.35);          // foot: joins the wall to the centring rim
    }
    wand_profil(m[0], 0.7) difference() {
      translate([m[1] + sp, 0]) square([m[2] - m[1] - 2 * sp, zo]);
      // one recess ["rund", centre, diameter, axis height] or several ["rund", [[centre, diameter, axis height], ...]]
      if (is_list(typ) && typ[0] == "rund") {
        if (is_list(typ[1])) for (k = typ[1]) translate([k[0], z_pcb_top + k[2]]) circle(d = k[1], $fn = 120);
        else translate([typ[1], z_pcb_top + typ[3]]) circle(d = typ[2], $fn = 120);
      }
      if (is_list(typ) && typ[0] == "stufe") for (s = typ[1]) translate([s[0], z_pcb_top + s[2]]) square([s[1] - s[0], 100]);
    }
  }
}
module mauer(m) {
  typ = len(m) > 4 ? m[4] : 0;
  if (typ == "stopfen") {
    zo = z_pcb_top + m[3];
    intersection() {
      mauer_roh(m);
      quer(m[0], m[1] - 1, m[2] + 1)
        polygon([[-2, 0], [-2, zo - (t - fase_l)], [fase_l, zo - (t - fase_l)], [t, zo], [t + 2, zo], [t + 2, 0]]);
    }
  } else mauer_roh(m);
}

// ---------- Blanking plug ----------
// Closes the rest of a cutout above a "stopfen" wall. It is neither glued nor screwed:
//  - at the bottom its chamfer rests on the base wall (cannot slide inwards),
//  - a bevelled collar reaches behind the hood wall on the inside (cannot move outwards),
//  - a foot rests on the board edge (cannot tilt inwards).
// It is captive once base and hood are screwed together. m = wall entry, h_oben = top edge of the cutout above the board
module stopfen(m, h_oben, fuss = 1.9) {
  g = 0.15; sps = 0.2; ov = 1.2;
  zo = z_pcb_top + m[3]; zl = zo - (t - fase_l); zt = z_pcb_top + h_oben;
  u0 = m[1] + sps; u1 = m[2] - sps;
  zf = z_pcb_top + 0.4;
  quer(m[0], u0, u1) polygon([[0, zl + g], [fase_l, zl + g], [t, zo + g], [t, zt - g], [0, zt - g]]);
  hull() {
    quer(m[0], u0, u1) polygon([[t - 0.01, zf], [t, zf], [t, zt - g], [t - 0.01, zt - g]]);
    quer(m[0], u0 - ov, u1 + ov) polygon([[t + ov, zf], [t + ov + 0.4, zf], [t + ov + 0.4, zt - g + ov], [t + ov, zt - g + ov]]);
  }
  quer(m[0], u0 + 1, u1 - 1)
    polygon([[t - 0.01, z_pcb_top + 0.15], [t + c + fuss, z_pcb_top + 0.15], [t + c + fuss, z_pcb_top + 1.8], [t - 0.01, z_pcb_top + 1.8]]);
}
// Print orientation: outer face on the print bed, no supports
module stopfen_druck(m, h_oben) {
  if (m[0] == "R") translate([0, 0, BX + c + t]) rotate([0, 90, 0]) stopfen(m, h_oben);
  if (m[0] == "L") translate([0, 0, c + t]) rotate([0, -90, 0]) stopfen(m, h_oben);
  if (m[0] == "B") translate([0, 0, c + t]) rotate([90, 0, 0]) stopfen(m, h_oben);
  if (m[0] == "T") translate([0, 0, BY + c + t]) rotate([-90, 0, 0]) stopfen(m, h_oben);
}

// ---------- Wall-socket frame (mounting without drilling) ----------
// Flat plate at the top edge of the base, as wide as the base. It lies on the wall around the insert of a flush-mounted
// wall socket; the cover frame of the socket clamps it with its rim. The enclosure hangs below it.
// The visible margin around the cover has the same width on all sides, visible edges are chamfered, corners are rounded
// (outside like the enclosure, inside 1.5 mm), with a ramp down to the base. Use together with base([], mauern).
//   loch       edge length of the square opening (the metal ring passes through, the cover frame rests on the rim)
//   abdeckung  outer size of the cover frame (only for the uniform margin; the opening defines the fit)
//   spalt      visible strip between cover frame and enclosure
//   dicke      plate thickness, fase = chamfer on the visible edges
module steckdosen_rahmen(loch = 76, abdeckung = 80.8, spalt = 3, dicke = 2, fase = 0.8, kabel = [], tunnel_h = 0, seite_h = 0, seite_bis = -c - t) {
  // seite_h > 0: SIDE CHANNEL - the tunnel does not end at the left enclosure edge but runs in an arc around the
  //         top left corner and down the left side of the enclosure to y = seite_bis (default: bottom edge of the base).
  //         seite_h = clear height there (choose it so that the roof stays below the plugs on the left side).
  //         Same construction as the top tunnel: open only towards the wall, 0.3 mm gap to the hood, joined to the base at the bottom.
  // kabel = [x_mitte, breite] (centre, width): cable channel. The cables come out of the flush-mounted box (inside the opening),
  //         pass at x_mitte under the lower rim of the cover frame and turn LEFT into the strip between cover frame and
  //         enclosure (width = spalt). There the plate is cut out up to the left edge: the cables lie on the wall.
  //         [] = no channel.
  // tunnel_h > 0: the channel is CLOSED towards the front - a rounded tunnel (clear height tunnel_h, clear width spalt - 3)
  //         with a round cap over the bend. It is open only towards the wall (cables with their plugs are laid in from behind,
  //         nothing has to be threaded through) and opens only at the left enclosure edge. tunnel_h = 0: open channel.
  x0 = -c - t; x1 = BX + c + t;
  xm = BX / 2;
  y0 = BY + c + t;
  ue = (abdeckung - loch) / 2;                 // overlap of the cover frame on the plate
  rs = (x1 - x0 - abdeckung) / 2;              // visible margin left/right -> same width at the top
  abstand = ue + spalt;                        // top edge of the enclosure to the opening
  y1 = y0 + abstand + loch + ue + rs;
  re = R + c + t;
  mit_kanal = len(kabel) == 2;
  tw = 1.2;                                    // tunnel wall thickness
  tl = 0.3;                                    // gap to the hood and to the cover frame
  rand = (tunnel_h > 0) ? tl + tw : 1;         // plate strip beside the cutout (foot of the tunnel walls)
  ta = (spalt - 2 * rand) / 2;                 // half clear width
  yc = y0 + spalt / 2;                         // centre line of the channel
  xl = mit_kanal ? kabel[0] - kabel[1] / 2 : 0;   // passage under the cover frame: left / right edge
  xr = mit_kanal ? kabel[0] + kabel[1] / 2 : 0;
  xe = xr - ta - 1.2;                          // the round cap starts here
  zs = 2.5;                                    // tunnel wall is vertical up to here, arch above
  module umriss() hull() {
    translate([x0, y0 - 8]) square([x1 - x0, 1]);
    for (x = [x0 + re, x1 - re]) translate([x, y1 - re]) circle(re, $fn = 64);
  }
  module kanal2d() {
    xa = (tunnel_h > 0) ? x0 - 1 : xm - loch / 2 + 3;   // tunnel: cutout up to the left edge; open channel: the left bar of the frame stays complete
    ro = abstand - rand;                       // outer arc: from the edge of the opening to the channel floor
    ri = 5;                                    // inner arc
    offset(r = -ri) offset(r = ri) difference() {
      union() {
        translate([xl, y0 + spalt - rand - 0.01]) square([kabel[1], rand + ue + 1.5]);
        translate([xa, y0 + rand]) square([xr - xa, spalt - 2 * rand]);
      }
      translate([xr - ro, y0 + rand]) difference() {      // keep the outer corner -> round outer arc
        translate([0, -0.01]) square([ro + 0.01, ro + 0.01]);
        translate([0, ro]) circle(ro, $fn = 96);
      }
    }
  }
  // Tunnel cross-section (one half, r >= 0): vertical wall up to zs, elliptical arch above
  module halbprofil(halb, hoch) {
    square([halb, zs]);
    translate([0, zs]) intersection() { scale([halb, hoch - zs]) circle(1, $fn = 96); square([halb + 1, hoch]); }
  }
  // ---- Side channel: dimensions ----
  mit_seite = mit_kanal && tunnel_h > 0 && seite_h > 0;
  xk = x0 + re; yk = y0 - re;                  // arc centre = corner centre of the hood (top left)
  rc = re + tl + tw + ta;                      // centre-line radius: 0.3 mm gap to the hood corner on the inside; meets yc exactly at the top
  xs = xk - rc;                                // centre line of the vertical run
  ueb = 8;                                     // transition length from the height of the top tunnel to that of the side channel
  xt0 = mit_seite ? xk + ueb : x0;             // the straight top tunnel starts here
  module profil(halb, hoch) { halbprofil(halb, hoch); mirror([1, 0]) halbprofil(halb, hoch); }
  module tunnelkoerper(halb, hoch, ueber) {     // straight run + round cap; ueber = overhang on the left
    translate([xt0 - ueber, yc, 0]) rotate([90, 0, 90]) linear_extrude(xe - xt0 + ueber) profil(halb, hoch);
    translate([xe, yc, 0]) rotate([0, 0, -90]) rotate_extrude(angle = 180, $fn = 96) halbprofil(halb, hoch);
  }
  // Side channel: transition (top height -> side height), quarter arc around the corner, straight run downwards; ueber = overhang at the bottom
  module seitenkoerper(halb, h_oben, h_seite, ueber) {
    hull() {
      translate([xk + ueb, yc, 0]) rotate([90, 0, 90]) linear_extrude(1) profil(halb, h_oben);   // 1 mm coincident with the straight tunnel
      translate([xk - 0.01, yc, 0]) rotate([90, 0, 90]) linear_extrude(0.02) profil(halb, h_seite);
    }
    translate([xk, yk, 0]) rotate([0, 0, 89.8]) rotate_extrude(angle = 90.4, $fn = 120) translate([rc, 0]) profil(halb, h_seite);
    translate([xs, yk + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(yk - seite_bis + ueber + 0.01) profil(halb, h_seite);
  }
  module rahmen_roh() {
  difference() {
    union() {
      linear_extrude(dicke - fase) umriss();
      hull() {                                  // chamfered visible edge
        translate([0, 0, dicke - fase - 0.01]) linear_extrude(0.01) umriss();
        translate([0, 0, dicke - 0.01]) linear_extrude(0.01) offset(delta = -fase) umriss();
      }
      hull() {                                  // ramp from the base thickness up to the plate
        translate([x0 + re, y0 - 1, 0]) cube([x1 - x0 - 2 * re, 1, base_t]);
        translate([x0 + re, y0 + max(0.5, min(spalt - 1, 3)), 0]) cube([x1 - x0 - 2 * re, 0.01, dicke]);   // ends 1 mm before the cover frame
      }
    }
    translate([xm, y0 + abstand + loch / 2, -1]) linear_extrude(base_t + 2) rsq(-loch / 2, -loch / 2, loch / 2, loch / 2, 1.5);
    if (mit_kanal) translate([0, 0, -1]) linear_extrude(base_t + 2) kanal2d();
    // Side channel: also cut the plate in the arc (the channel stays open towards the wall)
    if (mit_seite) for (dz = [0, -1]) translate([0, 0, dz]) seitenkoerper(ta, tunnel_h, seite_h, 1);
  }
  // Side channel: foot in base thickness - joins the inner channel wall to the base over its whole length (the 0.3 mm gap is only to the hood
  // above it) and fills the rounded base corner at the bottom left so that the channel runs through to the bottom edge
  if (mit_seite) linear_extrude(base_t) {
    translate([xs + ta, seite_bis]) square([x0 + 0.2 - (xs + ta), yk - seite_bis]);
    translate([x0, seite_bis]) square([re, max(0.01, min(re, -c - t + re - seite_bis))]);
  }
  if (mit_kanal && tunnel_h > 0) difference() {
    union() {
      tunnelkoerper(ta + tw, tunnel_h + tw, 0);
      if (mit_seite) seitenkoerper(ta + tw, tunnel_h + tw, seite_h + tw, 0);
    }
    tunnelkoerper(ta, tunnel_h, mit_seite ? 0 : 1);
    if (mit_seite) for (dz = [0, -1]) translate([0, 0, dz]) seitenkoerper(ta, tunnel_h, seite_h, 1);
    translate([mit_seite ? xk : x0 - 2, yc - ta, -1]) cube([xe - (mit_seite ? xk : x0 - 2), 2 * ta, 1 + zs]);   // interior down to the wall
    // Inlet: open towards the cover frame where the cables emerge from under the frame
    // (ends 1 mm before the cap: the cap wall supports the roof over the inlet during printing - a 12 mm bridge)
    translate([xl + 1, yc + 1.5, -1]) cube([xr - xl - 2, spalt, 1 + min(tunnel_h - 1.2, 5.4)]);
  }
  }
  // The plate overlaps the base by 8 mm (umriss starts at y0 - 8) and would otherwise close the two upper screw holes
  // (y = 90.17) including their counterbores in the lowest 2 mm. The same holes are therefore cut from the frame as well.
  difference() { rahmen_roh(); boden_schrauben(); }
}

// ---------- Base ----------
// Cutting body for the screws from below: clearance hole + counterbore (+ bridging layers).
// Must be cut from the base AND from everything that overlaps the base (see steckdosen_rahmen).
module boden_schrauben() {
  for (m = MH) translate([m[0], m[1], -0.01]) {
    cylinder(d = screw_clear, h = 50);
    if (schraubenkopf == "senk") cylinder(d1 = 6.8, d2 = screw_clear, h = (6.8 - screw_clear) / 2);   // countersink for an M3 countersunk screw
    else {
      cylinder(d = kopf_d, h = kopf_t);                                         // counterbore for the cap screw head
      // two bridging layers: first a slot, then a square -> the ceiling of the counterbore can be printed as a bridge
      translate([0, 0, kopf_t - 0.01]) linear_extrude(brueckenschicht + 0.01) intersection() { circle(d = kopf_d); square([kopf_d + 1, screw_clear], center = true); }
      translate([0, 0, kopf_t + brueckenschicht - 0.01]) linear_extrude(brueckenschicht + 0.01) square(screw_clear, center = true);
    }
  }
}

module base(tabs, mauern = []) {
  difference() {
    union() {
      linear_extrude(base_t) union() { outer2d(); for (tb = tabs) tab2d(tb); }
      // centring rim for the hood
      translate([0, 0, base_t - 0.01]) linear_extrude(2)
        difference() { offset(-0.3) cavity2d(); offset(-1.8) cavity2d(); }
      // standoffs
      for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d = 7, h = so_h + 0.01);
      // support posts without screw
      for (m = STUETZEN) translate([m[0], m[1], base_t - 0.01]) cylinder(d = len(m) > 2 ? m[2] : 5, h = so_h + 0.01);
      // Cap screw: the counterbore goes through the whole base -> widen the foot of the standoffs so that it carries them.
      // Only the lower 2.5 mm (above that, solder joints are close to the hole) and only inside the hood.
      if (schraubenkopf == "zylinder") intersection() {
        union() for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d1 = kopf_d + 4.4, d2 = 7, h = 2.5);
        translate([0, 0, base_t - 0.02]) linear_extrude(3) offset(-0.3) cavity2d();
      }
      for (m = mauern) mauer(m);
    }
    boden_schrauben();
    // wall mounting: 4.5 mm hole + countersink (4 mm chipboard screw)
    for (tb = tabs) translate([each tab_hole(tb), -0.01]) {
      cylinder(d = 4.5, h = 10);
      translate([0, 0, base_t - 2.2]) cylinder(d1 = 4.5, d2 = 8.6, h = 2.21);
    }
  }
}

// ---------- Hood ----------
// Hin      : inner height above the board top side
// openings : [side "L"/"R"/"T"/"B", from, to, top edge above the board]         rectangle from the bottom edge
//            [side, centre, diameter, axis height above the board, "round"]       round, open downwards
//            [side, [[centre, diameter, axis height], ...], 0, 0, "hull"]          several round holes joined into ONE slot
//            [side, [[centre, diameter, axis height], ...], 0, 0, "einzeln"]       several round holes, each separate (counterpart: base wall with recesses up to the axis = half base, half hood)
// kerben   : [side, from, to, from height above the board, (depth inwards)]  wall open from there to beyond the lid edge (finger clearance);
//            with the 5th value the gap reaches that many mm behind the inner wall face - the lid is open there as well
// holes    : [x, y, d]  holes in the lid
// lid_slots: [x0, y0, x1, y1]  ventilation slots in the lid (slots run in y direction, 2 mm wide)
// wall_slots: [side, from, to, z0, z1]  ventilation slots in the wall (heights above the board)
// niederhalter: [x, y]  hold-down pins from the lid to just above the board (keep it on the supports)
// halter   : [side, u0, u1, d0, d1, bottom edge above the board]  supports from the lid down onto the connectors (see halter_klotz)
module hood(Hin, openings = [], holes = [], lid_slots = [], wall_slots = [], label = [], extra_top_h = 0, kerben = [], niederhalter = [], halter = []) {
  Ht = z_pcb_top + Hin + top_t;
  difference() {
    union() {
      translate([0, 0, base_t + wand_luft]) linear_extrude(Ht - base_t - wand_luft) difference() { outer2d(); cavity2d(); }
      translate([0, 0, Ht - top_t]) linear_extrude(top_t) outer2d();
      for (m = MH) translate([m[0], m[1], z_pcb_top + dom_luft]) cylinder(d = dome_d, h = Ht - z_pcb_top - dom_luft);
      for (n = niederhalter) translate([n[0], n[1], z_pcb_top + 0.3]) cylinder(d = 4, h = Ht - z_pcb_top - 0.3);
      for (e = halter) halter_klotz(e, Hin);
      if ($children > 0) children(0);          // 1st child: additions (e.g. fan frame, front extension)
    }
    for (m = MH) translate([m[0], m[1], z_pcb_top]) cylinder(d = screw_core, h = 14);
    for (o = openings) wall_cut(o);
    for (k = kerben) wand_profil(k[0], len(k) > 4 ? k[4] : 0.2) translate([k[1], z_pcb_top + k[3]]) square([k[2] - k[1], 100]);
    for (h = holes) translate([h[0], h[1], Ht - top_t - 1]) cylinder(d = h[2], h = top_t + 2);
    for (s = lid_slots) for (x = [s[0] : 4 : s[2] - 2]) translate([x, s[1], Ht - top_t - 1]) cube([2, s[3] - s[1], top_t + 2]);
    for (w = wall_slots) wall_slot(w);
    if ($children > 1) children(1);            // 2nd child: additional cutouts (also through the additions)
    for (l = label) translate([l[1], l[2], Ht - 0.6]) linear_extrude(1)
      text(l[0], size = l[3], font = "Fira Sans Condensed:style=Bold", halign = "center", valign = "center");
  }
}

// ---------- Markings (engraved text, e.g. "ISO" at a DMX socket, jumper or switch positions at a shaft) ----------
// Always engraved, never raised: nothing stands out of a face that a plug, the print bed or the other enclosure half meets.
// Printable values as the former lid labels (Fira Sans Condensed Bold, 3.0 .. 3.6 mm, 0.6 mm deep, printed in November 2026):
//   size at least marking_min (3.0 mm: capitals 2.7 mm high, strokes about 0.5 mm wide), depth marking_depth.
//   Lid: the hood is printed upside down, the lid face lies on the print bed - the letters stay open in the first layers.
//   Wall: the wall stands upright in print - each letter is a shallow pocket in a vertical face (0.6 mm overhang at its top
//   edge, no support needed).
marking_font  = "Fira Sans Condensed:style=Bold";   // SIL Open Font License 1.1; must be installed for all users or in OPENSCAD_FONT_PATH
marking_depth = 0.6;
marking_min   = 3.0;

// Lid: m = [text, x, y, size, halign ("left" | "center" | "right")]; Hin = inner height of the hood.
// Cut it from the hood (second child of hood()).
module lid_marking(m, Hin) {
  assert(m[3] >= marking_min, str("marking smaller than ", marking_min, " mm: ", m[0]));
  translate([m[1], m[2], z_pcb_top + Hin + top_t - marking_depth])
    linear_extrude(marking_depth + 1)
      text(m[0], size = m[3], font = marking_font, halign = len(m) > 4 ? m[4] : "center", valign = "center");
}
// Outer wall face: m = [side "B"/"T"/"L"/"R", u, z, text, size]; u = centre along the wall (board coordinate), z = centre height
// above the board top side. The text reads from outside. Cut it from every part whose outer face it meets (the base wall
// below a cutout and/or the hood). Only on the straight part of a wall (not on the rounded corners).
module wall_marking(m) {
  assert(m[4] >= marking_min, str("marking smaller than ", marking_min, " mm: ", m[3]));
  d = marking_depth;
  zc = z_pcb_top + m[2];
  module t2d() { text(m[3], size = m[4], font = marking_font, halign = "center", valign = "center"); }
  if (m[0] == "B") translate([m[1], -c - t + d, zc])      rotate([90, 0, 0])   linear_extrude(d + 1) t2d();
  if (m[0] == "T") translate([m[1], BY + c + t - d, zc])  rotate([90, 0, 180]) linear_extrude(d + 1) t2d();
  if (m[0] == "L") translate([-c - t + d, m[1], zc])      rotate([90, 0, -90]) linear_extrude(d + 1) t2d();
  if (m[0] == "R") translate([BX + c + t - d, m[1], zc])  rotate([90, 0, 90])  linear_extrude(d + 1) t2d();
}

// ---------- Connector supports ----------
// Ribs and plates that reach from the lid down onto the top of a connector (or behind its rear face).
// Insertion force, pull on the cable or side load is then taken by the enclosure instead of levering
// on the solder joints. The hood is fitted from above: everything runs vertically, there are no undercuts.
// Printed upside down like the hood: the supports grow upwards from the lid, no support structures needed.
//   e = [side, u0, u1, d0, d1, h]
//       u0 .. u1  position along the wall (board coordinate)
//       d0 .. d1  distance from the board edge inwards; d0 = halter_wand -> joined to the inner wall face
//                 (inside a wall cutout the cutout trims the rib back to 0.4 mm behind the edge)
//       h         bottom edge above the board top side = top of the connector + clearance
halter_luft  = 0.15;        // clearance between support and connector top at nominal size (0 = rests on it)
halter_dicke = 2.4;         // rib thickness
halter_wand  = -c - 0.2;    // d0 for "joined to the wall" (0.2 mm into the wall)
module halter_klotz(e, Hin) {
  zb = z_pcb_top + e[5]; zt = z_pcb_top + Hin + 0.01;
  if (e[0] == "B") translate([e[1], e[3], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "T") translate([e[1], BY - e[4], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "L") translate([e[3], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
  if (e[0] == "R") translate([BX - e[4], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
}
// Ribs across the wall: one at mitte + a for each a in versatz
function rippen(seite, mitte, versatz, d0, d1, h, dicke = halter_dicke) = [for (a = versatz) [seite, mitte + a - dicke / 2, mitte + a + dicke / 2, d0, d1, h]];

// ---------- Connector supports by connector type ----------
// A connector is pushed inwards when a plug is inserted and levered when the cable is pulled or bent. The supports below
// take these forces into the enclosure instead of the solder joints: ribs from the lid onto the TOP of the connector and a
// block from the lid down BEHIND its rear face. The functions return support entries for hood(..., halter = ...)
// (see halter_klotz): an enclosure only names the connector type, its side and position, everything else follows from the
// manufacturer's drawing values stored here. All supports hang from the lid and run vertically: no undercuts (the hood is
// fitted from above) and, with the hood printed upside down, no overhangs (no support structures needed).
// The ribs above a connector are joined to the block behind it and, where they start at the wall, to the wall: the block
// does not hang freely from the 2 mm lid but forms a stiff frame with ribs, wall and lid.
//
// Print accuracy: the slicer rounds every face parallel to the print bed to a layer boundary. The bottom face of a support
// is therefore placed on a layer boundary, counted from the screw bosses (they hold the hood on the board). The printed gap
// above a connector is then the model gap: between cs_gap_z and cs_gap_z + one layer (0.20 .. 0.40 mm, mostly 0.25 .. 0.30).
// The gap behind a rear face is horizontal and not rounded by the slicer: cs_gap_xy.
cs_layer   = 0.2;     // layer height of the print profile
cs_layer_1 = 0.25;    // first layer height of the print profile
cs_gap_z   = 0.2;     // smallest gap above a connector top
cs_gap_xy  = 0.25;    // gap behind a rear face
cs_rib     = 2.4;     // rib width

// Printed height of a face at height p above the print bed: the slicer keeps a layer if its middle lies inside the part
function cs_snap(p) = cs_layer_1 + cs_layer * (ceil((p - cs_layer_1) / cs_layer + 0.5 - 1e-6) - 1);
// Bottom edge of a support above the board top side, over something whose top is 'top' mm above the board
// (Hin = inner height of the hood): the lowest layer boundary with at least 'gap' clearance
function cs_bottom(top, Hin, gap = cs_gap_z) =
  let(r = cs_snap(Hin + top_t) - cs_layer_1)
  r - cs_layer * floor((r - top - gap) / cs_layer + 1e-6);

// Generic: ribs on top + blocks behind
//   side, centre  board edge of the connector ("B"/"T"/"L"/"R") and its centre along that edge
//   ribs          [[u0, u1], ...] rib positions across the connector, relative to the centre
//   runs          [[d0, d1, top], ...] the ribs run from d0 to d1 (distance from the board edge inwards; d0 = halter_wand:
//                 joined to the wall); top = highest point of the connector below this run
//   blocks        [[d0, d1, u0, u1, top], ...] blocks from the lid down, behind the rear face (u relative to the centre);
//                 top = highest thing below the block (a lower part of the connector or the parts behind it on the board)
function cs_generic(side, centre, ribs, runs, blocks, Hin) = concat(
  [for (r = ribs, s = runs) [side, centre + r[0], centre + r[1], s[0], s[1], cs_bottom(s[2], Hin)]],
  [for (b = blocks) [side, centre + b[2], centre + b[3], b[0], b[1], cs_bottom(b[4], Hin)]]);

// XLR socket Neutrik NC3FAH / NC3FAH1 / NC5FAH / NC5FAH1 (horizontal PCB mount, same housing; drawings NC5FAH1 20003668,
// NC3FAH1), "rear mounting": the flange lies behind the front panel.
//   axis 12.5 above the board; flange front face cs_xlr_flange behind the board edge (footprint); rear face 19.5 mm behind the
//   flange front face; curved roof, apex 24.9 mm above the board; the rear face is flat only in the roof part (18.5 .. 24.9),
//   below it the contact carrier is set back.
//   Top: one rib on the roof apex (starts 4.7 mm behind the flange front face: the release lever passes the flange top).
//   Behind: stop plate 12 mm wide (roof width), 4.2 mm thick, down to 19.0 mm (0.5 mm into the flat rear face), gap 0.3 mm
//   (value of the printed and fitted IR-RF enclosure).
//   The flange itself (pull on the plug) is held by the front wall of the enclosure; that part depends on the enclosure.
cs_xlr_flange = 4.885;   // flange front face behind the board edge
cs_xlr_depth  = 19.5;    // rear face behind the flange front face
cs_xlr_roof   = 24.9;    // roof apex above the board
cs_xlr_gap    = 0.3;     // gap behind the rear face
function cs_xlr_fah(side, axis, Hin) = let(rear = cs_xlr_flange + cs_xlr_depth + cs_xlr_gap) concat(
  cs_generic(side, axis, [[-cs_rib / 2, cs_rib / 2]], [[cs_xlr_flange + 4.7, rear + 0.1, cs_xlr_roof]], [], Hin),
  [[side, axis - 6.0, axis + 6.0, rear, rear + 4.2, 19.0]]);

// ---------- XLR sockets screwed to the enclosure wall like a front panel ----------
// Neutrik XLR sockets for horizontal PCB mounting, chassis shape A, "rear mounting": NC3FAH / NC3FAH1 / NC5FAH / NC5FAH1
// (female, PUSH release tab) and NC3MAAH (male). Same flange on all of them: 25.3 x 25.3, two ears on a diagonal 19.8 x 19.8
// (seen from the front top left and bottom right), panel cutout d >= 22 + 2 x d 3.2 (drawings NC5FAH1 20003668, ST-NC3FAH1,
// ST-NC3MAAH). Mounting screw Neutrik A-SCREW-1-8 (PLASTITE 2.9 x 8, pan head d 5.0) from the front through the panel into the
// ear (ear hole d 2.35; the ear is 6.5 mm deep incl. its rear tube on the NC3FAH1, 6.3 mm on the NC3MAAH - Neutrik 3D models).
// Common alternative: DIN 7981 ST2.9 x 9.5 pan head tapping screw (head d 5.6).
// The enclosure wall is the front panel: xp_panel thick, xp_gap in front of the flange front face.
//  - flange behind the board edge (NC3FAH: 4.885 mm): the hood carries a block from the inner wall face to the panel. In front of
//    the panel a pocket reaches back from the outer wall face; nose, plug and release tab sit in the pocket, the tab can be pressed
//    from the front and from above (finger notch through the lid).
//  - flange at the board edge (NC3MAAH): the wall gets a pad on the inside (up to the panel) and a shallow pocket on the outside.
// Screws: top left ear through the hood. Bottom right ear only if the panel lies in front of the board edge (NC3MAAH): through the
// base wall. With the flange behind the board edge the bottom right ear sits 2.6 mm above the board below the nose; no part
// fitted from above (hood) or below (base) can carry panel material there -> one screw (top left).
// Joint base / hood: unchanged scheme - below the socket axis the hood is open over the width of the plug opening, the base wall
// (xp_mauern) closes it up to axis - 7 with a round recess; the pad of the NC3MAAH is split the same way.
//   xs = [[type "fah" | "maah", axis u, flange front face d behind the board edge, block from u, block to u], ...]   (side "B")
xp_axis     = 12.5;    // socket axis above the board
xp_panel    = 2.0;     // panel thickness in front of the flange
xp_gap      = 0.2;     // gap panel -> flange front face (screw: only snug)
xp_open_d   = 24;      // plug opening / pocket around the plug
xp_slot_d   = 22.6;    // slot in the panel around the nose (Neutrik: cutout d >= 22; nose d 21.6)
xp_cradle_d = 24.6;    // recess in the base wall below the opening
xp_wall_top = -7;      // base wall top edge relative to the axis
xp_ear      = 9.9;     // ear centres axis +- 9.9 / +- 9.9 (diagonal 19.8 x 19.8)
xp_hole_d   = 3.2;     // clearance hole in the panel (Neutrik panel cutout)
xp_head_d   = 6.2;     // pocket around the screw head (A-SCREW-1-8 d 5.0, DIN 7981 ST2.9 d 5.6)
xp_lever_w  = 11;      // NC3FAH: gap in the panel above the nose for the arm of the release tab (tab 10 mm wide)
xp_notch    = [6.2, 9.0, 4.0];   // NC3FAH: finger notch above the tab: axis - 6.2 .. axis + 9.0, from axis + 4 through the lid
xp_screw_l  = 8;       // A-SCREW-1-8: length under the head

function xp_back(x)  = x[2] - xp_gap;                 // rear face of the panel (d)
function xp_front(x) = x[2] - xp_gap - xp_panel;      // front face of the panel = bottom of the pocket = screw head seat (d)
function xp_unten(x) = xp_back(x) <= 0;              // bottom right ear can be screwed (panel in front of the board edge)
function xp_mauern(xs) = [for (x = xs) ["B", x[1] - xp_open_d / 2, x[1] + xp_open_d / 2, xp_axis + xp_wall_top, ["rund", x[1], xp_cradle_d, xp_axis]]];

// U-shaped opening in wall view (circle, open downwards)
module xp_u2d(u, d) {
  hull() { translate([u, z_pcb_top + xp_axis]) circle(d = d, $fn = 120); translate([u - d / 2, base_t - 1]) square([d, 1]); }
}
// Profile in wall view (u, z) swept along d from d0 to d1 (side B)
module xp_y(d0, d1) { translate([0, d1, 0]) rotate([90, 0, 0]) linear_extrude(d1 - d0) children(); }

module xp_hood_add(xs, Hin) {
  for (x = xs) intersection() {
    translate([x[3], -c - 0.2, z_pcb_top + 0.3]) cube([x[4] - x[3], xp_back(x) + c + 0.2, Hin - 0.3 + 0.01]);
    translate([0, 0, z_pcb_top]) linear_extrude(Hin + 0.01) offset(delta = 0.2) cavity2d();   // 0.2 mm into the wall
  }
}
module xp_hood_cuts(xs, Hin) {
  for (x = xs) {
    a = x[1]; za = z_pcb_top + xp_axis;
    // pocket in front of the panel
    xp_y(-c - t - 1, xp_front(x)) {
      xp_u2d(a, xp_open_d);
      hull() { translate([a, za]) circle(d = xp_open_d, $fn = 120); translate([a - xp_ear, za + xp_ear]) circle(d = xp_head_d, $fn = 48); }
      if (xp_unten(x)) translate([a + xp_ear, za - xp_ear]) circle(d = xp_head_d, $fn = 48);
      if (x[0] == "fah") translate([a - xp_notch[0], za + xp_notch[2]]) square([xp_notch[0] + xp_notch[1], Hin + 20]);
    }
    // joint to the base: open below the axis over the width of the plug opening, through wall and pad
    xp_y(-c - t - 1, min(xp_back(x), -0.2) + 0.01) translate([a - xp_open_d / 2, base_t - 1]) square([xp_open_d, za - base_t + 1]);
    // panel: slot around the nose, open downwards
    xp_y(-c - t - 1, xp_back(x) + 1) xp_u2d(a, xp_slot_d);
    // NC3FAH: gap for the arm of the release tab (up to the lid inner face)
    if (x[0] == "fah") xp_y(xp_front(x) - 0.01, xp_back(x) + 1) translate([a - xp_lever_w / 2, za]) square([xp_lever_w, Hin - xp_axis]);
    // screw holes
    xp_y(-c - t - 1, xp_back(x) + 0.5) {
      translate([a - xp_ear, za + xp_ear]) circle(d = xp_hole_d, $fn = 32);
      if (xp_unten(x)) translate([a + xp_ear, za - xp_ear]) circle(d = xp_hole_d, $fn = 32);
    }
  }
}
// NC3MAAH: pad on the inside of the base wall (up to the panel) for the bottom right ear
module xp_base_add(xs) {
  for (x = xs) if (xp_unten(x)) xp_y(-c - 0.01, xp_back(x)) difference() {
    translate([x[1] - xp_open_d / 2 + sp, base_t - 0.01]) square([xp_open_d - 2 * sp, z_pcb_top + xp_axis + xp_wall_top - base_t + 0.01]);
    translate([x[1], z_pcb_top + xp_axis]) circle(d = xp_slot_d, $fn = 120);
  }
}
module xp_base_cuts(xs) {
  for (x = xs) if (xp_unten(x)) {
    za = z_pcb_top + xp_axis;
    xp_y(-c - t - 1, xp_front(x)) translate([x[1] + xp_ear, za - xp_ear]) circle(d = xp_head_d, $fn = 48);
    xp_y(-c - t - 1, xp_back(x) + 0.5) translate([x[1] + xp_ear, za - xp_ear]) circle(d = xp_hole_d, $fn = 32);
    // NC3MAAH: small nub on the flange front face beside the bottom right ear (Neutrik 3D model: axis + 8.2 .. 8.4 /
    // - 9.8 .. - 10.3, 0.3 mm in front of the flange) -> relief in the pad
    if (x[0] == "maah") xp_y(-c - 0.01, xp_back(x) + 0.01) translate([x[1] + 7.7, za - 10.9]) square([1.2, 1.6]);
  }
}

// RJ45 socket HanRun HY931147C (with magnetics, LEDs, shielded; datasheet REV.A/1):
//   body 16.00 wide, 13.95 high (max), 21.60 long (max); front face 0.15 behind the board edge (footprint);
//   flat top over the whole length; flat rear face from the board up to the top;
//   two shield springs on the top near the front: 1.3 .. 4.6 mm beside the centre, up to 6.7 mm behind the front face,
//   up to 15.21 + 0.5 mm high; side springs up to 17.98 + 0.5 mm wide (beside the body, not touched).
//   Top: two ribs 5.1 .. 7.5 mm beside the centre (clear of the top springs); in the spring zone they stay above the springs
//   and are joined there to the wall above the cutout.
//   Behind: block over the whole body width, 3 mm thick, down to just above the parts behind (behind = their height;
//   default 2.45 = SMA / SMB diode, maximum height 2.44).
cs_rj45_front  = 0.15;
cs_rj45_rear   = 0.15 + 21.60;
cs_rj45_top    = 13.95;
cs_rj45_spring = [0.15 + 6.7 + 0.5, 15.21 + 0.5];   // spring zone: up to this depth (incl. 0.5 mm margin), spring height
function cs_rj45_hy931147c(side, centre, Hin, behind = 2.45) = let(rb = cs_rj45_rear + cs_gap_xy, re = rb + 3.0)
  cs_generic(side, centre, [[-7.5, -5.1], [5.1, 7.5]],
             [[halter_wand, cs_rj45_spring[0], cs_rj45_spring[1]], [cs_rj45_spring[0], re, cs_rj45_top]],
             [[rb, re, -8.0, 8.0, behind]], Hin);

// USB-C socket HX TYPE-C 16P L10.0 (Hanxia, LCSC C41427495), SMD, top mount:
//   metal shell 8.94 wide, 3.26 +-0.05 high (top 3.31 above the board), 10.0 long; front cs_usbc_front from the board edge
//   (footprint, negative = beyond the edge); rear face 7.21 behind the edge; flat top about 5.7 mm wide (rounded sides).
//   The SMD pins leave the rear face at the bottom and lie on pads up to 0.59 mm behind it.
//   Top: one rib 5 mm wide on the flat top from the wall to the rear block.
//   Behind: blocks over the shell width, stepped by the parts behind it on the board:
//   behind = [[depth, height of the highest part below], ...] from the rear face backwards; the default fits the DMX boards
//   (1.3 mm over the pin pads and 0603 resistors, max. 0.55 mm, then 1.6 mm over a SOT-23-6, 1.55 mm).
cs_usbc_front = -2.79;
cs_usbc_rear  = 7.21;
cs_usbc_top   = 3.31;
function cs_depth(steps, i) = i <= 0 ? 0 : cs_depth(steps, i - 1) + steps[i - 1][0];   // sum of the first i depths
function cs_usbc_hx_l10(side, centre, Hin, behind = [[1.3, 0.55], [1.6, 1.55]]) =
  let(rb = cs_usbc_rear + cs_gap_xy)
  cs_generic(side, centre, [[-2.5, 2.5]], [[halter_wand, rb + cs_depth(behind, len(behind)), cs_usbc_top]],
             [for (i = [0 : len(behind) - 1]) [rb + cs_depth(behind, i), rb + cs_depth(behind, i + 1), -4.47, 4.47, behind[i][1]]], Hin);

// Shoulder width of a single hole [centre, diameter, axis height, shoulder]: one number (same on both sides) or [left, right]
function schulter_l(k) = len(k) > 3 ? (is_list(k[3]) ? k[3][0] : k[3]) : 0;
function schulter_r(k) = len(k) > 3 ? (is_list(k[3]) ? k[3][1] : k[3]) : 0;

module wall_cut(o) {
  big = 10;
  if (len(o) > 4 && o[4] == "hull") {
    wand_profil(o[0], 1) hull() for (k = o[1]) {
      translate([k[0] - k[1] / 2, base_t - 1]) square([k[1], 1]);
      translate([k[0], z_pcb_top + k[2]]) circle(d = k[1]);
    }
  } else if (len(o) > 4 && o[4] == "einzeln") {
    // several round holes, each open downwards on its own (no shared slot)
    // fourth element = shoulder width: below the axis the slot is wider by the shoulder on both sides. The counterpart in the base
    // (wall from centre - d/2 - shoulder to centre + d/2 + shoulder, top edge just below the axis, recess "rund") then carries a full
    // semicircular recess: the hole is exactly half in the base and half in the hood, the joint is horizontal at axis height.
    wand_profil(o[0], 1) for (k = o[1]) {
      hull() {
        translate([k[0] - k[1] / 2, base_t - 1]) square([k[1], 1]);
        translate([k[0], z_pcb_top + k[2]]) circle(d = k[1]);
      }
      // the shoulder may also be [left, right] (different widths) - e.g. where the block of the next connector follows directly
      // on the right and only a thin wall web would otherwise remain between two slots.
      if (len(k) > 3) translate([k[0] - k[1] / 2 - schulter_l(k), base_t - 1]) square([k[1] + schulter_l(k) + schulter_r(k), z_pcb_top + k[2] - base_t + 1]);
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
module schacht_wand(s, Hin) {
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
module schacht_loch(s, Hin) {
  translate([s[0], s[1], z_pcb_top + Hin - 1]) cube([s[2] - s[0], s[3] - s[1], top_t + 2]);
}

// Light pipe for SMD LEDs (optional, clear / transparent filament)
module light_pipe(len) {
  cylinder(d = 2.7, h = len);
  cylinder(d = 4.0, h = 1.2);   // collar on the inside, keeps it from falling out
}

// Button extension (plunger): pin through the wall / lid, collar on the inside
module stoessel(len, d = 3.2) {
  cylinder(d = d, h = len);
  cylinder(d = d + 2, h = 1.2);
}

// Print orientation: hood upside down, lid face on the print bed at z = 0
module druck_lage(Hin) {
  Ht = z_pcb_top + Hin + top_t;
  translate([0, 0, Ht]) rotate([180, 0, 0]) children();
}

// ---------- Recess in front of a connector that stands behind the outer wall face (cr_*) ----------
// The wall moves inwards until its outer face lies in the plane of the board edge: flush with the connector front, framing it.
// The plug body stands free over its whole length and a finger reaches its latch. Lid and base each carry their half.
//   r = [side, u0, u1, a0, a1, top, returns]
//       u0 .. u1   recess along the wall       a0 .. a1  opening for the connector     top  top edge of the opening above the board
//       returns    [left, right] 1 = side wall of the recess; 0 = the opening or block of the next connector follows directly
//       relief     (optional) [[a, b, h], ...] parts at the board edge: from a to b the set-back wall starts h above the board
// All faces are vertical, or face upwards in the print position of their part: no supports. Lid: over the opening the wall runs
// up to the roof. Base: the floor of the recess is the base plate, its outer edge is bevelled.
cr_w   = 1.6;       // thickness of the set-back wall and of the returns
cr_air = 0.3;       // gap to the board, above and below
cr_lip = 2.0;       // height of the frame above the opening
cr_opening_rj45 = [-9.45, 9.45, 15.95];   // HY931147C: shield springs 17.98 +0.5 wide, 15.21 +0.5 high
module cr_box(side, u0, u1, d0, d1, z0, z1) {          // d = distance from the board edge inwards, z above the board top side
  translate([0, 0, z_pcb_top + z0]) linear_extrude(z1 - z0) {
    if (side == "B") translate([u0, d0]) square([u1 - u0, d1 - d0]);
    if (side == "T") translate([u0, BY - d1]) square([u1 - u0, d1 - d0]);
    if (side == "L") translate([d0, u0]) square([d1 - d0, u1 - u0]);
    if (side == "R") translate([BX - d1, u0]) square([d1 - d0, u1 - u0]);
  }
}
module cr_hood_add(rs, Hin) {
  for (r = rs) intersection() {
    cr_box(r[0], r[1] - cr_w * r[6][0], r[2] + cr_w * r[6][1], -c - 0.2, cr_w, cr_air, Hin + 0.1);
    linear_extrude(200) offset(0.2) cavity2d();
  }
}
module cr_hood_cuts(rs, Hin) {
  for (r = rs) {
    cr_box(r[0], r[1], r[2], -c - t - 1, 0, base_t - z_pcb_top - 1, min(r[5] + cr_lip, Hin));
    cr_box(r[0], r[3], r[4], -c - t - 1, cr_w + 0.1, base_t - z_pcb_top - 1, r[5]);
    if (len(r) > 7) for (q = r[7]) cr_box(r[0], q[0], q[1], 0.01, cr_w + 0.1, -0.1, q[2]);
  }
}
module cr_base_add(rs) {
  for (r = rs) intersection() {
    cr_box(r[0], r[1] - cr_w * r[6][0], r[2] + cr_w * r[6][1], -c + 0.3, cr_w, base_t - z_pcb_top - 0.01, -pcb_t - cr_air);
    linear_extrude(200) offset(-0.3) cavity2d();
  }
}
module cr_base_cuts(rs) {
  for (r = rs) {
    cr_box(r[0], r[1], r[2], -c - t - 1, 0, base_t - z_pcb_top, 60);
    hull() { cr_box(r[0], r[1], r[2], -c - t - 1, -c - 0.7, base_t - z_pcb_top, base_t - z_pcb_top + 1); cr_box(r[0], r[1], r[2], -c - t - 1, -c - t, base_t - z_pcb_top - 1.5, base_t - z_pcb_top); }
  }
}
