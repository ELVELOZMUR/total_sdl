package;

import haxe.io.Bytes;
import sys.io.File;
import sys.FileSystem;
import haxe.io.Path;

using StringTools;

/**
 * This script grabs all the files in the sdl source and appends the HL_NAME and DEFINE_PRIM for each. WIP
 */
class HashlinkParser {
	static var translationMap:Map<String, String> = [
		"void" => "_VOID",
		"void*" => "_BYTES",
		"SDL_Window*" => "_ABSTRACT",
		"bool" => "_BOOL",
		"SDL_bool" => "_BOOL",
		"int" => "_int32",
		"Uint32" => "_int32",
		"Sint32" => "_int32",
		"float" => "_F32",
		"double" => "_F64",
		"Uint64" => "_I64",
		"Sint64" => "_I64",
		"char*" => "_BYTES",
		"const char*" => "_BYTES"
	];

	var DEFINE_PRIM = "#define DEFINE_PRIM(t,name,args)						DEFINE_PRIM_WITH_NAME(t,name,args,name)
#define _DEFINE_PRIM_WITH_NAME(t,name,args,realName)	C_FUNCTION_BEGIN EXPORT void *hlp_##realName( const char **sign ) { *sign = _FUN(t,args); return (void*)(&HL_NAME(name)); } C_FUNCTION_END

#if !defined(HL_NAME)
#	define HL_NAME(p)					p
#	ifdef LIBHL_EXPORTS
#		define HL_PRIM				EXPORT
#		undef DEFINE_PRIM
#		define DEFINE_PRIM(t,name,args)						_DEFINE_PRIM_WITH_NAME(t,hl_##name,args,name)
#		define DEFINE_PRIM_WITH_NAME						_DEFINE_PRIM_WITH_NAME
#	else
#		define HL_PRIM
#		define DEFINE_PRIM_WITH_NAME(t,name,args,realName)
#	endif
#elif defined(LIBHL_STATIC)
#	ifdef __cplusplus
#		define	HL_PRIM				extern \"C\"
#	else
#		define	HL_PRIM
#	endif
#define DEFINE_PRIM_WITH_NAME(t,name,args,realName)
#else
#	ifdef __cplusplus
#		define	HL_PRIM				extern \"C\" EXPORT
#	else
#		define	HL_PRIM				EXPORT
#	endif
#	define DEFINE_PRIM_WITH_NAME	_DEFINE_PRIM_WITH_NAME
#endif";

	public static var sourceFolder = "sdl_src/src";

	public static var outputFolder = "hashLink/";

	public static var filesToParse:Array<String> = [];

	public static function main() {
		// discover all files
		checkPath(sourceFolder);

		for (file in filesToParse)
			parseFile(file);
	}

	public static function parseFile(path:String) {
		var index = 0;
		var newFileText = new StringBuf();
		var brackets = 0;

		var textBuffer = Bytes.alloc(512);
		var textSize = 0;
		var text = File.getContent(path);
		var char:Int;
		var line = 0;
		var column = 0;
		while (index < text.length) {
			char = text.fastCodeAt(index);

			switch (char)
			{
				case "\n".code:
					line++;
					column = 0;
				case "{".code:
					brackets++;
				case "}".code:
					brackets--;
					if (brackets == -1)
					{
						Sys.println('ERROR: A closing bracket without a opening one matching it. Ln: $line, Col: $column');
						return;
					}
				case "#".code:
					//this is certainly a include
					if (column == 0)
					{
						var secondChar:Int;
						while (index < text.length)
						{
							secondChar = text.fastCodeAt(index);
							switch (secondChar)
							{
								case " ".code:
									break;
								case "\t".code:
									break;
								case "\n".code:
									break;
								case "\r".code:
									break;
							}

							index++;
						}
					}
					else
					{
						textBuffer.setInt32(textSize, char);
					}
				case "(".code:
				case ")".code:
			}

			column++;
			index++;
		}
	}

	public static function checkPath(path:String) {
		var files = FileSystem.readDirectory(path);

		var newPath = "";
		for (file in files) {
			newPath = '$path/$file';
			if (Path.extension(file) == "")
				filesToParse.push(newPath);
			else
				checkPath(newPath);
		}
	}
}
