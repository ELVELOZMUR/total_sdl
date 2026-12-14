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
#end

@:include("joystick/SDL_joystick.c")
class Joystick {
    @:native("SDL_LockJoysticks")
    public static extern function lock():Void;

    @:native("SDL_UnlockJoysticks")
    public static extern function unlock():Void;

    @:native("SDL_HasJoystick")
    public static extern function hasJoysticks():Bool;

    @:native("SDL_GetJoystickPlayerIndexForID")
    public static extern function getPlayerIndexForID(instance_id:JoystickID):Int;

    @:native("SDL_GetJoystickGUIDForID")
    public static extern function getGUIDForID(instance_id:JoystickID):JoystickGUID;

    @:native("SDL_GetJoystickVendorForID")
    public static extern function getVendorForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetJoystickProductForID")
    public static extern function getProductForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetJoystickProductVersionForID")
    public static extern function getProductVersionForID(instance_id:JoystickID):UInt16;

    @:native("SDL_GetJoystickTypeForID")
    public static extern function getTypeForID(instance_id:JoystickID):JoystickType;

    @:native("SDL_GetJoystickConnectionStateForID")
    public static extern function getConnectionStateForID(instance_id:JoystickID):JoystickConnectionState;

    @:native("SDL_OpenJoystick")
    public static extern function open(instance_id:JoystickID):JoystickHandle;

    @:native("SDL_GetJoystickFromID")
    public static extern function getFromID(instance_id:JoystickID):JoystickHandle;

    @:native("SDL_GetJoystickFromPlayerIndex")
    public static extern function getFromPlayerIndex(player_index:Int):JoystickHandle;

    @:native("SDL_GetJoystickProperties")
    public static extern function getProperties(joystick:JoystickHandle):UInt32;

    @:native("SDL_GetJoystickPlayerIndex")
    public static extern function getPlayerIndex(joystick:JoystickHandle):Int;

    @:native("SDL_SetJoystickPlayerIndex")
    public static extern function setPlayerIndex(joystick:JoystickHandle, player_index:Int):Bool;

    @:native("SDL_GetJoystickGUID")
    public static extern function getGUID(joystick:JoystickHandle):JoystickGUID;

    @:native("SDL_GetJoystickVendor")
    public static extern function getVendor(joystick:JoystickHandle):UInt16;

    @:native("SDL_GetJoystickProduct")
    public static extern function getProduct(joystick:JoystickHandle):UInt16;

    @:native("SDL_GetJoystickProductVersion")
    public static extern function getProductVersion(joystick:JoystickHandle):UInt16;

    @:native("SDL_GetJoystickType")
    public static extern function getType(joystick:JoystickHandle):JoystickType;

    @:native("SDL_GetJoystickConnectionState")
    public static extern function getConnectionState(joystick:JoystickHandle):JoystickConnectionState;

    @:native("SDL_GetJoystickID")
    public static extern function getID(joystick:JoystickHandle):JoystickID;

    @:native("SDL_JoystickConnected")
    public static extern function isConnected(joystick:JoystickHandle):Bool;

    @:native("SDL_GetNumJoystickAxes")
    public static extern function getNumAxes(joystick:JoystickHandle):Int;

    @:native("SDL_GetNumJoystickBalls")
    public static extern function getNumBalls(joystick:JoystickHandle):Int;

    @:native("SDL_GetNumJoystickHats")
    public static extern function getNumHats(joystick:JoystickHandle):Int;

    @:native("SDL_GetNumJoystickButtons")
    public static extern function getNumButtons(joystick:JoystickHandle):Int;

    @:native("SDL_SetJoystickEventsEnabled")
    public static extern function setEventsEnabled(enabled:Bool):Void;

    @:native("SDL_JoystickEventsEnabled")
    public static extern function eventsEnabled():Bool;

    @:native("SDL_UpdateJoysticks")
    public static extern function update():Void;

    @:native("SDL_GetJoystickAxis")
    public static extern function getAxis(joystick:JoystickHandle, axis:Int):Int16;

    @:native("SDL_GetJoystickBall")
    public static extern function getBall(joystick:JoystickHandle, ball:Int, dx:RawPointer<Int>, dy:RawPointer<Int>):Bool;

    @:native("SDL_GetJoystickHat")
    public static extern function getHat(joystick:JoystickHandle, hat:Int):UInt8;

