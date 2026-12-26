include <clamp_geometry.scad>

// The rail contact face is X = 0. Jaw sides are named from the room.
module left_jaw() {
    check_clamp_dimensions()
        difference() {
            mirror([1, 0, 0]) union() {
                translate([-left_jaw_width, jaw_contact_start, -jaw_height / 2])
                    cube([left_jaw_width, guide_end - jaw_contact_start, jaw_height]);
                translate([-eps, guide_inner_y, -guide_half_height])
                    cube([tongue_length + eps, guide_end - guide_inner_y, 2 * guide_half_height]);
                dovetail_pair(-eps, tongue_length - dovetail_lead_in + eps);
                dovetail_pair(tongue_length - dovetail_lead_in - eps, dovetail_lead_in + eps,
                              end_scale = [0.8, 1]);
            }

            for (z = [-screw_spacing / 2, screw_spacing / 2])
                translate([0, guide_center_y, z])
                    coarse_thread(-tongue_length - eps, tongue_length + left_jaw_width + 2 * eps,
                                  clearance = thread_clearance);
        }
}

left_jaw();
