// objectSCAD builtin extension: BOSL2 3D primitives
//
// BOSL2 3D shape classes (verbatim BOSL2 signatures). This file is `include`d by
// bosl2/bosl2_core.scad after objectSCAD core and BOSL2 are loaded, so the BOSL2
// constants CENTER/UP/EDGES_ALL used as defaults are available.
//
// Extension objects carry an undef bbox and forward every parameter straight to
// BOSL2's modules. Legacy wrappers (Cube/Cylinder/Sphere/Polyhedron/Surface)
// override the base classes by name when BOSL2 is loaded.

function Cuboid(size, p1 = undef, p2 = undef, chamfer = undef, rounding = undef,
                edges = EDGES_ALL, except = [], except_edges = undef, trimcorners = true,
                teardrop = false, clip_angle = undef,
                anchor = CENTER, spin = 0, orient = UP, extra = 0) =
    _bosl2("bosl2.cuboid", object(
        size = size, p1 = p1, p2 = p2, chamfer = chamfer, rounding = rounding, edges = edges,
        except = except, except_edges = except_edges, trimcorners = trimcorners, teardrop = teardrop,
        clip_angle = clip_angle, anchor = anchor, spin = spin, orient = orient, extra = extra
    ));

function Cyl(h, r = undef, r2 = undef, center = undef, l = undef, r1 = undef,
             d = undef, d1 = undef, d2 = undef, length = undef, height = undef,
             chamfer = undef, chamfer1 = undef, chamfer2 = undef,
             chamfang = undef, chamfang1 = undef, chamfang2 = undef,
             rounding = undef, rounding1 = undef, rounding2 = undef,
             circum = false, realign = undef, shift = [0, 0], teardrop = false, clip_angle = 90,
             from_end = undef, from_end1 = undef, from_end2 = undef,
             texture = undef, tex_size = [5, 5], tex_reps = undef, tex_counts = undef,
             tex_inset = false, tex_rot = 0, tex_scale = undef, tex_depth = undef, tex_samples = undef,
             tex_taper = undef, style = undef, tex_style = undef, extra = undef, extra1 = undef, extra2 = undef,
             anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.cyl", object(
        h = h, r = r, r2 = r2, center = center, l = l, r1 = r1, d = d, d1 = d1, d2 = d2,
        length = length, height = height, chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        chamfang = chamfang, chamfang1 = chamfang1, chamfang2 = chamfang2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        circum = circum, realign = realign, shift = shift, teardrop = teardrop, clip_angle = clip_angle,
        from_end = from_end, from_end1 = from_end1, from_end2 = from_end2,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_counts = tex_counts,
        tex_inset = tex_inset, tex_rot = tex_rot, tex_scale = tex_scale, tex_depth = tex_depth,
        tex_samples = tex_samples, tex_taper = tex_taper, style = style, tex_style = tex_style,
        extra = extra, extra1 = extra1, extra2 = extra2, anchor = anchor, spin = spin, orient = orient
    ));

function Prismoid(size1 = undef, size2 = undef, h, shift = [undef, undef], xang = undef, yang = undef,
                  rounding = 0, rounding1 = undef, rounding2 = undef,
                  chamfer = 0, chamfer1 = undef, chamfer2 = undef,
                  l = undef, height = undef, length = undef, center = undef,
                  anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.prismoid", object(
        size1 = size1, size2 = size2, h = h, shift = shift, xang = xang, yang = yang,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        l = l, height = height, length = length, center = center,
        anchor = anchor, spin = spin, orient = orient
    ));

function Spheroid(r = undef, style = "aligned", d = undef, circum = false, dual = false,
                  anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.spheroid", object(
        r = r, style = style, d = d, circum = circum, dual = dual,
        anchor = anchor, spin = spin, orient = orient
    ));

