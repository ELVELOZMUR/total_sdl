package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
import cpp.UInt16;
import cpp.UInt8;
import cpp.Int16;
import sdl.Joystick;
#end

@:include("joystick/SDL_gamepad.c")
extern class Gamepad {
    @:native("SDL_HasGamepad")
    public static extern function hasGamepads():Bool;

    @:native("SDL_IsGamepad")
    public static extern function isGamepad(instance_id:JoystickID):Bool;

    @:native("SDL_GetGamepadPlayerIndexForID")
    public static extern function getPlayerIndexForID(instance_id:JoystickID):Int;

    @:native("SDL_GetGamepadGUIDForID")
    public static extern function getGUIDForID(instance_id:JoystickID):JoystickGUID;

    @:native("SDL_GetGamepadVendorForID")
    public static extern function getVendorForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetGamepadProductForID")
    public static extern function getProductForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetGamepadProductVersionForID")
    public static extern function getProductVersionForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetGamepadTypeForID")
    public static extern function getTypeForID(instance_id:JoystickID):GamepadType;

    @:native("SDL_OpenGamepad")
    public static extern function open(instance_id:JoystickID):GamepadHandle;

    @:native("SDL_GetGamepadFromID")
    public static extern function getFromID(instance_id:JoystickID):GamepadHandle;

    @:native("SDL_GetGamepadFromPlayerIndex")
    public static extern function getFromPlayerIndex(player_index:Int):GamepadHandle;

    @:native("SDL_GetGamepadProperties")
    public static extern function getProperties(gamepad:GamepadHandle):UInt32;

    @:native("SDL_GetGamepadType")
    public static extern function getType(gamepad:GamepadHandle):GamepadType;

    @:native("SDL_GetGamepadPlayerIndex")
    public static extern function getPlayerIndex(gamepad:GamepadHandle):Int;

    @:native("SDL_SetGamepadPlayerIndex")
    public static extern function setPlayerIndex(gamepad:GamepadHandle, player_index:Int):Bool;

    @:native("SDL_GetGamepadVendor")
    public static extern function getVendor(gamepad:GamepadHandle):UInt16;

    @:native("SDL_GetGamepadProduct")
    public static extern function getProduct(gamepad:GamepadHandle):UInt16;

    @:native("SDL_GetGamepadProductVersion")
    public static extern function getProductVersion(gamepad:GamepadHandle):UInt16;

    @:native("SDL_GetGamepadID")
    public static extern function getID(gamepad:GamepadHandle):JoystickID;

    @:native("SDL_GetGamepadJoystick")
    public static extern function getJoystick(gamepad:GamepadHandle):JoystickHandle;

    @:native("SDL_GamepadConnected")
    public static extern function isConnected(gamepad:GamepadHandle):Bool;

    @:native("SDL_GetGamepadAxis")
    public static extern function getAxis(gamepad:GamepadHandle, axis:GamepadAxis):Int16;

    @:native("SDL_GetGamepadButton")
    public static extern function getButton(gamepad:GamepadHandle, button:GamepadButton):Bool;

    @:native("SDL_RumbleGamepad")
    public static extern function rumble(gamepad:GamepadHandle, low_frequency_rumble:UInt16, high_frequency_rumble:UInt16, duration_ms:UInt32):Bool;

    @:native("SDL_RumbleGamepadTriggers")
    public static extern function rumbleTriggers(gamepad:GamepadHandle, left_rumble:UInt16, right_rumble:UInt16, duration_ms:UInt32):Bool;

    @:native("SDL_SetGamepadLED")
    public static extern function setLED(gamepad:GamepadHandle, red:UInt8, green:UInt8, blue:UInt8):Bool;

    @:native("SDL_SendGamepadEffect")
    public static extern function sendEffect(gamepad:GamepadHandle, data:RawPointer<cpp.Void>, size:Int):Bool;

    @:native("SDL_CloseGamepad")
    public static extern function close(gamepad:GamepadHandle):Void;

    @:native("SDL_UpdateGamepads")
    public static extern function update():Void;

    @:native("SDL_AddGamepadMapping")
    public static extern function sdl_addGamepadMapping(mapping:ConstPointer<Char>):Int;

    @:native("SDL_GetGamepadMappings")
    public static extern function sdl_getGamepadMappings(count:RawPointer<Int>):RawPointer<ConstPointer<Char>>;

    @:native("SDL_GetGamepadMappingForGUID")
    public static extern function sdl_getGamepadMappingForGUID(guid:JoystickGUID):ConstPointer<Char>;

    @:native("SDL_GetGamepadMapping")
    public static extern function sdl_getGamepadMapping(gamepad:GamepadHandle):ConstPointer<Char>;

    @:native("SDL_GetGamepads")
    public static extern function sdl_getGamepads(count:RawPointer<Int>):RawPointer<JoystickID>;

    @:native("SDL_GetGamepadNameForID")
    public static extern function sdl_getGamepadNameForID(instance_id:JoystickID):ConstPointer<Char>;

    @:native("SDL_GetGamepadPathForID")
    public static extern function sdl_getGamepadPathForID(instance_id:JoystickID):ConstPointer<Char>;

    @:native("SDL_GetGamepadName")
    public static extern function sdl_getGamepadName(gamepad:GamepadHandle):ConstPointer<Char>;

    @:native("SDL_GetGamepadPath")
    public static extern function sdl_getGamepadPath(gamepad:GamepadHandle):ConstPointer<Char>;

    @:native("SDL_GetGamepadSerial")
    public static extern function sdl_getGamepadSerial(gamepad:GamepadHandle):ConstPointer<Char>;
}

