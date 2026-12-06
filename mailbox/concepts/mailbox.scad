/* [Concept preview] */
// A = eave hatch and fall-front; B = lift roof; C = garage-wing cassette
concept = "A"; // [A,B,C]
// For A, show the insertion hatch and retrieval door in separate views.
pose = "closed"; // [closed,deposit,retrieval]
show_mail = true;

include <parameters.scad>

depth = concept == "C" ? body_depth_cassette : body_depth_standard;
lower_hinge_z = 9;
facade_top = main_eave - 2;
leaf_clearance_preview = 1.2;
slot_width = main_width - 2 * (wall + leaf_clearance_preview);
lap = 0.7;
roof_rear = depth - 1;
bay_profile = [
    [-bay_width / 2, 1],
    [-bay_flat_width / 2, -bay_projection],
    [bay_flat_width / 2, -bay_projection],
    [bay_width / 2, 1]
];
cassette_start = 8;
wing_end = main_width + wing_width;
cassette_face_y = 8;
cassette_base = 6;
cassette_mail_y = 18;

assert(concept == "A" || concept == "B" || concept == "C");
assert(pose == "closed" || pose == "deposit" || pose == "retrieval");
assert(concept == "C" || slot_width >= mail_width,
       "Concept opening is too narrow for the envelope.");
assert(concept == "C" || main_eave - lower_hinge_z - roof_skin > mail_height,
       "Envelope exceeds the main compartment height.");
assert(concept != "C" || cassette_mail_y + mail_height * sin(cassette_tilt)
       + mail_sample_thickness * cos(cassette_tilt) < depth - wall,
       "Tilted envelope exceeds garage-wing depth.");
assert(concept != "C" || mail_height * cos(cassette_tilt) + cassette_base
       + mail_sample_thickness * sin(cassette_tilt) < wing_eave - roof_edge_height,
       "Tilted envelope exceeds garage-wing height.");

module block(x, y, z, w, d, h) {
    translate([x, y, z]) cube([w, d, h]);
}

module profile_at_z(points, z, h) {
    translate([0, 0, z]) linear_extrude(height = h) polygon(points);
}

module front_profile(points, y, d) {
    translate([0, y, 0]) rotate([90, 0, 0])
        linear_extrude(height = d) polygon(points);
}

module about(pivot, angles) {
    translate(pivot) rotate(angles) translate(-pivot) children();
}

module siding_face(x, y, z, w, h, course = siding_course) {
    color(siding) {
        block(x, y, z, w, wall, h);
        for (row = [0 : ceil(h / course) - 1]) {
            row_z = z + row * course;
            row_h = min(course, z + h - row_z);
            translate([x, y, row_z]) rotate([90, 0, 90])
                linear_extrude(height = w)
                    polygon([[0, 0.3], [-1.55, 0.3], [-1.42, 0.75],
                             [-0.24, row_h - 0.18], [eps, row_h - 0.18], [eps, 0.3]]);
        }
    }
}

module brick_surface(x, y, z, w, h, backing = wall) {
    color(red) {
        block(x, y, z, w, backing, h);
        for (row = [0 : ceil(h / brick_course) - 1]) {
            row_z = z + row * brick_course + mortar_joint / 2;
            height = min(brick_course - mortar_joint, z + h - row_z);
            stagger = row % 2 * brick_length / 2;
            for (column = [-1 : ceil(w / brick_length)]) {
                start = x + column * brick_length + stagger + mortar_joint / 2;
                left = max(x, start);
                right = min(x + w, start + brick_length - mortar_joint);
                bevel = min(0.38, height / 3);
                if (right > left && height > 0)
                    translate([left, y, row_z]) rotate([90, 0, 90])
                        linear_extrude(height = right - left)
                            polygon([[lap, 0], [-0.64, 0], [-1.1, bevel],
                                     [-1.1, height - bevel], [-0.64, height], [lap, height]]);
            }
        }
    }
}

module glass_unit(x, y, z, w, h, gridded = true) {
    frame = 1.65;
    muntin = 0.78;
    color(trim) block(x, y - 1.6, z, w, 2.0, h);
    color(slate) block(x + frame, y - 2.02, z + frame, w - 2 * frame, 0.6, h - 2 * frame);
    if (gridded) {
        color(trim) {
            block(x + frame, y - 2.48, z + h / 2, w - 2 * frame, 0.8, 1.06);
            block(x + frame, y - 2.48, z + 0.74 * h, w - 2 * frame, 0.8, muntin);
            for (third = [1, 2])
                block(x + frame + third * (w - 2 * frame) / 3 - muntin / 2,
                      y - 2.48, z + h / 2, muntin, 0.8, h / 2 - frame);
        }
    }
}

