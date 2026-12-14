package sdl;

import cpp.UInt32;
import cpp.ConstStar;
import cpp.RawPointer;

@:structAccess
@:native("SDL_RWLock")
typedef SDL_RWLock = {}

@:structAccess
@:native("SDL_HashItem")
typedef SDL_HashItem =
{
    key:ConstStar<cpp.Void>,
    value:ConstStar<cpp.Void>,
    probe_len:UInt32,
}

typedef SDL_HashCallback = cpp.Callable<RawPointer<cpp.Void> -> ConstStar<cpp.Void> -> UInt32>;
typedef SDL_HashKeyMatchCallback = cpp.Callable<RawPointer<cpp.Void> -> ConstStar<cpp.Void> -> ConstStar<cpp.Void> -> Bool>;
typedef SDL_HashDestroyCallback = cpp.Callable<RawPointer<cpp.Void> -> ConstStar<cpp.Void> -> ConstStar<cpp.Void> -> Void>;

@:structAccess
@:native("SDL_HashTable")
typedef SDL_HashTable =
{
    lock:RawPointer<SDL_RWLock>, // NULL if not created threadsafe
    table:RawPointer<SDL_HashItem>,
    hash:SDL_HashCallback,
    keymatch:SDL_HashKeyMatchCallback,
    destroy:SDL_HashDestroyCallback,
    userdata:RawPointer<cpp.Void>,
    hash_mask:UInt32,
    max_probe_len:UInt32,
    num_occupied_slots:UInt32,
}