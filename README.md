# Wardrobe rod supports

The project supports a horizontal wardrobe rod between a wall-mounted aluminum profile and the upper edge of a cabinet. The rod runs perpendicular to the wall. A two-piece clamp supports the rod at the wall end, and an L-shaped bracket with a guide eye supports it at the cabinet end.

## Installation layout

- **Wall end.** The rectangular aluminum profile is mounted vertically on the face of the wall and projects into the room. Its nominal thickness in the clamping direction is 100 mm and its wall-normal depth is 300 mm. Viewed from the room toward the wall, the Ø20 mm rod runs along the right side of the profile.
- **Rod at the clamp.** The round rod housing sits directly on the green jaw. The wall-facing end of the rod projects a short distance past the housing and stops short of the wall. The current assembly preview uses a 15 mm overhang on that side.
- **Cabinet end.** The cabinet runs perpendicular to the wall and sits under the free end of the rod. The L-bracket sits flush at the wall-facing upper cabinet edge. Its vertical leg bears against that end face. The horizontal leg sits flush with the cabinet top and carries the guide eye. The rod rests in the eye. The bracket is centered under the rod and eye, with equal margins on both sides.
- **Open cabinet dimensions.** The cabinet height, wall-to-cabinet spacing, panel thickness, usable mounting area, bracket dimensions and rod length still need measurement or confirmation. The original cabinet size entry of 1.60 cm is unresolved.

The original layout sketch records the cabinet arrangement. The current OpenSCAD assembly shows the shorter wall-facing rod end and the updated clamp. [Layout sketch](layout.svg)

## Clamp design

| Feature | Agreed design |
| --- | --- |
| Jaws | Two thick L-shaped jaws interlock beyond the free edge of the aluminum profile. Their room-facing end surfaces are flush. |
| Guide | The purple left jaw has one dovetail rail above its guide arm and one below it. The green right jaw has matching upper and lower grooves. The guide spans the mating face, centers the jaws and slides parallel to the screws. Its outer side is open between the grooves. Both grooves end inside the green jaw, leaving the face around the two screw heads solid. |
| Guide clearance at the stop | At the nominal 100 mm opening, the green guide ends 10 mm before the left jaw shoulder. |
| Screw positions | Two thick coarse-thread screws are stacked vertically inside the guide and close together. Both are installed from the right and tightened by hand using rounded, scalloped grip heads. |
| Screw passages and threads | The green jaw has two smooth through-bores. Each screw has a smooth cylindrical shank through the solid green bore. Both threads start at the tip of the purple jaw's guide arm and end in blind bores with 5 mm of wall remaining. At minimum opening the screw tips have 2 mm of clearance before the blind ends. |
| Rod housing | A rounded housing sits directly on top of the right jaw with a compact transition into the jaw body. The design calls for both jaws to be wider than the housing. The current left jaw is 35 mm wide and the housing is Ø36 mm, so the left jaw width is still open. |

The coarse hand-screw concept was informed by the local C-clamp reference `private/c_clamp_orange_black_H2C.3mf`. The dovetail design borrows the flared rail profile and tapered entry from the DevKit adapter, arranged here as an upper and lower guide. [DevKit dovetail source](https://github.com/wlas76/openscad_devkit_adapter/blob/0c624746406342012e6a905b328d00a6eabc71eb/models/plates/stack_dovetail.scad)

## OpenSCAD models

| File | Purpose |
| --- | --- |
| [assembly.scad](assembly.scad) | Current adjustable clamp assembly with both jaws, two screws and optional rail and rod references. |
| [left_jaw.scad](left_jaw.scad) | Purple sliding jaw with two rails and two blind threaded bores. |
| [right_jaw.scad](right_jaw.scad) | Green fixed jaw with two blind guide grooves, two smooth screw bores and the rod housing. |
| [clamp_screw.scad](clamp_screw.scad) | Standalone coarse-thread hand screw. Use two in the assembly. |
| [clamp_geometry.scad](clamp_geometry.scad) | Shared dimensions, guide profiles, thread geometry and travel limits. |

The [clamp concept](clamp-draft.svg), [separate jaw sketches](clamp-jaws-draft.svg), [one-piece clamp](rail_clamp.scad) and [corner guide](corner_guide.scad) document earlier iterations. The cabinet bracket shown in the layout still needs a current OpenSCAD model.

### Assembly settings and prototype dimensions

Set `profile_thickness` in [clamp_geometry.scad](clamp_geometry.scad) to the nominal profile thickness across the clamping faces. The guide length, blind thread depth, screw length and travel limits follow this value. The wall-normal depth is set separately by `rail_depth`.

Set `jaw_gap` in [assembly.scad](assembly.scad) to the clear distance between the rail contact faces. It defaults to the nominal thickness and has a range of ±5%, or 95–105 mm at the 100 mm default. The right jaw and both screw heads stay seated while the left jaw moves. The reference profile shows a specimen that matches the selected opening. Use `show_reference = false` to hide the profile and rod, or `show_screws = false` to inspect the guide and screw bores. The rail height and both rod overhang settings control the preview geometry.

| Item | Current value |
| --- | ---: |
| Aluminum profile width × depth | 100 × 300 mm |
| Rod diameter / modeled bore diameter | 20 / 20.6 mm |
| Rod housing outside diameter | 36 mm |
| Jaw body height / left jaw width / right jaw width | 92 / 35 / 60 mm |
| Dovetail neck width / head width / height | 16 / 26 / 10 mm |
| Dovetail tapered entry length / guide clearance | 6 / 0.45 mm |
| Screw thread major diameter / root diameter / pitch | 24 / 18 / 8 mm |
| Screw axes, center to center / radial thread clearance | 36 / 0.45 mm |
| Smooth screw shaft diameter / green through-bore diameter | 24 / 25.6 mm |
| Blind thread depth / remaining wall | 145 / 5 mm |
| Smooth shank length / threaded length / total shaft length | 29 / 154 / 183 mm |
| Hand-grip head diameter × length | 34 × 18 mm |

The profile and rod sizes are project inputs. The clamp, thread and clearance values are prototype dimensions. Edit them in [clamp_geometry.scad](clamp_geometry.scad) and check the matching geometry together.

## Review and printing workflow

- Review clamp corrections in **top, front and right-side views**. Use separate three-view drawings when comparing the mating features of the individual jaws. Keep project files and drawing labels in English.
- Use the OpenSCAD 2021.01 CLI under `C:\WGA\Programme\OpenSCAD-2021.01-x86-64\openscad-2021.01` for source checks, CSG validation and PNG previews. Generate an STL only when an export is explicitly requested.
- Start fit coupons with rigid PETG on the Bambu Lab X2D, a 0.4 mm nozzle and the `0.20mm Standard` process preset. For a first jaw coupon, orient the guide travel and screw axis vertically. For a screw coupon, start with the grip head on the build plate and the shaft upright.
- In Bambu Studio `Preview`, inspect both dovetail entries, the groove lips, the thread flanks, the underside of the open guide and the round rod bore roof. Check whether the bore needs local support and keep support contacts clear of the sliding faces where practical.
- Test short matching guide and thread sections before printing the full parts. Check both rails for binding and play, the screws for hand engagement and tip clearance in the blind bores, and the rod in a bore coupon. Verify the assembled fit and intended load before use.
- Keep local reference material under `private/` out of Git commits.

The clamp and screws have been checked in OpenSCAD CSG at the nominal opening and both travel limits for 80, 100 and 120 mm nominal profile thicknesses. Three-view PNG previews use the 100 mm setting. Physical fit and load capacity are still unverified.
