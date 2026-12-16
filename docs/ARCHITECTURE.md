# Cossacks 3 Engine Architecture (`src/`)

This document describes the architecture of the recovered and modernized Cossacks 3 engine living in `src/`. The codebase compiles cleanly for Win32 via Delphi 7.1 (`tools/build_standalone.py`) and is being ported to 64-bit Windows (`x86_64-win64`) via Free Pascal 3.2.2 + Lazarus 3.8 LCL (`tools/build_win64.py`).

## 1. Repository & Source Layout

| Directory | Files | Approx. LOC | Role |
| --- | ---: | ---: | --- |
| `src/` | 3 (`engine.dpr`, `.res`, `.drc`) | 91 | Executable entry point, PE flags, GPU exports, startup mutex, package mount |
| `src/framework/` | 119 `.pas` units | ~133,400 | OSW 3D scene/OpenGL/audio/IO framework (GLScene-derived), DelphiScript VM (`ds*`), x86/x64 JIT (`x64_*`) |
| `src/game/` | 192 `.pas`/`.inc` + 18 `.dfm`/`.lfm` | ~287,800 | Gameplay simulation, renderer tree, terrain, pathfinding, UI, scripting bindings (`XDScript*`), networking, Steam, editor forms |
| `src/vendor/` | 84 `.pas`/`.inc` (9 libraries) | ~127,400 | Third-party dependencies (`clootie-directx9`, `fastcode`, `fastmm4`, `glscene-3ds`, `glscene-audio`, `lnet`, `synedit`, `tntunicode`, `tregexpr`) |
| `src/compat/` | 10 `.pas` units | ~3,000 | Win64 FPC/LCL compatibility shims replacing legacy Delphi 7 VCL/RTL/Indy/ScktComp units |
| `src/engine_ext/` | Modular Pascal units | Growing | Act 2 modern engine extensions (Camera, Multi-Threaded Pathfinding, Mod/AI Bridge, Crash/Memory Guard, Modern Display) |
| `src/resources/` | Resource assets | — | Compiled resources, icons, and `.dfm`/`.lfm` dependencies |

---

## 2. High-Level System Architecture

```mermaid
flowchart TD
    Entry["src/engine.dpr (Entrypoint, GPU Exports, Mutex, FileIO)"]
    WinMain["src/game/WinMain.pas (TMainForm, Input, Frame Timer)"]
    Project["src/game/XProject.pas (TXProject Engine Coordinator)"]

    subgraph Framework["src/framework (OSW Platform & Core Framework)"]
        OSWScene["Scene Graph & Spatial (OSWScene, OSWOctree, OSWCadencer)"]
        OSWGL["OpenGL & Windowing (OSWOpenGL, OSWContext, OSWViewer)"]
        OSWGeo["Geometry, Shaders & Models (OSWGeometry, OSWARBProgram, OSWVectorFileObjects)"]
        OSWAudio["Audio & Virtual FS (OSWSMOpenAL, OSWPak, OSWApplicationFileIO)"]
    end

    subgraph Scripting["Scripting VM & Native JIT"]
        DSVM["DelphiScript Compiler & VM (dsPasTokenizer, dsManager, dsCompiler, dsProgram)"]
        X64JIT["Native Codegen Backend (x64_Linker, x64_Command, x64_InstrStream)"]
        GameAPI["Game Script Host & Bridges (XDMScript, XDScript*.pas)"]
    end

    subgraph Simulation["src/game (Gameplay Simulation & Services)"]
        Renderer["Game Renderer (XRenderer, TXRenderTree, XTerrain, XShadowMap, XPHDR, XFOWRender)"]
        MapWorld["Map, Grid & Topology (XMap, XWorld, XTerrainData, XTopology)"]
        Pathing["Pathfinding & Movement (XPath, TPathDataThread, XMovement, XCollisionMask)"]
        Entities["Units, Groups & Players (XGameObject, XGroup, XPlayer, XArmy, XStateMachine)"]
        AI["AI & Tactical Regions (XAIRegion, XBehaviours, XTrigger, XScenario)"]
        NetSteam["Networking, Replays & Steam (XLan, XLanPublicServer, XRecordManager, XSteamApp)"]
        CameraUI["Camera & HUD (XCamera, XCameraTrack, XGui*)"]
    end

    subgraph CompatVendor["Platform Support Layers"]
        Vendor["src/vendor/* (DirectX9, FastMM4/FastCode, 3DS, Audio, lNet, SynEdit, TNT, TRegExpr)"]
        Compat["src/compat/* (Win64 FPC Shims: ScktComp, IdUDP*, AppEvnts, JPEG, PsAPI, TlHelp32)"]
    end

    subgraph ModernExt["src/engine_ext (Act 2 Modern Extensions)"]
        ExtCam["Camera Enhancements"]
        ExtPath["MT Pathfinding Pool"]
        ExtBridge["Native Mod & AI Bridge"]
        ExtGuard["Crash & Memory Guard"]
        ExtDisp["Modern Display (XDisplayModern)"]
    end

    Entry --> WinMain
    WinMain --> Project
    Project --> Renderer
    Project --> MapWorld
    Project --> Entities
    Project --> CameraUI
    Project --> NetSteam
    Project --> GameAPI

    Renderer --> OSWScene
    Renderer --> OSWGL
    Renderer --> OSWGeo
    Project --> OSWAudio

    GameAPI --> DSVM
    DSVM --> X64JIT
    GameAPI --> Entities
    GameAPI --> MapWorld
    GameAPI --> AI

    MapWorld --> Pathing
    Entities --> Pathing
    Entities --> AI

    Framework --> Vendor
    Simulation --> Vendor
    Simulation --> Compat
    Framework --> Compat

    ModernExt -. "Act 2 Integration Hooks" .-> WinMain
    ModernExt -. "Act 2 Integration Hooks" .-> Project
    ExtPath -. "Offloaded Queries" .-> Pathing
    ExtCam -. "Smooth Control" .-> CameraUI
    ExtDisp -. "DPI / Borderless / Pacer" .-> WinMain
```

