package sdl;

import cpp.ConstCharStar;

@:keep
@:include("SDL_error_c.h")
extern class Error {
	@:native("SDL_ClearError")
	public static extern function clear():Bool;

	@:native("SDL_OutOfMemory")
	public static extern function outOfMemory():Bool;

	public static extern inline function get():String {
		#if cpp
		var pointer = sdl_getError();
		return pointer.toString();
		#end
	}

	public static extern inline function set(fmt:String):Bool {
		var ptr = ConstCharStar.fromString(fmt);
		return sdl_setError(ptr);
	}

	@:native("SDL_SetErrorV")
	public static extern inline function setV(fmt:String, ap:cpp.RawConstPointer<cpp.Void>):Bool {
		var ptr = ConstCharStar.fromString(fmt);
		return sdl_setErrorV(ptr, ap);
	}

	@:native("SDL_GetError")
	private static extern function sdl_getError():ConstCharStar;

	@:native("SDL_SetError")
	private static extern function sdl_setError(fmt:ConstCharStar):Bool;

	@:native("SDL_SetErrorV")
	private static extern function sdl_setErrorV(fmt:ConstCharStar, ap:cpp.RawConstPointer<cpp.Void>):Bool;
}
