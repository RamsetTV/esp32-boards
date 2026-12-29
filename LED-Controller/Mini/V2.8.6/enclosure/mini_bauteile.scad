// Body model of all components of the LED-Controller Mini V2.8.1 - for collision checks and previews only, not printed.
// Based on the body model of V2.8; changed for V2.8.1 according to the change plan (no V2.8.1 export yet): J1 DG636-7.62-02P
// instead of KF128-7.5-2P, SW3 removed, SW2 1.5 mm to the left, D7 / D8 / C1 moved, C120 new.
// Generated from the manufacturing data of V2.8 (Gerber, BOM, placement file) and the 3D part bodies used for
// the 3D views of the board (KiCad models or simple bodies from the datasheets), see the enclosure README.
// Board coordinates in mm, origin bottom left. All components are on the top side.
// SMD parts: bounding box of the part body + 0.1 mm per side, height = body height + 0.15 mm or the maximum height of the
//   package, whichever is larger. Through-hole parts: bounding box of the part body; connectors, plugs and modules in addition
//   as envelope bodies from the datasheet dimensions (module components_envelopes). Pin ends with solder: the exposed pad
//   (solder mask opening on the bottom side) of each component hole, 2.5 mm below the board.
// Requires gehaeuse_lib.scad (z_pcb_top, z_pcb_bot) to be included before this file.

module q_(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z_pcb_top + z0]) cube([x1 - x0, y1 - y0, z1 - z0]); }

