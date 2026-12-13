package;

import geom.Rect.SDL_Rect;
import Hash.SDL_HashTable;
import Surface.SDL_Surface;
import cpp.UInt8;
import Color.SDL_PixelFormatDetails;
import Color.SDL_Palette;
import cpp.ConstStar;
import cpp.RawPointer;
import cpp.UInt32;

// Blit mapping definition
@:structAccess
@:native("SDL_BlitMap")
typedef SDL_BlitMap =
{
    identity:Int ,
    blit:SDL_Blit ,
    data:RawPointer<cpp.Void>,
    info:SDL_BlitInfo ,

    /* the version count matches the destination; mismatch indicates
       an invalid mapping */
    dst_palette_version:UInt32 ,
    src_palette_version:UInt32 ,
}

typedef SDL_Blit = cpp.Callable<RawPointer<SDL_Surface> -> ConstStar<SDL_Rect> -> RawPointer<SDL_Surface> -> ConstStar<SDL_Rect> -> Bool>;

@:structAccess
@:native("SDL_BlitInfo")
typedef SDL_BlitInfo =
{
    src_surface:RawPointer<SDL_Surface>,
    src:RawPointer<UInt8>,
    src_w:Int, 
    src_h:Int,
    src_pitch:Int,
    src_skip:Int,
    leading_skip:Int ,
    dst_surface:RawPointer<SDL_Surface>,
    dst:RawPointer<UInt8>,
    dst_w:Int, 
    dst_h:Int,
    dst_pitch:Int ,
    dst_skip:Int ,
    src_fmt:ConstStar<SDL_PixelFormatDetails>,
    src_pal:ConstStar<SDL_Palette>,
    dst_fmt:ConstStar<SDL_PixelFormatDetails>,
    dst_pal:ConstStar<SDL_Palette>,
    table:RawPointer<UInt8>,
    palette_map:RawPointer<SDL_HashTable>,
    flags:Int ,
    colorkey:UInt32 ,
    r:UInt8, 
    g:UInt8, 
    b:UInt8, 
    a:UInt8,
}