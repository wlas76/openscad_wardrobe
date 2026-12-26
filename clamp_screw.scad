include <clamp_geometry.scad>

// Seat is at X = 0. The head lies at negative X and the shaft points into the jaw.
module clamp_screw(phase_origin = 0) {
    check_clamp_dimensions()
        union() {
            translate([-screw_head_length, 0, 0])
                rotate([0, 90, 0])
                    difference() {
                        cylinder(h = screw_head_length + eps, d = screw_head_diameter);
                        for (angle = [0 : 60 : 300])
                            rotate([0, 0, angle])
                                translate([screw_head_diameter / 2, 0, -eps])
                                    cylinder(h = screw_head_length + 3 * eps, r = screw_grip_radius);
                    }
            if (screw_plain_length > 0)
                rotate([0, 90, 0])
                    cylinder(h = screw_plain_length + eps, d = screw_root_diameter);
            coarse_thread(screw_plain_length, screw_length - screw_plain_length,
                          phase_origin = phase_origin);
        }
}

clamp_screw();
