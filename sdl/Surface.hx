package;

import Blit.SDL_BlitMap;
import Color.SDL_Palette;
import Color.ColorSpace;
import Color.SDL_PixelFormatDetails;
import cpp.UInt32;
import geom.Rect.SDL_Rect;
import cpp.ConstStar;
import Color.PixelFormat;
import cpp.RawPointer;

extern class Surface {
	@:native("SDL_SurfaceValid")
	public static extern function surfaceIsValid(surface:RawPointer<SDL_Surface>):Bool;

	@:native("SDL_UpdateSurfaceLockFlag")
	public static extern function updateSurfaceLock(surface:RawPointer<SDL_Surface>):Void;

	@:native("SDL_CalculateSurfaceSize")
	public static extern function calculateSize(format:PixelFormat, width:Int, height:Int, size:RawPointer<cpp.SizeT>, pitch:RawPointer<cpp.SizeT>,
			minimalPitch:Bool):Bool;
}

// Surface internal data definition

@:structAccess
@:native("SDL_Surface")
typedef SDL_Surface = {
	// Public API definition
	flags:SDL_SurfaceFlags, /**< The flags of the surface, read-only */

	format:PixelFormat, /**< The format of the surface, read-only */

	w:Int, /**< The width of the surface, read-only. */

	h:Int, /**< The height of the surface, read-only. */

	pitch:Int, /**< The distance in bytes between rows of pixels, read-only */

	pixels:RawPointer<cpp.Void>, /**< A pointer to the pixels of the surface, the pixels are writeable if non-NULL */

	refcount:Int, /**< Application reference count, used when freeing surface */

	reserved:RawPointer<cpp.Void>, /**< Reserved for internal use */

	// Private API definition

	/** flags for this surface */
	internal_flags:SDL_SurfaceDataFlags,

	/** properties for this surface */
	props:UInt32,

	/** detailed format for this surface */
	fmt:ConstStar<SDL_PixelFormatDetails>,

	/** Pixel colorspace */
	colorspace:ColorSpace,

	/** palette for indexed surfaces */
	palette:RawPointer<SDL_Palette>,

	/** Alternate representation of images */
	num_images:Int,

	images:RawPointer<RawPointer<SDL_Surface>>,

	/** information needed for surfaces requiring locks */
	locked:Int,

	/** clipping information */
	clip_rect:SDL_Rect,

	/** info for fast blit mapping to other surfaces */
	map:SDL_BlitMap,

	/** Original pixels when RLE is enabled */
	saved_pixels:RawPointer<cpp.Void>,
}

enum abstract SDL_SurfaceFlags(UInt32) from Int to Int {
	/**< Surface uses preallocated pixel memory */
	var SDL_SURFACE_PREALLOCATED = 0x00000001;

	/**< Surface needs to be locked to access pixels */
	var SDL_SURFACE_LOCK_NEEDED = 0x00000002;

	/**< Surface is currently locked */
	var SDL_SURFACE_LOCKED = 0x00000004;

	/**< Surface uses pixel memory allocated with SDL_aligned_alloc() */
	var SDL_SURFACE_SIMD_ALIGNED = 0x00000008;
}

enum abstract SDL_SurfaceDataFlags(UInt32) from Int to Int {
	/**< Surface is referenced internally */
	var SDL_INTERNAL_SURFACE_DONTFREE = 0x00000001;

	/**< Surface is allocated on the stack */
	var SDL_INTERNAL_SURFACE_STACK = 0x00000002;

	/**< Surface is RLE encoded */
	var SDL_INTERNAL_SURFACE_RLEACCEL = 0x00000004;
}
