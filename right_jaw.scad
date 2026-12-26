include <clamp_geometry.scad>

// The rail contact face is X = 0. Jaw sides are named from the room.
module right_jaw() {
    check_clamp_dimensions() mirror([1, 0, 0])
        difference() {
            union() {
                translate([0, jaw_contact_start, -jaw_height / 2])
                    cube([right_jaw_width, guide_end - jaw_contact_start, jaw_height]);
                translate([socket_mouth, guide_start, -jaw_height / 2])
                    cube([-socket_mouth + eps, guide_end - guide_start, jaw_height]);
                translate([rod_axis_x, jaw_contact_start, rod_axis_z])
                    rotate([-90, 0, 0])
                        cylinder(h = rod_housing_end - jaw_contact_start,
                                 d = rod_housing_diameter);
            }

            // The outer side between the upper and lower sockets is open.
            translate([socket_mouth - eps, guide_center_y - guide_width / 2 - guide_clearance,
                       -guide_half_height - guide_clearance])
                cube([socket_floor - socket_mouth + eps,
                      guide_end - guide_center_y + guide_width / 2 + guide_clearance + eps,
                      2 * (guide_half_height + guide_clearance)]);
            dovetail_pair(socket_mouth - eps, right_jaw_width - socket_mouth + 2 * eps,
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
