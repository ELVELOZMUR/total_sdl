package sdl;

import cpp.RawPointer;
import cpp.UInt8;
import cpp.UInt32;

enum abstract ColorSpace(UInt) from Int to Int {
	var SDL_COLORSPACE_UNKNOWN = 0;

	/* sRGB is a gamma corrected colorspace, and the default colorspace for SDL rendering and 8-bit RGB surfaces */
	var SDL_COLORSPACE_SRGB = 0x120005a0; /**< Equivalent to DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709 */

	/* This is a linear colorspace and the default colorspace for floating point surfaces. On Windows this is the scRGB colorspace, and on Apple platforms this is kCGColorSpaceExtendedLinearSRGB for EDR content */
	var SDL_COLORSPACE_SRGB_LINEAR = 0x12000500; /**< Equivalent to DXGI_COLOR_SPACE_RGB_FULL_G10_NONE_P709  */

	/* HDR10 is a non-linear HDR colorspace and the default colorspace for 10-bit surfaces */
	var SDL_COLORSPACE_HDR10 = 0x12002600; /**< Equivalent to DXGI_COLOR_SPACE_RGB_FULL_G2084_NONE_P2020  */

	var SDL_COLORSPACE_JPEG = 0x220004c6; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_FULL_G22_NONE_P709_X601 */

	var SDL_COLORSPACE_BT601_LIMITED = 0x211018c6; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P601 */

	var SDL_COLORSPACE_BT601_FULL = 0x221018c6; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P601 */

	var SDL_COLORSPACE_BT709_LIMITED = 0x21100421; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P709 */

	var SDL_COLORSPACE_BT709_FULL = 0x22100421; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P709 */

	var SDL_COLORSPACE_BT2020_LIMITED = 0x21102609; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P2020 */

	var SDL_COLORSPACE_BT2020_FULL = 0x22102609; /**< Equivalent to DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P2020 */

	var SDL_COLORSPACE_RGB_DEFAULT = SDL_COLORSPACE_SRGB; /**< The default colorspace for RGB surfaces if no colorspace is specified */

	var SDL_COLORSPACE_YUV_DEFAULT = SDL_COLORSPACE_BT601_LIMITED; /**< The default colorspace for YUV surfaces if no colorspace is specified */

}

