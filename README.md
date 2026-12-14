# objectSCAD

An object-oriented, data-first layer on top of OpenSCAD. Shapes, transforms and
boolean operations are described as immutable **Objects** (OpenSCAD `object()`
values) and are only turned into geometry when you call `render_object()`.

This lets you store, inspect, reuse and compose geometry, generate collections
of parts, select between them, attach decorations, and render once at the end,
something raw OpenSCAD's module calls don't allow (geometry can't be stored in a
variable or returned from a function).

## Requirements

- **OpenSCAD nightly / dev snapshot** (2025.07.11 or newer) — the library is
  built on the experimental `object()` data type.
- **[buildscad](https://github.com/dduxx/buildscad)** (optional) — for building
  assemblies and managing dependencies.

> This library targets OpenSCAD nightly only; it will not work on stable
> OpenSCAD 2021.01.

## Quick start

```openscad
use <objectSCAD/scad/main.scad>;

base = Cylinder(h = 20, r = 12);
hole = Translate([0, 0, 12], Cylinder(h = 16, r = 4, center = true));

render_object(Difference([base, hole]));
```

See `examples/demo.scad` for a runnable example.

## Concepts

### Objects are data

Every constructor returns an **Object**, a plain OpenSCAD `object()` value
carrying a `type` tag plus its parameters:

```openscad
o = Circle(r = 5);            // { type: "circle", r: 5, metadata: {...} }
get_type(o);                  // "circle"
is_valid_object(o);           // true
```

Because they're data, you can put them in lists, pass them around, filter them,
and compose them without producing any geometry.

### `render_object(o)`

The single module that turns an Object into geometry:

```openscad
render_object(Circle(r = 5));
```

### `metadata` — bbox and preview flags

Every Object carries a `metadata` sub-object:

- `bbox` — the enclosing axis-aligned box `[[xmin, ymin, zmin], [xmax, ymax, zmax]]`
  (2D shapes use `z = 0`). Transforms and booleans recompute it from their
  children, so it is always exact for the whole tree.
- `debug` — `#` highlight.
- `transparent` — `%` background.
- `show_only` — `!` show only.
- `disable` — `*` hide (removed from the model).
- `module_source` — names the extension module that renders this Object
  (`undef` for built-ins).

```openscad
echo(Circle(5).metadata.bbox);           // [[-5,-5,0],[5,5,0]]
render_object(Circle(5).debug());        // '#'
render_object(Square(5).transparent());  // '%'
render_object(Cube(3).show_only());      // '!'
render_object(Cube(3).disable());        // '*'
```

### Builder methods

Each Object exposes fluent builder methods that return a new Object, so chains
work end to end:

```openscad
render_object(
    Circle(5)
        .translate([2, 0, 0])
        .difference(Square(4, center = true))
        .linear_extrude(3)
);
```

## API

### 2D primitives

| Function | Description |
|----------|-------------|
| `Circle(r, d)` | Circle centered on the origin. |
| `Square(size, center)` | Square or rectangle. |
| `Polygon(points, paths)` | Polygon from a list of vertices. |

### 3D primitives

| Function | Description |
|----------|-------------|
| `Sphere(r, d)` | Sphere centered on the origin. |
| `Cube(size, center)` | Cube or cuboid. |
| `Cylinder(h, r, r1, r2, d, d1, d2, center)` | Cylinder or (truncated) cone. |
| `Polyhedron(points, faces, triangles)` | Polyhedron from vertices and faces. |

### 2D to 3D

| Function | Description |
|----------|-------------|
| `LinearExtrude(height, child, center, twist, scale, slices)` | Extrude a 2D shape along z. |
| `RotateExtrude(child, angle)` | Revolve a 2D shape about z. |
| `Offset(child, r, delta)` | 2D outline offset of a shape. |

### Transforms

| Function | Description |
|----------|-------------|
| `Translate(v, child)` | Translate a child. |
| `Rotate(a, child)` | Rotate a child (scalar or `[x,y,z]`). |
| `RotateAxis(a, v, child)` | Rotate a child about an axis. |
| `Scale(v, child)` | Scale a child (uniform or per axis). |
| `Mirror(v, child)` | Mirror a child. |

### Booleans

| Function | Description |
|----------|-------------|
| `Union(objects)` | Union of a list of objects. |
| `Difference(objects)` | Subtract `objects[1:]` from `objects[0]`. |
| `Intersection(objects)` | Common volume of a list of objects. |
| `Hull(objects)` | Convex hull of a list of objects. |
| `Subtract(base, objects)` | `base` minus the union of `objects`. |

### Helpers

| Name | Description |
|------|-------------|
| `is_valid_object(o)` | True if `o` is a valid Object. |
| `get_type(o)` | The type tag string of an Object. |
| `render_object(o)` | Render an Object into geometry (module). |
| `render_object_extension(o)` | Extension hook; redefine to render non-built-in types (module). |

Argument details and defaults are documented inline above each function in
`scad/base/core.scad`, `scad/base/shapes/2d.scad`, `scad/base/shapes/3d.scad`,
`scad/base/transformations/transforms.scad`, `scad/base/booleans/booleans.scad`
and `scad/base/operations/operations.scad`.

## Extensions

Other libraries can inject their own shape "classes" that render through
`render_object` like any built-in. An extension:

1. builds its classes with `_with_methods(...)` and tags the metadata with a
   `module_source` name, and
2. redefines `render_object_extension(o)` to emit that geometry (native modules
   are fine here).

```openscad
// widget.scad
use <objectSCAD/scad/main.scad>;

function Widget(size) = _with_methods(object(
    type = "widget",
    size = size,
    metadata = _metadata([[-size/2, -size/2, 0], [size/2, size/2, 0]], module_source = "widgetlib")
));

module render_object_extension(o) {
    if (o.type == "widget") linear_extrude(o.size) square(o.size, center = true);
    else assert(false, str("unknown type '", o.type, "'"));
}
```

```openscad
// consumer
include <objectSCAD/scad/main.scad>   // must be `include`, not `use`
include <widget.scad>

render_object(Widget(5).translate([10, 0, 0]));
```

Notes:

- `include` (not `use`) is required, since redefining `render_object_extension`
  relies on OpenSCAD's "last module definition wins" and `use` doesn't inline
  overridable definitions.
- For **multiple** native extensions: each ships a uniquely-named
  `module <module_source>_render(o)`; the consumer writes the single
  `render_object_extension(o)` as a forward-on-`module_source` switch.
- Extension classes must still set a unique `type` (for `is_valid_object` /
  `get_type`) and a `module_source` (so a dispatcher can route to the right
  renderer).

## Project layout

```
scad/
  main.scad                       # library entry point (use this from your project)
  base/
    core.scad                     # renderer, helpers, builder methods
    shapes/
      2d.scad                     # 2D primitives
      3d.scad                     # 3D primitives
    transformations/
      transforms.scad             # Translate, Rotate, Scale, Mirror, ...
    booleans/
      booleans.scad               # Union, Difference, Intersection, Hull, Subtract
    operations/
      operations.scad             # LinearExtrude, RotateExtrude, Offset
test/                             # buildscad assemblies run by CI
  base/
    core.scad
    shapes/
      2d.scad
      3d.scad
    transformations/transforms.scad
    booleans/booleans.scad
    operations/operations.scad
    extensions.scad
examples/
  demo.scad                       # hand-run example (not a build assembly)
```
