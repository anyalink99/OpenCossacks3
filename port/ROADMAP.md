# FPC port roadmap

Goal: a working `OpenCossacks3.exe` built with Free Pascal from this project's own Act 1 recovery (`decomp/`), behaving
exactly like the original game. Main target `i386-win32`; `x86_64-win64` is kept compiling, and Linux follows
from the same sources.

## Hard requirement: full compatibility with the original game

The port must be interchangeable with the original `cossacks.exe`. A player who swaps the executable must not
notice any change; better performance is the only allowed difference.

- **Behaviour:** world simulation, unit and combat logic, AI, path finding, economy, morale, formations, weather
  and day/night, scripts and missions, triggers, timings, and the random event order all match the original.
- **Visuals:** the same frames: rendering order, shaders, lighting, shadows, water, terrain, effects, particles,
  animation, camera, fog of war, the minimap, the interface layout, fonts, cursors and the video player.
- **Audio:** the same sounds, music, voices, 3D positioning, volume, the events that trigger them, and their
  timing.
- **Interface and input:** the same menus, dialogs, hotkeys, mouse behaviour, selection, tooltips, localisation
  and text rendering.
- **Installation:** the same game folder, data files, mods, config and registry or profile locations, command
  line, Steam integration (achievements, lobbies), and the same third-party DLLs where the original uses them.

- **Data formats:** it reads and writes the same files byte for byte. That covers archives, maps, scenarios,
  config, profiles, saves and replays, and its own files must load in the original.
- **Network:** it plays LAN and online games against the original. Message layouts, the order of the
  packages and the simulation results must be identical. The game is not lockstep: the host decides, and the copies can
  drift apart with the original too. How that happens and how a port host can prevent it: `DESYNC.md`; what each copy
  calculates on its own: `DETERMINISM.md`. The protections of the host are built, each with a switch
  (`DIFFERENCES.md`); which of them are on by default is open.
- **Replays and saves:** replays recorded by the original play back identically in the port, and the other way
  round. Saves load in both directions.

Consequences for every unit:

- Each record or class that reaches a stream, file, save, replay or network packet keeps its original binary layout.
  Use fixed-size types (`LongInt`, `Cardinal`, `Word`, `Byte`, `Single`, `Double`) and never pointers or
  `NativeInt`. Keep the original field order, alignment and read/write order. Write `packed` only where the
  original was packed.
- Enumerations and sets keep the Delphi sizes; `port/inc/oc3.inc` sets `PACKENUM 1`, `PACKSET 1` and
  `PACKRECORDS 8`. Every unit includes it.
- Strings in files and packets keep their original byte encoding: `AnsiString` in the system code page, or
  `WideString`/UTF-16. Nothing is converted to UTF-8 there.
- `Random` comes from `port/compat/OC3Random`: the Delphi 7 generator, checked against the game executable.
- Floating point: the original simulation runs on the x87 FPU with 80-bit `Extended`. The Delphi control word is
  `$1332`; the running game has `$127F` (all exceptions masked, 53-bit precision). Bit-identical results therefore
  need an x87 target. **`i386-win32` is the main build**: it has the same FPU, 4-byte pointers (so the data layouts
  match without extra work) and loads the same 32-bit DLLs as the game folder (Steam API, OpenAL, Ogg Vorbis, FMOD).
  `x86_64-win64` uses SSE2 and a 64-bit `Extended` and needs 64-bit DLLs. Until stage 8 it is a compile check only.
- No "improvements": changing behaviour, rendering or timing to fix bugs or clean up code is out of scope. Keep
  the original quirks. Performance work is allowed only when the output stays identical.
- Compatibility gets its own tests (stage 6): round trips of the original files, playback of replays recorded
  by the original, simulation hashes per tick compared with the original, and frame and audio captures compared
  side by side with the original on the same input (stage 7).

Status legend: **done**, **in progress**, **next**, **later**.

## Where the port stands (2026-12-25)