---

## 3. Entrypoint & Main Loop Lifecycle

```mermaid
flowchart LR
    Start["engine.dpr begin"]
    DEP["Win32 Only: FastMM4, FastCode, dsDep, XRegDep"]
    Mutex["CreateMutex('UnicornStartup')"]
    VFS["TOSWApplicationFileIO.LoadPackegesFromRoot"]
    Form["Application.CreateForm(TMainForm, MainForm)"]
    InitEng["TMainForm.InitEngine(DisplayMode)"]
    ProjLoad["TXProject Load (data/projects/project.main.prj)"]
    Loop["Application.Run + OnFrameTimer / TOSWCadencer"]
    Restart["gNeedRestart -> WinExec('-restart')"]

    Start --> DEP --> Mutex --> VFS --> Form --> InitEng --> ProjLoad --> Loop --> Restart
```

### Key Responsibilities
- **`src/engine.dpr`**:
  - Configures PE flags: `{$APPTYPE GUI}`, `{$SetPEFlags $20}` (`IMAGE_FILE_LARGE_ADDRESS_AWARE`), `{$IMAGEBASE $00400000}`, and 16 MB stack (`$M $F00000,$1000000` on Delphi; `{$MAXSTACKSIZE $1000000}` on FPC).
  - Exports `AmdPowerXpressRequestHighPerformance` (ordinal 2) and `NvOptimusEnablement` (ordinal 3) via `OSWGPUExport` to request discrete GPUs on hybrid laptops.
  - On 32-bit Windows (`{$IFNDEF CPUX86_64}`), initializes `FastMM4`, `FastMove`, `Fastcode`, and DEP exception handling (`dsDep`, `XRegDep`); on 64-bit FPC (`CPUX86_64`), skips 32-bit-specific memory managers and DEP workarounds in favor of the native 64-bit heap and OS security model.
  - Enforces single-instance execution via the `UnicornStartup` mutex (bypassed when launched with `-restart`), mounts game asset packages with `TOSWApplicationFileIO`, and runs `TMainForm`.
- **`src/game/WinMain.pas` (`TMainForm`)**:
  - Hosts the primary application window, `TApplicationEvents` (`src/compat/AppEvnts.pas` on Win64), and intro video playback (`XVideoPlayer`).
  - Handles low-level Win32/LCL messages (`WM_SYSCOMMAND`, `WM_HOTKEY`, `CN_KEYDOWN`/`CN_KEYUP`/`CN_CHAR`), keyboard/mouse forwarding, display mode switching (`InitEngine`), and drives ticks through `OnFrameTimer`.
  - Owns the root `Project: TXProject` instance (`MainForm.Project`).