// Input terminal block J1 DEGSON DG636-7.62-02P (V2.8.1): stepped body from the side view of the DEGSON drawing
// (slices of 0.25 mm, front / rear face set back by the smallest measured value of the slice less 0.1 mm), 15.82 mm wide,
// front (wire entry) 7.91 mm in front of the pin row = 1.255 mm beyond the board edge, rear face 4.59 mm behind it, 21.5 mm high;
// screw heads d 5.2 up to 21.57 mm, 1.2 mm in front of the pin row.
module j1_dg636() {
  q_(38.572, 54.392, -1.255, 11.245, 0.00, 11.25);   // J1 DG636 slice (front set back 0.00, rear 0.00)
  q_(38.572, 54.392, -1.255, 9.315, 11.25, 11.50);   // J1 DG636 slice (front set back 0.00, rear 1.93)
  q_(38.572, 54.392, -1.255, 9.285, 11.50, 11.75);   // J1 DG636 slice (front set back 0.00, rear 1.96)
  q_(38.572, 54.392, -1.195, 9.265, 11.75, 12.00);   // J1 DG636 slice (front set back 0.06, rear 1.98)
  q_(38.572, 54.392, -0.895, 9.235, 12.00, 12.25);   // J1 DG636 slice (front set back 0.36, rear 2.01)
  q_(38.572, 54.392, -0.755, 9.215, 12.25, 12.50);   // J1 DG636 slice (front set back 0.50, rear 2.03)
  q_(38.572, 54.392, -0.635, 9.185, 12.50, 12.75);   // J1 DG636 slice (front set back 0.62, rear 2.06)
  q_(38.572, 54.392, -0.485, 9.175, 12.75, 13.00);   // J1 DG636 slice (front set back 0.77, rear 2.07)
  q_(38.572, 54.392, -0.365, 9.145, 13.00, 13.25);   // J1 DG636 slice (front set back 0.89, rear 2.10)
  q_(38.572, 54.392, -0.225, 9.125, 13.25, 13.50);   // J1 DG636 slice (front set back 1.03, rear 2.12)
  q_(38.572, 54.392, -0.095, 9.095, 13.50, 13.75);   // J1 DG636 slice (front set back 1.16, rear 2.15)
  q_(38.572, 54.392, 0.035, 9.075, 13.75, 14.00);   // J1 DG636 slice (front set back 1.29, rear 2.17)
  q_(38.572, 54.392, 0.175, 9.045, 14.00, 14.25);   // J1 DG636 slice (front set back 1.43, rear 2.20)
  q_(38.572, 54.392, 0.295, 9.035, 14.25, 14.50);   // J1 DG636 slice (front set back 1.55, rear 2.21)
  q_(38.572, 54.392, 0.445, 8.995, 14.50, 14.75);   // J1 DG636 slice (front set back 1.70, rear 2.25)
  q_(38.572, 54.392, 0.565, 8.985, 14.75, 15.00);   // J1 DG636 slice (front set back 1.82, rear 2.26)
  q_(38.572, 54.392, 0.705, 8.955, 15.00, 15.25);   // J1 DG636 slice (front set back 1.96, rear 2.29)
  q_(38.572, 54.392, 0.835, 8.935, 15.25, 15.50);   // J1 DG636 slice (front set back 2.09, rear 2.31)
  q_(38.572, 54.392, 0.975, 8.905, 15.50, 15.75);   // J1 DG636 slice (front set back 2.23, rear 2.34)
  q_(38.572, 54.392, 1.105, 8.885, 15.75, 16.00);   // J1 DG636 slice (front set back 2.36, rear 2.36)
  q_(38.572, 54.392, 1.225, 8.855, 16.00, 16.25);   // J1 DG636 slice (front set back 2.48, rear 2.39)
  q_(38.572, 54.392, 1.365, 8.825, 16.25, 16.50);   // J1 DG636 slice (front set back 2.62, rear 2.42)
  q_(38.572, 54.392, 1.495, 8.805, 16.50, 16.75);   // J1 DG636 slice (front set back 2.75, rear 2.44)
  q_(38.572, 54.392, 1.635, 8.775, 16.75, 17.00);   // J1 DG636 slice (front set back 2.89, rear 2.47)
  q_(38.572, 54.392, 1.815, 8.685, 17.00, 17.75);   // J1 DG636 slice (front set back 3.07, rear 2.56)
  q_(38.572, 54.392, 1.825, 8.665, 17.75, 18.50);   // J1 DG636 slice (front set back 3.08, rear 2.58)
  q_(38.572, 54.392, 1.845, 8.655, 18.50, 19.00);   // J1 DG636 slice (front set back 3.10, rear 2.59)
  q_(38.572, 54.392, 1.855, 8.635, 19.00, 19.75);   // J1 DG636 slice (front set back 3.11, rear 2.61)
  q_(38.572, 54.392, 1.875, 8.625, 19.75, 20.50);   // J1 DG636 slice (front set back 3.13, rear 2.62)
  q_(38.572, 54.392, 1.895, 8.605, 20.50, 21.25);   // J1 DG636 slice (front set back 3.15, rear 2.64)
  q_(38.572, 54.392, 1.965, 8.545, 21.25, 21.50);   // J1 DG636 slice (front set back 3.22, rear 2.70)
  q_(40.072, 45.272, 2.855, 8.055, 21.50, 21.57);   // J1 DG636 screw head
  q_(47.692, 52.892, 2.855, 8.055, 21.50, 21.57);   // J1 DG636 screw head
}

