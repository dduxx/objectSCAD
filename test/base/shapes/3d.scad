// objectSCAD 3D shape tests

use <../../../scad/main.scad>

render_object(Sphere(r = 4));
render_object(Sphere(d = 8));
render_object(Cube(3));
render_object(Cube([4, 3, 2], center = true));
render_object(Cylinder(h = 6, r = 3));
render_object(Cylinder(h = 6, r1 = 4, r2 = 1));
render_object(Polyhedron(
    points = [[0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 0, 1]],
    triangles = [[0, 1, 2], [0, 1, 3], [0, 2, 3], [1, 2, 3]]
));

assert(Sphere(4).metadata.bbox == [[-4, -4, -4], [4, 4, 4]]);
assert(Sphere(d = 8).metadata.bbox == [[-4, -4, -4], [4, 4, 4]]);
assert(Cube(3).metadata.bbox == [[0, 0, 0], [3, 3, 3]]);
assert(Cube([4, 3, 2], center = true).metadata.bbox == [[-2, -1.5, -1], [2, 1.5, 1]]);
assert(Cylinder(h = 6, r = 3).metadata.bbox == [[-3, -3, 0], [3, 3, 6]]);
assert(Cylinder(h = 6, r1 = 4, r2 = 1).metadata.bbox == [[-4, -4, 0], [4, 4, 6]]);
