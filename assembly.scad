include <clamp_geometry.scad>
use <cabinet_corner_holder.scad>
use <left_jaw.scad>
use <right_jaw.scad>
use <clamp_screw.scad>
use <grip_insert.scad>

/* [Clamp assembly] */
jaw_gap = profile_thickness;  // Clear distance between the TPU contact faces, in mm
pad_compression = 0.5;  // Compression per insert shown in the assembly, in mm
show_grip_inserts = true;
show_screws = true;
show_reference = true;
show_preview_threads = false;  // Enable detailed threads in F5 preview

/* [Cabinet end] */
show_cabinet_holder = true;
cabinet_edge_gap = 160;  // From the room-facing end of the clamp's rod housing
cabinet_rod_height = 23;  // From cabinet top to rod center

/* [Reference geometry] */
rail_height = 190;
rod_wall_end_overhang = 15;
rod_room_end_overhang = 220;
cabinet_reference_width = 160;
cabinet_reference_depth = 160;
cabinet_reference_height = 100;

/* [Hidden] */
// Looking from the room toward the wall, negative X is on the right.
right_face_x = -profile_thickness / 2;
compressed_pad_projection = grip_pad_projection - pad_compression;
left_face_x = right_face_x + jaw_gap + 2 * compressed_pad_projection;
screw_seat_x = right_face_x - right_jaw_width;
rod_start_y = jaw_contact_start - rod_wall_end_overhang;
rod_end_y = rod_housing_end + rod_room_end_overhang;
rod_center_x = right_face_x - rod_axis_x;
cabinet_edge_y = rod_housing_end + cabinet_edge_gap;
cabinet_top_z = rod_axis_z - cabinet_rod_height;
detailed_threads = !$preview || show_preview_threads;

assert(jaw_gap >= minimum_jaw_gap() && jaw_gap <= maximum_jaw_gap(),
       str("Jaw gap must be between ", minimum_jaw_gap(), " and ", maximum_jaw_gap(), " mm."));
assert(pad_compression >= 0 && pad_compression <= grip_pad_projection);
assert(rail_height > 0 && rod_wall_end_overhang >= 0
       && rod_wall_end_overhang < jaw_contact_start && rod_room_end_overhang >= 0);

color("mediumpurple")
    translate([left_face_x, 0, 0])
        left_jaw(detailed_threads = detailed_threads);

color("lightseagreen")
    translate([right_face_x, 0, 0])
        right_jaw();

if (show_grip_inserts) {
    color("dimgray")
        translate([left_face_x, 0, 0])
            mirror([1, 0, 0])
                grip_insert(compression = pad_compression);

    color("dimgray")
        translate([right_face_x, 0, 0])
            grip_insert(compression = pad_compression);
}

if (show_screws)
    for (z = [-screw_spacing / 2, screw_spacing / 2])
        color("goldenrod")
            translate([screw_seat_x, guide_center_y, z])
                clamp_screw(phase_origin = left_face_x - screw_seat_x,
                            detailed_threads = detailed_threads);

if (show_cabinet_holder) {
    color("steelblue")
        translate([rod_center_x, cabinet_edge_y, cabinet_top_z])
            cabinet_corner_holder(axis_height = cabinet_rod_height);
}

if (show_reference) {
    %color("slategray")
        translate([right_face_x + compressed_pad_projection, 0, -rail_height / 2])
            cube([jaw_gap, rail_depth, rail_height]);

    %color("lightgray")
        translate([rod_center_x, rod_start_y, rod_axis_z])
            rotate([-90, 0, 0])
                cylinder(h = rod_end_y - rod_start_y, d = clamp_rod_diameter);

    if (show_cabinet_holder)
        %color("wheat")
            translate([rod_center_x - cabinet_reference_width / 2, cabinet_edge_y,
                       cabinet_top_z - cabinet_reference_height])
                cube([cabinet_reference_width, cabinet_reference_depth,
                      cabinet_reference_height]);
}
