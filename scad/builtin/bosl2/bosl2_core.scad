// objectSCAD builtin extension: BOSL2
//
// BOSL2 plugin: transform + shape classes, the `bosl2_extension_methods`
// fluent-method contribution and the `bosl2_render_object_extension` native
// renderer. Included by main_ext.scad (which provides objectSCAD core); don't
// include this file directly.
//
// Requires BOSL2, pulled as an optional dependency via buildscad
// (--include-optional).
//
// This file is a fragment included by main_ext.scad (after main.scad), so it
// imports nothing itself: objectSCAD core and BOSL2 are already in scope.

include <../../../dependencies/BelfrySCAD:BOSL2:v2.0.791/std.scad>
include <transformations/transforms.scad>
include <shapes/2d.scad>
include <shapes/3d.scad>
include <operations/operations.scad>


// helper: build a BOSL2 extension object from a params `object()`.
// All extension objects carry an undef bbox; params live under `o.params`.
function _bosl2(type, fields) =
    _object(type, fields, _metadata(undef, module_source = "bosl2"));


// Fluent methods this plugin contributes.
function bosl2_extension_methods(obj) = object(
    bosl2_transform_methods(obj),
    bosl2_operation_methods(obj)
);


// Native rendering for BOSL2-backed objects (transforms + 2D/3D shapes).
module bosl2_render_object_extension(o) {
    t = o.type;

