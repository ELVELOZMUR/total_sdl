package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
import cpp.Callable;
#end

class Dialog {
    public static inline function showOpenFileDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, filters:RawPointer<DialogFileFilter>, nfilters:Int, default_location:String, allow_many:Bool):Void {
        var ptrLocation = default_location != null ? NativeString.c_str(default_location) : cast null;
        sdl_showOpenFileDialog(callback, userdata, window, filters, nfilters, ptrLocation, allow_many);
    }

    public static inline function showSaveFileDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, filters:RawPointer<DialogFileFilter>, nfilters:Int, default_location:String):Void {
        var ptrLocation = default_location != null ? NativeString.c_str(default_location) : cast null;
        sdl_showSaveFileDialog(callback, userdata, window, filters, nfilters, ptrLocation);
    }

    public static inline function showOpenFolderDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, default_location:String, allow_many:Bool):Void {
        var ptrLocation = default_location != null ? NativeString.c_str(default_location) : cast null;
        sdl_showOpenFolderDialog(callback, userdata, window, ptrLocation, allow_many);
    }

    public static inline function showFileDialogWithProperties(type:FileDialogType, callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, props:UInt32):Void {
        sdl_showFileDialogWithProperties(type, callback, userdata, props);
    }

    #if cpp
    @:native("::SDL_ShowOpenFileDialog")
    private static extern function sdl_showOpenFileDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, filters:RawPointer<DialogFileFilter>, nfilters:Int, default_location:ConstPointer<Char>, allow_many:Bool):Void;

    @:native("::SDL_ShowSaveFileDialog")
    private static extern function sdl_showSaveFileDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, filters:RawPointer<DialogFileFilter>, nfilters:Int, default_location:ConstPointer<Char>):Void;

    @:native("::SDL_ShowOpenFolderDialog")
    private static extern function sdl_showOpenFolderDialog(callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, window:RawPointer<cpp.Void>, default_location:ConstPointer<Char>, allow_many:Bool):Void;

    @:native("::SDL_ShowFileDialogWithProperties")
    private static extern function sdl_showFileDialogWithProperties(type:FileDialogType, callback:DialogFileCallback, userdata:RawPointer<cpp.Void>, props:UInt32):Void;
    #end
}

/**
 * File dialog type enumeration (`SDL_FileDialogType`).
 */
enum abstract FileDialogType(Int) from Int to Int {
    var SDL_FILEDIALOG_OPENFILE   = 0;
    var SDL_FILEDIALOG_SAVEFILE   = 1;
    var SDL_FILEDIALOG_OPENFOLDER = 2;
}

/**
 * Native filter entry structure for file selection dialogs (`SDL_DialogFileFilter`).
 */
#if cpp
@:native("::SDL_DialogFileFilter")
@:structAccess
extern typedef DialogFileFilter = {
    var name:ConstPointer<Char>;
    var pattern:ConstPointer<Char>;
}
#end

/**
 * Callback function signature triggered when the user chooses a file/folder or cancels (`SDL_DialogFileCallback`).
 */
typedef DialogFileCallback = Callable<(userdata:RawPointer<cpp.Void>, filelist:ConstPointer<ConstPointer<Char>>, filter:Int) -> Void>;