# Wardrobe rod supports

The project supports a horizontal wardrobe rod between a wall-mounted aluminum profile and the upper edge of a cabinet. The rod runs perpendicular to the wall. A two-piece clamp supports the rod at the wall end, and an L-shaped bracket with a guide eye supports it at the cabinet end.

## Installation layout

- **Wall end.** The rectangular aluminum profile is mounted vertically on the face of the wall and projects into the room. Its nominal thickness in the clamping direction is 100 mm and its wall-normal depth is 300 mm. Viewed from the room toward the wall, the Ø20 mm rod runs along the right side of the profile.
- **Rod at the clamp.** The round rod housing sits directly on the green jaw. The wall-facing end of the rod projects a short distance past the housing and stops short of the wall. The current assembly preview uses a 15 mm overhang on that side.
- **Cabinet end.** The cabinet runs perpendicular to the wall and sits under the free end of the rod. The L-bracket sits flush at the wall-facing upper cabinet edge. Its vertical leg bears against that end face. The horizontal leg sits flush with the cabinet top and carries the guide eye. The rod rests in the eye. The bracket is centered under the rod and eye, with equal margins on both sides.
- **Open cabinet dimensions.** The cabinet height, wall-to-cabinet spacing, panel thickness, usable mounting area, bracket dimensions and rod length still need measurement or confirmation. The original cabinet size entry of 1.60 cm is unresolved.

The layout drawing shows both rod supports in the nominal OpenSCAD assembly, with reference geometry for the profile, rod and cabinet. [Installation layout](layout.svg)

## Clamp design

| Feature | Agreed design |
| --- | --- |
| Jaws | Two thick L-shaped jaws interlock beyond the free edge of the aluminum profile. Their room-facing end surfaces are flush. |
| Guide | The purple left jaw has one dovetail rail above its guide arm and one below it. The green right jaw has matching upper and lower grooves. The guide spans the mating face, centers the jaws and slides parallel to the screws. Its outer side is open between the grooves. Both grooves end inside the green jaw, leaving the face around the two screw heads solid. |
| Guide clearance at the stop | At the nominal 100 mm opening, the green guide ends 15 mm before the left jaw shoulder with the default compressed TPU inserts. The clearance at a 100 mm rigid-jaw opening is 10 mm. |
| Screw positions | Two thick coarse-thread screws are stacked vertically inside the guide and close together. Both are installed from the right and tightened by hand using rounded, scalloped grip heads. |
| Screw passages and threads | The green jaw has two smooth through-bores. Each screw has a smooth cylindrical shank through the solid green bore. Both threads start at the tip of the purple jaw's guide arm and end in blind bores with 5 mm of wall remaining. At minimum opening the screw tips have 2 mm of clearance before the blind ends. |
| Rod housing | The housing has a rounded crown and two vertical sides that meet the right jaw. Its profile-side wall sits flush with the aluminum profile's side face. Its outer side lines up with the right jaw so the screw-side body has no projecting strip. |
| Grip inserts | Two identical TPU blocks slide in from the wall-facing ends of the jaws. Each block has a continuous dovetail cross-section that seats 6.3 mm deep. The sloped edges continue across the jaw face to the exposed contact surface, which protrudes 3 mm before tightening. |

