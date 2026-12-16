// objectSCAD 2D-to-3D operation tests

use <../../../scad/main.scad>

render_object(LinearExtrude(5, Square(4)));
render_object(LinearExtrude(5, Circle(r = 3), center = true, scale = 2));
render_object(RotateExtrude(Square([2, 4]).translate([4, 0, 0]), angle = 270));
render_object(LinearExtrude(1, Offset(Circle(r = 4), r = 1)));
render_object(LinearExtrude(1, Offset(Square(6, center = true), delta = 2)));

assert(LinearExtrude(5, Square(4)).metadata.bbox == [[0, 0, 0], [4, 4, 5]]);
// parameters live under `params`, so the `scale` param never shadows `.scale`
assert(get_type(LinearExtrude(5, Square(4)).scale(2)) == "scale");
assert(Offset(Circle(r = 4), r = 1).metadata.bbox == [[-5, -5, 0], [5, 5, 0]]);
assert(Offset(Square(6, center = true), delta = 2).metadata.bbox == [[-5, -5, 0], [5, 5, 0]]);
