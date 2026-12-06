# Lift-up roof replica mailbox

Concept B developed for the existing brick mounting location. The façade reproduces the stepped garage wing, left chimney, paired sash windows, red louvered shutters, running-bond brick, canted bay and gabled entry in the house photo. The photo obscures the main roof plane. The mailbox roof uses a 3° slope that drains forward behind the long white eave.

![Assembled mailbox](renders/isometric.png)

| Design dimension | Current CAD |
| --- | ---: |
| Closed width, including garage wing | 614 mm |
| Closed height, including chimney | 404.4 mm |
| Closed projection from brick, including porch | 230.6 mm |
| Structural main box depth before stand-off and details | 148 mm |
| Clear entrance between the collar's side rails | 440 mm |
| Clear entrance front to back | 132 mm |
| Raised rack to top rim | 339 mm |
| Flat mail in digital insertion check | 431.8 × 330.2 × 12 mm |
| Existing anchor centers | 165.1 mm apart, modeled horizontally |
| Nominal roof opening | 72° |

The fixed 144 mm garage wing is a separate enclosure. The full main chamber is available for mail. The 46 mm rear stand-off provides room for the stock hinge and a drain gap.

## Files

- [Assembly, hardware, mounting and slicer guide](ASSEMBLY.md)
- [Front](renders/front.png) · [Side](renders/side.png) · [Rear](renders/rear.png) · [Isometric](renders/isometric.png) · [Roof open](renders/roof-open.png)
- [Exploded assembly](renders/exploded.png) · [Interior cross-section](renders/section.png) · [Mounting plate](renders/mounting.png)
- [Parametric assembly](mailbox.scad) · [Dimensions, tolerances and colors](parameters.scad) · [Shell and hardware interfaces](shell.scad) · [Façade and roof details](architecture.scad) · [Printable-part definitions](parts.scad)
- [Full assembled 3MF reference](exports/assembled-reference.3mf) · [Print index and plate contents](exports/print-index.json) · [Wall adapter DXF](exports/wall-adapter-165.1mm.dxf)

The assembled 3MF is a viewing model. Use the individual STLs or bed-sized 3MF packages for fabrication. The index lists filament, repeat count and checked bounds for every model. The print plates encode named base materials. Check each object's assignment against the printer's IFS slots when importing. [Flashforge AD5X multicolor workflow](https://wiki.flashforge.com/en/ad5x/manual/print_via_orca_flashforge) · [3MF Core Specification](https://3mf.io/spec/core-v1-3-0/)

## Verification and editing

OpenSCAD Manifold evaluated the assembly and each printable model. The export script checks closed, consistently wound STL meshes at zero bed height, the 210 mm size limit, STL quantities and 3MF package integrity. The largest model dimension is just under 180 mm. A digital collision test found a clear vertical path for the 17 × 13 × 0.47 in test item with the lid open. The lid and moving hinge-leaf envelope cleared the enclosure at ten sampled angles through 72°, excluding the hinge's intended barrel contact. The actual stock hinge, stay and catch drilling patterns are transferred from the hardware used. Print the coupons before a full run and perform the physical fit and water tests in the assembly guide.

Open mailbox.scad and select assembly, open, exploded, section or a named part in the Customizer. Dimensions and tolerances live in parameters.scad. Run python3 export.py and ./render-views.sh from this folder with a Manifold-capable OpenSCAD on the path. [OpenSCAD command-line manual](https://files.openscad.org/documentation/manual/Using_OpenSCAD_in_a_command_line_environment.html)
