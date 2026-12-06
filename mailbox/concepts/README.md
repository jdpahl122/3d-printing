# Architectural replica mailbox concepts

**Recommend B, the lift-up roof.** It opens the full width of the main house, retains the brick façade as a fixed surface, and uses one moving assembly. The owner confirmed the mounting location has no clearance concerns.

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

The existing mailbox body measures **17 × 13 × 6 in** (width × height × depth), excluding projections such as the steps. The preferred capacity is now **17 × 13 in (432 × 330 mm) flat**. The concept images above show the earlier 9 × 12 in envelope.

For a roomier version of B, budget roughly **440 mm of clear opening width and 340 mm of clear storage height**. Retaining the garage wing and the photographed proportions puts the initial assembled size estimate near **24 in wide × 16 in tall**, including the chimney. Final dimensions depend on the gasket, hinge and interior supports. The printer's 210 mm target applies to each module. For this wider version, budget at least three modules across the main roof and keep the body depth near the current 6 in as a starting point.

The four preliminary PETG colors are warm greige for siding, warm white for trim and the garage door, muted brick red for brick and shutters, and dark slate for the roofs and glazing. Relief separates the brick courses and shutter louvers without adding more filament colors. Use separate face-down or flat-printed trim and glazing pieces where practical. Start with 3.6 mm nominal shell walls and divide the shell and roof into parts within 210 × 210 × 210 mm. Locate panel joints along the brick-to-siding transition, corner trim and shingle courses.

For B, the proposed weather details are an overlapping roof skirt, a recessed gasket inside the drip line, rear flashing over the hinge, and an outward-draining channel below a raised mail floor. The CAD should accept off-the-shelf stainless hinges on accessible, mechanically fastened pads. Allow for a concealed metal mounting bracket and commercial masonry anchors. Fit the mounting pads to the selected hardware's published hole pattern and leave access to remove and replace it.

## Open decisions before detailing

1. Select A, B or C. The existing body dimensions, flat mail footprint and absence of clearance concerns are confirmed.
2. Confirm the maximum thickness of the largest mail item.
3. Confirm whether to reuse the existing holes and whether wind-driven rain or snow routinely reaches the mailbox. For hole reuse, measure center-to-center spacing and their locations relative to the trim.

## OpenSCAD source

Open `mailbox.scad` in OpenSCAD and use the Customizer to select the concept and pose. Dimensions and filament colors live in `parameters.scad`. Run `./render-previews.sh` with OpenSCAD on the path to regenerate the individual views. [OpenSCAD command-line documentation](https://files.openscad.org/documentation/manual/Using_OpenSCAD_in_a_command_line_environment.html)

OpenSCAD Manifold evaluated the three closed models and four shown open poses. I inspected the rendered poses and measured their bounding boxes. These are concept models for the selection step. The selected design still needs a hardware and clearance review, part layout within the print envelope, calibration pieces, and a printed fit and water test.
