// Millimeters. X runs across the house, +Y points toward the brick, +Z is up.
body_width = 456;
body_depth = 148;
wall = 4;
wall_top = 348;
brick_line = 168;
bays = 3;
panel_gap = 0.35;

wing_width = 144;
wing_setback = 9;
wing_top = 293;
wing_split = 145;

rim_height = 4;
rim_inset = 8;
rim_overhang = 1.6;
rim_socket = 0.25;  // Per side; check the fit coupon before batch printing.
rim_drop = 5;
gasket_width = 6;
gasket_free_height = 3;
gasket_closed_height = 2;

main_overhang = 7;
roof_front = -10;
roof_rear = body_depth + 6;
roof_thickness = 4.4;
roof_pitch = 3;
roof_open_angle = 72;
drip_depth = 12;
roof_join_screws = [6, 54, 109, 142];
roof_join_offset = 7;

hinge_length = 300;  // Stock continuous hinge, 40 mm open width.
hinge_width = 40;
hinge_barrel_d = 6;
hinge_axis_y = body_depth + 9;
hinge_axis_rise = 0.6;  // Measure from the selected open hinge's leaf plane.
wall_plane = body_depth + 38;
mount_hole_pitch = 6.5 * 25.4;
mount_anchor_z = 269;
mount_hole_d = 7;  // Pilot in the metal-plate drawing; size to actual anchors.
plate_width = 414;
plate_height = 57;
plate_thickness = 4;
plate_fix_z = mount_anchor_z - 12;
plate_fix_x = [30, 122, 190, 266, 334, 426];
mount_spacer_d = 15;

m4_clearance = 4.5;
m5_clearance = 5.5;
m4_head_d = 8.5;
side_join_offset = 8;
stitch_offset = 7;
corner_levels = [28, 80, 138, 197, 247, 306];
floor_fastener_y = [15, body_depth - 15];
floor_fastener_x = [15, 44, 108, 195, 260, 348, 411, body_width - 15];
drain_d = 5;
tray_height = 9;
edge_round = 0.85;
eps = 0.02;

mail_size = [17 * 25.4, 13 * 25.4];
mail_trial_thickness = 12;
part_limit = 210;

greige = "#bcb2a4";
white = "#f3ede1";
red = "#91433c";
slate = "#414d57";
metal = "#9ba5a9";
rubber = "#343936";
paper = "#dec49d";
