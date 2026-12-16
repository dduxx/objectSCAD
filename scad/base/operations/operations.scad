// objectSCAD 2D-to-3D operations
//
// Operations that convert a 2D child object into 3D geometry (or a 2D outline
// offset). If the child's bbox is undef (unknown), the operation's bbox is also
// undef.

use <../core.scad>


function _linear_extrude_bbox(child, height, center, scale) =
    is_undef(child.metadata.bbox) ? undef :
        let(
            b = child.metadata.bbox,
            sc = is_undef(scale) ? [1, 1] : (is_num(scale) ? [scale, scale] : scale),
            xmin = min(b[0][0], b[0][0] * sc[0], b[1][0], b[1][0] * sc[0]),
            xmax = max(b[0][0], b[0][0] * sc[0], b[1][0], b[1][0] * sc[0]),
            ymin = min(b[0][1], b[0][1] * sc[1], b[1][1], b[1][1] * sc[1]),
            ymax = max(b[0][1], b[0][1] * sc[1], b[1][1], b[1][1] * sc[1]),
            zmin = center ? -height / 2 : 0,
            zmax = center ?  height / 2 : height
        )
        [[xmin, ymin, zmin], [xmax, ymax, zmax]];


// Function: LinearExtrude(height, child, center, twist, scale, slices)
// Description: extrudes a 2D `child` object along the z axis into 3D. The shape
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   height = the extrusion distance along the z axis. required
//   child = the 2D object to extrude. required
//   center = whether the extrusion is centered on the origin (true) or starts at
//     zero (false). default is false
//   twist = degrees of twist applied over the extrusion height. default is
//     `undef` (no twist)
//   scale = factor used to scale the top face, either a single number or a
//     [x, y] vector. default is `undef` (no scaling)
//   slices = the number of segments used along the height. default is `undef`
function LinearExtrude(height, child, center = false, twist = undef, scale = undef, slices = undef) =
    _object(
        "linear_extrude",
        object(height = height, child = child, center = center, twist = twist, scale = scale, slices = slices),
        _metadata(_linear_extrude_bbox(child, height, center, scale))
    );


function _rotate_extrude_bbox(child) =
    is_undef(child.metadata.bbox) ? undef :
        let(b = child.metadata.bbox, rmax = max(abs(b[0][0]), abs(b[1][0])))
        [[-rmax, -rmax, b[0][1]], [rmax, rmax, b[1][1]]];


// Function: RotateExtrude(child, angle)
// Description: revolves a 2D `child` object around the z axis into 3D. The 2D
//   shape must lie entirely on one side of the y axis (positive x). The shape
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   child = the 2D object to revolve. required
//   angle = the arc angle in degrees to sweep. default is 360
function RotateExtrude(child, angle = 360) =
    _object(
        "rotate_extrude",
        object(child = child, angle = angle),
        _metadata(_rotate_extrude_bbox(child))
    );


function _offset_bbox(child, r, delta) =
    is_undef(child.metadata.bbox) ? undef :
        let(
            b = child.metadata.bbox,
            dx = !is_undef(r) ? r : (!is_undef(delta) ? (is_num(delta) ? delta : delta[0]) : 0),
            dy = !is_undef(r) ? r : (!is_undef(delta) ? (is_num(delta) ? delta : delta[1]) : 0)
        )
        [[b[0][0] - dx, b[0][1] - dy, 0], [b[1][0] + dx, b[1][1] + dy, 0]];


// Function: Offset(child, r, delta)
// Description: creates a 2D outline offset of a 2D `child` object. The shape is
//   stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   child = the 2D object to offset. required
//   r = the offset distance (rounds the corners). default is `undef`; takes
//     precedence over `delta`
//   delta = the offset distance, either a single number or a [dx, dy] vector
//     (preserves corners). default is `undef`
function Offset(child, r = undef, delta = undef) =
    _object(
        "offset",
        object(child = child, r = r, delta = delta),
        _metadata(_offset_bbox(child, r, delta))
    );
