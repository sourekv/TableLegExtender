# Over-the-microwave shelf upgrade

7 Dec 2026 · Česky: [shelf_upgrade_CS.md](shelf_upgrade_CS.md)

**Status: done 12 Dec 2026.** Holes drilled with the jig and gauges, opened up to 5.3 mm, shelf bolted with four M5 × 10 bolts and flat nuts. The original silver bolts have been replaced with black ones, in the joint and on the frame.

The extendable telescopic shelf over the microwave is fixed at one width: where the two top sheet-metal panels overlap, they are joined with four M5 bolts and flat nuts, two at the front and two at the rear. The joint can be taken apart.

## The shelf

The top surface is made of two sheet-metal panels that slide over each other when the shelf is extended. Below, the width is held by two telescopic tube cross-bars with couplers. The legs are 18 mm square tubes standing in printed foot cups from this project (`boticka.scad`).

![The shelf on its foot cups, with the seam between the panels in the middle of the top](shelf_photo.jpg)

## Hole layout

![Section through the front edge, bolt axis in red](bolt_axis_sketch.png)

- The bolts go horizontally through the vertical folded edge of both panels, not vertically from above. The top surface stays smooth and the bolt heads do not get in the way of whatever stands or lies on the shelf.
- Bolt axis 10 mm below the top surface, roughly halfway down the folded edge (20.1 mm high). Inside, above the return lip at the bottom, there is room for a flat nut.
- Two holes at the front and two at the rear, 100 mm apart in the sliding direction. A single bolt would act as a pivot.
- Holes centred in the panel overlap (162 mm): about 31 mm from each hole to the end of the overlap.

## Materials

| Item | Specification |
| --- | --- |
| Bolts | M5 × 10 mm furniture joint connector bolts (flat wide head, hex socket), black, 4 pcs. Same type as the black M6 × 30 bolts on the frame, only smaller. With the 1.6 mm fold spacer they stick out about 1.8 mm past the nut. M5 × 8 is too short with the spacer: it does not reach the end of the nut thread. |
| Nuts | M5 flat rectangular (10 × 15 × 1.5 mm plate with a 2 mm boss, as used in aluminium profiles), 4 pcs |
| Washers | none: the wide bolt head replaces one outside, the nut plate inside |
| Drill bits | 2 mm for pilot holes, 4.2 mm intermediate, 5.3 mm for the final hole |
| Other | drilling jig (drill_jig.stl), slide gauge (slide_gauge.stl, 2 pcs), fold spacer (fold_spacer.stl, 2 pcs), clamp, tape measure, deburring tool if needed |

The sheet metal is thin, so the wide bolt head sits on the outside and the 10 × 15 mm plate of the flat nut on the inside. They spread the load so the bolt does not tear or dent the sheet. The nut lies lengthwise (15 mm side in the sliding direction), leaving a few millimetres above and below. The plate diagonal (about 18 mm) is larger than the clear height inside (about 15.5 mm), so the nut cannot spin round: when tightened it turns slightly, braces itself and stops. A nut braced at an angle holds just as well; there is no need to straighten it.

## Procedure

1. Extend the shelf to the required width and lock the couplers on the tube cross-bars.
2. Set the slide with the gauges: at the front and at the rear, lay a gauge on the exposed part of the lower panel between the seam and the side frame, and push the panels together until both gauges sit without play. The extension is then the same at the front and at the rear. As a check, measure both diagonals of the top surface; they should be equal. Tighten the couplers on the cross-bars and leave the gauges in place until drilling is finished.
3. Place jig P with its foot on the top surface and its wall against the front edge, and slide it along the top panel towards the seam (the end of the top panel) until the stop tooth rests against the end of the top panel. Then clamp it: upper jaw on the foot, lower jaw under both panels beyond the return lip. Not on the return lip: the clamp would shift the panels against each other. The holes then come out 31 and 131 mm from the seam, centred in the overlap.
4. Through the guide holes in the wall, drill horizontally through both folded edges with a 2 mm bit. Push the shanks of 2 mm drill bits (or 2 mm nails) into both holes. They hold the front in position.
5. Check that the rear gauge still fits. At the rear, place jig Z the same way, with its stop against the seam, and drill 2 mm.
6. Remove the jig and open all four holes in steps to 4.2 and 5.3 mm. Do one side at a time; the other side stays held by the pins or by bolts already in place.
7. Blow out the chips and deburr larger burrs if needed. Painting the hole edges is not needed indoors.
8. Push the bolts through from the outside and screw on the flat nut inside: plate flat against the sheet, boss facing into the shelf. Tighten with a 3 mm hex key from the outside; the nut turns slightly and braces itself, and may stay at an angle. Tighten only until the sheet starts to flex, not further.

## Drilling jig

Model: `drill_jig.scad`, print file `drill_jig.stl` (regenerate with `.\render.ps1 -Model drill_jig`).

![How the jig is placed: front view and section through the edge at a hole (procedure steps 3 to 6)](drill_jig_placement.svg)

- A 4 mm foot rests on the top surface of the shelf and sets the height of the holes.
- An 8 mm thick, 16 mm tall wall sits against the outside of the folded edge. It has two horizontal guide holes for a 2 mm bit, 100 mm apart, 10 mm below the top surface. The thick wall keeps the bit square.
- Stop: a tooth 1 mm below the foot at the end of the jig rests against the end of the top panel at the seam (past the seam, the lower panel sits about 1.5 mm lower). The tooth is 15 to 25 mm in from the fold; closer to the edge lies the end of the slide gauge. The foot and wall of the jig end at the seam; only the tooth reaches past it, so the jig does not hit the gauge. The centre between the holes is therefore always 81 mm from the seam, and the front and rear are drilled in the same place without measuring.
- At the rear, the jig is turned 180°, so the stop has to be at the other end: two pieces are printed, the second one mirrored. The foot is engraved with a letter: P (přední, front) goes at the front (seen from the front, its stop is on the right), Z (zadní, rear) at the rear. Length 147 mm.
- The 4.2 and 5.3 mm holes are drilled without the jig.