- **`src/game/XProject.pas` (`TXProject`)**:
  - Central runtime coordinator owning the viewer (`FViewer: TXViewer`), renderer (`FRenderer: TXRender`), map (`FMap: TXMap`), players (`FPlayers: TXPlayers`), game/edit/record managers (`FGameManager`, `FEditManager`, `FRecordManager`), frame cadencer (`FCadencer: TOSWCadencer`), audio (`FSoundManager: TXSoundManager`), state machine library (`FMachineLibrary`), and user profile (`FUserProfile`).
  - Coordinates deferred map load/reset/regeneration requests, terrain raycasting (`TerrainRayCast`), display mode switches, and optional multithreaded update toggles (`FUseMultithreadedMode`, `FUseProgressPlayersThread`, `FUseProgressControlThread`).

---

## 4. Rendering & Platform Framework (`src/framework/OSW*`)

The `OSW*` layer is GSC Game World's customized descendant of **GLScene**, providing scene management, OpenGL abstractions, math/geometry, asset loaders, audio, and package I/O.

```mermaid
flowchart LR
    subgraph OSWCore["OSW Framework (src/framework)"]
        Scene["OSWScene (TOSWScene, TOSWBaseSceneObject)"]
        Cadencer["OSWCadencer (Delta-Time Progress Pump)"]
        Context["OSWContext / OSWWin32Context / OSWFullScreenViewer"]
        GL["OSWOpenGL / OSWOpenGLTokens / OSWXOpenGL"]
        Shaders["OSWARBProgram / OSWTexture / OSWTextureCombiners"]
        Meshes["OSWVectorFileObjects / OSWMesh / FileOSM / File3DS / FileMD2 / FileLWO"]
        Math["OSWGeometry / OSWGeometryBB / OSWVectorTypes / OSWVectorLists / OSWOctree"]
        AudioIO["OSWSound / OSWSMOpenAL / OSWApplicationFileIO / OSWPak / OSWSerializer"]
    end

    subgraph GameRender["Game Render Tree (src/game)"]
        XRender["XRenderer (TXRender, TXRenderTree)"]
        WorldVis["XTerrain / XWater / XWaterShader / XSkyDome / XClouds / XHorizonRender"]
        ShadowsHDR["XShadowMap / XPHDR* (Filter, Gauss, ToneMap) / XFOWRender"]
        ObjectsVis["XLODActor* / XRenderPool / XSpacePartition / XViewFrustum / XDecal"]
        FXGui["XParticleFX / XTracerFX / XHighlight / XGui* / XMiniMap / XWideFont"]
    end

    XRender --> Scene
    XRender --> WorldVis
    XRender --> ShadowsHDR
    XRender --> ObjectsVis
    XRender --> FXGui
    Scene --> Context --> GL
    WorldVis --> Shaders
    ObjectsVis --> Meshes
    ObjectsVis --> Math
    Cadencer --> Scene
```

### Subsystem Highlights
- **Scene Graph & Transforms**: `OSWScene.pas` (`TOSWBaseSceneObject`, `TOSWScene`) maintains hierarchical local/absolute matrices, visibility flags, behaviours (`OSWBehaviours`), and per-frame `DoProgress` updates driven by `OSWCadencer`.
- **OpenGL & Display Contexts**: `OSWOpenGL.pas` and `OSWXOpenGL.pas` bind OpenGL entry points and extensions; `OSWWin32Context.pas`, `OSWWin32Viewer.pas`, and `OSWFullScreenViewer.pas` manage Win32 HDC/HGLRC contexts and fullscreen transitions.
- **Asset & Texture Formats**: Custom Cossacks 3 model formats (`OSWFileOSM`, `FileOSM`, `TypesOSM`, `OSWFileOSS`), standard 3D formats (`OSWFile3DS`, `OSWFileLWO`, `OSWFileMD2`, `OSWFileObj`), and texture decoders (`DDS.pas`, `TGA.pas`, `OSWGraphicsFormats.pas`).
- **Game Render Tree (`XRenderer.pas`)**: `TXRenderTree` orchestrates rendering passes for terrain (`XTerrain`, `XTerrainBorders`), water (`XWater`, `XWaterShader`), shadows (`XShadowMap`), post-processing HDR/bloom (`XPHDR`, `XPHDRFilterShader`, `XPHDRGaussShader`, `XPHDRToneMapShader`), fog of war (`XFOWRender`), LOD-batched units (`XLODActor`, `XRenderPool`, `XShaderLOD`), decals, particles (`OSWFireFX`, `OSWParticleFX`, `OSWTrail`, `XTracerFX`), and the 2D HUD (`XGui`, `XMiniMap`, `XWideFont`).
- **Audio & Virtual Filesystem**: `OSWSMOpenAL.pas` + `openal.pas` + `oggvorbis.pas` drive 3D sound playback (`XSound`, `XSoundLibrary`); `OSWApplicationFileIO.pas`, `OSWPak.pas`, `OSWZipFile.pas`, and `OSWMod.pas` layer `.pak`/mod archives transparently over disk assets.

