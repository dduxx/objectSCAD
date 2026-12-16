// objectSCAD builtin extension: BOSL2 2D primitives
//
// BOSL2 2D shape classes (verbatim BOSL2 signatures). Included by
// bosl2/bosl2_core.scad after objectSCAD core and BOSL2 are loaded.
//
// Extension objects carry an undef bbox. Legacy wrappers (Square/Circle/Polygon)
// override the base classes by name when BOSL2 is loaded.

function Rect(size = 1, rounding = 0, atype = "box", chamfer = 0,
              anchor = CENTER, spin = 0, corner_flip = false) =
    _bosl2("bosl2.rect", object(
        size = size, rounding = rounding, atype = atype, chamfer = chamfer,
        anchor = anchor, spin = spin, corner_flip = corner_flip
    ));

function Ellipse(r = undef, d = undef, realign = undef, circum = false, uniform = false,
                 anchor = CENTER, spin = 0) =
    _bosl2("bosl2.ellipse", object(
        r = r, d = d, realign = realign, circum = circum, uniform = uniform,
        anchor = anchor, spin = spin
    ));

function RegularNgon(n = 6, r = undef, d = undef, or = undef, od = undef, ir = undef, id = undef,
                     side = undef, rounding = 0, realign = false, align_tip = undef, align_side = undef,
                     anchor = CENTER, spin = 0) =
    _bosl2("bosl2.regular_ngon", object(
        n = n, r = r, d = d, or = or, od = od, ir = ir, id = id, side = side,
        rounding = rounding, realign = realign, align_tip = align_tip, align_side = align_side,
        anchor = anchor, spin = spin
    ));

function Trapezoid(h, w1, w2, ang = undef, shift = undef, chamfer = 0, rounding = 0, flip = false,
                   anchor = CENTER, spin = 0, atype = "box", angle = undef) =
    _bosl2("bosl2.trapezoid", object(
        h = h, w1 = w1, w2 = w2, ang = ang, shift = shift, chamfer = chamfer, rounding = rounding,
        flip = flip, anchor = anchor, spin = spin, atype = atype, angle = angle
    ));

// ---- legacy wrappers ----

function Square(size = 1, center = undef, anchor = undef, spin = undef) =
    _bosl2("bosl2.square", object(size = size, center = center, anchor = anchor, spin = spin));

function Circle(r = undef, d = undef, points = undef, corner = undef, anchor = CENTER, spin = 0) =
    _bosl2("bosl2.circle", object(
        r = r, d = d, points = points, corner = corner, anchor = anchor, spin = spin
    ));

function Polygon(points, paths = undef, convexity = undef) =
    _bosl2("bosl2.polygon", object(points = points, paths = paths, convexity = convexity));

function Egg(length, r1, r2, R, d1, d2, D, anchor = CENTER, spin = 0) =
    _bosl2("bosl2.egg", object(
        length = length, r1 = r1, r2 = r2, R = R, d1 = d1, d2 = d2, D = D,
        anchor = anchor, spin = spin
    ));

function Semicircle(r, thickness, width, angle, long = false,
                    rounding = 0, chamfer = 0, extra = 0, k = 0.75, d,
                    anchor = CENTER, spin = 0) =
    _bosl2("bosl2.semicircle", object(
        r = r, thickness = thickness, width = width, angle = angle, long = long,
        rounding = rounding, chamfer = chamfer, extra = extra, k = k, d = d,
        anchor = anchor, spin = spin
    ));

function Squircle(size, squareness = 0.5, style = "fg", anchor = CENTER, spin = 0, atype = "box") =
    _bosl2("bosl2.squircle", object(
        size = size, squareness = squareness, style = style, anchor = anchor, spin = spin, atype = atype
    ));

function Supershape(step = 0.5, n, m1 = 4, m2 = undef, n1 = 1, n2 = undef, n3 = undef,
                    a = 1, b = undef, r = undef, d = undef, anchor = CENTER, spin = 0, atype = "hull") =
    _bosl2("bosl2.supershape", object(
        step = step, n = n, m1 = m1, m2 = m2, n1 = n1, n2 = n2, n3 = n3,
        a = a, b = b, r = r, d = d, anchor = anchor, spin = spin, atype = atype
    ));

function Text(text, size, font, direction = "ltr", language = "en", script = "latin",
              halign, valign, spacing = 1.0, em, anchor = "baseline", spin = 0) =
    _bosl2("bosl2.text", object(
        text = text, size = size, font = font, direction = direction, language = language, script = script,
        halign = halign, valign = valign, spacing = spacing, em = em, anchor = anchor, spin = spin
    ));

