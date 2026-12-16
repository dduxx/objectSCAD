// objectSCAD builtin extension: BOSL2 2D-to-3D sweep operations
//
// BOSL2 sweep classes (verbatim BOSL2 signatures). Included by
// bosl2/bosl2_core.scad after objectSCAD core and BOSL2 are loaded.
//
// Note: BOSL2 sweeps consume region/path *data* (not 2D children). These
// classes therefore carry a region/shape/path member that is forwarded
// verbatim to the underlying BOSL2 module. Extension objects carry an undef bbox.


// ----------------------------------------------- base-name overrides
//
// BOSL2 overrides the base operation classes by name (include order): when
// BOSL2 is loaded, `LinearExtrude`/`RotateExtrude` are BOSL2-backed.

function LinearExtrude(height, v, scale, center, twist, slices, segments, convexity, h, child) =
    _bosl2("bosl2.linear_extrude", object(
        height = height, v = v, scale = scale, center = center, twist = twist, slices = slices,
        segments = segments, convexity = convexity, h = h, child = child
    ));

function RotateExtrude(angle, start, convexity, a, child) =
    _bosl2("bosl2.rotate_extrude", object(
        angle = angle, start = start, convexity = convexity, a = a, child = child
    ));

function bosl2_operation_methods(obj) = object(
    linear_extrude = function(height, v, scale, center, twist, slices, segments, convexity, h)
        LinearExtrude(height, v, scale, center, twist, slices, segments, convexity, h, obj),
    rotate_extrude = function(angle, start, convexity, a)
        RotateExtrude(angle, start, convexity, a, obj)
);


function LinearSweep(region, height, center,
                     twist = 0, scale = 1, shift = [0, 0],
                     slices, maxseg, style = "default", convexity, caps = true,
                     texture, tex_size = [5, 5], tex_reps, tex_counts,
                     tex_inset = false, tex_rot = 0,
                     tex_depth, tex_scale, tex_samples,
                     cp, atype = "hull", h, l, length,
                     anchor, spin = 0, orient = UP) =
    _bosl2("bosl2.linear_sweep", object(
        region = region, height = height, center = center,
        twist = twist, scale = scale, shift = shift,
        slices = slices, maxseg = maxseg, style = style, convexity = convexity, caps = caps,
        texture = texture, tex_size = tex_size, tex_reps = tex_reps, tex_counts = tex_counts,
        tex_inset = tex_inset, tex_rot = tex_rot,
        tex_depth = tex_depth, tex_scale = tex_scale, tex_samples = tex_samples,
        cp = cp, atype = atype, h = h, l = l, length = length,
        anchor = anchor, spin = spin, orient = orient
    ));

function RotateSweep(shape, angle = 360,
                     texture, tex_size = [5, 5], tex_counts, tex_reps,
                     tex_inset = false, tex_rot = 0,
                     tex_scale, tex_depth, tex_samples,
                     tex_taper, shift = [0, 0],
                     style = "min_edge",
                     caps, closed, tex_extra, tex_aspect, pixel_aspect,
                     cp = "centroid", convexity = 10, atype = "hull", anchor = "origin",
                     spin = 0, orient = UP, start = 0) =
    _bosl2("bosl2.rotate_sweep", object(
        shape = shape, angle = angle,
        texture = texture, tex_size = tex_size, tex_counts = tex_counts, tex_reps = tex_reps,
        tex_inset = tex_inset, tex_rot = tex_rot,
        tex_scale = tex_scale, tex_depth = tex_depth, tex_samples = tex_samples,
        tex_taper = tex_taper, shift = shift,
        style = style,
        caps = caps, closed = closed, tex_extra = tex_extra, tex_aspect = tex_aspect, pixel_aspect = pixel_aspect,
        cp = cp, convexity = convexity, atype = atype, anchor = anchor,
        spin = spin, orient = orient, start = start
    ));

