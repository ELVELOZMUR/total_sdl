package;

import geom.Point.SDL_Point;
import cpp.ConstStar;
import Surface.SDL_Surface;
import Color.PixelFormat;
import geom.Rect.SDL_Rect;
import cpp.Float32;
import cpp.UInt32;
import cpp.UInt64;
import cpp.Char;
import cpp.NativeString;
import cpp.RawPointer;
import cpp.UInt8;
import cpp.RawConstPointer;

// it causes fails at compilation

@:unreflective
class Window {
	/**
	 * An opaque handle to a window. Don't mess with it and only use the functions
	 */
	var handle(default, null):Window_handle;

	var x(default, set):Int;

	var y(default, set):Int;

	var width(default, set):Int;

	var height(default, set):Int;

	var minWidth(default, set):Int;

	var minHeight(default, set):Int;

	var maxWidth(default, set):Int;

	var maxHeight(default, set):Int;

	var alwaysOnTop(default, set):Bool;

	var mode(default, set):WindowMode;

	var resizable(default, set):Bool;

	private function new() {}

	public static inline function createWindow(title:String, width:Int, height:Int, flags:SDL_WindowFlags):Window {
		var ptr = NativeString.raw(title);
		var winHandle = WindowImpl.crtWin(ptr, width, height, flags);
		var window = new Window();
		window.handle = winHandle[0];
		return window;
	}

	public inline function setPosition(x:Int, y:Int):Bool {
		@:bypassAccessor
		this.x = x;
		@:bypassAccessor
		this.y = y;
		return WindowImpl.setPos(RawPointer.addressOf(handle), x, y);
	}

	public inline function setSize(width:Int, height:Int) {
		@:bypassAccessor
		this.width = width;
		@:bypassAccessor
		this.height = height;
		return WindowImpl.setSize(RawPointer.addressOf(handle), width, height);
	}

	public inline function setMinimumSize(width:Int, height:Int) {
		@:bypassAccessor
		minWidth = width;
		@:bypassAccessor
		minHeight = height;
		return WindowImpl.setMinSize(RawPointer.addressOf(handle), width, height);
	}

	public inline function setMaximumSize(width:Int, height:Int) {
		@:bypassAccessor
		maxWidth = width;
		@:bypassAccessor
		maxHeight = height;
		return WindowImpl.setMaxSize(RawPointer.addressOf(handle), width, height);
	}

	public inline function show():Bool {
		return WindowImpl.show(RawPointer.addressOf(handle));
	}

	public inline function hide():Bool {
		return WindowImpl.hide(RawPointer.addressOf(handle));
	}

	public inline function raise():Bool {
		return WindowImpl.raise(RawPointer.addressOf(handle));
	}

	public inline function maximize():Bool {
		return WindowImpl.maximize(RawPointer.addressOf(handle));
	}

	public inline function minimize():Bool {
		return WindowImpl.minimize(RawPointer.addressOf(handle));
	}

	public inline function restore():Bool {
		return WindowImpl.restore(RawPointer.addressOf(handle));
	}

	private inline function set_x(v:Int) {
		WindowImpl.setPos(RawPointer.addressOf(handle), v, y);
		x = v;
		return v;
	}

	private inline function set_y(v:Int) {
		WindowImpl.setPos(RawPointer.addressOf(handle), x, v);
		y = v;
		return v;
	}

	private inline function set_width(v:Int) {
		WindowImpl.setSize(RawPointer.addressOf(handle), v, height);
		width = v;
		return v;
	}

	private inline function set_height(v:Int) {
		WindowImpl.setSize(RawPointer.addressOf(handle), width, v);
		height = v;
		return v;
	}

	private inline function set_minWidth(v:Int) {
		WindowImpl.setMinSize(RawPointer.addressOf(handle), v, minHeight);
		minWidth = v;
		return v;
	}

	private inline function set_minHeight(v:Int) {
		WindowImpl.setMinSize(RawPointer.addressOf(handle), minWidth, v);
		minHeight = v;
		return v;
	}

	private inline function set_maxWidth(v:Int) {
		WindowImpl.setMaxSize(RawPointer.addressOf(handle), v, maxHeight);
		maxWidth = v;
		return v;
	}

