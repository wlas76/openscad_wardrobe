include <common.scad>

// Rectangular aluminum rail and pocket.
rail_width = 25;
rail_depth = 8;
pocket_clearance = 0.4;

// Clamp body and two M4 screws on the same jaw.
jaw_width = 8;
body_height = 44;
front_wall = 9;
minimum_wall = 2;
screw_spacing = 28;
screw_bore = 4.3;
insert_bore = 5.6;  // Match to the selected heat-set insert
insert_depth = 5.5;

pocket_width = rail_width + pocket_clearance;
pocket_depth = rail_depth + pocket_clearance;
body_width = pocket_width + 2 * jaw_width;
body_depth = rod_offset + rod_bore / 2 + front_wall;
eps = 0.02;

function clamp_width() = body_width;

assert(rail_width > 0 && rail_depth > 0 && pocket_clearance >= 0);
assert(rod_offset - rod_bore / 2 >= pocket_depth + minimum_wall);
assert(body_height / 2 >= roof_height(rod_bore) + minimum_wall);
assert(front_wall >= minimum_wall && minimum_wall > 0);
assert(screw_bore > 0 && insert_bore > screw_bore && insert_depth > 0);
assert(jaw_width - insert_depth >= minimum_wall);
assert((rail_depth - insert_bore) / 2 >= minimum_wall / 2);
assert(screw_spacing > insert_bore
       && (body_height - screw_spacing) / 2 >= roof_height(insert_bore) + minimum_wall);

// X follows the rod, Y faces away from the wall, and Z is up in the printer.
module x_bore(x, y, z, diameter, length) {
    translate([x, y, z])
        rotate([90, 0, 90])
            linear_extrude(height = length)
                teardrop_profile(diameter);
}

module rail_clamp() {
    difference() {
        translate([-body_width / 2, 0, -body_height / 2])
            cube([body_width, body_depth, body_height]);

        translate([-pocket_width / 2, -eps, -body_height / 2 - eps])
            cube([pocket_width, pocket_depth + eps, body_height + 2 * eps]);

        x_bore(-body_width / 2 - eps, rod_offset, 0, rod_bore, body_width + 2 * eps);

        for (z = [-screw_spacing / 2, screw_spacing / 2]) {
            x_bore(pocket_width / 2 - eps, rail_depth / 2, z, screw_bore, jaw_width + 2 * eps);
            x_bore(body_width / 2 - insert_depth, rail_depth / 2, z, insert_bore, insert_depth + eps);
        }
    }
}

module reference_rail(height) {
    translate([-pocket_width / 2, 0, -height / 2])
        cube([rail_width, rail_depth, height]);
}

rail_clamp();
