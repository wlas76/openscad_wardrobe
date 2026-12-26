# Wardrobe rod supports

A horizontal wardrobe rod passes through a clamp on a vertical rectangular aluminum wall rail and an L-shaped guide at the vertical edge of a cabinet. The rod runs parallel to the wall.

![Top and front views of the wardrobe rod supports](layout.svg)

## OpenSCAD models

| File | Function |
| --- | --- |
| [assembly.scad](assembly.scad) | Assembly preview showing both supports, the rail and the rod. Set the support spacing and rod overhang here. |
| [rail_clamp.scad](rail_clamp.scad) | Rear-open pocket fits over the rail. Two M4 screws in heat-set inserts press the rail against the opposite jaw. The rod passes through the body in front of the rail. |
| [corner_guide.scad](corner_guide.scad) | Two recessed screw holes attach the mounting leg to the cabinet. The rod passes through the perpendicular guide leg. |
| [common.scad](common.scad) | Shared rod dimensions and the self-supporting hole profile. |

## Fit dimensions

| Dimension | Prototype value | File |
| --- | ---: | --- |
| Rod diameter / nominal bore | 25 / 25.6 mm | `common.scad` |
| Wall face to rod center | 27 mm | `common.scad` |
| Rail width × depth | 25 × 8 mm | `rail_clamp.scad` |
| Total rail pocket clearance per dimension | 0.4 mm | `rail_clamp.scad` |
| Screw spacing, center to center | 28 mm | Both models |
| Cabinet mounting leg, width × height × thickness | 44 × 44 × 7 mm | `corner_guide.scad` |

Measure the rod and the rail before changing the parameters. Match the insert pocket to the selected M4 heat-set insert and choose the cabinet screw length for the measured panel thickness. The supplied cabinet dimension of 1.60 cm needs confirmation. Measure the mounting area, the distance between the supports and the available room for sliding the rod in from one end.

The drawing assumes the wall and cabinet mounting faces are flush. Set `axis_adjustment` in the guide to the measured setback if the cabinet face sits behind the wall face. Use a negative value if it projects forward. Mount the two bores at the same height.

## FDM fit prototype

Use the Bambu Lab X2D with rigid PETG, a 0.4 mm nozzle and the `0.20mm Standard` process preset as starting settings. The two orientations below are designed for `Enable support` off. The pointed roofs use 45° slopes measured from the build plate.

| Part | Face on build plate | Features to check in Preview |
| --- | --- | --- |
| Rail clamp | Flat lower end at minimum Z | Rail pocket stays open through the full print height. Inspect the rod bore roof, M4 screw passages and insert pocket shoulders. |
| Corner guide | Outside face of the guide leg at X = 0 | Rod bore prints vertically. Inspect the horizontal screw holes, head recess roofs and the layers above the inside corner. |

For a fit coupon, use a temporary OpenSCAD copy and intersect each part with a small box around the feature being tested. Keep the original print orientation. Check a short section of the rail pocket on the actual rail, a short slice of each bore on the rod, and one insert pocket with the chosen insert and screw. Adjust `pocket_clearance`, `diametral_clearance` or `insert_bore` from the measured fit.

Fit the clamp over an exposed stretch of rail with both side faces accessible. Mount the guide at the cabinet edge, align the bores and slide the rod through from a free end. The clamp relies on friction to hold its height. Check whether the installed rod needs an axial stop and verify the assembled supports under the intended load before use.