function Tube(h, or = undef, ir = undef, center = undef, od = undef, id = undef, wall = undef,
              or1 = undef, or2 = undef, od1 = undef, od2 = undef, ir1 = undef, ir2 = undef,
              id1 = undef, id2 = undef, realign = undef, l = undef, length = undef, height = undef,
              anchor = undef, spin = 0, orient = UP,
              orounding1 = undef, irounding1 = undef, orounding2 = undef, irounding2 = undef,
              rounding1 = undef, rounding2 = undef, rounding = undef,
              ochamfer1 = undef, ichamfer1 = undef, ochamfer2 = undef, ichamfer2 = undef,
              chamfer1 = undef, chamfer2 = undef, chamfer = undef,
              irounding = undef, ichamfer = undef, orounding = undef, ochamfer = undef,
              teardrop = false, clip_angle = 90, shift = [0, 0], ifn = undef, rounding_fn = undef,
              circum = false) =
    _bosl2("bosl2.tube", object(
        h = h, or = or, ir = ir, center = center, od = od, id = id, wall = wall,
        or1 = or1, or2 = or2, od1 = od1, od2 = od2, ir1 = ir1, ir2 = ir2, id1 = id1, id2 = id2,
        realign = realign, l = l, length = length, height = height, anchor = anchor, spin = spin, orient = orient,
        orounding1 = orounding1, irounding1 = irounding1, orounding2 = orounding2, irounding2 = irounding2,
        rounding1 = rounding1, rounding2 = rounding2, rounding = rounding,
        ochamfer1 = ochamfer1, ichamfer1 = ichamfer1, ochamfer2 = ochamfer2, ichamfer2 = ichamfer2,
        chamfer1 = chamfer1, chamfer2 = chamfer2, chamfer = chamfer,
        irounding = irounding, ichamfer = ichamfer, orounding = orounding, ochamfer = ochamfer,
        teardrop = teardrop, clip_angle = clip_angle, shift = shift, ifn = ifn, rounding_fn = rounding_fn,
        circum = circum
    ));

function Torus(r_maj = undef, r_min = undef, center = undef, d_maj = undef, d_min = undef,
               or = undef, od = undef, ir = undef, id = undef,
               anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.torus", object(
        r_maj = r_maj, r_min = r_min, center = center, d_maj = d_maj, d_min = d_min,
        or = or, od = od, ir = ir, id = id, anchor = anchor, spin = spin, orient = orient
    ));

