// objectSCAD core
//
// The "Object" layer: every shape, transform and boolean operation is expressed
// as data (an OpenSCAD `object()`) and only turned into geometry by the
// `render_object` module. Objects are immutable; "editing" an object means
// building a new one with `object(o, ...)`.

// Function: is_valid_object(o)
// Description: returns true if `o` is a valid objectSCAD Object, meaning it is
//   an OpenSCAD object carrying both a `type` and a `metadata` sub-object.
// Arguments:
//   o = the value to test
function is_valid_object(o) = is_object(o) &&
        has_key(o, "type") &&
        has_key(o, "metadata") &&
        is_object(o.metadata);

// Function: get_type(o)
// Description: returns the type tag string of an Object, or `undef` if `o` is
//   not a valid Object.
// Arguments:
//   o = the Object to inspect
function get_type(o) = is_valid_object(o) ? o.type : undef;


// ------------------------------------------------------------ metadata/bbox

// Every Object carries a `metadata` sub-object with a bounding box and preview
// flags:
//   bbox        = [[xmin, ymin, zmin], [xmax, ymax, zmax]]  (z = 0 for 2D)
//   debug       -> '#' highlight
//   transparent -> '%' background
//   show_only   -> '!' show only
//   disable     -> '*' hide (removed from the model)
//   module_source -> name of the extension module that renders this Object
//                    (undef for built-in objects; set by extensions)
// Transforms and booleans recompute `bbox` from their children so the box always
// encloses the final geometry.

function _metadata(bbox, module_source = undef, tags=undef) =
    object(bbox = bbox, debug = false, transparent = false, show_only = false, disable = false, module_source = module_source, tags = tags);

// element-wise min/max over a list of same-length vectors.
function _min_components(vs) = [for (i = [0 : len(vs[0]) - 1]) min([for (v = vs) v[i]])];
function _max_components(vs) = [for (i = [0 : len(vs[0]) - 1]) max([for (v = vs) v[i]])];

// bounding box [min, max] of a list of 3D points.
function _bbox(pts) = [_min_components(pts), _max_components(pts)];

// the 8 corners of a 3D bounding box.
function _bbox_corners(b) = [
    for (x = [b[0][0], b[1][0]], y = [b[0][1], b[1][1]], z = [b[0][2], b[1][2]]) [x, y, z]
];

// bbox of a transformed child; undef if the child's bbox is undef (unknown).
function _child_bbox(child, fn) =
    is_undef(child.metadata.bbox) ? undef
        : _bbox([for (c = _bbox_corners(child.metadata.bbox)) fn(c)]);

// true if any object in the list has an undefined bbox.
function _any_undef_bbox(objects) =
    len([for (o = objects) if (is_undef(o.metadata.bbox)) o]) > 0;

// point transforms
function _scale_point(p, v) = is_num(v) ? p * v : [p[0] * v[0], p[1] * v[1], p[2] * v[2]];

function _dot_product(a, b) = a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
function _cross_product(a, b) = [
    a[1] * b[2] - a[2] * b[1],
    a[2] * b[0] - a[0] * b[2],
    a[0] * b[1] - a[1] * b[0]
];
function _squared_norm(v) = v[0] * v[0] + v[1] * v[1] + v[2] * v[2];

function _mirror_point(p, v) = p - 2 * (_dot_product(p, v) / _squared_norm(v)) * v;

// OpenSCAD's sin()/cos() take degrees, matching rotate()'s angle arguments.
function _rotate_z(p, a) = let(c = cos(a), s = sin(a)) [ c * p[0] - s * p[1], s * p[0] + c * p[1], p[2]];
function _rotate_y(p, a) = let(c = cos(a), s = sin(a)) [ c * p[0] + s * p[2], p[1], -s * p[0] + c * p[2]];
function _rotate_x(p, a) = let(c = cos(a), s = sin(a)) [p[0], c * p[1] - s * p[2], s * p[1] + c * p[2]];

function _rotate_euler(p, a) = _rotate_z(_rotate_y(_rotate_x(p, a[0]), a[1]), a[2]);

function _rotate_axis(p, a, v) =
    let(u = v / sqrt(_squared_norm(v)), c = cos(a), s = sin(a), d = _dot_product(u, p))
    c * p + s * _cross_product(u, p) + (1 - c) * d * u;

function _combine_tags(current_tags, new_tags) =
    concat(is_undef(current_tags) ? [] : current_tags, is_list(new_tags) ? new_tags : [new_tags]);


// builder-style methods. Every Object gets these; returns a fresh decorated
// Object so fluent chains (e.g. `Square(10).translate(v).difference(c)`) work.
// The standard fluent methods come from `_core_methods` (defined in fluent.scad)
// and third-party extras from `extension_methods`. Extension methods are
// applied after (and therefore override) the core methods. An Object's
// parameters live under its `params` sub-object, so they never collide with
// method names.
function _with_methods(obj) = object(
    obj,
    debug = function(v = true) _with_methods(
        object(obj, metadata = object(obj.metadata, debug = v))
    ),
    transparent = function(v = true) _with_methods(
        object(obj, metadata = object(obj.metadata, transparent = v))
    ),
    show_only = function(v = true) _with_methods(
        object(obj, metadata = object(obj.metadata, show_only = v))
    ),
    disable = function(v = true) _with_methods(
        object(obj, metadata = object(obj.metadata, disable = v))
    ),
    add_tags = function(t) _with_methods(
        object(
            obj,
            metadata = object(
                obj.metadata,
                tags = _combine_tags(obj.metadata.tags, t)
            )
        )
    ),
    _core_methods(obj),
    extension_methods(obj)
);

