package sdl;

#if cpp
import cpp.NativeString;
import cpp.Char;
import cpp.ConstPointer;
import cpp.RawPointer;
#end

#if SDL_LOCALE
class Locale {
    
    public static function getLanguages() {
        var count:Int = 0;
        var ptrC = RawPointer.addressOf(count);

        var languages:Array<Language> = [];

        var structs = getPrefered(ptrC.raw);
        if (structs != null && count != 0)
        {
            var struct:SDL_Locale = null;
            for (i in 0...count)
            {
                struct = structs.at(i).value;
                languages.push({
                    name: NativeString.fromPointer(struct.language),
                    region: struct.country != null ? NativeString.fromPointer(struct.country) : null
                });
            }
        }
        else
        {
            languages.push({
                name: "en",
                region: null
            });
        }

        return languages;
    }

    @:native("::SDL_GetPreferredLocales")
    private static extern function getPrefered(count:RawPointer<Int>):RawPointer<RawPointer<cpp.Struct<SDL_Locale>>>;
}

typedef Language = {
    var name:String;
    var ?region:String;
} 

#if cpp
@:native("::SDL_Locale")
@:structAccess
private typedef SDL_Locale = {
    var language:ConstPointer<Char>;
    var country:ConstPointer<Char>;
}
#end
#end