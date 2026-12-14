package sdl.macro;

#if macro
import haxe.macro.Expr;
import haxe.macro.Context;
import haxe.macro.Compiler;

class Init {
	public static macro function getEndianness() {
		if (Compiler.getDefine("BIG_ENDIAN"))
			return macro null;

		Compiler.define("LITTLE_ENDIAN");

		return macro null;
	}

	public static macro function fixStart() {
		#if !display
		var config = Compiler.getConfiguration();
		if (config == null) {
			return macro $v{false};
		}

		if (config.mainClass == null) {
			return macro $v{false};
		}

		var module = Context.getModule(config.mainClass.name);
		for (type in module) {
			switch (type) {
				case TInst(t, params):
					if (t.get().name != config.mainClass.name)
						continue;

					var param = macro $v{"#undef main"};
					var params:Array<Expr> = [param];
					t.get().meta.add(":cppFileCode", params, Context.currentPos());
					t.get().meta.add(":headerCode", params, Context.currentPos());
					break;
				default:
					continue;
			}
		}
		#end

		return macro $v{true};
	}
}
#end
