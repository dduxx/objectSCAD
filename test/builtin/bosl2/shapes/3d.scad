// objectSCAD BOSL2 3D shape tests

include <../../../../scad/main_ext.scad>

// classes exist and produce tagged extension objects
assert(get_type(Cuboid([2, 3, 4])) == "bosl2.cuboid");
assert(get_type(Cyl(h = 5, r = 2)) == "bosl2.cyl");
assert(get_type(Prismoid([4, 6], [2, 3], h = 5)) == "bosl2.prismoid");
assert(get_type(Spheroid(r = 3)) == "bosl2.spheroid");
assert(get_type(Tube(h = 5, or = 2, wall = 0.5)) == "bosl2.tube");
assert(get_type(Torus(r_maj = 5, r_min = 1)) == "bosl2.torus");
assert(get_type(Wedge([6, 4, 3])) == "bosl2.wedge");
assert(get_type(Octahedron(4)) == "bosl2.octahedron");
assert(get_type(XCyl(h = 8, r = 2)) == "bosl2.xcyl");
assert(get_type(YCyl(h = 8, r = 2)) == "bosl2.ycyl");
assert(get_type(ZCyl(h = 8, r = 2)) == "bosl2.zcyl");
assert(get_type(Hemicyl(h = 6, r = 3)) == "bosl2.hemicyl");
assert(get_type(Text3d("Hi", h = 3, size = 6)) == "bosl2.text3d");
assert(get_type(Fillet(l = 10, r = 3)) == "bosl2.fillet");
assert(get_type(Heightfield(data = [[1, 2], [3, 4]])) == "bosl2.heightfield");
assert(get_type(Ruler(length = 70, width = 10)) == "bosl2.ruler");
// legacy wrappers (override base names)
assert(get_type(Cube(2)) == "bosl2.cube");
assert(get_type(Cylinder(h = 6, r = 3)) == "bosl2.cylinder");
assert(get_type(Sphere(3)) == "bosl2.sphere");
assert(get_type(Polyhedron(points = [[0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 0, 1]], faces = [[0, 1, 2], [0, 1, 3], [0, 2, 3], [1, 2, 3]])) == "bosl2.polyhedron");
assert(get_type(Surface(file = "foo.dat")) == "bosl2.surface");
assert(get_type(RegularPrism(n = 6, h = 10, r = 5)) == "bosl2.regular_prism");
assert(get_type(RectTube(h = 10, size = [10, 4], wall = 2)) == "bosl2.rect_tube");
assert(get_type(PieSlice(h = 10, r = 8, ang = 60)) == "bosl2.pie_slice");
assert(get_type(Teardrop(h = 10, r = 5)) == "bosl2.teardrop");
assert(get_type(Onion(r = 6)) == "bosl2.onion");
assert(get_type(PathText(path3d(arc(d = 20, angle = 60)), "Hi", size = 3)) == "bosl2.path_text");
assert(get_type(CylindricalHeightfield(data = [[1, 2], [3, 4]], l = 20, r = 10, maxh = 2)) == "bosl2.cylindrical_heightfield");
assert(get_type(TexturedTile(texture = function(p) p, size = [10, 10])) == "bosl2.textured_tile");

// extension shapes carry an undefined bbox and compose via fluent methods
assert(is_undef(Cuboid([2, 3, 4]).metadata.bbox));
assert(get_type(Cuboid([2, 3, 4]).up(2)) == "bosl2.up");

render_object(Cuboid([2, 3, 4]));
render_object(Translate([6, 0, 0], Cyl(h = 5, r = 2)));
render_object(Translate([0, 6, 0], Prismoid([4, 6], [2, 3], h = 5)));
render_object(Translate([12, 0, 0], Spheroid(r = 3)));
render_object(Translate([0, 12, 0], Tube(h = 5, or = 2, wall = 0.5)));
render_object(Translate([18, 0, 0], Torus(r_maj = 5, r_min = 1)));
render_object(Translate([0, 18, 0], Wedge([6, 4, 3])));
render_object(Translate([8, 18, 0], Octahedron(4)));
render_object(Translate([16, 18, 0], XCyl(h = 8, r = 2)));
render_object(Translate([24, 18, 0], YCyl(h = 8, r = 2)));
render_object(Translate([32, 18, 0], ZCyl(h = 8, r = 2)));
render_object(Translate([0, 26, 0], Hemicyl(h = 6, r = 3)));
render_object(Translate([10, 26, 0], Text3d("Hi", h = 3, size = 6)));
render_object(Translate([20, 26, 0], Ruler(length = 70, width = 10)));
render_object(Translate([0, 34, 0], Cube(2)));
render_object(Translate([6, 34, 0], Cylinder(h = 6, r = 3)));
render_object(Translate([12, 34, 0], Sphere(3)));
render_object(Translate([18, 34, 0], Polyhedron(
    points = [[0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 0, 1]],
    faces = [[0, 1, 2], [0, 1, 3], [0, 2, 3], [1, 2, 3]]
)));
render_object(Translate([0, 44, 0], RegularPrism(n = 6, h = 10, r = 5)));
render_object(Translate([16, 44, 0], RectTube(h = 10, size = [10, 4], wall = 2)));
render_object(Translate([32, 44, 0], PieSlice(h = 10, r = 8, ang = 60)));
render_object(Translate([0, 60, 0], Teardrop(h = 10, r = 5)));
render_object(Translate([14, 60, 0], Onion(r = 6)));
render_object(Translate([28, 60, 0], PathText(path3d(arc(d = 20, angle = 60)), "Hi", size = 3)));
render_object(Translate([0, 76, 0], CylindricalHeightfield(data = [[1, 2], [3, 4]], l = 20, r = 10, maxh = 2)));
