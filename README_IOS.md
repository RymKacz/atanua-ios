# Atanua for iPad (Metal port)

The project builds with the iOS simulator toolchain and uses SDL3 for input/window
management plus Metal for rendering and presentation.

## Build (on a Mac with Xcode and CMake >= 3.21)

1. SDL3:
   `git clone --depth 1 https://github.com/libsdl-org/SDL.git third_party/SDL3`
2. Game data: the `data/` folder (fonts, textures) is committed in this repo.
3. Generate the Xcode project:
   `cmake -G Xcode -S . -B build -DCMAKE_SYSTEM_NAME=iOS -DCMAKE_OSX_DEPLOYMENT_TARGET=15.0`
4. `open build/Atanua.xcodeproj`, select the Atanua target > Signing & Capabilities,
   choose your Team, pick your iPad, press Run.
   (Free Apple ID = app expires after 7 days; paid developer account = 1 year.)

## What changed

- `src/ios/ios_compat.h`  SDL 1.2 -> SDL3 shims, Metal compatibility API, retina scaling
- `src/ios/ios_metal.mm`  Metal renderer and a fixed-function compatibility layer for the existing call sites
- `src/ios/ios_dialogs.mm`  UIKit save / load / confirm dialogs; files live in the app's
  Documents folder, visible in the Files app (`.atanua` files)
- `src/core/main.cpp`     SDL3 Metal window, touch handling, Select/Clone/Rotate buttons
- `src/core/nativefunctions.cpp`  iOS branch; plugins (dll loading) disabled
- `src/basecode/toolkit.cpp`, `toolkit.h`, `AtanuaConfig.cpp`  small iOS guards

GLee and OpenGL ES are no longer used; the Quit button is removed on iOS.

## Touch controls

- One finger: left mouse (tap buttons, drag chips, drag wires, drag background to pan)
- Long press (0.6 s, no movement): right click / cancel
- Two fingers: pinch to zoom, drag to pan
- Select / Clone toggle buttons in the top bar replace holding Shift / Ctrl
- Rotate button rotates the selected chip
- Hardware keyboard shortcuts (Cmd or Ctrl + S/L/Z/Y/...) work if a keyboard is attached

## Text entry and settings

- Tapping a Label chip opens the on-screen keyboard (Return = new line); it closes when focus leaves.
- `atanua.xml` (settings, user name) is created in the app's Documents folder on first launch and can be
  edited from the Files app; changes apply on next launch.

## Known gaps and risks

- Audio chip uses an SDL3 audio stream with a pull callback.
- The whole UI is scaled by screen width / 880 (clamped 0.85-1.5): ~1.36x on an 11" iPad in landscape,
  slightly shrunk in portrait so the toolbar fits. iPhone screens are too narrow for the toolbar.
- The compatibility layer preserves the small fixed-function subset used by Atanua. It captures the legacy draw
  calls, then replays triangles, lines, textures (with the app's own mip levels), blending and scissors in order
  on Metal into a 4x MSAA target (antialiased wires); toolkit/core sources
  remain unchanged. It is intentionally not a general OpenGL implementation.
