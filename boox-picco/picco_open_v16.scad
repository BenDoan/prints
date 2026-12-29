// Picco v16 | reversible extended rails with Windfield | all dimensions in mm
// Bottom edge enters first from +Y. The flat shield prints at Z=0.
part = "assembly"; // [assembly,open,print_layout]
reading = false;   // true shows the screen, false shields it
withdrawal = 0;    // [0:1:110] preview only
version = 16;

// Total XY corrections from the loose test print, in mm (not per edge).
// Set both to zero to restore nominal dimensions. The preview uses the
// compensated envelope, so it cannot verify fit on a different printer.
nominal_width = 62.54;
nominal_height = 105.48;
width_correction = 1.0;
length_correction = 1.0;
depth = 5.53;
corner = 5.5;      // estimated plan radius
side_gap = 0.25;   // per side, unchanged from v4
end_gap = 0.25;
back_play = 0.22;
plate = 3.0;
air_gap = 0.8;
land_width = 1.4;  // overlap with the outer bezel
land_margin = 1.5;
lip_overlap = 0.65;
lip_shelf = 0.34;  // short horizontal ledge followed by a 45 degree slope
lip_thickness = 0.6;
rim = 2.6;         // body edge to outside wall
edge_bevel = 1.1;  // 45 degree bed edge blending into the wall
edge_roll = 0.65;   // radius across the exposed shoulders
land_round = 0.26;
funnel_length = 5;
funnel_flare = 0.85; // added clearance per side at the mouth
lip_lead = 4;
top_radius = 1.95;
// Extend only the insertion end by the observed v5 overhang.
mouth_extension = 3;
mouth_trim = 1.5;  // original v5 offset from the calibrated preview
mouth_radius = 4;
entry_round = 2.2; // round the low guides at the opening
thumb_width = 34; // includes both blended shoulders
thumb_flat = 13; // 2 mm extra per side, same shoulder curves as v6
thumb_height = 0.20; // stop height above the bezel at the center

// Reversible, so both upper sides need button clearance.
// The controls are estimates from photos. Measure before relying on this fit.
power_access = 20; // clear length down from the seated reader top on each side
ramp_length = 5;   // transition below the open power button area
button_ranges = [[12,20],[28,49]]; // distances down from top
button_projection = 0.8;
button_z = 1.8;    // from nearest broad face
button_clearance = 0.75;  // beyond button projection
sill_height = 0.4;        // above the bezel seat

// In-plane PLA spring fingers in the lower rails. Positive grip is the
// intended outward movement per side at the widest point of the reader.
// Midpoints of the v4 and v5 spring dimensions, with the same pad overlap.
left_grip = 0.15;   // -X, seen looking down at the open sleeve
right_grip = 0.15;  // +X
finger_length = 19.875;
root_diameter = 1.00;
tip_from_bottom = 8.3; // shift the entire v7 spring 4.5 mm toward the stop
flex_slot = 0.8;
pad_inset = 3.325;
pad_radius = 11.5;
pad_height = 3;
pad_flat = 1.1; // halfway between v4's 2.2 mm contact and the rounded v5 tip

// Measured lower-left switch position and projection. Length and thickness estimated.
// The mirrored relief starts below its lowest position and runs to the mouth.
switch_from_bottom = 23;
switch_length = 6;
switch_projection = 0.5;
switch_thickness = 2.2;
channel_start = 20;  // bottom edge to start of the channel
switch_clearance = 0.55;

// A single tactile hollow opposite the version mark.
dimple_diameter = 4.4;
dimple_depth = 0.7;

// Windfield on the bed face. Set depth to zero for a smooth exterior.
texture_depth = 0.2;
dash_length = 3.15;     // includes both round ends
dash_width = 1;
dash_pitch = 3.6;       // row and column spacing
dash_stagger = 0.9;     // alternate rows shift in opposite directions
texture_border = 1.9;   // minimum setback from the outside wall
slot_margin = 1.15;     // protect both spring slots and their roots
wind_scale = 1;         // larger values make the swirls broader

