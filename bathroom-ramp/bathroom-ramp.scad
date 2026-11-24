// Bathroom threshold ramp for a Roborock S6 MaxV robot vacuum
// All dimensions in millimetres.
//
// Side view (threshold on the right, hallway on the left):
//
//                 door (closed)       |<- setback ->|
//              ___________________                  ________ bathroom floor
//             |                   |        ____----|
//             |       door        |  ___---  back  | threshold
//             |___________________| /   section    |
//                       gap   ___---|              |
//          ______----------  front section         |
//   ======'================================================== hallway floor
//
// The closed door stops `door_setback` short of the threshold. That strip is
// never swept by the door, so the back section can be any height. The front
// section sits under the door and in its swing, so it stays below the gap.
//
// Clamps (separate parts), one at each end of the ramp:
//   - At the front, a leg goes straight down into a slot at the ramp's end.
//   - From the leg back to the threshold, the clamp is a solid block down to
//     the floor, filling a matching notch in the ramp's end. Its top follows
//     the ramp's slope, so the ramp surface stays smooth with no bump.
//   - At the bottom of the leg, a foot turns inward under the ramp, in a
//     groove in the ramp's underside, so the clamp also holds the ramp down.
//   - A plate rises from the block and runs back over the end of the
//     threshold, beside the wooden list on the side of the door frame. It is
//     as wide as the leg.
//   - Everything the clamp puts into the ramp is open at the bottom, so the
//     clamps are hooked onto the lists first and the ramp is then lowered
//     onto them from above.
//   - At the bathroom side, a hook bends around the back edge of the list,
//     so the clamp (and the ramp) cannot be pulled out into the hallway.
//
// Segments: the ramp is too long for a print bed, so it is split into equal
// segments. It is carried as two halves:
//   - Within each half, the segments are joined by a dovetail in the thick
//     back section, dropped in from above and glued for good.
//   - The two halves join in the middle with an L-shaped plug: a flat tab
//     runs from the male half under the female half (in a groove in its
//     underside), and a block at the tab's end goes up into a hole in the
//     female half. The female half is lowered onto it from above, the same
//     way the ramp is lowered onto the clamps' feet.
// Every joint locks the segments front-to-back, so the push from the robot is
// carried through to the clamps at the ends.

/* [What to render] */
part = "assembly"; // [assembly, middle_joint, segment, clamp_right, clamp_left]
show_doorway = true; // Show threshold, lists, walls and floors (not printed)
see_through_ramp = false; // Make the ramp transparent so the clamps' legs are visible
explode = 0;          // Spread the segments apart by this much in the assembly (mm)
segment_number = 1;   // Which segment to export when part = "segment" (1 = left end)

/* [Door] */
door_gap       = 8;  // Hallway floor to underside of the door
door_clearance = 2;  // Free space to leave between front section and door
door_setback   = 20; // Distance from threshold to the closed door's face (measured: about 2 cm)
door_thickness = 40; // Thickness of the door (measured: 4 cm)
door_overhang_margin = 5; // Keep the ramp's front edge this far inside the closed door's hallway side

/* [Doorway] */
threshold_height = 23;  // Hallway floor to top of threshold
doorway_width    = 833; // Between the two lists at floor level (measured: 83.3 cm)
list_depth       = 120; // Front-to-back depth of the wooden list (measured: 12 cm)
list_thickness   = 10;  // How far the list's back edge sticks out, for the hook to grip (measured: 1 cm)
threshold_depth  = list_depth; // Front-to-back depth of the threshold (assumed the same as the list)

/* [Ramp dimensions] */
width        = 830; // Along the threshold (doorway is 833; leaves 1.5 mm slack at each end)
front_depth  = 35;  // Horizontal run of the low front section
back_depth   = 20;  // Horizontal run of the tall back section (the door never goes over it)
front_height = door_gap - door_clearance; // Height where front meets back section
top_height   = 19;  // Height at the threshold

/* [Front edge] */
toe_thickness = 2; // Thickness of the rounded front edge (instead of a knife-thin point)