module components_smd() {
  q_(50.555, 51.553, 17.134, 18.934, 0, 0.95);   // C1 C0603 (model 0.80) (V2.8.1 plan position)
  q_(50.555, 51.553, 14.137, 15.937, 0, 0.95);   // C2 C0603 (model 0.80)
  q_(73.288, 74.286, 23.865, 25.665, 0, 0.95);   // C3 C0603 (model 0.80)
  q_(71.561, 72.559, 20.309, 22.109, 0, 0.95);   // C4 C0603 (model 0.80)
  q_(66.664, 68.464, 50.555, 51.553, 0, 0.95);   // C5 C0603 (model 0.80)
  q_(90.941, 91.939, 9.768, 11.568, 0, 0.95);   // C6 C0603 (model 0.80)
  q_(62.277, 64.077, 39.625, 40.623, 0, 0.95);   // C7 C0603 (model 0.80)
  q_(7.957, 18.459, 23.619, 35.817, 0, 10.70);   // C8 CAP-SMD_BD10.0-L10.3-W10.3-LS11.3-FD (model 10.00)
  q_(19.641, 30.143, 23.619, 35.817, 0, 10.70);   // C9 CAP-SMD_BD10.0-L10.3-W10.3-LS11.3-FD (model 10.00)
  q_(30.850, 32.650, 26.240, 29.640, 0, 1.80);   // C10 C1206 (model 1.60)
  q_(33.390, 35.190, 26.240, 29.640, 0, 1.80);   // C11 C1206 (model 1.60)
  q_(12.016, 15.416, 54.213, 56.913, 0, 2.70);   // C32 C1210 (model 2.50)
  q_(8.112, 10.812, 54.561, 57.961, 0, 2.70);   // C33 C1210 (model 2.50)
  q_(12.359, 14.159, 52.676, 53.674, 0, 0.95);   // C34 C0603 (model 0.80)
  q_(10.987, 12.787, 43.143, 44.141, 0, 0.95);   // C35 C0603 (model 0.80)
  q_(13.578, 15.378, 43.143, 44.141, 0, 0.95);   // C36 C0603 (model 0.80)
  q_(6.387, 7.837, 37.507, 39.709, 0, 1.45);   // C37 C0805 (model 1.25)
  q_(8.254, 9.704, 37.507, 39.709, 0, 1.45);   // C38 C0805 (model 1.25)
  q_(75.729, 77.179, 26.839, 29.041, 0, 1.45);   // C39 C0805 (model 1.25)
  q_(78.241, 79.239, 27.040, 28.840, 0, 0.95);   // C40 C0603 (model 0.80)
  q_(90.941, 91.939, 27.040, 28.840, 0, 0.95);   // C44 C0603 (model 0.80)
  q_(71.637, 72.635, 48.630, 50.430, 0, 0.95);   // C45 C0603 (model 0.80)
  q_(71.637, 72.635, 45.074, 46.874, 0, 0.95);   // C46 C0603 (model 0.80)
  q_(45.602, 46.600, 41.264, 43.064, 0, 0.95);   // C47 C0603 (model 0.80)
  q_(32.120, 33.920, 46.237, 47.235, 0, 0.95);   // C48 C0603 (model 0.80)
  q_(29.580, 31.380, 53.603, 54.601, 0, 0.95);   // C49 C0603 (model 0.80)
  q_(37.200, 39.000, 35.061, 36.059, 0, 0.95);   // C50 C0603 (model 0.80)
  q_(54.980, 56.780, 50.301, 51.299, 0, 0.95);   // C51 C0603 (model 0.80)
  q_(40.039, 41.037, 36.692, 38.492, 0, 0.95);   // C52 C0603 (model 0.80)
  q_(44.312, 46.112, 35.467, 36.465, 0, 0.95);   // C53 C0603 (model 0.80)
  q_(37.296, 38.294, 37.048, 38.848, 0, 0.95);   // C54 C0603 (model 0.80)
  q_(44.668, 46.468, 38.211, 39.209, 0, 0.95);   // C55 C0603 (model 0.80)
  q_(44.566, 46.366, 39.887, 40.885, 0, 0.95);   // C56 C0603 (model 0.80)
  q_(81.449, 83.651, 30.415, 31.865, 0, 1.45);   // C63 C0805 (model 1.25)
  q_(85.889, 87.339, 22.394, 24.596, 0, 1.45);   // C66 C0805 (model 1.25)
  q_(88.429, 89.879, 26.839, 29.041, 0, 1.45);   // C67 C0805 (model 1.25)
  q_(83.682, 85.482, 19.694, 20.692, 0, 0.95);   // C68 C0603 (model 0.80)
  q_(81.523, 83.323, 25.993, 26.991, 0, 0.95);   // C70 C0603 (model 0.80)
  q_(28.871, 31.073, 46.265, 47.715, 0, 1.45);   // C71 C0805 (model 1.25)
  q_(86.120, 87.920, 27.314, 28.312, 0, 0.95);   // C72 C0603 (model 0.80)
  q_(89.196, 91.398, 15.150, 16.600, 0, 1.45);   // C73 C0805 (model 1.25)
  q_(76.999, 78.449, 20.108, 22.310, 0, 1.45);   // C74 C0805 (model 1.25)
  q_(37.258, 39.958, 15.836, 17.286, 0, 1.26);   // D1 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(70.786, 73.486, 14.515, 15.965, 0, 1.26);   // D2 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(51.780, 59.981, 18.541, 24.639, 0, 2.70);   // D3 SMC_L6.9-W5.9-LS7.9-RD (model 2.31)
  q_(79.280, 83.280, 16.880, 18.680, 0, 1.41);   // D4 SOD-123_L2.7-W1.6-LS3.7-RD-1 (model 1.26)
  q_(41.236, 42.686, 44.370, 47.070, 0, 1.26);   // D5 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(51.990, 54.690, 33.819, 35.269, 0, 1.26);   // D6 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(10.715, 13.415, 10.248, 11.698, 0, 1.26);   // D7 SOD-323_L1.8-W1.3-LS2.5-BI (model 1.11) (V2.8.1 plan position)
  q_(27.225, 29.925, 10.248, 11.698, 0, 1.26);   // D8 SOD-323_L1.8-W1.3-LS2.5-BI (model 1.11) (V2.8.1 plan position)
  q_(3.305, 4.755, 19.351, 22.051, 0, 1.26);   // D9 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(19.815, 21.265, 19.351, 22.051, 0, 1.26);   // D10 SOD-323_L1.8-W1.3-LS2.5-RD (model 1.11)
  q_(85.630, 89.630, 16.880, 18.680, 0, 1.41);   // D12 SOD-123_L2.7-W1.6-LS3.7-RD-1 (model 1.26)
  q_(38.617, 39.615, 37.048, 38.848, 0, 0.95);   // F5 F0603 (model 0.45)
  q_(44.668, 46.468, 36.890, 37.888, 0, 0.95);   // F6 F0603 (model 0.45)
  q_(3.593, 5.043, 49.699, 51.901, 0, 1.45);   // FB2 L0805 (model 1.25)
  q_(10.215, 15.897, 36.869, 42.749, 0, 5.25);   // L2 IND-SMD_L5.5-W5.3 (model 5.10)
  q_(80.949, 85.167, 21.244, 25.442, 0, 3.20);   // L4 IND-SMD_L4.0-W4.0_FNR40XXS (model 3.00)
  q_(41.012, 46.364, 12.877, 19.229, 0, 1.20);   // Q1 PG-TDSON-8_L5.0-W6.0-P1.27-LS6.2-BL-EP (model 1.03)
  q_(62.275, 68.027, 19.664, 25.040, 0, 1.20);   // Q2 PDFN-8_L5.6-W5.2-P1.27-LS6.1-BL (model 0.96)
  q_(43.354, 46.054, 52.247, 55.449, 0, 1.45);   // Q11 SOT-23-3_L2.9-W1.3-P1.90-LS2.4-BR (model 1.20)
  q_(37.515, 40.717, 47.545, 50.245, 0, 1.45);   // Q12 SOT-23_L2.9-W1.3-P1.90-LS2.4-BR (model 1.20)
  q_(55.165, 57.865, 35.788, 38.990, 0, 1.45);   // Q13 SOT-23_L2.9-W1.3-P1.90-LS2.4-BR (model 1.20)
  q_(41.393, 43.595, 37.713, 40.011, 0, 1.25);   // Q14 SC-70-6_L2.2-W1.3-P0.65-LS2.2-BR (model 1.10)
  q_(45.333, 47.631, 32.910, 35.112, 0, 1.25);   // Q15 SC-70-6_L2.2-W1.3-P0.65-LS2.2-BR (model 1.10)
  q_(37.708, 39.508, 18.348, 19.346, 0, 0.95);   // R1 R0603 (model 0.45)
  q_(71.236, 73.036, 16.773, 17.771, 0, 0.95);   // R2 R0603 (model 0.45)
  q_(77.733, 78.731, 12.308, 14.108, 0, 0.95);   // R3 R0603 (model 0.45)
  q_(86.369, 87.367, 12.308, 14.108, 0, 0.95);   // R4 R0603 (model 0.45)
  q_(66.664, 68.464, 52.333, 53.331, 0, 0.95);   // R5 R0603 (model 0.45)
  q_(31.919, 34.121, 35.674, 37.072, 0, 0.60);   // R7 R0805 (model 0.45)
  q_(8.269, 10.069, 44.141, 45.139, 0, 0.95);   // R24 R0603 (model 0.45)
  q_(8.219, 10.019, 45.285, 46.283, 0, 0.95);   // R25 R0603 (model 0.45)
  q_(47.233, 49.033, 50.619, 51.617, 0, 0.95);   // R26 R0603 (model 0.45)
  q_(56.250, 58.050, 43.443, 44.441, 0, 0.95);   // R31 R0603 (model 0.45)
  q_(56.250, 58.050, 44.967, 45.965, 0, 0.95);   // R32 R0603 (model 0.45)
  q_(59.552, 61.352, 43.443, 44.441, 0, 0.95);   // R39 R0603 (model 0.45)
  q_(59.552, 61.352, 44.967, 45.965, 0, 0.95);   // R40 R0603 (model 0.45)
  q_(43.550, 45.350, 43.443, 44.441, 0, 0.95);   // R47 R0603 (model 0.45)
  q_(43.550, 45.350, 44.967, 45.965, 0, 0.95);   // R48 R0603 (model 0.45)
  q_(24.500, 26.300, 53.603, 54.601, 0, 0.95);   // R51 R0603 (model 0.45)
  q_(37.200, 39.000, 33.283, 34.281, 0, 0.95);   // R52 R0603 (model 0.45)
  q_(54.980, 56.780, 52.333, 53.331, 0, 0.95);   // R53 R0603 (model 0.45)
  q_(69.605, 70.603, 37.200, 39.000, 0, 0.95);   // R61 R0603 (model 0.45)
  q_(71.383, 72.381, 37.200, 39.000, 0, 0.95);   // R62 R0603 (model 0.45)
  q_(12.361, 14.563, 19.621, 21.019, 0, 0.60);   // R64 R0805 (model 0.45)
  q_(28.871, 31.073, 19.621, 21.019, 0, 0.60);   // R65 R0805 (model 0.45)
  q_(37.416, 40.816, 39.930, 46.430, 0, 0.80);   // R66 R2512 (model 0.60)
  q_(47.550, 54.050, 35.689, 39.089, 0, 0.80);   // R67 R2512 (model 0.60)
  q_(41.262, 42.660, 41.063, 43.265, 0, 0.60);   // R68 R0805 (model 0.45)
  q_(48.683, 50.885, 33.845, 35.243, 0, 0.60);   // R69 R0805 (model 0.45)
  q_(41.462, 42.460, 47.995, 49.795, 0, 0.95);   // R70 R0603 (model 0.45)
  q_(55.615, 57.415, 34.045, 35.043, 0, 0.95);   // R71 R0603 (model 0.45)
  q_(70.855, 72.655, 42.686, 43.684, 0, 0.95);   // R81 R0603 (model 0.45)
  q_(86.120, 87.920, 29.153, 30.151, 0, 0.95);   // R82 R0603 (model 0.45)
  q_(84.693, 85.691, 29.506, 31.306, 0, 0.95);   // R83 R0603 (model 0.45)
  q_(30.342, 32.142, 45.094, 46.092, 0, 0.95);   // R85 R0603 (model 0.45)
  q_(77.225, 78.223, 23.484, 25.284, 0, 0.95);   // R87 R0603 (model 0.45)
  q_(58.726, 65.226, 28.780, 32.180, 0, 0.80);   // RS1 R2512 (model 0.60)
  q_(46.964, 50.064, 13.537, 16.537, 0, 1.70);   // U1 SOT-23-6_L2.9-W1.6-P0.95-LS2.8-BL (model 1.55)
  q_(69.874, 72.874, 22.707, 25.807, 0, 1.70);   // U2 SOT-23-6_L2.9-W1.6-P0.95-LS2.8-BL (model 1.55)
  q_(74.466, 92.666, 35.235, 60.935, 0, 3.25);   // U3 WIRELM-SMD_ESP32-S3-WROOM-1 (model 3.10)
  q_(81.050, 84.050, 9.880, 12.980, 0, 1.70);   // U4 SOT-23-6_L2.9-W1.6-P0.95-LS2.8-BR (model 1.55)
  q_(60.375, 63.577, 33.771, 38.873, 0, 1.25);   // U5 MSOP-10_L3.0-W3.0-P0.50-LS5.0-BL (model 1.10)
  q_(10.657, 15.759, 45.523, 51.123, 0, 1.75);   // U10 POWERPAD-SO-8_L4.9-W3.9-P1.27-LS6.0-BL-EP (model 1.10)
  q_(47.500, 54.100, 39.829, 46.531, 0, 1.35);   // U13 TSSOP-20_L6.5-W4.4-P0.65-LS6.4-BL (model 1.20)
  q_(36.499, 39.701, 26.659, 31.761, 0, 1.10);   // U17 MSOP-8_L3.0-W3.0-P0.65-LS4.9-BL (model 0.95)
  q_(81.050, 84.050, 27.152, 30.252, 0, 1.70);   // U21 SOT-23-6_L2.9-W1.6-P0.95-LS2.8-BL (model 1.55)
  q_(40.121, 41.921, 20.456, 21.454, 0, 0.95);   // C120 C0603 (model 0.80) - new on V2.8.1
}

