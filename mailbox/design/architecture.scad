module glazing(w,h) { edge_round_box(w-0.55,h-0.55,1.8,0.8); }

module frame(w,h,style="pair") {
    columns=style=="pair" ? 2 : 1;
    t=sash_border;
    opening=(w-(columns+1)*t)/columns;
    fret=1.05;
    difference() {
        edge_round_box(w,h,2.9,0.85);
        for(c=[0:columns-1]) {
            x=t+c*(opening+t);
            if(style=="picture")
                box(x,t,-eps,opening,h-2*t,3);
            else if(style=="storm") {
                box(x,t,-eps,opening,(h-2*t)/2-0.9,3);
                box(x,h/2+0.9,-eps,opening,(h-2*t)/2-0.9,3);
            } else {
                box(x,t,-eps,opening,h/2-t-0.8,3);
                for(i=[0:2], j=[0:1]) {
                    cell_w=(opening-2*fret)/3;
                    cell_h=(h/2-t-1.5-fret)/2;
                    box(x+i*(cell_w+fret),h/2+0.9+j*(cell_h+fret),-eps,cell_w,cell_h,3);
                }
            }
        }
    }
}

module sash_at(x,y,z,w,h,style="pair") {
    color(slate) front(x+0.275,y,z+0.275) glazing(w,h);
    color(white) front(x,y-1.45,z) frame(w,h,style);
}

module shutter(h) {
    difference() {
        edge_round_box(shutter_w,h,2.65,0.85);
        for(y=[4:2.3:h-3.1])
            if(abs(y-h/2)>1.9)
                translate([1.8,y,2.65])
                    extrude_x([[0,eps],[0,-0.72],[1.0,eps]],shutter_w-3.6);
    }
}

module window_group(cx,y,z,w,h) {
    x=cx-w/2;
    sash_at(x,y,z,w,h);
    for(gx=[x-shutter_w-4,x+w+4]) color(red) front(gx,y,z) shutter(h);
}

function bay_outline() = [[0,0],[(bay_w-bay_mid)/2,bay_proj],
                          [(bay_w+bay_mid)/2,bay_proj],[bay_w,0]];
module bay_core() {
    hull() {
        box(0,0,0,bay_w,bay_eave-bay_z,0.6);
        box((bay_w-bay_mid)/2,0,bay_proj-0.6,bay_mid,bay_eave-bay_z,0.6);
    }
}

module bay_lower() {
    w=bay_mid-4;
    h=bay_sill-bay_z-4;
    difference() {
        edge_round_box(w,h,2.4);
        for(y=[4.5:5.8:h-2]) box(-eps,y,1.85,w+2*eps,0.7,0.7);
    }
}

module bay_roof() {
    lower=[[0,4],[35,-bay_proj-6],[bay_w-35,-bay_proj-6],[bay_w+10,4]];
    upper=[[20,5],[56,-11],[bay_w-46,-11],[bay_w-10,5]];
    hull() {
        linear_extrude(height=2.2) polygon(lower);
        translate([0,0,bay_roof_rise-1.2]) linear_extrude(height=1.2) polygon(upper);
    }
}

module bay_fascia() {
    linear_extrude(height=4.4)
        polygon([[0,5],[35,-bay_proj-6],[bay_w-35,-bay_proj-6],[bay_w+10,5]]);
}

module bay_details(explode=0) {
    x=bay_center-bay_w/2;
    translate([x,-30*explode,0]) {
        color(greige) front(0,0.08,bay_z) bay_core();
        color(greige) front((bay_w-bay_mid)/2+2,-bay_proj+0.05-12*explode,bay_z+2) bay_lower();
        for(panel=[0:2]) {
            a=bay_outline()[panel];
            b=bay_outline()[panel+1];
            width=panel==1 ? bay_mid-4 : 32;
            rotation=atan2(a.y-b.y,b.x-a.x);
            translate([a.x,-a.y-11*explode,bay_sill]) rotate([0,0,rotation])
                sash_at(2,0.1,0,width,83,panel==1?"picture":"sash");
        }
        color(white) translate([-5,0,bay_eave-4+7*explode]) bay_fascia();
        color(slate) translate([-5,0,bay_eave+16*explode]) bay_roof();
    }
}

module door_slab() {
    edge_round_box(door_w,door_h,2.8,1.15);
}

module porch_header() {
    linear_extrude(height=2.8)
        polygon([[0,0],[porch_w,0],[porch_w/2,porch_peak-porch_spring]]);
}

module porch_roof() {
    run=porch_d+2;
    rise=porch_peak-porch_spring;
    linear_extrude(height=run)
        polygon([[-2,0],[porch_w/2,rise+3],[porch_w+2,0],
                 [porch_w+2,3],[porch_w/2,rise+6],[-2,3]]);
}

module porch_fascia() {
    rise=porch_peak-porch_spring;
    linear_extrude(height=2.8)
        polygon([[0,0],[porch_w/2,rise+3],[porch_w,0],
                 [porch_w-6,0],[porch_w/2,rise-1.7],[6,0]]);
}

module porch_post() {
    union() {
        translate([1.5,6,0]) edge_round_box(7,120,7,1.1);
        edge_round_box(10,9,9,1);
        translate([0,122,0]) edge_round_box(10,9,9,1);
    }
}

module porch_step() {
    union() {
        edge_round_box(porch_w,porch_d,5,1.7);
        translate([3,7,4.7]) edge_round_box(porch_w-6,porch_d-8,5,1.4);
    }
}