enum abstract PixelFormat(UInt) from UInt to UInt {
	var SDL_PIXELFORMAT_UNKNOWN = 0;
	var SDL_PIXELFORMAT_INDEX1LSB = 0x11100100;
	var SDL_PIXELFORMAT_INDEX1MSB = 0x11200100;
	var SDL_PIXELFORMAT_INDEX2LSB = 0x1c100200;
	var SDL_PIXELFORMAT_INDEX2MSB = 0x1c200200;
	var SDL_PIXELFORMAT_INDEX4LSB = 0x12100400;
	var SDL_PIXELFORMAT_INDEX4MSB = 0x12200400;
	var SDL_PIXELFORMAT_INDEX8 = 0x13000801;
	var SDL_PIXELFORMAT_RGB332 = 0x14110801;
	var SDL_PIXELFORMAT_XRGB4444 = 0x15120c02;
	var SDL_PIXELFORMAT_XBGR4444 = 0x15520c02;
	var SDL_PIXELFORMAT_XRGB1555 = 0x15130f02;
	var SDL_PIXELFORMAT_XBGR1555 = 0x15530f02;
	var SDL_PIXELFORMAT_ARGB4444 = 0x15321002;
	var SDL_PIXELFORMAT_RGBA4444 = 0x15421002;
	var SDL_PIXELFORMAT_ABGR4444 = 0x15721002;
	var SDL_PIXELFORMAT_BGRA4444 = 0x15821002;
	var SDL_PIXELFORMAT_ARGB1555 = 0x15331002;
	var SDL_PIXELFORMAT_RGBA5551 = 0x15441002;
	var SDL_PIXELFORMAT_ABGR1555 = 0x15731002;
	var SDL_PIXELFORMAT_BGRA5551 = 0x15841002;
	var SDL_PIXELFORMAT_RGB565 = 0x15151002;
	var SDL_PIXELFORMAT_BGR565 = 0x15551002;
	var SDL_PIXELFORMAT_RGB24 = 0x17101803;
	var SDL_PIXELFORMAT_BGR24 = 0x17401803;
	var SDL_PIXELFORMAT_XRGB8888 = 0x16161804;
	var SDL_PIXELFORMAT_RGBX8888 = 0x16261804;
	var SDL_PIXELFORMAT_XBGR8888 = 0x16561804;
	var SDL_PIXELFORMAT_BGRX8888 = 0x16661804;
	var SDL_PIXELFORMAT_ARGB8888 = 0x16362004;
	var SDL_PIXELFORMAT_RGBA8888 = 0x16462004;
	var SDL_PIXELFORMAT_ABGR8888 = 0x16762004;
	var SDL_PIXELFORMAT_BGRA8888 = 0x16862004;
	var SDL_PIXELFORMAT_XRGB2101010 = 0x16172004;
	var SDL_PIXELFORMAT_XBGR2101010 = 0x16572004;
	var SDL_PIXELFORMAT_ARGB2101010 = 0x16372004;
	var SDL_PIXELFORMAT_ABGR2101010 = 0x16772004;
	var SDL_PIXELFORMAT_RGB48 = 0x18103006;
	var SDL_PIXELFORMAT_BGR48 = 0x18403006;
	var SDL_PIXELFORMAT_RGBA64 = 0x18204008;
	var SDL_PIXELFORMAT_ARGB64 = 0x18304008;
	var SDL_PIXELFORMAT_BGRA64 = 0x18504008;
	var SDL_PIXELFORMAT_ABGR64 = 0x18604008;
	var SDL_PIXELFORMAT_RGB48_FLOAT = 0x1a103006;
	var SDL_PIXELFORMAT_BGR48_FLOAT = 0x1a403006;
	var SDL_PIXELFORMAT_RGBA64_FLOAT = 0x1a204008;
	var SDL_PIXELFORMAT_ARGB64_FLOAT = 0x1a304008;
	var SDL_PIXELFORMAT_BGRA64_FLOAT = 0x1a504008;
	var SDL_PIXELFORMAT_ABGR64_FLOAT = 0x1a604008;
	var SDL_PIXELFORMAT_RGB96_FLOAT = 0x1b10600c;
	var SDL_PIXELFORMAT_BGR96_FLOAT = 0x1b40600c;
	var SDL_PIXELFORMAT_RGBA128_FLOAT = 0x1b208010;
	var SDL_PIXELFORMAT_ARGB128_FLOAT = 0x1b308010;
	var SDL_PIXELFORMAT_BGRA128_FLOAT = 0x1b508010;
	var SDL_PIXELFORMAT_ABGR128_FLOAT = 0x1b608010;

	/**< Planar mode: Y + V + U  (3 planes) */
	var SDL_PIXELFORMAT_YV12 = 0x32315659;

	/**< Planar mode: Y + U + V  (3 planes) */
	var SDL_PIXELFORMAT_IYUV = 0x56555949;

	/**< Packed mode: Y0+U0+Y1+V0 (1 plane) */
	var SDL_PIXELFORMAT_YUY2 = 0x32595559;

	/**< Packed mode: U0+Y0+V0+Y1 (1 plane) */
	var SDL_PIXELFORMAT_UYVY = 0x59565955;

	/**< Packed mode: Y0+V0+Y1+U0 (1 plane) */
	var SDL_PIXELFORMAT_YVYU = 0x55595659;

	/**< Planar mode: Y + U/V interleaved  (2 planes) */
	var SDL_PIXELFORMAT_NV12 = 0x3231564e;

	/**< Planar mode: Y + V/U interleaved  (2 planes) */
	var SDL_PIXELFORMAT_NV21 = 0x3132564e;

