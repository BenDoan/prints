# BOOX Picco pocket shields

## Open rail v16 · Windfield

[Open rail v16](picco_open_v16.scad) leaves the top 20 mm of the seated
reader clear above the low guides on both sides. The 3 mm plate shields
the screen. The 1.30 mm channels let the side controls slide past the
rails, and the lower grips hold the reader in place.

Open the file in OpenSCAD and preview with `part = "assembly"`. Set
`reading = true` to see the screen facing out. For pocket carry, slide
the reader bottom first into the open end with the screen facing the
plate. Select `part = "open"` or `part = "print_layout"` and render
with F6 to export the single piece outside the repository.

Windfield covers the back with rounded dashes that follow two overlapping
waves. Each recess is 3.15 × 1 mm and 0.2 mm deep. The pattern leaves
the bevel and spring slots clear. Increase `wind_scale` for broader
swirls or set `texture_depth` to zero for a smooth back.

Print in PLA at 100%, textured side down, with a 0.2 mm first layer
and supports off. The case measures 66.74 × 108.90 × 10.71 mm.
Check power button access on the first print. The preview uses an
estimated button position. The default fit includes a 1 mm correction
to both overall width and length from a test print. Set `width_correction`
and `length_correction` to zero to use the nominal device dimensions.

## Original v1 covers

Three alternative one-piece covers for a 62.54 × 105.48 × 5.53 mm reader.
The flat exterior prints on the bed. Place the reader screen down with its
top toward +Y. Viewed from the back, the two side buttons should be on the left.

### Choose a shield

Open `picco_v1.scad` in OpenSCAD. Set `part = "assembly"` and choose
`design` to preview a fit with F5. The gray reader and strap are reference
geometry and disappear on F6 and export. To print, select the desired
`part`, render with F6 and export to a location outside this repository.

| part | Printed size in mm (X × Y × Z) | How to use |
| --- | --- | --- |
| `snap` | 65.54 × 108.60 × 9.69 | Engage one short end. Ease the opposite clips outward to seat or release the other end. |
| `slide` | 65.86 × 109.38 × 10.09 | Insert the button-free long edge first from the left. Deflect the upper-left spring toward +Y to clear the corner. Push the exposed right edge leftward to remove. |
| `elastic` | 71.74 × 108.80 × 6.00 | Thread 12 mm flat elastic through both slots. Run it across the outside of the plate and around the reader back. Stitch the ends together on the back with light tension. |
| `print_layout` | 213.14 × 109.70 × 10.09 | All three alternatives with 5 mm gaps. Allow additional space for bed margins and any skirt. |

The elastic size above excludes the reader and band. With a 0.7 mm band,
the nominal stack is 9.53 mm before the seam. Keep the seam off the screen
side. To remove the reader, lift the band and slide the reader out from under
it, lifting clear of the corner stops.

### First print and fit

- Start with PETG, a 0.4 mm nozzle, 0.2 mm layers, three perimeters and
  enough solid layers for the 1.8 mm plate. Start without supports. Inspect
  the sliced hooks and confirm the slide spring slot remains open. Remove
  strings, burrs and rough edges before testing.
- Verify the 5.5 mm corner radius, button positions and flat bezel area.
  These are estimates from photos. The raised strips bear on the outer
  1.35 mm of the face. Confirm a rigid rim supports them, including when
  the reader shifts within the 0.25 mm per-side clearance.
- Test with a same-size blank first. Check the retention force, lift and
  latch travel. The slide tooth needs about 0.74 mm outward travel for
  the nominal centered insertion path. Adjust `catch_bite` or `clip_bite`
  if retention is too strong. Never force the reader into a cover.
- The nominal 0.8 mm air gap is unloaded. Check plate flatness and flex
  against a dummy under anticipated pocket loads. Increase `plate` or
  `air_gap` if it touches. The slide spans the longer distance between
  supports and especially needs this check. Keep grit away from the lands.
  Screen protection, clip life and fit have not been physically tested.
