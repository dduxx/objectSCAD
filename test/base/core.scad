// objectSCAD core contract tests

use <../../scad/main.scad>

// is_valid_object / get_type
assert(is_valid_object(Cube(1)));
assert(!is_valid_object(42));
assert(!is_valid_object(object(foo = 1)));
assert(get_type(Circle(5)) == "circle");
assert(get_type(Cylinder(h = 5, r = 2)) == "cylinder");
assert(is_undef(get_type(42)));

// bbox spot checks (z = 0 for 2D shapes)
assert(Circle(5).metadata.bbox == [[-5, -5, 0], [5, 5, 0]]);
assert(Square(4).metadata.bbox == [[0, 0, 0], [4, 4, 0]]);
assert(Cube(2).metadata.bbox == [[0, 0, 0], [2, 2, 2]]);
assert(Sphere(3).metadata.bbox == [[-3, -3, -3], [3, 3, 3]]);

// metadata preview flags
assert(!Circle(1).metadata.debug);
assert(Circle(1).debug().metadata.debug);
assert(Circle(1).transparent().metadata.transparent);
assert(Circle(1).show_only().metadata.show_only);
assert(!Circle(1).metadata.disable);
assert(Circle(1).disable().metadata.disable);
assert(has_key(Circle(1).metadata, "module_source"));
assert(is_undef(Circle(1).metadata.module_source));

// builder methods return valid objects and chain
assert(is_valid_object(Circle(5).translate([1, 0, 0])));
assert(is_valid_object(Cube(2).difference(Sphere(1.5))));
assert(get_type(Circle(5).linear_extrude(2)) == "linear_extrude");

// renders something so the exported STL is not empty
render_object(Cube(1));
render_object(Sphere(2).disable());
