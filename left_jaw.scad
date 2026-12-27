include <clamp_geometry.scad>

// The rail contact face is X = 0. Jaw sides are named from the room.
module left_jaw(detailed_threads = true) {
    tongue_overlap = body_edge_radius + rim_edge_radius + eps;

    check_clamp_dimensions()
        difference() {
            mirror([1, 0, 0]) union() {
                translate([-left_jaw_width, jaw_contact_start, -jaw_height / 2])
                    rounded_block([left_jaw_width, guide_end - jaw_contact_start, jaw_height],
                                  body_edge_radius);
                translate([-tongue_overlap, guide_inner_y, -guide_half_height])
                    rounded_block([tongue_length + tongue_overlap, guide_end - guide_inner_y,
                                   2 * guide_half_height], rim_edge_radius);
                dovetail_pair(-eps, tongue_length - dovetail_lead_in + eps);
                dovetail_pair(tongue_length - dovetail_lead_in - eps, dovetail_lead_in + eps,
                              end_scale = [0.8, 1]);
            }

            mirror([1, 0, 0])
                grip_insert_slot();

            for (z = [-screw_spacing / 2, screw_spacing / 2])
                translate([0, guide_center_y, z])
                    coarse_thread(-tongue_length - eps, blind_thread_depth + eps,
                                  clearance = thread_clearance, detailed = detailed_threads);
        }
}

left_jaw();
