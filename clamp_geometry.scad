// Dimensions in mm. X is clamp travel, Y points away from the wall, Z is up.
profile_thickness = 100;  // Nominal thickness across the clamping faces
rail_depth = 300;
clamp_rod_diameter = 20;
clamp_rod_clearance = 0.6;
clamp_rod_bore = clamp_rod_diameter + clamp_rod_clearance;

jaw_height = 92;
left_jaw_width = 35;
rod_housing_width = 36;
right_jaw_width = rod_housing_width;
jaw_contact_depth = 55;
guide_depth = 50;
jaw_contact_start = rail_depth - jaw_contact_depth;
guide_start = rail_depth + 4;
guide_end = guide_start + guide_depth;
guide_center_y = (guide_start + guide_end) / 2;
guide_inner_margin = 7;
guide_inner_y = guide_start + guide_inner_margin;

grip_pad_height = 72;
grip_pad_projection = 3;
grip_insert_depth = 6.3;
grip_insert_flare = 2;
grip_slot_clearance = 0.3;
grip_stop_margin = 5;
grip_slot_end_y = rail_depth - grip_stop_margin;

guide_half_height = 32;
guide_clearance = 0.45;
dovetail_neck = 16;
dovetail_head = 26;
dovetail_height = 10;
dovetail_lead_in = 6;
jaw_gap_tolerance = 0.05;
guide_stop_clearance = max(10, profile_thickness * jaw_gap_tolerance + 3);
socket_mouth = guide_stop_clearance - profile_thickness;
screw_seat_wall = 23;
socket_floor = right_jaw_width - screw_seat_wall;
tongue_bottom_clearance = 11;
tongue_length = minimum_jaw_gap() + socket_floor - tongue_bottom_clearance;
minimum_engagement = 21;

screw_major_diameter = 24;
screw_root_diameter = 18;
screw_pitch = 8;
screw_spacing = 36;
screw_passage_clearance = 1.6;
thread_clearance = 0.45;
screw_head_diameter = 34;
screw_head_length = 18;
screw_grip_depth = 3.5;
screw_plain_length = right_jaw_width - socket_floor;
blind_wall_thickness = 5;
blind_thread_depth = tongue_length + left_jaw_width - blind_wall_thickness;
screw_tip_clearance = 2;
screw_length = right_jaw_width + minimum_jaw_gap() - tongue_length
               + blind_thread_depth - screw_tip_clearance;

rod_axis_x = rod_housing_width / 2;  // The straight inner wall aligns with the rail face.
rod_axis_z = jaw_height / 2 + 13;
rod_housing_end = rail_depth;
body_edge_radius = 2;
rim_edge_radius = 1;
eps = 0.02;
$fn = 72;

function minimum_jaw_gap() = profile_thickness * (1 - jaw_gap_tolerance);
function maximum_jaw_gap() = profile_thickness * (1 + jaw_gap_tolerance);
function maximum_body_opening() = maximum_jaw_gap() + 2 * grip_pad_projection;

