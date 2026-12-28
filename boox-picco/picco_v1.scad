// BOOX Picco pocket shields | mm | outside face on the bed, screen down.
// +Y is the top of the reader. Buttons sit on -X when looking at its back.
part = "assembly";  // [assembly,snap,slide,elastic,print_layout]
design = "snap";    // [snap,slide,elastic] selected assembly
version = 1;

// Reader envelope, excluding buttons. Confirm radius and control locations.
width = 62.54;
height = 105.48;
depth = 5.53;
corner = 5.5;
button_projection = 0.8; // illustrative, preview only
button_ranges = [[12,20],[28,49]]; // distances from top, preview only

// Interface. The flat lands contact only the outer strip of the bezel.
side_gap = 0.25;     // per edge
back_play = 0.25;
air_gap = 0.8;
land_width = 1.35;
land_end_margin = 1.5;
plate = 1.8;
wall = 1.25;
edge_bevel = 0.5;
stop_height = 3.4;   // above the bezel
stop_span = 14;      // along the short ends
side_return = 9.5;   // stop before the upper side button
push_opening = 30;   // space between the slide's two stops
stop_length = 22;

// Snap clips and slide rails
clip_center = 17;    // either side of short-edge center
clip_length = 10;
clip_wall = 1.05;
clip_bite = 0.45;    // overlap onto reader back
rail_bite = 0.85;
lip_base = 0.32;     // short ledge before 45 degree slope
tip_flat = 0.38;
lead_in = 0.55;
rail_margin = 1.5;
// Side-entry slide latch. Bend the tab toward +Y to release.
spring_length = 17;
spring_wall = 1.4;
spring_slot = 0.75;
catch_bite = 0.85;
catch_round = 0.45;
spring_root = 4;

// Elastic cradle. Thread a flat loop through the two ears.
band_width = 12;
band_thickness = 0.7; // preview
band_from_top = 63;
slot_length = band_width + 1.2;
slot_width = 2.2;
slot_offset = 0.75; // from device side
ear_wall = 1.65;
ear_flare = 5;
mark_size = 2.45;
mark_relief = 0.32;
layout_gap = 5;

/* [Hidden] */
eps = 0.02;
$fn = 48;
X = width/2;
Y = height/2;
rim = wall + side_gap;
seat = plate + air_gap;
back = seat + depth;
stop_z = seat + stop_height;
band_y = Y - band_from_top;
slot_x = X + slot_offset + slot_width/2;
ear_x = slot_x + slot_width/2 + ear_wall;
assert(corner > 0 && corner < min(X,Y) && min(plate-edge_bevel,wall,air_gap,side_gap)>0);
assert(clip_center+clip_length/2 < X-corner && clip_center-clip_length/2>0);
assert(slot_width > band_thickness && abs(band_y)+slot_length/2+ear_flare < Y-side_return);
assert(min(side_return,stop_span) > corner && stop_span < X && mark_size < stop_z-plate);
assert(lip_base < min(clip_bite,rail_bite)+side_gap && clip_wall<=wall);

module both() {
    children();
    mirror([1,0,0]) children();
}

module rounded(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}

module outline(extra) {
    rounded(width+2*extra,height+2*extra,corner+extra);
}

// The exposed bottom edge gets a small bevel for pockets and first-layer flare.
module panel() {
    hull() {
        linear_extrude(eps) outline(rim-edge_bevel);
        translate([0,0,edge_bevel]) linear_extrude(plate-edge_bevel) outline(rim);
    }
}

// Local +X and -X are opposite edges. For the slide, local +Y is the entry.
module lands(half_width,half_length) {
    both() translate([half_width+(side_gap-land_width)/2,0,plate-eps])
        linear_extrude(air_gap+eps)
            rounded(land_width+side_gap,2*(half_length-corner-land_end_margin),0.55);
}

// Cut a continuous curved wall down to just four short returns.
module corners() {
    translate([0,0,plate-eps]) linear_extrude(stop_z-plate+eps)
        intersection() {
            difference() {
                outline(rim);
                outline(side_gap);
            }
            both() for(s=[-1,1])
                translate([X+(rim-stop_span)/2,s*(Y+(rim-side_return)/2)])
                    rounded(stop_span+rim,side_return+rim,1);
        }
}

// Emboss on a vertical outside edge so the print bed and screen stay clear.
module stamp(x,y) {
    translate([x,y+eps,(plate+stop_z)/2]) rotate([90,0,0])
        linear_extrude(mark_relief+eps)
            text(str("v",version), size=mark_size, font="Liberation Sans:style=Bold",
                 valign="center", halign="center");
}