---

## 5. Scripting VM & Native JIT (`ds*`, `x64_*`, `XDMScript`, `XDScript*`)

Cossacks 3 relies heavily on an embedded Pascal-like scripting engine (**DelphiScript / DMScript**) that compiles game scripts directly into native machine code at load time.

```mermaid
flowchart LR
    Src["Game & Mod Scripts (.script / .inc)"]
    ModIO["TXDMScript.LoadGlobalFromMods / LoadFrameworkFromMods"]
    Tok["dsPasTokenizer (Lexing & Line/Col Tracking)"]
    Parse["dsManager (TDSManager Recursive-Descent PARSE_*)"]
    Comp["dsCompiler / dsProgram / dsUnit / dsType*"]
    Link["x64_Linker (TX64_Linker, Optimization & Stack Init)"]
    Emit["x64_Command / x64_Instruction / x64_ModRM / x64_SIB / x64_InstrStream"]
    Exec["Native Code Buffer (TDSProgram Execution)"]
    Bridges["16 XDScript*.pas Native API Bridges"]
    Debug["dsDebugger / frmDWSDebugger / frmDMScriptEvaluate"]

    Src --> ModIO --> Tok --> Parse --> Comp --> Link --> Emit --> Exec
    Bridges <--> Exec
    Debug -. "Breakpoints & Inspection" .-> Exec
```

### Core Components
- **Frontend & Type System (`src/framework/ds*.pas`)**:
  - `dsPasTokenizer.pas`: Tokenizes Pascal/DelphiScript syntax with line/column diagnostics.
  - `dsManager.pas` (`TDSManager`): Thread-safe (`CompileLock: TCriticalSection`) recursive-descent parser (`PARSE_CODELINE`, `PARSE_TYPEDEF`, `PARSE_FUNCDEF`, `PARSE_EXPRESSION`, `PARSE_TRYEXCEPT`, `PARSE_CASE`, etc.).
  - `dsCompiler.pas`, `dsProgram.pas`, `dsUnit.pas`, `dsBase.pas`, `dsTypeArray.pas`, `dsTypeClass.pas`, `dsTypeString.pas`: Manage symbol scopes, dynamic arrays, script classes, managed strings, and runtime program instances.
- **Native Codegen Backend (`src/framework/x64_*.pas`)**:
  - `x64_Linker.pas` (`TX64_Linker`, `TX64_LinkerProg`), `x64_Command.pas`, `x64_Instruction.pas`, `x64_InstrStream.pas`, `x64_Argument.pas`, `x64_Immediate.pas`, `x64_Memory.pas`, `x64_ModRM.pas`, `x64_SIB.pas`, `x64_Prefixes.pas`, `x64_Registers.pas`, `x64_Library.pas`, `x64_Types.pas`.
  - Translates compiled script IR into executable machine code with prologue/epilogue stack setup, register allocation, and native host call thunks.
- **Game Host & Serialization (`src/game/XDMScript.pas` & `XDScript*.pas`)**:
  - `TXDMScript` (subclass of `TDSManager`) manages the global script framework (`FFramework: TDSProgram`), mod script overrides, typed binary/parser state serialization (`LoadSerialTypeClassFromStruct`, `SaveSerialTypeClassToStruct`, `GlobalVariablesSaveToStack`), and registers native engine callbacks via `RegisterUnits`:
    - `XDScriptBehaviour`, `XDScriptCamera`, `XDScriptDebug`, `XDScriptEditor`, `XDScriptEnviroment`, `XDScriptGameObject`, `XDScriptGroup`, `XDScriptGUI`, `XDScriptLan`, `XDScriptMap`, `XDScriptMisc`, `XDScriptParser`, `XDScriptPlayer`, `XDScriptProject`, `XDScriptQueryMachine`, `XDScriptSound`, `XDScriptStateMachine`, `XDScriptSteamAPP`, `XDScriptTrigger`, `XDScriptUser`.
