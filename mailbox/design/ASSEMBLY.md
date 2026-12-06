# Printing, assembly and mounting

## Print and calibrate

Use dry outdoor-grade PETG and the AD5X profile for your nozzle and build surface. Assign filament using the [print index](exports/print-index.json), or check each named object on the 3MF plate against the IFS slots. The single-color structural plates reduce swaps. The mixed detail plates group the trim, shutters and glazing. [Flash Studio import guide](https://wiki.flashforge.com/en/Flash-Studio/Flash-Studio-Desktop/quick_start_guide) · [AD5X multicolor workflow](https://wiki.flashforge.com/en/ad5x/manual/print_via_orca_flashforge)

| Filament | Parts |
| --- | --- |
| Warm greige · #BCB2A4 | Lap siding, back panels, bay body and entry pediment |
| Warm white · #F3EDE1 | Fascia, trim, window frames, garage door, lid pull and chimney cap |
| Brick red · #91433C | Brick courses, shutters, entry door and chimney |
| Slate blue-gray · #414D57 | Window panes (all glazing files), roofs, seam covers, raised racks and steps |

Print the window panes in slate blue-gray and the window frames in warm white. The panes share the roof's filament in the four-color kit.

| Slicer setting | Starting point |
| --- | --- |
| Nozzle and layers | 0.4 mm nozzle. 0.20 mm structure, 0.16 mm for detail if desired. |
| Walls and skins | 5–6 perimeters and 6 top and bottom layers on case and lid. Use 3–4 perimeters on decorative pieces. |
| Infill | 25–30% gyroid for structural parts, 12–18% for the decorative bay core. Use solid fill around screw holes where the profile leaves sparse infill. |
| Temperatures | Use the filament maker's profile. Flashforge gives 220–240 °C nozzle and 70–80 °C bed for its standard PETG. |
| Speed | Start near 25–35 mm/s for the first layer and 45–65 mm/s for outer walls. Tune the remainder to your filament and coupons. |
| Adhesion | Use a 5–7 mm brim on large panels if needed. Preserve the supplied face-up orientation on the textured walls and the flat base of the roof plates. |
| Supports | Start disabled. Inspect the short rim-cap bridge and the shallow grip recess in the layer preview. |

[Flashforge AD5X FAQ](https://wiki.flashforge.com/en/FAQ/faq-for-ad5x) · [Flashforge filament guide](https://wiki.flashforge.com/resource/common_resources/flashforge_filament_guide.pdf)

1. **Fastener coupon.** Test the selected bolts in the 4.1, 4.3, 4.5, 4.7 and 4.9 mm trial holes. Adjust the model or ream the printed holes to suit.
2. **Rim coupon.** Test 0.15, 0.25 and 0.35 mm clearance per side on the included 4 mm wall sample. Use the smallest setting that seats easily. The default is 0.25 mm.
3. **Gasket coupon.** Use the 1.8, 2.0 and 2.2 mm shims to trial compression of a 6 × 3 mm EPDM gasket. Use the gasket maker's permitted compression range.
4. **Hinge coupon.** Check fastener fit, nut access and the actual leaf and barrel geometry on a small section of sloped roof before drilling the full lid. Transfer the hinge hole pattern from the purchased hardware.
5. **Roof seam coupon.** Check the 0.35 mm butt joint, screw seating and sealant adhesion. The printed coupon underlap is a layout proxy for the metal strap used on the roof.

## Hardware and materials

Dry-fit metal stock and transfer each hole pattern from the printed panels. Use stainless machine screws, smooth exterior heads, washers and prevailing-torque nuts. Select length for the actual stack and keep bolt ends clear of the mail path.

| Hardware | Planning cut list and use |
| --- | --- |
| Main case angles | 16 × 16 × 2 mm aluminum angle. Four 340 mm uprights, two 448 mm floor rails, and two 140 mm floor rails. Notch the ends to clear intersecting legs as needed. |
| Main case splices | 23 × 2 mm aluminum flat stock. Eight vertical straps, four 144 mm and four 156 mm. Six 120 mm horizontal front and rear straps, two 108 mm side straps, and two 108 mm floor straps. |
| Garage frame | 16 × 16 × 2 mm angle and 23 × 2 mm flat stock. Four uprights at about 285 mm and four short base rails, cut to fit. Bridge the wall panel seam on the front, rear and outer side. |
| General fasteners | Approximately 250–275 M4 screws, washers and nuts for case and wing. Use 16 M4 flat heads for the roof seams and two M3 screws for the lid pull. Use exterior gasket washers or compatible sealant under the heads. |
| Lid seams | Two 23 × 124 × 2 mm metal underlaps. Print the two matching seam caps and bed the caps in sealant. |
| Hinge and support | A 300 mm stainless continuous hinge, about 30 mm open width with a barrel up to 5 mm. Fit it to a 420 mm stainless or aluminum 38 × 38 × 3 mm ledger angle with a roughly 9 mm packing strip under the fixed leaf. Transfer the purchased hinge's pattern and choose through-bolt length to suit. Isolate dissimilar metals in wet areas. |
| Lid prop and closure | Two small stainless spring or roller catches and a positive metal prop or locking stay. The modeled prop seats are **153 mm pin to pin** at full open. Use a captive metal prop with an engaged receiver and a spring clip for stowing it, or a sized stock locking stay. Preserve the clear slot beside the left wall. |
| Wall adapter | One 414 × 57 × 4 mm aluminum adapter, one 414 × 24 × 3 mm interior backing bar, six M5 threaded metal stand-offs at 42 mm effective length, and two 46 mm lower stand-off feet with EPDM pads. A 40 mm threaded stand-off and 2 mm of metal shims can make the required stack. |
| Masonry anchors | Commercial anchors compatible with the actual brick and hole diameter. The DXF's 7 mm anchor holes are pilot dimensions in the metal plate. Reuse the existing locations if the anchor and brick condition support it. |
| Sealing and trim | About 1.3 m of closed-cell outdoor 6 × 3 mm EPDM gasket, neutral-cure exterior sealant compatible with PETG and the metal stock, and a PETG-compatible adhesive for decorative inserts. |

## Assemble and seal

1. **Case.** Assemble the three front bays and three rear bays on a flat surface. Add the interior splice straps, upright angles, side panels, floor angles and three floor plates. Check diagonals before tightening the hardware. Seal seams over their overlaps and seal every exterior-through screw. Smooth the sealant at the rim and where the backing bar rests.
2. **Raised floor and garage wing.** Drop the three racks in with the slats up and keep the floor weeps clear. Assemble the garage wing on its own angles and bolt it to the predrilled right wall. Fasten and seal the fixed wing roof, then attach the fascia. Keep the wing's bottom weeps open.
3. **Rim and gasket.** Seat six front and rear U caps and two side caps on the walls. Seal cap sockets and end joints. Install the gasket as a continuous loop with tight corner butt joints. The modeled closed gap is 2 mm. Confirm even compression with the gasket coupon.
4. **Roof.** Mate the roof modules using the two metal underlaps. The straps are at y = 12–136 mm, inside the gasket. Seat their exterior screw heads flush, seal the heads, and fill both seams. Keep the underside flush where each seam crosses the gasket. Bond the full-length cap over each seam. Mount the skirts and through-bolt the center pull using the two 3.5 mm holes. Seal the pull's screws and bond the chimney base.
5. **Moving hardware.** Bolt the fixed ledger to the rear case. Use the packing strip to support the fixed leaf. The nominal hinge pin is y = 165 mm, z = 354.6 mm. The moving leaf sits under the lid behind the gasket. Keep moving-leaf screws centered near y = 156 mm, clear of the gasket's outside edge at y = 147.1 mm. Support the roof while testing its 72° range. Transfer-drill the actual prop and catch patterns, seal the fasteners and set the catches for even compression. Check that the hold-open hardware locks before taking your hand off the lid.
6. **Architectural trim.** Bond the glazing behind the white frames and dry fit all trim before bonding. Install hardware behind the inserts first. Attach the bay core, windows, lower siding and roof, then the storm door, portico posts, steps and gable. Fit the shutters, garage inserts and chimney cap. Keep the moving hardware serviceable.

## Mount to brick

The current plate assumes a **horizontal pair on 165.1 mm centers**. The anchor centers sit **124.45 mm** and **289.55 mm** from the left cut edge and **28.5 mm** above the lower edge. Check the pattern against the existing holes before drilling the adapter. [1:1 wall-adapter DXF](exports/wall-adapter-165.1mm.dxf)

1. Check the old anchors and the condition of the surrounding brick against the weight of the completed and loaded box, including the pull on it during lid operation. Use compatible masonry fasteners and an appropriate pattern if the existing pair cannot be reused. The CAD cannot verify the brick or installed anchor capacity.
2. Attach the six threaded stand-offs to the wall adapter and recess the rear fastener heads. Fit the adapter to the brick with the anchor heads facing out. Check that stand-offs bear on a common plane. Fit the two lower feet so they bear against the wall when the box is installed.
3. With the roof open and the mail racks out, lift the box into place. Use the M5 screws through the interior backing bar and rear wall into the six stand-offs. Check that the bottom feet contact the brick and that the rear drain gap remains open.
4. Test the hold-open prop and catches. Insert a flat full-size test item. Place dry paper on the mail rack and use a low-pressure spray over the closed roof and front to check the seams, gasket, and screw penetrations. Pour a small amount of water into the bottom trough area to confirm the weeps drain below the rack. Correct any leak and repeat the tests before outdoor use.
