# Wardrobe rod supports

A horizontal wardrobe rod runs perpendicular to the wall. The two-piece clamp grips a vertical rectangular aluminum rail and carries the rod on its right when viewed from the room toward the wall. The cabinet bracket at the other end is shown in the layout sketch.

![Top and front views of the wardrobe rod supports](layout.svg)

## OpenSCAD models

| File | Function |
| --- | --- |
| [assembly.scad](assembly.scad) | Adjustable clamp assembly with two jaws, two hand screws and optional rail and rod references. |
| [left_jaw.scad](left_jaw.scad) | Sliding left jaw with upper and lower dovetail rails and two clearance bores. |
| [right_jaw.scad](right_jaw.scad) | Right jaw with matching grooves, an open guide side, two through threads and the rod bore. |
| [clamp_screw.scad](clamp_screw.scad) | Single-start coarse-thread screw with a scalloped hand grip. |
| [clamp_geometry.scad](clamp_geometry.scad) | Shared dimensions, guide profiles and thread geometry. |

The [separate jaw sketches](clamp-jaws-draft.svg) show the concept in three views per jaw. The earlier [one-piece clamp](rail_clamp.scad) and [corner guide](corner_guide.scad) are standalone concepts.

## Assembly settings

Open `assembly.scad` and set `jaw_gap` to the clear distance between the rail contact faces. The right jaw stays fixed while the left jaw and both screw heads follow the setting. The default opening is 100 mm. The draft geometry allows 85–130 mm. The travel limits are calculated from the socket depth and minimum guide engagement. An opening below 100 mm cannot fit over the reference rail. Use `show_reference` to hide the rail and rod and `show_screws` to inspect the guide.

The reference rail measures 100 × 300 mm and the rod is Ø20 mm. The other dimensions are fit-prototype values in `clamp_geometry.scad`. This includes the Ø24 mm major thread diameter, 8 mm pitch, 36 mm screw spacing, Ø20.6 mm rod bore and 0.45 mm guide clearance per modeled side.

## FDM fit prototype

Use rigid PETG, a 0.4 mm nozzle and the `0.20mm Standard` process preset on the Bambu Lab X2D as starting settings. For initial guide and thread coupons, orient the guide travel and screw axis vertically. Inspect the guide entry, groove lips, thread flanks and the rod bore roof in Bambu Studio `Preview`. The round rod bore may require local support in the intended jaw orientation. Check the sliding fit and the thread pair on short sections before printing the full parts. The assembly and load capacity still require physical validation.