- **Win64 JIT Porting Notes**:
  - In Win32, `dsDep.pas` / `XRegDep.pas` mitigated DEP on heap-allocated JIT buffers. On Win64 (`x86_64-win64`), JIT buffers require explicit `VirtualAlloc` (`PAGE_EXECUTE_READWRITE` or `W^X` transition), strict Microsoft x64 ABI compliance (RCX/RDX/R8/R9 parameter passing, 32-byte shadow space, 16-byte stack alignment), and 64-bit pointer safety across `TXDMScript` variable storage.

---

## 6. Gameplay Simulation, Pathfinding & Networking

```mermaid
flowchart TD
    XProject["TXProject"]
    XMap["XMap (TXMap: Size, SeasonSet, Triggers, StateMachine)"]
    XWorld["XWorld (TXWorld: Cells, QuadTree Priorities, Dirty Grid)"]
    XTopo["XTopology (Navigable Zones & Portal Graph)"]
    XPath["XPath (TXPath: Two-Pass A*, Smoothing, Track Points)"]
    PathThr["TPathDataThread (Background Path Worker)"]
    XPlayers["XPlayer (TXPlayers, TXPlayer, TXArmies, TXArmy)"]
    XGroup["XGroup (Formations & Group Orders)"]
    XObj["XGameObject (Units, Buildings, Animations, StateMachine)"]
    XAI["XAIRegion / XBehaviours / XStateMachine / XQueryMachine"]
    XLan["XLan / XLanPublicServer / XLanCommands / XRecordManager"]
    XSteam["XSteamApp / steamwrap (steamapp.dll)"]

    XProject --> XMap
    XProject --> XPlayers
    XProject --> XLan
    XMap --> XWorld
    XWorld --> XTopo
    XWorld --> PathThr
    PathThr --> XPath
    XPlayers --> XGroup
    XPlayers --> XObj
    XGroup --> XObj
    XObj --> XPath
    XObj --> XAI
    XLan --> XPlayers
    XProject --> XSteam
```

### Simulation Subsystems
- **Map, Terrain & Topology**:
  - `XMap.pas` (`TXMap`) aggregates world grids, season sets (`XSeason`), decals (`XDecal`), water (`XWater`, `XWaterField`), map cover (`XCover`, `XMapCover`), triggers (`XTrigger`), camera tracks (`XCameraTrack`), and map-level state machines.
  - `XWorld.pas` (`TXWorld`) stores the 2D occupancy grid (`Cells: TXWorldCells`), multi-level collision priority quadtrees (`TXQuadTree`), dirty tile tracking (`FDirtyGrid`), and owns `FTopology: TXTopology` (hierarchical navigable zones and portal routes) and `FPathThread: TPathDataThread`.
  - `XMapGenerator.pas`, `XGlobalMap.pas`, `XCastleGenerator.pas`, `XWallConstructor.pas` handle procedural skirmish maps and fortifications.
- **Pathfinding & Collision**:
  - `XPath.pas` (`TXPath`, `TXAStarList`) executes two-pass A* pathfinding using Chebyshev + Manhattan tie-breaking heuristics, group intersection checks, path smoothing (`SmoothPath`), and track generation (`BuildPathTrack`).
  - `XCollisionMask.pas`, `XCollisionInertia.pas`, `XCollisionTags.pas`, `XMovement.pas`, `XTrackPoint.pas`, and `XSpacePartition.pas` handle collision avoidance and spatial queries.
- **Entities, Formations & AI**:
  - `XGameObject.pas` (`TXGameObject(TOSWBaseSceneObject)`) represents every unit, building, projectile, and prop, linking visual proxies (`TXLODProxyActor`), animations (`TXAnimationController`), custom properties (`TXProperties`), collision interfaces, and state transitions.
  - `XGroup.pas` manages military formations and collective movement; `XPlayer.pas` manages factions (`XRace`), economies, armies (`TXArmy`/`TXArmies`), and AI target tracking; `XTown.pas`, `XAIRegion.pas`, `XStateMachine.pas`, `XQueryMachine.pas`, and `XScenario.pas` drive campaign and skirmish AI.
  - External AI controllers and automation tools connect cleanly out-of-process via the Act 2 in-engine Mod & AI Bridge (`src/engine_ext/XModBridgeAPI.pas`).
