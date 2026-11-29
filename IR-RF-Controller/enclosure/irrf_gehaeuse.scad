// =====================================================================
//  Gehaeuse IR-RF-Controller
//  teil = "boden" | "deckel" | "deckel_v2" | "led_huelse" | "boden_v21" | "deckel_v21" | "stoessel" | "lichtleiter" | "stopfen" | "alles"
//  Platine V1.x: "boden" + "deckel".  Platine V2.0 (nie gebaut): "deckel_v2" + "led_huelse".
//  Platine V2.1 .. V2.5: "boden_v21" + "deckel_v21" (IR-Empfaenger oben links, alle vier IR-LEDs liegend in einer Reihe, keine stehende LED).
//  Seit 22.11.2026 fuer den Stand V2.5: USB-C-Buchse 10 mm lang und Klinkenbuchse PJ-3200 (Kragen 3,0 mm), beide buendig mit der
//  Wandaussenseite; Antennenbuchsen mit 17 mm Gewindeteil, aussen mit Mutter gekontert (Druckdateien irrf_*_v25.stl).
//  Stand V2.4 (kurze Antennenbuchsen, grosse Loecher): irrf_gehaeuse_vor_V2.5_SMA_2026-11-22.scad.bak. Stand V2.3 mit Mulde um die Klinke: irrf_gehaeuse_vor_V2.4_Klinke_2026-11-22.scad.bak
//  Stand 19.11.2026 (nach dem ersten Zusammenbau): Antennen + Klinke in EINEM Langloch (Steg weg),
//  Fingerkerbe ueber der PUSH-Taste von DMX OUT, Wandfenster fuer die liegenden IR-LEDs,
//  Mauern auf dem Boden unter allen Ausschnitten, Blindstopfen fuer den J4-Ausschnitt.
//  Waerme gering (~1 W: ESP32, B0505S, AMS1117, Relaisspule) -> wenige Schlitze reichen.
//  Antennen aussen (SMA), Deckel aus Kunststoff -> WLAN/BLE ungestoert.
// =====================================================================
include <gehaeuse_lib.scad>

teil = "alles";

// ---- Hoehen (bitte nachmessen, Werte = Datenblatt-Richtwerte) ----
H = 29;           // Innenhoehe: XLR-Flansch Neutrik (Achse ~12 mm, Flansch 31 mm hoch -> ~27,5 mm)
xlr_axis = 12;    // Achshoehe XLR ueber Platine
sma_axis = 6.5;   // Achshoehe SMA ueber Platine. An der gebauten V1.1 gemessen (siehe unten); bis 22.11.2026 stand hier die Annahme 4,2
                  // -> die Antennenloecher fuer V1.x sassen 2,3 mm zu tief. Seit 23.11.2026 mittig um die Buchsen (Wunsch).

tabs = [["L", 22], ["L", 72], ["R", 22], ["R", 72]];

