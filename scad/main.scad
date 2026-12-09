// objectSCAD library entry point
//
// Pulls in the core render/dispatch layer and all shape constructors.
// Emits no geometry itself; consumer programs build objects with the functions
// and turn them into geometry with renderObject().

include <core.scad>
include <2d.scad>
include <3d.scad>