- **Networking, Replays & Steam**:
  - `XLan.pas` (`TXLan`) handles TCP lobby/gameplay sessions (`TServerSocket`/`TClientSocket` on Win32/Win64 via `ScktComp`, or `TLTCP` from `lNet` on Linux), LAN UDP server discovery (`TIdUDPServer`/`TIdUDPClient`), and public lobby communication (`XLanPublicServer`).
  - `XRecordManager.pas` and `XRecordPackage.pas` serialize deterministic command streams for multiplayer sync and match replays.
  - `XSteamApp.pas` dynamically loads `steamapp.dll` (`InitSteam`, `SteamTriggerAchievements`, `SteamClearAchievements`) and degrades gracefully when Steam is absent (DRM-free operation).

---

## 7. Vendor Libraries & Win64 Compatibility Layer

### Vendored Libraries (`src/vendor/`)

| Directory | Library | Purpose in Engine | Win64 Status |
| --- | --- | --- | --- |
| `clootie-directx9` | Clootie DirectX 9 headers | DirectShow/DirectX video playback (`XVideoPlayer`) and hardware queries | Adapted for FPC Win64 |
| `fastcode` | FastCode routines | Optimized IA-32 string/memory routines (Win32) | Guarded / Pascal fallback on `CPUX86_64` |
| `fastmm4` | FastMM4 memory manager | Low-fragmentation Win32 allocator | Excluded on `CPUX86_64` (native FPC 64-bit heap) |
| `glscene-3ds` | GLScene 3DS loader | `.3ds` mesh/material import (`File3DS`, `OSWFile3DS`) | Ported for FPC Win64 |
| `glscene-audio` | GLScene audio wrappers | FMOD / OpenAL / Ogg Vorbis headers & helpers | Ported for FPC Win64 |
| `lnet` | lNet sockets | Cross-platform networking (Linux `TLTCP` path) | Available for FPC |
| `synedit` | SynEdit editor | Built-in script editor & debugger UI (`frmDWSDebugger`, `frmAIXEditor`) | Ported (or `--prefer-lcl-synedit`) |
| `tntunicode` | TNT Unicode controls | Legacy Delphi 7 Unicode VCL controls/strings | Ported for FPC Win64 |
| `tregexpr` | TRegExpr | Regular expressions in parsers/editors | Ported for FPC Win64 |

### Win64 Compatibility Shims (`src/compat/`)

When compiling with `tools/build_win64.py`, `src/compat/` is placed **ahead** of `src/framework` and `src/game` in the unit search path so legacy Delphi 7 unit names resolve cleanly against FPC 3.2.2 + Lazarus 3.8 LCL + WinSock2:

| Unit | Replaces (Delphi 7) | Win64 Implementation |
| --- | --- | --- |
| `AppEvnts.pas` | VCL `AppEvnts` | `TApplicationEvents` wrapping LCL `TApplicationProperties` |
| `Consts.pas` | VCL `Consts` | Maps Delphi VCL resource strings onto `LCLStrConsts` and `RTLConsts` |
| `ScktComp.pas` | VCL `ScktComp` | Full 64-bit-safe non-blocking WinSock2 TCP client/server using `WSAAsyncSelect` + hidden Win32 message window |
| `IdSocketHandle.pas` | Indy 9 `IdSocketHandle` | WinSock2-backed socket handle abstraction |
| `IdUDPBase.pas` | Indy 9 `IdUDPBase` | WinSock2-backed UDP base class |
| `IdUDPClient.pas` | Indy 9 `IdUDPClient` | WinSock2-backed LAN discovery UDP client |
| `IdUDPServer.pas` | Indy 9 `IdUDPServer` | WinSock2-backed LAN discovery UDP server |
| `JPEG.pas` | Delphi `JPEG` | Wraps FPC `FPReadJpeg` / `FPWriteJpeg` and LCL `Graphics` |
| `PsAPI.pas` | Delphi `PsAPI` | Bridges to FPC `JwaPsApi` |
| `TlHelp32.pas` | Delphi `TlHelp32` | Bridges to FPC `JwaTlHelp32` |

