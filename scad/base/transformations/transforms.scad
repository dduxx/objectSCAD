// objectSCAD transformations
//
// Each transform takes a child object and returns a new Object whose metadata
// bbox encloses the transformed child.

use <../core.scad>


// Function: Translate(v, child)
// Description: translates a child object by a vector. The result is stored as
//   data and is only turned into geometry when passed to `render_object`.
// Arguments:
//   v = the [x, y, z] translation vector. required
//   child = the object to translate. required
function Translate(v, child) = _with_methods(
    object(
        type = "translate",
        v = v,
        child = child,
        metadata = _metadata(_bbox([for (c = _bbox_corners(child.metadata.bbox)) c + v]))
    )
);


// Function: Scale(v, child)
// Description: scales a child object, either uniformly or per axis. The result
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   v = the scale factor, either a single number (uniform) or an [x, y, z]
//     vector (per axis). required
//   child = the object to scale. required
function Scale(v, child) = _with_methods(
    object(
        type = "scale",
        v = v,
        child = child,
        metadata = _metadata(_bbox([for (c = _bbox_corners(child.metadata.bbox)) _scale_point(c, v)]))
    )
);


// Function: Mirror(v, child)
// Description: mirrors a child object across the plane through the origin
//   whose normal is `v`. The result is stored as data and is only turned into
//   geometry when passed to `render_object`.
// Arguments:
//   v = the normal of the mirror plane, e.g. [1, 0, 0] for an x mirror.
//     required
//   child = the object to mirror. required
function Mirror(v, child) = _with_methods(
    object(
        type = "mirror",
        v = v,
        child = child,
        metadata = _metadata(_bbox([for (c = _bbox_corners(child.metadata.bbox)) _mirror_point(c, v)]))
    )
);


// Function: Rotate(a, child)
// Description: rotates a child object. The result is stored as data and is
//   only turned into geometry when passed to `render_object`.
// Arguments:
//   a = the rotation, either a single angle in degrees about the z axis or an
//     [x, y, z] vector of angles. required
//   child = the object to rotate. required
function Rotate(a, child) = _with_methods(
    object(
        type = "rotate",
        a = a,
        child = child,
        metadata = _metadata(
            _bbox([
                for (c = _bbox_corners(child.metadata.bbox))
                    is_num(a) ? _rotate_z(c, a) : _rotate_euler(c, a)
            ])
        )
    )
);


// Function: RotateAxis(a, v, child)
// Description: rotates a child object a number of degrees about an arbitrary
//   axis. The result is stored as data and is only turned into geometry when
//   passed to `render_object`.
// Arguments:
//   a = the rotation angle in degrees. required
//   v = the axis to rotate about. required
//   child = the object to rotate. required
function RotateAxis(a, v, child) = _with_methods(
    object(
        type = "rotate_axis",
        a = a,
        v = v,
        child = child,
        metadata = _metadata(
            _bbox([
                for (c = _bbox_corners(child.metadata.bbox)) _rotate_axis(c, a, v)
            ])
        )
    )
);