function Wedge(size = [1, 1, 1], center = undef, anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.wedge", object(size = size, center = center, anchor = anchor, spin = spin, orient = orient));

function Octahedron(size = 1, anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.octahedron", object(size = size, anchor = anchor, spin = spin, orient = orient));

function XCyl(h, r = undef, center = undef, l = undef, r1 = undef, r2 = undef,
              d = undef, d1 = undef, d2 = undef, length = undef, height = undef,
              chamfer = undef, chamfer1 = undef, chamfer2 = undef,
              chamfang = undef, chamfang1 = undef, chamfang2 = undef,
              rounding = undef, rounding1 = undef, rounding2 = undef,
              circum = false, realign = undef, shift = [0, 0], teardrop = false, clip_angle = 90,
              from_end = undef, from_end1 = undef, from_end2 = undef,
              texture = undef, tex_size = [5, 5], tex_reps = undef, tex_counts = undef,
              tex_inset = false, tex_rot = 0, tex_scale = undef, tex_depth = undef, tex_samples = undef,
              tex_taper = undef, style = undef, tex_style = undef, extra = undef, extra1 = undef, extra2 = undef,
              anchor = undef, spin = 0) =
    _bosl2("bosl2.xcyl", object(
        h = h, r = r, center = center, l = l, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        length = length, height = height, chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        chamfang = chamfang, chamfang1 = chamfang1, chamfang2 = chamfang2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        circum = circum, realign = realign, shift = shift, teardrop = teardrop, clip_angle = clip_angle,
        from_end = from_end, from_end1 = from_end1, from_end2 = from_end2,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_counts = tex_counts,
        tex_inset = tex_inset, tex_rot = tex_rot, tex_scale = tex_scale, tex_depth = tex_depth,
        tex_samples = tex_samples, tex_taper = tex_taper, style = style, tex_style = tex_style,
        extra = extra, extra1 = extra1, extra2 = extra2, anchor = anchor, spin = spin
    ));

function YCyl(h, r = undef, center = undef, l = undef, r1 = undef, r2 = undef,
              d = undef, d1 = undef, d2 = undef, length = undef, height = undef,
              chamfer = undef, chamfer1 = undef, chamfer2 = undef,
              chamfang = undef, chamfang1 = undef, chamfang2 = undef,
              rounding = undef, rounding1 = undef, rounding2 = undef,
              circum = false, realign = undef, shift = [0, 0], teardrop = false, clip_angle = 90,
              from_end = undef, from_end1 = undef, from_end2 = undef,
              texture = undef, tex_size = [5, 5], tex_reps = undef, tex_counts = undef,
              tex_inset = false, tex_rot = 0, tex_scale = undef, tex_depth = undef, tex_samples = undef,
              tex_taper = undef, style = undef, tex_style = undef, extra = undef, extra1 = undef, extra2 = undef,
              anchor = undef, spin = 0) =
    _bosl2("bosl2.ycyl", object(
        h = h, r = r, center = center, l = l, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        length = length, height = height, chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        chamfang = chamfang, chamfang1 = chamfang1, chamfang2 = chamfang2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        circum = circum, realign = realign, shift = shift, teardrop = teardrop, clip_angle = clip_angle,
        from_end = from_end, from_end1 = from_end1, from_end2 = from_end2,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_counts = tex_counts,
        tex_inset = tex_inset, tex_rot = tex_rot, tex_scale = tex_scale, tex_depth = tex_depth,
        tex_samples = tex_samples, tex_taper = tex_taper, style = style, tex_style = tex_style,
        extra = extra, extra1 = extra1, extra2 = extra2, anchor = anchor, spin = spin
    ));

function ZCyl(h, r = undef, center = undef, l = undef, r1 = undef, r2 = undef,
              d = undef, d1 = undef, d2 = undef, length = undef, height = undef,
              chamfer = undef, chamfer1 = undef, chamfer2 = undef,
              chamfang = undef, chamfang1 = undef, chamfang2 = undef,
              rounding = undef, rounding1 = undef, rounding2 = undef,
              circum = false, realign = undef, shift = [0, 0], teardrop = false, clip_angle = 90,
              from_end = undef, from_end1 = undef, from_end2 = undef,
              texture = undef, tex_size = [5, 5], tex_reps = undef, tex_counts = undef,
              tex_inset = false, tex_rot = 0, tex_scale = undef, tex_depth = undef, tex_samples = undef,
              tex_taper = undef, style = undef, tex_style = undef, extra = undef, extra1 = undef, extra2 = undef,
              anchor = undef, spin = 0) =
    _bosl2("bosl2.zcyl", object(
        h = h, r = r, center = center, l = l, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        length = length, height = height, chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        chamfang = chamfang, chamfang1 = chamfang1, chamfang2 = chamfang2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        circum = circum, realign = realign, shift = shift, teardrop = teardrop, clip_angle = clip_angle,
        from_end = from_end, from_end1 = from_end1, from_end2 = from_end2,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_counts = tex_counts,
        tex_inset = tex_inset, tex_rot = tex_rot, tex_scale = tex_scale, tex_depth = tex_depth,
        tex_samples = tex_samples, tex_taper = tex_taper, style = style, tex_style = tex_style,
        extra = extra, extra1 = extra1, extra2 = extra2, anchor = anchor, spin = spin
    ));

function Hemicyl(h, r = undef, thickness = undef, width = undef, angle = undef, long = false,
                 rounding = 0, chamfer = 0, end_rounding = 0, end_chamfer = 0, extra = 0, k = 0.75,
                 convexity = 10, d = undef, l = undef, length = undef, height = undef,
                 anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.hemicyl", object(
        h = h, r = r, thickness = thickness, width = width, angle = angle, long = long,
        rounding = rounding, chamfer = chamfer, end_rounding = end_rounding, end_chamfer = end_chamfer,
        extra = extra, k = k, convexity = convexity, d = d, l = l, length = length, height = height,
        anchor = anchor, spin = spin, orient = orient
    ));

function Text3d(text, h, size, font, spacing = 1.0, direction = "ltr", language = "en", script = "latin",
                height = undef, thickness = undef, atype = undef, center = false, em = undef,
                anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.text3d", object(
        text = text, h = h, size = size, font = font, spacing = spacing,
        direction = direction, language = language, script = script,
        height = height, thickness = thickness, atype = atype, center = center, em = em,
        anchor = anchor, spin = spin, orient = orient
    ));

function Fillet(l, r = undef, ang = undef, r1 = undef, r2 = undef, excess = 0.01,
                d1 = undef, d2 = undef, d = undef, length = undef, h = undef, height = undef,
                anchor = CENTER, spin = 0, orient = UP,
                rounding = undef, rounding1 = undef, rounding2 = undef,
                chamfer = undef, chamfer1 = undef, chamfer2 = undef) =
    _bosl2("bosl2.fillet", object(
        l = l, r = r, ang = ang, r1 = r1, r2 = r2, excess = excess,
        d1 = d1, d2 = d2, d = d, length = length, h = h, height = height,
        anchor = anchor, spin = spin, orient = orient,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2
    ));

