function panel_h(row) = panel_levels[row+1] - panel_levels[row];
function panel_x(c) = c * pw + (c == 0 ? 0 : panel_gap/2);
function panel_w(c) = pw - (c == 1 ? panel_gap : panel_gap/2);
function panel_z(row) = panel_levels[row] + (row == 0 ? 0 : panel_gap/2);
function panel_tall(row) = panel_h(row) - panel_gap/2;
function v_stitch(h) = [25, h/2, h-25];
function base_x(c) = c == 0 ? wall : c*pw + panel_gap/2;
function base_end(c) = c == bays-1 ? body_width-wall : (c+1)*pw-panel_gap/2;
function roof_x(c) = c == 0 ? -main_overhang : c*pw + panel_gap/2;
function roof_end(c) = c == bays-1 ? roof_edge_x : (c+1)*pw-panel_gap/2;
function roof_top_at(y) = lid_z + roof_thickness + (y-roof_front)*tan(roof_pitch);
function end_holes(c,w) = c == 0 ? [12] : c == bays-1 ? [w-12] : [];
function zone(v,lo,hi) = [for (n=v) if (n > lo && n < hi) n-lo];
function mount_plate_x() = (body_width-plate_width)/2;

module wall_panel(w,h,finish="flat",holes=[], phase_x=0, phase_z=0) {
    difference() {
        cube([w,h,wall]);
        for (p=holes) hole_z(p.x,p.y,wall,p.z);
        if (finish=="brick") {
            pitch=7.6;
            length=22;
            for (j=[floor(phase_z/pitch):ceil((phase_z+h)/pitch)]) {
                row_z=j*pitch-phase_z;
                box(-eps,row_z-0.45,wall-0.64,w+2*eps,0.9,0.7);
                for (i=[floor(phase_x/length)-1:ceil((phase_x+w)/length)])
                    box(i*length+(j%2)*length/2-phase_x-0.45,row_z,
                        wall-0.64,0.9,pitch,0.7);
            }
        } else if (finish=="siding") {
            course=7.1;
            for (j=[floor(phase_z/course):ceil((phase_z+h)/course)])
                translate([-eps,j*course-phase_z,wall])
                    extrude_x([[-0.58,eps],[-0.58,-0.72],[1.05,eps]],w+2*eps);
        }
    }
}

function long_holes(c,r,is_rear=false) =
    let(x=panel_x(c), z=panel_z(r), w=panel_w(c), h=panel_h(r))
    concat(
        [for (gx=[c*pw+stitch_offset,(c+1)*pw-stitch_offset])
            if (gx > stitch_offset && gx < body_width-stitch_offset)
                for(gz=v_stitch(h)) [gx-x,panel_levels[r]+gz-z,m4_clearance]],
        [for (gx=[c*pw+28,(c+1)*pw-28])
            [gx-x,brick_line+(r==0 ? -stitch_offset : stitch_offset)-z,m4_clearance]],
        [for (ex=end_holes(c,w),gz=corner_levels)
            if(gz>z && gz<z+panel_tall(r)) [ex,gz-z,m4_clearance]],
        r==0 ? [for (gx=zone(floor_fastener_x,x,x+w)) [gx,11,m4_clearance]] : [],
        is_rear && r==0 ? [
            for(gx=zone([28,body_width-28],x,x+w)) [gx,42,m5_clearance]
        ] : [],
        is_rear && r==1 ? [
            for(gx=zone(plate_fix_x,x,x+w)) [gx,plate_fix_z-z,m5_clearance],
            for(gx=zone([53,105,199,257,351,403],x,x+w)) [gx,332-z,m4_clearance]
        ] : []
    );

module main_wall(c,r,is_rear=false) {
    wall_panel(panel_w(c),panel_tall(r),
               is_rear ? "flat" : r==0 ? "brick" : "siding",
               long_holes(c,r,is_rear),panel_x(c),panel_z(r));
}

function end_panel_holes(r,is_right=false) =
    let(z=panel_z(r), h=panel_h(r))
    concat(
        [for (v=[8,side_width-8], gz=corner_levels)
            if(gz>z && gz<z+panel_tall(r)) [v,gz-z,m4_clearance]],
        [for (v=[28,side_width-28])
            [v,brick_line+(r==0 ? -stitch_offset : stitch_offset)-z,m4_clearance]],
        r==0 ? [for(v=[36,side_width-36]) [v,11,m4_clearance]] : [],
        is_right ? [for(v=[wing_setback+10,side_width-12],gz=[50,116,191,253])
            if(gz>z && gz<z+panel_tall(r)) [v,gz-z,m4_clearance]] : []
    );