- `OpenCossacks3.exe` (i386-win32) builds from `port/` with no stubs and runs from a copy of the game data without the
  Steam DLLs: the main menu, the settings, the editor with units, buildings and ships, and the start of a single
  player game against computer players.
- 410 unit tests (`build.py --tests`); 461 routines and 3362 script functions of the original exe give the same results
  bit for bit (`build.py --diff`).
- Network matches of originals and ports over a local server, up to 4000 units a player (`tools/port/stand`). Why copies
  drift apart is measured, and the corrections are built, each with a switch: units of a client are more than 4 units off
  the host's place 3.4 and 2.8 % of the time with originals only, 2.0 and 1.4 % with a port as host, 0.2 and 0.1 % when
  all play the port (`DETERMINISM.md` 5.19).
- Error reports for players with stacks and the script call stack (`port/diag`); development tools: quiet test
  runs, a checked build, a heaptrc build, the object tour, a frame counter overlay.
- Performance: a game starts faster than in the original (11.9 s of processor time against 13.6 s). The port is slower
  in a running game (75% of the original's frames per second) and with many units or buildings on the map (5000
  hussars: 67%, 1000 houses: 75%).
  Causes and plan: `tools/port/PERFORMANCE.md`. Numbers and history: `tools/port/BENCH.md`.
- Saves and replays go both ways between the original and the port, also as zip archives: `tools/port/SAVES.md`.
- Not checked yet: sound, video, online play over the internet, a battle step by step against the original.

Next, in this order: compatibility checks (stage 6), the rest of the run-time checks (stage 7), performance (the
bench), then the remaining differences in `DIFFERENCES.md`.

## Stage 0. Scaffolding (done)

- `tools/port/inventory.py`: every recovered function (VA, size, carrier file, claim) joined with the native map
  of `cossacks.exe` (unit, class, method).
- `tools/port/bundles.py`: one work bundle per unit, with function bodies taken from the carriers, and each native
  call stub resolved to the target routine and unit.
- `tools/port/build.py`: FPC 3.2.2 build (`-Mdelphi`, LCL on the unit path); `--unit`, `--decl-only`, `--out`.
- Type skeleton `port/decl/` (170 units): the class-metadata declarations proved against the game's VMT/RTTI,
  made FPC-compatible. `OC3Port.lpr` compiles and links.

Exit criterion met: the skeleton builds with no errors or warnings.

## Stage 1. Unit map (done)

- 158 units named by the native map plus 133 units the map leaves unnamed (`_UnitNNN`). Those are named from
  class names in the skeleton and from routine names in the Linux build of the game. Each name records its
  evidence and confidence; 23 names are invented and marked as such.
- Total for the port: **291 game units, 19,290 functions, about 2.9 MB of machine code**; bodies found in the
  carriers for 18,106 functions.
- Not ported (replaced, see stage 4): 14 third-party units (Unicode wrappers, editor control parts, Winsock
  header, FMOD, OpenAL, Ogg Vorbis headers), 2 RTL units, 38 empty init/fini stubs.

## Stage 2. Unit bodies (done)

Per unit in `port/game/<Unit>.pas`: interface from the skeleton plus the non-virtual methods and globals the code
needs. Implementation: every function translated from its carrier into the real class and field names, native
call stubs replaced by real calls, and x86 inline assembler rewritten in Pascal.

- Work is split into 20 queues of about 145 KB of machine code each, with one porting agent per queue.
- Every unit writes `.local/port/status/<Unit>.json` (functions, ported, asm rewritten, missing bodies,
  compiles) and `<Unit>.needs.json` (declarations it expects from other units).
- Functions without a carrier body (about 1,200): written from the disassembly when small; otherwise left as
  `// PORT: body missing` stubs with the correct signature.

Exit criterion: every unit compiles on its own against the skeleton.

Met: every unit of the inventory is ported, `filelwo` included; no `PORT: TODO` stubs remain in `port/game`. The
routines without a carrier body were written from the binary.

## Stage 3. Integration build (done)

