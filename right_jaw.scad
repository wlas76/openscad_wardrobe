include <clamp_geometry.scad>

// The rail contact face is X = 0. Jaw sides are named from the room.
module right_jaw() {
    socket_length = socket_floor - socket_mouth;
    housing_length = rod_housing_end - jaw_contact_start;

    check_clamp_dimensions() mirror([1, 0, 0])
        difference() {
            union() {
                translate([0, jaw_contact_start, -jaw_height / 2])
                    rounded_block([right_jaw_width, guide_end - jaw_contact_start, jaw_height],
                                  body_edge_radius);
                translate([socket_mouth, guide_start, -jaw_height / 2])
                    rounded_block([-socket_mouth + 2 * body_edge_radius + eps,
                                   guide_end - guide_start, jaw_height], body_edge_radius);
                translate([rod_axis_x, jaw_contact_start, rod_axis_z])
                    arched_rod_housing(housing_length,
                                       jaw_height / 2 - rod_axis_z - body_edge_radius - eps);
            }

            mirror([1, 0, 0])
                grip_insert_slot();

            // The outer side between the upper and lower sockets is open.
            translate([socket_mouth - eps, guide_inner_y - guide_clearance,
                       -guide_half_height - guide_clearance])
                cube([socket_length + eps,
                      guide_end - guide_inner_y + guide_clearance + eps,
                      2 * (guide_half_height + guide_clearance)]);
            dovetail_pair(socket_mouth - eps, socket_length + 2 * eps,
                          clearance = guide_clearance);

            translate([rod_axis_x, jaw_contact_start, rod_axis_z])
                rod_through_bore(housing_length);

            for (z = [-screw_spacing / 2, screw_spacing / 2])
                translate([socket_mouth - eps, guide_center_y, z])
                    rotate([0, 90, 0])
                        cylinder(h = right_jaw_width - socket_mouth + 2 * eps,
                                 d = screw_major_diameter + screw_passage_clearance);
        }
}

right_jaw();