	private inline function set_maxHeight(v:Int) {
		WindowImpl.setMaxSize(RawPointer.addressOf(handle), maxWidth, v);
		maxHeight = v;
		return v;
	}

	private inline function set_alwaysOnTop(v:Bool) {
		alwaysOnTop = v;
		WindowImpl.setTop(RawPointer.addressOf(handle), v);
		return v;
	}

	private inline function set_mode(v:WindowMode) {
		switch (v) {
			case NORMAL:
				WindowImpl.setBorderless(RawPointer.addressOf(handle), false);
				WindowImpl.setFull(RawPointer.addressOf(handle), false);
			case BORDERLESS:
				WindowImpl.setBorderless(RawPointer.addressOf(handle), true);
			case FULLSCREEN:
				WindowImpl.setFull(RawPointer.addressOf(handle), true);
		}
		return v;
	}

	private inline function set_resizable(v:Bool) {
		resizable = v;
		WindowImpl.setResize(RawPointer.addressOf(handle), v);
		return v;
	}
}

/**
 * Helper class to have the externs functions standalone and the implementations separated and make it easy to use a window.
 */
@:include("video/SDL_sysvideo.h")
extern class WindowImpl {
	@:native("SDL_CreateWindow")
	public static extern function crtWin(title:RawConstPointer<Char>, width:Int, height:Int, flags:SDL_WindowFlags):RawPointer<Window_handle>;

	@:native("SDL_GetWindowParent")
	public static extern function getWindowParent(window:RawPointer<Window_handle>):RawPointer<Window_handle>;

	@:native("SDL_GetWindowProperties")
	public static extern function getWindowProperties(window:RawPointer<Window_handle>):UInt32;

	@:native("SDL_GetWindowFlags")
	public static extern function getWindowFlags(window:RawPointer<Window_handle>):SDL_WindowFlags;

	@:native("SDL_SetWindowTitle")
	public static extern function setWindowTitle(window:RawPointer<Window_handle>, title:RawConstPointer<Char>):Bool;

	@:native("SDL_GetWindowTitle")
	public static extern function getWindowTitle(window:RawPointer<Window_handle>):RawConstPointer<Char>;

	@:native("SDL_SetWindowIcon")
	public static extern function setWindowIcon(window:RawPointer<Window_handle>, icon:RawPointer<SDL_Surface>):Bool;

	@:native("SDL_SetWindowPosition")
	public static extern function setPos(window:RawPointer<Window_handle>, x:Int, y:Int):Bool;

	// mapped but not used
	@:native("SDL_GetWindowPosition")
	public static extern function getPos(window:RawPointer<Window_handle>, x:RawPointer<Int>, y:RawPointer<Int>):Bool;

	// mapped but not used
	@:native("SDL_GetWindowID")
	public static extern function getId(window:RawPointer<Window_handle>):UInt32;

	// mapped but not used
	@:native("SDL_GetWindowFromID")
	public static extern function getWindowFromId(id:UInt32):RawPointer<Window_handle>;

	@:native("SDL_SetWindowAlwaysOnTop")
	public static extern function setTop(window:RawPointer<Window_handle>, onTop:Bool):Bool;

	@:native("SDL_SetWindowBordered")
	public static extern function setBorderless(window:RawPointer<Window_handle>, borderless:Bool):Bool;

	@:native("SDL_SetWindowFullscreen")
	public static extern function setFull(window:RawPointer<Window_handle>, full:Bool):Bool;

	@:native("SDL_SetWindowResizable")
	public static extern function setResize(window:RawPointer<Window_handle>, resizable:Bool):Bool;

	@:native("SDL_SetWindowSize")
	public static extern function setSize(window:RawPointer<Window_handle>, width:Int, height:Int):Bool;

	// mapped but not used
	@:native("SDL_GetWindowSize")
	public static extern function getSize(window:RawPointer<Window_handle>, width:RawPointer<Int>, height:RawPointer<Int>):Bool;

	// mapped but not used
	@:native("SDL_SetWindowAspectRatio")
	public static extern function setAspectRatio(window:RawPointer<Window_handle>, minAspect:Float32, maxAspect:Float32):Bool;

	// mapped but not used
	@:native("SDL_GetWindowAspectRatio")
	public static extern function getAspectRatio(window:RawPointer<Window_handle>, minAspect:RawPointer<Float32>, maxAspect:RawPointer<Float32>):Bool;

	// mapped but not used
	@:native("SDL_GetWindowBordersSize")
	public static extern function getBorderSize(window:RawPointer<Window_handle>, top:RawPointer<Int>, left:RawPointer<Int>, bottom:RawPointer<Int>,
		right:RawPointer<Int>):Bool;

	// mapped but not used
	@:native("SDL_GetWindowSizeInPixels")
	public static extern function getSizePixels(window:RawPointer<Window_handle>, width:RawPointer<Int>, height:RawPointer<Int>):Bool;

	@:native("SDL_SetWindowMinimumSize")
	public static extern function setMinSize(window:RawPointer<Window_handle>, width:Int, height:Int):Bool;

	// mapped but not used
	@:native("SDL_GetWindowMinimumSize")
	public static extern function getMinSize(window:RawPointer<Window_handle>, minWidth:RawPointer<Int>, minHeight:RawPointer<Int>):Bool;

	@:native("SDL_SetWindowMaximumSize")
	public static extern function setMaxSize(window:RawPointer<Window_handle>, width:Int, height:Int):Bool;

	// mapped but not used
	@:native("SDL_GetWindowMaximumSize")
	public static extern function getMaxSize(window:RawPointer<Window_handle>, minWidth:RawPointer<Int>, minHeight:RawPointer<Int>):Bool;

	@:native("SDL_ShowWindow")
	public static extern function show(window:RawPointer<Window_handle>):Bool;

	@:native("SDL_HideWindow")
	public static extern function hide(window:RawPointer<Window_handle>):Bool;

	@:native("SDL_RaiseWindow")
	public static extern function raise(window:RawPointer<Window_handle>):Bool;

	@:native("SDL_MaximizeWindow")
	public static extern function maximize(window:RawPointer<Window_handle>):Bool;

	@:native("SDL_MinimizeWindow")
	public static extern function minimize(window:RawPointer<Window_handle>):Bool;

	@:native("SDL_RestoreWindow")
	public static extern function restore(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_SyncWindow")
	public static extern function sync(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_SetWindowOpacity")
	public static extern function setWindowOpacity(window:RawPointer<Window_handle>, opacity:Float32):Bool;

	// mapped but not used
	@:native("SDL_GetWindowOpacity")
	public static extern function getWindowOpacity(window:RawPointer<Window_handle>):Float32;

	// mapped but not used
	@:native("SDL_SetWindowParent")
	public static extern function setWindowParent(window:RawPointer<Window_handle>, parent:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_SetWindowModal")
	public static extern function setWindowModal(window:RawPointer<Window_handle>, modal:Bool):Bool;

	// mapped but not used
	@:native("SDL_SetWindowKeyboardGrab")
	public static extern function setWindowKeyboardGrab(window:RawPointer<Window_handle>, grabbed:Bool):Bool;

	// mapped but not used
	@:native("SDL_GetWindowKeyboardGrab")
	public static extern function getWindowKeyboardGrab(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_SetWindowMouseGrab")
	public static extern function setWindowMouseGrab(window:RawPointer<Window_handle>, grabbed:Bool):Bool;

	// mapped but not used
	@:native("SDL_GetWindowMouseGrab")
	public static extern function getWindowMouseGrab(window:RawPointer<Window_handle>):Bool;

	#if emscripten
	// mapped but not used
	@:native("SDL_SetWindowFillDocument")
	public static extern function setWindowFillDocument(window:RawPointer<Window_handle>, fill:Bool):Bool;
	#end

	// mapped but not used
	@:native("SDL_SetWindowRelativeMouseMode")
	public static extern function setWindowRelativeMouseMode(window:RawPointer<Window_handle>, enabled:Bool):Bool;

	// mapped but not used
	@:native("SDL_GetWindowRelativeMouseMode")
	public static extern function getWindowRelativeMouseMode(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_FlashWindow")
	public static extern function flashWindow(window:RawPointer<Window_handle>, operation:FlashOperation):Bool;

	// mapped but not used
	@:native("SDL_SetWindowProgressState")
	public static extern function setWindowProgressState(window:RawPointer<Window_handle>, state:SDL_ProgressState):Bool;

	// mapped but not used
	@:native("SDL_GetWindowProgressState")
	public static extern function getWindowProgressState(window:RawPointer<Window_handle>):SDL_ProgressState;

	// mapped but not used
	@:native("SDL_SetWindowProgressValue")
	public static extern function setWindowProgressValue(window:RawPointer<Window_handle>, value:Float32):Bool;

	// mapped but not used
	@:native("SDL_GetWindowProgressValue")
	public static extern function getWindowProgressValue(window:RawPointer<Window_handle>):Float32;

	// mapped but not used
	@:native("SDL_GetWindowSafeArea")
	public static extern function getWindowSafeArea(window:RawPointer<Window_handle>, rect:RawPointer<SDL_Rect>):Bool;

	// mapped but not used
	@:native("SDL_GetWindowMouseRect")
	public static extern function getWindowMouseRect(window:RawPointer<Window_handle>):RawPointer<SDL_Rect>;

	// mapped but not used
	@:native("SDL_SetWindowMouseRect")
	public static extern function setWindowMouseRect(window:RawPointer<Window_handle>, rect:RawConstPointer<SDL_Rect>):Bool;

	// mapped but not used
	@:native("SDL_GetGrabbedWindow")
	public static extern function getGrabbedWindow():RawPointer<Window_handle>;

	// mapped but not used
	@:native("SDL_SetWindowFocusable")
	public static extern function setWindowFocusable(window:RawPointer<Window_handle>, focusable:Bool):Bool;

	// mapped but not used
	@:native("SDL_DestroyWindowSurface")
	public static extern function destroyWindowSurface(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_WindowHasSurface")
	public static extern function windowHasSurface(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_GetWindowSurface")
	public static extern function getWindowSurface(window:RawPointer<Window_handle>):RawPointer<SDL_Surface>;

	// mapped but not used
	@:native("SDL_SetWindowSurfaceVSync")
	public static extern function setWindowSurfaceVSync(window:RawPointer<Window_handle>, vsync:Int):Bool;

	// mapped but not used
	@:native("SDL_GetWindowSurfaceVSync")
	public static extern function getWindowSurfaceVSync(window:RawPointer<Window_handle>, vsync:RawPointer<Int>):Bool;

	// mapped but not used
	@:native("SDL_UpdateWindowSurface")
	public static extern function updateWindowSurface(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_UpdateWindowSurfaceRects")
	public static extern function updateWindowSurfaceRects(window:RawPointer<Window_handle>, rects:RawConstPointer<SDL_Rect>, numrects:Int):Bool;

	// mapped but not used
	@:native("SDL_ScreenSaverEnabled")
	public static extern function screenSaverEnabled():Bool;

	// mapped but not used
	@:native("SDL_EnableScreenSaver")
	public static extern function enableScreenSaver():Bool;

	// mapped but not used
	@:native("SDL_DisableScreenSaver")
	public static extern function disableScreenSaver():Bool;

	// mapped but not used
	@:native("SDL_DestroyWindow")
	public static extern function destroyWindow(window:RawPointer<Window_handle>):Void;

	// mapped but not used
	@:native("SDL_RemoveWindowRenderer")
	public static extern function removeWindowRenderer(window:RawPointer<Window_handle>, renderer:RawPointer<SDL_Renderer>):Void;

	// mapped but not used
	@:native("SDL_AddWindowRenderer")
	public static extern function addWindowRenderer(window:RawPointer<Window_handle>, renderer:RawPointer<SDL_Renderer>):Bool;

	// mapped but not used
	@:native("SDL_GetToplevelForKeyboardFocus")
	public static extern function getToplevelForKeyboardFocus():RawPointer<Window_handle>;

	// mapped but not used
	@:native("SDL_ShouldMinimizeOnFocusLoss")
	public static extern function shouldMinimizeOnFocusLoss(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_UpdateWindowGrab")
	public static extern function updateWindowGrab(window:RawPointer<Window_handle>):Void;

	// mapped but not used
	@:native("SDL_ShouldFocusPopup")
	public static extern function shouldFocusPopup(window:RawPointer<Window_handle>):Bool;

	// mapped but not used
	@:native("SDL_ShouldRelinquishPopupFocus")
	public static extern function shouldRelinquishPopupFocus(window:RawPointer<Window_handle>, new_focus:RawPointer<RawPointer<Window_handle>>):Bool;

	// mapped but not used
	@:native("SDL_CreateWindowFramebuffer")
	public static extern function createWindowFrameBuffer(window:RawPointer<Window_handle>):RawPointer<SDL_Surface>;

	// mapped but not used
	@:native("SDL_HasWindows")
	public static extern function hasWindows():Bool;

	// mapped but not used
	@:native("SDL_ReconfigureWindow")
	public static extern function reconfigureWindow(window:RawPointer<Window_handle>, flags:SDL_WindowFlags):Bool;

	// mapped but not used
	@:native("SDL_RecreateWindow")
	public static extern function recreateWindow(window:RawPointer<Window_handle>, flags:SDL_WindowFlags):Bool;

	// mapped but not used
	@:native("SDL_CreatePopupWindow")
	public static extern function createPopUpWindow(parent:RawPointer<Window_handle>, offsetX:Int, offsetY:Int, width:Int, height:Int, flags:SDL_WindowFlags):RawPointer<Window_handle>;

	@:native("SDL_ToggleDragAndDropSupport")
	public static extern function toggleDragAndDrop():Void;

	@:native("IsAcceptingDragAndDrop")
	public static extern function isAcceptingDragAndDrop():Bool;

	@:native("SDL_VideoQuit")
	public static extern function quitVideo():Void;

	@:native("ApplyWindowFlags")
	public static extern function applyFlags(window:RawPointer<Window_handle>, flags:SDL_WindowFlags):Void;

	@:native("SDL_GetWindows")
	public static extern function getWindows(count:RawPointer<Int>):RawPointer<RawPointer<Window_handle>>;

	//unmapped
	//SDL_GetWindowFlagProperties
}

typedef SDL_Renderer = cpp.Void;

@:structAccess
@:include("video/SDL_sysvideo.h")
@:native("SDL_Window")
extern class Window_handle {
	var id:UInt32;
	var title:RawPointer<Char>;
	var icon:RawPointer<SDL_Surface>;
	var x:Int;
	var y:Int;
	var w:Int;
	var h:Int;
	var min_w:Int;
	var min_h:Int;
	var max_w:Int;
	var max_h:Int;
	var min_aspect:Float32;
	var max_aspect:Float32;
	var last_pixel_w:Int;
	var last_pixel_h:Int;
	var flags:SDL_WindowFlags;
	var pending_flags:SDL_WindowFlags;
	var display_scale:Float32;
	var external_graphics_context:Bool;
	var fullscreen_exclusive:Bool; // The window is currently fullscreen exclusive
	var last_fullscreen_exclusive_display:UInt32; // The last fullscreen_exclusive display
	var displayID:UInt32;
	var pending_displayID:UInt32;
	/* Stored position and size for the window in the non-fullscreen state;
	 * including when the window is maximized or tiled.
	 *
	 * This is the size and position to which the window should return when
	 * leaving the fullscreen state.
	 */
	var windowed:SDL_Rect;
	/* Stored position and size for the window in the base 'floating' state;
		var * when not fullscreen; nor in a state such as maximized or tiled.
		*
		* This is the size and position to which the window should return when
		* it's maximized and SDL_RestoreWindow() is called.
	 */
	var floating:SDL_Rect;
	// The last client requested size and position for the window.
	var pending:SDL_Rect;
	/* Toggle for drivers to indicate that the current window state is tiled;
	 * and sizes set non-programmatically shouldn't be cached.
	 */
	var tiled:Bool;
	// Whether or not the initial position was defined
	var undefined_x:Bool;
	var undefined_y:Bool;
	var requested_fullscreen_mode:SDL_DisplayMode;
	var current_fullscreen_mode:SDL_DisplayMode;
	var HDR:SDL_HDROutputProperties;
	var opacity:Float32;
	var surface:RawPointer<SDL_Surface>;
	var surface_valid:Bool;
	var is_hiding:Bool;
	var restore_on_show:Bool; // Child was hidden recursively by the parent; restore when shown.
	var last_position_pending:Bool; // This should NOT be cleared by the backend; as it is used for fullscreen positioning.
	var last_size_pending:Bool; // This should be cleared by the backend if the new size cannot be applied.
	var update_fullscreen_on_display_changed:Bool;
	var constrain_popup:Bool;
	var is_destroying:Bool;
	var is_dropping:Bool; // drag/drop in progress; expecting SDL_SendDropComplete().
	var safe_inset_left:Int;
	var safe_inset_right:Int;
	var safe_inset_top:Int;
	var safe_inset_bottom:Int;
	var safe_rect:SDL_Rect;
	var text_input_props:UInt32;
	var text_input_active:Bool;
	var text_input_rect:SDL_Rect;
	var text_input_cursor:Int;
	var mouse_rect:SDL_Rect;
	var hit_test:SDL_HitTest;
	var hit_test_data:RawPointer<cpp.Void>;
	var progress_state:SDL_ProgressState;
	var progress_value:Float32;
	var props:UInt32;
	var num_renderers:Int;
	var renderers:RawPointer<RawPointer<SDL_Renderer>>;
	var internal:RawPointer<SDL_WindowData>;
	// If a toplevel window holds the current keyboard focus for grabbing popups.
	var keyboard_focus:RawPointer<Window_handle>;
	var prev:RawPointer<Window_handle>;
	var next:RawPointer<Window_handle>;
	var parent:RawPointer<Window_handle>;
	var first_child:RawPointer<Window_handle>;
	var prev_sibling:RawPointer<Window_handle>;
	var next_sibling:RawPointer<Window_handle>;
}

@:structAccess
@:native("SDL_HDROutputProperties")
extern class SDL_HDROutputProperties {
	var SDR_white_level:Float32;
	var HDR_headroom:Float32;
}

/**
 * The structure that defines a display mode.
 */
@:structAccess
@:native("SDL_DisplayMode")
extern class SDL_DisplayMode {
	/**< the display this mode is associated with */
	var displayID:UInt32;

	/**< pixel format */
	var format:PixelFormat;

	/**< width */
	var w:Int;

	/**< height */
	var h:Int;

	/**< scale converting size to pixels (e.g. a 1920x1080 mode with 2.0 scale would have 3840x2160 pixels) */
	var pixel_density:Float32;

	/**< refresh rate (or 0.0f for unspecified) */
	var refresh_rate:Float32;

	/**< precise refresh rate numerator (or 0 for unspecified) */
	var refresh_rate_numerator:Int;

	/**< precise refresh rate denominator */
	var refresh_rate_denominator:Int;

	/**< Private */
	var internal:RawPointer<SDL_DisplayModeData>;
}

/**
 * I think this is target dependent so i'll simply mark it as dynamic for this side
 */
typedef SDL_DisplayModeData = cpp.Void;

enum abstract SDL_WindowFlags(UInt64) from UInt64 to UInt64 {
	/**< window is in fullscreen mode */
	var SDL_WINDOW_FULLSCREEN = 1;

	/**< window usable with OpenGL context */
	var SDL_WINDOW_OPENGL = 2;

	/**< window is occluded */
	var SDL_WINDOW_OCCLUDED = 4;

	/**< window is neither mapped onto the desktop nor shown in the taskbar/dock/window list; SDL_ShowWindow() is required for it to become visible */
	var SDL_WINDOW_HIDDEN = 8;

	/**< no window decoration */
	var SDL_WINDOW_BORDERLESS = 16;

	/**< window can be resized */
	var SDL_WINDOW_RESIZABLE = 32;

	/**< window is minimized */
	var SDL_WINDOW_MINIMIZED = 64;

	/**< window is maximized */
	var SDL_WINDOW_MAXIMIZED = 128;

	/**< window has grabbed mouse input */
	var SDL_WINDOW_MOUSE_GRABBED = 256;

	/**< window has input focus */
	var SDL_WINDOW_INPUT_FOCUS = 512;

	/**< window has mouse focus */
	var SDL_WINDOW_MOUSE_FOCUS = 1024;

	/**< window not created by SDL */
	var SDL_WINDOW_EXTERNAL = 2048;

	/**< window is modal */
	var SDL_WINDOW_MODAL = 4096;

	/**< window uses high pixel density back buffer if possible */
	var SDL_WINDOW_HIGH_PIXEL_DENSITY = 8192;

	/**< window has mouse captured (unrelated to MOUSE_GRABBED) */
	var SDL_WINDOW_MOUSE_CAPTURE = 16384;

	/**< window has relative mode enabled */
	var SDL_WINDOW_MOUSE_RELATIVE_MODE = 32768;

	/**< window should always be above others */
	var SDL_WINDOW_ALWAYS_ON_TOP = 65536;

	/**< window should be treated as a utility window, not showing in the task bar and window list */
	var SDL_WINDOW_UTILITY = 131072;

	/**< window should be treated as a tooltip and does not get mouse or keyboard focus, requires a parent window */
	var SDL_WINDOW_TOOLTIP = 262144;

	/**< window should be treated as a popup menu, requires a parent window */
	var SDL_WINDOW_POPUP_MENU = 524288;

	/**< window has grabbed keyboard input */
	var SDL_WINDOW_KEYBOARD_GRABBED = 1048576;

	/**< window is in fill-document mode (Emscripten only), since SDL 3.4.0 */
	var SDL_WINDOW_FILL_DOCUMENT = 2097152;

	/**< window usable for Vulkan surface */
	var SDL_WINDOW_VULKAN = 268435456;

	/**< window usable for Metal view */
	var SDL_WINDOW_METAL = 536870912;

	/**< window with transparent buffer */
	var SDL_WINDOW_TRANSPARENT = 1073741824;

	/**< window should not be focusable */
	var SDL_WINDOW_NOT_FOCUSABLE = 1 << 31;

	@:op(a | b)
	public static inline function or(a:SDL_WindowFlags, b:SDL_WindowFlags) {
		return untyped __cpp__("{0} | {1}", a, b);
	}
}

/**
 * Window progress state
 *
 */
enum abstract SDL_ProgressState(Int) from Int to Int {
	/**< An invalid progress state indicating an error; check SDL_GetError() */
	var SDL_PROGRESS_STATE_INVALID = -1;

	/**< No progress bar is shown */
	var SDL_PROGRESS_STATE_NONE = 0;

	/**< The progress bar is shown in a indeterminate state */
	var SDL_PROGRESS_STATE_INDETERMINATE = 1;

	/**< The progress bar is shown in a normal state */
	var SDL_PROGRESS_STATE_NORMAL = 2;

	/**< The progress bar is shown in a paused state */
	var SDL_PROGRESS_STATE_PAUSED = 3;

	/**< The progress bar is shown in a state indicating the application had an error */
	var SDL_PROGRESS_STATE_ERROR = 4;
}

typedef SDL_HitTestResult = Int;
typedef SDL_HitTest = cpp.Callable<RawPointer<Window_handle>->ConstStar<SDL_Point>->RawPointer<cpp.Void>->SDL_HitTestResult>;
typedef EGLNativeWindowType = RawPointer<cpp.Void>;
typedef EGLSurface = RawPointer<cpp.Void>;

@:structAccess
@:native("SDL_WindowData")
extern class SDL_WindowData {
	var native_window:EGLNativeWindowType;
	var egl_surface:EGLSurface;
}

enum abstract WindowMode(UInt8) from Int to Int {
	var NORMAL = 0;
	var BORDERLESS = 1;
	var FULLSCREEN = 2;
}

enum abstract FlashOperation(Int) from Int to Int {
	var FLASH_CANCEL = 0;
	var FLASH_BRIEFLY = 1;
	var FLASH_UNTIL_FOCUSED = 2;
}
