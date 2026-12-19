// objectSCAD standard fluent methods
//
// Provides `_core_methods(obj)` — the fluent builder methods that every Object
// carries (difference/translate/linear_extrude/...). Defined here, separate from
// core.scad, so this file can `use` the transformation, boolean and operation
// constructors it references.

use <transformations/transforms.scad>
use <booleans/booleans.scad>
use <operations/operations.scad>

function _core_methods(obj) = object(
    difference = function(o) Difference([obj, o]),
    intersection = function(o) Intersection([obj, o]),
    union = function(o) Union([obj, o]),
    hull = function(o) Hull([obj, o]),
    translate = function(v) Translate(v, obj),
    rotate = function(a) Rotate(a, obj),
    rotate_axis = function(a, v) RotateAxis(a, v, obj),
    scale = function(v) Scale(v, obj),
    mirror = function(v) Mirror(v, obj),
    linear_extrude = function(
        h,
        center = false,
        twist = undef,
        scale = undef,
        slices = undef
    ) LinearExtrude(h, obj, center, twist, scale, slices),
    rotate_extrude = function(angle = 360) RotateExtrude(obj, angle),
    offset = function(r = undef, delta = undef) Offset(obj, r, delta),
    color = function(c, alpha = 1.0) Color(c, obj, alpha)
);
