// objectSCAD boolean tests

use <../../../scad/main.scad>

render_object(Union([Sphere(5), Translate([20, 0, 0], Sphere(4))]));
render_object(Difference([Cube(10), Cube(4, center = true)]));
render_object(Intersection([Cube(6, center = true), Sphere(5)]));
render_object(Hull([Sphere(4), Translate([20, 0, 0], Sphere(4))]));
render_object(Subtract(Cube(10), [Cylinder(h = 12, r = 2, center = true)]));

assert(Union([Sphere(5), Translate([20, 0, 0], Sphere(4))]).metadata.bbox == [[-5, -5, -5], [24, 5, 5]]);
assert(Difference([Cube(10), Cube(4, center = true)]).metadata.bbox == [[0, 0, 0], [10, 10, 10]]);
