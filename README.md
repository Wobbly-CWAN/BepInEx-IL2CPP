# BepInEx-IL2CPP for Wobbly Life (PC Game Pass)

The BepInEx 6 loader that CWAN installs into the PC Game Pass (IL2CPP) edition of Wobbly Life: BepInEx 6.0.0-be.794 (commit 54792c7) with the four Il2CppInterop DLLs replaced by Wobbly-CWAN's fork (https://github.com/Wobbly-CWAN/Il2CppInterop, commit 9c80150), plus a BepInEx.cfg with the console window off (clicking it can freeze the game).

Install it through CWAN (catalog id `BepInEx-IL2CPP`); mods for Game Pass depend on it.

The first start after installing needs internet once and takes about a minute: BepInEx downloads Unity's base libraries from unity.bepinex.dev and generates its interop assemblies from the game into `BepInEx/interop`. Neither can be shipped here.

## Building

`./build.sh` downloads the pinned upstream zip (`pins.env`), checks its sha256, swaps in the fork's DLLs, adds `config/` and `licenses/`, checks every file against `expected/package.sha256`, and writes `dist/BepInEx-IL2CPP-<version>.zip`. Releases carry the zip that was tested on the game, and a copy of the upstream zip.

## Licences

The scripts here are LGPL-3.0. The package's components keep their own licences: see `licenses/NOTICE.md` (BepInEx and UnityDoorstop LGPL-2.1, Il2CppInterop LGPL-3.0, the .NET runtime and most libraries MIT, dobby Apache-2.0).
