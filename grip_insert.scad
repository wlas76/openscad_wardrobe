include <clamp_geometry.scad>

// Model one TPU insert. The same part fits both jaws.
module grip_insert(compression = 0) {
    assert(compression >= 0 && compression <= grip_pad_projection);
    translate([0, grip_slot_end_y - grip_slot_clearance, 0])
        rotate([90, 0, 0])
            linear_extrude(height = grip_slot_end_y - jaw_contact_start - grip_slot_clearance,
                           convexity = 4)
                grip_insert_section(grip_pad_projection - compression);
}

// Place the flat gripping face down for printing.
translate([0, -jaw_contact_start, grip_pad_projection])
    rotate([0, 90, 0])
        grip_insert();