// Function: _object(type, params, metadata)
// Description: shared object factory. Builds a new Object carrying its
//   construction parameters under `params`, detached from the top level so
//   parameter names can never shadow fluent methods.
// Arguments:
//   type = the type tag string
//   params = object() of the constructor's parameters
//   metadata = the metadata object (bbox, modifier flags, module_source)
function _object(type, params, metadata) =
    _with_methods(object(type = type, params = params, metadata = metadata));


// standard fluent methods (translate/rotate/difference/...). Defined here as an
// empty default and redefined by fluent.scad, which `use`s the transformation,
// boolean and operation constructors the methods reference.
function _core_methods(obj) = object();


// Function: extension_methods(obj)
// Description: extension point for injecting extra builder methods onto every
//   Object. Returns an object() whose members are added to each Object's method
//   set. Extensions redefine this function; the default adds nothing.
// Arguments:
//   obj = the Object being decorated
function extension_methods(obj) = object();


// ---------------------------------------------------------------------- render

// Module: render_object(o)
// Description: turns an Object into geometry, dispatching on its type tag and
//   applying any modifier (`disable`, `show_only`, `transparent`, `debug`) from
//   its metadata.
// Arguments:
//   o = the Object to render. required
module render_object(o) {
    assert(is_valid_object(o), "render_object: argument is not an Object");

    if (o.metadata.disable) {
        * _render_body(o);
    } else if (o.metadata.show_only) {
        ! _render_body(o);
    } else if (o.metadata.transparent) {
        % _render_body(o);
    } else if (o.metadata.debug) {
        # _render_body(o);
    } else {
        _render_body(o);
    }
}

module _render_body(o) {
    t = o.type;

    if (t == "circle") {
        circle(r = o.params.r, d = o.params.d);
    } else if (t == "square") {
        square(o.params.size, center = o.params.center);
    } else if (t == "polygon") {
        if (is_undef(o.params.paths)) {
            polygon(o.params.points);
        } else {
            polygon(o.params.points, o.params.paths);
        }
    } else if (t == "sphere") {
        sphere(r = o.params.r, d = o.params.d);
    } else if (t == "cube") {
        cube(o.params.size, center = o.params.center);
    } else if (t == "cylinder") {
        cylinder(
            h = o.params.h,
            r = o.params.r,
            r1 = o.params.r1,
            r2 = o.params.r2,
            d = o.params.d,
            d1 = o.params.d1,
            d2 = o.params.d2,
            center = o.params.center
        );
    } else if (t == "polyhedron") {
        if (is_undef(o.params.triangles)) {
            polyhedron(o.params.points, o.params.faces);
        } else {
            polyhedron(o.params.points, o.params.triangles);
        }
    } else if (t == "linear_extrude") {
        linear_extrude(
            height = o.params.height,
            center = o.params.center,
            twist = o.params.twist,
            scale = o.params.scale,
            slices = o.params.slices
        ) {
            render_object(o.params.child);
        }
    } else if (t == "rotate_extrude") {
        rotate_extrude(angle = o.params.angle) {
            render_object(o.params.child);
        }
    } else if (t == "offset") {
        if (is_undef(o.params.r)) {
            offset(delta = o.params.delta) {
                render_object(o.params.child);
            }
        } else {
            offset(r = o.params.r) {
                render_object(o.params.child);
            }
        }
    } else if (t == "translate") {
        translate(o.params.v) {
            render_object(o.params.child);
        }
    } else if (t == "rotate") {
        rotate(o.params.a) {
            render_object(o.params.child);
        }
    } else if (t == "rotate_axis") {
        rotate(a = o.params.a, v = o.params.v) {
            render_object(o.params.child);
        }
    } else if (t == "scale") {
        scale(o.params.v) {
            render_object(o.params.child);
        }
    } else if (t == "mirror") {
        mirror(o.params.v) {
            render_object(o.params.child);
        }
    } else if (t == "union") {
        union() {
            for (c = o.params.children) {
                render_object(c);
            }
        }
    } else if (t == "difference") {
        difference() {
            render_object(o.params.children[0]);
            for (i = [1 : len(o.params.children) - 1]) {
                render_object(o.params.children[i]);
            }
        }
    } else if (t == "intersection") {
        intersection() {
            for (c = o.params.children) {
                render_object(c);
            }
        }
    } else if (t == "hull") {
        hull() {
            for (c = o.params.children) {
                render_object(c);
            }
        }
    } else if (t == "color") {
        color(o.params.c, alpha = o.params.alpha) {
            render_object(o.params.child);
        }
    } else {
        render_object_extension(o);
    }
}

// Module: render_object_extension(o)
// Description: extension point for rendering objects whose type tag is not built
//   in. Extension libraries redefine this module (after `include`ing main.scad)
//   and dispatch on `o.type` / `o.metadata.module_source`.
// Arguments:
//   o = the Object to render
module render_object_extension(o) {
    assert(false, str("render_object: unknown object type '", o.type, "'"));
}
