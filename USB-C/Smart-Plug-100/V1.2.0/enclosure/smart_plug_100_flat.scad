// Flat enclosure USB-C Smart Plug 100, board 80 x 30 x 1.0 mm. part = "tray" | "plate" | "grille" | "lid"; with _pos in assembly position
include <gehaeuse_lib.scad>
include <rahmen_lib.scad>
part = "all"; fan_bay = true; sink_hs = 10;
heatsink = true;
BX = 80; BY = 30;
H_in = 3.6;
j1_y = 15; j1_top = 3.17;         // receptacle CX90B2-24P
j1_face = -0.5; j1_zc = 1.59;       // receptacle: x of the face, height of its centre above the board
lip_x = 0.7;                      // rear face of the lip of the lid behind the end wall
j2_y = 15; plug = "XUNPU";
ant_x = 50.5; ant_yb = 18.795;
led = [61.5, 22.6];
tp = [60.2, 28.4];                // programming pads on the top side, reached through the lid
rails = [[-0.3, 28.4, 80.3, 30.3], [-0.3, -0.3, 80.3, 0.75], [15.3, 0.5, 16.3, 9.3], [31.4, 0.5, 32.3, 9.3], [47.5, 0.5, 48.5, 9.3], [63.7, 0.5, 64.7, 9.3]];
pockets = [[0.3, 9.4, 8.7, 11.5], [0.3, 18.5, 8.7, 20.2], [65.0, 9.4, 79.9, 11.6], [65.0, 18.4, 79.9, 20.1]];   // channels for the shell tabs of receptacle and plug
pockets_deep = [[76.9, 9.9, 79.5, 11.3], [76.9, 18.7, 79.5, 20.1]];   // below the tabs of the plug J2
pins = [[4, 4, 2.5], [4, 21.8, 2], [23.5, 2.5, 2.5], [25, 13.5, 2.5], [29.3, 5, 2.2], [48.8, 4, 2.2], [53, 12.5, 2.5], [27, 20, 2], [66, 14.5, 2.5], [64, 5, 2.5], [77.5, 4, 2.5], [77.5, 21.7, 2], [28.5, 28.7, 1.8]];
snaps = [[0, 16], [0, 45], [0, 65], [1, 15], [1, 67]];
arms = [];
nail_x = 55;
vents = [[8.5, 8.5, 20.6, 22.0], [32, 6.5, 47.1, 14.0], [69, 6.5, 75.1, 24.0]];
labels = [["SMART PLUG 100", 38.5, 25.0, 3.2], ["MAX 20V", 38.5, 19.0, 3.0]];
include <smart_plug_lib.scad>
include <smart_plug_flat_lib.scad>
out_flat(part);
