// =====================================================================
//  Gehaeuse LED-Controller V2 Light
//  platine = "V2.0" (gebaute Light, gilt bis V2.3) | "V2.4" (XT60 + Hohlbuchse weiter aussen, kleinere Ausschnitte) | "V2.5" (wie V2.4, Mikrofon 3,43 mm weiter links) - siehe unten
//  teil = "boden" | "boden_steckdose" | "boden_v2" | "deckel_flach" | "deckel_flach_v2" | "schieber" | "knopf" | "deckel_luefter" | "lichtleiter_flach" | "lichtleiter_luefter" | "stopfen" | "alles"
//  Stand 19.11.2026 (nach dem ersten Zusammenbau): Mauern auf dem Boden unter allen Ausschnitten,
//  Blindstopfen fuer den J11-Ausschnitt. Die Hauben sind UNVERAENDERT (Stand 02.11.).
//  Waermequellen (bei 12 A Last ca. 3 W): Verpolschutz-MOSFETs Q1/Q2 + Hauptsicherung F1 + Shunt (links oben),
//  Ausgangssicherungen F3-F6 (unten), Spannungsregler U10/L2 (Mitte rechts), ESP32.
//  Wandmontage: Ausgaenge nach UNTEN -> Luft rein unten/seitlich, raus oben (Kamineffekt).
// =====================================================================
include <gehaeuse_lib.scad>

teil = "alles";

// ---- Hoehen (bitte an den echten Bauteilen nachmessen, Werte = Datenblatt-Richtwerte) ----
H_flach   = 25;    // Innenhoehe ueber Platine: hoechstes Teil = Sicherungshalter + ATO-Sicherung (~22 mm)
fan       = 40;    // Luefter 40 x 40 x 10 mm, 5 V, 4-Pin PWM (z. B. Noctua NF-A4x10 5V PWM)
fan_h     = 10;
H_luefter = H_flach + fan_h;
fan_c     = [34, 64.5];   // Luefter ueber dem Leistungsbereich (Q1/Q2, F1, Shunt, Elkos)

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// ---- Platinenstand (22.11.2026) ----
// "V2.0" (gilt bis V2.3, so ist die Light gebaut): XT60 und Hohlbuchse enden 1,6 / 1,4 mm vor der Platinenkante, der Stecker taucht in die Wand ein.
// "V2.4": beide sitzen 1,06 / 1,25 mm weiter aussen - Stirnflaeche 2,65 mm vor der Kante = 0,15 mm hinter der Wandaussenseite.
//         Der Stecker liegt damit ganz ausserhalb; die Ausschnitte sind nur noch so gross wie die Buchsen selbst:
//         XT60PW-M 15,5 +-0,3 breit (y 77,26 .. 92,76), 8,4 +-0,3 hoch; DC-005K-5A-2.0 9,0 +-0,2 breit (y 67,09 .. 76,09), 11,0 +-0,2 hoch.
// Aufruf fuer die neue Platine:  openscad -D "teil=\"boden\"" -D "platine=\"V2.4\"" ...   (Druckdateien: stl/light_*_v24.stl)
// "V2.5" (26.11.2026): Buchsen wie V2.4. Die Mikrofon-Leisten J8/J9 sitzen 3,43 mm weiter links (Mitte x = 55,12 statt 58,55), damit das runde
//         INMP441-Modul (14 - 15 mm) neben den gesteckten ESP32 passt. Nur die flache Haube aendert sich (Schalloeffnung); Boden und Luefterhaube = V2.4.
platine = "V2.0";
p25 = platine == "V2.5";
p24 = platine == "V2.4" || p25;

openings = [
  p24 ? ["L", 76.7, 93.3,  9.5] : ["L", 76.3, 93.7, 10.5],    // XT60 (J1)
  p24 ? ["L", 66.6, 76.7, 12.0] : ["L", 65.0, 76.3, 12.5],    // DC-Buchse 5,5/2,1 (J2)
  ["B",  2.0, 68.2, 11.0],    // 4 Ausgangsklemmen (J12-J15)
  ["T", 28.7, 60.3,  9.0],    // Schalter LEDs (SW1), Taster (SW2), IR-Empfaenger (U16)
  ["R",  7.0, 24.0, 16.0],    // Kabel PIR (J11)
];