module end_wall(r,is_right=false) {
    wall_panel(side_width,panel_tall(r),r==0?"brick":"siding",
               end_panel_holes(r,is_right),wall,panel_z(r));
}

module floor_panel(c) {
    x=base_x(c);
    w=base_end(c)-x;
    difference() {
        cube([w,side_width,wall]);
        for(gx=zone([for(g=floor_fastener_x) g+9],x,x+w-3),y=floor_fastener_y)
            hole_z(gx,y-wall,wall);
        if(c==0 || c==bays-1)
            for (v=[43, side_width-43])
                hole_z(c==0 ? 7 : w-7,v,wall);
        for(gx=[c*pw+stitch_offset,(c+1)*pw-stitch_offset])
            if(gx>x && gx<x+w)
                for(y=[30,74,118]) hole_z(gx-x,y-wall,wall);
        // Place each outlet between rack slats and beyond the front angle.
        for(gx=[c*pw+42,c*pw+107]) hole_z(gx-x,24-wall,wall,drain_d);
    }
}

module rack() {
    w=pw-13;
    d=side_width-21;
    for(y=[0,d/2-3,d-6])
        box(0,y,0,w,6,3);
    for(x=[0:13:w-6])
        box(x,0,0,6,d,tray_height);
}

module rim_cap(length, fit=rim_socket) {
    across=rim_inset+rim_overhang;
    difference() {
        cube([length,across,rim_height+rim_drop]);
        box(-eps,rim_overhang-fit,rim_height,
            length+2*eps,wall+2*fit,rim_drop+eps);
    }
}

module cap_at(x,y,length,angle) {
    translate([x,y,rim_top]) rotate([0,0,angle]) mirror([0,0,1])
        translate([0,-rim_overhang,0]) rim_cap(length);
}

module wall_top_rails(explode=0) {
    color(white) translate([0,0,12*explode]) {
        for(c=[0:bays-1]) {
            x=c*pw;
            cap_at(x,0,pw,0);
            cap_at(x+pw,body_depth,pw,180);
        }
        cap_at(0,body_depth-rim_inset,body_depth-2*rim_inset,-90);
        cap_at(body_width,rim_inset,body_depth-2*rim_inset,90);
    }
    if(show_hardware) color(rubber) translate([0,0,12*explode])
        difference() {
            lo=0.9;
            hi=lo+gasket_width;
            box(lo,lo,rim_top,body_width-2*lo,body_depth-2*lo,gasket_closed_height);
            box(hi,hi,rim_top-eps,body_width-2*hi,body_depth-2*hi,gasket_closed_height+2*eps);
        }
}

module enclosure(explode=0) {
    for(c=[0:bays-1]) {
        ox=(c-1)*19*explode;
        color(slate) translate([base_x(c)+ox,wall,-27*explode]) floor_panel(c);
        color(slate) translate([c*pw+6.5+ox,wall+10,-10*explode+wall]) rack();
        for(r=[0:1]) {
            z=panel_z(r)+(r==0 ? -6 : 7)*explode;
            color(r==0?red:greige)
                front(panel_x(c)+ox,wall-34*explode,z) main_wall(c,r);
            color(greige)
                rear(panel_x(c)+ox,rear_inside+34*explode,z) main_wall(c,r,true);
        }
    }
    for(r=[0:1]) {
        z=panel_z(r)+(r==0 ? -6 : 7)*explode;
        color(r==0?red:greige) {
            translate([-28*explode,0,0]) left(wall,z) end_wall(r);
            translate([28*explode,0,0]) right(wall,z) end_wall(r,true);
        }
    }
}

module angle_stock(length,w=angle_size,t=2) {
    extrude_x([[0,0],[w,0],[w,t],[t,t],[t,w],[0,w]],length);
}

