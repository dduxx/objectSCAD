// objectSCAD BOSL2 example
//
// Demonstrates the bundled BOSL2 support: real BOSL2 shape modules (with
// chamfer/rounding/anchor/etc.) composed with core objects, and the BOSL2
// fluent transform methods (up/rot/...).

include <../scad/main_ext.scad>

// BOSL2 shapes, params forwarded straight to BOSL2's modules
round_box = Translate([0, 0, 0],  Cuboid([16, 16, 10], rounding = 2));
chamfer_box = Translate([20, 0, 0], Cuboid([16, 16, 10], chamfer = 3));
spheroid = Translate([40, 0, 0], Spheroid(r = 8));
tube = Translate([0, 20, 0], Tube(h = 12, or = 8, wall = 2));
tor = Translate([20, 20, 0], Torus(r_maj = 8, r_min = 2));
cone = Translate([40, 20, 0], Prismoid([12, 12], [4, 4], h = 12));

// a core cube positioned with BOSL2 fluent transform methods
moved_cube = Translate([0, 40, 0], Cube(10, center = true).up(5).rot(45));

// a BOSL2 cylinder using anchor, raised to sit on its bottom
post = Translate([20, 40, 0], Cyl(h = 16, r = 5, chamfer = 1, anchor = BOTTOM).up(2));

render_object(Union([
    round_box,
    chamfer_box,
    spheroid,
    tube,
    tor,
    cone,
    moved_cube,
    post,
]));
