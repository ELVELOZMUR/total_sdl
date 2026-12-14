package sdl.events;

import cpp.Int16;
import cpp.UInt16;
import cpp.UInt8;
import cpp.Float32;
import cpp.RawPointer;
import cpp.UInt32;

@:include("events/SDL_events_c.h")
extern class Events {
	@:native("SDL_InitEvents")
	public static extern function initEvents():Bool;

	@:native("SDL_QuitEvents")
	public static extern function quitEvents():Void;

	@:native("SDL_RegisterEvents")
	public static extern function registerEvent(numEvents:Int):UInt32;

	@:native("SDL_EventEnabled")
	public static extern function eventEnabled(type:UInt32):Bool;

	@:native("SDL_SetEventEnabled")
	public static extern function setEventEnabled(type:UInt32, enabled:Bool):Void;

	@:native("SDL_PushEvent")
	public static extern  function pushEvent(event:RawPointer<SDL_Event>):Bool;

	@:native("SDL_PollEvent")
	public static extern function pollEvent(event:RawPointer<SDL_Event>):Bool;

	@:native("SDL_WaitEvent")
	public static extern function waitEvent(event:RawPointer<SDL_Event>):Bool;

	// I don't see the use of these for games but they are there to remember
	// SDL_FilterEvents
	// SDL_RemoveEventWatch
	// SDL_AddEventWatch
	// SDL_GetEventFilter
	// SDL_SetEventFilter
	// Needs more functions
}

/**
 * Event type enumeration covering application, display, window, keyboard, mouse, joystick, gamepad, audio, and other events.
 */
enum abstract SDL_EventType(UInt) from UInt to UInt {
	var SDL_EVENT_FIRST = 0;

	/* Application events */
	var SDL_EVENT_QUIT = 0x100;
	var SDL_EVENT_TERMINATING = 0x101;
	var SDL_EVENT_LOW_MEMORY = 0x102;
	var SDL_EVENT_WILL_ENTER_BACKGROUND = 0x103;
	var SDL_EVENT_DID_ENTER_BACKGROUND = 0x104;
	var SDL_EVENT_WILL_ENTER_FOREGROUND = 0x105;
	var SDL_EVENT_DID_ENTER_FOREGROUND = 0x106;
	var SDL_EVENT_LOCALE_CHANGED = 0x107;
	var SDL_EVENT_SYSTEM_THEME_CHANGED = 0x108;

	/* Display events */
	var SDL_EVENT_DISPLAY_ORIENTATION = 0x151;
	var SDL_EVENT_DISPLAY_ADDED = 0x152;
	var SDL_EVENT_DISPLAY_REMOVED = 0x153;
	var SDL_EVENT_DISPLAY_MOVED = 0x154;
	var SDL_EVENT_DISPLAY_DESKTOP_MODE_CHANGED = 0x155;
	var SDL_EVENT_DISPLAY_CURRENT_MODE_CHANGED = 0x156;
	var SDL_EVENT_DISPLAY_CONTENT_SCALE_CHANGED = 0x157;
	var SDL_EVENT_DISPLAY_USABLE_BOUNDS_CHANGED = 0x158;
	var SDL_EVENT_DISPLAY_FIRST = 0x151;
	var SDL_EVENT_DISPLAY_LAST = 0x158;

	/* Window events */
	var SDL_EVENT_WINDOW_SHOWN = 0x202;
	var SDL_EVENT_WINDOW_HIDDEN = 0x203;
	var SDL_EVENT_WINDOW_EXPOSED = 0x204;
	var SDL_EVENT_WINDOW_MOVED = 0x205;
	var SDL_EVENT_WINDOW_RESIZED = 0x206;
	var SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED = 0x207;
	var SDL_EVENT_WINDOW_METAL_VIEW_RESIZED = 0x208;
	var SDL_EVENT_WINDOW_MINIMIZED = 0x209;
	var SDL_EVENT_WINDOW_MAXIMIZED = 0x20A;
	var SDL_EVENT_WINDOW_RESTORED = 0x20B;
	var SDL_EVENT_WINDOW_MOUSE_ENTER = 0x20C;
	var SDL_EVENT_WINDOW_MOUSE_LEAVE = 0x20D;
	var SDL_EVENT_WINDOW_FOCUS_GAINED = 0x20E;
	var SDL_EVENT_WINDOW_FOCUS_LOST = 0x20F;
	var SDL_EVENT_WINDOW_CLOSE_REQUESTED = 0x210;
	var SDL_EVENT_WINDOW_HIT_TEST = 0x211;
	var SDL_EVENT_WINDOW_ICCPROF_CHANGED = 0x212;
	var SDL_EVENT_WINDOW_DISPLAY_CHANGED = 0x213;
	var SDL_EVENT_WINDOW_DISPLAY_SCALE_CHANGED = 0x214;
	var SDL_EVENT_WINDOW_SAFE_AREA_CHANGED = 0x215;
	var SDL_EVENT_WINDOW_OCCLUDED = 0x216;
	var SDL_EVENT_WINDOW_ENTER_FULLSCREEN = 0x217;
	var SDL_EVENT_WINDOW_LEAVE_FULLSCREEN = 0x218;
	var SDL_EVENT_WINDOW_DESTROYED = 0x219;
	var SDL_EVENT_WINDOW_HDR_STATE_CHANGED = 0x21A;
	var SDL_EVENT_WINDOW_FIRST = 0x202;
	var SDL_EVENT_WINDOW_LAST = 0x21A;