---

## 8. Modern Engine Extensions (`src/engine_ext/`)

To avoid destabilizing the recovered engine during the 64-bit transition, Act 2 engine upgrades are authored as clean, self-contained, 32-bit/64-bit-portable Pascal units under `src/engine_ext/` before wiring narrow hooks into the main loop.

```mermaid
flowchart LR
    subgraph EngineExt["src/engine_ext (Dual-Compiler: Delphi 7 Win32 + FPC Win64)"]
        Display["XDisplayModern (Per-Monitor v2 DPI, Borderless Fullscreen, Ultrawide Hor+ FOV, TFramePacer)"]
        Camera["XCameraModern (Unlocked Zoom, Exponential Damping, Auto-Pitch, Ultrawide FOV)"]
        MTPath["XPathfindMT (TPathGridSnapshot, TPathWorkerPool, Deterministic Octile A* & JPS)"]
        ModBridge["XModBridgeAPI (C-ABI Plugins & Named Pipe JSON-Line RPC)"]
        Guard["XCrashGuard (VEH/SEH, Register & Stack Dump, Dynamic MiniDump, 64-bit Memory Telemetry)"]
    end

    WinMain["WinMain (TMainForm)"]
    XCamera["XCamera (TXCamera)"]
    XWorld["XWorld / XPath"]
    XProj["TXProject / XDMScript"]
    ExtClients["External Mods & AI Clients"]

    Display -. "Window/DPI/Pacing Hook" .-> WinMain
    Camera -. "Transform/Input Hook" .-> XCamera
    MTPath -. "Async Route Queries" .-> XWorld
    Guard -. "Startup & Exception Handler" .-> WinMain
    ModBridge -. "Tick & Command Hook" .-> XProj
    ModBridge <--> ExtClients
```

### Extension Responsibilities
1. **Modern Display (`XDisplayModern.pas`)**: Dynamic zero-hard-import Win32/Win10+ Per-Monitor v2 DPI awareness, monitor enumeration, borderless fullscreen without OpenGL context teardown (instant Alt-Tab), ultrawide (`21:9` / `32:9`) Hor+ FOV and HUD safe-zone scaling, and a high-precision QPC + Sleep + spin-tail `TFramePacer`.
2. **Modern Camera (`XCameraModern.pas`)**: Pure-math, zero-VCL/OpenGL camera controller supporting opt-in `[ModernCamera]` `cossacks.ini` settings, unlocked altitude zoom (`60..1600+`), frame-rate-independent exponential damping, tactical auto-pitch coupled to zoom, smooth WASD/edge/drag panning, ultrawide FOV focal-length scaling, and built-in deterministic self-tests (`RunModernCameraSelfTest`).
3. **Multi-Threaded Deterministic Pathfinding (`XPathfindMT.pas`)**: Immutable `TPathGridSnapshot` aligned with `TXWorld`/`TXCollisionMask` layers, auto-sized `TPathWorkerPool` (`[Performance] PathfindThreads`) with generation-stamped zero-allocation scratch buffers, fast binary-heap Octile A* and iterative Jump Point Search (JPS) with strict total-order tie-breaking and `RequestId` sorting for multiplayer/replay determinism, plus self-test and benchmark harnesses.
4. **Native Mod & AI Bridge (`XModBridgeAPI.pas`)**: Fixed-width 8-byte-aligned C-ABI structs for native DLL mods (`C3Mod_QueryInfo`/`Init`/`OnTick`/`Shutdown`), a background Windows Named Pipe JSON-Line RPC server (`\\.\pipe\cossacks3_ai_bridge`) with double-buffered snapshots for out-of-process AI clients, and a command validation & determinism guard (ownership, bounds, replay read-only lock, rolling command hash).
5. **Crash & Memory Guard (`XCrashGuard.pas`)**: Vectored Exception Handler (`AddVectoredExceptionHandler`) + `SetUnhandledExceptionFilter` capturing full x86/x64 register dumps, dynamic `RtlCaptureStackBackTrace` + module/RVA resolution, zero-hard-import MiniDump output via `dbghelp.dll`, and `UInt64` 64-bit memory telemetry (`GlobalMemoryStatusEx` + `GetProcessMemoryInfo`) with soft/critical thresholds for >4 GB / >16 GB address spaces.