function Heightfield(data, size = [100, 100], bottom = -20, maxz = 100,
                     xrange = [-1:0.04:1], yrange = [-1:0.04:1], style = "default", convexity = 10,
                     anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.heightfield", object(
        data = data, size = size, bottom = bottom, maxz = maxz,
        xrange = xrange, yrange = yrange, style = style, convexity = convexity,
        anchor = anchor, spin = spin, orient = orient
    ));

function Ruler(length = 100, width = undef, thickness = 1, depth = 3, labels = false, pipscale = 1/3,
               maxscale = undef, colors = ["black", "white"], alpha = 1.0, unit = 1, inch = false,
               anchor = LEFT + BACK + TOP, spin = 0, orient = UP) =
    _bosl2("bosl2.ruler", object(
        length = length, width = width, thickness = thickness, depth = depth,
        labels = labels, pipscale = pipscale, maxscale = maxscale, colors = colors,
        alpha = alpha, unit = unit, inch = inch, anchor = anchor, spin = spin, orient = orient
    ));

// ---- legacy wrappers (override the base classes when BOSL2 is loaded) ----

function Cube(size = 1, center = undef, anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.cube", object(size = size, center = center, anchor = anchor, spin = spin, orient = orient));

function Cylinder(h, r1 = undef, r2 = undef, center = undef, r = undef, d = undef, d1 = undef, d2 = undef,
                  anchor = undef, spin = 0, orient = UP) =
    _bosl2("bosl2.cylinder", object(
        h = h, r1 = r1, r2 = r2, center = center, r = r, d = d, d1 = d1, d2 = d2,
        anchor = anchor, spin = spin, orient = orient
    ));

function Sphere(r = undef, d = undef, anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.sphere", object(r = r, d = d, anchor = anchor, spin = spin, orient = orient));

function Polyhedron(points, faces, convexity = undef) =
    _bosl2("bosl2.polyhedron", object(points = points, faces = faces, convexity = convexity));

function Surface(file, center = undef, convexity = undef, invert = undef) =
    _bosl2("bosl2.surface", object(file = file, center = center, convexity = convexity, invert = invert));

function RegularPrism(n, h, r, center, l, length, height,
                      r1, r2, ir, ir1, ir2, or, or1, or2, side, side1, side2,
                      d, d1, d2, id, id1, id2, od, od1, od2, ang,
                      chamfer, chamfer1, chamfer2,
                      chamfang, chamfang1, chamfang2,
                      rounding, rounding1, rounding2,
                      realign = false, shift, teardrop = false, clip_angle = 90,
                      from_end, from_end1, from_end2,
                      texture, tex_size = [5, 5], tex_reps, tex_inset = false, tex_rot = 0,
                      tex_depth, tex_samples, tex_taper, style, anchor, spin = 0, orient = UP) =
    _bosl2("bosl2.regular_prism", object(
        n = n, h = h, r = r, center = center, l = l, length = length, height = height,
        r1 = r1, r2 = r2, ir = ir, ir1 = ir1, ir2 = ir2, or = or, or1 = or1, or2 = or2,
        side = side, side1 = side1, side2 = side2,
        d = d, d1 = d1, d2 = d2, id = id, id1 = id1, id2 = id2, od = od, od1 = od1, od2 = od2, ang = ang,
        chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        chamfang = chamfang, chamfang1 = chamfang1, chamfang2 = chamfang2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        realign = realign, shift = shift, teardrop = teardrop, clip_angle = clip_angle,
        from_end = from_end, from_end1 = from_end1, from_end2 = from_end2,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_inset = tex_inset, tex_rot = tex_rot,
        tex_depth = tex_depth, tex_samples = tex_samples, tex_taper = tex_taper, style = style,
        anchor = anchor, spin = spin, orient = orient
    ));

function RectTube(h, size, isize, center, shift = [0, 0],
                  wall, size1, size2, isize1, isize2,
                  rounding = 0, rounding1, rounding2,
                  irounding = undef, irounding1 = undef, irounding2 = undef,
                  chamfer = 0, chamfer1, chamfer2,
                  ichamfer = undef, ichamfer1 = undef, ichamfer2 = undef,
                  anchor, spin = 0, orient = UP, l, length, height) =
    _bosl2("bosl2.rect_tube", object(
        h = h, size = size, isize = isize, center = center, shift = shift,
        wall = wall, size1 = size1, size2 = size2, isize1 = isize1, isize2 = isize2,
        rounding = rounding, rounding1 = rounding1, rounding2 = rounding2,
        irounding = irounding, irounding1 = irounding1, irounding2 = irounding2,
        chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        ichamfer = ichamfer, ichamfer1 = ichamfer1, ichamfer2 = ichamfer2,
        anchor = anchor, spin = spin, orient = orient, l = l, length = length, height = height
    ));

function PieSlice(h, r, ang = 30, center, r1, r2, d, d1, d2, l, length, height,
                  anchor, spin = 0, orient = UP) =
    _bosl2("bosl2.pie_slice", object(
        h = h, r = r, ang = ang, center = center, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        l = l, length = length, height = height, anchor = anchor, spin = spin, orient = orient
    ));

function Teardrop(h, r, ang = 45, cap_h, r1, r2, d, d1, d2, cap_h1, cap_h2, l, length, height,
                  circum = false, realign = false, chamfer, chamfer1, chamfer2,
                  anchor = CENTER, spin = 0, orient = UP, bot_corner1, bot_corner2, bot_corner = 0) =
    _bosl2("bosl2.teardrop", object(
        h = h, r = r, ang = ang, cap_h = cap_h, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        cap_h1 = cap_h1, cap_h2 = cap_h2, l = l, length = length, height = height,
        circum = circum, realign = realign, chamfer = chamfer, chamfer1 = chamfer1, chamfer2 = chamfer2,
        anchor = anchor, spin = spin, orient = orient, bot_corner1 = bot_corner1, bot_corner2 = bot_corner2,
        bot_corner = bot_corner
    ));

function Onion(r, ang = 45, cap_h, d, circum = false, realign = false, anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.onion", object(
        r = r, ang = ang, cap_h = cap_h, d = d, circum = circum, realign = realign,
        anchor = anchor, spin = spin, orient = orient
    ));

function PathText(path, text, size, thickness, font, lettersize, offset = 0, reverse = false,
                  normal, top, center = false, textmetrics = false, kern = 0, height, h,
                  valign = "baseline", language, script) =
    _bosl2("bosl2.path_text", object(
        path = path, text = text, size = size, thickness = thickness, font = font, lettersize = lettersize,
        offset = offset, reverse = reverse, normal = normal, top = top, center = center,
        textmetrics = textmetrics, kern = kern, height = height, h = h,
        valign = valign, language = language, script = script
    ));

function CylindricalHeightfield(data, l, r, base = 1, transpose = false, aspect = 1,
                                style = "min_edge", convexity = 10,
                                xrange = [-1 : 0.01 : 1], yrange = [-1 : 0.01 : 1],
                                maxh = 99, r1, r2, d, d1, d2, h, height, length,
                                anchor = CTR, spin = 0, orient = UP) =
    _bosl2("bosl2.cylindrical_heightfield", object(
        data = data, l = l, r = r, base = base, transpose = transpose, aspect = aspect,
        style = style, convexity = convexity, xrange = xrange, yrange = yrange,
        maxh = maxh, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2, h = h, height = height, length = length,
        anchor = anchor, spin = spin, orient = orient
    ));

function TexturedTile(texture, size, ysize, height, w1, w2, ang, h, shift,
                      tex_size, tex_reps, tex_inset = false, tex_rot = 0, tex_depth = 1,
                      diff = false, tex_extra, tex_skip = 0, style = "min_edge", atype = "tex",
                      anchor, spin = 0, orient = UP, thickness) =
    _bosl2("bosl2.textured_tile", object(
        texture = texture, size = size, ysize = ysize, height = height, w1 = w1, w2 = w2, ang = ang, h = h,
        shift = shift, tex_size = tex_size, tex_reps = tex_reps, tex_inset = tex_inset, tex_rot = tex_rot,
        tex_depth = tex_depth, diff = diff, tex_extra = tex_extra, tex_skip = tex_skip, style = style, atype = atype,
        anchor = anchor, spin = spin, orient = orient, thickness = thickness
    ));