module check_clamp_dimensions() {
    guide_feature_half_width = max(dovetail_head / 2 + guide_clearance,
                                   screw_major_diameter / 2
                                       + max(thread_clearance, screw_passage_clearance / 2));
    assert(profile_thickness > 0 && jaw_contact_depth > 0
           && rail_depth > jaw_contact_depth && clamp_rod_diameter > 0);
    assert(grip_pad_projection > 0 && grip_insert_depth > 0
           && grip_slot_clearance > 0 && grip_insert_flare > grip_slot_clearance);
    assert(grip_pad_height / 2 > grip_pad_projection * grip_insert_flare / grip_insert_depth);
    assert(grip_pad_height + 2 * (grip_insert_flare + grip_slot_clearance + body_edge_radius)
              < jaw_height
           && grip_insert_depth < min(left_jaw_width, right_jaw_width)
           && grip_stop_margin > body_edge_radius && grip_slot_end_y > jaw_contact_start);
    assert(guide_clearance > 0 && dovetail_neck > 0
           && dovetail_neck + 2 * guide_clearance < dovetail_head);
    assert(guide_inner_margin > guide_clearance
           && min(guide_center_y - guide_inner_y, guide_end - guide_center_y)
              >= guide_feature_half_width + 3,
           "Retain at least 3 mm in Y around the guide and screw envelopes.");
    assert(dovetail_height > 0 && dovetail_lead_in > 0 && dovetail_lead_in < tongue_length);
    assert(guide_half_height + dovetail_height + guide_clearance + 2 < jaw_height / 2);
    assert(socket_mouth < 0 && socket_floor > tongue_bottom_clearance
           && tongue_bottom_clearance > 0 && right_jaw_width > socket_floor);
    assert(minimum_jaw_gap() + socket_mouth > 0);
    assert(minimum_engagement > dovetail_lead_in
           && tongue_length - maximum_body_opening() - socket_mouth >= minimum_engagement);
    assert(screw_root_diameter > 0 && screw_major_diameter > screw_root_diameter
           && screw_pitch > 0 && thread_clearance > 0 && screw_passage_clearance > 0);
    assert(screw_spacing > screw_major_diameter + screw_passage_clearance
           && (screw_spacing + screw_major_diameter + screw_passage_clearance) / 2 + 0.5
              < guide_half_height);
    assert(screw_head_diameter < screw_spacing && screw_head_length > 0);
    assert(screw_grip_depth > 0
           && screw_head_diameter - 2 * screw_grip_depth
              > screw_major_diameter + screw_passage_clearance);
    assert(screw_plain_length > 0 && screw_plain_length < screw_length
           && screw_plain_length <= right_jaw_width + minimum_jaw_gap() - tongue_length);
    assert(blind_wall_thickness > 0 && blind_wall_thickness < left_jaw_width
           && screw_tip_clearance > 0);
    assert(screw_length - (right_jaw_width + maximum_body_opening() - tongue_length)
           >= 2 * screw_pitch);
    assert(clamp_rod_clearance >= 0
           && rod_housing_width > clamp_rod_bore + 2 * rim_edge_radius
           && rod_axis_z - jaw_height / 2 > clamp_rod_bore / 2);
    assert(body_edge_radius > 0 && rim_edge_radius > 0);
    assert(2 * body_edge_radius < min(left_jaw_width, right_jaw_width, jaw_height,
                                      guide_end - guide_start, -socket_mouth));
    assert(2 * rim_edge_radius < min(guide_end - guide_inner_y, 2 * guide_half_height,
                                     rod_housing_end - jaw_contact_start, screw_head_length));
    assert(screw_head_diameter / 2 > screw_grip_depth + rim_edge_radius);
    children();
}

// X points out of the jaw and into the gap. This XZ profile slides along Y.
module grip_insert_section(projection, clearance = 0) {
    face = grip_pad_height / 2 + clearance;
    back = face + grip_insert_flare;
    contact = face - projection * grip_insert_flare / grip_insert_depth;

    polygon([[projection, -contact], [projection, contact],
             [-grip_insert_depth, back], [-grip_insert_depth, -back]]);
}

module grip_insert_slot() {
    translate([0, grip_slot_end_y, 0])
        rotate([90, 0, 0])
            linear_extrude(height = grip_slot_end_y - jaw_contact_start + eps, convexity = 4)
                grip_insert_section(eps, grip_slot_clearance);
}

// Stations of a quarter-circle edge radius as [height, inward offset].
function rounded_end(radius, steps) = [
    for (step = [0 : steps])
        let(angle = 90 * step / steps)
        [radius * (1 - cos(angle)), radius * (1 - sin(angle))]
];

function rounded_stations(length, radius, steps) =
    let(end = rounded_end(radius, steps))
    concat(end, [for (i = [len(end) - 1 : -1 : 0])
        [length - end[i][0], end[i][1]]]);

// Convex rounded block with flat faces at the original bounds.
module rounded_block(size, radius) {
    corners = [[size[0] - radius, size[1] - radius], [radius, size[1] - radius],
               [radius, radius], [size[0] - radius, radius]];
    steps = $preview ? 4 : 8;
    stations = rounded_stations(size[2], radius, $preview ? 3 : 8);
    rings = [for (station = stations) [
        for (corner = [0 : 3], step = [0 : steps])
            let(angle = 90 * (corner + step / steps),
                r = max(eps, radius - station[1]))
            [corners[corner][0] + r * cos(angle),
             corners[corner][1] + r * sin(angle), station[0]]
    ]];
    rounded_shell(rings, [size[0] / 2, size[1] / 2], size[2]);
}