module shutter(x, y, z, h) {
    color(red) {
        block(x, y - 1.45, z, shutter_width, 1.8, h);
        for (edge = [x, x + shutter_width - 1])
            block(edge, y - 2.0, z, 1, 1.0, h);
        for (cross = [z, z + h / 2 - 0.55, z + h - 1.1])
            block(x, y - 2.0, cross, shutter_width, 1.0, 1.1);
        for (row = [1 : floor((h - 2.6) / 1.85)])
            block(x + 0.95, y - 2.15, z + row * 1.85, shutter_width - 1.9, 0.9, 0.55);
    }
}

module paired_windows(cx, y, z, w = window_group_width, h = window_height) {
    by = y - 1.4;
    for (unit = [0, 1])
        glass_unit(cx - w / 2 + unit * w / 2, by, z, w / 2, h);
    shutter(cx - w / 2 - shutter_width - 2.8, by, z - 0.3, h + 0.6);
    shutter(cx + w / 2 + 2.8, by, z - 0.3, h + 0.6);
    color(trim) block(cx - w / 2 - 0.9, by - 3.0, z - 1.3, w + 1.8, 3.7, 1.45);
}

module bay_wall_face(a, b, window_type) {
    span = norm(b - a);
    direction = atan2(b.y - a.y, b.x - a.x);
    translate([a.x, a.y, 0]) rotate([0, 0, direction]) {
        siding_face(0, 0, 17, span, 48);
        color(trim) {
            block(0, -1.7, 64, span, 3, 5);
            block(0, -1.6, 68, span, 3.8, 57);
            block(0, -3.05, 65, span, 4.5, 2.2);
        }
        glass_unit(2.0, -1.65, 69, span - 4, 53, window_type);
    }
}

module bay_window() {
    translate([bay_center, 0, 0]) {
        // Fill the canted bay behind the windows so it reads as one volume.
        color(siding) profile_at_z(bay_profile, 17, 108);
        for (face = [0 : 2])
            bay_wall_face(bay_profile[face], bay_profile[face + 1], face != 1);

        lower = [[-bay_width / 2 - 6, 2], [-bay_flat_width / 2 - 3, -bay_projection - 4],
                 [ bay_flat_width / 2 + 3, -bay_projection - 4], [bay_width / 2 + 6, 2]];
        upper = [[-bay_width * 0.34, 3], [-bay_width * 0.27, -4],
                 [ bay_width * 0.27, -4], [ bay_width * 0.34, 3]];
        color(trim) profile_at_z(lower, 124, 5);
        color(slate) hull() {
            profile_at_z(lower, 128.5, 1);
            profile_at_z(upper, 142, 0.5);
        }
    }
}

module portico() {
    translate([porch_center, 0, 0]) {
        door_w = porch_width * 0.46;
        color(trim) block(-door_w / 2 - 3, -2.4, 15, door_w + 6, 4.5, 103);
        color(red) block(-door_w / 2, -3.2, 18, door_w, 3, 97);
        glass_unit(-door_w / 2 + 2, -3.0, 31, door_w - 4, 81, false);
        color(trim) {
            block(-door_w / 2 + 3, -5.6, 67, door_w - 6, 1.5, 1.15);
            block(-door_w / 2 + 4, -5.65, 61, 1.3, 1.7, 6);
        }
        color(slate) {
            block(-porch_width / 2, -porch_projection, 9, porch_width, porch_projection + 1, 5);
            block(-porch_width / 2, -porch_projection + 4, 14, porch_width, porch_projection - 3, 4);
        }
        color(trim) {
            for (post = [-porch_width * 0.43, porch_width * 0.43]) {
                block(post - 2.3, -porch_projection + 3.7, 18, 4.6, 5.5, 111);
                block(post - 3.0, -porch_projection + 2.8, 18, 6.0, 7.3, 4);
                block(post - 3.0, -porch_projection + 2.8, 122, 6.0, 7.3, 6);
            }
            block(-porch_width / 2 - 2, -porch_projection + 1, 125,
                  porch_width + 4, porch_projection, 7);
        }

        half = porch_width / 2 + 2;
        peak = 161;
        spring = 130;
        roof_profile = [[-half, spring], [0, peak], [half, spring]];
        color(siding) front_profile(roof_profile, 0.4, porch_projection - 1);
        color(trim) front_profile([[-half - 1, spring], [0, peak + 3],
                                   [half + 1, spring], [half - 7, spring],
                                   [0, peak - 3], [-half + 7, spring]],
                                  -porch_projection + 1.5, 2.0);
        color(slate) front_profile([[-half - 2.4, spring + 1.8], [0, peak + 4.4],
                                    [half + 2.4, spring + 1.8], [half + 2, spring + 3.7],
                                    [0, peak + 6.6], [-half - 2, spring + 3.7]],
                                   1.5, porch_projection + 3.0);
    }
}

