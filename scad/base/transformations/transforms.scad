// objectSCAD transformations
//
// Each transform takes a child object and returns a new Object whose metadata
// bbox encloses the transformed child (or `undef` if the child's bbox is
// unknown, e.g. for extension classes).

use <../core.scad>


// Function: Translate(v, child)
// Description: translates a child object by a vector. The result is stored as
//   data and is only turned into geometry when passed to `render_object`.
// Arguments:
//   v = the [x, y, z] translation vector. required
//   child = the object to translate. required
function Translate(v, child) = _object(
    "translate",
    object(v = v, child = child),
    _metadata(_child_bbox(child, function(c) c + v))
);


// Function: Scale(v, child)
// Description: scales a child object, either uniformly or per axis. The result
//   is stored as data and is only turned into geometry when passed to
//   `render_object`.
// Arguments:
//   v = the scale factor, either a single number (uniform) or an [x, y, z]
//     vector (per axis). required
//   child = the object to scale. required
function Scale(v, child) = _object(
    "scale",
    object(v = v, child = child),
    _metadata(_child_bbox(child, function(c) _scale_point(c, v)))
);


// Function: Mirror(v, child)
// Description: mirrors a child object across the plane through the origin
//   whose normal is `v`. The result is stored as data and is only turned into
//   geometry when passed to `render_object`.
// Arguments:
//   v = the normal of the mirror plane, e.g. [1, 0, 0] for an x mirror.
//     required
//   child = the object to mirror. required
function Mirror(v, child) = _object(
    "mirror",
    object(v = v, child = child),
    _metadata(_child_bbox(child, function(c) _mirror_point(c, v)))
);


// Function: Rotate(a, child)
// Description: rotates a child object. The result is stored as data and is
//   only turned into geometry when passed to `render_object`.
// Arguments:
//   a = the rotation, either a single angle in degrees about the z axis or an
//     [x, y, z] vector of angles. required
//   child = the object to rotate. required
function Rotate(a, child) = _object(
    "rotate",
    object(a = a, child = child),
    _metadata(
        _child_bbox(child, function(c) is_num(a) ? _rotate_z(c, a) : _rotate_euler(c, a))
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
function RotateAxis(a, v, child) = _object(
    "rotate_axis",
    object(a = a, v = v, child = child),
    _metadata(
        _child_bbox(child, function(c) _rotate_axis(c, a, v))
    )
);

// Function: Color(colorname, child, alpha)
// Description: displays the child elements using the specified RGB color and alpha value
//   this is only used for the <F5> preview. if alpha is not provided it defaults to 1 (opaque).
// Arguments:
//   c = can be a vector representation of the color [r,g,b,a<optional>], a supported color name,
//     or a hex code. if alpha is provided in a color vector then it will override the alpha value
//     argument. required
//   child = the child element to apply the color too. required
//   a = the alpha value to apply to the color. if c was a color vector that provided the alpha
//     then this variable gets overridden by the vector value. optional. default is 1.0
function Color(c, child, a=1.0) = let(
    alpha = is_list(c) && len(c) == 4 ? c[3] : a,
)
    _object(
        "color",
        object(c = c, alpha = alpha, child = child),
        _metadata(child.metadata.bbox)
    );