function PathSweep(shape, path, method = "incremental", normal, closed, twist = 0, twist_by_length = true,
                   scale = 1, scale_by_length = true, symmetry = 1, last_normal, tangent, uniform = true,
                   relaxed = false, caps, style = "min_edge", convexity = 10,
                   anchor = "origin", cp = "centroid", spin = 0, orient = UP, atype = "hull", profiles = false, width = 1,
                   texture, tex_reps, tex_size, tex_samples, tex_inset = false, tex_rot = 0,
                   tex_depth = 1, tex_extra, tex_skip) =
    _bosl2("bosl2.path_sweep", object(
        shape = shape, path = path, method = method, normal = normal, closed = closed, twist = twist,
                   twist_by_length = twist_by_length, scale = scale, scale_by_length = scale_by_length, symmetry = symmetry,
        last_normal = last_normal, tangent = tangent, uniform = uniform, relaxed = relaxed, caps = caps, style = style,
        convexity = convexity, anchor = anchor, cp = cp, spin = spin, orient = orient, atype = atype,
        profiles = profiles, width = width, texture = texture, tex_reps = tex_reps, tex_size = tex_size,
        tex_samples = tex_samples, tex_inset = tex_inset, tex_rot = tex_rot, tex_depth = tex_depth,
        tex_extra = tex_extra, tex_skip = tex_skip
    ));

function OffsetSweep(path, height,
                     bottom, top,
                     h, l, length, ends, bot,
                     offset = "round", r = 0, steps = 16,
                     quality = 1, check_valid = true,
                     extra = 0, top_hole, bot_hole, bottom_hole, ends_hole,
                     cut = undef, chamfer_width = undef, chamfer_height = undef,
                     joint = undef, k = 0.75, angle = 45,
                     convexity = 10, anchor = "base", cp = "centroid",
                     spin = 0, orient = UP, atype = "hull") =
    _bosl2("bosl2.offset_sweep", object(
        path = path, height = height,
        bottom = bottom, top = top,
        h = h, l = l, length = length, ends = ends, bot = bot,
        offset = offset, r = r, steps = steps,
        quality = quality, check_valid = check_valid,
        extra = extra, top_hole = top_hole, bot_hole = bot_hole, bottom_hole = bottom_hole, ends_hole = ends_hole,
        cut = cut, chamfer_width = chamfer_width, chamfer_height = chamfer_height,
        joint = joint, k = k, angle = angle,
        convexity = convexity, anchor = anchor, cp = cp,
        spin = spin, orient = orient, atype = atype
    ));

function OffsetStroke(path, width = 1, rounded = true, start, end, check_valid = true, quality = 1,
                      chamfer = false, closed = false,
                      atype = "hull", anchor = "origin", spin, cp = "centroid") =
    _bosl2("bosl2.offset_stroke", object(
        path = path, width = width, rounded = rounded, start = start, end = end, check_valid = check_valid,
        quality = quality, chamfer = chamfer, closed = closed,
        atype = atype, anchor = anchor, spin = spin, cp = cp
    ));

function Skin(profiles, slices, refine = 1, method = "direct", sampling, caps, closed = false, z,
              style = "min_edge", convexity = 10,
              anchor = "origin", cp = "centroid", spin = 0, orient = UP, atype = "hull") =
    _bosl2("bosl2.skin", object(
        profiles = profiles, slices = slices, refine = refine, method = method, sampling = sampling,
        caps = caps, closed = closed, z = z, style = style, convexity = convexity,
        anchor = anchor, cp = cp, spin = spin, orient = orient, atype = atype
    ));

