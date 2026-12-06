// [asset ID, print count, PETG color, printable module family, column, row]
parts=[
    ["front-brick-L",1,"red","front",0,0],
    ["front-brick-C",1,"red","front",1,0],
    ["front-brick-R",1,"red","front",2,0],
    ["front-siding-L",1,"greige","front",0,1],
    ["front-siding-C",1,"greige","front",1,1],
    ["front-siding-R",1,"greige","front",2,1],
    ["back-lower-L",1,"greige","back",0,0],
    ["back-lower-C",1,"greige","back",1,0],
    ["back-lower-R",1,"greige","back",2,0],
    ["back-upper-L",1,"greige","back",0,1],
    ["back-upper-C",1,"greige","back",1,1],
    ["back-upper-R",1,"greige","back",2,1],
    ["left-brick",1,"red","ends",0,0],
    ["left-siding",1,"greige","ends",0,1],
    ["right-brick",1,"red","ends",1,0],
    ["right-siding",1,"greige","ends",1,1],
    ["floor-L",1,"slate","floor",0,0],
    ["floor-C",1,"slate","floor",1,0],
    ["floor-R",1,"slate","floor",2,0],
    ["mail-floor-rack",3,"slate","rack",0,0],
    ["rim-front-back",6,"white","rim",0,0],
    ["rim-sides",2,"white","rim",1,0],
    ["main-roof-L",1,"slate","roof",0,0],
    ["main-roof-C",1,"slate","roof",1,0],
    ["main-roof-R",1,"slate","roof",2,0],
    ["main-roof-seam-cap",2,"slate","seam",0,0],
    ["main-front-eave-end",2,"white","eave",0,0],
    ["main-front-eave-center",2,"white","eave",1,0],
    ["main-side-eave",2,"white","eave",2,0],
    ["roof-pull",1,"white","pull",0,0],
    ["upper-sash-frame",2,"white","window",0,0],
    ["upper-sash-glazing",2,"slate","window",0,1],
    ["upper-shutter",4,"red","window",2,0],
    ["wing-sash-frame",1,"white","window",1,0],
    ["wing-sash-glazing",1,"slate","window",1,1],
    ["wing-shutter",2,"red","window",2,1],
    ["bay-core",1,"greige","bay",0,0],
    ["bay-siding",1,"greige","bay",1,0],
    ["bay-center-frame",1,"white","bay",2,0],
    ["bay-center-glazing",1,"slate","bay",2,1],
    ["bay-side-frame",2,"white","bay",3,0],
    ["bay-side-glazing",2,"slate","bay",3,1],
    ["bay-eave",1,"white","bay",4,0],
    ["bay-roof",1,"slate","bay",5,0],
    ["entry-door",1,"red","porch",0,0],
    ["entry-storm-frame",1,"white","porch",1,0],
    ["entry-storm-glazing",1,"slate","porch",1,1],
    ["entry-gable",1,"greige","porch",2,0],
    ["entry-gable-trim",1,"white","porch",3,0],
    ["entry-roof",1,"slate","porch",4,0],
    ["entry-post",2,"white","porch",5,0],
    ["entry-step",1,"slate","porch",6,0],
    ["wing-front-lower",1,"greige","wing",0,0],
    ["wing-front-upper",1,"greige","wing",0,1],
    ["wing-back-lower",1,"greige","wing",1,0],
    ["wing-back-upper",1,"greige","wing",1,1],
    ["wing-side-lower",1,"greige","wing",2,0],
    ["wing-side-upper",1,"greige","wing",2,1],
    ["wing-floor",1,"slate","wing",3,0],
    ["wing-roof",1,"slate","wing",4,0],
    ["wing-front-eave",1,"white","eave",3,0],
    ["wing-side-eave",1,"white","eave",4,0],
    ["wing-garage-door",1,"white","wing",5,0],
    ["wing-garage-glazing",1,"slate","wing",5,1],
    ["chimney-brick",1,"red","chimney",0,0],
    ["chimney-cap",1,"white","chimney",1,0],
    ["calibration-fastener",1,"slate","coupon",0,0],
    ["calibration-rim",1,"slate","coupon",1,0],
    ["calibration-gasket",1,"slate","coupon",2,0],
    ["calibration-hinge",1,"slate","coupon",3,0],
    ["calibration-roof-seam",1,"slate","coupon",4,0]
];

module roof_seam_coupon() {
    for(x=[0,37]) difference() {
        box(x,0,0,36.65,32,roof_thickness);
        hole_z(x+(x==0?30:7),12,roof_thickness);
        hole_z(x+(x==0?30:7),23,roof_thickness);
    }
    box(0,38,0,25,32,1.65);
    box(30,38,0,23,32,2);
}

module print_part(id) {
    rows=[for(asset=parts) if(asset[0]==id) asset];
    assert(len(rows)==1,str("Unknown printable model: ",id));
    family=rows[0][3];
    c=rows[0][4];
    r=rows[0][5];

    if(family=="front" || family=="back") main_wall(c,r,family=="back");
    else if(family=="ends") end_wall(r,c==1);
    else if(family=="floor") floor_panel(c);
    else if(family=="rack") rack();
    else if(family=="rim") rim_cap(c==0?pw:body_depth-2*rim_inset);
    else if(family=="roof") roof_tile(c);
    else if(family=="seam") seam_cap();
    else if(family=="eave") eave_apron([
        pw+main_overhang,(pw-74)/2,body_depth+0.5-(roof_front+7.1),
        wing_width+main_overhang,body_depth-wing_setback-1
    ][c]);
    else if(family=="pull") lid_pull();
    else if(family=="window") {
        w=c==0?sash_w:garage_sash_w;
        h=c==0?sash_h:garage_sash_h;
        if(c==2) shutter(r==0?sash_h:garage_sash_h);
        else if(r==0) frame(w,h);
        else glazing(w,h);
    } else if(family=="bay") {
        if(c==0) bay_core();
        else if(c==1) bay_lower();
        else if(c==2 || c==3) {
            w=c==2?bay_mid-4:32;
            if(r==0) frame(w,83,c==2?"picture":"sash");
            else glazing(w,83);
        } else if(c==4) translate([0,bay_proj+6,0]) bay_fascia();
        else translate([0,bay_proj+6,0]) bay_roof();
    } else if(family=="porch") {
        if(c==0) door_slab();
        else if(c==1 && r==0) frame(door_w-8,door_h-8,"storm");
        else if(c==1) glazing(door_w-8,door_h-8);
        else if(c==2) porch_header();
        else if(c==3) porch_fascia();
        else if(c==4) translate([2,0,0]) porch_roof();
        else if(c==5) porch_post();
        else porch_step();
    } else if(family=="wing") {
        if(c<3) wing_wall(r,c==1?"flat":"siding",c==2);
        else if(c==3) wing_floor();
        else if(c==4) wing_lid();
        else if(r==0) garage_door();
        else garage_door_glass();
    } else if(family=="chimney") {
        if(c==0) chimney_stack();
        else chimney_cap();
    } else if(family=="coupon") {
        if(c==0) wall_peg_coupon();
        else if(c==1) rim_coupon();
        else if(c==2) gasket_coupon();
        else if(c==3) hinge_coupon();
        else roof_seam_coupon();
    }
}