mark_size = 2.5;
mark_relief = 0.32;
mark_x = 20.45;


/* [Hidden] */
eps = 0.01;
$fn = 64;
width = nominal_width - width_correction;
height = nominal_height - length_correction;
X = width/2;
Y = height/2;
seat = plate+air_gap;
back = seat+depth;
room = max(button_projection+button_clearance,switch_projection+switch_clearance);
mouth = Y-mouth_trim+mouth_extension;
cut_end = mouth+rim; // keep pocket and channels open beyond the new end
entry = mouth-mouth_radius;
rail_end = Y-end_gap-power_access;
lip_end = rail_end-ramp_length;
under = back+back_play;
cap = under+side_gap+lip_overlap-lip_shelf+lip_thickness;
thumb_floor = seat+thumb_height;
finger_end = -Y+tip_from_bottom;
channel_low = seat+sill_height;
channel_high = under-(room-side_gap);
switch_z = seat+(depth-switch_thickness)/2;
mark_z = (plate+cap-top_radius)/2;
assert(mark_x+dimple_diameter/2<X-corner);
assert(dimple_depth+1<rim-end_gap && mark_z-dimple_diameter/2>edge_bevel*sqrt(2));
assert(texture_depth>=0 && texture_depth<=plate-1.6);
assert(dash_pitch>dash_length && dash_length>dash_width && dash_width>0);
assert(texture_border>edge_bevel && slot_margin>=1 && wind_scale>0);
assert(dash_stagger>=0 && dash_stagger<dash_pitch/2);
assert(room>side_gap && rim-room>=1);
assert(channel_low<switch_z && switch_z+switch_thickness<channel_high);
assert(channel_low<seat+button_z && back-button_z<channel_high);
assert(button_z<depth/2 && sill_height>0);
assert(channel_start+end_gap<switch_from_bottom);
assert(tip_from_bottom-flex_slot>corner);
assert(root_diameter>flex_slot && root_diameter<land_width+side_gap);
assert(thumb_flat>0 && thumb_flat<thumb_width && edge_roll<air_gap);
assert(funnel_flare+side_gap+edge_roll<rim && funnel_length>0);
assert(land_round<air_gap && 2*land_round<land_width);
assert(finger_end+finger_length<lip_end-lip_lead);
assert(lip_lead>0 && ramp_length>0 && power_access>0);
assert(rail_end<entry-funnel_length && mouth_radius>max(edge_bevel,top_radius));
assert(corner < min(X,Y) && side_gap>0 && end_gap>0 && air_gap>0);
assert(plate>edge_bevel && top_radius<rim+lip_overlap && lip_shelf<side_gap+lip_overlap);
assert(thumb_width/2+mark_size<mark_x);
assert(mark_x+mark_size<X-corner && land_width>lip_overlap);
for(b=button_ranges) assert(b[0]<b[1] && b[1]+end_gap<height-channel_start);

module pair() {
    children();
    mirror([1,0,0]) children();
}

// A convex outline with independent corner radii at the two ends.
module footprint(inset=0) {
    hull() pair() {
        translate([X-corner,-Y+corner]) circle(r=corner+rim-inset);
        translate([X+rim-mouth_radius,mouth-mouth_radius]) circle(r=mouth_radius-inset);
    }
}
module slice(z,inset) {
    translate([0,0,z]) linear_extrude(eps) footprint(inset);
}
module shell() {
    hull() {
        slice(0,edge_bevel);
        // Tangent blend from the printable chamfer to the vertical side.
        for(a=[45:-9:0])
            slice(edge_bevel*(sqrt(2)-sin(a)),edge_bevel*(1-cos(a)));
        for(a=[0:10:90])
            slice(cap-top_radius+top_radius*sin(a)-eps,top_radius*(1-cos(a)));
    }
}