	/* Keyboard events */
	var SDL_EVENT_KEY_DOWN = 0x300;
	var SDL_EVENT_KEY_UP = 0x301;
	var SDL_EVENT_TEXT_EDITING = 0x302;
	var SDL_EVENT_TEXT_INPUT = 0x303;
	var SDL_EVENT_KEYMAP_CHANGED = 0x304;
	var SDL_EVENT_KEYBOARD_ADDED = 0x305;
	var SDL_EVENT_KEYBOARD_REMOVED = 0x306;
	var SDL_EVENT_TEXT_EDITING_CANDIDATES = 0x307;
	var SDL_EVENT_SCREEN_KEYBOARD_SHOWN = 0x308;
	var SDL_EVENT_SCREEN_KEYBOARD_HIDDEN = 0x309;

	/* Mouse events */
	var SDL_EVENT_MOUSE_MOTION = 0x400;
	var SDL_EVENT_MOUSE_BUTTON_DOWN = 0x401;
	var SDL_EVENT_MOUSE_BUTTON_UP = 0x402;
	var SDL_EVENT_MOUSE_WHEEL = 0x403;
	var SDL_EVENT_MOUSE_ADDED = 0x404;
	var SDL_EVENT_MOUSE_REMOVED = 0x405;

	/* Joystick events */
	var SDL_EVENT_JOYSTICK_AXIS_MOTION = 0x600;
	var SDL_EVENT_JOYSTICK_BALL_MOTION = 0x601;
	var SDL_EVENT_JOYSTICK_HAT_MOTION = 0x602;
	var SDL_EVENT_JOYSTICK_BUTTON_DOWN = 0x603;
	var SDL_EVENT_JOYSTICK_BUTTON_UP = 0x604;
	var SDL_EVENT_JOYSTICK_ADDED = 0x605;
	var SDL_EVENT_JOYSTICK_REMOVED = 0x606;
	var SDL_EVENT_JOYSTICK_BATTERY_UPDATED = 0x607;
	var SDL_EVENT_JOYSTICK_UPDATE_COMPLETE = 0x608;

	/* Gamepad events */
	var SDL_EVENT_GAMEPAD_AXIS_MOTION = 0x650;
	var SDL_EVENT_GAMEPAD_BUTTON_DOWN = 0x651;
	var SDL_EVENT_GAMEPAD_BUTTON_UP = 0x652;
	var SDL_EVENT_GAMEPAD_ADDED = 0x653;
	var SDL_EVENT_GAMEPAD_REMOVED = 0x654;
	var SDL_EVENT_GAMEPAD_REMAPPED = 0x655;
	var SDL_EVENT_GAMEPAD_TOUCHPAD_DOWN = 0x656;
	var SDL_EVENT_GAMEPAD_TOUCHPAD_MOTION = 0x657;
	var SDL_EVENT_GAMEPAD_TOUCHPAD_UP = 0x658;
	var SDL_EVENT_GAMEPAD_SENSOR_UPDATE = 0x659;
	var SDL_EVENT_GAMEPAD_UPDATE_COMPLETE = 0x65A;
	var SDL_EVENT_GAMEPAD_STEAM_HANDLE_UPDATED = 0x65B;

	/* Touch events */
	var SDL_EVENT_FINGER_DOWN = 0x700;
	var SDL_EVENT_FINGER_UP = 0x701;
	var SDL_EVENT_FINGER_MOTION = 0x702;
	var SDL_EVENT_FINGER_CANCELED = 0x703;

	/* Pinch events */
	var SDL_EVENT_PINCH_BEGIN = 0x710;
	var SDL_EVENT_PINCH_UPDATE = 0x711;
	var SDL_EVENT_PINCH_END = 0x712;

