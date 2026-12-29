// Enclosure USB-C Guard 60 ECO, board 74 x 18 x 1.0 mm. part = "base" | "lid" | "all" | "lid_pos" | "check"
include <gehaeuse_lib.scad>
part = "all";
heatsink = false;
BX = 74; BY = 18;
H_in = 3.7;
j1_y = 5.2; j1_top = 3.31;        // receptacle GCT USB4105-GF-A-120
j1_face = 0; j1_zc = 1.73;       // receptacle: x of the face, height of its centre above the board
j2_y = 5.2; plug = "XUNPU";
ant_x = 42.0; ant_yb = 6.8;
led = [49.6, 12.6];
tp = [51.2, 15.6];
rails = [[-0.3, -0.3, 74.3, 0.85], [-0.3, 16.9, 74.3, 18.3], [18, 9, 20, 13], [30, 8, 31, 14], [52, 6, 54, 12]];
pockets = [[0.6, 0.0, 3.6, 1.7], [5.0, 0.0, 8.6, 1.7], [58.8, 0.1, 73.9, 1.8], [58.8, 8.6, 73.9, 10.3]];
pins = [[6, 16, 2], [19.4, 16.8, 2], [11, 4.5, 2], [30, 8, 2], [42, 3.7, 2], [58, 2, 2], [69.5, 4.3, 1.8], [73, 12.1, 1.8]];
snaps = [[0, 11], [0, 37], [0, 63], [1, 11], [1, 63]];
nail_x = 24;
vents = [[13.5, 7.0, 28.6, 13.0], [54, 7.5, 66.1, 13.0]];
labels = [["GUARD 60 ECO", 40, 15.6, 3.2], ["MAX 20V 3A", 41, 8.0, 3.0]];
include <guard_lib.scad>
out(part);