// The pocket continues out through the mouth. The small overhanging lip
// sits over the edge of the bezel in reading mode and over the back in carry.
module pocket_slice(z,reduction) {
    translate([0,0,z]) linear_extrude(eps) hull() pair() {
        translate([X-corner,-Y+corner-end_gap+side_gap])
            circle(r=corner+side_gap-reduction);
        translate([X+side_gap-reduction-eps,cut_end]) square(eps);
    }
}
module pocket() {
    hull() {
        pocket_slice(plate,0);
        pocket_slice(under-eps,0);
    }
    hull() {
        pocket_slice(under-eps,lip_shelf);
        pocket_slice(cap-lip_thickness,side_gap+lip_overlap);
    }
    hull() {
        pocket_slice(cap-lip_thickness-eps,side_gap+lip_overlap);
        pocket_slice(cap-0.25,side_gap+lip_overlap);
    }
    hull() {
        pocket_slice(cap-0.25-eps,side_gap+lip_overlap);
        pocket_slice(cap+eps,side_gap+lip_overlap-0.25);
    }
}

// A cosine ramp has horizontal tangents at both ends. Round the outside
// shoulder by sweeping the profile along a quarter circle across the wall.
// Each ring is a closed, planar polygon in the local XZ plane.
function ease(t) = (1-cos(180*t))/2;
module shoulder_cut(profile, outer, inner) {
    tracks = concat([[outer-eps,edge_roll]],
        [for(a=[90:-15:0]) [outer+edge_roll*(1-sin(a)),edge_roll*(1-cos(a))]],
        [[inner,0]]);
    n = len(profile)+2;
    m = len(tracks);
    points = [for(t=tracks) each concat(
        [for(p=profile) [p.x,t.x,p.y-t.y]],
        [[profile[n-3].x,t.x,cap+2],[profile[0].x,t.x,cap+2]])];
    polyhedron(points,concat(
        [[for(j=[n-1:-1:0]) j],[for(j=[0:n-1]) (m-1)*n+j]],
        [for(i=[0:m-2], j=[0:n-1]) let(k=(j+1)%n)
            each [[i*n+j,i*n+k,(i+1)*n+k],
                  [i*n+j,(i+1)*n+k,(i+1)*n+j]]]),convexity=6);
}

// End the tall rails below the power button. Low guides continue to the mouth.
module power_opening() {
    high = cap+0.1;
    curve = concat([for(i=[0:24])
        [lip_end+i*ramp_length/24,high-(high-channel_low)*ease(i/24)]],
        [[cut_end,channel_low]]);
    pair() rotate([0,0,90]) shoulder_cut(curve,-X-rim,-X+lip_overlap+1);
}

// Flare the sill and ease the retaining lips back at the insertion end.
module funnels() {
    pair() {
        translate([0,0,plate]) linear_extrude(channel_low-plate+eps)
            polygon(concat([[X,entry-funnel_length],[X,cut_end],[X+side_gap+funnel_flare,cut_end]],
                [for(i=[12:-1:0]) [X+side_gap+funnel_flare*ease(i/12),
                                    entry-funnel_length+funnel_length*i/12]]));
        translate([0,0,under-eps]) linear_extrude(cap-under+2*eps)
            polygon(concat([[X-lip_overlap-1,lip_end-lip_lead],
                            [X-lip_overlap-1,cut_end],[X+side_gap,cut_end]],
                [for(i=[12:-1:0]) [X-lip_overlap+(lip_overlap+side_gap)*ease(i/12),
                                    lip_end-lip_lead+lip_lead*i/12]]));
    }
}

// Both sets of controls slide through the same mirrored channels.
// The 45 degree roofs support the lips without bridging the button spans.
module control_channels() {
    pair() translate([0,cut_end,0]) rotate([90,0,0])
        linear_extrude(cut_end+Y-channel_start)
            polygon([[X,channel_low],[X+room,channel_low],
                     [X+room,channel_high],[X+side_gap,under],[X,under]]);
}