/* [Side ends] */
side_taper    = 50; // The low front part slopes down to the floor over this distance at each end
corner_radius = 25; // Rounding of the front corners, seen from above
side_edge_height = 1; // Minimum height at the very ends, so the edge is printable (not feather-thin)

/* [Clamps] */
clamp_thickness = 4;   // Thickness of the hook and of the step up from the ramp
clamp_height    = 15;  // How far the plate reaches up the list above the threshold
hook_reach      = 7;   // How far the hook wraps around the back of the list (when centred)
hook_gap        = 1.5; // Front-to-back play between the hook and the list's back edge
leg_size        = [5, 10]; // Leg cross-section: front-to-back, and in from the ramp's end
hole_wall       = 8;   // Distance from the leg to the threshold (filled by the clamp's block)
foot_length     = 20;  // How far the foot reaches in under the ramp
foot_height     = 3;   // Thickness of the foot (depth of the groove under the ramp)
tolerance       = 0.4; // Clearance between parts

/* [Segments] */
print_bed       = 245; // Print bed size (square)
bed_margin      = 5;   // Keep this far from the bed edges
dovetail_neck   = 10;  // Width of the dovetail where it leaves the segment
dovetail_head   = 14;  // Width of the dovetail at its wide end
dovetail_length = 14;  // How far the dovetail reaches into the next segment
joint_tolerance = 0.2; // Clearance in the dovetail joints (room for glue)
plug_length     = 24;  // How far the middle plug reaches under the other half
plug_from_threshold = [17, 2.5]; // Plug spans from 17 mm to 2.5 mm in front of the threshold
plug_tab_height = 5;   // Thickness of the flat tab along the floor
plug_post_width = 10;  // Size of the upright block at the end of the tab
plug_skin       = 2.5; // Ramp material over the hole for the upright block
plug_tolerance  = 0.2; // Clearance in the middle joint (snug fit)

/* [Quality] */
$fn = 64;

total_depth = front_depth + back_depth;

// Doorway coordinates (x: hallway -> bathroom, y: along threshold, z: up)
thr_front = total_depth;                    // Front face of the threshold
thr_back  = total_depth + threshold_depth;  // Bathroom side of the threshold
list_back = total_depth + list_depth;       // Back edge of the list, where the hook grips
opening   = doorway_width;                  // Between the two lists
slack     = (opening - width) / 2;          // Free space at each end of the ramp

assert(front_height <= door_gap - door_clearance,
       str("Front section ", front_height, " mm will hit the door (max ", door_gap - door_clearance, " mm)"));
// Where the closed door stands, the ramp must already be low enough to pass under it
assert(back_depth <= door_setback, "The tall back section reaches under the closed door");
// The whole ramp stays under the closed door, not sticking out into the hallway
assert(total_depth <= door_setback + door_thickness - door_overhang_margin,
       str("Ramp is ", total_depth, " mm deep and sticks out past the closed door (max ",
           door_setback + door_thickness - door_overhang_margin, " mm)"));
assert(top_height <= threshold_height, "Ramp is taller than the threshold");
assert(width <= opening, "The ramp is wider than the doorway");
// If the ramp slides fully to one side, the hook on that side reaches `slack` further.
assert(hook_reach + slack < list_thickness, "The hook can reach further than the back edge of the list");
assert(top_height >= front_height, "top_height must be at least front_height");
assert(hole_wall + leg_size[0] + tolerance < back_depth, "Clamp hole does not fit in the back section");
assert(hole_wall > clamp_thickness, "The clamp's step up to the plate runs into the leg");

// ---- Incline calculations ----
front_incline = front_height / front_depth * 100;
back_incline  = (top_height - front_height) / back_depth * 100;
overall       = top_height / total_depth * 100;

echo(str("Total depth: ", total_depth, " mm (closed door's hallway side is at ",
         door_setback + door_thickness, " mm)"));
echo(str("Front section: 0 -> ", front_height, " mm over ", front_depth, " mm = ",
         front_incline, " % (", atan(front_incline / 100), " deg)"));
echo(str("Back section: ", front_height, " -> ", top_height, " mm over ", back_depth, " mm = ",
         back_incline, " % (", atan(back_incline / 100), " deg)"));