	/**< Planar mode: Y + U/V interleaved  (2 planes) */
	var SDL_PIXELFORMAT_P010 = 0x30313050;

	/**< Android video texture format */
	var SDL_PIXELFORMAT_EXTERNAL_OES = 0x2053454f;

	/**< Motion JPEG */
	var SDL_PIXELFORMAT_MJPG = 0x47504a4d;

	/* Aliases for RGBA byte arrays of color data, for the current platform */
	#if BIG_ENDIAN
	var SDL_PIXELFORMAT_RGBA32 = SDL_PIXELFORMAT_RGBA8888;
	var SDL_PIXELFORMAT_ARGB32 = SDL_PIXELFORMAT_ARGB8888;
	var SDL_PIXELFORMAT_BGRA32 = SDL_PIXELFORMAT_BGRA8888;
	var SDL_PIXELFORMAT_ABGR32 = SDL_PIXELFORMAT_ABGR8888;
	var SDL_PIXELFORMAT_RGBX32 = SDL_PIXELFORMAT_RGBX8888;
	var SDL_PIXELFORMAT_XRGB32 = SDL_PIXELFORMAT_XRGB8888;
	var SDL_PIXELFORMAT_BGRX32 = SDL_PIXELFORMAT_BGRX8888;
	var SDL_PIXELFORMAT_XBGR32 = SDL_PIXELFORMAT_XBGR8888;
	#elseif LITTLE_ENDIAN
	var SDL_PIXELFORMAT_RGBA32 = SDL_PIXELFORMAT_ABGR8888;
	var SDL_PIXELFORMAT_ARGB32 = SDL_PIXELFORMAT_BGRA8888;
	var SDL_PIXELFORMAT_BGRA32 = SDL_PIXELFORMAT_ARGB8888;
	var SDL_PIXELFORMAT_ABGR32 = SDL_PIXELFORMAT_RGBA8888;
	var SDL_PIXELFORMAT_RGBX32 = SDL_PIXELFORMAT_XBGR8888;
	var SDL_PIXELFORMAT_XRGB32 = SDL_PIXELFORMAT_BGRX8888;
	var SDL_PIXELFORMAT_BGRX32 = SDL_PIXELFORMAT_XRGB8888;
	var SDL_PIXELFORMAT_XBGR32 = SDL_PIXELFORMAT_RGBX8888;
	#end
}

/**
 * Details about the format of a pixel.
 */
@:structAccess
@:native("SDL_PixelFormatDetails")
typedef SDL_PixelFormatDetails = {
	format:PixelFormat,
	bits_per_pixel:UInt8,
	bytes_per_pixel:UInt8,
	padding:RawPointer<UInt8>,
	Rmask:UInt32,
	Gmask:UInt32,
	Bmask:UInt32,
	Amask:UInt32,
	Rbits:UInt8,
	Gbits:UInt8,
	Bbits:UInt8,
	Abits:UInt8,
	Rshift:UInt8,
	Gshift:UInt8,
	Bshift:UInt8,
	Ashift:UInt8,
}

/**
 * A set of indexed colors representing a palette.
 */
@:structAccess
@:native("SDL_Palette")
typedef SDL_Palette = {
	/**< number of elements in `colors`. */
	ncolors:Int,

	/**< an array of colors, `ncolors` long. */
	colors:RawPointer<SDL_Color>,

	/**< internal use only, do not touch. */
	version:UInt32,

	/**< internal use only, do not touch. */
	refcount:Int,
}

/**
 * A structure that represents a color as RGBA components.
 *
 * The bits of this structure can be directly reinterpreted as an
 * integer-packed color which uses the SDL_PIXELFORMAT_RGBA32 format
 * (SDL_PIXELFORMAT_ABGR8888 on little-endian systems and
 * SDL_PIXELFORMAT_RGBA8888 on big-endian systems).
 */
@:structAccess
@:native("SDL_Color")
typedef SDL_Color =
{
    r:UInt8,
    g:UInt8,
    b:UInt8,
    a:UInt8,
}