The coarse hand-screw concept was informed by the local C-clamp reference `private/c_clamp_orange_black_H2C.3mf`. The dovetail design borrows the flared rail profile and tapered entry from the DevKit adapter, arranged here as an upper and lower guide. [DevKit dovetail source](https://github.com/wlas76/openscad_devkit_adapter/blob/0c624746406342012e6a905b328d00a6eabc71eb/models/plates/stack_dovetail.scad)

## OpenSCAD models

| File | Purpose |
| --- | --- |
| [assembly.scad](assembly.scad) | Both rod supports in their installed positions, with optional profile, rod and cabinet references. |
| [cabinet_corner_holder.scad](cabinet_corner_holder.scad) | Draft L-bracket for adhesive mounting at the cabinet corner, with a centered arched housing. |
| [left_jaw.scad](left_jaw.scad) | Purple sliding jaw with two rails and two blind threaded bores. |
| [right_jaw.scad](right_jaw.scad) | Green fixed jaw with two blind guide grooves, two smooth screw bores and the rod housing. |
| [clamp_screw.scad](clamp_screw.scad) | Standalone coarse-thread hand screw. Use two in the assembly. |
| [grip_insert.scad](grip_insert.scad) | Standalone TPU grip insert in print orientation. Print the same part twice. |
| [clamp_geometry.scad](clamp_geometry.scad) | Shared rod housing and bore, clamp dimensions, guide profiles, thread geometry and travel limits. |

The [clamp assembly drawing](clamp-draft.svg) and [separate jaw drawings](clamp-jaws-draft.svg) show the current clamp geometry. The [one-piece clamp](rail_clamp.scad) and [corner guide](corner_guide.scad) document earlier iterations.

### Cabinet corner holder draft

The 54 mm-wide bracket has flat contact faces for adhesive strips on the cabinet top and the wall-facing end. The top leg reaches 30.8 mm onto the cabinet and the front leg drops 40 mm below the top. Both legs are 8 mm thick. The assembly models the bracket flush against the cabinet surfaces.

The 36 mm-wide, 23.8 mm-long housing uses the clamp jaw's arched shape and Ø20.6 mm round through-bore. The assembly centers both bores on the same axis. Set `cabinet_edge_gap` to the distance from the room-facing end of the clamp's rod housing to the cabinet edge. The draft uses 160 mm and places the rod axis 23 mm above the cabinet top. Adjust `cabinet_rod_height` and `rod_room_end_overhang` to match the installation. At the draft settings the rod extends 34.2 mm past the cabinet holder. For a clamp-only view, set `show_cabinet_holder = false`.

### Assembly settings and prototype dimensions

Set `profile_thickness` in [clamp_geometry.scad](clamp_geometry.scad) to the nominal profile thickness across the clamping faces. The guide length, blind thread depth, screw length and travel limits follow this value. The wall-normal depth is set separately by `rail_depth`.

Set `jaw_gap` in [assembly.scad](assembly.scad) to the clear distance between the TPU contact faces. It defaults to the nominal thickness and has a range of ±5%, or 95–105 mm at the 100 mm default. The right jaw and both screw heads stay seated while the left jaw moves. The reference profile matches the selected opening. The `pad_compression` setting represents geometric compression of each insert in the assembly and defaults to 0.5 mm. Use `show_grip_inserts = false` to inspect the empty slots. The remaining preview toggles control the reference geometry and clamp screws.

Use **F5 (Preview)** when moving or resizing the assembly. It shows the screws and blind bores as smooth cylinders with the same outer diameters and lengths. Set `show_preview_threads = true` to inspect the actual threads in F5 or include them in a CSG export. **F6 (Render)** and mesh exports use the full thread geometry. The standalone jaw and screw files also show the full threads by default.

| Item | Current value |
| --- | ---: |
| Aluminum profile width × depth | 100 × 300 mm |
| Rod diameter / modeled bore diameter | 20 / 20.6 mm |
| Rod housing outside width | 36 mm |
| Profile contact depth / guide block depth along Y | 55 / 50 mm |
| Jaw body height / left jaw width / right jaw width | 92 / 35 / 36 mm |
| Dovetail neck width / head width / height | 16 / 26 / 10 mm |
| Dovetail tapered entry length / guide clearance | 6 / 0.45 mm |
| Screw thread major diameter / root diameter / pitch | 24 / 18 / 8 mm |
| Screw axes, center to center / radial thread clearance | 36 / 0.45 mm |
| Smooth screw shaft diameter / green through-bore diameter | 24 / 25.6 mm |
| Guide tongue length / solid wall under the screw heads | 97 / 23 mm |
| Blind thread depth / remaining wall | 127 / 5 mm |
| Smooth shank length / threaded length / total shaft length | 23 / 136 / 159 mm |
| Hand-grip head diameter × length | 34 × 18 mm |
| TPU grip height at jaw face / unloaded contact height / length | 72 / 70.1 / 49.7 mm |
| Unloaded protrusion toward the profile | 3 mm |
| Insert depth into jaw / unloaded total thickness / flank clearance | 6.3 / 9.3 / 0.3 mm |
| Outer body edge radius / guide tongue and rim radius | 2 / 1 mm |

The profile and rod sizes are project inputs. The clamp, thread and clearance values are prototype dimensions. Edit them in [clamp_geometry.scad](clamp_geometry.scad) and check the matching geometry together.

The exposed edges of the jaw bodies, guide tongue, rod housing and hand-grip heads are rounded. The guide rail and groove profiles and the screw bores retain their fit dimensions. F5 uses fewer segments for the rounded edges. [Night Light edge treatment](https://github.com/wlas76/openscad_night_light/blob/ee869a7315cb3fe2464c5602f2ef1909be67eb61/night_light.scad)

The compact clamp spans 109 mm along the wall-normal Y axis, down from 157 mm in the earlier prototype. Set `jaw_contact_depth` and `guide_depth` to adjust the two sections. The current model checks that they leave room around the screw and dovetail envelopes.

## Review and printing workflow

- Review clamp corrections in **top, front and right-side views**. Use separate three-view drawings when comparing the mating features of the individual jaws. Keep project files and drawing labels in English.
- Use the OpenSCAD 2021.01 CLI under `C:\WGA\Programme\OpenSCAD-2021.01-x86-64\openscad-2021.01` for source checks, CSG validation and PNG previews. Generate an STL only when an export is explicitly requested.
- Start fit coupons with rigid PETG on the Bambu Lab X2D, a 0.4 mm nozzle and the `0.20mm Standard` process preset. For a first jaw coupon, orient the guide travel and screw axis vertically. For a screw coupon, start with the grip head on the build plate and the shaft upright.
- In Bambu Studio `Preview`, inspect both dovetail entries, the groove lips, the thread flanks, the underside of the open guide and the round rod bore roof. Check whether the bore needs local support and keep support contacts clear of the sliding faces where practical.
- Test short matching guide and thread sections before printing the full parts. Check both rails for binding and play, the screws for hand engagement and tip clearance in the blind bores, and the rod in a bore coupon. Verify the assembled fit and intended load before use.
- Print two grip inserts separately in TPU. TPU 95A HF, a 0.4 mm nozzle and 0.20 mm layers are starting points for the fit prototype. Use the TPU material profile in Bambu Studio and print with the flat gripping face down as modeled. Inspect the retaining shoulders in `Preview`, then check the insertion fit and protrusion before clamping. Install the inserts from the wall-facing side and slide each one to its stop. Verify grip and creep on the actual profile under the intended load before relying on the mount.
- Keep local reference material under `private/` out of Git commits.

The clamp and screws have been checked in OpenSCAD CSG at the nominal opening and both travel limits for 80, 100 and 120 mm nominal profile thicknesses. Three-view PNG previews use the 100 mm setting. Physical fit and load capacity are still unverified.
