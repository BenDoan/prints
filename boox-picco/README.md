# BOOX Picco pocket shields

## Open rail v22 · left USB-C notch

[Open rail v22](picco_open_v22.scad) lets you charge the Picco with the
screen facing the protective plate. Slide the reader in bottom first,
then connect the cable on the left. Unplug before sliding the reader
out. The right rim covers the port when the screen faces out.

The assembly preview shows a straight 14 × 8 mm plug housing. The port
height is estimated. Check the fit gently before pushing the plug home.
Set `reading = true` to preview the other orientation.

Print at 100% in PLA with the Asanoha texture on the bed and supports
off. Check that the two 8 mm bezel springs can flex freely. Select
`part = "open"` or `part = "print_layout"` for the same one-piece case.

For the tested export, work in a temporary directory outside the repo.
Use OpenSCAD with CGAL to export `blank()` and `version_cut()` separately
as binary STLs. In a temporary copy of the source, replace the two calls
inside `sleeve()` with imports of those STLs, leaving the notch and
texture cuts in place. Export the final case with the Manifold backend.

See the [changelog](CHANGELOG.md) for earlier designs and fit changes.

## Open rail v19 · tapered springs and Asanoha edge fade

[Open rail v19](picco_open_v19.scad) keeps the v18 grip pad positions,
thumb scoop, switch channels and 20 mm power opening. The new slot shape
widens each spring base toward the anchor. The rail lips and the inside
edge of the channel sill are rounded. The closed end has a 1.65 mm bevel
and a recessed version mark beside the thumb scoop.

The plate tapers from 3 mm around the perimeter to 2.6 mm at the center.
That gives a nominal 1.2 mm central screen gap when the bezel is seated.
The Asanoha grooves are shallower near the edges, with the outer stars
aligned to the spring slots. At least 2.17 mm of material remains beneath
the grooves. The thinner center may flex more than v18.

Print in PLA at 100%, textured side down, with supports off. Try a
0.20 mm first layer followed by 0.14 mm layers with a 0.4 mm nozzle.
Use the two-pass export below with `picco_open_v19.scad` in the wrapper.
Set `texture_depth=0` only in the first pass and restore 0.43 for the second.

## Open rail v18 · Asanoha

[Open rail v18](picco_open_v18.scad) repeats Asanoha (swatch 09) across the
back with stars spaced 11.6 mm apart. The 45° grooves are 0.43 mm
deep along the lattice and 0.39 mm deep along the shorter spokes, leaving
at least 2.57 mm of the plate. The grooves stop before the bevel and
spring slots.

The v18 mark is recessed 0.4 mm into the bottom stop. Removing the
raised lettering brings the overall length to 108.58 mm. The reader
pocket, grips, control channels and 20 mm power opening match v16.

Print in PLA at 100% with the texture against the bed and supports off.
With a 0.4 mm nozzle, try a 0.20 mm first layer and 0.14 mm layers above.

For a fresh STL, use two OpenSCAD passes in a temporary directory outside
the repository. Single-pass STL exports can collapse narrow triangles at
the rail transitions or groove intersections. First render the case with
CGAL, `part="open"` and `texture_depth=0`, saving it as `smooth.stl`.
Then use the default texture settings and the Manifold backend to render
the following wrapper beside that STL and a copy of the source.

```scad
use <picco_open_v18.scad>
$fn = 64;
difference() {
    import("smooth.stl");
    texture();
}
```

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
