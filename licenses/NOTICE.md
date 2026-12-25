# Notices for BepInEx-IL2CPP

The components of this package keep their own licences. The texts are in this folder. `BepInEx/core` and `dotnet` come unchanged from BepInEx's own build 6.0.0-be.794, except the four Il2CppInterop DLLs.

| Component | Files | Version or commit | Licence (text) | Source |
|---|---|---|---|---|
| BepInEx | `BepInEx/core/BepInEx.*` (dll, xml, config), `BepInEx/config/BepInEx.cfg` (its defaults, console off), `changelog.txt` | 6.0.0-be.794, commit 54792c7 | LGPL-2.1 (`BepInEx.txt`) | https://github.com/BepInEx/BepInEx |
| UnityDoorstop | `winhttp.dll`, `doorstop_config.ini`, `.doorstop_version` | 4.6.0 | LGPL-2.1 (`UnityDoorstop.txt`) | https://github.com/NeighTools/UnityDoorstop |
| Il2CppInterop | `BepInEx/core/Il2CppInterop.*.dll` | modified: built from https://github.com/Wobbly-CWAN/Il2CppInterop at 7e9918d (upstream 0d422e3 plus 10 commits, listed in that repo's history) | LGPL-3.0 (`Il2CppInterop.txt`, `GPL-3.0.txt`) | https://github.com/Wobbly-CWAN/Il2CppInterop |
| .NET runtime | `dotnet/*` | 6.0.7 | MIT (`dotnet-runtime.txt`, `dotnet-runtime-THIRD-PARTY-NOTICES.txt`) | https://github.com/dotnet/runtime |
| HarmonyX | `BepInEx/core/0Harmony.dll` | 2.10.2 | MIT (`HarmonyX.txt`) | https://github.com/BepInEx/HarmonyX |
| MonoMod | `BepInEx/core/MonoMod.*.dll` | Backports 1.1.2, ILHelpers 1.1.0, RuntimeDetour and Utils 22.7.31.1 | MIT (`MonoMod.txt`) | https://github.com/MonoMod/MonoMod |
| Cpp2IL (with LibCpp2IL and WasmDisassembler) | `BepInEx/core/Cpp2IL.Core.dll`, `BepInEx/core/LibCpp2IL.dll`, `BepInEx/core/WasmDisassembler.dll` | 2022.1.0-development.1772 | MIT (`Cpp2IL.txt`) | https://github.com/SamboyCoding/Cpp2IL |
| StableNameDotNet | `BepInEx/core/StableNameDotNet.dll` (used by `Cpp2IL.Core.dll`) | 0.1.0-development.1772 | MIT (`StableNameDotNet.txt`) | https://github.com/SamboyCoding/Cpp2IL |
| Disarm | `BepInEx/core/Disarm.dll` | 2022.1.0-master.117 | MIT (`Disarm.txt`) | https://github.com/SamboyCoding/Disarm |
| AsmResolver | `BepInEx/core/AsmResolver*.dll` | 6.0.1 | MIT (`AsmResolver.txt`) | https://github.com/Washi1337/AsmResolver |
| AssetRipper.Primitives | `BepInEx/core/AssetRipper.Primitives.dll` | 3.2.0 | MIT (`AssetRipper.Primitives.txt`) | https://github.com/AssetRipper/AssetRipper.Primitives |
| AssetRipper.CIL | `BepInEx/core/AssetRipper.CIL.dll` | 1.3.2 | MIT (`AssetRipper.CIL.txt`) | https://github.com/AssetRipper/AssetRipper.CIL |
| Iced | `BepInEx/core/Iced.dll` | 1.21.0 | MIT (`Iced.txt`) | https://github.com/icedland/iced |
| Capstone.NET | `BepInEx/core/Gee.External.Capstone.dll` | 2.3.2 | MIT (`Capstone.NET.txt`) | https://github.com/9ee1/Capstone.NET |
| TerraFX.Interop.Windows | `BepInEx/core/TerraFX.Interop.Windows.dll` | 10.0.22621.2 | MIT (`TerraFX.Interop.Windows.txt`) | https://github.com/terrafx/terrafx.interop.windows |
| Mono.Cecil | `BepInEx/core/Mono.Cecil*.dll` | 0.11.4 | MIT (`Mono.Cecil.txt`) | https://github.com/jbevain/cecil |
| SemanticVersioning | `BepInEx/core/SemanticVersioning.dll` | 2.0.2 | MIT (`SemanticVersioning.txt`) | https://github.com/adamreeve/semver.net |
| Dobby | `BepInEx/core/dobby.dll` | as shipped in be.794 | Apache-2.0 (`Dobby.txt`) | https://github.com/jmpews/Dobby |

`BepInEx/licenses/*` are the licence texts and this file.
