// objectSCAD BOSL2 sweep operation tests

include <../../../../scad/main_ext.scad>

$fn = 32;

// classes exist and produce tagged extension objects (region/path data input)
assert(get_type(LinearSweep([rect(10)], height = 5)) == "bosl2.linear_sweep");
assert(get_type(RotateSweep([[2, -1], [4, -1], [4, 1], [2, 1]])) == "bosl2.rotate_sweep");
assert(get_type(PathSweep(circle(d = 3), path3d(arc(d = 20, angle = 90)))) == "bosl2.path_sweep");
assert(get_type(OffsetSweep(circle(d = 10), height = 10)) == "bosl2.offset_sweep");
assert(get_type(OffsetStroke(circle(d = 10), width = 1)) == "bosl2.offset_stroke");

// base operation classes/methods are overridden by BOSL2
assert(get_type(LinearExtrude(5, child = Square(4))) == "bosl2.linear_extrude");
assert(get_type(Square(4).linear_extrude(5)) == "bosl2.linear_extrude");
assert(get_type(RotateExtrude(angle = 270, child = Square([2, 4]).translate([4, 0, 0]))) == "bosl2.rotate_extrude");
assert(get_type(Square([2, 4]).translate([4, 0, 0]).rotate_extrude(270)) == "bosl2.rotate_extrude");

// parameters live under `params`, so the `scale`/`offset` params never shadow
// the fluent methods
assert(get_type(LinearSweep([rect(10)], height = 5).scale(2)) == "bosl2.scale");
assert(get_type(OffsetSweep(circle(d = 10), height = 10).offset(1)) == "offset");

// sweeps carry an undefined bbox
assert(is_undef(LinearSweep([rect(10)], height = 5).metadata.bbox));

render_object(LinearSweep([rect(10)], height = 5));
render_object(Translate([20, 0, 0], RotateSweep([[2, -1], [4, -1], [4, 1], [2, 1]])));
render_object(Translate([40, 0, 0], PathSweep(circle(d = 3), path3d(arc(d = 20, angle = 90)))));
render_object(Translate([0, 30, 0], OffsetSweep(circle(d = 10), height = 10)));
render_object(Translate([20, 30, 0], LinearExtrude(1, child = OffsetStroke(circle(d = 10), width = 1))));

// skin + rounding/prism operations
assert(get_type(Skin(profiles = [square(4), rect(3, rounding = 1), square(1)], z = [0, 4, 8])) == "bosl2.skin");
assert(get_type(SpiralSweep(square(2, center = true), h = 20, r = 10, turns = 3)) == "bosl2.spiral_sweep");
assert(get_type(PathSweep2d(square(2, center = true), path = circle(d = 20))) == "bosl2.path_sweep2d");
assert(get_type(Sweep(square(2, center = true), transforms = [IDENT, affine3d_translate([0, 0, 5])])) == "bosl2.sweep");
assert(get_type(ConvexOffsetExtrude(8, child = Square(4))) == "bosl2.convex_offset_extrude");
assert(get_type(BentCutoutMask(r = 10, thickness = 2, path = rect(4))) == "bosl2.bent_cutout_mask");
assert(get_type(RoundedPrism(bottom = square(4), top = square(3), height = 8)) == "bosl2.rounded_prism");

render_object(Skin(profiles = [square(4), rect(3, rounding = 1), square(1)], z = [0, 4, 8]));
render_object(Translate([20, 0, 0], SpiralSweep(square(2, center = true), h = 20, r = 10, turns = 3)));
render_object(Translate([40, 0, 0], Sweep(square(2, center = true), transforms = [IDENT, affine3d_translate([0, 0, 5])])));
render_object(Translate([0, 40, 0], LinearExtrude(1, child = PathSweep2d(square(2, center = true), path = circle(d = 20)))));
render_object(Translate([20, 40, 0], ConvexOffsetExtrude(8, child = Square(4))));
render_object(Translate([40, 40, 0], BentCutoutMask(r = 10, thickness = 2, path = rect(4))));
render_object(Translate([0, 60, 0], RoundedPrism(bottom = square(4), top = square(3), height = 8)));
