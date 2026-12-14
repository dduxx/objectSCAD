// objectSCAD extension tests

include <../../scad/main.scad>

function Widget(size) = _with_methods(object(
    type = "widget",
    size = size,
    metadata = _metadata([[-size / 2, -size / 2, 0], [size / 2, size / 2, 0]], module_source = "widgetlib")
));

module render_object_extension(o) {
    if (o.type == "widget") {
        linear_extrude(height = o.size) square(o.size, center = true);
    } else {
        assert(false, str("unknown type '", o.type, "'"));
    }
}

assert(is_valid_object(Widget(2)));
assert(get_type(Widget(2)) == "widget");
assert(Widget(2).metadata.module_source == "widgetlib");
assert(Widget(2).metadata.bbox == [[-1, -1, 0], [1, 1, 0]]);

render_object(Widget(3).translate([10, 0, 0]));