    @:native("SDL_GetJoystickButton")
    public static extern function getButton(joystick:JoystickHandle, button:Int):Bool;

    @:native("SDL_RumbleJoystick")
    public static extern function rumble(joystick:JoystickHandle, low_frequency_rumble:UInt16, high_frequency_rumble:UInt16, duration_ms:UInt32):Bool;

    @:native("SDL_RumbleJoystickTriggers")
    public static extern function rumbleTriggers(joystick:JoystickHandle, left_rumble:UInt16, right_rumble:UInt16, duration_ms:UInt32):Bool;

    @:native("SDL_SetJoystickLED")
    public static extern function setLED(joystick:JoystickHandle, red:UInt8, green:UInt8, blue:UInt8):Bool;

    @:native("SDL_SendJoystickEffect")
    public static extern function sendEffect(joystick:JoystickHandle, data:RawPointer<cpp.Void>, size:Int):Bool;

    @:native("SDL_CloseJoystick")
    public static extern function close(joystick:JoystickHandle):Void;

    @:native("SDL_GetJoysticks")
    public static extern function sdl_getJoysticks(count:RawPointer<Int>):RawPointer<JoystickID>;

    @:native("SDL_GetJoystickNameForID")
    public static extern function sdl_getJoystickNameForID(instance_id:JoystickID):ConstPointer<Char>;

    @:native("SDL_GetJoystickPathForID")
    public static extern function sdl_getJoystickPathForID(instance_id:JoystickID):ConstPointer<Char>;

    @:native("SDL_GetJoystickName")
    public static extern function sdl_getJoystickName(joystick:JoystickHandle):ConstPointer<Char>;

    @:native("SDL_GetJoystickPath")
    public static extern function sdl_getJoystickPath(joystick:JoystickHandle):ConstPointer<Char>;

    @:native("SDL_GetJoystickSerial")
    public static extern function sdl_getJoystickSerial(joystick:JoystickHandle):ConstPointer<Char>;
}

/* ========================================================================= */
/* Opaque Object Handles & Structures                                       */
/* ========================================================================= */

typedef JoystickID = UInt32;
typedef JoystickHandle = RawPointer<cpp.Void>;

@:structAccess
@:native("SDL_GUID")
extern class JoystickGUID = {
    var data:RawPointer<UInt8>;
}

/* ========================================================================= */
/* Enums & Constants                                                        */
/* ========================================================================= */

enum abstract JoystickType(Int) from Int to Int {
    var SDL_JOYSTICK_TYPE_UNKNOWN = 0;
    var SDL_JOYSTICK_TYPE_GAMEPAD = 1;
    var SDL_JOYSTICK_TYPE_WHEEL = 2;
    var SDL_JOYSTICK_TYPE_ARCADE_STICK = 3;
    var SDL_JOYSTICK_TYPE_FLIGHT_STICK = 4;
    var SDL_JOYSTICK_TYPE_DANCE_PAD = 5;
    var SDL_JOYSTICK_TYPE_GUITAR = 6;
    var SDL_JOYSTICK_TYPE_DRUM_KIT = 7;
    var SDL_JOYSTICK_TYPE_ARCADE_PAD = 8;
    var SDL_JOYSTICK_TYPE_THROTTLE = 9;
}

enum abstract JoystickConnectionState(Int) from Int to Int {
    var SDL_JOYSTICK_CONNECTION_INVALID = -1;
    var SDL_JOYSTICK_CONNECTION_UNKNOWN = 0;
    var SDL_JOYSTICK_CONNECTION_WIRED = 1;
    var SDL_JOYSTICK_CONNECTION_WIRELESS = 2;
}

enum abstract JoystickHatPosition(UInt8) from UInt8 to UInt8 {
    var SDL_JOYSTICK_HAT_CENTERED = 0x00;
    var SDL_JOYSTICK_HAT_UP = 0x01;
    var SDL_JOYSTICK_HAT_RIGHT = 0x02;
    var SDL_JOYSTICK_HAT_DOWN = 0x04;
    var SDL_JOYSTICK_HAT_LEFT = 0x08;
    var SDL_JOYSTICK_HAT_RIGHTUP = 0x03;
    var SDL_JOYSTICK_HAT_RIGHTDOWN = 0x06;
    var SDL_JOYSTICK_HAT_LEFTUP = 0x09;
    var SDL_JOYSTICK_HAT_LEFTDOWN = 0x0C;
}