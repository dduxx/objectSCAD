// objectSCAD transformation tests

use <../../../scad/main.scad>

render_object(Translate([10, 0, 0], Sphere(4)));
render_object(Scale([1, 2, 1], Cube(3)));
render_object(Mirror([1, 0, 0], Translate([3, 0, 0], Cube([2, 2, 2]))));
render_object(Rotate(45, Cube(4, center = true)));
render_object(Rotate([20, 30, 40], Cube(4, center = true)));
render_object(RotateAxis(30, [1, 1, 0], Cube(4, center = true)));
render_object(Color("red", Cube(4, center = true)));

assert(Translate([10, 0, 0], Sphere(4)).metadata.bbox == [[6, -4, -4], [14, 4, 4]]);
assert(Scale([1, 2, 1], Cube(3)).metadata.bbox == [[0, 0, 0], [3, 6, 3]]);
assert(Mirror([1, 0, 0], Translate([3, 0, 0], Cube([2, 2, 2]))).metadata.bbox == [[-5, 0, 0], [-3, 2, 2]]);