function Round2d(r, or, ir, child) =
    _bosl2("bosl2.round2d", object(r = r, or = or, ir = ir, child = child));

function Shell2d(thickness, or = 0, ir = 0, child) =
    _bosl2("bosl2.shell2d", object(thickness = thickness, or = or, ir = ir, child = child));

function Projection(cut, convexity, child) =
    _bosl2("bosl2.projection", object(cut = cut, convexity = convexity, child = child));

function Star(n, r, ir, d, or, od, id, step, realign = false, align_tip, align_pit,
              anchor = CENTER, spin = 0, atype = "hull") =
    _bosl2("bosl2.star", object(
        n = n, r = r, ir = ir, d = d, or = or, od = od, id = id, step = step, realign = realign,
        align_tip = align_tip, align_pit = align_pit, anchor = anchor, spin = spin, atype = atype
    ));

function Ring(n, ring_width, r, r1, r2, angle, d, d1, d2, cp, points, corner, width, thickness, start,
              long = false, full = true, cw = false, ccw = false, anchor = CENTER, spin = 0) =
    _bosl2("bosl2.ring", object(
        n = n, ring_width = ring_width, r = r, r1 = r1, r2 = r2, angle = angle, d = d, d1 = d1, d2 = d2,
        cp = cp, points = points, corner = corner, width = width, thickness = thickness, start = start,
        long = long, full = full, cw = cw, ccw = ccw, anchor = anchor, spin = spin
    ));

function RightTriangle(size = [1, 1], center, anchor, spin = 0) =
    _bosl2("bosl2.right_triangle", object(size = size, center = center, anchor = anchor, spin = spin));

function Pentagon(r, d, or, od, ir, id, side, rounding = 0, realign = false, align_tip, align_side,
                  anchor = CENTER, spin = 0) =
    _bosl2("bosl2.pentagon", object(
        r = r, d = d, or = or, od = od, ir = ir, id = id, side = side, rounding = rounding, realign = realign,
        align_tip = align_tip, align_side = align_side, anchor = anchor, spin = spin
    ));

function Hexagon(r, d, or, od, ir, id, side, rounding = 0, realign = false, align_tip, align_side,
                 anchor = CENTER, spin = 0) =
    _bosl2("bosl2.hexagon", object(
        r = r, d = d, or = or, od = od, ir = ir, id = id, side = side, rounding = rounding, realign = realign,
        align_tip = align_tip, align_side = align_side, anchor = anchor, spin = spin
    ));

function Octagon(r, d, or, od, ir, id, side, rounding = 0, realign = false, align_tip, align_side,
                 anchor = CENTER, spin = 0) =
    _bosl2("bosl2.octagon", object(
        r = r, d = d, or = or, od = od, ir = ir, id = id, side = side, rounding = rounding, realign = realign,
        align_tip = align_tip, align_side = align_side, anchor = anchor, spin = spin
    ));

function Teardrop2d(r, ang = 45, cap_h, d, circum = false, realign = false, bot_corner = 0,
                    anchor = CENTER, spin = 0) =
    _bosl2("bosl2.teardrop2d", object(
        r = r, ang = ang, cap_h = cap_h, d = d, circum = circum, realign = realign, bot_corner = bot_corner,
        anchor = anchor, spin = spin
    ));

function Keyhole(l, r1, r2, shoulder_r = 0, d1, d2, length, anchor = CTR, spin = 0) =
    _bosl2("bosl2.keyhole", object(
        l = l, r1 = r1, r2 = r2, shoulder_r = shoulder_r, d1 = d1, d2 = d2, length = length,
        anchor = anchor, spin = spin
    ));

function ReuleauxPolygon(n = 3, r, d, anchor = CENTER, spin = 0) =
    _bosl2("bosl2.reuleaux_polygon", object(n = n, r = r, d = d, anchor = anchor, spin = spin));

function JitteredPoly(path, dist = 1 / 512) =
    _bosl2("bosl2.jittered_poly", object(path = path, dist = dist));

function GluedCircles(r, spread, tangent, r1, r2, d, d1, d2, bulge, blendR, blendD, width,
                      anchor = CENTER, spin = 0) =
    _bosl2("bosl2.glued_circles", object(
        r = r, spread = spread, tangent = tangent, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        bulge = bulge, blendR = blendR, blendD = blendD, width = width, anchor = anchor, spin = spin
    ));
