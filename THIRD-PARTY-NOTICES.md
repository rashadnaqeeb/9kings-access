# Third-Party Notices

9 Kings Access itself is under the MIT license (`LICENSE`). A release also contains the software
below, each under its own license. The license texts are in the `licenses` folder of this
repository, and in `BepInEx/plugins/NineKingsAccess/licenses` in a release.

## WrathAccess

Parts of the mod's own code (the menus, settings, input and speech framework) come from
WrathAccess, also known as Darkvision, a screen-reader mod for Pathfinder: Wrath of the Righteous.
They were changed for this game.

- Copyright (c) 2026 Bradley Renshaw
- License: zlib, `LICENSE-WrathAccess.txt`.

## Loadstar

Native speech and audio library (`libloadstar.dylib` on the Mac, `loadstar.dll` on Windows), built
from Loadstar source with a change that loads every Prism plugin under
`~/Library/Application Support/*/prism/` on the Mac. The C# bindings in `src/Audio/Loadstar/` are
vendored from its `bindings/csharp`.

- Source: https://github.com/bradjrenshaw/loadstar
- License: MIT, `LICENSE-Loadstar.txt`.
- It contains miniaudio (public domain or MIT No Attribution, `LICENSE-miniaudio.txt`), libloading
  (ISC, `LICENSE-libloading.txt`), and windows-rs, rtrb and the Rust standard library (Apache-2.0,
  `prism/simdutf/apache-2.0.txt`).

## Prism

Screen-reader and text-to-speech library (`libprism.dylib` on the Mac, `prism.dll` on Windows: the
v0.18.3 release build), used for speech output. Redistributed unmodified; under the MPL-2.0, its
source is available from the repository below.

- Copyright the Prism authors.
- Source: https://github.com/ethindp/prism
- License: Mozilla Public License 2.0, `prism/prism/mpl-2.0.txt`. `prism/NOTICE` lists the software
  inside Prism, and the other folders under `prism` hold their licenses.

## BepInEx and Unity Doorstop, on the Mac

The mod loader, redistributed unmodified from the release zip `BepInEx_macos_universal_5.4.23.6.zip`:
BepInEx 5 (`BepInEx/core`) with Unity Doorstop's `libdoorstop.dylib`.

- Source: https://github.com/BepInEx/BepInEx and https://github.com/NeighTools/UnityDoorstop
- License: LGPL-2.1 for both, `LICENSE-BepInEx.txt`.
- Inside it: HarmonyX (MIT, `LICENSE-Harmony.txt` and `LICENSE-HarmonyX.txt`,
  https://github.com/BepInEx/HarmonyX), MonoMod (MIT, `LICENSE-MonoMod.txt`,
  https://github.com/MonoMod/MonoMod) and Mono.Cecil (MIT, `LICENSE-Mono.Cecil.txt`,
  https://github.com/jbevain/cecil).

## BepInEx and Unity Doorstop, on Windows

The mod loader, redistributed unmodified from the bleeding-edge release zip
`BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.793.zip` (build 793, commit dbc82f0, from
https://builds.bepinex.dev/projects/bepinex_be): BepInEx 6 for IL2CPP (`BepInEx/core`) with Unity
Doorstop's `winhttp.dll` and its own .NET 6 runtime (`dotnet`).

- Source: https://github.com/BepInEx/BepInEx and https://github.com/NeighTools/UnityDoorstop
- License: LGPL-2.1, `LICENSE-BepInEx.txt`.
- Inside it, among others: Il2CppInterop (LGPL-3.0, `LICENSE-Il2CppInterop.txt`,
  https://github.com/BepInEx/Il2CppInterop), HarmonyX, MonoMod and Mono.Cecil (MIT, as above),
  Cpp2IL and LibCpp2IL (MIT), AsmResolver (MIT), Iced (MIT), Dobby (Apache-2.0), and the .NET 6
  runtime (MIT, Microsoft). Their sources and license texts are at the addresses BepInEx's
  repository gives.

## Development only

These are never in a release.

### Roslyn

The C# compiler and scripting API (`Microsoft.CodeAnalysis*.dll`, version 4.4.0, from NuGet). On
Windows it takes Mono.CSharp's place in the optional Debug-only dev server. It is installed only
with a Debug build and is not in this repository.

- Copyright .NET Foundation and Contributors.
- Source: https://github.com/dotnet/roslyn
- License: MIT.

### Mono.CSharp

C# compiler as a service (`vendor/Mono.CSharp.dll`), used only by the optional Debug-only dev
server on the Mac.

- Copyright Microsoft Corporation, Xamarin Inc., and the Mono project contributors.
- Source: https://github.com/mono/mono
- License: MIT/X11.

```
Permission is hereby granted, free of charge, to any person obtaining a copy of this
software and associated documentation files (the "Software"), to deal in the Software
without restriction, including without limitation the rights to use, copy, modify,
merge, publish, distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to the following
conditions:

The above copyright notice and this permission notice shall be included in all copies
or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE
OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
```
