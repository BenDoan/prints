---
name: openscad-simple
description: Use when designing, revising, checking, or exporting 3D-printable OpenSCAD parts and assemblies.
---

# OpenSCAD Simple

## Model

- Work in millimeters. Separate measured dimensions from estimates. For a photo or STL, establish scale from a known dimension or flag the scale as uncertain.
- Expose key dimensions and clearances at the top. Derive mating features from shared values. For example, set `bore_d = pin_d + 2 * radial_gap;`. Use `assert()` to catch impossible dimensions.
- Prefer native OpenSCAD. Use BOSL2 when available and helpful for rounding, threads or fasteners. Account for wall thickness, overhangs and print orientation. Use measured printer tolerances when available. For uncertain fits, suggest a small test piece.
- Define one module per piece. Give `part` a default of `"assembly"` and list each piece plus `"print_layout"`. Reuse the modules for installed positions and for printing flat, spaced apart at Z=0.

## Check

1. Render each piece and the layout with OpenSCAD. Read warnings and errors. For example, run `openscad -o box_lid_v1.stl -D 'part="lid"' box_v1.scad`.
2. Check exported meshes for watertightness, expected solid count and critical dimensions. Check assembled clearances, screw alignment and unintended intersections. Use `intersection()` to find overlapping volumes. Measure gaps separately. Sample moving joints through their travel.
3. Inspect angled views of the exported parts and assembly. Use sections for hidden features. Compare exported meshes across revisions to catch unintended changes. Fix issues, render again and recheck.

## Deliver

Start at `v1` and increment once per delivered revision. Keep earlier versions. Use the same version in all filenames.

Inset the version number whenever possible. If an inset is impractical, emboss it instead. Prefer an interior surface for either type of mark. Keep the number legible and clear of mating surfaces so it preserves fit, strength and function.

Provide the editable source, part and layout STLs, and preview images. Briefly report critical measurements, assumptions and any checks you could not run.
