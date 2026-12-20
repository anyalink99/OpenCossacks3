# FPC port status (2026-12-20)

| Item | State |
| --- | --- |
| Type skeleton `port/decl` (170 units) | builds for `i386-win32` and `x86_64-win64` |
| Game units in `port/game` | 166 of 291 |
| Functions ported (reported per unit) | about 11000 of 19290 |
| Units that compile on their own | 27; 109 compile only against stubs of units not yet ported |
| Compatibility layer `port/compat` | 21 units: sockets, UDP, OpenAL, Ogg Vorbis, FMOD 3, zlib, Unicode controls, Delphi 7 `Random` |
| Original forms `port/forms` | 14 `.lfm`, all stream into LCL |
| Full program `Cossacks.lpr` | does not build yet: the win32 build stops in `XRenderer`, which needs `XFOWRender` and neighbouring render units |

## Largest units not ported yet

`XDScriptMisc` (266), `XObjectEffect` (253), `XDScriptLan` (234), `XDScriptStateMachine` (212), `XGui` (156), `XDScriptCamera` (153), `XSound` (152), `OSWAnimatedSprite` (142), `XDScriptMap` (134), `XResource` (117), `XPHDRToneMapShader` (105), `XDScriptSound` (104), `XDScriptEditor` (95), `XMapCover` (94), `XAnimation` (93), `XDScriptEnviroment` (93), `XQueryMachine` (91), `XCastleGenerator` (89), `XDScriptParser` (88), `XAIRegion` (86), `XMapGenerator` (83), `XTrackPoint` (82), `XCastleCollection` (79), `XScenario` (78), `OSWAtmosphere` (74).

## Known gaps in ported units

- `// PORT: TODO` stubs remain, among others in `XGameObject` (26), `dsCompiler` (44, script code generation),
  `DSManager` (25, parser), `X64_Command` (43), `XLightShader`, `XRenderer`, `XLODActor`, `XManager`,
  `frmAIXEditor`, `OSWVectorFileObjects`, `OSWSpaceText`.
- The 3DNow! detection in `OSWGeometry` is not ported, so the scalar paths always run. The original uses
  3DNow! only on old AMD CPUs.
- The bytes that the script code generator emits have not yet been compared with the original's output.

## Next steps

1. Port the render units the build stops on (`XFOWRender` and neighbours), then repeat the integration build
   (`.local`-side tool `integ.py`) until `Cossacks.lpr` links for `i386-win32`.
2. Replace the remaining stubs, starting with simulation, saves, replays and the network.
3. Stage 6 of `ROADMAP.md`: differential tests against the original for pure routines, file round trips and
   simulation hashes.

## Porting stage complete (second session)

- Game units in `port/game`: 288 of 291 in the inventory (the program itself and units in `port/compat`
  account for the rest); not yet ported: OSWFileLWO and the unit it builds on (`filelwo`, ~110 routines,
  missing from the inventory).
- Routines ported (per-unit status files): about 16,600 of 19,290.
- Compiling on their own: 77 units; compiling against stubs of units in progress: 180.
- With stubs for the units still in progress, the whole program compiles and links.
- Next stage: integration of the real win32 build (first blocker OSWFileOSM), remaining `PORT: TODO`
  bodies, the `filelwo` unit, then tests (`port/tests`, see ROADMAP).

## First complete build

- `tools/port/build.py --program Cossacks.lpr --target win32` compiles and links the whole program without stubs
  (`Cossacks.exe`, i386-win32).
- About 22 notes for missing behaviour are left in 7 units: XDScriptProject 9, XSpacePartition 5, XHeightField 3,
  XStretchBrush 2, XWorld 1, XCamera 1; the OSWGeometry note is the deliberate 3DNow! one.
- First start in the game folder: an access violation right at startup ("Access violation. Press OK to ignore and
  risk data corruption"), before anything is shown.
- Next: build with line info and a stack trace on exceptions (`-gl`, exception backtrace) to locate the crash, then
  fix startup order by order of the original (unit initialization, WinMain); finish the remaining notes.

## Start-up reaches the main menu

- `Cossacks.exe` (win32) starts from a local copy of the game data without Steam libraries, compiles and runs the
  game scripts, and shows the main menu; the frame loop runs.
- Fixed on the way (each class may still occur elsewhere):
  - Native field offsets used on classes derived from `TComponent` (`XMap`, `XDMScript`, `XCollisionMask`,
    `XWorld`): the FPC `TComponent` is 52 bytes against 48 in Delphi 7, so every field after it moves by 4. These
    fields are now accessed by name; virtual calls by VMT offset were replaced by the named methods (the slots were
    read from the native VMTs).
  - Script parser (`dsUnit`): after a token check advanced the tokenizer, several routines read the token after
    the one they wanted (current instead of previous, next instead of current). Every global constant failed.
  - `TDSManager.Sub_00536C4C` (type declarations) never set its result, so every script class failed.
  - Stack: the native PE header commits $F00000 of the $1000000 stack; the script code generator emits frames of
    over 100 KB without stack probes. `Cossacks.lpr` now sets the same sizes.
- Tests: `port/tests` (fpcunit), `python tools/port/build.py --tests`; first suite: script constants.
- Test runs: `python tools/port/run.py` copies the exe into `.local/port/game`, runs it under gdb and records the
  windows, error boxes (as PNG), the new log lines and gdb's stack (`--segv-log` lists every access violation,
  handled ones included; `--pass` lets the game handle them).
- To check: the 8 "Function result does not seem to be set" warnings of the full build (`XDScriptGameObject`,
  `XDScriptProject`, `OSWRegExpr`), the remaining native-offset accesses (`DSDebugger`, `frmStateMachines`,
  `OSWSound`, `XCliff`), and the order of token reads in `DSManager` against the native code.
