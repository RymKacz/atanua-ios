# Atanua for iPad

**This is an unofficial fork of [Atanua](https://github.com/jarikomppa/atanua)**, the real-time logic
simulator by **Jari Komppa**, ported to iPad. All credit for the simulator itself goes to the original
author. This port is not affiliated with or endorsed by him.

The original project's README is kept as [README_ORIGINAL.md](README_ORIGINAL.md).

## What this fork changes

The desktop version runs on SDL 1.2 and OpenGL 1.x. This fork makes it run natively on iPadOS:

- **Metal rendering.** A small compatibility layer (`src/ios/ios_metal.mm`) records the legacy
  OpenGL calls and replays them on Metal, with native retina resolution, 4x MSAA (smooth wires)
  and mipmapped textures. The simulator and UI code stay untouched.
- **SDL3** instead of SDL 1.2 for windowing, input and audio.
- **Touch controls:** tap, drag, long press = right click, pinch to zoom, two-finger pan, and
  on-screen Select / Clone / Rotate buttons in place of Shift / Ctrl.
- **On-screen keyboard** for editing Label chips.
- **Files app integration:** projects (`.atanua`) and settings (`atanua.xml`) live in the app's
  Documents folder.
- **UI scaled** to fit the iPad screen.
- Native plugins (DLLs) are disabled because iOS does not allow them.

Status: early alpha. It works on a real iPad, but expect rough edges.

## Install

Download the `.ipa` from [Releases](../../releases). It is unsigned, so sign and install it
with your own Apple ID using [Sideloadly](https://sideloadly.io) or [AltStore](https://altstore.io).
With a free Apple ID the app expires after 7 days and has to be reinstalled.

Requires iPadOS 15 or later.

## Build from source

See [README_IOS.md](README_IOS.md) for build steps (Xcode, CMake, SDL3), touch controls and known gaps.

## License

Atanua is distributed under the zlib license; see [LICENSE](LICENSE). As the license requires, this
is an **altered version** and is plainly marked as such: it is not the original software.

Third-party code: SDL3 (zlib), TinyXML (zlib), stb_image (public domain).
