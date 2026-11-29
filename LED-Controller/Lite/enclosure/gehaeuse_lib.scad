// =====================================================================
//  Gemeinsame Gehaeuse-Bibliothek fuer LED-Controller V2 Light, Mini, Nano und IR-RF-Controller
//  Stand 19.11.2026: Mauern auf dem Boden, Blindstopfen, Langloch ("hull"), Kerben (nach dem ersten Zusammenbau)
//  Stand 22.11.2026: auch fuer rechteckige Platinen (Mini, Nano) - die Geraetedatei setzt NACH dem include BX, BY, R, MH
//                    (und bei Bedarf STUETZEN). Ersetzt gehaeuse_lib_xy.scad; fuer Light / IR-RF aendert sich nichts.
//  Platine Light / IR-RF: 93,98 x 93,98 mm, Ecken r = 3,05 mm, 4 Befestigungsloecher (gleich auf beiden Platinen)
//  Koordinaten = Platinenkoordinaten in mm (Ursprung unten links, Ausgaenge/XLR unten)
//
//  Aufbau:  BODEN (flach, Abstandshalter, Wandlaschen)  +  HAUBE (Waende + Deckel)
//  Je Befestigungsloch: Zylinderkopfschraube M3 x 16 (Innensechskant) von unten durch Boden + Platine, Kopf im Boden versenkt
//  in den Dom der Haube (Loch 2,7 mm, selbstschneidend). Haelt alles zusammen: die Platine ist zwischen Abstandshalter und Dom eingeklemmt.
//  Druck: Boden flach, Haube KOPFUEBER (Deckelflaeche aufs Druckbett), ohne Stuetzen.
// =====================================================================
$fn = 48;

B      = 93.98;   // Platinengroesse Light / IR-RF (quadratisch)
BX     = B;       // Platinenbreite (x) - rechteckige Platinen ueberschreiben BX und BY in der Geraetedatei
BY     = B;       // Platinenhoehe  (y)
R      = 3.05;    // Eckenradius Platine
c      = 0.6;     // Spiel Platine -> Innenwand
t      = 2.2;     // Wandstaerke
top_t  = 2.0;     // Deckelstaerke
base_t = 3.0;     // Bodenstaerke
so_h   = 5.0;     // Abstandshalter (Platz fuer THT-Pins unten)
pcb_t  = 1.6;
sp     = 0.3;     // Spiel Mauer (Boden) -> Ausschnitt der Haube, je Seite
fase_l = 0.8;     // Blindstopfen: gerader Absatz aussen an der Fase

z_pcb_bot = base_t + so_h;
z_pcb_top = z_pcb_bot + pcb_t;

MH = [[3.81, 27.94], [26.54, 90.17], [89.66, 4.32], [62.48, 90.17]];   // Befestigungsloecher
STUETZEN = [];      // zusaetzliche Auflagen ohne Schraube [x, y] oder [x, y, d] (z. B. wenn nur 2 Loecher vorhanden sind)

screw_clear = 3.4;  // Durchgang M3
screw_core  = 2.7;  // Kernloch im Dom (M3 selbstschneidend; Gewindeeinsatz M3: 4.0)
dome_d      = 6.0;
// 22.11.2026: Dome buendig auf der Platine (vorher 0,2 mm Luft - beim Anziehen verzog sich die Haube, der Boden hob an der Ecke ohne Schraube ab).
// Dafuer endet die Haubenwand eine Druckschicht ueber dem Boden: die Haube sitzt auf der Platine, nicht mehr auf dem Boden.
// (0,2 statt 0,1 mm, weil der Druck nur ganze Schichten kennt - 0,1 mm wuerde je nach Slicer auf- oder abgerundet.)
dom_luft    = 0;      // Abstand Dom -> Platinenoberseite
wand_luft   = 0.2;    // Abstand Haubenwand -> Boden
// Schrauben von unten: "zylinder" = M3 Innensechskant-Zylinderkopf (ISO 4762 / DIN 912: Kopf 5,5 mm x 3,0 mm), im Boden versenkt
//                      "senk"     = M3 Senkkopf (Stand bis 19.11.2026)
schraubenkopf = "zylinder";
kopf_d = 6.2;            // Senkung: Kopfdurchmesser 5,5 mm + Spiel
kopf_t = 3.4;            // Tiefe der Senkung: Kopf 3,0 mm liegt 0,4 mm unter der Bodenflaeche
brueckenschicht = 0.2;   // Schichthoehe; fuer die beiden Hilfsschichten ueber der Senkung (Druck ohne Stuetzen)

