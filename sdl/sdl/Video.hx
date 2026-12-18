package sdl;

#if Vulkan
import vulkan.VkTypes;
import vulkan.VkStructs;
#end

//OpenGL imports

import cpp.Char;
import cpp.RawPointer;
import cpp.RawConstPointer;
import cpp.UInt32;
import sdl.SdlDefines;
import sdl.Window;

@:include("video/SDL_sysvideo.h")
extern class Video {
    #if OpenGL
	@:native("SDL_GL_LoadLibrary")
	public static extern function SDL_GL_LoadLibrary(path:RawConstPointer<cpp.Char>):Bool;

	@:native("SDL_GL_GetProcAddress")
	public static extern function SDL_GL_GetProcAddress(proc:RawConstPointer<cpp.Char>):SDL_FunctionPointer;

	@:native("DL_EGL_GetProcAddress")
	public static extern function DL_EGL_GetProcAddress(proc:RawConstPointer<cpp.Char>):SDL_FunctionPointer;

	@:native("SDL_GL_UnloadLibrary")
	public static extern function SDL_GL_UnloadLibrary():Void;

	@:native("SDL_GL_ExtensionSupported")
	public static extern function SDL_GL_ExtensionSupported(extension:RawConstPointer<cpp:Char>):Bool;

	@:native("SDL_GL_DeduceMaxSupportedESProfile")
	public static extern function SDL_GL_DeduceMaxSupportedESProfile(major:RawPointer<Int>, minor:RawPointer<Int>):Void;

	@:native("SDL_EGL_SetAttributeCallbacks")
	public static extern function SDL_EGL_SetAttributeCallbacks(platformAttribCallback:SDL_EGLAttribArrayCallback,
		surfaceAttribCallback:SDL_EGLIntArrayCallback, contextAttribCallback:SDL_EGLIntArrayCallback, userdata:RawPointer<cpp.Void>):Void;

	@:native("SDL_GL_ResetAttributes")
	public static extern function SDL_GL_ResetAttributes():Void;

	@:native("SDL_GL_SetAttribute")
	public static extern function SDL_GL_SetAttribute(attr:SDL_GLAttr, value:Int):Bool;

	@:native("SDL_GL_GetAttribute")
	public static extern function SDL_GL_GetAttribute(attr:SDL_GLAttr, value:RawPointer<Int>):Bool;

	@:native("SDL_GL_CreateContext")
	public static extern function SDL_GL_CreateContext(window:RawPointer<SDL_Window>):SDL_GLContext;

	@:native("SDL_GL_MakeCurrent")
	public static extern function SDL_GL_MakeCurrent(window:RawPointer<SDL_Window>, context:SDL_GLContext):Bool;

	@:native("SDL_GL_GetCurrentContext")
	public static extern function SDL_GL_GetCurrentContext():SDL_GLContext;

	@:native("SDL_EGL_GetCurrentDisplay")
	public static extern function SDL_EGL_GetCurrentDisplay():SDL_EGLDisplay;

	@:native("SDL_EGL_GetCurrentConfig")
	public static extern function SDL_EGL_GetCurrentConfig():SDL_EGLConfig;

	@:native("SDL_EGL_GetWindowSurface")
	public static extern function SDL_EGL_GetWindowSurface(window:RawPointer<SDL_Window>):SDL_EGLConfig;

	@:native("SDL_GL_SetSwapInterval")
	public static extern function SDL_GL_SetSwapInterval(interval:Int):Bool;

	@:native("SDL_GL_GetSwapInterval")
	public static extern function SDL_GL_GetSwapInterval(interval:RawPointer<Int>):Bool;

	@:native("SDL_GL_SwapWindow")
	public static extern function SDL_GL_SwapWindow(window:RawPointer<SDL_Window>):Bool;

	@:native("SDL_GL_DestroyContext")
	public static extern function SDL_GL_DestroyContext(context:SDL_GLContext):Bool;
    #end

    #if Vulkan
	@:native("SDL_Vulkan_LoadLibrary")
	public static extern function SDL_Vulkan_LoadLibrary(path:RawConstPointer<cpp.Char>):Bool;

	@:native("SDL_Vulkan_GetVkGetInstanceProcAddr")
	public static extern function SDL_Vulkan_GetVkGetInstanceProcAddr():SDL_FunctionPointer;

	@:native("SDL_Vulkan_UnloadLibrary")
	public static extern function SDL_Vulkan_UnloadLibrary():Void;

	@:native("SDL_Vulkan_GetInstanceExtensions")
	public static extern function SDL_Vulkan_GetInstanceExtensions(count:RawPointer<UInt32>):RawConstPointer<RawConstPointer<cpp.Char>>;

	@:native("SDL_Vulkan_CreateSurface")
	public static extern function SDL_Vulkan_CreateSurface(window:RawPointer<SDL_Window>, instance:VkInstance,
		allocator:RawConstPointer<VkAllocationCallbacks>, surface:VkSurfaceKHR):Bool;

	@:native("SDL_Vulkan_DestroySurface")
	public static extern function SDL_Vulkan_DestroySurface(instance:VkInstance, surface:VkSurfaceKHR, allocator:RawConstPointer<VkAllocationCallbacks>):Void;

	@:native("SDL_Vulkan_GetPresentationSupport")
	public static extern function SDL_Vulkan_GetPresentationSupport(instance:VkInstance, physicalDevice:VkPhysicalDevice, queueFamilyIndex:UInt32):Bool;
    #end
}

typedef EGLSurface = RawPointer<cpp.Void>;
typedef EGLNativeWindowType = RawPointer<cpp.Void>;