// End each rail before the outline narrows into the mouth corners.
// A circular runout on top and a small ramp at the foot remove sharp tips.
module entry_trim() {
    end = entry;
    high = channel_low;
    r = min(entry_round,(high-plate)/2);
    translate([-X-rim-1,0,0]) rotate([90,0,90])
        linear_extrude(width+2*rim+2) polygon(concat(
            [[end+r,plate],[end,plate+r]],
            [for(a=[0:6:90]) [end-r+r*cos(a),high-r+r*sin(a)]],
            [[end-r,cap+1],[cut_end,cap+1],[cut_end,plate]]));
}

// A broad, low thumb rest with tangent shoulders. Keep the plate intact.
module scoop() {
    h = cap+0.1-thumb_floor;
    w = (thumb_width-thumb_flat)/2;
    curve = concat(
        [for(i=[0:20]) [-thumb_width/2+w*i/20,thumb_floor+h*(1-ease(i/20))]],
        [for(i=[0:20]) [ thumb_flat/2+w*i/20,thumb_floor+h*ease(i/20)]]);
    shoulder_cut(curve,-Y-rim,-Y+corner);
}

// Rounded contact strips retain the same seating height and footprint.
module lands() {
    pair() translate([X+(side_gap-land_width)/2,0,0]) hull()
        for(a=[-1,0,22.5,45,67.5,90]) {
            inset = a<0 ? 0 : land_round*(1-cos(a));
            z = a<0 ? plate-eps : seat-land_round*(1-sin(a))-eps;
            translate([0,0,z]) linear_extrude(eps)
                offset(r=0.5-inset)
                    square([land_width+side_gap-1,height-2*(corner+land_margin)-1],center=true);
        }
}

// The longitudinal cuts stay beneath the bezel. Leave a continuous strip
// of the raised land inboard of each slot. The free ends now face the bottom stop.
module relief() {
    pair() {
        translate([0,0,-eps]) linear_extrude(seat+2*eps)
            hull() for(y=[finger_end+finger_length-flex_slot/2,finger_end-flex_slot/2])
                translate([X+side_gap-flex_slot/2+eps,y]) circle(d=flex_slot);
        // Open the slot root into a larger drilled end to spread stress.
        translate([X+side_gap-root_diameter/2+0.12,
                   finger_end+finger_length-root_diameter/2,-eps])
            cylinder(d=root_diameter,h=seat+2*eps);
        // Radiused exits on both outside corners of each transverse cut.
        translate([0,0,-eps]) linear_extrude(cap+2*eps)
            polygon(concat([[X-lip_overlap-eps,finger_end-flex_slot]],
                [for(a=[0:10:90]) [X+rim-edge_roll+edge_roll*sin(a),
                    finger_end-flex_slot-edge_roll*(1-cos(a))]],
                [[X+rim+eps,finger_end-flex_slot-edge_roll],[X+rim+eps,finger_end+edge_roll]],
                [for(a=[90:-10:0]) [X+rim-edge_roll+edge_roll*sin(a),
                    finger_end+edge_roll*(1-cos(a))]],
                [[X-lip_overlap-eps,finger_end]]));
    }
}

// Blend a short cylindrical contact band into two rounded ends.
// At the side wall each pad just reaches the chosen contact height.
module pad(grip) {
    projection = side_gap+grip;
    span = sqrt(projection*(2*pad_radius-projection));
    assert(grip>=0 && projection<pad_height/2 && pad_height<depth && pad_flat>=0 && pad_flat<pad_height);
    assert(span<pad_inset && tip_from_bottom+pad_inset+span<channel_start);
    assert(flex_slot<land_width+side_gap && lip_overlap>flex_slot-side_gap);
    intersection() {
        translate([X-grip+pad_radius,finger_end+pad_inset,seat+depth/2])
            hull() for(d=[-1,1]) translate([0,0,d*pad_flat/2])
                scale([pad_radius,pad_radius,(pad_height-pad_flat)*pad_radius/(2*span)])
                    rotate([0,180/96,0]) sphere(1,$fn=96);
        translate([X-grip-eps,finger_end,seat])
            cube([projection+2*eps,finger_length,depth]);
    }
}

