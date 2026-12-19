use <../../../scad/main.scad>

obj = Cube(4, center = true).add_tags(["tag1", "tag2"]).add_tags("tag3");
assert(!is_undef(obj.metadata.tags), "tags should not be undefined");
assert(has_tag(obj, "tag2"), "object should have the given tag");

render_object(obj);

