// objectSCAD example

use <../scad/main.scad>

// Object pattern example

bracket = Difference([
    Cylinder(h = 20, r = 12),
    Translate([0, 0, 12], Cylinder(h = 16, r = 4, center = true))
]);

disc = LinearExtrude(4, Circle(r = 8));

render_object(Union([
    Translate([0, 0, 0], bracket),
    Translate([24, 0, 0], disc),
]));

// Builder pattern example

shapes = Cylinder(h = 20, r = 12)
    .difference(
        Cylinder(h = 16, r = 4, center = true)
            .translate([0, 0, 12])
    )
    .translate([0, 30, 0])
    .union(
        Circle(r = 8)
            .linear_extrude(4)
            .translate([24, 30, 0])
      );

render_object(shapes);
