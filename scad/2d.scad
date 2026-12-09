// objectSCAD 2D primitives

function Circle(r = undef, d = undef) =
    object(type = "circle", r = r, d = d);

function Square(size = 1, center = false) =
    object(type = "square", size = size, center = center);

function Polygon(points, paths = undef) =
    object(type = "polygon", points = points, paths = paths);
