# OpenSCAD design rules

- Give each project its own directory.
- Design every model in OpenSCAD code. Save the source as plain-text `.scad` files.
- Never save STL files or other binaries in this repository, even temporarily.
- Design every part for 3D printing. Account for wall thickness and fit between mating parts. Minimize overhangs and avoid unnecessary supports.
- Support rendering each part individually, the assembled model, and a print layout. Use installed positions for the assembly.
- Default individual parts and print layouts to the intended printing orientation, with each part resting on Z=0.
- Preserve existing dimensions and functionality unless the requested revision explicitly changes them.
- Define adjustable dimensions as named parameters at the top of each file. Use millimeters and derive related dimensions from those parameters.
- Start each part at version 1 and increment its version with each design revision.
- Inset the version number whenever possible. If an inset is impractical, emboss it instead. Prefer an interior surface for either type of mark. Keep the number legible and clear of mating surfaces so it preserves fit, strength and function.
- Maintain a changelog for each model in its project directory. Include an entry for every version number, starting with v1. Describe the initial design in v1 and summarize what changed from the previous version in each later entry. Update the changelog with every revision.

## Render and verify

- Fully render each printable part and verify that its geometry is watertight and manifold. Resolve all rendering errors before delivery.
- Always share screenshots of the final render of each new or revised part with the user. Include an angled overview and any additional views needed to show critical features. Keep screenshots outside the repository.
- Open and inspect the screenshots yourself before delivery. Compare the shape, feature placement, print orientation, and any version markings against the request. Fix discrepancies, render again, and inspect the updated screenshots before sharing them.
