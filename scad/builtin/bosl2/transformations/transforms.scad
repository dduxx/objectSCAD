// objectSCAD builtin extension: BOSL2 transformations
//
// BOSL2 transform classes and their fluent methods. This file is `include`d by
// bosl2/bosl2_core.scad after objectSCAD core and BOSL2 are loaded, so it defines no
// hooks itself (those live in main.scad).
//
// These transform objects carry an undefined bbox (extension geometry is not
// measured); the base library propagates that `undef` through transforms and
// booleans.


// ---------------------------------------------------------------- moves

function Move(v = [0, 0, 0], child) = _bosl2("bosl2.move", object(v = v, child = child));
function Left(x = 0, child)        = _bosl2("bosl2.left", object(x = x, child = child));
function Right(x = 0, child)       = _bosl2("bosl2.right", object(x = x, child = child));
function Fwd(y = 0, child)         = _bosl2("bosl2.fwd", object(y = y, child = child));
function Back(y = 0, child)        = _bosl2("bosl2.back", object(y = y, child = child));
function Up(z = 0, child)          = _bosl2("bosl2.up", object(z = z, child = child));
function Down(z = 0, child)        = _bosl2("bosl2.down", object(z = z, child = child));
function XMove(x = 0, child)       = _bosl2("bosl2.xmove", object(x = x, child = child));
function YMove(y = 0, child)       = _bosl2("bosl2.ymove", object(y = y, child = child));
function ZMove(z = 0, child)       = _bosl2("bosl2.zmove", object(z = z, child = child));


// ------------------------------------------------------------ rotations

function Rot(a = 0, v = undef, cp = undef, from = undef, to = undef, reverse = false, child) =
    _bosl2("bosl2.rot", object(a = a, v = v, cp = cp, from = from, to = to, reverse = reverse, child = child));

function XRot(a = 0, cp = undef, child) = _bosl2("bosl2.xrot", object(a = a, cp = cp, child = child));
function YRot(a = 0, cp = undef, child) = _bosl2("bosl2.yrot", object(a = a, cp = cp, child = child));
function ZRot(a = 0, cp = undef, child) = _bosl2("bosl2.zrot", object(a = a, cp = cp, child = child));


// -------------------------------------------------------- scale & mirror

function XScale(x = 1, cp = 0, child) = _bosl2("bosl2.xscale", object(x = x, cp = cp, child = child));
function YScale(y = 1, cp = 0, child) = _bosl2("bosl2.yscale", object(y = y, cp = cp, child = child));
function ZScale(z = 1, cp = 0, child) = _bosl2("bosl2.zscale", object(z = z, cp = cp, child = child));
function XFlip(x = 0, child)          = _bosl2("bosl2.xflip", object(x = x, child = child));
function YFlip(y = 0, child)          = _bosl2("bosl2.yflip", object(y = y, child = child));
function ZFlip(z = 0, child)          = _bosl2("bosl2.zflip", object(z = z, child = child));


// --------------------------------------------------- tilt & skew

function Tilt(to, child, cp = undef, reverse = false) =
    _bosl2("bosl2.tilt", object(to = to, cp = cp, reverse = reverse, child = child));

function Skew(child, sxy = undef, sxz = undef, syx = undef, syz = undef, szx = undef, szy = undef,
              axy = undef, axz = undef, ayx = undef, ayz = undef, azx = undef, azy = undef) =
    _bosl2("bosl2.skew", object(
        sxy = sxy, sxz = sxz, syx = syx, syz = syz, szx = szx, szy = szy,
        axy = axy, axz = axz, ayx = ayx, ayz = ayz, azx = azx, azy = azy, child = child
    ));


// ----------------------------------------------- base-name overrides
//
// BOSL2 overrides the base transform classes by name (include order): when
// BOSL2 is loaded, `Translate`/`Scale`/`Mirror`/`Rotate` are BOSL2-backed.

function Translate(v, child) =
    _bosl2("bosl2.translate", object(v = v, child = child));

function Scale(v, child, cp = [0, 0, 0], dir = undef) =
    _bosl2("bosl2.scale", object(v = v, cp = cp, dir = dir, child = child));

function Mirror(v = [1, 0, 0], child) =
    _bosl2("bosl2.mirror", object(v = v, child = child));

function Rotate(a, child, v = undef) =
    _bosl2("bosl2.rotate", object(a = a, v = v, child = child));


// ------------------------------------------------- fluent builder methods

function bosl2_transform_methods(obj) = object(
    move   = function(v = [0, 0, 0]) Move(v, obj),
    left   = function(x = 0) Left(x, obj),
    right  = function(x = 0) Right(x, obj),
    fwd    = function(y = 0) Fwd(y, obj),
    back   = function(y = 0) Back(y, obj),
    up     = function(z = 0) Up(z, obj),
    down   = function(z = 0) Down(z, obj),
    xmove  = function(x = 0) XMove(x, obj),
    ymove  = function(y = 0) YMove(y, obj),
    zmove  = function(z = 0) ZMove(z, obj),
    rot    = function(a = 0, v = undef, cp = undef, from = undef, to = undef, reverse = false)
        Rot(a, v, cp, from, to, reverse, obj),
    xrot   = function(a = 0, cp = undef) XRot(a, cp, obj),
    yrot   = function(a = 0, cp = undef) YRot(a, cp, obj),
    zrot   = function(a = 0, cp = undef) ZRot(a, cp, obj),
    xscale = function(x = 1, cp = 0) XScale(x, cp, obj),
    yscale = function(y = 1, cp = 0) YScale(y, cp, obj),
    zscale = function(z = 1, cp = 0) ZScale(z, cp, obj),
    xflip  = function(x = 0) XFlip(x, obj),
    yflip  = function(y = 0) YFlip(y, obj),
    zflip  = function(z = 0) ZFlip(z, obj),
    tilt   = function(to, cp = undef, reverse = false) Tilt(to, obj, cp, reverse),
    skew   = function(sxy = undef, sxz = undef, syx = undef, syz = undef, szx = undef, szy = undef,
                      axy = undef, axz = undef, ayx = undef, ayz = undef, azx = undef, azy = undef)
        Skew(obj, sxy, sxz, syx, syz, szx, szy, axy, axz, ayx, ayz, azx, azy),
    // base-name overrides (BOSL2 wins over base fluent methods)
    translate = function(v) Translate(v, obj),
    rotate    = function(a, v = undef) Rotate(a, obj, v),
    scale     = function(v, cp = [0, 0, 0], dir = undef) Scale(v, obj, cp, dir),
    mirror    = function(v = [1, 0, 0]) Mirror(v, obj)
);