// Mauern auf dem Boden: [Seite, von, bis, Oberkante relativ zur Platinenoberseite, Sonderform]
mauern = [
  ["L", p24 ? 66.6 : 65.0, p24 ? 93.3 : 93.7, -0.3],   // XT60 + DC-Buchse
  ["B",  2.0, 68.2, -0.3],              // Ausgangsklemmen
  ["T", 28.7, 60.3, -0.3],              // Schalter, Taster, IR-Empfaenger
  ["R",  7.0, 24.0, -0.3, "stopfen"],   // J11, mit Blindstopfen verschliessbar
];
stopfen_m = mauern[3];  stopfen_h = 16.0;

// Stuetzen vom Deckel auf XT60 und Hohlbuchse (22.11.2026): je zwei Rippen quer zur Wand, an der Wand angebunden, 6 mm tief.
// Passen zu beiden Platinenstaenden (die Buchsen sind nur nach aussen versetzt). Liegen links neben den Deckelschlitzen (ab x = 8).
// XT60PW-M: Mitte y = 85,01, Oberseite 8,4 +-0,3 mm. DC-005K-5A-2.0: Achse y = 71,59, Oberseite 11,0 +-0,2 mm.
halter = concat(rippen("L", 85.01, [-4.0, 4.0], halter_wand, 6.0, 8.4 + 0.2),
                rippen("L", 71.59, [-2.4, 2.4], halter_wand, 6.0, 11.01 + halter_luft));

term_screws = [for (x = [5.08, 10.16, 15.24, 21.59, 26.67, 31.75, 38.1, 43.18, 48.26, 54.61, 59.69, 64.77]) [x, 5.33, 4.6]];
leds = [[19.35, 91.7, 2.6], [10.85, 62.75, 2.6], [45.35, 38.85, 2.6],
        [6.75, 20.3, 2.6], [23.25, 20.3, 2.6], [39.75, 20.3, 2.6], [56.25, 20.3, 2.6]];
mic_x = p25 ? 55.12 : 58.55;      // Mitte zwischen J8 und J9
mic  = [for (a = [0 : 60 : 300]) [mic_x + 1.8 * cos(a), 76.2 + 1.8 * sin(a), 1.5], [mic_x, 76.2, 1.5]];
// Luefterhaube: Die Loecher bleiben bei x = 58,55. Die Rahmenwand des Luefters endet bei x = 55,65 - bei 55,12 laege sie genau unter den Loechern.
// Das Mikrofon sitzt dort gut 20 mm unter dem Deckel, die 3,4 mm Versatz spielen fuer den Schall keine Rolle.
mic_luefter = [for (a = [0 : 60 : 300]) [58.55 + 1.8 * cos(a), 76.2 + 1.8 * sin(a), 1.5], [58.55, 76.2, 1.5]];

// J11 (Stiftleiste rechts unten): Stift 1 liegt bei y = 8,89 - Leiste und Stecker reichen bis y = 7,62, der Schraubdom (89,66 / 4,32, D 6) bis 7,32.
// Das sind nur 0,30 mm Luft. Ab Platine V2.5 wird der Dom an dieser Seite 0,5 mm abgeflacht (-> 0,80 mm); um das Kernloch bleiben 1,15 mm Wand.
module j11_frei() { translate([88.5, 6.82, z_pcb_top - 0.01]) cube([3.4, 3.6, 17.5]); }

wall_slots = [
  ["T",  3, 26, 6, 22], ["T", 63, 91, 6, 22],   // oben: Abluft
  ["R", 28, 88, 3, 20],                         // rechts (ESP-Seite)
  ["L",  5, 60, 3, 20],                         // links
  ["B", 71, 91, 2, 10],                         // unten: Zuluft
];
label = [];   // ohne Beschriftung (Wunsch 21.11.2026); vorher: ["LED Controller", 81, 33, 3.6], ["V2 Light", 81, 27, 3.6]

