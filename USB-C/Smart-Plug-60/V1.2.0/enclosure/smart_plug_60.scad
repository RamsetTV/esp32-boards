// Enclosure USB-C Smart Plug 60, board 54 x 16 x 1.0 mm. part = "base" | "lid" | "all" | "lid_pos" | "check"
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>
part = "all";
heatsink = false;
BX = 54; BY = 16;
H_in = 3.6;                       // inner height above the board
j1_y = 6.0; j1_top = 3.17;        // receptacle CX90B2-24P: centre line, height
j1_face = -0.5; j1_zc = 1.59;       // receptacle: x of the face, height of its centre above the board
lip_x = 0.7;                      // rear face of the lip of the lid behind the end wall
j2_y = 6.0; plug = "XUNPU";       // plug TYPE-C-978-WFRP24
ant_x = 40.95; ant_yb = 4.8;      // module centre line, inner module edge
led = [39.5, 1.0];
tp = [35.0, 13.8];                // programming pads on the bottom side, pitch 2.54: GND 3V3 EN IO9 RX TX
rails = [[-0.3, -0.3, 54.3, 0.85], [-0.3, 15.2, 54.3, 16.3], [18, 4.6, 20, 7.6], [31, 5, 32, 11]];
pockets = [[38.8, 0.9, 53.9, 2.6], [38.8, 9.4, 53.9, 11.1]];   // channels for the shell tabs of the plug
pins = [[9.2, 5.0, 1.5], [14.0, 4.6, 1.5], [24.9, 0.8, 1.5], [32.9, 3.5, 1.5], [49.5, 4.8, 2.0], [51.4, 14.5, 2.0], [14.1, 15.9, 1.8]];
snaps = [[0, 9], [0, 46], [1, 8]];
nail_x = 27;
vents = [[11.5, 5.5, 26.6, 12.0]];
labels = [["PLUG 60", 41, 13.5, 3.2], ["MAX 20V 3A", 41, 8.0, 3.0]];
include <smart_plug_lib.scad>
out(part);