	/* Clipboard events */
	var SDL_EVENT_CLIPBOARD_UPDATE = 0x900;

	/* Drag and drop events */
	var SDL_EVENT_DROP_FILE = 0x1000;
	var SDL_EVENT_DROP_TEXT = 0x1001;
	var SDL_EVENT_DROP_BEGIN = 0x1002;
	var SDL_EVENT_DROP_COMPLETE = 0x1003;
	var SDL_EVENT_DROP_POSITION = 0x1004;

	/* Audio hotplug events */
	var SDL_EVENT_AUDIO_DEVICE_ADDED = 0x1100;
	var SDL_EVENT_AUDIO_DEVICE_REMOVED = 0x1101;
	var SDL_EVENT_AUDIO_DEVICE_FORMAT_CHANGED = 0x1102;

	/* Sensor events */
	var SDL_EVENT_SENSOR_UPDATE = 0x1200;

	/* Pressure-sensitive pen events */
	var SDL_EVENT_PEN_PROXIMITY_IN = 0x1300;
	var SDL_EVENT_PEN_PROXIMITY_OUT = 0x1301;
	var SDL_EVENT_PEN_DOWN = 0x1302;
	var SDL_EVENT_PEN_UP = 0x1303;
	var SDL_EVENT_PEN_BUTTON_DOWN = 0x1304;
	var SDL_EVENT_PEN_BUTTON_UP = 0x1305;
	var SDL_EVENT_PEN_MOTION = 0x1306;
	var SDL_EVENT_PEN_AXIS = 0x1307;

	/* Camera hotplug events */
	var SDL_EVENT_CAMERA_DEVICE_ADDED = 0x1400;
	var SDL_EVENT_CAMERA_DEVICE_REMOVED = 0x1401;
	var SDL_EVENT_CAMERA_DEVICE_APPROVED = 0x1402;
	var SDL_EVENT_CAMERA_DEVICE_DENIED = 0x1403;

	/* Render events */
	var SDL_EVENT_RENDER_TARGETS_RESET = 0x2000;
	var SDL_EVENT_RENDER_DEVICE_RESET = 0x2001;
	var SDL_EVENT_RENDER_DEVICE_LOST = 0x2002;

	/* Reserved events for private platforms */
	var SDL_EVENT_PRIVATE0 = 0x4000;
	var SDL_EVENT_PRIVATE1 = 0x4001;
	var SDL_EVENT_PRIVATE2 = 0x4002;
	var SDL_EVENT_PRIVATE3 = 0x4003;

	/* Internal events */
	var SDL_EVENT_POLL_SENTINEL = 0x7F00;

	var SDL_EVENT_USER = 0x8000;
	var SDL_EVENT_LAST = 0xFFFF;
	var SDL_EVENT_ENUM_PADDING = 0x7FFFFFFF;
}

@:structAccess
@:native("SDL_CommonEvent")
extern class SDL_CommonEvent {
	var type:UInt;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
}

@:structAccess
@:native("SDL_DisplayEvent")
extern class SDL_DisplayEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var displayID:UInt;
	var data1:Int;
	var data2:Int;
}

@:structAccess
@:native("SDL_WindowEvent")
extern class SDL_WindowEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var data1:Int;
	var data2:Int;
}

@:structAccess
@:native("SDL_KeyboardDeviceEvent")
extern class SDL_KeyboardDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_KeyboardEvent")
extern class SDL_KeyboardEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var scancode:Int;
	var key:Int;
	var mod:UInt16;
	var raw:UInt16;
	var down:Bool;
	var repeat:Bool;
}

@:structAccess
@:native("SDL_TextEditingEvent")
extern class SDL_TextEditingEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var text:cpp.ConstCharStar;
	var start:Int;
	var length:Int;
}

@:structAccess
@:native("SDL_TextEditingCandidatesEvent")
extern class SDL_TextEditingCandidatesEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var candidates:cpp.ConstCharStar;
	var num_candidates:Int;
	var selected_candidate:Int;
	var horizontal:Bool;
	var padding1:UInt8;
	var padding2:UInt8;
	var padding3:UInt8;
}

@:structAccess
@:native("SDL_TextInputEvent")
extern class SDL_TextInputEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var text:cpp.ConstCharStar;
}

@:structAccess
@:native("SDL_MouseDeviceEvent")
extern class SDL_MouseDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_MouseMotionEvent")
extern class SDL_MouseMotionEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var state:UInt32;
	var x:Float;
	var y:Float;
	var xrel:Float;
	var yrel:Float;
}

