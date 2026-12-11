// objectSCAD 2D shape tests

use <../../../scad/main.scad>

// 2D geometry must be extruded to export to STL.
render_object(LinearExtrude(1, Circle(r = 5)));
render_object(LinearExtrude(1, Square(size = 4)));
render_object(LinearExtrude(1, Square(size = [6, 3], center = true)));
render_object(LinearExtrude(1, Polygon(points = [[0, 0], [4, 0], [0, 4]])));

assert(Circle(r = 5).metadata.bbox == [[-5, -5, 0], [5, 5, 0]]);
assert(Circle(d = 8).metadata.bbox == [[-4, -4, 0], [4, 4, 0]]);
assert(Square(size = 4).metadata.bbox == [[0, 0, 0], [4, 4, 0]]);
assert(Square(size = [6, 3], center = true).metadata.bbox == [[-3, -1.5, 0], [3, 1.5, 0]]);
assert(Polygon(points = [[0, 0], [4, 0], [0, 4]]).metadata.bbox == [[0, 0, 0], [4, 4, 0]]);