module components_tht() {
  q_(42.892, 57.692, 27.730, 32.530, 0, 8.60);   // F1 FUSE-TH_XF-505P_R035 (body model)
  q_(54.797, 69.597, 12.744, 17.544, 0, 8.60);   // F2 FUSE-TH_XF-505P_R035 (body model)
  q_(2.760, 17.560, 12.490, 17.290, 0, 8.60);   // F3 FUSE-TH_XF-505P_R035 (body model)
  q_(19.270, 34.070, 12.490, 17.290, 0, 8.60);   // F4 FUSE-TH_XF-505P_R035 (body model)
  q_(55.738, 65.138, -2.665, 11.756, 0, 11.01);   // J2 DC-IN-TH_XKB_DC-005K-5A-2.0_MINI (body model)
  q_(78.080, 87.020, -2.720, 7.280, 0, 3.26);   // J3 TYPE-C-SMD_20009-UCAF004-X_MINI (body model)
  q_(24.130, 31.750, 57.150, 59.690, 0, 8.50);   // J4 HDR-TH_3P-P2.54-V-F (body model)
  q_(27.940, 35.560, 40.640, 43.180, 0, 8.50);   // J8 HDR-TH_3P-P2.54-V-F (body model)
  q_(27.940, 35.560, 48.260, 50.800, 0, 8.50);   // J9 HDR-TH_3P-P2.54-V-F (body model)
  q_(19.812, 22.352, 38.100, 53.340, 0, 8.54);   // J11 HDR-TH_6P-P2.54-V-M (body model)
  q_(2.540, 17.780, 1.274, 9.384, 0, 10.06);   // J12 CONN-TH_3P-P5.08_1729131 (body model)
  q_(19.050, 34.290, 1.274, 9.384, 0, 10.06);   // J13 CONN-TH_3P-P5.08_1729131 (body model)
  q_(40.354, 49.054, 56.464, 64.874, 0, 4.70);   // SW1 SW-TH_SK12D07VG4 (body model)
  q_(50.731, 58.031, 54.654, 64.804, 0, 7.40);   // SW2 KEY-TH_B3F-3152_Omron (body model) (V2.8.1 plan position)
  j1_dg636();   // J1 CONN-TH_DG636-7.62-02P-14-0 (stepped body model, see module j1_dg636)
}

