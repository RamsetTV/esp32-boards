// Enclosure USB-C Guard 100, board 80 x 30 x 1.0 mm with heat sink. part = "base" | "lid" | "clip" | "all" | "lid_pos" | "clips_pos" | "check"
include <gehaeuse_lib.scad>
part = "all";
heatsink = true;
BX = 80; BY = 30;
H_in = 3.6;
j1_y = 15; j1_top = 3.17;         // receptacle CX90B2-24P
j2_y = 15; plug = "XUNPU";
ant_x = 50.5; ant_yb = 18.795;
led = [61.5, 22.6];
tp = [60.2, 28.4];                // programming pads on the top side, reached through the lid
rails = [[-0.3, 28.4, 80.3, 30.3]];
pockets = [];
pins = [[4, 4, 2.5], [4, 21.8, 2], [23.5, 2.5, 2.5], [25, 13.5, 2.5], [29.3, 5, 2.2], [48.8, 4, 2.2], [53, 12.5, 2.5], [27, 20, 2], [66, 14.5, 2.5], [64, 5, 2.5], [77.5, 4, 2.5], [77.5, 26, 2.5], [28.5, 28.7, 1.8]];
snaps = [[0, 16], [0, 45], [0, 65], [1, 15], [1, 67]];
clips = [7, 26, 76];
nail_x = 55;
vents = [[8.5, 8.5, 20.6, 22.0], [32, 6.5, 47.1, 14.0], [69, 6.5, 75.1, 24.0]];
labels = [["GUARD 100", 45.0, 26.5, 3.2], ["MAX 20V", 46.5, 20.5, 3.0]];
include <guard_lib.scad>
out(part);