module facade() {
    brick_surface(0, 0, lower_hinge_z, main_width, brick_height - lower_hinge_z);
    siding_face(0, 0, brick_height, main_width, facade_top - brick_height);
    color(trim) {
        block(0, -1.6, lower_hinge_z, 2.8, 2.1, facade_top - lower_hinge_z);
        block(main_width - 2.8, -1.6, lower_hinge_z, 2.8, 2.1, facade_top - lower_hinge_z);
        block(0, -1.7, brick_height - 1, main_width, 2.3, 1.55);
    }
    for (cx = window_centers) paired_windows(cx, 0, window_sill);
    bay_window();
    portico();
}

module garage_skin(x, y, w, h) {
    siding_face(x, y, 3, w, h - 3);
    door_x = x + w * 0.115;
    door_w = w * 0.77;
    color(trim) {
        block(door_x - 1.5, y - 2.4, 3, door_w + 3, 3, 81);
        for (tier = [0 : 3])
            block(door_x, y - 3, 4 + tier * 16.2, door_w, 1.0, 15.5);
        for (edge = [door_x - 1.4, door_x + door_w])
            block(edge, y - 3.2, 3, 1.4, 1.1, 81);
    }
    for (pane = [0 : 9]) {
        pane_w = (door_w - 5.4) / 10;
        top = 5.1 + 3.2 * sin(180 * (pane + 0.5) / 10);
        color(slate) block(door_x + 2.7 + pane * pane_w + 0.45, y - 3.15,
                          70, pane_w - 0.85, 0.9, top);
    }
    paired_windows(x + w * 0.52, y, 155, w * 0.53, 43);
}

module roof_sheared(z) {
    multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, tan(roof_slope), 1, z], [0, 0, 0, 1]])
        children();
}

module roof_section(x, w, front, rear, eave_z, has_fascia = true) {
    roof_sheared(eave_z) {
        color(slate) block(x, front, 0, w, rear - front, roof_skin);
        // Small shingle courses direct attention along the long eave.
        color(slate) for (row_y = [front + 5 : 6.5 : rear - 1])
            block(x + 0.3, row_y, roof_skin - 0.15, w - 0.6, 0.7, 0.38);
    }
    if (has_fascia)
        color(trim) block(x, front + 0.15, eave_z - roof_edge_height - 0.6,
                          w, 5.4, roof_edge_height + 1);
}

module chimney() {
    x = main_width * 0.084;
    y = depth * 0.39;
    z = main_eave + y * tan(roof_slope) + 1.6;
    w = 22;
    d = 18;
    h = 29;
    brick_surface(x, y, z, w, h, d);
    translate([x + w, y, 0]) rotate([0, 0, 90]) brick_surface(0, 0, z, d, h, 0.8);
    color(trim) block(x - 1.3, y - 1.3, z + h - 0.2, w + 2.6, d + 2.6, 2.4);
    color(slate) block(x + 2, y + 2.3, z + h + 1.5, w - 4, d - 4.6, 2.0);
}

module case_shell() {
    color(siding) {
        block(0, wall, 0, main_width, depth - wall, wall);
        block(0, depth - wall, wall - lap, main_width, wall, main_eave - wall);
        block(main_width, depth - wall, wall - lap, wing_width, wall, wing_eave - wall);
        block(0, wall, wall - lap, wall, depth - wall, main_eave - wall);
    }

