# Atanua for iPad

*[Polska wersja poniżej](#atanua-na-ipada)*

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

---

# Atanua na iPada

**To nieoficjalny fork [Atanua](https://github.com/jarikomppa/atanua)**, symulatora układów logicznych
w czasie rzeczywistym autorstwa **Jariego Komppy**, przeniesiony na iPada. Wszystkie zasługi za sam
symulator należą do oryginalnego autora. Ten port nie jest z nim powiązany ani przez niego zatwierdzony.

Oryginalne README projektu jest zachowane jako [README_ORIGINAL.md](README_ORIGINAL.md).

## Co zmienia ten fork

Wersja desktopowa działa na SDL 1.2 i OpenGL 1.x. Ten fork uruchamia ją natywnie na iPadOS:

- **Rendering na Metalu.** Niewielka warstwa zgodności (`src/ios/ios_metal.mm`) zapisuje stare
  wywołania OpenGL i odtwarza je na Metalu, w natywnej rozdzielczości retina, z 4x MSAA (gładkie kable)
  i mipmapami. Kod symulatora i interfejsu pozostaje nietknięty.
- **SDL3** zamiast SDL 1.2 do obsługi okna, wejścia i dźwięku.
- **Sterowanie dotykiem:** tapnięcie, przeciąganie, długie przytrzymanie = prawy klik, szczypanie do
  zoomu, przesuwanie dwoma palcami oraz przyciski Select / Clone / Rotate zamiast Shift / Ctrl.
- **Klawiatura ekranowa** do edycji chipów Label.
- **Integracja z aplikacją Pliki:** projekty (`.atanua`) i ustawienia (`atanua.xml`) są w folderze
  Documents aplikacji.
- **Interfejs skalowany** do ekranu iPada.
- Natywne wtyczki (DLL) są wyłączone, bo iOS na nie nie pozwala.

Status: wczesna alfa. Działa na prawdziwym iPadzie, ale mogą się trafić niedoróbki.

## Instalacja

Pobierz plik `.ipa` z [Releases](../../releases). Jest niepodpisany, więc podpisz go i zainstaluj
własnym Apple ID przez [Sideloadly](https://sideloadly.io) albo [AltStore](https://altstore.io).
Z darmowym Apple ID aplikacja wygasa po 7 dniach i trzeba ją zainstalować ponownie.

Wymaga iPadOS 15 lub nowszego.

## Budowanie ze źródeł

Kroki budowania (Xcode, CMake, SDL3), sterowanie dotykiem i znane braki opisuje
[README_IOS.md](README_IOS.md) (po angielsku).

## Licencja

Atanua jest rozpowszechniana na licencji zlib, zobacz [LICENSE](LICENSE). Zgodnie z wymogiem licencji
jest to **zmieniona wersja**, wyraźnie oznaczona jako taka: nie jest to oryginalne oprogramowanie.

Kod zewnętrzny: SDL3 (zlib), TinyXML (zlib), stb_image (domena publiczna).