/* ========================================================================= */
/* Opaque Object Handles & Structures                                       */
/* ========================================================================= */

typedef GamepadHandle = RawPointer<cpp.Void>;

@:native("SDL_GamepadBinding")
@:structAccess
extern class GamepadBinding {
    var input_type:Int;
    var output_type:Int;
}

/* ========================================================================= */
/* Enums & Constants                                                        */
/* ========================================================================= */

enum abstract GamepadType(Int) from Int to Int {
    var SDL_GAMEPAD_TYPE_UNKNOWN = 0;
    var SDL_GAMEPAD_TYPE_STANDARD = 1;
    var SDL_GAMEPAD_TYPE_XBOX360 = 2;
    var SDL_GAMEPAD_TYPE_XBOXONE = 3;
    var SDL_GAMEPAD_TYPE_PS3 = 4;
    var SDL_GAMEPAD_TYPE_PS4 = 5;
    var SDL_GAMEPAD_TYPE_PS5 = 6;
    var SDL_GAMEPAD_TYPE_NINTENDO_SWITCH_PRO = 7;
    var SDL_GAMEPAD_TYPE_NINTENDO_SWITCH_JOYCON_LEFT = 8;
    var SDL_GAMEPAD_TYPE_NINTENDO_SWITCH_JOYCON_RIGHT = 9;
    var SDL_GAMEPAD_TYPE_NINTENDO_SWITCH_JOYCON_PAIR = 10;
}

enum abstract GamepadButton(Int) from Int to Int {
    var SDL_GAMEPAD_BUTTON_INVALID = -1;
    var SDL_GAMEPAD_BUTTON_SOUTH = 0;
    var SDL_GAMEPAD_BUTTON_EAST = 1;
    var SDL_GAMEPAD_BUTTON_WEST = 2;
    var SDL_GAMEPAD_BUTTON_NORTH = 3;
    var SDL_GAMEPAD_BUTTON_BACK = 4;
    var SDL_GAMEPAD_BUTTON_GUIDE = 5;
    var SDL_GAMEPAD_BUTTON_START = 6;
    var SDL_GAMEPAD_BUTTON_LEFT_STICK = 7;
    var SDL_GAMEPAD_BUTTON_RIGHT_STICK = 8;
    var SDL_GAMEPAD_BUTTON_LEFT_SHOULDER = 9;
    var SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER = 10;
    var SDL_GAMEPAD_BUTTON_DPAD_UP = 11;
    var SDL_GAMEPAD_BUTTON_DPAD_DOWN = 12;
    var SDL_GAMEPAD_BUTTON_DPAD_LEFT = 13;
    var SDL_GAMEPAD_BUTTON_DPAD_RIGHT = 14;
    var SDL_GAMEPAD_BUTTON_MISC1 = 15;
    var SDL_GAMEPAD_BUTTON_RIGHT_PADDLE1 = 16;
    var SDL_GAMEPAD_BUTTON_LEFT_PADDLE1 = 17;
    var SDL_GAMEPAD_BUTTON_RIGHT_PADDLE2 = 18;
    var SDL_GAMEPAD_BUTTON_LEFT_PADDLE2 = 19;
    var SDL_GAMEPAD_BUTTON_TOUCHPAD = 20;
    var SDL_GAMEPAD_BUTTON_COUNT = 21;
}

enum abstract GamepadAxis(Int) from Int to Int {
    var SDL_GAMEPAD_AXIS_INVALID = -1;
    var SDL_GAMEPAD_AXIS_LEFTX = 0;
    var SDL_GAMEPAD_AXIS_LEFTY = 1;
    var SDL_GAMEPAD_AXIS_RIGHTX = 2;
    var SDL_GAMEPAD_AXIS_RIGHTY = 3;
    var SDL_GAMEPAD_AXIS_LEFT_TRIGGER = 4;
    var SDL_GAMEPAD_AXIS_RIGHT_TRIGGER = 5;
    var SDL_GAMEPAD_AXIS_COUNT = 6;
}