function SpiralSweep(poly, h, r, turns = 1, taper, r1, r2, d, d1, d2, internal = false,
                     lead_in_shape, lead_in_shape1, lead_in_shape2,
                     lead_in, lead_in1, lead_in2,
                     lead_in_ang, lead_in_ang1, lead_in_ang2,
                     height, l, length, lead_in_sample = 10,
                     anchor = CENTER, spin = 0, orient = UP) =
    _bosl2("bosl2.spiral_sweep", object(
        poly = poly, h = h, r = r, turns = turns, taper = taper, r1 = r1, r2 = r2, d = d, d1 = d1, d2 = d2,
        internal = internal, lead_in_shape = lead_in_shape, lead_in_shape1 = lead_in_shape1, lead_in_shape2 = lead_in_shape2,
        lead_in = lead_in, lead_in1 = lead_in1, lead_in2 = lead_in2,
        lead_in_ang = lead_in_ang, lead_in_ang1 = lead_in_ang1, lead_in_ang2 = lead_in_ang2,
        height = height, l = l, length = length, lead_in_sample = lead_in_sample,
        anchor = anchor, spin = spin, orient = orient
    ));

function PathSweep2d(shape, path, closed = false, caps, quality = 1, style = "min_edge", convexity = 10,
                     anchor = "origin", cp = "centroid", spin = 0, orient = UP, atype = "hull") =
    _bosl2("bosl2.path_sweep2d", object(
        shape = shape, path = path, closed = closed, caps = caps, quality = quality,
        style = style, convexity = convexity, anchor = anchor, cp = cp, spin = spin, orient = orient, atype = atype
    ));

function Sweep(shape, transforms, closed = false, caps, style = "min_edge", convexity = 10,
               anchor = "origin", cp = "centroid", spin = 0, orient = UP, atype = "hull",
               texture, tex_reps, tex_size, tex_samples, tex_inset = false, tex_rot = 0,
               tex_depth = 1, tex_extra, tex_skip, normals) =
    _bosl2("bosl2.sweep", object(
        shape = shape, transforms = transforms, closed = closed, caps = caps, style = style,
        convexity = convexity, anchor = anchor, cp = cp, spin = spin, orient = orient, atype = atype,
        texture = texture, tex_reps = tex_reps, tex_size = tex_size, tex_samples = tex_samples,
        tex_inset = tex_inset, tex_rot = tex_rot, tex_depth = tex_depth, tex_extra = tex_extra,
        tex_skip = tex_skip, normals = normals
    ));

function ConvexOffsetExtrude(height, bottom = [], top = [], h, l, length,
                             offset = "round", r = 0, steps = 16, extra = 0,
                             cut = undef, chamfer_width = undef, chamfer_height = undef,
                             joint = undef, k = 0.75, angle = 45, convexity = 10, thickness = 1 / 1024,
                             child) =
    _bosl2("bosl2.convex_offset_extrude", object(
        height = height, bottom = bottom, top = top, h = h, l = l, length = length,
        offset = offset, r = r, steps = steps, extra = extra,
        cut = cut, chamfer_width = chamfer_width, chamfer_height = chamfer_height,
        joint = joint, k = k, angle = angle, convexity = convexity, thickness = thickness, child = child
    ));

function BentCutoutMask(r, thickness, path, radius, convexity = 10) =
    _bosl2("bosl2.bent_cutout_mask", object(
        r = r, thickness = thickness, path = path, radius = radius, convexity = convexity
    ));

function RoundedPrism(bottom, top, joint_bot = 0, joint_top = 0, joint_sides = 0, k_bot, k_top, k_sides,
                      k = 0.5, splinesteps = 16, h, length, l, height, convexity = 10, debug = false,
                      anchor = "origin", cp = "centroid", spin = 0, orient = UP, atype = "hull") =
    _bosl2("bosl2.rounded_prism", object(
        bottom = bottom, top = top, joint_bot = joint_bot, joint_top = joint_top, joint_sides = joint_sides,
        k_bot = k_bot, k_top = k_top, k_sides = k_sides, k = k, splinesteps = splinesteps,
        h = h, length = length, l = l, height = height, convexity = convexity, debug = debug,
        anchor = anchor, cp = cp, spin = spin, orient = orient, atype = atype
    ));