module dimple() {
    translate([-mark_x,-Y-rim,mark_z])
        scale([dimple_diameter/2,dimple_depth,dimple_diameter/2])
            sphere(1);
}

// The original Windfield sketch uses radians and a top-left origin.
// Looking at the back with the opening up reverses both model axes.
function wind_angle(x,y) =
    let(u=(X+rim-x)/wind_scale, v=(mouth-y)/wind_scale, deg=180/PI)
    deg*(1.5*sin(deg*(0.097*u+0.069*v)) + 0.85*sin(deg*(0.163*v-0.05*u)));

// Keep the whole dash inside the rounded perimeter and clear of each flexure.
// A circumscribed circle protects the ends at every possible angle.
function dash_fits(x,y) =
    let(r=dash_length/2, lower=y < -Y+corner,
        radius=lower ? corner+rim : mouth_radius,
        dx=max(0,abs(x)-(X+rim-radius)),
        dy=lower ? -Y+corner-y : max(0,y-(mouth-radius)),
        slot_x=X+side_gap-max(root_diameter,flex_slot),
        slot_dist=norm([max(0,slot_x-abs(x)),
                        max(0,finger_end-flex_slot-y,y-finger_end-finger_length)]))
    norm([dx,dy])+r+texture_border <= radius && slot_dist >= r+slot_margin;

module windfield() {
    center_y = (mouth-Y-rim)/2;
    rows = floor((mouth-center_y-texture_border-dash_length/2)/dash_pitch);
    cols = floor((X+rim-texture_border-dash_length/2+dash_stagger)/dash_pitch);
    for(j=[0:2*rows], i=[-cols:cols]) {
        x = i*dash_pitch + (j%2==0 ? dash_stagger : -dash_stagger);
        y = center_y+(rows-j)*dash_pitch;
        if(dash_fits(x,y)) translate([x,y]) rotate(wind_angle(x,y))
            hull() for(side=[-1,1])
                translate([side*(dash_length-dash_width)/2,0])
                    circle(d=dash_width,$fn=16);
    }
}

module texture() {
    if(texture_depth>0) translate([0,0,-eps])
        linear_extrude(texture_depth+eps,convexity=12) windfield();
}

module sleeve() {
    difference() {
        union() {
            difference() {
                shell();
                pocket();
                funnels();
                power_opening();
                control_channels();
                entry_trim();
                scoop();
            }
            lands();
        }
        relief();
        dimple();
        texture();
    }
    pad(right_grip);
    mirror([1,0,0]) pad(left_grip);
    translate([mark_x,-Y-rim+eps,mark_z]) rotate([90,0,0])
        linear_extrude(mark_relief+eps)
            text(str("v",version),size=mark_size,font="Liberation Sans:style=Bold",
                 valign="center",halign="center");
}

// Estimated reference model, excluded from printable exports.
module reader(face_up=false,travel=0) {
    translate([0,travel,seat]) {
        color("Silver") linear_extrude(depth)
            offset(r=corner) square([width-2*corner,height-2*corner],center=true);
        for(b=button_ranges) color("DimGray")
            translate([face_up ? X-eps : -X-button_projection,Y-b[1],button_z])
                cube([button_projection+eps,b[1]-b[0],depth-2*button_z]);
        color("Orange") translate([face_up ? -X-switch_projection : X-eps,
                                   -Y+switch_from_bottom,switch_z-seat])
            cube([switch_projection+eps,switch_length,switch_thickness]);
        if(face_up) color("WhiteSmoke") translate([0,2,depth])
            linear_extrude(eps) offset(r=1.5) square([width-14,height-23],center=true);
    }
}

// The single printable part is already oriented for printing.
assert(part=="assembly" || part=="open" || part=="print_layout");
sleeve();
if(part=="assembly") %reader(reading,withdrawal);
