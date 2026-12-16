// objectSCAD BOSL2 transformation tests

include <../../../../scad/main_ext.scad>

// BOSL2 override: base shape names are now BOSL2-backed (bbox undef)
assert(get_type(Cube(2)) == "bosl2.cube");
assert(is_undef(Cube(2).metadata.bbox));

// fluent methods exist on shapes and return extension transform objects
assert(get_type(Cube(2).up(3)) == "bosl2.up");
assert(get_type(Cube(2).move([1, 2, 3])) == "bosl2.move");
assert(get_type(Cube(2).rot(45)) == "bosl2.rot");
assert(get_type(Cube(2).xscale(2)) == "bosl2.xscale");
assert(get_type(Cube(2).xflip()) == "bosl2.xflip");
assert(get_type(Cube(2).skew(sxy = 0.5)) == "bosl2.skew");
assert(get_type(Cube(2).tilt([0, 1, 1])) == "bosl2.tilt");

// base transform classes/methods are overridden by BOSL2
assert(get_type(Translate([1, 2, 3], Cube(2))) == "bosl2.translate");
assert(get_type(Cube(2).translate([1, 2, 3])) == "bosl2.translate");
assert(get_type(Scale([2, 1, 1], Cube(2))) == "bosl2.scale");
assert(get_type(Cube(2).scale([2, 1, 1])) == "bosl2.scale");
assert(get_type(Mirror([1, 0, 0], Cube(2))) == "bosl2.mirror");
assert(get_type(Cube(2).mirror([1, 0, 0])) == "bosl2.mirror");
assert(get_type(Rotate(45, Cube(2))) == "bosl2.rotate");
assert(get_type(Cube(2).rotate(45)) == "bosl2.rotate");

// extension transforms carry an undefined bbox (not computed)
assert(is_undef(Cube(2).up(3).metadata.bbox));

// undef bbox propagates through core transforms and booleans
assert(is_undef(Translate([0, 0, 10], Cube(2).up(3)).metadata.bbox));
assert(is_undef(Union([Cube(2), Cube(1).up(5)]).metadata.bbox));

render_object(Cube(2).up(3));
render_object(Translate([0, 0, 10], Cube(2).left(2)));
render_object(Cube(2).rot(45));
render_object(Translate([0, 0, 20], Cube(2).rot(a = 30, cp = [0, 0, 5])));
render_object(Translate([10, 0, 0], Cube(2).skew(sxy = 0.5)));
render_object(Translate([20, 0, 0], Cube(2).tilt([0, 1, 1])));
render_object(Translate([0, 30, 0], Cube(2).translate([0, 0, 5])));
render_object(Translate([6, 30, 0], Cube(2).scale([2, 1, 1])));
render_object(Translate([12, 30, 0], Cube(2).mirror([1, 0, 0])));
render_object(Translate([18, 30, 0], Cube(2).rotate(45)));