module components_envelopes() {
  q_(44.792, 55.792, 28.530, 32.430, 8.60, 21.00);   // F1 mini blade fuse in the holder (16.3 mm long, seated 4.0 mm deep in the worst case -> top 21.0 mm)
  q_(56.697, 67.697, 13.544, 17.444, 8.60, 21.00);   // F2 mini blade fuse in the holder (16.3 mm long, seated 4.0 mm deep in the worst case -> top 21.0 mm)
  q_(4.660, 15.660, 13.290, 17.190, 8.60, 21.00);   // F3 mini blade fuse in the holder (16.3 mm long, seated 4.0 mm deep in the worst case -> top 21.0 mm)
  q_(21.170, 32.170, 13.290, 17.190, 8.60, 21.00);   // F4 mini blade fuse in the holder (16.3 mm long, seated 4.0 mm deep in the worst case -> top 21.0 mm)
  q_(24.940, 30.940, 55.620, 61.220, 8.50, 16.45);   // TSOP4838 plugged into socket J4: body 6.0 x 5.6 x 6.95 mm (distributor data), seated up to 1.0 mm above the socket
  q_(19.812, 22.352, 38.100, 53.340, 8.50, 16.50);   // J11 six Dupont housings 2.54 x 2.54 x 14 mm on the 2.5 mm insulator
  q_(27.940, 35.560, 40.640, 43.180, 0.00, 8.50);   // J8 female header 8.5 mm
  q_(27.940, 35.560, 48.260, 50.800, 0.00, 8.50);   // J9 female header 8.5 mm
  q_(78.080, 87.020, -2.720, 7.280, 0.05, 3.31);   // J3 USB-C HX TYPE-C 16P L10.0 metal shell, top 3.31 (Lite value)
  q_(50.731, 58.031, 54.654, 64.804, 0.00, 7.50);   // SW2 B3F-3152, height 7.5 (Lite value) (V2.8.1 plan position)
  q_(40.354, 49.054, 56.464, 64.874, 0.00, 5.00);   // SW1 SK12D07VG4 with lever, height 5.0 (Lite value)
  q_(74.566, 92.566, 35.335, 60.835, 0.00, 3.25);   // U3 ESP32-S3-WROOM-1 3.1 +-0.15
  translate([31.750, 45.720, z_pcb_top + 8.50]) cylinder(r = 7.50, h = 5.50, $fn = 64);   // INMP441 module on J8 / J9: diameter 15 mm (larger source value), module board on the 8.5 mm sockets, tips of its solder pins 14.0 mm (measured 13.7 mm on a Lite Dev)
}