module body_metal(explode=0) {
    color(metal) translate([0,0,-12*explode]) {
        for(p=[[wall,wall,0],[body_width-wall,wall,90],
               [body_width-wall,body_depth-wall,180],[wall,body_depth-wall,270]])
            translate([p.x,p.y,wall]) rotate([0,0,p.z])
                multmatrix([[0,1,0,0],[0,0,1,0],[1,0,0,0],[0,0,0,1]])
                    angle_stock(wall_rail_length);

        for(p=[[wall,wall,0,body_width-2*wall],
               [body_width-wall,body_depth-wall,180,body_width-2*wall],
               [wall,body_depth-wall,-90,side_width],
               [body_width-wall,wall,90,side_width]])
            translate([p.x,p.y,wall]) rotate([0,0,p.z]) angle_stock(p[3]);

        for(c=[1:bays-1]) {
            x=c*pw;
            box(x-flat_join_w/2,20,wall,flat_join_w,body_depth-40,2);
            for(r=[0:1],y=[wall,body_depth-wall-2])
                box(x-flat_join_w/2,y,panel_levels[r]+12,flat_join_w,2,panel_h(r)-24);
        }
        for(c=[0:bays-1],y=[wall,body_depth-wall-2])
            box(c*pw+16,y,brick_line-flat_join_w/2,pw-32,2,flat_join_w);
        for(x=[wall,body_width-wall-2])
            box(x,wall+16,brick_line-flat_join_w/2,2,side_width-32,flat_join_w);
    }
}

module roof_tile(c) {
    run=roof_rear-roof_front;
    w=roof_end(c)-roof_x(c);
    difference() {
        extrude_x([[0,0],[run,0],[run,roof_top_at(roof_rear)-lid_z],
                   [0,roof_thickness]],w);
        for(s=[c*pw,(c+1)*pw])
            if(s>0 && s<body_width)
                for(global_y=roof_join_screws) {
                    x=s+(s==c*pw ? roof_join_offset : -roof_join_offset)-roof_x(c);
                    y=global_y-roof_front;
                    cap=roof_top_at(global_y)-lid_z;
                    hole_z(x,y,cap+1);
                    translate([x,y,cap-2.03])
                        cylinder(d1=m4_clearance,d2=m4_head_d,h=2.23);
                }
        if(c==1)
            for(x=[body_width/2-27,body_width/2+27])
                hole_z(x-roof_x(c),4,roof_thickness+1,3.5);
        // A shallow underside kerf breaks water's return path along the rear edge.
        box(-eps,run-2.7,-eps,w+2*eps,1.2,1.2);
    }
}

module seam_cap() {
    w=25;
    l=(roof_rear-roof_front)/cos(roof_pitch);
    rotate([90,0,0]) translate([0,0,-l]) linear_extrude(height=l)
        polygon([[0,0],[w,0],[w-2,1.65],[2,1.65]]);
}

module eave_apron(length) {
    // Printed with the broad fascia face on the bed.
    extrude_x([[0,0],[drip_depth,0],[drip_depth,5.1],[drip_depth-2.4,5.1],
               [drip_depth-2.4,3],[0.85,3],[0,2.15]],length);
}

module apron_at(x,y,length,z,angle) {
    translate([x,y,z-drip_depth]) rotate([0,0,angle]) mirror([0,0,1]) rotate([-90,0,0])
        eave_apron(length);
}

module lid(explode=0) {
    translate([0,0,63*explode]) {
        for(c=[0:bays-1]) {
            xshift=(c-1)*18*explode;
            color(slate) translate([roof_x(c)+xshift,roof_front,lid_z]) roof_tile(c);
            edge_lo=c==0 ? -main_overhang : c*pw;
            edge_hi=c==bays-1 ? roof_edge_x : (c+1)*pw;
            color(white) {
                if(c==1) {
                    end_width=(pw-74)/2;
                    apron_at(edge_lo,roof_front,end_width,lid_z,0);
                    apron_at(edge_hi-end_width,roof_front,end_width,lid_z,0);
                } else apron_at(edge_lo+xshift,roof_front,edge_hi-edge_lo,lid_z,0);
            }
        }
        color(white) {
            side_start=roof_front+7.1;
            side_end=body_depth+0.5;
            apron_at(roof_edge_x+18*explode,side_start,side_end-side_start,lid_z,90);
            apron_at(-main_overhang-18*explode,side_end,side_end-side_start,lid_z,-90);
        }
        for(c=[1:bays-1]) {
            x=c*pw;
            color(slate) translate([x-12.5,roof_front,roof_top_at(roof_front)+11*explode])
                rotate([roof_pitch,0,0]) seam_cap();
            if(show_hardware) color(metal)
                box(x-11.5,12,lid_z-2-11*explode,23,124,2);
        }
        color(white) translate([body_width/2-37,roof_front-8,lid_z-10-8*explode])
            lid_pull();
        roof_chimney(explode);
    }
}

module moving_hinge(explode=0) {
    color(metal) box((body_width-hinge_length)/2,hinge_axis_y-hinge_width/2,
                     lid_z-1.5+63*explode,hinge_length,hinge_width/2-1.8,1.5);
}

