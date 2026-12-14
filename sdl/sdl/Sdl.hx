package sdl;

#if cpp
import cpp.NativeString;
import cpp.Char;
import cpp.ConstPointer;
#end

@:keep
@:buildXml("<include name='${haxelib:total_sdl}/Build.xml' />")
@:headerInclude("SDL3/SDL.h")
extern class Sdl {
    @:native("SDL_Quit")
    public static extern function quit():Void;

    @:native("SDL_InitMainThread")
    public static extern function initMainThread():Void;

    @:native("SDL_InitSubSystem")
    public static extern function initSubsystem(flags:InitFlags):Bool;

    @:native("SDL_QuitSubSystem")
    public static extern function quitSubSystem(flags:InitFlags):Bool;

    @:native("SDL_WasInit")
    public static extern function wasInit(flags:InitFlags):InitFlags;

    public static extern inline function setAppMetadata(appname:String, version:String, identifier:String):Bool {
        var ptrN = NativeString.c_str(appname);
        var ptrV = NativeString.c_str(version);
        var ptrI = NativeString.c_str(identifier);
        return sdl_setAppMetadata(ptrN, ptrV, ptrI);
    }

    public static extern inline function isValidMetadata(name:String):Bool {
        var ptr = NativeString.c_str(name);
        return validMetadata(ptr);
    }

    public static extern inline function setMetadata(name:String, value:String):Bool {
        var ptrN = NativeString.c_str(name);
        var ptrV = NativeString.c_str(value);
        return setMeta(ptrN, ptrV);
    }

    public static extern inline function getMetadata(name:String):String {
        var ptrN = NativeString.c_str(name);
        var pointer = getMeta(ptrN);
        return NativeString.fromPointer(pointer);
    }

    @:native("SDL_IsTablet")
    public static extern function isTablet():Bool;

    @:native("SDL_IsTV")
    public static extern function isTV():Bool;

    public static extern inline function getPlatform():String {
        #if cpp
        var pointer = sdl_getPlatform();
        return NativeString.fromPointer(pointer);
        #end
    }

    @:native("SDL_SetMainReady")
    public static extern function setMainReady():Void;

    @:native("SDL_IsMainThread")
    public static extern function isMainThread():Bool;

    @:native("SDL_IsVideoThread")
    public static extern function isVideoThread():Bool;

    @:native("SDL_QuitMainThread")
    public static extern function quitMainThread():Void;

    @:native("SDL_GetVersion")
    public static extern function getVersion():Int;

    public static extern inline function getRevision():String {
        #if cpp
        var pointer = sdl_getRevision();
        return NativeString.fromPointer(pointer);
        #end
    }

    @:native("SDL_DetectSandbox")
    public static extern function detectSandbox():SandboxType;

    @:native("SDL_GetSandbox")
    public static extern function getSandbox():SandboxType;

    @:native("SDL_GetPlatform")
    private static extern function sdl_getPlatform():ConstPointer<Char>;

    @:native("SDL_SetAppMetadata")
    private static extern function sdl_setAppMetadata(appname:ConstPointer<Char>, version:ConstPointer<Char>, identifier:ConstPointer<Char>):Bool;

    @:native("SDL_ValidMetadataProperty")
    private static extern function validMetadata(name:ConstPointer<Char>):Bool;

    @:native("SDL_SetAppMetadataProperty")
    private static extern function setMeta(name:ConstPointer<Char>, value:ConstPointer<Char>):Bool;

    @:native("SDL_GetAppMetadataProperty")
    private static extern function getMeta(name:ConstPointer<Char>):ConstPointer<Char>;

    @:native("SDL_GetRevision")
    private static extern function sdl_getRevision():ConstPointer<Char>;
}

/**
 * The init flags for each subsystem. They should be masked to initialize multiple systems.
 */
enum abstract InitFlags(UInt) from UInt to UInt {
    /**< `SDL_INIT_AUDIO` implies `SDL_INIT_EVENTS` */
    var SDL_INIT_AUDIO = 0x00000010;

    /**< `SDL_INIT_VIDEO` implies `SDL_INIT_EVENTS`, should be initialized on the main thread */
    var SDL_INIT_VIDEO = 0x00000020;

    /**< `SDL_INIT_JOYSTICK` implies `SDL_INIT_EVENTS` */
    var SDL_INIT_JOYSTICK = 0x00000200;

    var SDL_INIT_HAPTIC = 0x00001000;

    /**< `SDL_INIT_GAMEPAD` implies `SDL_INIT_JOYSTICK` */
    var SDL_INIT_GAMEPAD = 0x00002000;

    var SDL_INIT_EVENTS = 0x00004000;

    /**< `SDL_INIT_SENSOR` implies `SDL_INIT_EVENTS` */
    var SDL_INIT_SENSOR = 0x00008000;

    /**< `SDL_INIT_CAMERA` implies `SDL_INIT_EVENTS` */
    var SDL_INIT_CAMERA = 0x00010000;
}

/**
 * Types of sandboxing environments detected by SDL3.
 */
enum abstract SandboxType(Int) from Int to Int {
    var SDL_SANDBOX_NONE = 0;
    var SDL_SANDBOX_UNKNOWN_CONTAINER = 1;
    var SDL_SANDBOX_FLATPAK = 2;
    var SDL_SANDBOX_SNAP = 3;
    var SDL_SANDBOX_MACOS = 4;
}