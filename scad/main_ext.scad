// objectSCAD extensions entry point
//
// `include` this file to get objectSCAD (core + fluent methods) plus every
// builtin extension. Don't also `include main.scad`.

include <main.scad>
include <builtin/bosl2/bosl2_core.scad>

// Extension methods injected onto every Object (compose every plugin).
function extension_methods(obj) = object(
    bosl2_extension_methods(obj)
);

// Native rendering dispatch, routed by module_source.
module render_object_extension(o) {
    if (o.metadata.module_source == "bosl2") {
        bosl2_render_object_extension(o);
    } else {
        assert(false, str("render_object_extension: unknown module_source '", o.metadata.module_source, "'"));
    }
}
