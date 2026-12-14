package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
import cpp.Int64;
import cpp.Float32;
#end

class Sensor {
    @:native("::SDL_GetNumSensors")
    public static extern function getNumSensors():Int;

    public static function getSensors(count:RawPointer<Int>):RawPointer<SensorID> {
        #if cpp
        return sdl_getSensors(count);
        #else
        return null;
        #end
    }

    public static function getName(instance_id:SensorID):String {
        #if cpp
        var pointer = sdl_getSensorName(instance_id);
        return NativeString.fromPointer(pointer);
        #else
        return null;
        #end
    }

    @:native("::SDL_GetSensorType")
    public static extern function getType(instance_id:SensorID):SensorType;

    @:native("::SDL_GetSensorNonPortableType")
    public static extern function getNonPortableType(instance_id:SensorID):Int;

    @:native("::SDL_OpenSensor")
    public static extern function open(instance_id:SensorID):SensorHandle;

    @:native("::SDL_GetSensorFromID")
    public static extern function getFromID(instance_id:SensorID):SensorHandle;

    @:native("::SDL_GetSensorProperties")
    public static extern function getProperties(sensor:SensorHandle):UInt32;

    public static function getSensorName(sensor:SensorHandle):String {
        #if cpp
        var pointer = sdl_getSensorHandleName(sensor);
        return NativeString.fromPointer(pointer);
        #else
        return null;
        #end
    }

    @:native("::SDL_GetSensorType")
    public static extern function getSensorType(sensor:SensorHandle):SensorType;

    @:native("::SDL_GetSensorNonPortableType")
    public static extern function getSensorNonPortableType(sensor:SensorHandle):Int;

    @:native("::SDL_GetSensorID")
    public static extern function getID(sensor:SensorHandle):SensorID;

    @:native("::SDL_GetSensorData")
    public static extern function getData(sensor:SensorHandle, data:RawPointer<Float32>, num_values:Int):Bool;

    @:native("::SDL_CloseSensor")
    public static extern function close(sensor:SensorHandle):Void;

    @:native("::SDL_UpdateSensors")
    public static extern function update():Void;

    #if cpp
    @:native("::SDL_GetSensors")
    private static extern function sdl_getSensors(count:RawPointer<Int>):RawPointer<SensorID>;

    @:native("::SDL_GetSensorName")
    private static extern function sdl_getSensorName(instance_id:SensorID):ConstPointer<Char>;

    @:native("::SDL_GetSensorName")
    private static extern function sdl_getSensorHandleName(sensor:SensorHandle):ConstPointer<Char>;
    #end
}

/* ========================================================================= */
/* Opaque Object Handles & Constants                                         */
/* ========================================================================= */

/**
 * Unique identifier for SDL sensor instances (`SDL_SensorID`).
 */
typedef SensorID = UInt32;

/**
 * Opaque handle representing an opened sensor device (`SDL_Sensor`).
 */
typedef SensorHandle = RawPointer<cpp.Void>;

/**
 * Constant representing standard gravity for sensor data calculations.
 */ var SDL_STANDARD_GRAVITY:Float = 9.80665;

/* ========================================================================= */
/* Enums & Abstract Flags                                                   */
/* ========================================================================= */

/**
 * Types of sensors supported by SDL (`SDL_SensorType`).
 */
enum abstract SensorType(Int) from Int to Int {
    var SDL_SENSOR_INVALID = -1;
    var SDL_SENSOR_UNKNOWN = 0;
    var SDL_SENSOR_ACCEL = 1;
    var SDL_SENSOR_GYRO = 2;
    var SDL_SENSOR_ACCEL_L = 3;
    var SDL_SENSOR_GYRO_L = 4;
    var SDL_SENSOR_ACCEL_R = 5;
    var SDL_SENSOR_GYRO_R = 6;
}