// Klinke: [Mitte, Lochdurchmesser, Achshoehe]. V1.x: der Kragen der Buchse endet 2,6 mm hinter der Aussenseite -> Loch fuer den Steckergriff.
// V2.1 (22.11.2026): Buchse 2,1 mm weiter aussen, ihr Kragen (5,0 mm dick, 2,0 mm lang) sitzt in der Wand -> Loch nur 5,6 mm.
klinke     = [62.2, 6.5, 2.6];
klinke_v21 = [62.23, 5.6, 2.5];
// Antennenbuchsen: 433 MHz 11,0 mm (Antennenfuss fuellte die alte 9,4-mm-Oeffnung ganz aus), 868 MHz 10,4 mm;
// 22.11.2026 (erster Druck): Antennenfuss lag am Gehaeuse an -> je 2 mm mehr Luft rundum (14,4 und 15,0 mm)
sma868 = [71.1, 14.4, sma_axis];
sma433 = [82.8, 15.0, sma_axis];
// Platine V2.5: Kinghelm KH-SMA-KWE17-G, Gewindeteil 17 mm (1/4"-36, 6,35 mm dick). Das Gewinde reicht 9,1 mm aus der Wand und wird aussen
// mit Mutter (Schluesselweite 8) und Zahnscheibe gegen die Wand gekontert. Loch 7,0 mm. Achse 6,5 mm ueber der Platine: an der gebauten
// V1.1 nachgemessen (Oberkante des Buchsenwuerfels 9,6 mm, der Wuerfel ist 6,2 mm hoch) und so im Datenblatt (13 - 3,5 - 3,0).
// Dieselbe Achshoehe gilt seit 23.11.2026 auch fuer V1.x (sma_axis oben); die grossen Loecher dort bleiben, weil die Mutter des
// Antennenfusses bei den kurzen Buchsen in der Wand sitzt.
// Viertes Element = Schulter: der Block im Boden ist je Seite 1,0 mm breiter als das Loch und reicht bis 0,2 mm unter die Achse
// -> volle Halbkreis-Mulde im Boden, Halbkreis im Deckel, waagerechte Fuge in Achshoehe ("halb und halb").
sma868_v25 = [71.12, 7.0, 6.5, 1.0];
sma433_v25 = [82.80, 7.0, 6.5, 1.0];
fuge_luft = 0.2;   // senkrechte Luft zwischen Boden-Block und Deckel an der Fuge
// 23.11.2026: auch das Klinkenloch "halb und halb" (bisher war seine Wiege nur so breit wie das Loch und endete seitlich 1,3 mm unter
// der Achse). Schulter links 1,0 mm; rechts reicht sie bis an den Block der 868-MHz-Buchse (1,59 mm) - mit 1,0 mm bliebe zwischen
// den beiden Schlitzen im Deckel ein 0,6 mm duenner, 9 mm langer Wandsteg haengen. Der Boden traegt dort einen durchgehenden Block
// mit Stufe: bis 2,3 mm unter der Klinke, bis 6,3 mm unter der Antennenbuchse.
klinke_v25 = [klinke_v21[0], klinke_v21[1], klinke_v21[2],
              [1.0, (sma868_v25[0] - sma868_v25[1] / 2 - sma868_v25[3]) - (klinke_v21[0] + klinke_v21[1] / 2)]];

// USB-C J1: [von, bis, Oberkante Ausschnitt, Oberkante Bodenmauer].
// Platine V1.x .. V2.2 (TYPE-C-31-M-12): die Buchse endet 2,2 mm hinter der Wandaussenseite -> Ausschnitt fuer den Stecker mit Umspritzung.
// Platine V2.3 (HX TYPE-C 16P L10.0, 10 mm lang): Stirnflaeche buendig mit der Wandaussenseite -> Ausschnitt nur so gross wie das
// Blechgehaeuse (8,94 x 3,26 mm um y = 48,26), die Mauer darunter reicht bis zur Platine.
usb_alt = [41.5, 55.0, 6.0, -2.2];
usb_v23 = [43.41, 53.11, 3.7, -0.2];

function oeffnungen(k, u = usb_alt, s8 = sma868, s4 = sma433) = [
  // Klinke IR-Sender (J7) + SMA 868 MHz (J6) + SMA 433 MHz (J5): seit 22.11.2026 abends drei EINZELNE Rundloecher statt eines
  // Langlochs - jedes zur Haelfte im Boden (Wiege in der Mauer) und zur Haelfte in der Haube ("halb halb", Wunsch nach dem zweiten Druck)
  ["L", [k, s8, s4], 0, 0, "einzeln"],
  ["L", u[0], u[1], u[2]],               // USB-C (J1)
  ["B", 19.3, 24, xlr_axis, "round"],    // XLR DMX OUT (J10)
  ["B", 46.05, 24, xlr_axis, "round"],   // XLR DMX IN (J9)
  ["B", 65.0, 81.5, 11.0],               // Relaisklemme (J8) - bleibt, wie sie ist
  ["T", 29.5, 57.8, 8.0],                // IR-LEDs LED2/LED3, IR-Empfaenger (U5), IR-LED LED4 (LEDs liegend nach aussen)
  ["R", 10.5, 25.0, 16.0],               // Kabel Erweiterung J4 (z. B. DS18B20)
];
openings = oeffnungen(klinke);

