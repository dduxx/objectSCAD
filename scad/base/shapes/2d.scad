// objectSCAD 2D shapes
//
// Each Object carries `metadata = { bbox, debug, transparent, show_only, disable }` and builder
// methods (difference/translate/linear_extrude/...) via `_with_methods`.

use <../core.scad>


// Function: Circle(r, d)
// Description: creates a 2D circle object centered on the origin. The shape is
//   stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   r = the radius of the circle. default is `undef`
//   d = the diameter of the circle. default is `undef`; takes precedence over
//     `r` when both are provided
function Circle(r = undef, d = undef) = let(
    rad = !is_undef(d) ? d / 2 : r
)
    _with_methods(
        object(
            type = "circle",
            r = r,
            d = d,
            metadata = _metadata([[-rad, -rad, 0], [rad, rad, 0]])
        )
    );


// Function: Square(size, center)
// Description: creates a 2D square or rectangle object. The shape is stored as
//   data and is only turned into geometry when passed to `render_object`.
// Arguments:
//   size = the size of the shape, either a single number (a square) or a
//     [width, height] vector (a rectangle). default is 1
//   center = whether the shape is centered on the origin (true) or extends from
//     the origin into the first quadrant (false). default is false
function Square(size = 1, center = false) = let(
        s2 = is_num(size) ? [size, size] : size,
        mn = center ? -s2 / 2 : [0, 0],
        mx = center ?  s2 / 2 : s2
)
    _with_methods(
        object(
            type = "square",
            size = size,
            center = center,
            metadata = _metadata([[mn[0], mn[1], 0], [mx[0], mx[1], 0]])
        )
    );


// Function: Polygon(points, paths)
// Description: creates a 2D polygon object from a list of vertices. The shape is
//   stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   points = a list of [x, y] vertices that define the polygon outline. required
//   paths = optional list of index paths defining one or more sub-paths (for
//     hollow outlines). default is `undef` (a single outline from `points`)
function Polygon(points, paths = undef) = let(
    xs = [for (p = points) p.x],
    ys = [for (p = points) p.y]
)
    _with_methods(
        object(
            type = "polygon",
            points = points,
            paths = paths,
            metadata = _metadata([[min(xs), min(ys), 0], [max(xs), max(ys), 0]])
        )
    );
