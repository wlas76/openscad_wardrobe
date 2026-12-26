include <common.scad>
use <rail_clamp.scad>
use <corner_guide.scad>

support_spacing = 450;  // Rail center to the near face of the guide
rod_overhang = 20;      // Beyond each outer support face
rail_height = 160;      // Visible rail segment

assert(support_spacing > clamp_width() / 2);
assert(rod_overhang >= 0 && rail_height > 0);

color("lightseagreen")
    rail_clamp();

color("lightseagreen")
    translate([support_spacing, guide_mount_y(), 0])
        corner_guide();

rod_start = -clamp_width() / 2 - rod_overhang;
rod_end = support_spacing + guide_width_along_rod() + rod_overhang;
color("lightgray")
    translate([rod_start, rod_offset, 0])
        rotate([0, 90, 0])
            cylinder(h = rod_end - rod_start, d = rod_diameter);

color("slategray")
    reference_rail(rail_height);
