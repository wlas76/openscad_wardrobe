include <common.scad>

guide_height = 44;
guide_thickness = 10;
mount_width = 44;
mount_thickness = 7;
minimum_wall = 2;
axis_adjustment = 0;  // Positive when the cabinet face sits behind the wall face
screw_spacing = 28;
screw_position = 26;
screw_bore = 4.5;
head_bore = 9;
head_depth = 3;

guide_axis = rod_offset + axis_adjustment;
eps = 0.02;

function guide_mount_y() = -axis_adjustment;
function guide_width_along_rod() = guide_thickness;

assert(guide_thickness >= minimum_wall && minimum_wall > 0);
assert(guide_axis - rod_bore / 2 >= mount_thickness + minimum_wall);
assert(guide_height / 2 - rod_bore / 2 >= minimum_wall);
assert(head_depth > 0 && mount_thickness - head_depth >= minimum_wall);
assert(screw_bore > 0 && head_bore > screw_bore && screw_spacing > head_bore);
assert(screw_position - head_bore / 2 > guide_thickness
       && mount_width - screw_position >= roof_height(head_bore) + minimum_wall
       && (guide_height - screw_spacing - head_bore) / 2 >= minimum_wall);

// The mounting face is Y = 0. In the printer, X = 0 is on the bed.
module mounting_bore(y, z, diameter, length) {
    translate([screw_position, y, z])
        rotate([-90, 0, 0])
            linear_extrude(height = length)
                rotate([0, 0, -90])
                    teardrop_profile(diameter);
}

module corner_guide() {
    difference() {
        union() {
            linear_extrude(height = guide_height, center = true)
                polygon([
                    [0, 0],
                    [mount_width, 0],
                    [mount_width, mount_thickness],
                    [guide_thickness, mount_thickness],
                    [guide_thickness, guide_axis],
                    [0, guide_axis]
                ]);
            translate([0, guide_axis, 0])
                rotate([0, 90, 0])
                    cylinder(h = guide_thickness, d = guide_height);
        }

        translate([-eps, guide_axis, 0])
            rotate([0, 90, 0])
                cylinder(h = guide_thickness + 2 * eps, d = rod_bore);

        for (z = [-screw_spacing / 2, screw_spacing / 2]) {
            mounting_bore(-eps, z, screw_bore, mount_thickness + 2 * eps);
            mounting_bore(mount_thickness - head_depth, z, head_bore, head_depth + eps);
        }
    }
}

corner_guide();