echo(str("Overall: ", overall, " % (", atan(overall / 100), " deg)"));
echo(str("Step left for the vacuum to climb on its own: ", threshold_height - top_height, " mm"));

// ---- Segments ----
max_segment = print_bed - 2 * bed_margin - max(dovetail_length, plug_length);
segments    = 2 * ceil(width / max_segment / 2);   // Even, so the ramp splits into two halves
middle_joint = segments / 2;                        // Joint between the two halves
segment_len = width / segments;
dovetail_x  = front_depth + back_depth / 2;  // Centre of the dovetail, in the back section
plug_x      = [total_depth - plug_from_threshold[0], total_depth - plug_from_threshold[1]];

echo(str("Segments: ", segments, " x ", segment_len, " mm (longest printed piece ",
         segment_len + max(dovetail_length, plug_length), " mm incl. joint)"));
assert(total_depth <= print_bed - 2 * bed_margin, "Ramp is deeper than the print bed");
assert(dovetail_head < back_depth, "Dovetail does not fit in the back section");
assert(plug_from_threshold[0] < back_depth, "The middle plug does not fit in the back section");

// ---- Clamp geometry (for the clamp on the +y side; the other is mirrored) ----
leg_x0 = thr_front - hole_wall - leg_size[0];
leg_y0 = width / 2 - leg_size[1];              // Leg is flush with the ramp's end
plate_y0 = leg_y0;                              // Plate is as wide as the leg, beside the list
plate_width = width / 2 - plate_y0;            // Flush with the ramp's end
plate_top = threshold_height + clamp_height;

// ---- Ramp ----
// Side profile (X = distance from the front tip, Z = height).
module ramp_profile() {
    r = toe_thickness / 2;
    union() {
        // Front section with rounded nose
        hull() {
            translate([r, r]) circle(r = r);
            polygon([
                [r,           0],
                [front_depth, 0],
                [front_depth, front_height]
            ]);
        }
        // Back section
        polygon([
            [front_depth, 0],
            [total_depth, 0],
            [total_depth, top_height],
            [front_depth, front_height]
        ]);
    }
}

// The ramp as one solid piece, with no cut-outs.
module ramp_solid() {
    intersection() {
        translate([0, width / 2, 0])
            rotate([90, 0, 0])
                linear_extrude(height = width)
                    ramp_profile();
        side_ends();
    }
}

// Shapes the two ends so the robot can climb on from the side:
//   - In the low front part, the height slopes down to the floor at each end
//     over `side_taper` (the same kind of gentle slope as the front).
//   - Toward the back, that taper rises at a gentle angle to meet the tall
//     back part, instead of ending in a vertical step.
//   - Seen from above, the front corners are rounded.
// The tall back part keeps its full height, because the clamps sit there.
side_slope = front_height / side_taper;                          // Height per mm from the end
rise_slope = (top_height - front_height) / back_depth * 1.05;    // A little steeper than the back part
rise_start = front_depth - (front_height + 0.5) / rise_slope;    // Where the rise begins

// Everything below the plane z = a + bx * x + by * y.
module below_plane(a, bx, by) {
    multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [bx, by, 1, a], [0, 0, 0, 1]])
        translate([-100, -width, -1000]) cube([total_depth + 200, 2 * width, 1000]);
}

module end_shape(sy) {
    union() {
        below_plane(side_edge_height + side_slope * width / 2, 0, -sy * side_slope);
        below_plane(side_edge_height + side_slope * width / 2 - rise_slope * rise_start, rise_slope, -sy * side_slope);
    }
}

module side_ends() {
    intersection() {
        // For each end: the taper, or the rise toward the back, whichever is higher.
        end_shape(1);    // End at y = +width/2 (distance from the end is width/2 - y)
        end_shape(-1);   // End at y = -width/2
        // Rounded front corners, seen from above
        translate([0, 0, -1])
            linear_extrude(height = 100)
                hull() {
                    for (sy = [-1, 1])
                        translate([corner_radius, sy * (width / 2 - corner_radius)])
                            circle(r = corner_radius);
                    translate([front_depth, -width / 2]) square([total_depth - front_depth + 1, width]);
                }
    }
}

