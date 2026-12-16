// objectSCAD BOSL2 2D shape tests

include <../../../../scad/main_ext.scad>

assert(get_type(Rect(4)) == "bosl2.rect");
assert(get_type(Ellipse(r = 3)) == "bosl2.ellipse");
assert(get_type(RegularNgon(n = 5, r = 10)) == "bosl2.regular_ngon");
assert(get_type(Trapezoid(h = 8, w1 = 10, w2 = 6)) == "bosl2.trapezoid");
// legacy wrappers (override base names)
assert(get_type(Square(4)) == "bosl2.square");
assert(get_type(Circle(3)) == "bosl2.circle");
assert(get_type(Polygon(points = [[0, 0], [4, 0], [0, 4]])) == "bosl2.polygon");
// additional 2D shapes
assert(get_type(Egg(11, 3, 5)) == "bosl2.egg");
assert(get_type(Semicircle(r = 5, thickness = 2)) == "bosl2.semicircle");
assert(get_type(Squircle(10)) == "bosl2.squircle");
assert(get_type(Supershape(r = 8)) == "bosl2.supershape");
assert(get_type(Text("Hi", size = 4)) == "bosl2.text");
assert(get_type(Round2d(r = 2, Square(10))) == "bosl2.round2d");
assert(get_type(Shell2d(1, Square(10))) == "bosl2.shell2d");
assert(get_type(Projection(cut = 0, Cuboid(10))) == "bosl2.projection");
assert(get_type(Star(n = 5, r = 8, ir = 4)) == "bosl2.star");
assert(get_type(Ring(r = 6, ring_width = 2)) == "bosl2.ring");
assert(get_type(RightTriangle([4, 3])) == "bosl2.right_triangle");
assert(get_type(Pentagon(r = 5)) == "bosl2.pentagon");
assert(get_type(Hexagon(r = 5)) == "bosl2.hexagon");
assert(get_type(Octagon(r = 5)) == "bosl2.octagon");
assert(get_type(Teardrop2d(r = 4)) == "bosl2.teardrop2d");
assert(get_type(Keyhole(8, 3, 1)) == "bosl2.keyhole");
assert(get_type(ReuleauxPolygon(n = 3, r = 5)) == "bosl2.reuleaux_polygon");
assert(get_type(JitteredPoly(square(10))) == "bosl2.jittered_poly");
assert(get_type(GluedCircles(r = 3, spread = 4)) == "bosl2.glued_circles");

assert(is_undef(Rect(4).metadata.bbox));

// 2D geometry must be extruded to export to STL
render_object(LinearExtrude(1, child = Rect(4)));
render_object(Translate([6, 0, 0], LinearExtrude(1, child = Ellipse(r = 3))));
render_object(Translate([14, 0, 0], LinearExtrude(1, child = RegularNgon(n = 5, r = 8))));
render_object(Translate([30, 0, 0], LinearExtrude(1, child = Trapezoid(h = 10, w1 = 12, w2 = 6))));
render_object(Translate([0, 16, 0], LinearExtrude(1, child = Square(4))));
render_object(Translate([6, 16, 0], LinearExtrude(1, child = Circle(3))));
render_object(Translate([14, 16, 0], LinearExtrude(1, child = Polygon(points = [[0, 0], [4, 0], [0, 4]]))));
render_object(Translate([0, 32, 0], LinearExtrude(1, child = Egg(11, 3, 5))));
render_object(Translate([16, 32, 0], LinearExtrude(1, child = Semicircle(r = 5, thickness = 2))));
render_object(Translate([30, 32, 0], LinearExtrude(1, child = Squircle(10, squareness = 0.6))));
render_object(Translate([44, 32, 0], LinearExtrude(1, child = Supershape(r = 8))));
render_object(Translate([0, 48, 0], LinearExtrude(1, child = Text("Hi", size = 4))));
render_object(Translate([14, 48, 0], LinearExtrude(1, child = Round2d(r = 2, Square(10)))));
render_object(Translate([30, 48, 0], LinearExtrude(1, child = Shell2d(1, Square(10)))));
render_object(Translate([46, 48, 0], LinearExtrude(1, child = Projection(cut = 0, Cuboid(10)))));
render_object(Translate([0, 64, 0], LinearExtrude(1, child = Star(n = 5, r = 8, ir = 4))));
render_object(Translate([20, 64, 0], LinearExtrude(1, child = Ring(r = 6, ring_width = 2))));
render_object(Translate([40, 64, 0], LinearExtrude(1, child = RightTriangle([4, 3]))));
render_object(Translate([0, 80, 0], LinearExtrude(1, child = Pentagon(r = 5))));
render_object(Translate([12, 80, 0], LinearExtrude(1, child = Hexagon(r = 5))));
render_object(Translate([24, 80, 0], LinearExtrude(1, child = Octagon(r = 5))));
render_object(Translate([36, 80, 0], LinearExtrude(1, child = Teardrop2d(r = 4))));
render_object(Translate([0, 96, 0], LinearExtrude(1, child = Keyhole(8, 3, 1))));
render_object(Translate([14, 96, 0], LinearExtrude(1, child = ReuleauxPolygon(n = 3, r = 5))));
render_object(Translate([26, 96, 0], LinearExtrude(1, child = JitteredPoly(square(10)))));
render_object(Translate([40, 96, 0], LinearExtrude(1, child = GluedCircles(r = 3, spread = 4))));