module fixed_hinge(explode=0,show_barrel=true) {
    color(metal) translate([0,18*explode,0]) {
        // A rear aluminum angle carries the fixed stainless hinge leaf.
        translate([18,body_depth,lid_z-hinge_angle_drop])
            mirror([0,0,1]) angle_stock(body_width-36,38,3);
        box((body_width-hinge_length)/2,hinge_axis_y+2.1,lid_z-hinge_angle_drop,
            hinge_length,hinge_width/2-2.1,hinge_angle_drop);
        box((body_width-hinge_length)/2,hinge_axis_y+1.8,lid_z,
            hinge_length,hinge_width/2-1.8,1.5);
        if(show_barrel)
            translate([(body_width-hinge_length)/2,hinge_axis_y,hinge_z])
                rotate([0,90,0]) cylinder(d=hinge_barrel_d,h=hinge_length);
    }
}

module lid_pull() {
    difference() {
        edge_round_box(74,16,10,1.4);
        translate([8,-0.5,-eps]) edge_round_box(58,4.5,4.7,1.2);
        for(x=[10,64]) hole_z(x,12,10,3.5);
    }
}

function rotated_yz(y,z,a) = [
    hinge_axis_y+(y-hinge_axis_y)*cos(a)+(z-hinge_z)*sin(a),
    hinge_z-(y-hinge_axis_y)*sin(a)+(z-hinge_z)*cos(a)
];
function stay_bottom() = [stay_x,stay_body_y,stay_body_z];
function stay_top(a) = let(p=rotated_yz(stay_lid_y,lid_z-5,a)) [stay_x,p.x,p.y];

module closure_refs(angle) {
    color(metal) {
        for(x=[80,body_width-80]) {
            box(x-9,wall,wall_top-25,18,13,11);
            around([0,hinge_axis_y,hinge_z],[-angle,0,0])
                box(x-5,12,lid_z-13,10,5,13);
        }
        translate(stay_bottom()) sphere(d=5);
        translate(stay_top(angle)) sphere(d=5);
        if(angle>0)
            hull() {
                translate(stay_bottom()) sphere(d=4);
                translate(stay_top(angle)) sphere(d=4);
            }
    }
}

module mount_wall_plate() {
    x=mount_plate_x();
    difference() {
        box(x,wall_plane-plate_thickness,mount_anchor_z-plate_height/2,
            plate_width,plate_thickness,plate_height);
        for(gx=[body_width/2-mount_hole_pitch/2,body_width/2+mount_hole_pitch/2])
            hole_y(gx,wall_plane-plate_thickness,mount_anchor_z,plate_thickness,mount_hole_d);
        for(gx=plate_fix_x)
            hole_y(gx,wall_plane-plate_thickness,plate_fix_z,plate_thickness,m5_clearance);
    }
}

module mount_hardware(explode=0) {
    color(metal) difference() {
        box(mount_plate_x(),body_depth-wall-3-12*explode,plate_fix_z-12,
            plate_width,3,24);
        for(x=plate_fix_x)
            hole_y(x,body_depth-wall-3-12*explode,plate_fix_z,3,m5_clearance);
    }
    color(metal) translate([0,29*explode,0]) {
        mount_wall_plate();
        spacer=wall_plane-plate_thickness-body_depth;
        for(x=plate_fix_x)
            difference() {
                translate([x,body_depth,plate_fix_z]) rotate([-90,0,0])
                    cylinder(d=mount_spacer_d,h=spacer);
                hole_y(x,body_depth,plate_fix_z,spacer,m5_clearance);
            }
        for(x=[28,body_width-28])
            difference() {
                translate([x,body_depth,42]) rotate([-90,0,0])
                    cylinder(d=18,h=wall_plane-body_depth);
                hole_y(x,body_depth,42,wall_plane-body_depth,m5_clearance);
            }
    }
}

module wall_peg_coupon() {
    difference() {
        edge_round_box(67,30,wall);
        for(i=[0:4])
            hole_z(9+12*i,15,wall,4.1+0.2*i);
    }
}

module rim_coupon() {
    for(i=[0:2])
        translate([0,14*i,0]) rim_cap(29,0.15+0.10*i);
    translate([0,43,0]) cube([29,wall,15]);
}

module gasket_coupon() {
    for(i=[0:2])
        translate([0,15*i,0]) {
            rim_cap(32);
            box(35,0,0,20,10,1.8+0.2*i);
        }
}

module hinge_coupon() {
    roof_run=53;
    difference() {
        extrude_x([[0,0],[roof_run,0],[roof_run,6],[0,roof_thickness]],80);
        for(i=[0:3]) hole_z(11+17*i,44,7,3.2+0.25*i);
    }
}