// Clamp shapes at the ramp's end. `e` grows them by that much, so the same
// shapes cut matching pockets (with clearance) out of the ramp.

// Leg: straight down through the ramp, flush with its end.
module leg_shape(e = 0) {
    translate([leg_x0 - e, leg_y0 - e, -1])
        cube([leg_size[0] + 2 * e, leg_size[1] + e + 1, 100]);
}

// Foot: turns inward from the bottom of the leg, under the ramp.
module foot_shape(e = 0) {
    translate([leg_x0 - e, leg_y0 - foot_length - e, -1])
        cube([leg_size[0] + 2 * e, foot_length + leg_size[1] + e + 1, foot_height + 1 + e]);
}

// Block: from the leg back to the threshold, down to the floor, with its top
// following the slope. Open at the bottom, so the ramp drops over it.
module block_shape(e = 0) {
    intersection() {
        // When cutting (e > 0), also reach slightly above the surface for a clean cut
        union() { ramp_solid(); translate([0, 0, e]) ramp_solid(); }
        // Starts where the leg ends when making the clamp; covers the leg too when cutting
        sx = e > 0 ? leg_x0 - e : leg_x0 + leg_size[0];
        translate([sx, plate_y0 - e, -1])
            cube([thr_front - sx + e + 1, width / 2 - plate_y0 + e + 1, 100]);
    }
}

// Riser: at the threshold, rises from the block up to the plate.
module riser_shape(e = 0) {
    t = clamp_thickness;
    translate([thr_front - t - e, plate_y0 - e, 0])
        // Stops at the threshold's front face; only the cut (e > 0) reaches past it
        cube([t + e + (e > 0 ? 1 : 0), plate_width + (e > 0 ? e + 1 : 0), plate_top + e]);
}

module ramp() {
    difference() {
        ramp_solid();
        for (m = [0, 1]) mirror([0, m, 0]) {
            leg_shape(tolerance);
            foot_shape(tolerance);
            block_shape(tolerance);
            riser_shape(tolerance);
        }
    }
}

// ---- Clamp ----
module clamp() {
    t = clamp_thickness;
    // Leg and foot, cut to the ramp's shape so the leg's top follows the slope
    intersection() {
        ramp_solid();
        union() { leg_shape(); foot_shape(); }
    }
    // Block in the ramp's end, and the riser up to the plate
    block_shape();
    riser_shape();
    // Plate along the list, over the end of the threshold
    translate([thr_front, plate_y0, threshold_height + tolerance])
        cube([list_depth + hook_gap, plate_width, clamp_height - tolerance]);
    // Hook around the back edge of the list
    translate([list_back + hook_gap, plate_y0, threshold_height + tolerance])
        cube([t, opening / 2 + hook_reach - plate_y0, clamp_height - tolerance]);
}

// ---- Doorway (for reference only, not printed) ----
module doorway() {
    side  = 150; // How much wall to show beside the opening
    wall_h = 120;
    // Hallway floor
    color("gainsboro") translate([-60, -opening / 2 - side, -3])
        cube([thr_front + 60, opening + 2 * side, 3]);
    // Threshold
    color("whitesmoke") translate([thr_front, -opening / 2, 0])
        cube([threshold_depth, opening, threshold_height]);
    // Bathroom floor
    color("lightsteelblue") translate([thr_back, -opening / 2 - side, 0])
        cube([80, opening + 2 * side, threshold_height]);
    for (m = [0, 1]) mirror([0, m, 0]) {
        // Wooden list lining the side of the door frame
        color("burlywood") translate([thr_front, opening / 2, 0])
            cube([list_depth, list_thickness, wall_h]);
        // Wall behind it
        color("darkgray", 0.6) translate([thr_front, opening / 2 + list_thickness, 0])
            cube([list_depth, side - list_thickness, wall_h]);
    }
}

// ---- Segments ----
// Y position of the left edge of segment i (0-based).
function seg_y(i) = -width / 2 + i * segment_len;