    // transforms
    if (t == "bosl2.move") {
        move(o.params.v) render_object(o.params.child);
    } else if (t == "bosl2.left") {
        left(o.params.x) render_object(o.params.child);
    } else if (t == "bosl2.right") {
        right(o.params.x) render_object(o.params.child);
    } else if (t == "bosl2.fwd") {
        fwd(o.params.y) render_object(o.params.child);
    } else if (t == "bosl2.back") {
        back(o.params.y) render_object(o.params.child);
    } else if (t == "bosl2.up") {
        up(o.params.z) render_object(o.params.child);
    } else if (t == "bosl2.down") {
        down(o.params.z) render_object(o.params.child);
    } else if (t == "bosl2.xmove") {
        xmove(o.params.x) render_object(o.params.child);
    } else if (t == "bosl2.ymove") {
        ymove(o.params.y) render_object(o.params.child);
    } else if (t == "bosl2.zmove") {
        zmove(o.params.z) render_object(o.params.child);
    } else if (t == "bosl2.rot") {
        rot(a = o.params.a, v = o.params.v, cp = o.params.cp, from = o.params.from, to = o.params.to, reverse = o.params.reverse)
            render_object(o.params.child);
    } else if (t == "bosl2.xrot") {
        xrot(a = o.params.a, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.yrot") {
        yrot(a = o.params.a, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.zrot") {
        zrot(a = o.params.a, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.xscale") {
        xscale(x = o.params.x, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.yscale") {
        yscale(y = o.params.y, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.zscale") {
        zscale(z = o.params.z, cp = o.params.cp) render_object(o.params.child);
    } else if (t == "bosl2.xflip") {
        xflip(x = o.params.x) render_object(o.params.child);
    } else if (t == "bosl2.yflip") {
        yflip(y = o.params.y) render_object(o.params.child);
    } else if (t == "bosl2.zflip") {
        zflip(z = o.params.z) render_object(o.params.child);
    } else if (t == "bosl2.tilt") {
        tilt(to = o.params.to, cp = o.params.cp, reverse = o.params.reverse) render_object(o.params.child);
    } else if (t == "bosl2.skew") {
        skew(
            sxy = o.params.sxy, sxz = o.params.sxz, syx = o.params.syx, syz = o.params.syz, szx = o.params.szx, szy = o.params.szy,
            axy = o.params.axy, axz = o.params.axz, ayx = o.params.ayx, ayz = o.params.ayz, azx = o.params.azx, azy = o.params.azy
        ) render_object(o.params.child);
    } else if (t == "bosl2.translate") {
        translate(v = o.params.v) render_object(o.params.child);
    } else if (t == "bosl2.scale") {
        scale(v = o.params.v, cp = o.params.cp, dir = o.params.dir) render_object(o.params.child);
    } else if (t == "bosl2.mirror") {
        mirror(v = o.params.v) render_object(o.params.child);
    } else if (t == "bosl2.rotate") {
        rotate(a = o.params.a, v = o.params.v) render_object(o.params.child);
    // 2D shapes
    } else if (t == "bosl2.rect") {
        rect(size = o.params.size, rounding = o.params.rounding, atype = o.params.atype, chamfer = o.params.chamfer,
             anchor = o.params.anchor, spin = o.params.spin, corner_flip = o.params.corner_flip);
    } else if (t == "bosl2.ellipse") {
        ellipse(r = o.params.r, d = o.params.d, realign = o.params.realign, circum = o.params.circum, uniform = o.params.uniform,
                anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.regular_ngon") {
        regular_ngon(n = o.params.n, r = o.params.r, d = o.params.d, or = o.params.or, od = o.params.od, ir = o.params.ir, id = o.params.id,
                     side = o.params.side, rounding = o.params.rounding, realign = o.params.realign,
                     align_tip = o.params.align_tip, align_side = o.params.align_side, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.trapezoid") {
        trapezoid(h = o.params.h, w1 = o.params.w1, w2 = o.params.w2, ang = o.params.ang, shift = o.params.shift,
                  chamfer = o.params.chamfer, rounding = o.params.rounding, flip = o.params.flip,
                  anchor = o.params.anchor, spin = o.params.spin, atype = o.params.atype, angle = o.params.angle);
    } else if (t == "bosl2.square") {
        square(size = o.params.size, center = o.params.center, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.circle") {
        circle(r = o.params.r, d = o.params.d, points = o.params.points, corner = o.params.corner, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.polygon") {
        polygon(o.params.points, o.params.paths, o.params.convexity);
    } else if (t == "bosl2.egg") {
        egg(length = o.params.length, r1 = o.params.r1, r2 = o.params.r2, R = o.params.R, d1 = o.params.d1, d2 = o.params.d2, D = o.params.D,
            anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.semicircle") {
        semicircle(r = o.params.r, thickness = o.params.thickness, width = o.params.width, angle = o.params.angle, long = o.params.long,
                   rounding = o.params.rounding, chamfer = o.params.chamfer, extra = o.params.extra, k = o.params.k, d = o.params.d,
                   anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.squircle") {
        squircle(size = o.params.size, squareness = o.params.squareness, style = o.params.style, anchor = o.params.anchor, spin = o.params.spin, atype = o.params.atype);
    } else if (t == "bosl2.supershape") {
        supershape(step = o.params.step, n = o.params.n, m1 = o.params.m1, m2 = o.params.m2, n1 = o.params.n1, n2 = o.params.n2, n3 = o.params.n3,
                   a = o.params.a, b = o.params.b, r = o.params.r, d = o.params.d, anchor = o.params.anchor, spin = o.params.spin, atype = o.params.atype);
    } else if (t == "bosl2.text") {
        text(text = o.params.text, size = o.params.size, font = o.params.font, direction = o.params.direction, language = o.params.language,
             script = o.params.script, halign = o.params.halign, valign = o.params.valign, spacing = o.params.spacing, em = o.params.em,
             anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.round2d") {
        round2d(r = o.params.r, or = o.params.or, ir = o.params.ir) render_object(o.params.child);
    } else if (t == "bosl2.shell2d") {
        shell2d(thickness = o.params.thickness, or = o.params.or, ir = o.params.ir) render_object(o.params.child);
    } else if (t == "bosl2.projection") {
        projection(cut = o.params.cut, convexity = o.params.convexity) render_object(o.params.child);
    } else if (t == "bosl2.star") {
        star(n = o.params.n, r = o.params.r, ir = o.params.ir, d = o.params.d, or = o.params.or, od = o.params.od,
             id = o.params.id, step = o.params.step, realign = o.params.realign,
             align_tip = o.params.align_tip, align_pit = o.params.align_pit,
             anchor = o.params.anchor, spin = o.params.spin, atype = o.params.atype);
    } else if (t == "bosl2.ring") {
        ring(n = o.params.n, ring_width = o.params.ring_width, r = o.params.r, r1 = o.params.r1, r2 = o.params.r2,
             angle = o.params.angle, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
             cp = o.params.cp, points = o.params.points, corner = o.params.corner,
             width = o.params.width, thickness = o.params.thickness, start = o.params.start,
             long = o.params.long, full = o.params.full, cw = o.params.cw, ccw = o.params.ccw,
             anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.right_triangle") {
        right_triangle(size = o.params.size, center = o.params.center, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.pentagon") {
        pentagon(r = o.params.r, d = o.params.d, or = o.params.or, od = o.params.od, ir = o.params.ir, id = o.params.id,
                 side = o.params.side, rounding = o.params.rounding, realign = o.params.realign,
                 align_tip = o.params.align_tip, align_side = o.params.align_side, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.hexagon") {
        hexagon(r = o.params.r, d = o.params.d, or = o.params.or, od = o.params.od, ir = o.params.ir, id = o.params.id,
                side = o.params.side, rounding = o.params.rounding, realign = o.params.realign,
                align_tip = o.params.align_tip, align_side = o.params.align_side, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.octagon") {
        octagon(r = o.params.r, d = o.params.d, or = o.params.or, od = o.params.od, ir = o.params.ir, id = o.params.id,
                side = o.params.side, rounding = o.params.rounding, realign = o.params.realign,
                align_tip = o.params.align_tip, align_side = o.params.align_side, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.teardrop2d") {
        teardrop2d(r = o.params.r, ang = o.params.ang, cap_h = o.params.cap_h, d = o.params.d,
                   circum = o.params.circum, realign = o.params.realign, bot_corner = o.params.bot_corner,
                   anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.keyhole") {
        keyhole(l = o.params.l, r1 = o.params.r1, r2 = o.params.r2, shoulder_r = o.params.shoulder_r,
                d1 = o.params.d1, d2 = o.params.d2, length = o.params.length, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.reuleaux_polygon") {
        reuleaux_polygon(n = o.params.n, r = o.params.r, d = o.params.d, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.jittered_poly") {
        jittered_poly(path = o.params.path, dist = o.params.dist);
    } else if (t == "bosl2.glued_circles") {
        glued_circles(r = o.params.r, spread = o.params.spread, tangent = o.params.tangent, r1 = o.params.r1, r2 = o.params.r2,
                      d = o.params.d, d1 = o.params.d1, d2 = o.params.d2, bulge = o.params.bulge,
                      blendR = o.params.blendR, blendD = o.params.blendD, width = o.params.width,
                      anchor = o.params.anchor, spin = o.params.spin);
    // 3D shapes
    } else if (t == "bosl2.cuboid") {
        cuboid(o.params.size, p1 = o.params.p1, p2 = o.params.p2, chamfer = o.params.chamfer, rounding = o.params.rounding,
               edges = o.params.edges, except = o.params.except, except_edges = o.params.except_edges,
               trimcorners = o.params.trimcorners, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
               anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient, extra = o.params.extra);
    } else if (t == "bosl2.cyl") {
        cyl(h = o.params.h, r = o.params.r, r2 = o.params.r2, center = o.params.center, l = o.params.l, r1 = o.params.r1, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
            length = o.params.length, height = o.params.height,
            chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
            chamfang = o.params.chamfang, chamfang1 = o.params.chamfang1, chamfang2 = o.params.chamfang2,
            rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
            circum = o.params.circum, realign = o.params.realign, shift = o.params.shift, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
            from_end = o.params.from_end, from_end1 = o.params.from_end1, from_end2 = o.params.from_end2,
            texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_counts = o.params.tex_counts,
            tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_scale = o.params.tex_scale, tex_depth = o.params.tex_depth,
            tex_samples = o.params.tex_samples, tex_taper = o.params.tex_taper, style = o.params.style, tex_style = o.params.tex_style,
            extra = o.params.extra, extra1 = o.params.extra1, extra2 = o.params.extra2, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.prismoid") {
        prismoid(size1 = o.params.size1, size2 = o.params.size2, h = o.params.h, shift = o.params.shift, xang = o.params.xang, yang = o.params.yang,
                 rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
                 chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
                 l = o.params.l, height = o.params.height, length = o.params.length, center = o.params.center,
                 anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.spheroid") {
        spheroid(r = o.params.r, style = o.params.style, d = o.params.d, circum = o.params.circum, dual = o.params.dual,
                 anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.tube") {
        tube(h = o.params.h, or = o.params.or, ir = o.params.ir, center = o.params.center, od = o.params.od, id = o.params.id, wall = o.params.wall,
             or1 = o.params.or1, or2 = o.params.or2, od1 = o.params.od1, od2 = o.params.od2, ir1 = o.params.ir1, ir2 = o.params.ir2, id1 = o.params.id1, id2 = o.params.id2,
             realign = o.params.realign, l = o.params.l, length = o.params.length, height = o.params.height,
             anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient,
             orounding1 = o.params.orounding1, irounding1 = o.params.irounding1, orounding2 = o.params.orounding2, irounding2 = o.params.irounding2,
             rounding1 = o.params.rounding1, rounding2 = o.params.rounding2, rounding = o.params.rounding,
             ochamfer1 = o.params.ochamfer1, ichamfer1 = o.params.ichamfer1, ochamfer2 = o.params.ochamfer2, ichamfer2 = o.params.ichamfer2,
             chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2, chamfer = o.params.chamfer,
             irounding = o.params.irounding, ichamfer = o.params.ichamfer, orounding = o.params.orounding, ochamfer = o.params.ochamfer,
             teardrop = o.params.teardrop, clip_angle = o.params.clip_angle, shift = o.params.shift, ifn = o.params.ifn, rounding_fn = o.params.rounding_fn,
             circum = o.params.circum);
    } else if (t == "bosl2.torus") {
        torus(r_maj = o.params.r_maj, r_min = o.params.r_min, center = o.params.center, d_maj = o.params.d_maj, d_min = o.params.d_min,
              or = o.params.or, od = o.params.od, ir = o.params.ir, id = o.params.id, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.wedge") {
        wedge(size = o.params.size, center = o.params.center, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.octahedron") {
        octahedron(size = o.params.size, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.xcyl") {
        xcyl(h = o.params.h, r = o.params.r, center = o.params.center, l = o.params.l, r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
             length = o.params.length, height = o.params.height,
             chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
             chamfang = o.params.chamfang, chamfang1 = o.params.chamfang1, chamfang2 = o.params.chamfang2,
             rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
             circum = o.params.circum, realign = o.params.realign, shift = o.params.shift, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
             from_end = o.params.from_end, from_end1 = o.params.from_end1, from_end2 = o.params.from_end2,
             texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_counts = o.params.tex_counts,
             tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_scale = o.params.tex_scale, tex_depth = o.params.tex_depth,
             tex_samples = o.params.tex_samples, tex_taper = o.params.tex_taper, style = o.params.style, tex_style = o.params.tex_style,
             extra = o.params.extra, extra1 = o.params.extra1, extra2 = o.params.extra2, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.ycyl") {
        ycyl(h = o.params.h, r = o.params.r, center = o.params.center, l = o.params.l, r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
             length = o.params.length, height = o.params.height,
             chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
             chamfang = o.params.chamfang, chamfang1 = o.params.chamfang1, chamfang2 = o.params.chamfang2,
             rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
             circum = o.params.circum, realign = o.params.realign, shift = o.params.shift, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
             from_end = o.params.from_end, from_end1 = o.params.from_end1, from_end2 = o.params.from_end2,
             texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_counts = o.params.tex_counts,
             tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_scale = o.params.tex_scale, tex_depth = o.params.tex_depth,
             tex_samples = o.params.tex_samples, tex_taper = o.params.tex_taper, style = o.params.style, tex_style = o.params.tex_style,
             extra = o.params.extra, extra1 = o.params.extra1, extra2 = o.params.extra2, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.zcyl") {
        zcyl(h = o.params.h, r = o.params.r, center = o.params.center, l = o.params.l, r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
             length = o.params.length, height = o.params.height,
             chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
             chamfang = o.params.chamfang, chamfang1 = o.params.chamfang1, chamfang2 = o.params.chamfang2,
             rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
             circum = o.params.circum, realign = o.params.realign, shift = o.params.shift, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
             from_end = o.params.from_end, from_end1 = o.params.from_end1, from_end2 = o.params.from_end2,
             texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_counts = o.params.tex_counts,
             tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_scale = o.params.tex_scale, tex_depth = o.params.tex_depth,
             tex_samples = o.params.tex_samples, tex_taper = o.params.tex_taper, style = o.params.style, tex_style = o.params.tex_style,
             extra = o.params.extra, extra1 = o.params.extra1, extra2 = o.params.extra2, anchor = o.params.anchor, spin = o.params.spin);
    } else if (t == "bosl2.hemicyl") {
        hemicyl(h = o.params.h, r = o.params.r, thickness = o.params.thickness, width = o.params.width, angle = o.params.angle, long = o.params.long,
                rounding = o.params.rounding, chamfer = o.params.chamfer, end_rounding = o.params.end_rounding, end_chamfer = o.params.end_chamfer,
                extra = o.params.extra, k = o.params.k, convexity = o.params.convexity, d = o.params.d, l = o.params.l, length = o.params.length, height = o.params.height,
                anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.text3d") {
        text3d(text = o.params.text, h = o.params.h, size = o.params.size, font = o.params.font, spacing = o.params.spacing,
               direction = o.params.direction, language = o.params.language, script = o.params.script,
               height = o.params.height, thickness = o.params.thickness, atype = o.params.atype, center = o.params.center, em = o.params.em,
               anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.fillet") {
        fillet(l = o.params.l, r = o.params.r, ang = o.params.ang, r1 = o.params.r1, r2 = o.params.r2, excess = o.params.excess,
               d1 = o.params.d1, d2 = o.params.d2, d = o.params.d, length = o.params.length, h = o.params.h, height = o.params.height,
               anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient,
               rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
               chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2);
    } else if (t == "bosl2.heightfield") {
        heightfield(data = o.params.data, size = o.params.size, bottom = o.params.bottom, maxz = o.params.maxz,
                    xrange = o.params.xrange, yrange = o.params.yrange, style = o.params.style, convexity = o.params.convexity,
                    anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.ruler") {
        ruler(length = o.params.length, width = o.params.width, thickness = o.params.thickness, depth = o.params.depth,
              labels = o.params.labels, pipscale = o.params.pipscale, maxscale = o.params.maxscale, colors = o.params.colors,
              alpha = o.params.alpha, unit = o.params.unit, inch = o.params.inch, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.cube") {
        cube(size = o.params.size, center = o.params.center, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.cylinder") {
        cylinder(h = o.params.h, r1 = o.params.r1, r2 = o.params.r2, center = o.params.center, r = o.params.r, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
                 anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.sphere") {
        sphere(r = o.params.r, d = o.params.d, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.polyhedron") {
        polyhedron(o.params.points, o.params.faces, o.params.convexity);
    } else if (t == "bosl2.surface") {
        surface(o.params.file, o.params.center, o.params.convexity, o.params.invert);
    } else if (t == "bosl2.regular_prism") {
        regular_prism(
            n = o.params.n, h = o.params.h, r = o.params.r, center = o.params.center,
            l = o.params.l, length = o.params.length, height = o.params.height,
            r1 = o.params.r1, r2 = o.params.r2, ir = o.params.ir, ir1 = o.params.ir1, ir2 = o.params.ir2,
            or = o.params.or, or1 = o.params.or1, or2 = o.params.or2, side = o.params.side, side1 = o.params.side1, side2 = o.params.side2,
            d = o.params.d, d1 = o.params.d1, d2 = o.params.d2, id = o.params.id, id1 = o.params.id1, id2 = o.params.id2,
            od = o.params.od, od1 = o.params.od1, od2 = o.params.od2, ang = o.params.ang,
            chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
            chamfang = o.params.chamfang, chamfang1 = o.params.chamfang1, chamfang2 = o.params.chamfang2,
            rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
            realign = o.params.realign, shift = o.params.shift, teardrop = o.params.teardrop, clip_angle = o.params.clip_angle,
            from_end = o.params.from_end, from_end1 = o.params.from_end1, from_end2 = o.params.from_end2,
            texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps,
            tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot,
            tex_depth = o.params.tex_depth, tex_samples = o.params.tex_samples, tex_taper = o.params.tex_taper, style = o.params.style,
            anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.rect_tube") {
        rect_tube(h = o.params.h, size = o.params.size, isize = o.params.isize, center = o.params.center, shift = o.params.shift,
                  wall = o.params.wall, size1 = o.params.size1, size2 = o.params.size2, isize1 = o.params.isize1, isize2 = o.params.isize2,
                  rounding = o.params.rounding, rounding1 = o.params.rounding1, rounding2 = o.params.rounding2,
                  irounding = o.params.irounding, irounding1 = o.params.irounding1, irounding2 = o.params.irounding2,
                  chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
                  ichamfer = o.params.ichamfer, ichamfer1 = o.params.ichamfer1, ichamfer2 = o.params.ichamfer2,
                  anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient,
                  l = o.params.l, length = o.params.length, height = o.params.height);
    } else if (t == "bosl2.pie_slice") {
        pie_slice(h = o.params.h, r = o.params.r, ang = o.params.ang, center = o.params.center,
                  r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
                  l = o.params.l, length = o.params.length, height = o.params.height,
                  anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.teardrop") {
        teardrop(h = o.params.h, r = o.params.r, ang = o.params.ang, cap_h = o.params.cap_h,
                 r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
                 cap_h1 = o.params.cap_h1, cap_h2 = o.params.cap_h2, l = o.params.l, length = o.params.length, height = o.params.height,
                 circum = o.params.circum, realign = o.params.realign,
                 chamfer = o.params.chamfer, chamfer1 = o.params.chamfer1, chamfer2 = o.params.chamfer2,
                 anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient,
                 bot_corner1 = o.params.bot_corner1, bot_corner2 = o.params.bot_corner2, bot_corner = o.params.bot_corner);
    } else if (t == "bosl2.onion") {
        onion(r = o.params.r, ang = o.params.ang, cap_h = o.params.cap_h, d = o.params.d,
              circum = o.params.circum, realign = o.params.realign, anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.path_text") {
        path_text(path = o.params.path, text = o.params.text, size = o.params.size, thickness = o.params.thickness,
                  font = o.params.font, lettersize = o.params.lettersize, offset = o.params.offset, reverse = o.params.reverse,
                  normal = o.params.normal, top = o.params.top, center = o.params.center, textmetrics = o.params.textmetrics,
                  kern = o.params.kern, height = o.params.height, h = o.params.h, valign = o.params.valign,
                  language = o.params.language, script = o.params.script);
    } else if (t == "bosl2.cylindrical_heightfield") {
        cylindrical_heightfield(data = o.params.data, l = o.params.l, r = o.params.r, base = o.params.base,
                                transpose = o.params.transpose, aspect = o.params.aspect,
                                style = o.params.style, convexity = o.params.convexity,
                                xrange = o.params.xrange, yrange = o.params.yrange, maxh = o.params.maxh,
                                r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
                                h = o.params.h, height = o.params.height, length = o.params.length,
                                anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.textured_tile") {
        textured_tile(texture = o.params.texture, size = o.params.size, ysize = o.params.ysize, height = o.params.height,
                      w1 = o.params.w1, w2 = o.params.w2, ang = o.params.ang, h = o.params.h, shift = o.params.shift,
                      tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_inset = o.params.tex_inset,
                      tex_rot = o.params.tex_rot, tex_depth = o.params.tex_depth, diff = o.params.diff,
                      tex_extra = o.params.tex_extra, tex_skip = o.params.tex_skip, style = o.params.style, atype = o.params.atype,
                      anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient, thickness = o.params.thickness);
    // operation overrides (BOSL2-attachable, 2D child input)
    } else if (t == "bosl2.linear_extrude") {
        linear_extrude(height = o.params.height, v = o.params.v, scale = o.params.scale, center = o.params.center,
                       twist = o.params.twist, slices = o.params.slices, segments = o.params.segments,
                       convexity = o.params.convexity, h = o.params.h) render_object(o.params.child);
    } else if (t == "bosl2.rotate_extrude") {
        rotate_extrude(angle = o.params.angle, start = o.params.start, convexity = o.params.convexity, a = o.params.a)
            render_object(o.params.child);
    // sweep operations (region/path data input)
    } else if (t == "bosl2.linear_sweep") {
        linear_sweep(region = o.params.region, height = o.params.height, center = o.params.center,
                     twist = o.params.twist, scale = o.params.scale, shift = o.params.shift,
                     slices = o.params.slices, maxseg = o.params.maxseg, style = o.params.style, convexity = o.params.convexity, caps = o.params.caps,
                     texture = o.params.texture, tex_size = o.params.tex_size, tex_reps = o.params.tex_reps, tex_counts = o.params.tex_counts,
                     tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot,
                     tex_depth = o.params.tex_depth, tex_scale = o.params.tex_scale, tex_samples = o.params.tex_samples,
                     cp = o.params.cp, atype = o.params.atype, h = o.params.h, l = o.params.l, length = o.params.length,
                     anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.rotate_sweep") {
        rotate_sweep(shape = o.params.shape, angle = o.params.angle,
                     texture = o.params.texture, tex_size = o.params.tex_size, tex_counts = o.params.tex_counts, tex_reps = o.params.tex_reps,
                     tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot,
                     tex_scale = o.params.tex_scale, tex_depth = o.params.tex_depth, tex_samples = o.params.tex_samples,
                     tex_taper = o.params.tex_taper, shift = o.params.shift,
                     style = o.params.style,
                     caps = o.params.caps, closed = o.params.closed, tex_extra = o.params.tex_extra, tex_aspect = o.params.tex_aspect, pixel_aspect = o.params.pixel_aspect,
                     cp = o.params.cp, convexity = o.params.convexity, atype = o.params.atype, anchor = o.params.anchor,
                     spin = o.params.spin, orient = o.params.orient, start = o.params.start);
    } else if (t == "bosl2.path_sweep") {
        path_sweep(shape = o.params.shape, path = o.params.path, method = o.params.method, normal = o.params.normal, closed = o.params.closed,
                   twist = o.params.twist, twist_by_length = o.params.twist_by_length, scale = o.params.scale, scale_by_length = o.params.scale_by_length,
                   symmetry = o.params.symmetry, last_normal = o.params.last_normal, tangent = o.params.tangent, uniform = o.params.uniform, relaxed = o.params.relaxed,
                   caps = o.params.caps, style = o.params.style, convexity = o.params.convexity,
                   anchor = o.params.anchor, cp = o.params.cp, spin = o.params.spin, orient = o.params.orient, atype = o.params.atype,
                   profiles = o.params.profiles, width = o.params.width,
                   texture = o.params.texture, tex_reps = o.params.tex_reps, tex_size = o.params.tex_size, tex_samples = o.params.tex_samples,
                   tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_depth = o.params.tex_depth,
                   tex_extra = o.params.tex_extra, tex_skip = o.params.tex_skip);
    } else if (t == "bosl2.offset_sweep") {
        offset_sweep(path = o.params.path, height = o.params.height,
                     bottom = o.params.bottom, top = o.params.top,
                     h = o.params.h, l = o.params.l, length = o.params.length, ends = o.params.ends, bot = o.params.bot,
                     offset = o.params.offset, r = o.params.r, steps = o.params.steps,
                     quality = o.params.quality, check_valid = o.params.check_valid,
                     extra = o.params.extra, top_hole = o.params.top_hole, bot_hole = o.params.bot_hole,
                     bottom_hole = o.params.bottom_hole, ends_hole = o.params.ends_hole,
                     cut = o.params.cut, chamfer_width = o.params.chamfer_width, chamfer_height = o.params.chamfer_height,
                     joint = o.params.joint, k = o.params.k, angle = o.params.angle,
                     convexity = o.params.convexity, anchor = o.params.anchor, cp = o.params.cp,
                     spin = o.params.spin, orient = o.params.orient, atype = o.params.atype);
    } else if (t == "bosl2.offset_stroke") {
        offset_stroke(path = o.params.path, width = o.params.width, rounded = o.params.rounded, start = o.params.start, end = o.params.end,
                      check_valid = o.params.check_valid, quality = o.params.quality, chamfer = o.params.chamfer, closed = o.params.closed,
                      atype = o.params.atype, anchor = o.params.anchor, spin = o.params.spin, cp = o.params.cp);
    } else if (t == "bosl2.skin") {
        skin(profiles = o.params.profiles, slices = o.params.slices, refine = o.params.refine, method = o.params.method,
             sampling = o.params.sampling, caps = o.params.caps, closed = o.params.closed, z = o.params.z,
             style = o.params.style, convexity = o.params.convexity, anchor = o.params.anchor, cp = o.params.cp,
             spin = o.params.spin, orient = o.params.orient, atype = o.params.atype);
    } else if (t == "bosl2.spiral_sweep") {
        spiral_sweep(poly = o.params.poly, h = o.params.h, r = o.params.r, turns = o.params.turns, taper = o.params.taper,
                     r1 = o.params.r1, r2 = o.params.r2, d = o.params.d, d1 = o.params.d1, d2 = o.params.d2,
                     internal = o.params.internal,
                     lead_in_shape = o.params.lead_in_shape, lead_in_shape1 = o.params.lead_in_shape1, lead_in_shape2 = o.params.lead_in_shape2,
                     lead_in = o.params.lead_in, lead_in1 = o.params.lead_in1, lead_in2 = o.params.lead_in2,
                     lead_in_ang = o.params.lead_in_ang, lead_in_ang1 = o.params.lead_in_ang1, lead_in_ang2 = o.params.lead_in_ang2,
                     height = o.params.height, l = o.params.l, length = o.params.length, lead_in_sample = o.params.lead_in_sample,
                     anchor = o.params.anchor, spin = o.params.spin, orient = o.params.orient);
    } else if (t == "bosl2.path_sweep2d") {
        path_sweep2d(shape = o.params.shape, path = o.params.path, closed = o.params.closed, caps = o.params.caps,
                     quality = o.params.quality, style = o.params.style, convexity = o.params.convexity,
                     anchor = o.params.anchor, cp = o.params.cp, spin = o.params.spin, orient = o.params.orient, atype = o.params.atype);
    } else if (t == "bosl2.sweep") {
        sweep(shape = o.params.shape, transforms = o.params.transforms, closed = o.params.closed, caps = o.params.caps,
              style = o.params.style, convexity = o.params.convexity, anchor = o.params.anchor, cp = o.params.cp,
              spin = o.params.spin, orient = o.params.orient, atype = o.params.atype,
              texture = o.params.texture, tex_reps = o.params.tex_reps, tex_size = o.params.tex_size, tex_samples = o.params.tex_samples,
              tex_inset = o.params.tex_inset, tex_rot = o.params.tex_rot, tex_depth = o.params.tex_depth,
              tex_extra = o.params.tex_extra, tex_skip = o.params.tex_skip, normals = o.params.normals);
    } else if (t == "bosl2.convex_offset_extrude") {
        convex_offset_extrude(height = o.params.height, bottom = o.params.bottom, top = o.params.top,
                              h = o.params.h, l = o.params.l, length = o.params.length,
                              offset = o.params.offset, r = o.params.r, steps = o.params.steps, extra = o.params.extra,
                              cut = o.params.cut, chamfer_width = o.params.chamfer_width, chamfer_height = o.params.chamfer_height,
                              joint = o.params.joint, k = o.params.k, angle = o.params.angle,
                              convexity = o.params.convexity, thickness = o.params.thickness) render_object(o.params.child);
    } else if (t == "bosl2.bent_cutout_mask") {
        bent_cutout_mask(r = o.params.r, thickness = o.params.thickness, path = o.params.path,
                         radius = o.params.radius, convexity = o.params.convexity);
    } else if (t == "bosl2.rounded_prism") {
        rounded_prism(bottom = o.params.bottom, top = o.params.top,
                      joint_bot = o.params.joint_bot, joint_top = o.params.joint_top, joint_sides = o.params.joint_sides,
                      k_bot = o.params.k_bot, k_top = o.params.k_top, k_sides = o.params.k_sides, k = o.params.k,
                      splinesteps = o.params.splinesteps, h = o.params.h, length = o.params.length, l = o.params.l, height = o.params.height,
                      convexity = o.params.convexity, debug = o.params.debug,
                      anchor = o.params.anchor, cp = o.params.cp, spin = o.params.spin, orient = o.params.orient, atype = o.params.atype);
    } else {
        assert(false, str("bosl2: unknown type '", t, "'"));
    }
}
