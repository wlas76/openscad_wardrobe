// Dimensions in mm. X is clamp travel, Y points away from the wall, Z is up.
rail_width = 100;
rail_depth = 300;
clamp_rod_diameter = 20;
clamp_rod_clearance = 0.6;

jaw_height = 92;
left_jaw_width = 35;
right_jaw_width = 60;
jaw_contact_start = rail_depth - 85;
guide_start = rail_depth + 4;
guide_end = guide_start + 68;
guide_center_y = (guide_start + guide_end) / 2;
guide_inner_margin = 7;
guide_inner_y = guide_start + guide_inner_margin;
guide_half_height = 32;
guide_clearance = 0.45;
dovetail_neck = 16;
dovetail_head = 26;
dovetail_height = 10;
dovetail_lead_in = 6;
tongue_length = 115;
guide_stop_clearance = 10;
socket_mouth = guide_stop_clearance - rail_width;
socket_floor = 31;
minimum_engagement = 21;

screw_major_diameter = 24;
screw_root_diameter = 18;
screw_pitch = 8;
screw_spacing = 36;
screw_passage_clearance = 1.6;
thread_clearance = 0.45;
screw_head_diameter = 34;
screw_head_length = 18;
screw_grip_radius = 3.5;
screw_plain_length = right_jaw_width - socket_floor;
screw_length = 225;

rod_axis_x = 25;  // Relative to the right jaw clamping face
rod_axis_z = jaw_height / 2 + 13;
rod_housing_diameter = 36;
rod_housing_end = rail_depth;
eps = 0.02;
$fn = 72;

function minimum_jaw_gap() =
    max(tongue_length - socket_floor + 1, -socket_mouth + guide_stop_clearance);
function maximum_jaw_gap() =
    min(tongue_length - socket_mouth - minimum_engagement,
        screw_length - right_jaw_width - left_jaw_width);

module check_clamp_dimensions() {
    assert(rail_width > 0 && rail_depth > 85 && clamp_rod_diameter > 0);
    assert(guide_clearance > 0 && dovetail_neck > 0
           && dovetail_neck + 2 * guide_clearance < dovetail_head);
    assert(guide_inner_margin > guide_clearance
           && guide_center_y - dovetail_head / 2 - guide_clearance > guide_inner_y
           && guide_center_y + dovetail_head / 2 + guide_clearance < guide_end);
    assert(dovetail_height > 0 && dovetail_lead_in > 0 && dovetail_lead_in < tongue_length);
    assert(guide_half_height + dovetail_height + guide_clearance + 2 < jaw_height / 2);
    assert(guide_stop_clearance > 0 && socket_mouth < 0 && socket_floor > 0
           && right_jaw_width > socket_floor);
    assert(minimum_engagement > dovetail_lead_in && minimum_jaw_gap() < maximum_jaw_gap());
    assert(screw_root_diameter > 0 && screw_major_diameter > screw_root_diameter
           && screw_pitch > 0 && thread_clearance > 0 && screw_passage_clearance > 0);
    assert(screw_spacing > screw_major_diameter + screw_passage_clearance
           && (screw_spacing + screw_major_diameter + screw_passage_clearance) / 2 + 0.5
              < guide_half_height);
    assert(screw_head_diameter < screw_spacing && screw_head_length > 0);
    assert(screw_grip_radius > 0
           && screw_head_diameter - 2 * screw_grip_radius
              > screw_major_diameter + screw_passage_clearance);
    assert(screw_plain_length > 0 && screw_plain_length < screw_length
           && screw_plain_length <= right_jaw_width + minimum_jaw_gap() - tongue_length);
    assert(clamp_rod_clearance >= 0
           && rod_housing_diameter > clamp_rod_diameter + clamp_rod_clearance
           && rod_housing_diameter / 2 > rod_axis_z - jaw_height / 2);
    children();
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

module coarse_thread(x, length, clearance = 0, phase_origin = 0) {
    facets = 48;
    turns = length / screw_pitch;
    translate([x, 0, 0])
        rotate([0, 90, 0])
            rotate([0, 0, 360 * (x - phase_origin) / screw_pitch])
                linear_extrude(height = length, twist = -360 * turns,
                               slices = ceil(32 * turns), convexity = 16)
                    polygon([for (i = [0 : facets - 1])
                        let(angle = i * 360 / facets, radius = thread_radius(angle, clearance))
                        [radius * cos(angle), radius * sin(angle)]]);
}
