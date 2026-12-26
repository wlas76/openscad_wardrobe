include <clamp_geometry.scad>
use <left_jaw.scad>
use <right_jaw.scad>
use <clamp_screw.scad>

/* [Clamp assembly] */
jaw_gap = 100;  // Clear distance between the rail contact faces, in mm
show_screws = true;
show_reference = true;

/* [Reference geometry] */
rail_height = 190;
rod_wall_end_overhang = 15;
rod_room_end_overhang = 220;

/* [Hidden] */
// Looking from the room toward the wall, negative X is on the right.
right_face_x = -rail_width / 2;
left_face_x = right_face_x + jaw_gap;
screw_seat_x = left_face_x + left_jaw_width;
rod_start_y = jaw_contact_start - rod_wall_end_overhang;

assert(jaw_gap >= minimum_jaw_gap() && jaw_gap <= maximum_jaw_gap(),
       str("Jaw gap must be between ", minimum_jaw_gap(), " and ", maximum_jaw_gap(), " mm."));
assert(rail_height > 0 && rod_wall_end_overhang >= 0
       && rod_wall_end_overhang < jaw_contact_start && rod_room_end_overhang >= 0);

color("mediumpurple")
    translate([left_face_x, 0, 0])
        left_jaw();

color("lightseagreen")
    translate([right_face_x, 0, 0])
        right_jaw();

if (show_screws)
    for (z = [-screw_spacing / 2, screw_spacing / 2])
        color("goldenrod")
            translate([screw_seat_x, guide_center_y, z])
                rotate([0, 0, 180])
                    clamp_screw(phase_origin = screw_seat_x - right_face_x);

if (show_reference) {
    // Keep the 100 mm rail visible as a reference even at a smaller opening.
    %color(jaw_gap >= rail_width ? "slategray" : "tomato")
        translate([-rail_width / 2, 0, -rail_height / 2])
            cube([rail_width, rail_depth, rail_height]);

    %color("lightgray")
        translate([right_face_x - rod_axis_x, rod_start_y, rod_axis_z])
            rotate([-90, 0, 0])
                cylinder(h = rod_housing_end + rod_room_end_overhang - rod_start_y,
                         d = clamp_rod_diameter);
}
