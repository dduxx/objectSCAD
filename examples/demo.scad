// objectSCAD example

use <../scad/main.scad>

// A cylinder with a through-hole: built entirely as data, then rendered.
bracket = Difference([
    Cylinder(h = 20, r = 12),
    Translate([0, 0, 12], Cylinder(h = 16, r = 4, center = true))
]);

// 2D shape extruded into 3D.
disc = LinearExtrude(4, Circle(r = 8));

render_object(Union([
    Translate([0, 0, 0], bracket),
    Translate([24, 0, 0], disc),
]));
