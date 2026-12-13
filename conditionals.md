# Subsystems:

These are smaller parts of SDL of which you can chose to enable or disable based on the needs of your project. In CPP
these gains are usually in performance and binary size.

## SDL_CAMERA:
This conditional that can be 0 or 1 enables the camera drivers and class.

## SDL_AUDIO:
This conditional that can be 0 or 1 enables the audio drivers and class. This can also bring trouble because you may need
to include a library to bring audio.

## SDL_POWER:
This conditional that can be 0 or 1 enables power class.

## SDL_JOYSTICK:
This conditional that can be 0 or 1 enables SDL to be able to use joysticks.

## SDL_LOCALE:
This conditional that can be 0 or 1 enables SDL to gather the language and localization.

## SDL_SENSOR:
This conditional that can be 0 or 1 enables SDL detect and use sensors.

## SDL_HAPTIC:
This conditional that can be 0 or 1 enables SDL detect and use haptics.

## SDL_HIDAPI:
This conditional that can be 0 or 1 enables SDL to detect and use Human Interface Devices (HID).

## SDL_DIALOG:
This conditional that can be 0 or 1 enables SDL to be able to use file dialogs.

## SDL_VIDEO:
This conditional that can be 0 or 1 enables SDL to create windows and handle the low-level OS interactions.

## SDL_RENDER:
This conditional that can be 0 or 1 enables SDL to have video rendering in the screen. This can also bring trouble because you may need
to include a library to render to screen. This conditional depends on SDL_VIDEO.

## SDL_GPU:
This conditional that can be 0 or 1 enables SDL to use the GPU. This conditional depends on the SDL_VIDEO.

## SDL_TRAY:
This conditional that can be 0 or 1 enables SDL to send notifications or create small icons on the side of the task bar in windows.

## BIG_ENDIAN:
For simplicity and to make my job easier, all compilations are assumed as LITTLE_ENDIAN (due to SDL requirements). If you are trying to target <br>
something other than that, use this command "-D BIG_ENDIAN" otherwise, "LITTLE_ENDIAN" is assumed.

## OpenGL:
This conditional tells SDL to include OpenGL implementations.

## Vulkan:
This conditional tells SDL to include Vulkan implementations.