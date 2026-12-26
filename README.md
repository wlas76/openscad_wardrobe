# Wardrobe rod supports

A horizontal wardrobe rod runs perpendicular to the wall. The two-piece clamp grips a vertical rectangular aluminum rail and carries the rod on its right when viewed from the room toward the wall. The cabinet bracket at the other end is shown in the layout sketch.

![Top and front views of the wardrobe rod supports](layout.svg)

## OpenSCAD models

| File | Function |
| --- | --- |
| [assembly.scad](assembly.scad) | Adjustable clamp assembly with two jaws, two hand screws and optional rail and rod references. |
| [left_jaw.scad](left_jaw.scad) | Sliding left jaw with upper and lower dovetail rails, smooth passages in the tongue and two through threads in the jaw wall. |
| [right_jaw.scad](right_jaw.scad) | Right jaw with blind dovetail grooves, an open guide side, two smooth through bores and the rod bore. |
| [clamp_screw.scad](clamp_screw.scad) | Screw installed from the right, with a scalloped hand grip, a smooth cylindrical shank and a coarse-threaded end. |
| [clamp_geometry.scad](clamp_geometry.scad) | Shared dimensions, guide profiles and thread geometry. |

The [separate jaw sketches](clamp-jaws-draft.svg) document an earlier guide concept. The [one-piece clamp](rail_clamp.scad) and [corner guide](corner_guide.scad) are standalone concepts.

## Assembly settings

Open `assembly.scad` and set `jaw_gap` to the clear distance between the rail contact faces. The right jaw and both screw heads stay seated while the left jaw moves. The opening ranges from 100 to 130 mm. At 100 mm the green guide stops 10 mm short of the left jaw shoulder. Each screw has a 150 mm smooth shank covering the full span of the green jaw and a 75 mm coarse-threaded end that engages the left jaw. Use `show_reference` to hide the rail and rod and `show_screws` to inspect the guide.

The reference rail measures 100 × 300 mm and the rod is Ø20 mm. The other dimensions are fit-prototype values in `clamp_geometry.scad`. This includes the Ø24 mm major thread diameter, 8 mm pitch, 36 mm screw spacing, Ø20.6 mm rod bore and 0.45 mm guide clearance per modeled side.

## FDM fit prototype

Use rigid PETG, a 0.4 mm nozzle and the `0.20mm Standard` process preset on the Bambu Lab X2D as starting settings. For initial guide and thread coupons, orient the guide travel and screw axis vertically. Inspect the guide entry, groove lips, thread flanks and the rod bore roof in Bambu Studio `Preview`. The round rod bore may require local support in the intended jaw orientation. Check the sliding fit and the thread pair on short sections before printing the full parts. The assembly and load capacity still require physical validation.
