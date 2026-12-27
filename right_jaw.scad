include <clamp_geometry.scad>

module arched_rod_housing() {
    length = rod_housing_end - jaw_contact_start;
    crown_radius = rod_housing_width / 2;
    base = jaw_height / 2 - rod_axis_z - body_edge_radius - eps;
    arc_steps = $preview ? 24 : 36;
    stations = rounded_stations(length, rim_edge_radius, $preview ? 3 : 8);
    rings = [for (station = stations)
        let(radius = crown_radius - station[1], bottom = base + station[1], z = station[0])
        concat([[radius, bottom, z]], [
            for (step = [0 : arc_steps])
                let(angle = 180 * step / arc_steps)
                [radius * cos(angle), radius * sin(angle), z]
        ], [[-radius, bottom, z]])
    ];

    translate([rod_axis_x, rod_housing_end, rod_axis_z])
        rotate([90, 0, 0])
            rounded_shell(rings, [0, 0], length);
}

// The rail contact face is X = 0. Jaw sides are named from the room.
module right_jaw() {
    socket_length = socket_floor - socket_mouth;

    check_clamp_dimensions() mirror([1, 0, 0])
        difference() {
            union() {
                translate([0, jaw_contact_start, -jaw_height / 2])
                    rounded_block([right_jaw_width, guide_end - jaw_contact_start, jaw_height],
                                  body_edge_radius);
                translate([socket_mouth, guide_start, -jaw_height / 2])
                    rounded_block([-socket_mouth + 2 * body_edge_radius + eps,
                                   guide_end - guide_start, jaw_height], body_edge_radius);
                arched_rod_housing();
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

            translate([rod_axis_x, jaw_contact_start - eps, rod_axis_z])
                rotate([-90, 0, 0])
                    cylinder(h = rod_housing_end - jaw_contact_start + 2 * eps,
                             d = clamp_rod_diameter + clamp_rod_clearance);

            for (z = [-screw_spacing / 2, screw_spacing / 2])
                translate([socket_mouth - eps, guide_center_y, z])
                    rotate([0, 90, 0])
                        cylinder(h = right_jaw_width - socket_mouth + 2 * eps,
                                 d = screw_major_diameter + screw_passage_clearance);
        }
}

right_jaw();
