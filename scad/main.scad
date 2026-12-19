// objectSCAD library entry point
//
// Pulls in the core render/dispatch layer and all shape constructors.
// Emits no geometry itself; consumer programs build objects with the functions
// and turn them into geometry with render_object().

include <base/core.scad>
include <base/shapes/2d.scad>
include <base/shapes/3d.scad>
include <base/transformations/transforms.scad>
include <base/booleans/booleans.scad>
include <base/operations/operations.scad>
include <base/fluent.scad>
include <base/utils/tag.scad>
