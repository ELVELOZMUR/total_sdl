package sdl;

#if cpp
import cpp.RawPointer;
#end

#if SDL_POWER
class Power {
	public static inline function getPowerInfo():PowerInfo {
		var seconds:Int = 0;
		var percentage:Int = 0;
		var ptrS = RawPointer.addressOf(seconds);
		var ptrP = RawPointer.addressOf(percentage);

		var result = SDL_getPowerInfo(ptrS.raw, ptrP.raw);

        return {
            seconds: seconds,
            percentage: percentage,
            state: result
        }
	}

	@:native("SDL_GetPowerInfo")
	private static function SDL_getPowerInfo(seconds:RawPointer<Int>, percentage:RawPointer<Int>):PowerState;
}

typedef PowerInfo = {
	seconds:Int,
	percentage:Int,
	state:PowerState
}

enum abstract PowerState(Int) {
	var ERROR = -1;
	var UNKNOWN = 0;
	var ON_BATTERY = 1;
	var NO_BATTERY = 2;
	var CHARGING = 3;
	var CHARGED = 4;
}
#end