// ---------- 2D-Grundformen ----------
module rsq(x0, y0, x1, y1, r) {
  hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r);
}
module cavity2d() { rsq(-c, -c, BX + c, BY + c, R + c); }
module outer2d()  { rsq(-c - t, -c - t, BX + c + t, BY + c + t, R + c + t); }

// Wandlasche: [Seite "L"/"R"/"T"/"B", Mitte laengs der Seite]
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

// ---------- Hilfen fuer Wandteile ----------
module ring2d(ein = 0) { difference() { outer2d(); offset(-ein) cavity2d(); } }

// 2D-Profil in Wandansicht (u = Lage entlang der Wand, z = Hoehe) quer durch die Wand stossen
// (aussen 1 mm Ueberstand, innen `innen` mm)
module wand_profil(seite, innen = 1) {
  dd = t + 1 + innen;
  if (seite == "B") translate([0, -c + innen, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (seite == "T") translate([0, BY + c + t + 1, 0]) rotate([90, 0, 0]) linear_extrude(dd) children();
  if (seite == "L") translate([-c - t - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
  if (seite == "R") translate([BX + c - innen, 0, 0]) rotate([90, 0, 90]) linear_extrude(dd) children();
}

// 2D-Querschnitt (d = Abstand von der Wand-AUSSENflaeche nach innen, z = Hoehe) entlang der Wand von u0 bis u1 ziehen
module quer(seite, u0, u1) {
  if (seite == "L") translate([-c - t, u1, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (seite == "R") translate([BX + c + t, u1, 0]) mirror([1, 0, 0]) rotate([90, 0, 0]) linear_extrude(u1 - u0) children();
  if (seite == "B") translate([u0, -c - t, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
  if (seite == "T") translate([u0, BY + c + t, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(u1 - u0) children();
}

// ---------- MAUERN auf dem Boden ----------
// Schliessen den unteren Teil eines Haubenausschnitts (verdecken Platinenunterseite und Loetstellen).
// m = [Seite, von, bis, Oberkante relativ zur Platinenoberseite]              gerade Mauer
//     [Seite, von, bis, Oberkante, ["rund", Mitte, Durchmesser, Achshoehe]]   mit runder Mulde (z. B. XLR)
//     [Seite, von, bis, Oberkante, ["rund", [[Mitte, Durchmesser, Achshoehe], ...]]]   mit mehreren Mulden (Antennen, liegende LEDs)
//     [Seite, von, bis, Oberkante, "stopfen"]                                 mit Fase fuer den Blindstopfen
//     [Seite, von, bis, Oberkante, ["stufe", [[von, bis, Oberkante], ...]]]   in Teilbereichen niedriger (z. B. USB-C neben einer Klemme
//                                                                             in EINEM gemeinsamen Ausschnitt) - 22.11.2026
module mauer_roh(m) {
  zo = z_pcb_top + m[3];
  typ = len(m) > 4 ? m[4] : 0;
  intersection() {
    translate([0, 0, base_t - 0.01]) union() {
      linear_extrude(60) ring2d();
      linear_extrude(2) ring2d(0.35);          // Fuss: an den Zentrierrand anbinden
    }
    wand_profil(m[0], 0.7) difference() {
      translate([m[1] + sp, 0]) square([m[2] - m[1] - 2 * sp, zo]);
      // eine Mulde ["rund", Mitte, Durchmesser, Achshoehe] oder mehrere ["rund", [[Mitte, Durchmesser, Achshoehe], ...]] (22.11.2026)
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

// ---------- BLINDSTOPFEN ----------
// Verschliesst den Rest eines Ausschnitts ueber einer "stopfen"-Mauer. Wird nicht geklebt oder geschraubt:
//  - unten steht er mit seiner Fase auf der Mauer des Bodens (kann nicht nach innen rutschen),
//  - ein angeschraegter Kragen greift innen hinter die Haubenwand (kann nicht nach aussen),
//  - ein Fuss liegt auf dem Platinenrand (kann nicht nach innen kippen).
// Beim Verschrauben von Boden und Haube ist er gefangen. m = Mauer-Eintrag, h_oben = Oberkante Ausschnitt ueber Platine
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
// Drucklage: Aussenflaeche liegt auf dem Druckbett, keine Stuetzen
module stopfen_druck(m, h_oben) {
  if (m[0] == "R") translate([0, 0, BX + c + t]) rotate([0, 90, 0]) stopfen(m, h_oben);
  if (m[0] == "L") translate([0, 0, c + t]) rotate([0, -90, 0]) stopfen(m, h_oben);
  if (m[0] == "B") translate([0, 0, c + t]) rotate([90, 0, 0]) stopfen(m, h_oben);
  if (m[0] == "T") translate([0, 0, BY + c + t]) rotate([-90, 0, 0]) stopfen(m, h_oben);
}

// ---------- STECKDOSEN-RAHMEN (Befestigung ohne Bohren) ----------
// Flache Platte an der Oberkante des Bodens, so breit wie der Boden. Sie liegt um den Steckdoseneinsatz herum auf der
// Wand; der Abdeckrahmen der Steckdose drueckt sie mit seinem Rand fest. Die Box haengt darunter.
// Grundmasse wie beim vorhandenen Halter des Nutzers (Tinkercad-Modell vom 19.11.2026): Oeffnung 76 x 76 mm, Platte 2 mm.
// Feiner ausgefuehrt: sichtbarer Rand rund um die Abdeckung ueberall gleich breit, Sichtkanten angeschraegt,
// Ecken gerundet (aussen wie das Gehaeuse, innen 1,5 mm), sanfte Rampe zum Boden. Zusammen mit base([], mauern) verwenden.
//   loch       Kantenlaenge der quadratischen Oeffnung (Metallring passt hindurch, Abdeckrahmen liegt auf dem Rand)
//   abdeckung  Aussenmass des Abdeckrahmens (nur fuer die gleichmaessige Randbreite; die Oeffnung bestimmt den Sitz)
//   spalt      sichtbarer Streifen zwischen Abdeckrahmen und Box
//   dicke      Plattendicke, fase = Schraege an den Sichtkanten
module steckdosen_rahmen(loch = 76, abdeckung = 80.8, spalt = 3, dicke = 2, fase = 0.8, kabel = [], tunnel_h = 0, seite_h = 0, seite_bis = -c - t) {
  // seite_h > 0 (20.11.2026): SEITENKANAL - der Tunnel endet nicht am linken Gehaeuserand, sondern laeuft in einem Bogen um die
  //         linke obere Ecke und an der linken Gehaeuseseite nach unten bis y = seite_bis (Standard: Unterkante des Bodens).
  //         seite_h = lichte Hoehe dort (so waehlen, dass das Dach unter den Steckern der linken Seite bleibt).
  //         Gleicher Aufbau wie oben: nur zur Wand hin offen, 0,3 mm Luft zur Haube, haengt unten am Boden.
  // kabel = [x_mitte, breite]: Kabelkanal. Die Kabel kommen aus der Unterputzdose (innerhalb der Oeffnung), gehen bei x_mitte
  //         unter dem unteren Rand des Abdeckrahmens durch und in einem Bogen nach LINKS in den Streifen zwischen
  //         Abdeckrahmen und Box (Breite = spalt). Dort ist die Platte bis zum linken Rand ausgeschnitten: die Kabel liegen
  //         auf der Wand. [] = kein Kanal.
  // tunnel_h > 0: der Kanal ist nach vorn GESCHLOSSEN - ein rundlicher Tunnel (lichte Hoehe tunnel_h, lichte Breite spalt - 3)
  //         mit runder Kappe ueber dem Bogen. Er ist nur zur Wand hin offen (Kabel samt Stecker werden von hinten eingelegt,
  //         nichts muss durchgefaedelt werden) und oeffnet sich erst am linken Gehaeuserand. tunnel_h = 0: offener Kanal.
  x0 = -c - t; x1 = BX + c + t;
  xm = BX / 2;
  y0 = BY + c + t;
  ue = (abdeckung - loch) / 2;                 // so weit liegt der Abdeckrahmen auf der Platte auf
  rs = (x1 - x0 - abdeckung) / 2;              // sichtbarer Rand links/rechts -> oben gleich breit
  abstand = ue + spalt;                        // Box-Oberkante bis Oeffnung
  y1 = y0 + abstand + loch + ue + rs;
  re = R + c + t;
  mit_kanal = len(kabel) == 2;
  tw = 1.2;                                    // Wandstaerke des Tunnels
  tl = 0.3;                                    // Luft zur Haube und zum Abdeckrahmen
  rand = (tunnel_h > 0) ? tl + tw : 1;         // Plattenstreifen neben dem Ausschnitt (Fuss der Tunnelwaende)
  ta = (spalt - 2 * rand) / 2;                 // halbe lichte Breite
  yc = y0 + spalt / 2;                         // Mittellinie des Kanals
  xl = mit_kanal ? kabel[0] - kabel[1] / 2 : 0;   // Durchgang unter dem Abdeckrahmen: linke / rechte Kante
  xr = mit_kanal ? kabel[0] + kabel[1] / 2 : 0;
  xe = xr - ta - 1.2;                          // hier beginnt die runde Kappe
  zs = 2.5;                                    // bis hier senkrechte Tunnelwand, darueber Bogen
  module umriss() hull() {
    translate([x0, y0 - 8]) square([x1 - x0, 1]);
    for (x = [x0 + re, x1 - re]) translate([x, y1 - re]) circle(re, $fn = 64);
  }
  module kanal2d() {
    xa = (tunnel_h > 0) ? x0 - 1 : xm - loch / 2 + 3;   // Tunnel: Ausschnitt bis zum linken Rand; offen: linker Holm bleibt ganz
    ro = abstand - rand;                       // Aussenbogen: von der Oeffnungskante bis zum Kanalboden
    ri = 5;                                    // Innenbogen
    offset(r = -ri) offset(r = ri) difference() {
      union() {
        translate([xl, y0 + spalt - rand - 0.01]) square([kabel[1], rand + ue + 1.5]);
        translate([xa, y0 + rand]) square([xr - xa, spalt - 2 * rand]);
      }
      translate([xr - ro, y0 + rand]) difference() {      // Ecke aussen stehen lassen -> runder Aussenbogen
        translate([0, -0.01]) square([ro + 0.01, ro + 0.01]);
        translate([0, ro]) circle(ro, $fn = 96);
      }
    }
  }
  // Querschnitt des Tunnels (halb, r >= 0): senkrechte Wand bis zs, darueber Ellipsenbogen
  module halbprofil(halb, hoch) {
    square([halb, zs]);
    translate([0, zs]) intersection() { scale([halb, hoch - zs]) circle(1, $fn = 96); square([halb + 1, hoch]); }
  }
  // ---- Seitenkanal: Masse ----
  mit_seite = mit_kanal && tunnel_h > 0 && seite_h > 0;
  xk = x0 + re; yk = y0 - re;                  // Mittelpunkt des Bogens = Eckenmittelpunkt der Haube (oben links)
  rc = re + tl + tw + ta;                      // Mittellinienradius: innen 0,3 mm Luft zur Haubenecke; trifft oben genau yc
  xs = xk - rc;                                // Mittellinie des senkrechten Laufs
  ueb = 8;                                     // Uebergang von der Hoehe des oberen Tunnels auf die des Seitenkanals
  xt0 = mit_seite ? xk + ueb : x0;             // hier beginnt der gerade obere Tunnel
  module profil(halb, hoch) { halbprofil(halb, hoch); mirror([1, 0]) halbprofil(halb, hoch); }
  module tunnelkoerper(halb, hoch, ueber) {     // gerader Lauf + runde Kappe; ueber = Ueberstand links
    translate([xt0 - ueber, yc, 0]) rotate([90, 0, 90]) linear_extrude(xe - xt0 + ueber) profil(halb, hoch);
    translate([xe, yc, 0]) rotate([0, 0, -90]) rotate_extrude(angle = 180, $fn = 96) halbprofil(halb, hoch);
  }
  // Seitenkanal: Uebergang (Hoehe oben -> Hoehe Seite), Viertelbogen um die Ecke, gerader Lauf nach unten; ueber = Ueberstand unten
  module seitenkoerper(halb, h_oben, h_seite, ueber) {
    hull() {
      translate([xk + ueb, yc, 0]) rotate([90, 0, 90]) linear_extrude(1) profil(halb, h_oben);   // 1 mm deckungsgleich mit dem geraden Tunnel
      translate([xk - 0.01, yc, 0]) rotate([90, 0, 90]) linear_extrude(0.02) profil(halb, h_seite);
    }
    translate([xk, yk, 0]) rotate([0, 0, 89.8]) rotate_extrude(angle = 90.4, $fn = 120) translate([rc, 0]) profil(halb, h_seite);
    translate([xs, yk + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(yk - seite_bis + ueber + 0.01) profil(halb, h_seite);
  }
  module rahmen_roh() {
  difference() {
    union() {
      linear_extrude(dicke - fase) umriss();
      hull() {                                  // angeschraegte Sichtkante
        translate([0, 0, dicke - fase - 0.01]) linear_extrude(0.01) umriss();
        translate([0, 0, dicke - 0.01]) linear_extrude(0.01) offset(delta = -fase) umriss();
      }
      hull() {                                  // Rampe vom 3 mm dicken Boden auf die Platte
        translate([x0 + re, y0 - 1, 0]) cube([x1 - x0 - 2 * re, 1, base_t]);
        translate([x0 + re, y0 + max(0.5, min(spalt - 1, 3)), 0]) cube([x1 - x0 - 2 * re, 0.01, dicke]);   // endet 1 mm vor dem Abdeckrahmen
      }
    }
    translate([xm, y0 + abstand + loch / 2, -1]) linear_extrude(base_t + 2) rsq(-loch / 2, -loch / 2, loch / 2, loch / 2, 1.5);
    if (mit_kanal) translate([0, 0, -1]) linear_extrude(base_t + 2) kanal2d();
    // Seitenkanal: Platte auch im Bogen ausnehmen (Kanal bleibt bis zur Wand offen)
    if (mit_seite) for (dz = [0, -1]) translate([0, 0, dz]) seitenkoerper(ta, tunnel_h, seite_h, 1);
  }
  // Seitenkanal: Fuss in Bodenstaerke - verbindet die innere Kanalwand ueber die ganze Laenge mit dem Boden (0,3 mm Luft nur zur Haube
  // darueber) und fuellt die gerundete Bodenecke unten links, damit der Kanal bis zur Unterkante durchlaeuft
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
    translate([mit_seite ? xk : x0 - 2, yc - ta, -1]) cube([xe - (mit_seite ? xk : x0 - 2), 2 * ta, 1 + zs]);   // Innenraum bis zur Wand
    // Einlauf: zum Abdeckrahmen hin offen, dort wo die Kabel unter dem Rahmen hervorkommen
    // (endet 1 mm vor der Kappe: deren Wand traegt beim Drucken das Dach ueber dem Einlauf - Bruecke von 12 mm)
    translate([xl + 1, yc + 1.5, -1]) cube([xr - xl - 2, spalt, 1 + min(tunnel_h - 1.2, 5.4)]);
  }
  }
  // FEHLER bis 20.11.2026 (v1-v4): Die Platte ueberlappt den Boden um 8 mm (umriss beginnt bei y0 - 8) und wurde erst NACH
  // dem Ausschneiden der Schraubenloecher mit dem Boden vereinigt -> sie hat die beiden oberen Schraubenloecher
  // (y = 90,17) samt Senkung in den untersten 2 mm verschlossen. Deshalb hier dieselben Loecher auch aus dem Rahmen nehmen.
  difference() { rahmen_roh(); boden_schrauben(); }
}

// ---------- BODEN ----------
// Schnittkoerper fuer die vier Schrauben von unten: Durchgang + Senkung (+ Hilfsschichten fuer die Bruecke).
// Muss aus dem Boden UND aus allem ausgenommen werden, was den Boden ueberlappt (siehe steckdosen_rahmen).
module boden_schrauben() {
  for (m = MH) translate([m[0], m[1], -0.01]) {
    cylinder(d = screw_clear, h = 50);
    if (schraubenkopf == "senk") cylinder(d1 = 6.8, d2 = screw_clear, h = (6.8 - screw_clear) / 2);   // Senkung M3 Senkkopf
    else {
      cylinder(d = kopf_d, h = kopf_t);                                         // Senkung fuer den Zylinderkopf
      // zwei Hilfsschichten: erst ein Schlitz, dann ein Quadrat -> die Decke der Senkung laesst sich als Bruecke drucken
      translate([0, 0, kopf_t - 0.01]) linear_extrude(brueckenschicht + 0.01) intersection() { circle(d = kopf_d); square([kopf_d + 1, screw_clear], center = true); }
      translate([0, 0, kopf_t + brueckenschicht - 0.01]) linear_extrude(brueckenschicht + 0.01) square(screw_clear, center = true);
    }
  }
}

module base(tabs, mauern = []) {
  difference() {
    union() {
      linear_extrude(base_t) union() { outer2d(); for (tb = tabs) tab2d(tb); }
      // Zentrierrand fuer die Haube
      translate([0, 0, base_t - 0.01]) linear_extrude(2)
        difference() { offset(-0.3) cavity2d(); offset(-1.8) cavity2d(); }
      // Abstandshalter
      for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d = 7, h = so_h + 0.01);
      // Auflagen ohne Schraube
      for (m = STUETZEN) translate([m[0], m[1], base_t - 0.01]) cylinder(d = len(m) > 2 ? m[2] : 5, h = so_h + 0.01);
      // Zylinderkopf: Die Senkung geht durch den ganzen Boden -> Fuss der Abstandshalter verbreitern, damit er sie traegt.
      // Nur die unteren 2,5 mm (darueber stehen Loetstellen dicht am Loch) und nur innerhalb der Haube.
      if (schraubenkopf == "zylinder") intersection() {
        union() for (m = MH) translate([m[0], m[1], base_t - 0.01]) cylinder(d1 = kopf_d + 4.4, d2 = 7, h = 2.5);
        translate([0, 0, base_t - 0.02]) linear_extrude(3) offset(-0.3) cavity2d();
      }
      for (m = mauern) mauer(m);
    }
    boden_schrauben();
    // Wandbefestigung: Loch 4,5 mm + Senkung (Spanplattenschraube 4 mm)
    for (tb = tabs) translate([each tab_hole(tb), -0.01]) {
      cylinder(d = 4.5, h = 10);
      translate([0, 0, base_t - 2.2]) cylinder(d1 = 4.5, d2 = 8.6, h = 2.21);
    }
  }
}

// ---------- HAUBE ----------
// Hin      : Innenhoehe ueber Platinenoberseite
// openings : [Seite "L"/"R"/"T"/"B", von, bis, Oberkante ueber Platine]          Rechteck ab Unterkante
//            [Seite, Mitte, Durchmesser, Achshoehe ueber Platine, "round"]        rund, nach unten offen
//            [Seite, [[Mitte, Durchmesser, Achshoehe], ...], 0, 0, "hull"]          mehrere runde zu EINEM Langloch verbunden
//            [Seite, [[Mitte, Durchmesser, Achshoehe], ...], 0, 0, "einzeln"]       mehrere runde, jedes fuer sich (Gegenstueck: Mauer mit Mulden bis zur Achse = halb Boden, halb Haube)
// kerben   : [Seite, von, bis, ab Hoehe ueber Platine, (Tiefe nach innen)]  Wand von dort bis ueber den Deckelrand offen (Fingerfreiraum);
//            mit dem 5. Wert reicht die Luecke so viele mm hinter die Wandinnenseite - der Deckel ist dort dann auch offen
// holes    : [x, y, d]  Loecher im Deckel
// lid_slots: [x0, y0, x1, y1]  Lueftungsschlitze im Deckel (Schlitze in y-Richtung, 2 mm breit)
// wall_slots: [Seite, von, bis, z0, z1]  Lueftungsschlitze in der Wand (ueber Platine)
// niederhalter: [x, y]  Stifte vom Deckel bis knapp ueber die Platine (halten sie auf den Auflagen)
// halter   : [Seite, u0, u1, d0, d1, Unterkante ueber Platine]  Stuetzen vom Deckel herab auf die Steckverbinder (siehe halter_klotz)
module hood(Hin, openings = [], holes = [], lid_slots = [], wall_slots = [], label = [], extra_top_h = 0, kerben = [], niederhalter = [], halter = []) {
  Ht = z_pcb_top + Hin + top_t;
  difference() {
    union() {
      translate([0, 0, base_t + wand_luft]) linear_extrude(Ht - base_t - wand_luft) difference() { outer2d(); cavity2d(); }
      translate([0, 0, Ht - top_t]) linear_extrude(top_t) outer2d();
      for (m = MH) translate([m[0], m[1], z_pcb_top + dom_luft]) cylinder(d = dome_d, h = Ht - z_pcb_top - dom_luft);
      for (n = niederhalter) translate([n[0], n[1], z_pcb_top + 0.3]) cylinder(d = 4, h = Ht - z_pcb_top - 0.3);
      for (e = halter) halter_klotz(e, Hin);
      if ($children > 0) children(0);          // 1. Kind: Anbauten (z. B. Luefterrahmen, Vorbau)
    }
    for (m = MH) translate([m[0], m[1], z_pcb_top]) cylinder(d = screw_core, h = 14);
    for (o = openings) wall_cut(o);
    for (k = kerben) wand_profil(k[0], len(k) > 4 ? k[4] : 0.2) translate([k[1], z_pcb_top + k[3]]) square([k[2] - k[1], 100]);
    for (h = holes) translate([h[0], h[1], Ht - top_t - 1]) cylinder(d = h[2], h = top_t + 2);
    for (s = lid_slots) for (x = [s[0] : 4 : s[2] - 2]) translate([x, s[1], Ht - top_t - 1]) cube([2, s[3] - s[1], top_t + 2]);
    for (w = wall_slots) wall_slot(w);
    if ($children > 1) children(1);            // 2. Kind: zusaetzliche Ausschnitte (auch durch die Anbauten)
    for (l = label) translate([l[1], l[2], Ht - 0.6]) linear_extrude(1)
      text(l[0], size = l[3], font = "Calibri:style=Bold", halign = "center", valign = "center");
  }
}

// ---------- STUETZEN AUF DEN STECKVERBINDERN (22.11.2026) ----------
// Rippen und Platten, die vom Deckel herab bis auf die Oberseite einer Buchse reichen (oder hinter ihre Rueckseite greifen).
// Beim Einstecken, bei Zug am Kabel oder seitlicher Last stuetzt sich die Buchse dann am Gehaeuse ab und hebelt nicht
// an ihren Loetstellen. Die Haube wird von oben aufgesetzt: alles laeuft senkrecht, nichts hinterschneidet.
// Druck kopfueber wie bisher: die Stuetzen wachsen vom Deckel nach oben, keine Stuetzstrukturen noetig.
//   e = [Seite, u0, u1, d0, d1, h]
//       u0 .. u1  Lage entlang der Wand (Platinenkoordinate)
//       d0 .. d1  Abstand von der Platinenkante nach innen; d0 = halter_wand -> an der Wandinnenseite angebunden
//                 (im Bereich eines Wandausschnitts schneidet der Ausschnitt die Rippe bis 0,4 mm hinter der Kante frei)
//       h         Unterkante ueber der Platinenoberseite = Oberkante der Buchse + Luft
halter_luft  = 0.15;        // Luft zwischen Stuetze und Buchsenoberseite bei Nennmass (0 = liegt satt auf)
halter_dicke = 2.4;         // Rippenstaerke
halter_wand  = -c - 0.2;    // d0 fuer "an der Wand angebunden" (0,2 mm in die Wand hinein)
module halter_klotz(e, Hin) {
  zb = z_pcb_top + e[5]; zt = z_pcb_top + Hin + 0.01;
  if (e[0] == "B") translate([e[1], e[3], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "T") translate([e[1], BY - e[4], zb]) cube([e[2] - e[1], e[4] - e[3], zt - zb]);
  if (e[0] == "L") translate([e[3], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
  if (e[0] == "R") translate([BX - e[4], e[1], zb]) cube([e[4] - e[3], e[2] - e[1], zt - zb]);
}
// Rippen quer zur Wand: je eine bei mitte + a fuer jedes a in versatz
function rippen(seite, mitte, versatz, d0, d1, h, dicke = halter_dicke) = [for (a = versatz) [seite, mitte + a - dicke / 2, mitte + a + dicke / 2, d0, d1, h]];

// Schulterbreite eines Einzellochs [Mitte, Durchmesser, Achshoehe, Schulter]: eine Zahl (beidseitig gleich) oder [links, rechts]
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
    // mehrere Rundloecher, jedes fuer sich nach unten offen (kein gemeinsames Langloch) - 22.11.2026
    // viertes Element = Schulterbreite: unterhalb der Achse ist der Schlitz beidseitig um die Schulter breiter. Das Gegenstueck im Boden
    // (Mauer von Mitte - d/2 - Schulter bis Mitte + d/2 + Schulter, Oberkante knapp unter der Achse, Mulde "rund") traegt dann eine volle
    // Halbkreis-Mulde: das Loch ist genau zur Haelfte im Boden und zur Haelfte im Deckel, die Fuge liegt waagerecht in Achshoehe.
    wand_profil(o[0], 1) for (k = o[1]) {
      hull() {
        translate([k[0] - k[1] / 2, base_t - 1]) square([k[1], 1]);
        translate([k[0], z_pcb_top + k[2]]) circle(d = k[1]);
      }
      // 23.11.2026: die Schulter darf auch [links, rechts] sein (verschieden breit) - z. B. wenn rechts gleich der Block der naechsten
      // Buchse anschliesst und sonst nur ein duenner Wandsteg zwischen zwei Schlitzen stehen bliebe.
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

// Lichtleiter fuer SMD-LEDs (optional, klares/transparentes Filament)
module light_pipe(len) {
  cylinder(d = 2.7, h = len);
  cylinder(d = 4.0, h = 1.2);   // Kragen innen gegen Herausfallen
}

// Tasterverlaengerung: Stift durch die Wand/den Deckel, Kragen innen
module stoessel(len, d = 3.2) {
  cylinder(d = d, h = len);
  cylinder(d = d + 2, h = 1.2);
}

// Druckausrichtung: Haube kopfueber, Deckelflaeche liegt bei z = 0 auf dem Druckbett
module druck_lage(Hin) {
  Ht = z_pcb_top + Hin + top_t;
  translate([0, 0, Ht]) rotate([180, 0, 0]) children();
}
