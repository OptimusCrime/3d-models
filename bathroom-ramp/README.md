# Bathroom ramp

A threshold ramp that lets a Roborock S6 MaxV robot vacuum climb from the
hallway into the bathroom, where the threshold is 23 mm above the hallway floor.

The ramp covers the full 830 mm width of the doorway. It is 55 mm deep, so it
stays hidden under the closed door, and only the part the door sweeps over is
kept low enough to pass under it. Two clamps hook around the back edges of the
door-frame lists, so the ramp can't be pushed out into the hallway when the
robot climbs it.

## Parts

| Part | Count | Notes |
|---|---|---|
| Segments 1–4 | 1 of each | The ramp, split to fit a 245 × 245 mm print bed |
| Clamp, left and right | 1 of each | Mirror images of each other |

Print settings, in Norwegian for the person printing, are in
[`print/README.txt`](print/README.txt).

## Assembly

1. Glue segment 1 to 2, and segment 3 to 4, using epoxy or superglue in the
   dovetail joints. This gives two halves, which are easier to carry and store.
2. Hook the two clamps around the back edges of the door-frame lists.
3. Lower the half made of segments 1 and 2 onto the clamp on its side.
4. Lower the other half from above, onto the other clamp and onto the plug
   sticking out of segment 2. Don't glue this joint, so the ramp can be taken
   apart again.

## Measurements

The model is built from these measurements, which are parameters at the top of
`bathroom-ramp.scad`:

| Measurement | Value |
|---|---|
| Threshold height above the hallway floor | 23 mm |
| Gap under the door | 8 mm |
| Closed door, distance in front of the threshold | 20 mm |
| Door thickness | 40 mm |
| Doorway width between the lists | 833 mm |
| Depth of the lists | 120 mm |

The model checks that the ramp stays under the door, fits through the doorway
and fits the print bed. It stops with an error if a changed measurement breaks
one of these checks.

## Viewing and exporting

- `part` (in the Customizer) chooses what to show:
  - `assembly`: the whole ramp in the doorway
  - `middle_joint`: a close-up of the plug between the halves
  - a single segment or clamp, positioned for printing
- `see_through_ramp` and `explode` make the hidden parts easier to see.
- `./export.sh` writes all STL files to `print/`. It reads the number of
  segments from the model, so it still works if the width or print bed changes.
