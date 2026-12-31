# BOOX Picco case changelog

The original pocket shields led to a reversible sleeve in v2. From v4
onward, this history follows the open-rail sleeve. Version numbers include
prototypes. Links point to the case sources available in this directory.

## v22 — Left USB-C notch

- Mirrored the single notch and thumb scoop from v21-01. The opening
  aligns with the port 15.9 mm left of center when the reader is screen
  down. The right rim stays intact, so charging is limited to screen-down
  carry. The rails, bezel springs and Asanoha back are unchanged.
- The [v22 source](picco_open_v22.scad) previews a straight 14 × 8 mm
  plug housing. It cleared the modeled case with 0.5 mm of extra space
  on each side after accounting for reader play. The vertical port
  position is estimated. Physical fit remains untested.

## v21 — Five USB-C openings (local prototypes)

- Adapted the v20 closed end to a socket approximately 15.9 mm right of
  center with the screen up. Kept the rails, lower grips and bezel springs.
  Moved the recessed version and variant number to the inside of the plate.
- Compared a single right notch (1), twin pockets (2), a low thumb saddle
  (3), two slots cut through the plate (4) and a wide scoop (5). Designs
  2–5 allow charging in either orientation.
- A straight 14 × 8 mm plug housing cleared all intended openings in CAD.
  Design 4 also cleared a 14 × 10 mm housing. The vertical socket position
  is estimated and physical fit still needs a test print.

## v20 — Anti-rattle bezel pads (local prototype)

- Added two flexible pads under the bezel, one along each rail. Each pad
  spans 8 mm, rises 0.28 mm above its support and has 0.36 mm of space
  underneath to flex.
- The pads take up the nominal 0.22 mm of play with 0.06 mm of intended
  deflection. The modeled controls cleared both rails during insertion.
  Fit and rattle reduction still need a test print.

## v19 — Tapered springs and a lighter center

- Widened the lower springs at their roots and narrowed their tips.
  Rounded the rail lips and channel edges, deepened the closed-end bevel
  to 1.65 mm and removed the orientation dimple.
- Tapered the plate from 3 mm at the rim to 2.6 mm at the center, increasing
  the nominal center screen gap from 0.8 to 1.2 mm. Made the Asanoha
  grooves shallower near the edges and aligned the pattern with the slots.

[v19 source](picco_open_v19.scad)

## v18 — Asanoha and recessed lettering

- Replaced Windfield with Asanoha pattern 09. The lattice repeats every
  11.6 mm, with 0.43 mm deep main grooves and 0.39 mm deep spokes.
- Recessed the version mark 0.4 mm into the bottom stop. Removing the
  raised lettering shortened the exterior from 108.90 to 108.58 mm
  without changing the reader pocket.

[v18 source](picco_open_v18.scad)

## v17 — Sloped Windfield grooves

- Changed the flat-bottomed dashes to 45° V-grooves to reduce bridging
  over the recesses. Kept the dash positions and increased the width
  from 1 to 1.2 mm and the depth from 0.2 to 0.6 mm.

## v16 — Windfield and more power button access

- Increased the opening above the tall rails from 18 to 20 mm on both sides.
- Replaced the Lens grid with curved rows of rounded Windfield dashes,
  each 3.15 mm long, 1 mm wide and 0.2 mm deep.

[v16 source](picco_open_v16.scad)

## v15 — Longer rails and deeper control channels

- Extended the tall rails toward the mouth, leaving the top 18 mm clear
  for the power button. Added a 5 mm transition to the low guides.
- Deepened the channels from 0.8 to 1.3 mm relative to the guide faces
  so the switch and page buttons could slide through in either orientation.

## v14 — Thicker back plate

- Increased plate thickness by 50%, from 2 to 3 mm. Raised the bezel
  supports and retaining lips together to preserve the internal clearance.

## v13 — Lens grid

- Replaced the halftone dots with the Lens variant of the warped grid.
  The cells widen toward the center while the plate stays flat. The
  1.05 mm wide grooves stop short of the bevel and spring slots.

## v12 — Halftone

- Replaced the side grooves with 29 staggered rows of 16 recessed dots.
  Dot diameters vary from 0.96 to 2.06 mm across the back.

## v11 — Open top restored

- Removed the upper retaining lips introduced in v10, restoring the v9
  geometry and leaving the lower spring grips in place.

## v10 — Upper retaining lips

- Added a short tapered lip near each top corner to limit lift. Each lip
  overlapped the reader by 0.8 mm with 0.12 mm of nominal vertical play.

## v9 — Solid bottom rim

- Removed both debris outlets below the thumb scoop. Kept the two side
  slots open so the lower grips could flex.

## v8 — Textured back and lower grips

- Thickened the plate from 1.8 to 2 mm and cut seven curved grooves on
  each side of the back. Rounded the exposed edges.
- Moved the grips 4.5 mm toward the bottom stop to shorten the part of
  the slide under tension. Added a tactile dimple and two debris outlets.

## v7 — Wider thumb scoop

- Widened the scoop from 30 to 34 mm and its flat center from 9 to 13 mm.
  Moved the version mark outward to clear the wider shoulder.

## v6 — Longer cover and revised grip

- Extended the insertion end by 3 mm to cover the exposed top of the
  reader. Kept the bottom stop and control channels in place.
- Set the spring length, slot ends and pad shape midway between v4 and v5
  to balance insertion force and retention.

## v5 — Easier insertion in PLA

- Flared the mouth, tapered the lip entrances and widened the thumb scoop
  from 25 to 30 mm. Thickened the plate from 1.6 to 1.8 mm.
- Lengthened the springs, rounded the grip pads and slot ends, and made
  left and right grip independently adjustable.

## v4 — Lower switch clearance

- Split the open-rail sleeve into its own model. Added mirrored channels
  starting 20 mm above the reader bottom for the switch measured at
  23 mm from the bottom with a 0.5 mm projection.
- Moved the grip centers to 16 mm above the bottom, below the switch path.

## v3 — Tighter sleeve fit

- Reduced the modeled sleeve width and length by 1 mm each in response
  to a loose test print. The correction applies to each total dimension.
  Kept the depth unchanged and made open rails the default preview.

## v2 — Reversible sleeve and shield fit corrections

- Introduced a bottom-first slide-in sleeve with open or guarded rails,
  lower spring grips and a thumb scoop. The screen faces the plate for
  pocket carry and faces out for reading.
- A separate v2 revision of the three original shields reduced their
  modeled width and length by 1 mm each.

## v1 — Original pocket shields

- Introduced snap-on, side-loading and elastic-band covers for the
  62.54 × 105.48 × 5.53 mm Picco. Raised bezel supports provided a nominal
  0.8 mm gap between the screen and the 1.8 mm protective plate.

[v1 source](picco_v1.scad)
