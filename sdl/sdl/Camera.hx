package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
import cpp.Int64;
#end

@:include("camera/SDL_syscamera.h")
class Camera {
	@:native("SDL_GetNumCameraDrivers")
	public static extern function getNumCameraDrivers():Int;

	public static inline function getDriver(index:Int):String {
		var pointer = sdl_getCameraDriver(index);
		return NativeString.fromPointer(pointer);
	}

	public static inline function getCurrentDriver():String {
		var pointer = sdl_getCurrentCameraDriver();
		return NativeString.fromPointer(pointer);
	}

	public static inline function getCameras(count:RawPointer<Int>):RawPointer<CameraID> {
		return sdl_getCameras(count);
	}

	public static inline function getSupportedFormats(devid:CameraID, count:RawPointer<Int>):RawPointer<RawPointer<CameraSpec>> {
		return sdl_getCameraSupportedFormats(devid, count);
	}

	public static inline function getName(instance_id:CameraID):String {
		var pointer = sdl_getCameraName(instance_id);
		return NativeString.fromPointer(pointer);
	}

	@:native("SDL_GetCameraPosition")
	public static extern function getPosition(instance_id:CameraID):CameraPosition;

	@:native("SDL_OpenCamera")
	public static extern function open(instance_id:CameraID, spec:RawPointer<CameraSpec>):CameraHandle;

	@:native("SDL_GetCameraPermissionState")
	public static extern function getPermissionState(camera:CameraHandle):Int;

	@:native("SDL_GetCameraProperties")
	public static extern function getProperties(camera:CameraHandle):UInt32;

	@:native("SDL_GetCameraFormat")
	public static extern function getFormat(camera:CameraHandle, spec:RawPointer<CameraSpec>):Bool;

	@:native("SDL_AcquireCameraFrame")
	public static extern function acquireFrame(camera:CameraHandle, timestampNS:RawPointer<Int64>):RawPointer<cpp.Void>;

	@:native("SDL_ReleaseCameraFrame")
	public static extern function releaseFrame(camera:CameraHandle, frame:RawPointer<cpp.Void>):Void;

	@:native("SDL_CloseCamera")
	public static extern function close(camera:CameraHandle):Void;

	#if cpp
	@:native("SDL_GetCameraDriver")
	private static extern function sdl_getCameraDriver(index:Int):ConstPointer<Char>;

	@:native("SDL_GetCurrentCameraDriver")
	private static extern function sdl_getCurrentCameraDriver():ConstPointer<Char>;

	@:native("SDL_GetCameras")
	private static extern function sdl_getCameras(count:RawPointer<Int>):RawPointer<CameraID>;

	@:native("SDL_GetCameraSupportedFormats")
	private static extern function sdl_getCameraSupportedFormats(devid:CameraID, count:RawPointer<Int>):RawPointer<RawPointer<CameraSpec>>;

	@:native("SDL_GetCameraName")
	private static extern function sdl_getCameraName(instance_id:CameraID):ConstPointer<Char>;
	#end
}

/**
 * Unique identifier for SDL camera instances (`SDL_CameraID`).
 */
typedef CameraID = UInt32;

/**
 * Opaque handle representing an opened camera device (`SDL_Camera`).
 */
typedef CameraHandle = RawPointer<cpp.Void>;

/**
 * Position of the camera hardware relative to the device/user.
 */
enum abstract CameraPosition(Int) from Int to Int {
	var SDL_CAMERA_POSITION_UNKNOWN = 0;
	var SDL_CAMERA_POSITION_FRONT_FACING = 1;
	var SDL_CAMERA_POSITION_BACK_FACING = 2;
}

/**
 * Camera format specifications structure (`SDL_CameraSpec`).
 */
#if cpp
@:native("SDL_CameraSpec")
@:structAccess
extern typedef CameraSpec = {
	var format:UInt32;
	var colorspace:UInt32;
	var width:Int;
	var height:Int;
	var framerate_numerator:Int;
	var framerate_denominator:Int;
}
#end