module deckel_flach() { difference() { deckel_flach_roh(); if (p25) j11_frei(); } }
module deckel_flach_roh() {
  hood(H_flach, openings, concat(term_screws, leds, mic),
       lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter);
}

module deckel_luefter() { difference() { deckel_luefter_roh(); if (p25) j11_frei(); } }
module deckel_luefter_roh() {
  Ht = z_pcb_top + H_luefter + top_t;
  fp = fan + 0.5; fw = 1.4;
  fan_holes = [for (dx = [-16, 16], dy = [-16, 16]) [fan_c[0] + dx, fan_c[1] + dy, 3.4]];
  hood(H_luefter, openings, concat(term_screws, leds, mic_luefter, fan_holes),
       lid_slots = [[fan_c[0] - 9, fan_c[1] - 18, fan_c[0] + 9, fan_c[1] + 18],     // Luefter-Gitter Mitte
                    [fan_c[0] - 17, fan_c[1] - 12, fan_c[0] - 11, fan_c[1] + 12],   // links (Ecken bleiben massiv
                    [fan_c[0] + 11, fan_c[1] - 12, fan_c[0] + 17, fan_c[1] + 12],   //  fuer die Lueftersschrauben)
                    [57, 40, 68, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter)
    // Luefterrahmen haengt vom Deckel nach innen
    translate([fan_c[0] - fp / 2 - fw, fan_c[1] - fp / 2 - fw, Ht - top_t - fan_h - 0.5])
      difference() { cube([fp + 2 * fw, fp + 2 * fw, fan_h + 0.6]); translate([fw, fw, -1]) cube([fp, fp, fan_h + 3]); }
}

// =====================================================================
//  V2 der flachen Haube (20.11.2026): Bedienseite oben GESCHLOSSEN.
//  Statt des offenen Fensters fuer Schalter / Taster / IR-Empfaenger sitzt dort ein kleiner Vorbau mit
//   - Schieber   (gedrucktes Teil, greift mit einer Gabel um den Hebel des Schiebeschalters SW1),
//   - Druckknopf (gedrucktes Teil, drueckt auf den Stoessel des Tasters SW2),
//   - Fenster fuer den IR-Empfaenger U16.
//  Schieber und Knopf werden vor dem Aufsetzen von INNEN in den Vorbau gesteckt.
//  Passt NICHT zum Steckdosen-Halter (dort sitzt der Kabeltunnel an derselben Stelle).
//  Lage der Bauteile: x aus den Platinendaten, Hoehen aus einem Foto der bestueckten Platine abgemessen.
//  !! Zwei Werte bitte an der echten Platine nachmessen: v2_hebel_b und v2_taster_vor !!
// =====================================================================
v2_x0 = 26.7;  v2_x1 = 60.3;     // Vorbau innen von / bis (x)
v2_tiefe = 4.5;                  // lichte Tiefe des Vorbaus vor der Haubenwand
v2_w  = 1.6;                     // Wandstaerke des Vorbaus
v2_h  = 9.5;                     // lichte Hoehe ueber der Platinenoberseite
v2_sw_x = 34.6;                  // Mitte Schiebeschalter SW1
v2_hebel_b = 2.4;                // Breite des Schalterhebels in Schieberichtung            <-- NACHMESSEN
v2_hebel_z = [1.0, 5.0];         // Gabel deckt diesen Hoehenbereich ueber der Platine (Hebel ca. 1,5 .. 3,8)
v2_weg = 2.0;                    // Schaltweg des Schiebeschalters
v2_stiel = [4.0, 2.4];           // Griff des Schiebers: Laenge in x, Hoehe
v2_ta_x = 45.43; v2_ta_z = 4.0;  // Taster SW2: Mitte x, Stoesselmitte ueber der Platine
v2_taster_vor = 2.2;             // so weit ragt der gelbe Stoessel aus der Haubenwand      <-- NACHMESSEN
v2_ir_x = 55.37; v2_ir_z = [1.5, 8.5]; v2_ir_b = 9;   // IR-Fenster: Mitte x, Hoehe von/bis, Breite

v2_yA = B + c + t;                           // Aussenflaeche der Haubenwand
v2_yI = v2_yA + v2_tiefe;                    // Innenflaeche der Vorbau-Stirnwand
v2_plat = [11.0, 1.2];                       // Halteplatte des Schiebers: Laenge in x, Dicke

module v2_vorbau_plus() {                    // Koerper des Vorbaus, oben 45 Grad abgeschraegt (druckbar ohne Stuetzen)
  zT = z_pcb_top + v2_h + v2_w;
  translate([v2_x0 - v2_w, 0, 0]) rotate([90, 0, 90]) linear_extrude(v2_x1 - v2_x0 + 2 * v2_w)
    polygon([[v2_yA - 1, base_t], [v2_yI + v2_w, base_t], [v2_yI + v2_w, zT], [v2_yA - 1, zT + v2_tiefe + v2_w + 1]]);
}
module v2_vorbau_minus() {
  zT = z_pcb_top + v2_h;
  // Innenraum (Decke ebenfalls 45 Grad)
  translate([v2_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(v2_x1 - v2_x0)
    polygon([[v2_yA - 0.01, base_t - 1], [v2_yI, base_t - 1], [v2_yI, zT], [v2_yA - 0.01, zT + v2_tiefe]]);
  // Schlitz fuer den Griff des Schiebers
  translate([v2_sw_x - (v2_stiel[0] + v2_weg + 0.4) / 2, v2_yI - 1, z_pcb_top + v2_hebel_z[0] - 0.15])
    cube([v2_stiel[0] + v2_weg + 0.4, v2_w + 2, v2_stiel[1] + 0.3]);
  // Loch fuer den Druckknopf
  translate([v2_ta_x, v2_yI - 1, z_pcb_top + v2_ta_z]) rotate([-90, 0, 0]) cylinder(d = 5.4, h = v2_w + 2);
  // Fenster fuer den IR-Empfaenger (Ecken gerundet)
  translate([v2_ir_x, v2_yI - 1, 0]) rotate([-90, 0, 0]) linear_extrude(v2_w + 2)
    hull() for (dx = [-v2_ir_b / 2 + 1.5, v2_ir_b / 2 - 1.5], z = [v2_ir_z[0] + 1.5, v2_ir_z[1] - 1.5]) translate([dx, -(z_pcb_top + z)]) circle(1.5);
}
module deckel_flach_v2() { difference() { deckel_flach_v2_roh(); if (p25) j11_frei(); } }
module deckel_flach_v2_roh() {
  hood(H_flach, openings, concat(term_screws, leds, mic),
       lid_slots = [[8, 66, 40, 85], [52, 40, 66, 58], [3, 10, 68, 17.5], [3, 23, 68, 30]],
       wall_slots = wall_slots, label = label, halter = halter) { v2_vorbau_plus(); v2_vorbau_minus(); }
}
// Boden V2: Zunge unter dem Vorbau (schliesst ihn zur Wand hin)
module boden_v2() {
  base(tabs, mauern);
  linear_extrude(base_t) hull() {
    translate([v2_x0 - v2_w, v2_yA - 2]) square([v2_x1 - v2_x0 + 2 * v2_w, 1]);
    for (x = [v2_x0 - v2_w + 1.5, v2_x1 + v2_w - 1.5]) translate([x, v2_yI + v2_w - 1.5]) circle(1.5);
  }
}
// Schieber in Einbaulage. Durchgehend prismatisch in z -> liegt beim Druck flach auf, keine Stuetzen.
module schieber(lage = 0) {
  z0 = z_pcb_top + v2_hebel_z[0]; h = v2_hebel_z[1] - v2_hebel_z[0];
  yp = v2_yI - 0.15 - v2_plat[1];              // Rueckseite der Halteplatte
  translate([v2_sw_x + lage, 0, z0]) {
    translate([-v2_plat[0] / 2, yp, 0]) cube([v2_plat[0], v2_plat[1], h]);                          // Halteplatte innen an der Stirnwand
    hull() {                                                                                        // Griff durch den Schlitz, aussen gerundet
      translate([-v2_stiel[0] / 2, yp, 0]) cube([v2_stiel[0], v2_plat[1] + 0.15 + v2_w + 1.4, v2_stiel[1]]);
      translate([0, yp + v2_plat[1] + 0.15 + v2_w + 2.4, 0]) scale([v2_stiel[0] / 2.4, 1, 1]) cylinder(d = 2.4, h = v2_stiel[1], $fn = 32);
    }
    for (sx = [-1, 1]) translate([sx * (v2_hebel_b / 2 + 0.2 + 0.6) - 0.6, B + 1.6, 0])              // Gabel um den Hebel
      cube([1.2, yp - (B + 1.6) + 0.01, h]);
  }
}
module schieber_druck() { translate([-v2_sw_x, -(B + 1.6), -(z_pcb_top + v2_hebel_z[0])]) schieber(0); }
// Druckknopf in Einbaulage: liegt innen auf dem Stoessel des Tasters, schaut 2 mm aus dem Vorbau
module knopf() {
  yt = v2_yA + v2_taster_vor;                  // Stoesselspitze
  yf = v2_yI - 0.8;                            // Vorderkante des Bundes (0,8 mm Luft bis zur Stirnwand)
  translate([v2_ta_x, 0, z_pcb_top + v2_ta_z]) rotate([-90, 0, 0]) {
    translate([0, 0, yt + 0.1]) cylinder(d = 7.0, h = yf - yt - 0.1, $fn = 48);                    // Bund (drueckt auf den Stoessel)
    translate([0, 0, yf - 0.01]) cylinder(d = 5.0, h = 0.8 + v2_w + 2.0, $fn = 48);                // Stift durch die Wand, 2 mm Ueberstand
  }
}
module knopf_druck() { translate([0, 0, -(v2_yA + v2_taster_vor + 0.1)]) rotate([90, 0, 0]) translate([-v2_ta_x, 0, -(z_pcb_top + v2_ta_z)]) knopf(); }

if (teil == "deckel_flach_v2") druck_lage(H_flach) deckel_flach_v2();
if (teil == "boden_v2")        boden_v2();
if (teil == "schieber")        schieber_druck();
if (teil == "knopf")           knopf_druck();
if (teil == "einbau_deckel_v2")   deckel_flach_v2();
if (teil == "einbau_schieber")    schieber(-v2_weg / 2);
if (teil == "einbau_knopf")       knopf();
if (teil == "pruef_v2")           intersection() { union() { schieber(-v2_weg / 2); schieber(v2_weg / 2); knopf(); boden_v2(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } deckel_flach_v2(); }
if (teil == "boden")               base(tabs, mauern);
if (teil == "deckel_flach")        druck_lage(H_flach) deckel_flach();
if (teil == "deckel_luefter")      druck_lage(H_luefter) deckel_luefter();
if (teil == "lichtleiter_flach")   light_pipe(H_flach + top_t - 1.1);
if (teil == "lichtleiter_luefter") light_pipe(H_luefter + top_t - 1.1);
if (teil == "stopfen")             stopfen_druck(stopfen_m, stopfen_h);

// ---- Steckdosen-Halter (Befestigung ohne Bohren): Boden ohne Wandlaschen + flache Rahmenplatte nach oben ----
// Grundmasse aus dem vorhandenen Halter des Nutzers (Tinkercad-Modell, 19.11.2026), Ausfuehrung verfeinert.
st_loch      = 72.5;   // quadratische Oeffnung: Metallring der Steckdose (Normraster 71 mm) + 0,75 mm Luft je Seite; bis 20.11.2026: 76 (zu gross)
st_abdeckung = 80.2;   // Aussenmass Abdeckung mit Rahmen, vom Nutzer gemessen (Gira)
st_kanal_b   = 9.5;    // lichte Breite des Kabeltunnels (zwei Kabel bis ca. 4,5 mm nebeneinander)
st_kanal_h   = 8.8;    // lichte Hoehe des Kabeltunnels (aussen 10 mm: fuellt die Luecke zwischen Abdeckung und Haube weitgehend,
                       // bleibt aber unter dem Hebel des Schiebeschalters; 0 = offener Kanal ohne Dach)
st_spalt     = st_kanal_b + 3;   // Streifen zwischen Abdeckrahmen und Box (Tunnel + Waende + Luft)
st_dicke     = 2;      // Plattendicke
st_kabel     = [B / 2, 14];   // Kabeldurchgang unter dem Abdeckrahmen: Mitte x (von der linken Platinenkante), Breite; [] = ohne Kanal
                       // seit 20.11.2026 in der MITTE der Steckdose (vorher x = 30): der obere Tunnel reicht damit bis zur Steckdosenmitte
st_seite_h   = 8.0;    // Seitenkanal (20.11.2026): Tunnel laeuft um die Ecke und an der linken Seite bis zur Unterkante; lichte Hoehe dort.
                       // Dach aussen 9,2 mm -> bleibt unter den Steckern von XT60 und DC-Buchse (Platinenoberseite 9,6 mm). 0 = Tunnel endet oben links (Stand v3)
if (teil == "boden_steckdose") { base([], mauern); steckdosen_rahmen(st_loch, st_abdeckung, st_spalt, st_dicke, kabel = st_kabel, tunnel_h = st_kanal_h, seite_h = st_seite_h); }
if (teil == "alles") { base(tabs, mauern); translate([0, 0, 0]) %deckel_flach(); color("orange") stopfen(stopfen_m, stopfen_h); translate([120, 0, 0]) deckel_luefter(); }
// --- nur fuer Vorschau und Pruefung ---
if (teil == "einbau_deckel")  deckel_flach();
if (teil == "einbau_stopfen") stopfen(stopfen_m, stopfen_h);
if (teil == "platine")        translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R);
if (teil == "pruef_boden_deckel")  intersection() { base(tabs, mauern); deckel_flach(); }
if (teil == "pruef_boden_luefter") intersection() { base(tabs, mauern); deckel_luefter(); }
if (teil == "pruef_stopfen")       intersection() { stopfen(stopfen_m, stopfen_h); union() { base(tabs, mauern); deckel_flach(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } }
if (teil == "pruef_steckdose_deckel") intersection() { union() { base([], mauern); steckdosen_rahmen(st_loch, st_abdeckung, st_spalt, st_dicke, kabel = st_kabel, tunnel_h = st_kanal_h, seite_h = st_seite_h); } deckel_flach(); }
if (teil == "pruef_boden_platine") intersection() { base(tabs, mauern); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, B, B, R); }
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); }
// Huellkoerper der Teile, die bis in die Wand oder durch sie hindurch reichen - nur zur Pruefung.
// Seitlich mit oberer Toleranz, in der Hoehe mit NENNMASS (die Stuetzen vom Deckel sollen bei Nennmass gerade nicht anstossen).
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module stecker_() {
  xt = p24 ? -2.65 : -1.59;  dc = p24 ? -2.65 : -1.40;      // Stirnflaeche vor der Platinenkante
  q_(xt - 0.1, xt + 18.2, 77.11, 92.91, 0, 8.4);            // XT60 J1
  q_(dc - 0.1, dc + 14.41, 66.99, 76.19, 0, 11.01);         // Hohlbuchse J2
  q_(29.74, 39.44, 89.37, 96.67, 0, 5.0);                   // Schiebeschalter SW1 mit Hebel
  q_(40.59, 50.30, 87.50, 98.01, 0, 7.5);                   // Taster SW2
  q_(51.50, 59.31, 89.48, 95.34, 0, 8.5);                   // IR-Empfaenger U16
  q_(2.41, 67.44, 1.16, 9.51, 0, 10.2);                     // Ausgangsklemmen J12-J15
}
if (teil == "pruef_stecker")       intersection() { union() { base(tabs, mauern); deckel_flach(); } stecker_(); }
if (teil == "pruef_stecker_luefter") intersection() { union() { base(tabs, mauern); deckel_luefter(); } stecker_(); }
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_flach(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_ohne")  { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_flach(); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
