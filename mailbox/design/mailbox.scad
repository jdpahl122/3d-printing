/* [Output] */
// assembly, section, exploded, open, interface or a part ID from the export manifest
part = "assembly";
show_hardware = true;
show_mail = false;

/* [Hidden] */
include <parameters.scad>
include <shell.scad>
include <architecture.scad>
include <parts.scad>

$fn = 28;
pw = body_width / bays;
rim_top = wall_top + rim_height;
lid_z = rim_top + gasket_closed_height;
hinge_z = lid_z + hinge_axis_rise;
rear_inside = body_depth - wall;
side_width = body_depth - 2 * wall;
main_end = body_width;
roof_edge_x = body_width + main_overhang;
tray_top = wall + tray_height;
opening_width = body_width - 2 * rim_inset;
opening_depth = body_depth - 2 * rim_inset;
panel_levels = [0, brick_line, wall_top];
wing_levels = [0, wing_split, wing_top];
wall_rail_length = wall_top - 2 * wall;
angle_size = 16;
flat_join_w = 23;

assert(opening_width >= mail_size.x + 5, "Allow lateral clearance to feed the flat mail.");
assert(rim_top - tray_top >= mail_size.y + 5, "Allow clearance above flat mail.");
assert(opening_depth >= mail_trial_thickness + 10, "The mail stack does not fit the opening.");
assert(body_width / bays + 2 * main_overhang <= part_limit);
assert(max(brick_line, wall_top - brick_line) <= part_limit);
assert(mount_hole_pitch < plate_width - 30, "Wall adapter anchor holes need edge clearance.");
assert(hinge_axis_y + hinge_width / 2 < wall_plane, "Fixed hinge leaf reaches the wall.");

module box(x,y,z,w,d,h) { translate([x,y,z]) cube([w,d,h]); }
module around(p, a) { translate(p) rotate(a) translate(-p) children(); }
module hole_z(x, y, depth, d=m4_clearance, z=-eps) {
    translate([x,y,z]) cylinder(d=d,h=depth + 2*eps);
}
module hole_y(x,y,z,depth,d=m4_clearance) {
    translate([x,y-eps,z]) rotate([-90,0,0]) cylinder(d=d,h=depth+2*eps);
}
module edge_round_box(w,h,thick,r=edge_round) {
    linear_extrude(height=thick)
        offset(r=r) translate([r,r]) square([w-2*r,h-2*r]);
}
module extrude_x(points,w) {
    rotate([90,0,90]) linear_extrude(height=w) polygon(points);
}
module front(x, y, z) { translate([x,y,z]) rotate([90,0,0]) children(); }
module rear(x, y, z) { translate([x,y,z]) mirror([0,1,0]) rotate([90,0,0]) children(); }
module left(y, z) {
    multmatrix([[0,0,-1,wall],[1,0,0,y],[0,1,0,z],[0,0,0,1]]) children();
}
module right(y, z) {
    multmatrix([[0,0,1,body_width-wall],[1,0,0,y],[0,1,0,z],[0,0,0,1]]) children();
}

module body_finish(explode=0) {
    enclosure(explode);
    fixed_architecture(explode);
    wall_top_rails(explode);
    garage(explode);
    if (show_hardware) {
        body_metal(explode);
        mount_hardware(explode);
    }
}

module assembly(mode="closed") {
    apart = mode == "exploded" ? 1 : 0;
    lift = mode == "open" ? roof_open_angle : 0;
    body_finish(apart);
    if (show_hardware) fixed_hinge(apart);
    around([0,hinge_axis_y,hinge_z],[-lift,0,0]) {
        lid(apart);
        if (show_hardware) moving_hinge(apart);
    }
    if (show_hardware && !apart) closure_refs(lift);
    if (show_mail && mode == "open")
        color(paper) box((body_width-mail_size.x)/2,59,102,
                         mail_size.x,mail_trial_thickness,mail_size.y);
}

module section() {
    cut = pw * 1.5;
    intersection() {
        assembly();
        box(cut,-90,-3,body_width + wing_width,wall_plane + 150,480);
    }
    if (show_mail) color(paper)
        box(cut,62,tray_top,mail_size.x/2,mail_trial_thickness,mail_size.y);
}

if (part == "manifest") {
    for(entry=parts) echo(entry);
} else if (part == "assembly") assembly();
else if (part == "open") assembly("open");
else if (part == "exploded") assembly("exploded");
else if (part == "section") section();
else if (part == "interface") mount_hardware();
else if (part == "wall-plate-dxf")
    projection() rotate([-90,0,0])
        translate([-mount_plate_x(),0,-mount_anchor_z+plate_height/2]) mount_wall_plate();
else if (part == "audit-mail") intersection() {
    assembly("open");
    box((body_width-mail_size.x)/2,59,tray_top+0.03,
        mail_size.x,mail_trial_thickness,570);
}
else if (part == "audit-lid") intersection() {
    union() {
        body_finish();
        fixed_hinge(show_barrel=false);
    }
    union() for(a=[1,3,6,12,18,25,36,48,60,roof_open_angle])
        around([0,hinge_axis_y,hinge_z],[-a,0,0]) {
            lid();
            moving_hinge();
        }
}
else print_part(part);
