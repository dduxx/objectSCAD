// objectSCAD 3D primitives and 2D-to-3D operations

function Sphere(r = undef, d = undef) =
    object(type = "sphere", r = r, d = d);

function Cube(size = 1, center = false) =
    object(type = "cube", size = size, center = center);

function Cylinder(
    h, r = undef, r1 = undef, r2 = undef, d = undef, d1 = undef, d2 = undef, center = false
) = object(
    type = "cylinder", h = h, r = r, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2, center = center
);

function Polyhedron(points, faces = undef, triangles = undef) = object(
    type = "polyhedron", points = points, faces = faces, triangles = triangles
);

function LinearExtrude(
    height, child, center = false, twist = undef, scale = undef, slices = undef
) = object(
    type = "linear_extrude",
    height = height,
    child = child,
    center = center,
    twist = twist,
    scale = scale,
    slices = slices
);

function RotateExtrude(child, angle = 360) =
    object(type = "rotate_extrude", child = child, angle = angle);

function Offset(child, r = undef, delta = undef) =
    object(type = "offset", child = child, r = r, delta = delta);