// Right-hand hook in XZ, clipped to a rounded footprint. The short shelf
// retains a square-edged back and the sloped top guides the reader in.
module hook(edge,center,span,gauge,bite) {
    inner = edge+side_gap;
    outer = inner+gauge;
    tip = edge-bite;
    z = back+back_play;
    lip = z+inner-tip-lip_base;
    top = lip+tip_flat+lead_in;
    intersection() {
        translate([0,center,0]) rotate([90,0,0]) linear_extrude(span+1,center=true)
            polygon([[inner,plate-eps],[outer,plate-eps],[outer,top-0.38],
                     [outer-0.38,top],[tip+lead_in,top],[tip,lip+tip_flat],
                     [tip,lip],[inner-lip_base,z],[inner,z]]);
        translate([(outer+tip)/2,center,0]) linear_extrude(top+1)
            rounded(outer-tip,span,0.5);
    }
}

module snap() {
    panel();
    lands(X,Y);
    // End clips double as length stops. Side buttons remain uncovered.
    rotate(90) both() for(s=[-1,1])
        hook(Y,s*clip_center,clip_length,clip_wall,clip_bite);
    // Only the long-side portions of the corners are needed for lateral location.
    intersection() {
        corners();
        both() translate([X-2,-Y-rim,0]) cube([rim+3,height+2*rim,stop_z+1]);
    }
    stamp(clip_center,-Y-side_gap-clip_wall);
}

// In this local frame the top of the device is on the right.
// The spring is isolated from the panel outside the reader footprint.
// A rounded tooth catches the trailing corner, away from the buttons.
spring_x = Y+side_gap+spring_slot;
spring_y = X-spring_length;
tooth_x = Y-catch_bite;
tooth_y = X-corner*(1-1/sqrt(2));
module spring_profile() {
    a = spring_x;
    b = a+spring_wall;
    d = a-tooth_x;
    f = spring_y;
    assert(tooth_y-d>f && tooth_y+d<X+rim);
    offset(r=catch_round) offset(delta=-catch_round)
            polygon([[Y+side_gap,f-spring_root],[Y+rim,f-spring_root],
                     [b,f],[b,X+rim],[a,X+rim],[tooth_x,tooth_y],
                     [a,tooth_y-d],[a,f],[Y+side_gap,f]]);
}

module slide() {
    rotate(90) {
        difference() {
            rotate(-90) panel();
            // Continue the relief around the tooth so it cannot fuse to the panel.
            translate([0,0,-eps]) linear_extrude(plate+2*eps) intersection() {
                translate([0,spring_y]) square([Y+spring_wall+rim+spring_slot,X]);
                offset(r=spring_slot) spring_profile();
            }
        }
        lands(Y,X);
        linear_extrude(stop_z) spring_profile();
        start = -X+corner+rail_margin;
        finish = spring_y-rail_margin;
        hook(Y,(start+finish)/2,finish-start,wall,rail_bite);
        mirror([1,0,0]) hook(Y,0,-2*start,wall,rail_bite);
        // Push only against the exposed body edge between these stops.
        both() translate([(push_opening+stop_length)/2,-X-side_gap-wall/2,plate-eps])
            linear_extrude(stop_z-plate+eps) rounded(stop_length,wall,0.55);
        stamp((push_opening+stop_length)/2,-X-rim);
    }
}

module ear() {
    translate([0,band_y,0]) linear_extrude(plate) hull() {
        translate([X-1,0]) rounded(2,slot_length+2*ear_flare,0.9);
        translate([slot_x,0]) rounded(slot_width+2*ear_wall,slot_length+2*ear_wall,2.5);
    }
}

module elastic() {
    difference() {
        union() {
            panel();
            both() ear();
        }
        both() translate([slot_x,band_y,-eps]) linear_extrude(plate+2*eps)
            rounded(slot_width,slot_length,slot_width/2-eps);
    }
    lands(X,Y);
    corners();
    stamp(X-(stop_span+corner)/2,-Y-rim);
}

// Reference geometry only. OpenSCAD's % modifier excludes it from F6 and STL.
module reader() {
    color("Gainsboro") translate([0,0,seat]) linear_extrude(depth) outline(0);
    color("DimGray") for(b=button_ranges)
        translate([-X-button_projection,Y-b[1],seat+depth/3])
            cube([button_projection+eps,b[1]-b[0],depth/3]);
}

module strap() {
    color("Coral") translate([0,band_y,0]) rotate([90,0,0])
        linear_extrude(band_width,center=true) difference() {
            offset(delta=band_thickness) translate([-slot_x+band_thickness/2,0])
                square([2*slot_x-band_thickness,back]);
            translate([-slot_x+band_thickness/2,0]) square([2*slot_x-band_thickness,back]);
        }
}

module shield(name) {
    if(name=="snap") snap();
    else if(name=="slide") slide();
    else if(name=="elastic") elastic();
    else assert(false,str("Unknown shield: ",name));
}

if(part=="assembly") {
    shield(design);
    %reader();
    if(design=="elastic") %strap();
} else if(part=="print_layout") {
    translate([-width-2*rim-layout_gap,0,0]) snap();
    slide();
    translate([X+rim+mark_relief+layout_gap+ear_x,0,0]) elastic();
} else shield(part);