    // The cassette passes through the main side wall below the wing eave.
    color(siding)
        if (concept == "C")
            block(main_width - wall, 0, wing_eave, wall, depth - wall, main_eave - wing_eave);
        else
            block(main_width - wall, wall, wall - lap, wall, depth - wall, main_eave - wall);

    color(trim) block(-0.2, -2, 2.6, main_width + 0.4, 7, lower_hinge_z - 2.9);
    translate([0, depth - 3, 0]) rotate([0, 0, -90])
        siding_face(0, 0, 3, depth - 8, main_eave - 6);
}

module garage_roof() {
    roof_section(main_width - 0.6, wing_width + roof_overhang + 0.6,
                 cassette_face_y - roof_overhang, roof_rear, wing_eave);
}

module garage_fixed() {
    garage_skin(main_width, cassette_face_y, wing_width, wing_eave - 2);
    color(siding) block(wing_end - wall, cassette_face_y + wall, 3,
                        wall, depth - cassette_face_y - wall, wing_eave - 4);
    color(siding) block(main_width, cassette_face_y + wall, 0, wing_width,
                        depth - cassette_face_y - wall, wall);
    garage_roof();
}

module sample_mail(x, y, z, tilt) {
    translate([x, y, z]) rotate([tilt, 0, 0]) {
        color(paper) cube([mail_width, mail_sample_thickness, mail_height]);
        color(paper_seam) front_profile([
            [7, mail_height - 7], [mail_width / 2, mail_height * 0.59],
            [mail_width - 7, mail_height - 7], [mail_width / 2, mail_height * 0.59 - 0.85]
        ], 0.05, 0.15);
    }
}

module eave_hatch() {
    hinge_y = eave_hatch_depth;
    hinge_z = main_eave + hinge_y * tan(roof_slope);
    roof_section(-roof_overhang, main_width + 2 * roof_overhang,
                 hinge_y - eps, roof_rear, main_eave, false);
    chimney();
    about([0, hinge_y, hinge_z], [pose == "deposit" ? -eave_hatch_angle : 0, 0, 0])
        roof_section(-roof_overhang, main_width + 2 * roof_overhang,
                     -roof_overhang, hinge_y, main_eave);

    about([0, 0, lower_hinge_z], [pose == "retrieval" ? front_open_angle : 0, 0, 0])
        facade();
    if (pose == "deposit" && show_mail)
        sample_mail((main_width - mail_width) / 2, 10, 109, -4);
}

module lift_roof() {
    about([0, roof_rear, main_eave + roof_rear * tan(roof_slope)],
          [pose == "closed" ? 0 : -roof_open_angle, 0, 0]) {
        roof_section(-roof_overhang, main_width + 2 * roof_overhang,
                     -roof_overhang, roof_rear, main_eave);
        chimney();
    }
    facade();
    if (pose != "closed" && show_mail)
        sample_mail((main_width - mail_width) / 2, 32, 101, -4);
}

module garage_cassette() {
    roof_section(-roof_overhang, main_width + 2 * roof_overhang,
                 -roof_overhang, roof_rear, main_eave);
    chimney();
    garage_roof();
    facade();
    travel = pose == "closed" ? 0 : cassette_travel;
    translate([travel, 0, 0]) {
        garage_skin(main_width, cassette_face_y, wing_width, wing_eave - roof_edge_height - 1);
        color(siding)
            block(wing_end - wall, cassette_face_y + wall, 3, wall,
                  depth - cassette_face_y - 3 * wall, wing_eave - 6);
        color(slate) {
            block(cassette_start, 9, 4.3, wing_end - cassette_start, depth - 15, wall);
            block(cassette_start, 9, cassette_base, wing_end - cassette_start, 3, 19);
            block(cassette_start, depth - 9, cassette_base, wing_end - cassette_start, 3, 23);
            for (edge = [cassette_start, wing_end - wall])
                block(edge, 9, cassette_base, wall, depth - 15, 19);
        }
        if (pose != "closed" && show_mail)
            sample_mail(wing_end - mail_width - 9, cassette_mail_y, cassette_base + 2, -cassette_tilt);
    }
}

module mailbox() {
    case_shell();
    if (concept == "A") {
        garage_fixed();
        eave_hatch();
    } else if (concept == "B") {
        garage_fixed();
        lift_roof();
    } else {
        garage_cassette();
    }
}

mailbox();
