# Architectural replica mailbox concepts

**Recommend B, the lift-up roof, if the mounting position gives a comfortable reach above the box.** It opens the full width of the main house, retains the brick façade as a fixed surface, and uses one moving assembly. The handrail and door trim make the forward sweep of A and rightward travel of C more consequential at this site.

![Closed and open comparison of the three mailbox concepts](previews/comparison.png)

## What the photos show

- The main house has a broad two-story front with a continuous straight white eave and a brick chimney near the left end. The garage wing steps down on the right and repeats the eave. The front photo obscures the main roof plane. The CAD uses a shallow 4° drainage slope as a mailbox design assumption.
- Light warm-gray horizontal lap siding sits above red-brown running-bond brick on the main house. The garage wing is predominantly siding. The upper front has two pairs of white-framed sash windows and red louvered shutters. The garage wing repeats one pair over a light sectional door with a row of dark panes.
- The lower façade is asymmetric. The wide left bay has a shallow hipped cap, a broad center pane, canted side lights, and siding below. The right entry has a steeper front gable, white fascia and posts, and a glazed storm door over a darker red-toned entry. The preview simplifies the stoop and omits the freestanding rails.
- The old wooden replica establishes the heritage of the design and the brick mounting location between trim, with the handrail approaching from the lower left. The new façade follows the full-size house for the window pairings, brick courses, chimney and garage wing. Siding material and exact shades are visually inferred.

[Front elevation](previews/front.png)

## Access concepts

| Concept | How it works | Site and weather trade-offs |
| --- | --- | --- |
| **A · Eave hatch and drop-front** | Lift the slim leading roof strip to drop mail in from above. Open the full main façade at its plinth hinge to retrieve it. | The fixed roof covers most of the compartment during loading. The eave hatch and front door both need seals. The illustrated front swing reaches about **329 mm** from the back of the mailbox and **16 mm** below it. Check the handrail and walking space. |
| **B · Lift-up roof** | Lift the main roof at the front eave for both deposit and retrieval. The paired windows, bay and entry remain on the stationary façade. | The lid is larger, but one opening makes the rim and latch simpler to design and service. The modeled lid needs **60 mm above the closed chimney**, plus room for hands and mail. The rear hinge needs room between the enclosure and brick. |
| **C · Garage-wing cassette** | A tray under the main house slides sideways with the garage façade. A tilted mail pocket passes below the lower garage eave. | Fixed roofs cover the body. The sliding seal, exposed tray and runners add complexity. Allow about **325 mm** of clear travel to the right and more depth at the wall. |

- **A previews** · [Closed](previews/a-closed.png) · [Mail insertion](previews/a-deposit.png) · [Retrieval](previews/a-retrieval.png)
- **B previews** · [Closed](previews/b-closed.png) · [Open](previews/b-open.png)
- **C previews** · [Closed](previews/c-closed.png) · [Extended](previews/c-open.png)

## Sizing and manufacture

Closed bounding dimensions from the current CAD, rounded up to the nearest millimeter. Projection starts at the back of the modeled housing. Allow additional depth for mounting hardware and a wall gap.

| Concept | Width | Height including chimney | Projection |
| --- | ---: | ---: | ---: |
| A and B | 451 mm | 305 mm | 137 mm |
| C | 451 mm | 306 mm | 163 mm |

Each model uses a flat **9 × 12 in (229 × 305 mm)** envelope as its design target. The rendered sample is 6 mm thick. Final usable capacity will depend on the seal, hinge, tray and hardware clearances. If the measured brick opening is narrower than the concept, the first option is to compress the decorative garage wing while protecting the clear mail opening.

The four preliminary PETG colors are warm greige for siding, warm white for trim and the garage door, muted brick red for brick and shutters, and dark slate for the roofs and glazing. Relief separates the brick courses and shutter louvers without adding more filament colors. Use separate face-down or flat-printed trim and glazing pieces where practical. Start with 3.6 mm nominal shell walls and divide the shell and roof into parts within 210 × 210 × 210 mm. Locate panel joints along the brick-to-siding transition, corner trim and shingle courses.

For B, the proposed weather details are an overlapping roof skirt, a recessed gasket inside the drip line, rear flashing over the hinge, and an outward-draining channel below a raised mail floor. A concealed rear bracket would carry the masonry mounting hardware. A removable stainless hinge pin and replaceable latch would allow the moving parts to be serviced. These details need to be modeled against the site measurements before selecting hardware or printing joint samples.

## What to measure before detailing

1. Existing mailbox width, height and projection. Record the usable brick width between trim, room above the mailbox, the location of the handrail below it, and how far the box may project into the walkway.
2. Largest mail item that must fit flat, including its thickness.
3. Whether new mounting holes are possible. For hole reuse, measure center-to-center spacing and record their locations relative to the trim. Note how often wind-driven rain or snow reaches the mailbox.
4. An angled roof photograph if the real main-roof profile should be reproduced as part of the final design.

## OpenSCAD source

Open `mailbox.scad` in OpenSCAD and use the Customizer to select the concept and pose. Dimensions and filament colors live in `parameters.scad`. Run `./render-previews.sh` with OpenSCAD on the path to regenerate the individual views. [OpenSCAD command-line documentation](https://files.openscad.org/documentation/manual/Using_OpenSCAD_in_a_command_line_environment.html)

OpenSCAD Manifold evaluated the three closed models and four shown open poses. I inspected the rendered poses and measured their bounding boxes. These are concept models for the selection step. The selected design still needs a hardware and clearance review, part layout within the print envelope, calibration pieces, and a printed fit and water test.
