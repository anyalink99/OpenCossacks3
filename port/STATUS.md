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
