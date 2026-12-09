use <./main.scad>

val1 = Cube([10, 5, 2], center = false);
val2 = Cube(3, center = false);


new_val = Difference(val1, val2);

echo(val1, val2, new_val);

renderObject(new_val);
