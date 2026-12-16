// objectSCAD extension method tests

include <../../scad/main.scad>

// injection: add .up via the extension point
function extension_methods(obj) = object(
    up = function(z = 0) Translate([0, 0, z], obj)
);

assert(get_type(Cube(1).up(3)) == "translate");
assert(Cube(1).up(3).metadata.bbox == [[0, 0, 3], [1, 1, 4]]);
assert(is_valid_object(Sphere(2).up(1)));

render_object(Cube(1).up(3));
render_object(Translate([0, 0, 10], Sphere(2).up(1)));
