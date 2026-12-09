// objectSCAD core
//
// The "Object" layer: every shape, transform and boolean operation is expressed
// as data (an OpenSCAD `object()`) and only turned into geometry by the
// `renderObject` module. Objects are immutable; "editing" an object means
// building a new one with `object(o, ...)`.

function isObject(o) = is_object(o) && has_key(o, "type");
function getType(o) = isObject(o) ? o.type : undef;


// transforms

function Translate(v, child) = object(type = "translate", v = v, child = child);
function Rotate(a, child) = object(type = "rotate", a = a, child = child);
function RotateAxis(a, v, child) = object(type = "rotate_axis", a = a, v = v, child = child);
function Scale(v, child) = object(type = "scale", v = v, child = child);
function Mirror(v, child) = object(type = "mirror", v = v, child = child);


// booleans

// N-ary booleans of a *list* of Objects. `Difference`/`Intersection` take at
// least two objects; for `Difference` the first object is the base and all
// following objects are subtracted from it.
function Union(objects) = object(type = "union", children = objects);
function Difference(objects) = object(type = "difference", children = objects);
function Intersection(objects) = object(type = "intersection", children = objects);

// base minus the union of `objects`.
function Subtract(base, objects)    = Difference(concat([base], objects));


// ---------------------------------------------------------------------- render

// Turn an Object into geometry. Dispatch on `o.type`.
module renderObject(o) {
    assert(is_object(o), "renderObject: argument is not an Object");

    t = o.type;

    if (t == "circle") {
        circle(r = o.r, d = o.d);
    } else if (t == "square") {
        square(o.size, center = o.center);
    } else if (t == "polygon") {
        if (is_undef(o.paths)) {
            polygon(o.points);
        } else {
            polygon(o.points, o.paths);
        }
    } else if (t == "sphere") {
        sphere(r = o.r, d = o.d);
    } else if (t == "cube") {
        cube(o.size, center = o.center);
    } else if (t == "cylinder") {
        cylinder(
            h = o.h, r = o.r, r1 = o.r1, r2 = o.r2, d = o.d, d1 = o.d1, d2 = o.d2, center = o.center
        );
    } else if (t == "polyhedron") {
        if (is_undef(o.triangles)) {
            polyhedron(o.points, o.faces);
        } else {
            polyhedron(o.points, o.triangles);
        }
    } else if (t == "linear_extrude") {
        linear_extrude(
            height = o.height,
            center = o.center,
            twist = o.twist,
            scale = o.scale,
            slices = o.slices
        ) {
            renderObject(o.child);
        }
    } else if (t == "rotate_extrude") {
        rotate_extrude(angle = o.angle) {
            renderObject(o.child);
        }
    } else if (t == "offset") {
        if (is_undef(o.r)) {
            offset(delta = o.delta) {
                renderObject(o.child);
            }
        } else {
            offset(r = o.r) {
                renderObject(o.child);
            }
        }
    } else if (t == "translate") {
        translate(o.v) {
            renderObject(o.child);
        }
    } else if (t == "rotate") {
        rotate(o.a) {
            renderObject(o.child);
        }
    } else if (t == "rotate_axis") {
        rotate(a = o.a, v = o.v) {
            renderObject(o.child);
        }
    } else if (t == "scale") {
        scale(o.v) {
            renderObject(o.child);
        }
    } else if (t == "mirror") {
        mirror(o.v) {
            renderObject(o.child);
        }
    } else if (t == "union") {
        union() {
            for (c = o.children) {
                renderObject(c);
            }
        }
    } else if (t == "difference") {
        difference() {
            renderObject(o.children[0]);
            for (i = [1 : len(o.children) - 1]) {
                renderObject(o.children[i]);
            }
        }
    } else if (t == "intersection") {
        intersection() {
            for (c = o.children) {
                renderObject(c);
            }
        }
    } else {
        assert(false, str("renderObject: unknown object type '", t, "'"));
    }
}
