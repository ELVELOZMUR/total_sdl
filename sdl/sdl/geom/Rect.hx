package sdl.geom;

/**
 * A rectangle, with the origin at the upper left (using integers).
 */
@:structAccess
@:native("SDL_Rect")
typedef SDL_Rect =
{
    x:Int,
    y:Int,
    w:Int,
    h:Int,
}
