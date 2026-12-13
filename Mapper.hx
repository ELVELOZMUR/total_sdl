package;

import haxe.ds.StringMap;
import sys.io.File;
import haxe.io.Path;
import sys.FileSystem;

using StringTools;

class Mapper {
	static var directoryToScan = "sdl/sdl_src";

	static var savedFiles:DefineMap;

	public static var storedDefines:Array<String> = [
		"windows",
		"android",
		"vita",
		"emscripten",
		"linux",
		"unix",
		"ps2",
		"vita",
		"psp",
		"wayland",
		"x11",
		"directx",
		"vulkan",
		"opengl",
		"hidapi",
		"camera",
		"audio",
		"video",
		"render",
		"gpu",
		"joystick",
		"haptic",
		"power",
		"wasapi",
		"directsound",
		"openes",
		"haiku",
		"openbsd",
		"ngage",
		"gdk",
		"freebsd",
		"cocoa",
		"posix",
		"riscos",
		"n3ds",
		"metal",
		"ios",
		"macos",
		"bsd",
		"apple",
		"mac",
		"netbsd",
		"darwin",
		"d3d12",
		"dialog",
		"locale",
		"sensor",
		"virtual",
		"vivante",
		"qnx",
		"raspberry",
		"kmsdrm",
		"pulseaudio",
		"pipewire",
		"openslES",
		"sndio",
		"openvr",
		"direct3d",
		"direct3d11",
		"direct3d12",
		"opengles2",
		"vitagxm",
		"mediafoundation",
		"v4l2",
		"jack",
		"aaudio",
		"alsa",
		"dsp",
		"disk"
	];

	public static function main() {
		savedFiles = {
			files: [],
			defines: []
		}

		scan(directoryToScan, [], "");

		trace("========================");
		trace("Generating XML..........");
		trace("========================");

		var xml = Xml.createElement("files");
		xml.set("dir", "${this_dir}/sdl/sdl_src");

		for (file in savedFiles.files) {
			var child = Xml.createElement("file");
			child.set("name", file);
			xml.addChild(child);
		}

		for (domain => define in savedFiles.defines) {
			addBlock(xml, define, domain);
		}

		File.saveContent("traced.xml", haxe.xml.Printer.print(xml, true));

		trace("========================");
		trace("XML GENERATED!!!");
		trace("========================");
	}

	public static function addBlock(xml:Xml, defines:DefineMap, domain:String) {
		var block = Xml.createElement("section");
		block.set("if", domain);

		for (file in defines.files) {
			var child = Xml.createElement("file");
			child.set("name", file);
			block.addChild(child);
		}

		for (domain => define in defines.defines)
			addBlock(block, define, domain);

		xml.addChild(block);
	}

	public static function scan(path:String, domains:Array<String>, part:String) {
		trace('-$path');

		var files = FileSystem.readDirectory(path);

		var extension:String = "";
		var fullPath:String = "";
		for (file in files) {
			extension = Path.extension(file);
			fullPath = path + "/" + file;

			if (FileSystem.isDirectory(fullPath)) {
				var indexOf = storedDefines.indexOf(file);
				if (indexOf != -1) {
					var domainNew = domains.copy();
					domainNew.push(file);
					scan(fullPath, domainNew, part + file + "/");
				} else {
					scan(fullPath, domains, part + file + "/");
				}
			} else if (extension == "c" || extension == "h") {
				if (domains.length == 0) {
					savedFiles.files.push(part + file);
				} else {
					var map:DefineMap = savedFiles;
					for (domain in domains) {
						if (!map.defines.exists(domain)) {
							map.defines.set(domain, {
								files: [],
								defines: []
							});
						}

						map = map.defines.get(domain);
					}

					if (map != null)
						map.files.push(part + file);
				}
			}
		}
	}
}

typedef DefineMap = {
	files:Array<String>,
	defines:Map<String, DefineMap>,
}

typedef OneOfTwo<T, K> = Dynamic;