// Fingerfreiraum ueber der PUSH-Taste der XLR-Buchse DMX OUT (J10): 18 mm breit, nach oben offen.
// 22.11.2026 (erster Druck): Der Deckel lag ueber dem Hebel, er liess sich nicht druecken -> die Luecke reicht jetzt
// 3 mm hinter die Wandinnenseite (von aussen 5,2 mm tief), der Deckel ist dort offen.
// 22.11.2026 abends (zweiter Druck): noch etwa 0,5 mm zu knapp -> 3,6 statt 3,0 mm hinter die Wandinnenseite.
kerben = [["B", 19.3 - 9, 19.3 + 9, xlr_axis + 4, 3.6]];

// Mauern auf dem Boden: [Seite, von, bis, Oberkante relativ zur Platinenoberseite, Sonderform]
wand_bis = -0.2;   // "auf Platinenniveau": 0,2 mm darunter, damit eine etwas zu hoch gedruckte Mauer keine LED anhebt
// getrennt = true (Platine V2.5): die Loecher ueberschneiden sich nicht mehr -> jede Antennenbuchse bekommt ihre eigene Wiege
function mauern_f(k, u = usb_alt, s8 = sma868, s4 = sma433, getrennt = false) = concat([
  // Antennen: Mauer bis zur Achse, mit Mulden = untere Lochhaelften (die Mulde der Klinke ist mit ausgenommen, wo sich die Loecher ueberschneiden)
  getrennt ? ["L", s8[0] - s8[1] / 2 - s8[3], s8[0] + s8[1] / 2 + s8[3], s8[2] - fuge_luft, ["rund", [s8]]]
           // V1.x: beginnt genau an der Lochkante (bis 22.11.2026 0,6 mm davor). Mit der Achse auf 6,5 mm bliebe sonst links neben der
           // Mulde ein 0,3 mm duenner, frei stehender Span ueber dem Klinkenloch stehen.
           : ["L", s8[0] - s8[1] / 2, 90.3, s8[2], ["rund", [k, s8, s4]]],
  ["L", u[0], u[1], u[3]],                                             // USB-C (bis V2.2 tiefer: der Steckergriff reicht unter die Platine)
  ["B", 7.3, 31.3, xlr_axis - 7, ["rund", 19.3, 24.6, xlr_axis]],      // XLR DMX OUT: Mulde
  ["B", 34.05, 58.05, xlr_axis - 7, ["rund", 46.05, 24.6, xlr_axis]],  // XLR DMX IN: Mulde
  ["B", 65.0, 81.5, -0.3],                                             // Relaisklemme
  ["T", 29.5, 57.8, wand_bis],                                         // IR-LEDs + IR-Empfaenger: schliesst mit der Platinenoberseite ab (22.11.2026 abends)
  ["R", 10.5, 25.0, -0.3, "stopfen"],                                  // J4, mit Blindstopfen verschliessbar
  // Klinke: Wiege bis zur Achse (angehaengt, damit Eintrag 5 und 6 ihre Plaetze behalten). Mit Schulter (viertes Element, Platine V2.5):
  // Block bis 0,2 mm unter die Achse, rechts bis in den Block der 868-MHz-Buchse hinein (2 x Spiel + 0,1 mm Ueberlappung).
  (getrennt && len(k) > 3)
    ? ["L", k[0] - k[1] / 2 - schulter_l(k), k[0] + k[1] / 2 + schulter_r(k) + 2 * sp + 0.1, k[2] - fuge_luft, ["rund", [k]]]
    : ["L", k[0] - k[1] / 2, k[0] + k[1] / 2, k[2], ["rund", getrennt ? [k] : [k, s8]]],
], getrennt ? [["L", s4[0] - s4[1] / 2 - s4[3], s4[0] + s4[1] / 2 + s4[3], s4[2] - fuge_luft, ["rund", [s4]]]] : []);
mauern = mauern_f(klinke);
stopfen_m = mauern[6];  stopfen_h = 16.0;

