package sdl;

#if cpp
import cpp.NativeString;
import cpp.ConstPointer;
import cpp.Char;
import cpp.UInt64;
#end

class CpuInfo {
    @:native("::SDL_GetNumLogicalCPUCores")
    public static extern function getNumLogicalCPUCores():Int;

    @:native("::SDL_GetCPUCacheLineSize")
    public static extern function getCPUCacheLineSize():Int;

    @:native("::SDL_HasAltiVec")
    public static extern function hasAltiVec():Bool;

    @:native("::SDL_HasMMX")
    public static extern function hasMMX():Bool;

    @:native("::SDL_HasSSE")
    public static extern function hasSSE():Bool;

    @:native("::SDL_HasSSE2")
    public static extern function hasSSE2():Bool;

    @:native("::SDL_HasSSE3")
    public static extern function hasSSE3():Bool;

    @:native("::SDL_HasSSE41")
    public static extern function hasSSE41():Bool;

    @:native("::SDL_HasSSE42")
    public static extern function hasSSE42():Bool;

    @:native("::SDL_HasAVX")
    public static extern function hasAVX():Bool;

    @:native("::SDL_HasAVX2")
    public static extern function hasAVX2():Bool;

    @:native("::SDL_HasAVX512F")
    public static extern function hasAVX512F():Bool;

    @:native("::SDL_HasARMSIMD")
    public static extern function hasARMSIMD():Bool;

    @:native("::SDL_HasNEON")
    public static extern function hasNEON():Bool;

    @:native("::SDL_HasLSX")
    public static extern function hasLSX():Bool;

    @:native("::SDL_HasLASX")
    public static extern function hasLASX():Bool;

    @:native("::SDL_GetSystemRAM")
    public static extern function getSystemRAM():Int;

    @:native("::SDL_GetSystemPageSize")
    public static extern function getSystemPageSize():Int;

    @:native("::SDL_QuitCPUInfo")
    public static extern function quitCPUInfo():Void;

    @:native("::SDL_GetCPUFeatures")
    public static extern function getCPUFeatures():CpuFeatures;

    public static inline function cpuFeatureMaskFromHint(hint:String):CpuFeatures {
        var ptr = NativeString.c_str(hint);
        return sdl_cpuFeatureMaskFromHint(ptr);
    }

    public static inline function getCPUType():String {
        #if cpp
        var pointer = sdl_getCPUType();
        return NativeString.fromPointer(pointer);
        #else
        return null;
        #end
    }

    public static inline function getSIMDAlignment():Int {
        #if cpp
        return sdl_getSIMDAlignment();
        #else
        return 0;
        #end
    }

    #if cpp
    @:native("::SDL_GetSIMDAlignment")
    private static extern function sdl_getSIMDAlignment():Int;

    @:native("::SDL_CPUFeatureMaskFromHint")
    private static extern function sdl_cpuFeatureMaskFromHint(hint:ConstPointer<Char>):CpuFeatures;

    @:native("::SDL_GetCPUType")
    private static extern function sdl_getCPUType():ConstPointer<Char>;
    #end
}

/**
 * CPU feature flags mask representation.
 */
enum abstract CpuFeatures(UInt64) from UInt64 to UInt64 {
    var SDL_CPU_ALTIVEC = 0x00000001;
    var SDL_CPU_MMX     = 0x00000002;
    var SDL_CPU_SSE     = 0x00000004;
    var SDL_CPU_SSE2    = 0x00000008;
    var SDL_CPU_SSE3    = 0x00000010;
    var SDL_CPU_SSE41   = 0x00000020;
    var SDL_CPU_SSE42   = 0x00000040;
    var SDL_CPU_AVX     = 0x00000080;
    var SDL_CPU_AVX2    = 0x00000100;
    var SDL_CPU_NEON    = 0x00000200;
    var SDL_CPU_AVX512F = 0x00000400;
    var SDL_CPU_ARMSIMD = 0x00000800;
    var SDL_CPU_LSX     = 0x00001000;
    var SDL_CPU_LASX    = 0x00002000;
}