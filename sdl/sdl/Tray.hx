package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.RawPointer;
import cpp.Char;
import cpp.UInt32;
#end

class Tray {
    public static inline function create(icon:RawPointer<cpp.Void>, tooltip:String):TrayHandle {
        #if cpp
        var ptr = tooltip != null ? NativeString.c_str(tooltip) : cast null;
        return sdl_createTray(icon, ptr);
        #else
        return null;
        #end
    }

    @:native("::SDL_SetTrayIcon")
    public static inline extern function setIcon(tray:TrayHandle, icon:RawPointer<cpp.Void>):Void {}

    public static inline function setTooltip(tray:TrayHandle, tooltip:String):Void {
        #if cpp
        var ptr = tooltip != null ? NativeString.c_str(tooltip) : cast null;
        sdl_setTrayTooltip(tray, ptr);
        #end
    }

    @:native("::SDL_CreateTrayMenu")
    public static inline extern function createMenu(tray:TrayHandle):TrayMenuHandle {
        return null;
    }

    @:native("::SDL_CreateSubmenu")
    public static inline extern function createSubmenu(entry:TrayEntryHandle):TrayMenuHandle {
        return null;
    }

    @:native("::SDL_GetTrayMenu")
    public static inline extern function getMenu(tray:TrayHandle):TrayMenuHandle {
        return null;
    }

    @:native("::SDL_GetTraySubmenu")
    public static inline extern function getSubmenu(entry:TrayEntryHandle):TrayMenuHandle {
        return null;
    }

    public static inline function getEntries(menu:TrayMenuHandle, count:RawPointer<Int>):RawPointer<TrayEntryHandle> {
        #if cpp
        return sdl_getTrayEntries(menu, count);
        #else
        return null;
        #end
    }

    @:native("::SDL_RemoveTrayEntry")
    public static inline extern function removeEntry(entry:TrayEntryHandle):Void {}

    public static inline function insertEntry(menu:TrayMenuHandle, pos:Int, label:String, flags:TrayEntryFlags):TrayEntryHandle {
        #if cpp
        var ptr = label != null ? NativeString.c_str(label) : cast null;
        return sdl_insertTrayEntryAt(menu, pos, ptr, flags);
        #else
        return null;
        #end
    }

    public static inline function setEntryLabel(entry:TrayEntryHandle, label:String):Void {
        #if cpp
        var ptr = label != null ? NativeString.c_str(label) : cast null;
        sdl_setTrayEntryLabel(entry, ptr);
        #end
    }

    public static inline function getEntryLabel(entry:TrayEntryHandle):String {
        #if cpp
        var pointer = sdl_getTrayEntryLabel(entry);
        return NativeString.fromPointer(pointer);
        #else
        return null;
        #end
    }

    @:native("::SDL_SetTrayEntryChecked")
    public static inline extern function setEntryChecked(entry:TrayEntryHandle, checked:Bool):Void {}

    @:native("::SDL_GetTrayEntryChecked")
    public static inline extern function getEntryChecked(entry:TrayEntryHandle):Bool {
        return false;
    }

    @:native("::SDL_SetTrayEntryEnabled")
    public static inline extern function setEntryEnabled(entry:TrayEntryHandle, enabled:Bool):Void {}

    @:native("::SDL_GetTrayEntryEnabled")
    public static inline extern function getEntryEnabled(entry:TrayEntryHandle):Bool {
        return false;
    }

    @:native("::SDL_SetTrayEntryCallback")
    public static inline extern function setEntryCallback(entry:TrayEntryHandle, callback:TrayCallback, userdata:RawPointer<cpp.Void>):Void {}

    @:native("::SDL_ClickTrayEntry")
    public static inline extern function clickEntry(entry:TrayEntryHandle):Void {}

    @:native("::SDL_DestroyTray")
    public static inline extern function destroy(tray:TrayHandle):Void {}

    @:native("::SDL_GetTrayEntryParent")
    public static inline extern function getEntryParent(entry:TrayEntryHandle):TrayMenuHandle {
        return null;
    }

    @:native("::SDL_GetTrayMenuParentEntry")
    public static inline extern function getMenuParentEntry(menu:TrayMenuHandle):TrayEntryHandle {
        return null;
    }

    @:native("::SDL_GetTrayMenuParentTray")
    public static inline extern function getMenuParentTray(menu:TrayMenuHandle):TrayHandle {
        return null;
    }

    @:native("::SDL_UpdateTrays")
    public static inline extern function update():Void {}

    #if cpp
    @:native("::SDL_CreateTray")
    private static inline extern function sdl_createTray(icon:RawPointer<cpp.Void>, tooltip:ConstPointer<Char>):TrayHandle {
        return null;
    }

    @:native("::SDL_SetTrayTooltip")
    private static inline extern function sdl_setTrayTooltip(tray:TrayHandle, tooltip:ConstPointer<Char>):Void {}

    @:native("::SDL_GetTrayEntries")
    private static inline extern function sdl_getTrayEntries(menu:TrayMenuHandle, count:RawPointer<Int>):RawPointer<TrayEntryHandle> {
        return null;
    }

    @:native("::SDL_InsertTrayEntryAt")
    private static inline extern function sdl_insertTrayEntryAt(menu:TrayMenuHandle, pos:Int, label:ConstPointer<Char>, flags:TrayEntryFlags):TrayEntryHandle {
        return null;
    }

    @:native("::SDL_SetTrayEntryLabel")
    private static inline extern function sdl_setTrayEntryLabel(entry:TrayEntryHandle, label:ConstPointer<Char>):Void {}

    @:native("::SDL_GetTrayEntryLabel")
    private static inline extern function sdl_getTrayEntryLabel(entry:TrayEntryHandle):ConstPointer<Char> {
        return null;
    }
    #end
}

/* ========================================================================= */
/* Opaque Object Handles & Callbacks                                         */
/* ========================================================================= */

/**
 * Opaque handle representing a system tray icon (`SDL_Tray`).
 */
typedef TrayHandle = RawPointer<cpp.Void>;

/**
 * Opaque handle representing a menu attached to a tray icon (`SDL_TrayMenu`).
 */
typedef TrayMenuHandle = RawPointer<cpp.Void>;

/**
 * Opaque handle representing an item within a tray menu (`SDL_TrayEntry`).
 */
typedef TrayEntryHandle = RawPointer<cpp.Void>;

/**
 * Callback triggered when a tray entry is clicked (`SDL_TrayCallback`).
 */
typedef TrayCallback = cpp.Callable<(userdata:RawPointer<cpp.Void>, entry:TrayEntryHandle) -> Void>;

/* ========================================================================= */
/* Enums & Abstract Flags                                                   */
/* ========================================================================= */

/**
 * Flags controlling tray entry behaviors and styling (`SDL_TrayEntryFlags`).
 */
enum abstract TrayEntryFlags(UInt32) from UInt32 to UInt32 {
    var SDL_TRAYENTRY_BUTTON = 0x00000000;
    var SDL_TRAYENTRY_CHECKBOX = 0x00000001;
    var SDL_TRAYENTRY_SUBMENU = 0x00000002;
    var SDL_TRAYENTRY_DISABLED = 0x00000004;
    var SDL_TRAYENTRY_CHECKED = 0x00000008;
}