// ---- Stuetzen vom Deckel auf die Steckverbinder (22.11.2026) ----
// Wunsch: Der Deckel soll die Anschluesse von oben beruehren, damit Einsteck- und Hebelkraefte vom Gehaeuse aufgenommen werden;
// bei den DMX-Buchsen druecken sich die Buchsen beim Einstecken oben nach innen -> zusaetzlich ein Anschlag HINTER der Buchse.
// Masse der Neutrik-Buchsen aus den Massblaettern abgegriffen (Vektorzeichnung, etwa +-0,2 mm) - VOR DEM DRUCK AN DER PLATINE PRUEFEN:
//   DMX OUT J10 = NC3FAH1 (mit PUSH): Achse x = 19,05, 12,5 mm ueber der Platine. Flansch-Vorderseite liegt 4,89 mm HINTER der
//       Platinenkante (Stift 1 bei y = 17,59, laut Massblatt 12,7 mm hinter dem Flansch). Gewoelbtes Dach, Scheitel 24,9 mm ueber der
//       Platine, von y = 8,8 bis zur Rueckseite bei y = 24,39; Rueckflaeche des Dachs 18,5 .. 24,9 mm hoch.
//   DMX IN J9 = NC3MAAH: Achse x = 46,23. Flansch-Vorderseite an der Platinenkante (Stifte bei y = 17,78 = 17,78 mm hinter dem Flansch).
//       Runder Koerper d 22 bis y = 11,76, oben ein 6,9 mm breiter Block mit Oberseite 23,8 mm ueber der Platine (y 6,25 .. 11,76);
//       dahinter nur noch der niedrige Kontakttraeger (bis 14,6 mm hoch).
xlr_luft   = 0.3;                 // Luft der DMX-Stuetzen nach oben und nach hinten (groesser, weil die Masse abgegriffen sind)
xlr_f      = [19.05, 4.89];       // DMX OUT: Achse x, Flansch-Vorderseite y
xlr_f_dach = 24.9;  xlr_f_tief = 19.5;
xlr_m      = [46.23, 0.0];        // DMX IN
xlr_m_dach = 23.8;  xlr_m_tief = 11.76;
xlr_anschlag = 19.0;              // Unterkante der Anschlagplatte hinter der Buchse (ueber Platine)
xlr_platte   = 4.2;               // Dicke der Anschlagplatte: sie haengt 10 mm frei vom Deckel und muss den Stoss beim Einstecken halten.
                                  // Dafuer beginnen die Lueftungsschlitze im Deckel erst bei y = 29,5 (vorher 27), sonst wuerden sie die Plattenwurzel kerben.
// USB-C J1 (links, Mitte y = 48,26): Blechgehaeuse 3,26 mm hoch, x -0,65 .. 6,70. Klinke J7 PJ-320A (Achse y = 62,23): Koerper 5,0 mm hoch,
// V1.x x 1,82 .. 14,02, V2.1 x -0,28 .. 11,92; ab V2.4 PJ-3200: Koerper 11 x 6 x 5 mm, x 0,20 .. 11,20 -> die Rippe von x = 2,4 bis 8,4 passt zu allen.
halter = concat(
  // DMX OUT: Laengsrippe auf dem Dachscheitel (beginnt hinter Flansch und PUSH-Luecke) + Anschlagplatte hinter der Rueckseite
  rippen("B", xlr_f[0], [0], xlr_f[1] + 4.7, xlr_f[1] + xlr_f_tief + xlr_luft + 0.1, xlr_f_dach + xlr_luft),
  [["B", xlr_f[0] - 6.0, xlr_f[0] + 6.0, xlr_f[1] + xlr_f_tief + xlr_luft, xlr_f[1] + xlr_f_tief + xlr_luft + xlr_platte, xlr_anschlag]],
  // DMX IN: Laengsrippe auf dem Block oben + Anschlagplatte hinter dem Koerper
  rippen("B", xlr_m[0], [0], xlr_m[1] + 6.6, xlr_m[1] + xlr_m_tief + xlr_luft + 0.1, xlr_m_dach + xlr_luft),
  [["B", xlr_m[0] - 6.0, xlr_m[0] + 6.0, xlr_m[1] + xlr_m_tief + xlr_luft, xlr_m[1] + xlr_m_tief + xlr_luft + xlr_platte, xlr_anschlag]],
  // USB-C: eine Rippe, oberhalb des Ausschnitts an der Wand angebunden (im Ausschnitt schneidet dieser sie bis x = 0,4 frei)
  rippen("L", 48.26, [0], halter_wand, 6.2, 3.26 + halter_luft),
  // Klinke: Rippe auf dem Buchsenkoerper, oberhalb von 7 mm an der Wand angebunden
  rippen("L", 62.23, [0], 2.4, 8.4, 5.0 + halter_luft),
  rippen("L", 62.23, [0], halter_wand, 8.4, 7.0));