// Rounded axial body. A smooth radial profile forms the optional six grip lobes.
module rounded_axial_body(diameter, length, radius, grip_depth = 0) {
    segments = $preview ? 48 : 72;
    stations = rounded_stations(length, radius, $preview ? 3 : 8);
    rings = [for (station = stations) [
        for (i = [0 : segments - 1])
            let(angle = i * 360 / segments,
                grip = grip_depth * pow((1 + cos(6 * angle)) / 2, 2),
                r = diameter / 2 - grip - station[1])
            [r * cos(angle), r * sin(angle), station[0]]
    ]];
    rounded_shell(rings, [0, 0], length);
}

// Join the sampled profiles without a hull or a Minkowski operation in preview.
module rounded_shell(rings, center, length) {
    segments = len(rings[0]);
    last_ring = (len(rings) - 1) * segments;
    bottom_center = len(rings) * segments;
    top_center = bottom_center + 1;
    vertices = concat([for (ring = rings) each ring],
                      [[center[0], center[1], 0], [center[0], center[1], length]]);

    faces = concat([
        for (ring = [0 : len(rings) - 2], i = [0 : segments - 1])
            let(a = ring * segments + i,
                b = ring * segments + (i + 1) % segments)
            each [[a, a + segments, b + segments], [a, b + segments, b]]
    ], [
        for (i = [0 : segments - 1])
            let(next = (i + 1) % segments)
            each [[bottom_center, i, next], [top_center, last_ring + next, last_ring + i]]
    ]);

    polyhedron(points = vertices, faces = faces, convexity = 6);
}

// Shared arched rod support. The local rod axis is X = Z = 0, along +Y.
module arched_rod_housing(length, base_z) {
    crown_radius = rod_housing_width / 2;
    arc_steps = $preview ? 24 : 36;
    stations = rounded_stations(length, rim_edge_radius, $preview ? 3 : 8);
    rings = [for (station = stations)
        let(radius = crown_radius - station[1], bottom = base_z + station[1], z = station[0])
        concat([[radius, bottom, z]], [
            for (step = [0 : arc_steps])
                let(angle = 180 * step / arc_steps)
                [radius * cos(angle), radius * sin(angle), z]
        ], [[-radius, bottom, z]])
    ];

    translate([0, length, 0])
        rotate([90, 0, 0])
            rounded_shell(rings, [0, 0], length);
}

module rod_through_bore(length) {
    translate([0, -eps, 0])
        rotate([-90, 0, 0])
            cylinder(h = length + 2 * eps, d = clamp_rod_bore);
}

// Extrude a YZ profile along X.
module extrude_along_x(x, y, z, length, end_scale = [1, 1]) {
    translate([x, y, z])
        rotate([90, 0, 90])
            linear_extrude(height = length, scale = end_scale, convexity = 6)
                children();
}

module dovetail_pair(x, length, clearance = 0, end_scale = [1, 1]) {
    neck = dovetail_neck / 2 + clearance;
    head = dovetail_head / 2 + clearance;
    root = guide_half_height - clearance - eps;
    top = guide_half_height + dovetail_height;
    outline = concat([[-neck, root], [neck, root], [neck, guide_half_height], [head, top]],
                     clearance > 0 ? [[head, top + clearance], [-head, top + clearance]] : [],
                     [[-head, top], [-neck, guide_half_height]]);

    extrude_along_x(x, guide_center_y, 0, length, end_scale)
        for (side = [-1, 1])
            scale([1, side])
                polygon(outline);
}

// One broad crest per revolution produces a coarse, single-start thread.
function thread_radius(angle, clearance) =
    let(distance = abs(angle > 180 ? angle - 360 : angle) / 360,
        crest = min(1, max(0, (0.32 - distance) / 0.20)))
    (screw_root_diameter + (screw_major_diameter - screw_root_diameter) * crest) / 2
    + clearance;

module coarse_thread(x, length, clearance = 0, phase_origin = 0, detailed = true) {
    facets = 48;
    turns = length / screw_pitch;
    translate([x, 0, 0])
        rotate([0, 90, 0]) {
            if (detailed)
                rotate([0, 0, 360 * (x - phase_origin) / screw_pitch])
                    linear_extrude(height = length, twist = -360 * turns,
                                   slices = ceil(32 * turns), convexity = 16)
                        polygon([for (i = [0 : facets - 1])
                            let(angle = i * 360 / facets, radius = thread_radius(angle, clearance))
                            [radius * cos(angle), radius * sin(angle)]]);
            else
                cylinder(h = length, d = screw_major_diameter + 2 * clearance, $fn = 32);
        }
}