// Dovetail at a joint at y = 0, pointing +y. `e` grows it for the socket.
module dovetail(e = 0) {
    translate([0, 0, -1])
        linear_extrude(height = 100)
            offset(delta = e)
                polygon([
                    [dovetail_x - dovetail_neck / 2, -1],
                    [dovetail_x + dovetail_neck / 2, -1],
                    [dovetail_x + dovetail_neck / 2, 0],
                    [dovetail_x + dovetail_head / 2, dovetail_length],
                    [dovetail_x - dovetail_head / 2, dovetail_length],
                    [dovetail_x - dovetail_neck / 2, 0]
                ]);
}

// L-shaped plug for the middle joint at y = 0, pointing +y: a flat tab along
// the floor and an upright block at its end, whose top follows the ramp slope
// `plug_skin` below the surface. `e` grows it for the groove and hole, which
// are open at the bottom so the female half drops onto it from above.
module plug(e = 0) {
    w = plug_x[1] - plug_x[0];
    // Tab
    translate([plug_x[0] - e, -1, -1])
        cube([w + 2 * e, plug_length + 1 + e, plug_tab_height + 1 + e]);
    // Upright block
    intersection() {
        translate([0, 0, -plug_skin + e]) ramp_solid();
        translate([plug_x[0] - e, plug_length - plug_post_width - e, -1])
            cube([w + 2 * e, plug_post_width + 2 * e, 100]);
    }
}

// The male part of joint j (between segment j-1 and j), and its socket.
module joint_male(j) {
    translate([0, seg_y(j), 0])
        if (j == middle_joint) intersection() { ramp_solid(); plug(); }
        else intersection() { ramp_solid(); dovetail(); }
}
module joint_socket(j) {
    translate([0, seg_y(j), 0])
        if (j == middle_joint) plug(plug_tolerance);
        else dovetail(joint_tolerance);
}

// Segment i (0-based): its share of the ramp, the male part of the joint to
// the next segment, and the socket for the joint from the previous one.
module segment(i) {
    difference() {
        union() {
            intersection() {
                ramp();
                translate([-1, seg_y(i), -1]) cube([total_depth + 2, segment_len, 100]);
            }
            if (i < segments - 1) joint_male(i + 1);
        }
        if (i > 0) joint_socket(i);
    }
}

segment_colors = ["gold", "orange"];

// ---- Output ----
if (part == "assembly") {
    for (m = [0, 1]) mirror([0, m, 0])
        translate([0, explode * ((segments - 1) / 2 + 2), 0])  // Moves with the end segment
            color("steelblue") clamp();
    if (show_doorway) doorway();
    // Drawn last so the clamp shows through when it is transparent
    for (i = [0 : segments - 1])
        translate([0, (i - (segments - 1) / 2) * explode
                      + (i < middle_joint ? -1 : 1) * 2 * explode, 0])
            color(segment_colors[i % 2], see_through_ramp ? 0.45 : 1) segment(i);
} else if (part == "middle_joint") {
    // Close-up of the joint between the two halves, pulled apart.
    // Orange = male half (with the plug), gold = female half (with the groove and hole).
    y0 = seg_y(middle_joint);
    gap = 40;
    translate([0, -y0, 0]) {
        color("orange") translate([0, -gap / 2, 0])
            intersection() {
                segment(middle_joint - 1);
                translate([-1, y0 - 60, -1]) cube([total_depth + 2, 60 + plug_length + 1, 100]);
            }
        color("gold") translate([0, gap / 2, 0])
            intersection() {
                segment(middle_joint);
                translate([-1, y0 - 1, -1]) cube([total_depth + 2, 61, 100]);
            }
    }
} else if (part == "segment") {
    // Print orientation: flat on its underside, moved to the bed origin.
    i = segment_number - 1;
    translate([0, -seg_y(i), 0]) segment(i);
} else if (part == "clamp_right" || part == "clamp_left") {
    // Print orientation: upside down, with the top edge of the plate and hook
    // flat on the bed. The leg and foot need supports.
    translate([0, 0, plate_top])
        rotate([180, 0, 0])
            mirror([0, part == "clamp_left" ? 1 : 0, 0])
                clamp();
}
