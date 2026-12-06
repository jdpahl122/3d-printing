// Concept dimensions in millimeters. X runs left to right, +Y toward the wall,
// and +Z upward. Photo proportions are interpreted from the front elevation.
main_width = 333;
main_eave = 268;
wing_width = 106;
wing_eave = 228;
brick_height = main_eave * 0.48;
wall = 3.6;
body_depth_standard = 106;
body_depth_cassette = 132;
roof_overhang = 6;
roof_slope = 4;  // Mailbox drainage slope. House pitch is obscured.
roof_edge_height = 6;
roof_skin = 3;
eave_hatch_depth = 44;
eave_hatch_angle = 104;
roof_open_angle = 56;
front_open_angle = 60;
cassette_travel = 325;
cassette_tilt = 22;
mail_width = 304.8;
mail_height = 228.6;
mail_sample_thickness = 6;

bay_center = main_width * 0.36;
bay_width = main_width * 0.36;
bay_flat_width = bay_width * 0.60;
bay_projection = 20;
porch_center = main_width * 0.82;
porch_width = main_width * 0.30;
porch_projection = 29;
window_group_width = main_width * 0.195;
window_height = main_eave * 0.178;
window_sill = main_eave * 0.733;
window_centers = [main_width * 0.28, main_width * 0.72];
shutter_width = main_width * 0.041;
siding_course = 5;
mortar_joint = 0.68;
brick_course = 5.2;
brick_length = 14.5;

siding = "#bcb2a4";
trim = "#f5f0e5";
red = "#934643";
slate = "#46505a";
paper = "#e1cb9e"; // Preview aid, not a filament.
paper_seam = "#bda980";
eps = 0.01;
