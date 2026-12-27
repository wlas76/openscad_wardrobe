include <clamp_geometry.scad>

// Seat is at X = 0. The head lies at negative X and the shaft points into the jaw.
module clamp_screw(phase_origin = 0, detailed_threads = true) {
    check_clamp_dimensions()
        union() {
            translate([-screw_head_length, 0, 0])
                rotate([0, 90, 0])
                    rounded_axial_body(screw_head_diameter, screw_head_length + eps,
                                       rim_edge_radius, grip_depth = screw_grip_depth);
            rotate([0, 90, 0])
                cylinder(h = screw_plain_length + eps, d = screw_major_diameter);
            coarse_thread(screw_plain_length, screw_length - screw_plain_length,
                          phase_origin = phase_origin, detailed = detailed_threads);
        }
}

clamp_screw();
