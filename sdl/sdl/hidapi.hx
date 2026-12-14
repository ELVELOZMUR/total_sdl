package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;

import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
import cpp.UInt16;
import cpp.UInt8;
import cpp.Int64;
#end

class Hidapi {
    @:native("::SDL_hid_init")
    public static  extern function init():Int;

    @:native("::SDL_hid_exit")
    public static  extern function exit():Int;

    @:native("::SDL_hid_device_change_count")
    public static  extern function deviceChangeCount():UInt32;

    @:native("::SDL_hid_enumerate")
    public static  extern function enumerate(vendor_id:UInt16, product_id:UInt16):RawPointer<HidDeviceInfo>;

    @:native("::SDL_hid_free_enumeration")
    public static  extern function freeEnumeration(devs:RawPointer<HidDeviceInfo>):Void;

    public static inline function open(vendor_id:UInt16, product_id:UInt16, serial_number:String):HidDeviceHandle {
        #if cpp
        var wstr = serial_number != null ? NativeString.c_str(serial_number) : cast null;
        return sdl_hid_open(vendor_id, product_id, cast wstr);
        #else
        return null;
        #end
    }

    public static inline function openPath(path:String):HidDeviceHandle {
        #if cpp
        var ptr = path != null ? NativeString.c_str(path) : cast null;
        return sdl_hid_open_path(ptr);
        #else
        return null;
        #end
    }

    @:native("::SDL_hid_write")
    public static extern function write(dev:HidDeviceHandle, data:ConstPointer<UInt8>, length:Int):Int;

    @:native("::SDL_hid_read_timeout")
    public static extern function readTimeout(dev:HidDeviceHandle, data:RawPointer<UInt8>, length:Int, milliseconds:Int):Int;

    @:native("::SDL_hid_read")
    public static extern function read(dev:HidDeviceHandle, data:RawPointer<UInt8>, length:Int):Int;

    @:native("::SDL_hid_set_nonblocking")
    public static extern function setNonblocking(dev:HidDeviceHandle, nonblock:Int):Int;

    @:native("::SDL_hid_send_feature_report")
    public static extern function sendFeatureReport(dev:HidDeviceHandle, data:ConstPointer<UInt8>, length:Int):Int;

    @:native("::SDL_hid_get_feature_report")
    public static extern function getFeatureReport(dev:HidDeviceHandle, data:RawPointer<UInt8>, length:Int):Int;

    @:native("::SDL_hid_get_input_report")
    public static extern function getInputReport(dev:HidDeviceHandle, data:RawPointer<UInt8>, length:Int):Int;

    @:native("::SDL_hid_close")
    public static extern function close(dev:HidDeviceHandle):Int;

    @:native("::SDL_hid_get_manufacturer_string")
    public static extern function getManufacturerString(dev:HidDeviceHandle, string:RawPointer<Char>, maxlen:Int):Int;

    @:native("::SDL_hid_get_product_string")
    public static extern function getProductString(dev:HidDeviceHandle, string:RawPointer<Char>, maxlen:Int):Int;

    @:native("::SDL_hid_get_serial_number_string")
    public static extern function getSerialNumberString(dev:HidDeviceHandle, string:RawPointer<Char>, maxlen:Int):Int;

    @:native("::SDL_hid_get_indexed_string")
    public static extern function getIndexedString(dev:HidDeviceHandle, string_index:Int, string:RawPointer<Char>, maxlen:Int):Int;

    @:native("::SDL_hid_get_device_info")
    public static extern function getDeviceInfo(dev:HidDeviceHandle):RawPointer<HidDeviceInfo>;

    @:native("::SDL_hid_get_report_descriptor")
    public static extern function getReportDescriptor(dev:HidDeviceHandle, buf:RawPointer<UInt8>, buf_size:Int):Int;

    @:native("::SDL_hid_ble_scan")
    public static extern function bleScan(active:Bool):Void;

    #if cpp
    @:native("::SDL_hid_open")
    private static extern function sdl_hid_open(vendor_id:UInt16, product_id:UInt16, serial_number:ConstPointer<Char>):HidDeviceHandle;

    @:native("::SDL_hid_open_path")
    private static extern function sdl_hid_open_path(path:ConstPointer<Char>):HidDeviceHandle;
    #end
}

/* ========================================================================= */
/* Opaque Object Handles & Native Structures                                 */
/* ========================================================================= */

/**
 * Opaque handle representing an open HID device (`SDL_hid_device`).
 */
typedef HidDeviceHandle = RawPointer<cpp.Void>;

/**
 * Information structure about an enumerated HID device (`SDL_hid_device_info`).
 */
#if cpp
@:native("::SDL_hid_device_info")
@:structAccess
extern typedef HidDeviceInfo = {
    var path:ConstPointer<Char>;
    var vendor_id:UInt16;
    var product_id:UInt16;
    var serial_number:ConstPointer<Char>;
    var release_number:UInt16;
    var manufacturer_string:ConstPointer<Char>;
    var product_string:ConstPointer<Char>;
    var usage_page:UInt16;
    var usage:UInt16;
    var interface_number:Int;
    var interface_class:Int;
    var interface_subclass:Int;
    var interface_protocol:Int;
    var bus_type:HidBusType;
    var next:RawPointer<HidDeviceInfo>;
}
#end

/* ========================================================================= */
/* Enums                                                                     */
/* ========================================================================= */

/**
 * Underlying bus types for HID devices (`SDL_hid_bus_type`).
 */
enum abstract HidBusType(Int) from Int to Int {
    var SDL_HID_API_BUS_UNKNOWN = 0x00;
    var SDL_HID_API_BUS_USB = 0x01;
    var SDL_HID_API_BUS_BLUETOOTH = 0x02;
    var SDL_HID_API_BUS_I2C = 0x03;
    var SDL_HID_API_BUS_SPI = 0x04;
}