@:structAccess
@:native("SDL_MouseButtonEvent")
extern class SDL_MouseButtonEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var button:UInt8;
	var down:Bool;
	var clicks:UInt8;
	var padding:UInt8;
	var x:Float;
	var y:Float;
}

@:structAccess
@:native("SDL_MouseWheelEvent")
extern class SDL_MouseWheelEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var x:Float;
	var y:Float;
	var direction:UInt32;
	var mouse_x:Float;
	var mouse_y:Float;
	var integer_x:Int;
	var integer_y:Int;
}

@:structAccess
@:native("SDL_JoyAxisEvent")
extern class SDL_JoyAxisEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var axis:UInt8;
	var padding1:UInt8;
	var padding2:UInt8;
	var padding3:UInt8;
	var value:Int16;
	var padding4:UInt16;
}

@:structAccess
@:native("SDL_JoyBallEvent")
extern class SDL_JoyBallEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var ball:UInt8;
	var padding1:UInt8;
	var padding2:UInt8;
	var padding3:UInt8;
	var xrel:Int16;
	var yrel:Int16;
}

@:structAccess
@:native("SDL_JoyHatEvent")
extern class SDL_JoyHatEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var hat:UInt8;
	var value:UInt8;
	var padding1:UInt8;
	var padding2:UInt8;
}

@:structAccess
@:native("SDL_JoyButtonEvent")
extern class SDL_JoyButtonEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var button:UInt8;
	var down:Bool;
	var padding1:UInt8;
	var padding2:UInt8;
}

@:structAccess
@:native("SDL_JoyDeviceEvent")
extern class SDL_JoyDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_JoyBatteryEvent")
extern class SDL_JoyBatteryEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var state:UInt32;
	var percent:Int;
}

@:structAccess
@:native("SDL_GamepadAxisEvent")
extern class SDL_GamepadAxisEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var axis:UInt8;
	var padding1:UInt8;
	var padding2:UInt8;
	var padding3:UInt8;
	var value:Int16;
	var padding4:UInt16;
}

@:structAccess
@:native("SDL_GamepadButtonEvent")
extern class SDL_GamepadButtonEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var button:UInt8;
	var down:Bool;
	var padding1:UInt8;
	var padding2:UInt8;
}

@:structAccess
@:native("SDL_GamepadDeviceEvent")
extern class SDL_GamepadDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_GamepadTouchpadEvent")
extern class SDL_GamepadTouchpadEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var touchpad:Int;
	var finger:Int;
	var x:Float;
	var y:Float;
	var pressure:Float;
}

@:structAccess
@:native("SDL_GamepadSensorEvent")
extern class SDL_GamepadSensorEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
	var sensor:Int;

	/**
	 * Array of 3 values
	 */
	var data:cpp.Star<Float32>;

	var sensor_timestamp:cpp.UInt64;
}

@:structAccess
@:native("SDL_AudioDeviceEvent")
extern class SDL_AudioDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_TouchFingerEvent")
extern class SDL_TouchFingerEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var touchID:UInt;
	var fingerID:UInt;
	var x:Float;
	var y:Float;
	var dx:Float;
	var dy:Float;
	var pressure:Float;
	var windowID:UInt;
}

@:structAccess
@:native("SDL_PinchFingerEvent")
extern class SDL_PinchFingerEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var scale:Float;
	var windowID:UInt;
}

@:structAccess
@:native("SDL_PenProximityEvent")
extern class SDL_PenProximityEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var pen_state:UInt32;
}

@:structAccess
@:native("SDL_PenMotionEvent")
extern class SDL_PenMotionEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var pen_state:UInt32;
	var x:Float;
	var y:Float;
}

@:structAccess
@:native("SDL_PenTouchEvent")
extern class SDL_PenTouchEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var pen_state:UInt32;
	var x:Float;
	var y:Float;
	var eraser:Bool;
	var down:Bool;
}

@:structAccess
@:native("SDL_PenButtonEvent")
extern class SDL_PenButtonEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var pen_state:UInt32;
	var x:Float;
	var y:Float;
	var button:UInt8;
	var down:Bool;
}

@:structAccess
@:native("SDL_PenAxisEvent")
extern class SDL_PenAxisEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var which:UInt;
	var pen_state:UInt32;
	var x:Float;
	var y:Float;
	var axis:Int;
	var value:Float;
}

@:structAccess
@:native("SDL_DropEvent")
extern class SDL_DropEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var x:Float;
	var y:Float;
	var source:cpp.ConstCharStar;
	var data:cpp.ConstCharStar;
}