// Platine V2.3: die USB-C-Rippe sitzt direkt hinter der Wand (der Stecker bleibt draussen), Oberkante der Buchse 3,31 mm
halter_v21 = [for (i = [0 : len(halter) - 1]) i == 4 ? rippen("L", 48.26, [0], halter_wand, 6.2, 3.31 + halter_luft)[0] : halter[i]];
// Mulde aussen um das Klinkenloch: nur fuer die Platinen V2.1 .. V2.3 (PJ-320A, Kragen 2,0 mm: er endete 0,6 mm in der Wand).
// Ab V2.4 sitzt die PJ-3200 mit 3,0 mm langem Kragen, der genau mit der Wandaussenseite abschliesst -> Tiefe 0 = keine Mulde.
// [Durchmesser, Tiefe]; fuer V2.1 .. V2.3 waere es [9.5, 0.6].
mulde = [9.5, 0.0];
module mulde_klinke() {
  if (mulde[1] > 0) translate([-c - t - 0.01, klinke_v21[0], z_pcb_top + klinke_v21[2]]) rotate([0, 90, 0]) cylinder(d = mulde[0], h = mulde[1] + 0.01, $fn = 96);
}
module boden_v21() { difference() { base(tabs, mauern_v21); mulde_klinke(); } }

holes = [
  [20.2, 57.15, 2.6], [31.35, 40.85, 2.0], [31.35, 43.25, 2.0],  // LEDs PWR / S1 / S2
  [68.07, 5.08, 4.6], [73.15, 5.08, 4.6], [78.23, 5.08, 4.6],    // Schrauben Relaisklemme
  [39.37, 75.7, 5.4],                                             // Taster (Stoessel)
];

// ---- Platine V2.0: dritte IR-LED LED7 (TSAL6400) STEHT und strahlt nach oben durch den Deckel ----
// Datenblatt TSAL6400: Koerper 5,0 mm, Kragen 5,8 mm, Gehaeuse 8,7 mm hoch, Gesamtlaenge 35,1 mm -> Beinchen 26,4 mm.
// Die LED sitzt auf einer gedruckten Abstandshuelse: Kragen liegt oben auf, die Kuppe endet 0,8 mm unter der
// Deckelaussenflaeche (Schraege im Loch gibt den Strahl frei). Beinchenbedarf: 21,5 + 1,6 Platine + 1 = 24,1 mm.
led7      = [50.8, 78.7];   // Mitte laut Layout V2.0 (2000 / 3100 mil)
led7_h    = 21.5;           // Laenge der Huelse = Hoehe des LED-Kragens ueber der Platine
led7_loch = 5.6;            // Loch im Deckel: LED-Koerper 5,0 mm + Luft

module deckel(v2 = false) {
  hood(H, openings, v2 ? concat(holes, [[led7[0], led7[1], led7_loch]]) : holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 30, 88, 4, 22], ["B", 84, 91, 2, 10]],
       label = [], kerben = kerben, halter = halter)   /* ohne Beschriftung (Wunsch 21.11.2026) */ {
    union() {}                                  // keine Anbauten
    // V2.0: 45-Grad-Schraege aussen am LED7-Loch (1 mm tief), damit der Deckel den Strahl nicht beschneidet
    if (v2) translate([led7[0], led7[1], z_pcb_top + H + top_t - 1.0]) cylinder(d1 = led7_loch, d2 = led7_loch + 2.2, h = 1.1);
  }
}