module portico(explode=0) {
    translate([porch_start,-29*explode,0]) {
        x=(porch_w-door_w)/2;
        color(red) front(x,0.1,24) door_slab();
        sash_at(x+4,-2.3,28,door_w-8,door_h-8,"storm");
        color(slate) translate([0,-porch_d,20-8*explode]) porch_step();
        for(px=[8,porch_w-18]) color(white) front(px,-porch_d+11,29) porch_post();
        color(greige) front(0,-porch_d+3,porch_spring+7*explode) porch_header();
        color(white) front(0,-porch_d+0.2,porch_spring+7*explode) porch_fascia();
        color(slate) front(0,1.6,porch_spring+12*explode) porch_roof();
    }
}

module fixed_architecture(explode=0) {
    for(cx=[body_width*0.28,body_width*0.72])
        window_group(cx,-21*explode,wall_top*0.729,sash_w,sash_h);
    bay_details(explode);
    portico(explode);
}

function wing_panel_h(r) = wing_levels[r+1]-wing_levels[r]-panel_gap/2;
function wing_panel_z(r) = wing_levels[r]+(r==0?0:panel_gap/2);
function wing_wall_depth() = body_depth-wing_setback-2*wall;

function wing_holes(r,width,side=false) =
    concat(
        [for(g=[50,116,191,253],v=[10,width-10])
            if(g>wing_panel_z(r) && g<wing_panel_z(r)+wing_panel_h(r))
                [v,g-wing_panel_z(r),m4_clearance]],
        [for(v=[width*0.30,width*0.70])
            [v,wing_split+(r==0?-stitch_offset:stitch_offset)-wing_panel_z(r),m4_clearance]],
        r==0 ? [for(v=[width/3,2*width/3]) [v,11,m4_clearance]] : []
    );

module wing_wall(r,finish="siding",side=false) {
    w=side?wing_wall_depth():wing_width;
    wall_panel(w,wing_panel_h(r),finish,wing_holes(r,w,side),0,wing_panel_z(r));
}

module wing_floor() {
    difference() {
        cube([wing_width-wall,wing_wall_depth(),wall]);
        for(x=[wing_width/3,2*wing_width/3],y=[11,wing_wall_depth()-11])
            hole_z(x,y,wall);
        for(x=[wing_width/3,2*wing_width/3]) hole_z(x,18,wall,drain_d);
    }
}

module wing_lid() {
    run=body_depth+5-wing_setback+6;
    w=wing_width+main_overhang;
    extrude_x([[0,0],[run,0],[run,roof_thickness+run*tan(roof_pitch)],
               [0,roof_thickness]],w);
}

module garage_door() {
    w=garage_door_w;
    h=garage_door_h;
    difference() {
        edge_round_box(w,h,2.9);
        for(y=[21,42,63,84]) box(2,y,2.26,w-4,1.1,0.72);
        for(i=[0:9]) {
            step=(w-14)/10;
            box(7+i*step,91,-eps,step-1.1,6+4*sin((i+0.5)*18),3);
        }
    }
}

module garage_door_glass() { edge_round_box(garage_door_w-9,16,1.7); }

module garage(explode=0) {
    x=body_width;
    y=wing_setback;
    translate([37*explode,0,0]) {
        for(r=[0:1]) {
            z=wing_panel_z(r);
            color(greige) front(x,y+wall-13*explode,z) wing_wall(r);
            color(greige) rear(x,body_depth-wall+11*explode,z) wing_wall(r,"flat");
            color(greige) translate([wing_width+12*explode,0,0]) right(y+wall,z)
                wing_wall(r,"siding",true);
        }
        color(slate) translate([x,y+wall,-13*explode]) wing_floor();
        color(slate) translate([x,y-6,wing_top+12*explode]) wing_lid();
        color(white) apron_at(x,y-6,wing_width+main_overhang,wing_top+12*explode,0);
        color(white) apron_at(x+wing_width+main_overhang,y+1,body_depth-y-1,wing_top+12*explode,90);
        window_group(x+wing_width*0.51,y-1-17*explode,207,garage_sash_w,garage_sash_h);
        gx=x+(wing_width-garage_door_w)/2;
        color(white) front(gx,y-1-18*explode,13) garage_door();
        color(slate) front(gx+4.5,y-0.85-16*explode,102) garage_door_glass();
        if(show_hardware) color(metal) {
            for(rx=[x,x+wing_width-wall],ry=[y+wall,body_depth-wall])
                translate([rx,ry,wall]) cube([2,10,wing_top-2*wall]);
            for(ry=[y+wall,body_depth-wall-2])
                box(x+19,ry,wing_split-flat_join_w/2,wing_width-38,2,flat_join_w);
        }
    }
}

module chimney_stack() {
    difference() {
        edge_round_box(chimney_w,chimney_d,chimney_h,0.85);
        box(3,3,-eps,chimney_w-6,chimney_d-6,chimney_h+2*eps);
        for(z=[6:6:chimney_h-3]) {
            for(y=[0,chimney_d-0.65]) box(-eps,y,z,chimney_w+2*eps,0.65,0.6);
            for(x=[0,chimney_w-0.65]) box(x,-eps,z,0.65,chimney_d+2*eps,0.6);
            offset_x=(round(z/6)%2)*5;
            for(x=[6+offset_x:10:chimney_w-3],y=[0,chimney_d-0.65])
                box(x,y,z,0.57,0.65,6);
        }
    }
}

module chimney_cap() {
    difference() {
        edge_round_box(chimney_w+4,chimney_d+4,4,1.3);
        box(2.2,2.2,2.85,chimney_w-0.4,chimney_d-0.4,1.2);
    }
}

module roof_chimney(explode=0) {
    translate([chimney_x,chimney_y,roof_top_at(chimney_y)-0.6+17*explode])
        rotate([roof_pitch,0,0]) {
            color(red) chimney_stack();
            color(white) translate([-2,-2,chimney_h+5*explode])
                translate([0,chimney_d+4,4]) rotate([180,0,0]) chimney_cap();
        }
}