- `.local/port/integ.py` builds everything (`port/compat` → `port/game` → `port/decl`). It collects the
  blockers and merges the `needs` files into the owner units.
- `port/OpenCossacks3.lpr` is the real program: the unit order comes from the executable's initialisation table, and
  the main block from the recovered `Cossacks.dpr`.
- Resolve cyclic `uses` with the original interface/implementation split; keep the initialisation order.

Exit criterion: `OpenCossacks3.lpr` compiles and links into an executable.

Met: `python tools/port/build.py --program OpenCossacks3.lpr --target win32` builds the whole program; `--debug` builds
the development variant (line info, `OC3DEVBUILD`), `--checks` the variant with run-time checks, `--heaptrc` the
variant that fills freed memory.

## Stage 4. Platform layer (done for win32, Steam later)

The win32 build uses the same libraries as the original executable:

- Windows system DLLs, imported statically: `kernel32`, `user32`, `gdi32`, `advapi32`, `shell32`, `ole32`,
  `oleaut32`, `comctl32`, `comdlg32`, `imm32`, `version`, `winmm`, `wininet`, `wsock32`, `PowrProf`, plus
  `opengl32`/`GLU32` and `d3d9`.
- DLLs shipped in the game folder (Windows Steam depot, all 32-bit), loaded at run time by name: `openal32`,
  `ogg`, `vorbis`, `vorbisfile`, `steamwrap`, which in turn uses `steam_api`.
- Named in the executable but not shipped with the game, loaded only if present: `fmod`, `vorbisenc`, `vcedit`,
  `steamapp`. The port keeps the same optional loading.
- DLLs loaded optionally at run time: `ws2_32`, `psapi`, `shcore`, `uxtheme`, `mapi32`.

The port links no other libraries. Delphi runtime parts (VCL, Tnt, FastMM) are replaced by FPC/LCL code compiled
into the executable.

| Original | Port |
| --- | --- |
| VCL forms (`frm*`, debug and config dialogs), `.dfm` | LCL forms, `.lfm` converted from the recovered form data |
| Unicode wrapper units (`Tnt*`) | FPC `UnicodeString` / LCL UTF-8 APIs |
| Editor control parts (script debug windows) | LCL `TSynEdit` from the Lazarus distribution, or plain `TMemo` |
| OpenGL 1.x header unit, extension loading | FPC `gl`/`glext` (`OSWOpenGL`, `OSWXOpenGL` in `port/game`) |
| OpenAL / Ogg Vorbis / FMOD dynamic headers | Same libraries via FPC headers or small dynamic-loading units |
| DirectShow video (`XVideoPlayer`) | Windows: DirectShow through FPC COM headers; later a portable decoder |
| Winsock header, LAN and public server | FPC `Sockets`/`WinSock2` |
| Steam API | Dynamic loading of `steam_api64.dll` with a no-Steam fallback |
| FastMM, FastCode | FPC memory manager and RTL |

State: the win32 build loads the same DLLs as the original and runs with the LCL forms. The Steam API routines are
not ported: the game runs without the Steam DLLs. The network code runs in matches over a local server. Sound and
video are built but not yet checked in a running game.

## Stage 5. Delphi 7 compiler semantics (in progress)

- **Determinism (multiplayer, replays):** the simulation runs on the x87 FPU with 80-bit `Extended`
  and the control word of the game. `Round`/`Trunc`, the maths and text conversion routines and `Random` must
  give Delphi 7's results: Delphi uses a 32-bit linear congruential generator with `RandSeed`, so the port has
  its own `Random` with the original algorithm. Check every floating-point path that feeds the simulation.
- **Language details:** enum and set sizes (`{$Z}`, `{$PACKSET}`), `Boolean` sizes, `string` code pages,
  `register` versus `stdcall` callbacks, and the default `Result` of interface methods.