// ---- Platine V2.1 (21.11.2026): IR-Empfaenger U5 sitzt oben links ueber dem 433-MHz-Modul (Mitte 720 mil = 18,3 mm) ----
// Die vier IR-LEDs liegen in einer Reihe von 29,5 bis 58,0 mm - das bisherige Wandfenster passt unveraendert.
tsop_v21     = [14.3, 22.3];                                              // Wandfenster fuer den Empfaenger (Koerper 6 mm + je 1 mm Luft)
// 22.11.2026 abends: statt des grossen Wandfensters bekommt jede liegende IR-LED ihr eigenes Loch, je zur Haelfte in Boden
// und Haube: unten eine Wiege in der Bodenmauer, oben ein nach unten offener Schlitz mit Rundbogen (die Haube wird von
// oben ueber die eingeloeteten LEDs gesetzt). Lage laut Layout V2.1: LED7, LED2, LED3, LED4 bei x = 33,02 / 40,13 / 47,24 / 54,36 mm.
// Eine liegende 5-mm-LED liegt mit ihrem Kragen (5,8 mm) auf der Platine auf -> Achse mindestens 2,9 mm ueber der Platine.
led_v21   = [33.02, 40.13, 47.24, 54.36];
led_d     = 6.0;    // Loch: Koerper 5,0 mm + 0,5 mm Luft rundum; zwischen zwei Loechern bleibt ein 1,1 mm breiter Steg
led_achse = 3.1;    // Lochmitte ueber der Platine (LED-Achse 2,9 bis 3,5 mm) -> Wiege beginnt 0,1 mm ueber der Platinenoberseite
function ohne_fenster(liste) = [for (i = [0 : len(liste) - 1]) if (i != 5) liste[i]];   // Eintrag 5 = grosses IR-Fenster / seine Mauer
openings_v21 = concat(ohne_fenster(oeffnungen(klinke_v25, usb_v23, sma868_v25, sma433_v25)), [for (x = led_v21) ["T", x, led_d, led_achse, "round"]], [["T", tsop_v21[0], tsop_v21[1], 8.0]]);
mauern_v21   = concat(ohne_fenster(mauern_f(klinke_v25, usb_v23, sma868_v25, sma433_v25, true)), [for (x = led_v21) ["T", x - led_d / 2, x + led_d / 2, led_achse, ["rund", x, led_d, led_achse]]],
                      [["T", tsop_v21[0], tsop_v21[1], wand_bis]]);

module deckel_v21() {
  hood(H, openings_v21, holes,
       lid_slots = [[14, 29.5, 36, 39], [20, 44, 30, 52]],
       wall_slots = [["T", 3, 25, 10, 24], ["T", 60, 91, 10, 24], ["R", 30, 88, 4, 22], ["B", 84, 91, 2, 10]],
       label = [], kerben = kerben, halter = halter_v21) {
    union() {}                                  // keine Anbauten
    mulde_klinke();                             // Senkung um die Klinke (nur V2.1 .. V2.3, siehe mulde)
  }
}

// Abstandshuelse fuer LED7 (V2.0): steht auf der Platine um die beiden Beinchen, die LED liegt mit dem Kragen oben auf.
// Unten 1,2 mm weiter ausgenommen (Platz fuer Loetzinn auf der Oberseite). Stehend drucken.
module led_huelse() {
  difference() {
    cylinder(d = 6.6, h = led7_h, $fn = 64);
    translate([0, 0, -0.1]) cylinder(d = 4.0, h = led7_h + 0.2, $fn = 48);
    translate([0, 0, -0.01]) cylinder(d = 4.8, h = 1.2, $fn = 48);
  }
}

// Taster-Stoessel: liegt auf SW1 (1,5 mm hoch), schaut 1,5 mm aus dem Deckel
module stoessel() {
  L = H + top_t - 1.5 + 1.5;
  cylinder(d = 5.0, h = L);
  translate([0, 0, L - 1.5 - top_t - 1.5 - 0.3]) cylinder(d = 9, h = 1.5);
}

