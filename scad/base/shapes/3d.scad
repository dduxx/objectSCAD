// objectSCAD 3D shapes
//
// Each Object carries `metadata = { bbox, debug, transparent, show_only, disable }` and builder
// methods (difference/translate/linear_extrude/...) via `_with_methods`.

use <../core.scad>


// Function: Sphere(r, d)
// Description: creates a 3D sphere object centered on the origin. The shape is
//   stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   r = the radius of the sphere. default is `undef`
//   d = the diameter of the sphere. default is `undef`; takes precedence over
//     `r` when both are provided
function Sphere(r = undef, d = undef) = let(
    rad = !is_undef(d) ? d / 2 : r
)
    _object(
        "sphere",
        object(r = r, d = d),
        _metadata([[-rad, -rad, -rad], [rad, rad, rad]])
    );


// Function: Cube(size, center)
// Description: creates a 3D cube or cuboid object. The shape is stored as data
//   and is only turned into geometry when passed to `render_object`.
// Arguments:
//   size = the size of the shape, either a single number (a cube) or a
//     [width, depth, height] vector (a cuboid). default is 1
//   center = whether the shape is centered on the origin (true) or extends from
//     the origin into the first octant (false). default is false
function Cube(size = 1, center = false) = let(
    s3 = is_num(size) ? [size, size, size] : size,
    mn = center ? -s3 / 2 : [0, 0, 0],
    mx = center ?  s3 / 2 : s3
)
    _object(
        "cube",
        object(size = size, center = center),
        _metadata([mn, mx])
    );


// Function: Cylinder(h, r, r1, r2, d, d1, d2, center)
// Description: creates a 3D cylinder or (truncated) cone object centered on the
//   z axis. The shape is stored as data and is only turned into geometry when
//   passed to `render_object`.
// Arguments:
//   h = the height of the cylinder, measured along the z axis. required
//   r = the radius of a straight cylinder (conflicts with r1/r2). default is
//     `undef`
//   r1 = the bottom radius of a cone. default is `undef`
//   r2 = the top radius of a cone. default is `undef`
//   d = the diameter of a straight cylinder (conflicts with d1/d2). default is
//     `undef`
//   d1 = the bottom diameter of a cone. default is `undef`
//   d2 = the top diameter of a cone. default is `undef`
//   center = whether the shape is centered on the origin (true) or extends from
//     zero along z (false). default is false
function Cylinder(
    h,
    r = undef,
    r1 = undef,
    r2 = undef,
    d = undef,
    d1 = undef,
    d2 = undef,
    center = false
) = let(
    rmax = max(
        !is_undef(r)  ? r      : 0,
        !is_undef(r1) ? r1     : 0,
        !is_undef(r2) ? r2     : 0,
        !is_undef(d)  ? d / 2  : 0,
        !is_undef(d1) ? d1 / 2 : 0,
        !is_undef(d2) ? d2 / 2 : 0
    ),
    zmin = center ? -h / 2 : 0,
    zmax = center ?  h / 2 : h
)
    _object(
        "cylinder",
        object(h = h, r = r, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2, center = center),
        _metadata([[-rmax, -rmax, zmin], [rmax, rmax, zmax]])
    );


// Function: Polyhedron(points, faces, triangles)
// Description: creates a 3D polyhedron object from a list of vertices. The shape
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   points = a list of [x, y, z] vertices. required
//   faces = a list of index lists (one list of vertex indexes per face) defining
//     the faces. required unless `triangles` is provided
//   triangles = an alias for `faces` limited to triangular faces. default is
//     `undef`
function Polyhedron(
    points,
    faces = undef,
    triangles = undef
) = let(
    xs = [ for (p = points) p.x ],
    ys = [ for (p = points) p.y ],
    zs = [ for (p = points) p.z ]
)
    _object(
        "polyhedron",
        object(points = points, faces = faces, triangles = triangles),
        _metadata([[min(xs), min(ys), min(zs)], [max(xs), max(ys), max(zs)]])
    );
