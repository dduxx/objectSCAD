// objectSCAD booleans
//
// N-ary boolean combinations of a list of Objects. Each returns a new Object
// whose metadata bbox is derived from its children.

use <../core.scad>


// Function: Union(objects)
// Description: unions a list of objects into one object. The result is stored
//   as data and is only turned into geometry when passed to `render_object`.
// Arguments:
//   objects = a list of Objects to combine. required
function Union(objects) = _with_methods(
    object(
        type = "union",
        children = objects,
        metadata = _metadata([
            _min_components([ for (o = objects) o.metadata.bbox[0] ]),
            _max_components([ for (o = objects) o.metadata.bbox[1] ])
        ])
    )
);


// Function: Difference(objects)
// Description: subtracts all objects after the first from the first object in
//   the list. The result is stored as data and is only turned into geometry
//   when passed to `render_object`.
// Arguments:
//   objects = a list of at least two Objects; the first is the base and the
//     rest are subtracted from it. required
function Difference(objects) = _with_methods(
    object(
        type = "difference",
        children = objects,
        metadata = _metadata(objects[0].metadata.bbox)
    )
);


// Function: Intersection(objects)
// Description: creates the common volume of a list of objects. The result is
//   stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   objects = a list of at least two Objects to intersect. required
function Intersection(objects) = _with_methods(
    object(
        type = "intersection",
        children = objects,
        metadata = _metadata([
            _max_components([ for (o = objects) o.metadata.bbox[0] ]),
            _min_components([ for (o = objects) o.metadata.bbox[1] ])
        ])
    )
);


// Function: Hull(objects)
// Description: creates the convex hull spanning a list of objects. The result
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   objects = a list of Objects to enclose. required
function Hull(objects) = _with_methods(
    object(
        type = "hull",
        children = objects,
        metadata = _metadata([
            _min_components([ for (o = objects) o.metadata.bbox[0] ]),
            _max_components([ for (o = objects) o.metadata.bbox[1] ])
        ])
    )
);


// Function: Subtract(base, objects)
// Description: subtracts the union of a list of objects from a base object.
//   The result is stored as data and is only turned into geometry when passed
//   to `render_object`.
// Arguments:
//   base = the object to subtract from. required
//   objects = a list of Objects to subtract. required
function Subtract(base, objects) = Difference(concat([base], objects));