if (teil == "boden")       base(tabs, mauern);
if (teil == "deckel")      druck_lage(H) deckel();
if (teil == "deckel_v2")   druck_lage(H) deckel(true);
if (teil == "led_huelse")  led_huelse();
if (teil == "boden_v21")   boden_v21();
if (teil == "deckel_v21")  druck_lage(H) deckel_v21();
if (teil == "einbau_deckel_v21") deckel_v21();
if (teil == "pruef_v21")   intersection() { boden_v21(); deckel_v21(); }
if (teil == "ansicht_v21") { color([0.30, 0.45, 0.70]) boden_v21(); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel_v21(); }
if (teil == "ansicht_v21_offen") { color([0.30, 0.45, 0.70]) boden_v21(); color("SeaGreen") platine_(); }
if (teil == "stoessel")    stoessel();
if (teil == "lichtleiter") light_pipe(H + top_t - 1.1);
if (teil == "stopfen")     stopfen_druck(stopfen_m, stopfen_h);
if (teil == "alles") { base(tabs, mauern); %deckel(); color("orange") stopfen(stopfen_m, stopfen_h); }
// --- nur fuer Vorschau und Pruefung ---
if (teil == "einbau_deckel")  deckel();
if (teil == "einbau_deckel_v2") deckel(true);
if (teil == "einbau_led7")    translate([led7[0], led7[1], z_pcb_top]) { led_huelse(); translate([0, 0, led7_h]) { cylinder(d = 5.8, h = 1.0); cylinder(d = 5.0, h = 8.7 - 2.49); translate([0, 0, 8.7 - 2.49]) sphere(r = 2.49, $fn = 48); } }
if (teil == "pruef_led7")     intersection() { deckel(true); translate([led7[0], led7[1], z_pcb_top]) { led_huelse(); translate([0, 0, led7_h]) { cylinder(d = 5.8, h = 1.0); cylinder(d = 5.0, h = 8.7 - 2.49); translate([0, 0, 8.7 - 2.49]) sphere(r = 2.49, $fn = 48); } } }
if (teil == "einbau_stopfen") stopfen(stopfen_m, stopfen_h);
if (teil == "platine")        translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R);
if (teil == "pruef_boden_deckel")  intersection() { base(tabs, mauern); deckel(); }
if (teil == "pruef_stopfen")       intersection() { stopfen(stopfen_m, stopfen_h); union() { base(tabs, mauern); deckel(); translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); } }
if (teil == "pruef_boden_platine") intersection() { base(tabs, mauern); translate([0, 0, z_pcb_bot + 0.01]) linear_extrude(pcb_t + 30) rsq(0, 0, B, B, R); }
module platine_() { translate([0, 0, z_pcb_bot]) linear_extrude(pcb_t) rsq(0, 0, B, B, R); }
// Huellkoerper der Steckverbinder nach Massblatt (Nennmass) - nur zur Pruefung und fuer die Vorschau
module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }
module xlr_f_() {      // NC3FAH1 (DMX OUT)
  translate([xlr_f[0], 0, z_pcb_top + 12.5]) rotate([-90, 0, 0]) {
    translate([0, 0, xlr_f[1] - 2.7]) cylinder(d = 21.8, h = 2.71, $fn = 96);             // Nase vor dem Flansch
    translate([0, 0, xlr_f[1]]) cylinder(d = 21.9, h = 17.5, $fn = 96);                   // runder Koerper
    intersection() {                                                                       // gewoelbtes Dach bis zur Rueckseite
      translate([0, 0, xlr_f[1] + 3.9]) cylinder(r = 12.4, h = xlr_f_tief - 3.9, $fn = 120);
      translate([-6.2, -13, 0]) cube([12.4, 13 - 6.0, 60]);
    }
  }
  q_(xlr_f[0] - 12.5, xlr_f[0] + 12.8, xlr_f[1], xlr_f[1] + 4.5, 0, 12.5 + 10.9);         // Flansch (ohne die beiden Ohren)
  q_(xlr_f[0] - 5.0, xlr_f[0] + 5.0, xlr_f[1] - 6.8, xlr_f[1] - 6.1, 22.6, 29.1);         // PUSH-Hebel: Lasche vor der Buchse
  q_(xlr_f[0] - 5.0, xlr_f[0] + 5.0, xlr_f[1] - 6.8, xlr_f[1], 22.4, 23.3);               //             Arm bis zum Flansch
}
module xlr_m_() {      // NC3MAAH (DMX IN)
  translate([xlr_m[0], 0, z_pcb_top + 12.5]) rotate([-90, 0, 0]) translate([0, 0, xlr_m[1] - 2.7]) cylinder(d = 22.0, h = 2.7 + xlr_m_tief, $fn = 96);
  q_(xlr_m[0] - 3.43, xlr_m[0] + 3.43, xlr_m[1] + 6.25, xlr_m[1] + xlr_m_tief, 12.5, xlr_m_dach);   // Block oben
  q_(xlr_m[0] - 8.0, xlr_m[0] + 8.0, xlr_m[1] + xlr_m_tief, xlr_m[1] + 18.5, 6.4, 14.6);            // Kontakttraeger und Stifte
  q_(xlr_m[0] - 12.8, xlr_m[0] + 12.5, xlr_m[1], xlr_m[1] + 6.25, 0, 12.5 + 10.9);                  // Flansch (ohne die beiden Ohren)
}
module stecker_(v21 = false) {
  xlr_f_(); xlr_m_();
  if (v21) q_(-2.80, 7.20, 48.26 - 4.47, 48.26 + 4.47, 0.05, 3.31);                       // USB-C J1, Platine V2.3 (10 mm lang, buendig)
  else     q_(-0.65, 6.70, 48.26 - 4.47, 48.26 + 4.47, 0, 3.26);                          // USB-C J1 bis V2.2
  // Klinke J7: V1.x PJ-320A (Koerper 12,2 x 6,2, Kragen 2,0 mm); Platine V2.4 PJ-3200 (Koerper 11,0 x 6,0, Kragen 3,0 mm, Spitze bei x = -2,80)
  kx = v21 ? 0.20 : 1.82;  kl = v21 ? 11.0 : 12.2;  kb = v21 ? 3.0 : 3.1;  kk = v21 ? 3.0 : 2.0;
  q_(kx, kx + kl, 62.23 - kb, 62.23 + kb, 0, 5.0);                                        // Koerper
  translate([kx - kk, 62.23, z_pcb_top + 2.5]) rotate([0, 90, 0]) cylinder(d = 5.0, h = kk + 0.01, $fn = 48);   // Kragen
  if (v21) for (s = [sma868_v25, sma433_v25]) {                                           // Antennenbuchsen J6 / J5, Platine V2.5
    q_(8.13 - 3.1, 8.13 + 3.1, s[0] - 3.1, s[0] + 3.1, 0, 9.6);                           //   Sockel und Wuerfel (Oberkante 9,6 mm gemessen)
    translate([8.13 - 3.0 - 17.0, s[0], z_pcb_top + s[2]]) rotate([0, 90, 0]) cylinder(d = 6.35, h = 17.0, $fn = 48);   //   Gewindeteil 17 mm
  }
  q_(65.41, 80.90, 0.90, 9.26, 0, 10.2);                                                  // Relaisklemme J8
  q_(14.0, 21.5, 26.5, 38.8, 0, 10.5);                                                    // Wandler U6 hinter DMX OUT
}
if (teil == "pruef_stecker")     intersection() { union() { base(tabs, mauern); deckel(); } stecker_(false); }
if (teil == "pruef_stecker_v21") intersection() { union() { boden_v21(); deckel_v21(); } stecker_(true); }
if (teil == "ansicht_stecker")     { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("Gold") stecker_(false); }
if (teil == "einbau_stecker")      stecker_(false);
if (teil == "einbau_stecker_v21")  stecker_(true);
if (teil == "ansicht")       { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
if (teil == "ansicht_ohne")  { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color([0.72, 0.73, 0.76]) deckel(); }
if (teil == "ansicht_offen") { color([0.30, 0.45, 0.70]) base(tabs, mauern); color("SeaGreen") platine_(); color("DarkOrange") stopfen(stopfen_m, stopfen_h); }