@:structAccess
@:native("SDL_ClipboardEvent")
extern class SDL_ClipboardEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var owner:Bool;
	var num_mime_types:Int;
	var mime_types:cpp.Star<cpp.ConstCharStar>;
}

@:structAccess
@:native("SDL_SensorEvent")
extern class SDL_SensorEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;

	/**
	 * Array of 6 values
	 */
	var data:cpp.Star<Float32>;

	var sensor_timestamp:cpp.UInt64;
}

@:structAccess
@:native("SDL_QuitEvent")
extern class SDL_QuitEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
}

@:structAccess
@:native("SDL_UserEvent")
extern class SDL_UserEvent {
	var type:UInt;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
	var code:Int;
	var data1:cpp.RawPointer<cpp.Void>;
	var data2:cpp.RawPointer<cpp.Void>;
}

@:structAccess
@:native("SDL_CameraDeviceEvent")
extern class SDL_CameraDeviceEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var which:UInt;
}

@:structAccess
@:native("SDL_RenderEvent")
extern class SDL_RenderEvent {
	var type:SDL_EventType;
	var reserved:UInt;
	var timestamp:cpp.UInt64;
	var windowID:UInt;
}

@:structAccess
@:native("SDL_Event")
extern class SDL_Event {
	/**< Event type, shared with all events, Uint32 to cover user events which are not in the SDL_EventType enumeration */
	var type:UInt32;

	/**< Common event data */
	var common:SDL_CommonEvent;

	var display:SDL_DisplayEvent; /**< Display event data */

	var window:SDL_WindowEvent; /**< Window event data */

	var kdevice:SDL_KeyboardDeviceEvent; /**< Keyboard device change event data */

	var key:SDL_KeyboardEvent; /**< Keyboard event data */

	var edit:SDL_TextEditingEvent; /**< Text editing event data */

	var edit_candidates:SDL_TextEditingCandidatesEvent; /**< Text editing candidates event data */

	var text:SDL_TextInputEvent; /**< Text input event data */

	var mdevice:SDL_MouseDeviceEvent; /**< Mouse device change event data */

	var motion:SDL_MouseMotionEvent; /**< Mouse motion event data */

	var button:SDL_MouseButtonEvent; /**< Mouse button event data */

	var wheel:SDL_MouseWheelEvent; /**< Mouse wheel event data */

	var jdevice:SDL_JoyDeviceEvent; /**< Joystick device change event data */

	var jaxis:SDL_JoyAxisEvent; /**< Joystick axis event data */

	var jball:SDL_JoyBallEvent; /**< Joystick ball event data */

	var jhat:SDL_JoyHatEvent; /**< Joystick hat event data */

	var jbutton:SDL_JoyButtonEvent; /**< Joystick button event data */

	var jbattery:SDL_JoyBatteryEvent; /**< Joystick battery event data */

	var gdevice:SDL_GamepadDeviceEvent; /**< Gamepad device event data */

	var gaxis:SDL_GamepadAxisEvent; /**< Gamepad axis event data */

	var gbutton:SDL_GamepadButtonEvent; /**< Gamepad button event data */

	var gtouchpad:SDL_GamepadTouchpadEvent; /**< Gamepad touchpad event data */

	var gsensor:SDL_GamepadSensorEvent; /**< Gamepad sensor event data */

	var adevice:SDL_AudioDeviceEvent; /**< Audio device event data */

	var cdevice:SDL_CameraDeviceEvent; /**< Camera device event data */

	var sensor:SDL_SensorEvent; /**< Sensor event data */

	var quit:SDL_QuitEvent; /**< Quit request event data */

	var user:SDL_UserEvent; /**< Custom event data */

	var tfinger:SDL_TouchFingerEvent; /**< Touch finger event data */

	var pinch:SDL_PinchFingerEvent; /**< Pinch event data */

	var pproximity:SDL_PenProximityEvent; /**< Pen proximity event data */

	var ptouch:SDL_PenTouchEvent; /**< Pen tip touching event data */

	var pmotion:SDL_PenMotionEvent; /**< Pen motion event data */

	var pbutton:SDL_PenButtonEvent; /**< Pen button event data */

	var paxis:SDL_PenAxisEvent; /**< Pen axis event data */

	var render:SDL_RenderEvent; /**< Render event data */

	var drop:SDL_DropEvent; /**< Drag and drop event data */

	var clipboard:SDL_ClipboardEvent; /**< Clipboard event data */

	//annoying
	@:haxe.warning("-WAll")
	public function new() {}
}