// indicator LEDs separately (light pipes stand on them)
module components_led() {
  q_(37.507, 39.709, 13.296, 14.746, 0, 1.30);   // LED1 LED0805-RD (model 1.10)
  q_(71.035, 73.237, 12.483, 13.933, 0, 1.30);   // LED2 LED0805-RD (model 1.10)
  q_(31.919, 34.121, 33.565, 35.015, 0, 1.30);   // LED4 LED0805-R-RD (model 1.10)
  q_(5.757, 7.959, 19.595, 21.045, 0, 1.30);   // LED8 LED0805-R-RD (model 1.10)
  q_(22.267, 24.469, 19.595, 21.045, 0, 1.30);   // LED9 LED0805-R-RD (model 1.10)
}

// ends of the through-hole pins below the board (solder joint + cut lead)
module pin_ends() {
  translate([43.741, 29.129, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 44.442 / 30.480
  translate([47.441, 29.129, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 48.142 / 30.480
  translate([51.741, 29.129, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 52.442 / 30.480
  translate([55.441, 29.129, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 56.142 / 30.480
  translate([55.646, 14.143, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 56.347 / 15.494
  translate([59.346, 14.143, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 60.047 / 15.494
  translate([63.646, 14.143, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 64.347 / 15.494
  translate([67.346, 14.143, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 68.047 / 15.494
  translate([3.609, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 4.310 / 15.240
  translate([7.309, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 8.010 / 15.240
  translate([11.609, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 12.310 / 15.240
  translate([15.309, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 16.010 / 15.240
  translate([20.119, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 20.820 / 15.240
  translate([23.819, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 24.520 / 15.240
  translate([28.119, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 28.820 / 15.240
  translate([31.819, 13.889, z_pcb_bot - 2.5]) cube([1.402, 2.702, 2.5]);   // pin d 0.60 at 32.520 / 15.240
  translate([77.585, 5.536, z_pcb_bot - 2.5]) cube([1.289, 2.389, 2.5]);   // pin d 0.60 at 78.230 / 6.730
  translate([86.225, 5.536, z_pcb_bot - 2.5]) cube([1.289, 2.389, 2.5]);   // pin d 0.60 at 86.870 / 6.730
  translate([86.225, 1.606, z_pcb_bot - 2.5]) cube([1.289, 1.889, 2.5]);   // pin d 0.60 at 86.870 / 2.550
  translate([77.585, 1.606, z_pcb_bot - 2.5]) cube([1.289, 1.889, 2.5]);   // pin d 0.60 at 78.230 / 2.550
  translate([39.804, 57.524, z_pcb_bot - 2.5]) cube([1.500, 2.300, 2.5]);   // pin d 0.80 at 40.554 / 58.674
  translate([48.104, 57.524, z_pcb_bot - 2.5]) cube([1.500, 2.300, 2.5]);   // pin d 0.80 at 48.854 / 58.674
  translate([45.892, 57.862, z_pcb_bot - 2.5]) cube([1.624, 1.624, 2.5]);   // pin d 0.91 at 46.704 / 58.674
  translate([43.892, 57.862, z_pcb_bot - 2.5]) cube([1.624, 1.624, 2.5]);   // pin d 0.91 at 44.704 / 58.674
  translate([41.892, 57.862, z_pcb_bot - 2.5]) cube([1.624, 1.624, 2.5]);   // pin d 0.91 at 42.704 / 58.674
  translate([58.391, 10.299, z_pcb_bot - 2.5]) cube([3.693, 1.693, 2.5]);   // pin d 1.00 at 60.238 / 11.146
  translate([58.391, 3.999, z_pcb_bot - 2.5]) cube([3.693, 1.693, 2.5]);   // pin d 1.00 at 60.238 / 4.846
  translate([64.391, 6.299, z_pcb_bot - 2.5]) cube([1.693, 3.693, 2.5]);   // pin d 1.00 at 65.238 / 8.146
  translate([33.452, 41.072, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 34.290 / 41.910
  translate([30.912, 41.072, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 31.750 / 41.910
  translate([28.372, 41.072, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 29.210 / 41.910
  translate([33.452, 48.692, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 34.290 / 49.530
  translate([30.912, 48.692, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 31.750 / 49.530
  translate([28.372, 48.692, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 29.210 / 49.530
  translate([29.642, 57.582, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 30.480 / 58.420
  translate([27.102, 57.582, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 27.940 / 58.420
  translate([24.562, 57.582, z_pcb_bot - 2.5]) cube([1.676, 1.676, 2.5]);   // pin d 1.02 at 25.400 / 58.420
  translate([20.181, 38.469, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 39.370
  translate([20.181, 41.009, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 41.910
  translate([20.181, 43.549, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 44.450
  translate([20.181, 46.089, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 46.990
  translate([20.181, 48.629, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 49.530
  translate([20.181, 51.169, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 21.082 / 52.070
  translate([55.730, 57.753, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 56.631 / 58.654 (SW2, V2.8.1 plan position)
  translate([51.230, 57.753, z_pcb_bot - 2.5]) cube([1.802, 1.802, 2.5]);   // pin d 1.10 at 52.131 / 58.654 (SW2, V2.8.1 plan position)
  translate([3.929, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 5.080 / 5.334
  translate([9.009, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 10.160 / 5.334
  translate([14.089, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 15.240 / 5.334
  translate([20.439, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 21.590 / 5.334
  translate([25.519, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 26.670 / 5.334
  translate([30.599, 4.183, z_pcb_bot - 2.5]) cube([2.302, 2.302, 2.5]);   // pin d 1.30 at 31.750 / 5.334
  translate([49.780, 55.053, z_pcb_bot - 2.5]) cube([2.202, 2.202, 2.5]);   // pin d 1.50 at 50.881 / 56.154 (SW2, V2.8.1 plan position)
  translate([56.780, 55.053, z_pcb_bot - 2.5]) cube([2.202, 2.202, 2.5]);   // pin d 1.50 at 57.881 / 56.154 (SW2, V2.8.1 plan position)
  translate([41.371, 5.354, z_pcb_bot - 2.5]) cube([2.602, 2.602, 2.5]);   // pin d 1.60 at 42.672 / 6.655 (J1 DG636, pad d 2.5 as Max J21)
  translate([48.991, 5.354, z_pcb_bot - 2.5]) cube([2.602, 2.602, 2.5]);   // pin d 1.60 at 50.292 / 6.655 (J1 DG636, pad d 2.5 as Max J21)
}

module components_no_led() { components_smd(); components_tht(); components_envelopes(); }
module components() { components_no_led(); components_led(); }