Printing: both pieces at once, in the orientation of the model (foot on the bed), no supports. While drilling, clamp the jig across the foot and both panels beyond the return lip (not on the lip, or the panels shift against each other).

Parameters in `drill_jig.scad`: `roztec` (hole spacing, at most D − 20 = 142 mm), `osa_pod_horni` (axis below the top), `od_spary` (distance from the seam), `vyska_dorazu` (stop depth), `vodici_prumer` (guide hole diameter), `vyska_vrstvy` (slicer layer height). The guide holes have a one-layer bridge on top (`bridged_hole`, shape after gregsaun/vertical_hole) from the shared library [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib): to regenerate, clone it next to the project and add its parent folder to `OPENSCADPATH`. The model checks the spacing against the overlap and that the hole with its nut fits between the top surface and the return lip.

## Slide gauge

Model: `slide_gauge.scad`, print 2 pieces (identical, used at the front and at the rear).

In the photo of the front, the stretch of the front edge from the seam to the right side frame is marked in red: that is where the lower panel shows. The length of this stretch changes as the panels slide, so the gauge fixes it.

- The 5 mm thick, 12 mm wide foot rests on the exposed part of the lower panel at the edge. One end butts against the end of the top panel at the seam, the other against the inside of the side frame.
- A 10 mm wall on the outside of the folded edge keeps the gauge along the edge. It is 5 mm shorter at each end so it does not hit the frame or the top panel.
- Gauge length 170 mm = the distance from the seam to the frame in the position to be fixed (measured 7 Dec 2026, `delka_merky` in `slide_gauge.scad`). Print file `slide_gauge.stl`, both pieces at once, foot on the bed, no supports.

Regenerate: `.\render.ps1 -Model slide_gauge -Param 'delka_merky=170'`

![The stretch of the front edge the gauge fixes (red)](slide_gauge_photo.webp)

### Using the gauge

![How the gauge is placed: front view and section through the edge](slide_gauge_placement.svg)

1. Loosen the couplers on the tube cross-bars so the panels can slide.
2. At the front, lay a gauge with its foot on the exposed lower panel between the seam and the right side frame, wall facing out, so the wall hangs on the outside of the folded edge.
3. Butt one end of the gauge against the end of the top panel at the seam and the other against the inside of the side frame.
4. Lay the second gauge the same way at the rear.
5. Push the panels together until both gauges sit without play at both ends and cannot be pulled out or moved. If one sits and the other has play, the shelf is extended differently at the front and rear: push in the side with the play.
6. As a check, measure both diagonals of the top surface; they should be equal.
7. Tighten the couplers on the cross-bars. Leave the gauges in place until all holes are drilled and the pins or bolts are in.
8. After drilling, take the gauges out. The stop tooth of the drilling jig does not catch on them: it sits further from the fold than the gauge foot.

## Fold spacer

There is a gap of about 1 mm between the folded edge of the top panel and that of the lower panel. When the bolts are tightened without a spacer, the gap closes and the top panel bends (found 12 Dec 2026, temporarily filled with an M5 DIN 125 washer, 1.0 mm).

Model: `fold_spacer.scad`, print file `fold_spacer.stl` (2 identical pieces, front and rear).

- A strip 1.2 mm thick, 12 mm high and 145 mm long with two holes for M5 bolts, 31 and 131 mm from the seam, 10 mm below the top surface.
- Use: remove the bolts on one side, slide the strip in from the seam between the two folded edges (the end with the longer margin to the hole, 30 mm, towards the seam; the other end has 15 mm), line up the holes and put the bolts back. They can then be tightened without bending the panel.
- Printing: flat, no supports, no overhangs. Because of the heat from the microwave, PETG is better than PLA.
- Parameters: `mezera` (strip thickness), `otvor_prumer`, `otvor_vule_x`, `vyska`. If the strip does not slide in, reduce `mezera`; if the panel still flexes, increase it.

- Thickness variants: `fold_spacer.stl` (1.2 mm), `fold_spacer_1.4.stl` (1.4 mm), `fold_spacer_1.6.stl` (1.6 mm). The shelf uses the 1.6 mm strips (13 Dec 2026, replacing 1.4 mm). A slight bow of the top panel after tightening remained even with them, so the gap is not the only cause. It does not matter: the AMS standing on the shelf presses the panel down. The thickness is engraved on the strip between the holes (e.g. "1,4"), so the variants cannot be mixed up.

Regenerate: `.\render.ps1 -Model fold_spacer`, other thicknesses `.\render.ps1 -Model fold_spacer -Param 'mezera=1.4' -Out fold_spacer_1.4`

## Measurements

Dimension sketch: `shelf_plate_edge_measurements.png`

Measured 7 Dec 2026.

| Dimension | What is measured | Value |
| --- | --- | --- |
| A | Thickness of both panels together at the front edge, where the top panel lies on the lower one [mm] | 3.06 |
| B | Height of the folded edge from the top surface to the bottom of the fold [mm] | 20.1 (approx.) |
| C | How far the edge returns back under the panel at the bottom [mm], or no return | 11.1 |
| D | Panel overlap seen from above at the chosen width [mm] | 162 |

If the rear edge is folded differently from the front edge, measure it separately.

The sketches and photos are labelled in Czech.
