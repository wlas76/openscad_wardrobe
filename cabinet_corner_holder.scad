include <clamp_geometry.scad>

/* [Cabinet corner holder] */
rod_height_above_top = 23;

/* [Hidden] */
// The cabinet starts at Y = 0 and its top is Z = 0.
cabinet_holder_width = 54;
cabinet_top_leg_length = 30.8;
cabinet_front_leg_drop = 40;
cabinet_leg_thickness = 8;
cabinet_eye_start = 2;
cabinet_eye_length = 23.8;

module cabinet_corner_holder(axis_height = rod_height_above_top) {
    edge_radius = 1;
    eye_base = cabinet_leg_thickness - 3;

    assert(axis_height - clamp_rod_bore / 2 >= cabinet_leg_thickness + 2,
           "Retain at least 2 mm between the rod bore and the top leg.");

    difference() {
        union() {
            translate([-cabinet_holder_width / 2, -cabinet_leg_thickness, 0])
                rounded_block([cabinet_holder_width,
                               cabinet_top_leg_length + cabinet_leg_thickness,
                               cabinet_leg_thickness], edge_radius);
            translate([-cabinet_holder_width / 2, -cabinet_leg_thickness,
                       -cabinet_front_leg_drop])
                rounded_block([cabinet_holder_width, cabinet_leg_thickness,
                               cabinet_front_leg_drop + 4], edge_radius);
            translate([0, cabinet_eye_start, axis_height])
                arched_rod_housing(cabinet_eye_length, eye_base - axis_height);
        }

        translate([0, cabinet_eye_start, axis_height])
            rod_through_bore(cabinet_eye_length);
    }
}

cabinet_corner_holder();