State: on i386-win32 the x87 control word, `Random`, `Exp`/`Power`/`IntPower`, text to numbers (`StrToFloat`,
`StrToInt`, `Val`), `FloatToStr`, `%g`, `%.nf`, `%n`, `%e`, case conversion and quoted strings behave as Delphi 7
(tests and the differential harness). The compression is the original's zlib 1.0.4, byte for byte (`D7ZDeflate`,
`D7ZInflate`).

## Stage 6. Verification without running the game (in progress)

- **Differential tests:** compile the recovered Delphi 7 carriers of pure routines (geometry, parsers, compression,
  hash, script compiler, path finding) into a 32-bit test program. Run the same inputs through the FPC units and
  compare the outputs.
- **Data tests:** load the game's own files from a local game copy with the port in headless mode and compare
  the decoded structures with the original loaders' results. Files covered: archives, maps, sprites/models,
  scripts, config, locale tables.
- **Headless simulation:** run the simulation from a scenario for N ticks with a fixed seed and compare state
  hashes between runs and between targets.

State: done in another form for the pure routines: `build.py --diff` (`port/tests/OC3Diff.lpr`) maps the original
exe into a test process and calls its routines and the port's on the same inputs (461 routines, 0 differ). Among them
are whole scenarios with state: the network packages, the recorder's tick, replays, the path search on small maps,
walking, formations, units in contact and the map generator.
`port/tests` (fpcunit) holds the unit tests, one with each fix. Next: more routines with state (script parser, model
loaders), file round trips (read a file of the original, write it, compare the bytes), and the
simulation hashes against the original.

## Stage 7. Runtime bring-up (in progress)

1. Start-up: window, OpenGL context, menu.
2. Load a map, skirmish against the AI, save and load.
3. Sound, video, LAN.
4. Replay and network compatibility checks against the original executable.

State: 1 is done (window, OpenGL, the main menu, the settings; the full screen switch is fixed but not yet
checked by hand). Of 2, the editor (units,
buildings, ships, the minimap, the object tour of 892 objects) and the start of a single player game with computer
players run, saves load in both directions; a game against the AI to its end is next. Of 4, the replays are checked
(`tools/port/SAVES.md`), and originals and ports play matches together (`DESYNC.md` 8.6, `DETERMINISM.md` 5.19). Of 3,
sound and video are not started; network tests use only the local server next to the project. Performance against the
original: `tools/port/bench.py`, `tools/port/BENCH.md`.

## Stage 8. 64-bit and more targets (later)

`i386-win32` is the compatibility build (see the hard requirement). The other targets come after stage 7.

- **x86_64-win64:** kept compiling (a compile check only until then). It uses SSE2 and a 64-bit `Extended`
  (`Double`), so the results of floating point differ from the x87 ones, and it needs 64-bit DLLs
  (`steam_api64`, OpenAL, Ogg Vorbis).
- **Pointer size:** `Integer` ↔ `Pointer` casts, `Tag`/`Data` fields and pointer arithmetic become
  `PtrInt`/`PtrUInt`. Records that are read from files must keep their 32-bit layout: `packed`, and `Integer`
  instead of pointers.
- **x86_64-linux:** after win64 (GTK2/Qt LCL widgetset, OpenGL, OpenAL).
- Network and replay compatibility on 64-bit targets needs a proof that floating-point results match the
  original's.

## Rules

Sources: only this repository's `decomp/` recovery, the original game binaries, and the FPC/Lazarus
distribution. Reconstructions from other projects are not used. No game files, compiler binaries or private data
in Git.

## Tests (agreed; in place since 2026-12-20)

- `port/tests/` on fpcunit (part of FPC), run via `build.py --tests`, win32 only (x87/Extended).
- Priority: determinism (OC3Random, Extended math, XHash), formats (saves, replays, profile,
  serializer, model/map loaders: read -> write -> identical bytes), script parser acceptance.
- Only small synthetic vectors in the repository; tests that need the game's own files read a
  path from an environment variable and are skipped when it is not set.
- Differential testing against the original routines: done without an emulator, by mapping the original exe
  into the test process (`build.py --diff`).
