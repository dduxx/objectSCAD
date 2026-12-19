use <../core.scad>

function has_tag(obj, t) =
    is_valid_object(obj) && !is_undef(obj.metadata.tags) && _contains_tag(t, obj.metadata.tags);

function _contains_tag(t, tags, i = 0) = len(tags) == i ? false :
    t == tags[i] ? true :
    _contains_tag(t, tags, i + 1);

