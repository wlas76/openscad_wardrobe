// Shared rod dimensions in mm.
rod_diameter = 25;
diametral_clearance = 0.6;
rod_offset = 27;  // Distance from the wall face to the rod center
rod_bore = rod_diameter + diametral_clearance;
$fn = 96;

assert(rod_diameter > 0 && diametral_clearance >= 0);

function roof_height(diameter) = diameter / sqrt(2);

// The circular fit envelope is retained under the 45-degree roof.
module teardrop_profile(diameter) {
    tangent = roof_height(diameter) / 2;
    union() {
        circle(d = diameter);
        polygon([[-tangent, tangent], [0, 0],
                 [tangent, tangent], [0, 2 * tangent]]);
    }
}
