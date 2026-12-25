# FPC port status (2026-12-25)

| Item | State |
| --- | --- |
| Game units in `port/game` | all units of the inventory, `FileLWO` included; no `PORT: TODO` stubs |
| Full program `OpenCossacks3.lpr` (`OpenCossacks3.exe`, settings in `OpenCossacks3.ini`) | builds and links for `i386-win32` (release, `--debug`, `--checks`, `--heaptrc`); `x86_64-win64` is a compile check |
| Runs | from a copy of the game data without the Steam DLLs: the main menu, the settings, the editor (units, buildings, ships, minimap; the object tour of 892 objects runs clean), the start of a single player game with computer players |
| Unit tests `port/tests` | 410, all pass (`build.py --tests`; one test with each fix) |
| Differential harness | 461 routines and 3362 script functions of the original exe against the port's, 0 differ under both control words (`build.py --diff`). New: network packages (57 % of the lines of the network units run in it), the recorder's tick, replay files, path search, the heights of the map generator |
| Network play | matches of 2 to 5 copies over a local server, originals and ports, up to 4000 units a player (`tools/port/stand`). 25 protections against desynchronisation, each with a switch; one is on by default (`DIFFERENCES.md`) |
| Performance | slower than the original: a running game has 75 % of its frames per second, 5000 hussars 67 %; `tools/port/BENCH.md` |
| Compatibility layer `port/compat` | sockets, UDP, OpenAL, Ogg Vorbis, FMOD 3, zlib, Unicode controls, Delphi 7 `Random` |
| Original forms `port/forms` | 14 `.lfm`, all stream into LCL |

## Known gaps

- Fixed, not yet checked by hand: the full screen switch, the values of the settings menu, fields without
  textures (mill fields).
- Not checked in a running game: sound, video, online play over the internet, a game against the AI to its end; saves of
  network games and replays with many orders of a human player.
- The simulation step by step was compared with the original only for groups on the march: 252 units over 1,500 steps and
  120 units over 1,900 steps were equal to the last bit, with equal steps (`DETERMINISM.md` 5.17). A battle was not.
- Saves and replays: each program loads and plays the files of the other, and saved again they have the same content
  (`tools/port/SAVES.md`).
- Script handles of game objects are raw pointers, checked only by the class found there (0x706090). A handle of a
  destroyed object can name another object in both programs; only the original lets it through before the memory
  is used again. No such use was seen so far (see "Script handles, freed memory and leaks").
- The `--checks` build reports a script compile error in `eventunitcontrol.inc` (`10000000*999` does not fit into an
  Integer), probably through the range check in the constant folding. The other builds compile it.
- Routines of the Steam API are not ported (the game runs without the Steam DLLs); `@ValInt64` is needed only there.
- The 3DNow! detection in `OSWGeometry` is not ported, so the scalar paths always run. The original uses 3DNow!
  only on old AMD CPUs.
- At the exit the original leaves about 98 MB in 24,000 blocks and the port the same (see "Script handles, freed
  memory and leaks"). The port left the zones of the path topology of the map before in
  memory with each new game, because `TXTopology.Destroy` had no `override` (corrected, not measured again).

## Next steps

See `ROADMAP.md`, "Where the port stands": compatibility checks (stage 6), the rest of the run-time checks
(stage 7), performance (`tools/port/bench.py`), then the open Delphi 7 differences.

## Log

The sections below record the work as it went, oldest first; numbers in them are of their time.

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

## Error reports for players (port/diag)
- On an error of the program or of a script the game writes a report; with `Diagnostics.ErrorDialog = true`
  (off by default for players; without it the game shows its usual messages; on in development builds,
  `build.py --debug` defines `OC3DEVBUILD`, and in `run.py` test runs, which pass `-errordialog`) it also shows a window (`OC3DiagWindow`) with
  the error, the place and the stack. The game goes on behind it: the window opens without taking the focus and
  is run by the game's message loop; later errors while it is open go into the same window (a count in its
  title). Buttons: copy the report, open the logs folder, ignore this error, ignore all errors for the session,
  close, quit. After the window is closed no new one opens for 2 minutes (10 s in development builds). A fatal
  error has a modal window, and the process ends right after it (no unit finalization while other threads run).
- Limits for errors by the hundred: a repeated error is a line in the session log (times 2..10, then every
  100th); at most 50 reports and 3 dumps per session (later errors are lines); a session log stops at 50 MB;
  the logs of the last 20 sessions, 50 reports and 10 dumps are kept. Without the window the game's own
  message box is shown for the first error only.
  Files go to `logs\` next to the game: `crash_*.txt` (report), `crash_*.dmp` (minidump, critical errors only:
  faults of the OS, faults in generated script code, memory and stack errors), `session_*.log` (errors the game
  handles itself, script compile errors). A repeated error is written once; old files are pruned.
- Native stacks: file, line and routine from `OC3DiagSymbols` (line table and COFF symbols read once from the exe,
  or from `Cossacks.dbg` of a release build when it lies next to the exe); every frame also has module+offset.
- Release builds (`-Xg`): the debug information goes to `Cossacks.dbg`, which players do not get (ship only
  `Cossacks.exe`). The exe names it in `.gnu_debuglink` with its CRC-32; reports and the window print that as
  the build id (`Cossacks.dbg crc32 XXXXXXXX`). `build.py` keeps each release `.dbg` in `.local/port/symbols` as
  `Cossacks-<crc>.dbg`; `OC3Symbolize <report.txt> .local/port/symbols` (built from `port/diag/OC3Symbolize.lpr`)
  adds files, lines and routines to the offsets of a player's report or of text copied from the window.
- Scripts: compile errors and faults name the file and its line, with the text around it: the code block of a
  state's `.inc`/`.aix`, the code block of `dmscript.source`, each `.script` of its `files` list (found from the
  `//#include<...>` lines of the joined source), definitions of `dmscript.global`; a file a mod replaced is named
  as the mod's. Faults inside running script code also show the script call stack (statement trace, compile
  option $40; costs about 1-2 ns per script statement).
- Settings: `Diagnostics.*` keys in `cossacks.ini` (added with comments when missing): Enabled, ScriptTrace,
  ErrorDialog, FullDump, MaxDumps. Paths in reports are relative to the game folder or written as %USERPROFILE%
  etc.
- Test errors: `Cossacks.exe -diagtest:<kind>` (av, raise, handled, script, scriptfault, divzero, index, oom, stack,
  fatal) 3 s after the start; in development builds (and with `-diagkeys`) Ctrl+Shift+1..9 at any time:
  1 av, 2 handled, 3 script, 4 scriptfault, 5 divzero, 6 index, 7 oom, 8 stack, 9 fatal (the list is also written
  to the session log); the same builds read `logs\diagtest.txt` (a kind or a digit) twice a second, for
  automated runs. `run.py --quiet` runs a copy `CossacksTest.exe` with its own ini and profile on a hidden
  desktop of its own (no window on the user's screen, no focus, no sound, the lowest graphics). Unit tests in
  `port/tests/TestDiag.pas`.

## Editor scene, minimap, interface fading (2026-12-21)
- The 3D scene was black and the minimap empty: OSWMisc's TOSWCoordinates.NotifyChange calls the scene object's
  CoordinateChanged through the hook vCoordinatesOwnerChanged, which nothing set. A scene object kept the matrix
  of its first use: the camera stayed where it was made, looking nowhere. OSWScene sets the hook in its
  initialization now (test port/tests/TestScene.pas).
- Blinking interface icons (the "not enough houses" icon): SetGUIElementFadingTimes had `with
  TOSWImageGuiControl(Obj) do FFadeTime := fadetime`, and inside the `with` the name fadetime is the control's
  property FadeTime, so the time stayed 0 and each progress step ran a whole fade phase. Fixed without `with`
  (test port/tests/TestGuiFade.pas). A scan for the same pattern (a parameter named like a member of the
  with-object) found no other case.
- Frames: the ASAP cadencer ticked ~9000 times a second but the game drew ~25 frames (the original: one frame
  per tick, ~900 a second in the main menu on the hidden desktop, measured by reading the cadencer's FFrames and
  the buffer's FramesPerSecond from both processes). The LCL's Application.ProcessMessages asks
  MsgWaitForMultipleObjects for new input first and so left the waiting WM_PAINT behind the tick messages.
  OSWCadencer.ProcessQueuedMessages does what the VCL's did (also used by XProject.Sub_00718044 and the hello
  screen); now ~740 frames a second in the menu, one per tick (test port/tests/TestMessages.pas).
- Units in the editor: OSWFileOSS registered no format (no initialization section), so the skinned unit models
  (.oss) failed with "Unknown file extension" and the unit, left without meshes, gave an access violation in
  every frame. Registered now (test port/tests/TestVectorFormats.pas: every model extension the actors name).
- Cursor on a black square: CreateIconIndirect made an all-black (opaque) mask of the 24-bit LCL bitmap of the
  inverted alpha. XCursor.CursorFromImage builds a monochrome mask (test port/tests/TestCursor.pas).
- Mouse wheel (zoom of the camera): the game handles it in the main form's OnMouseWheel, the scene viewer
  (TOSWSceneViewer, put in the form by ParentWindow, no LCL parent) is the window under the cursor. The VCL
  hands an unhandled wheel turn up to the form; the LCL does not, and the form itself drops a wheel message when
  another window is under the cursor. TOSWSceneViewer.DoMouseWheel passes it up (test port/tests/TestWheel.pas).
- Test runs: `run.py --quiet --steps '...'` drives the game on the hidden desktop through logs\diagtest.txt
  (development builds): wait:N, shot:NAME (the game's own screenshot, PNG in the run folder; PrintWindow sees
  no OpenGL there), script:FILE, click:X,Y (client point; the game's cursor is moved there, the click goes to
  the drawing window), key:..., dump:scene (logs\scene.txt), trace:render (logs\render.txt: objects,
  matrices and fades of the frames of half a second). The main menu's Editor button is at 579,522 in the
  784x561 client area of the quiet runs.

## Buildings and ships, settings, cannons, full screen (2026-12-21)

- Building and ship models (.osm, OSWFileOSM): the loader set the count of the vertex, index and texture
  coordinate lists and then added the data, so every list began with as many zeros: all triangles used vertex 0
  and nothing was drawn (decals and attached flags were). Now only the capacity is set (TestVectorFormats).
- Skinned meshes drawn under a tangent-space shader state without tangent lists crashed (AV reading $10 in
  TSkinnedMeshObject, after the attack-area order of cannons, ~1700 times a second): such a mesh is drawn by the
  plain variant (SkinnedMeshUsesTangents, TestVectorFormats). Why the tangent tag was set there is not known
  (no reproduction in the editor).
- Script procedure GetGameObjectDefScalePropsByHandle was not registered: the random map scripts did not compile
  (the only declaration of the original missing in the port, checked against all script names of the data).
- GetProjectOptionAsString / SetProjectOptionAsString had no bodies: the settings menu showed empty values and
  applied nothing. Written from the binary (31 options, ProjectOptionIndex; TestScriptFunctions).
- Windowed -> full screen flashing: the LCL delivers Application OnActivate/OnDeactivate late (queued at
  WM_ACTIVATEAPP); a late deactivation minimized the full-screen window. Late events are dropped
  (OSWWin32Viewer.ApplicationActivationIsStale, TestActivation). Not run in quiet tests (changes the display mode).
- Open: after the cannon AV the user's error window took clicks but its edit did not repaint (child paints
  stayed at 10); an AV per frame in a quiet run (also inside glNewList) did not reproduce it.

## The code of the scripts (2026-12-22)
- The code that the script compiler emits is the original's: 2744 routines of all state machine files and of the
  global code, 11.3 MB, no difference after the addresses are named (`tools/port/scriptcode.py`,
  `tools/port/SCRIPTCODE.md`). The calls of the debugger hooks (script trace) are the only addition.
- `GameObjectDoProgressByHandle` was a register call: it took what EAX held for the handle and left its argument on
  the stack (0x657080, `ret 4`; TestScriptFunctions). No script of the game calls it, mods can.
- The text of a float constant is Delphi 7's `FloatToStr` (0x41D16C; TestScriptConstants). Script code does not use it.
- `GetGameObjectDefScalePropsByHandle` is registered in its place in the original's order (TestScriptFunctions).

## NaN and the control word of the game (2026-12-22)
- The game runs with every x87 exception masked (`$127F`), so x / 0 and the square root of a negative number go on
  as NaN. `build.py --diff` runs `$1372` and `$127F` at the same time; under `$127F` 26 routines differed, 8 more
  with 20000 inputs of another seed (`--inputs 20000 --seed 5EED --parts 3`). All follow the original's jumps now
  (OSWGeometry, XMath, XCollisionMask, D7Val; TestMaskedFPU). The rule is in `KNOWLEDGE.md`.
- XSpacePartition and XTerrainData had their own versions of some geometry routines. `Ceil` (0x4A6A6C) is not a
  ceiling above zero (2.5 gives 2): the sector count of an uneven map width and the brush span of a ramp were one
  step too large. The ray of `BBIntersectsRay` had a length rounded to Single (TestMaskedFPU).
- XDecalSet: a turn that is too sharp gives NaN and takes the turn step (0x808A5C), as in the original. No test.
- The harness crashed with 6000 inputs: the guarded memory of the zlib tests stayed on for the routines after them
  and its table of blocks ran over. It is given back after every call.
- Every float comparison of the game units is compared with the original's jump now: `tools/port/nancmp.py EXE --check`
  (2981 comparisons, list in `nancmp.txt`). 262 places changed, 245 of them in the simulation (TestNaN). They only
  matter for NaN. Nineteen earlier lines used `NotTrue` the wrong way round; 18 are corrected, one stays on purpose
  (settings window, 0x8ECCB1). A battle of 8 minutes with up to 8766 objects had no NaN unit; port and original as host and
  client had the same objects at each pause of two short network games.
- Open: 203 comparisons of the simulation where it is not known whether a NaN can arrive (mostly the map generator,
  throwing and falling, formations, cliffs, routes); 859 in drawing, interface and sound, not read one by one. Loops
  that may not end with a NaN start, in the original too: 0x7E4FF8, 0x79F564, 0x78B3AC, 0x84C63C.

## Checked development build
- `python tools/port/build.py --program Cossacks.lpr --target win32 --checks` builds a debug variant with run-time
  checks (`-Cr -Co -Ct -Sa`; `--object-checks` adds `-CR`, defines `OC3CHECKS`) into `.local/port/bin-chk-win32/Cossacks.exe` (units in
  `.local/port/chk-win32`, log `build-log-chk.txt`); the normal builds and `bin-win32` are not touched.
  `--tests --checks` runs the unit tests the same way. Code that wraps around as in the original (generators,
  hashes, rel32 displacements, IMUL products) turns the checks off locally with `{$PUSH}{$Q-}{$R-} ... {$POP}`;
  access-class casts (protected members) with `{$PUSH}{$OBJECTCHECKS OFF} ... {$POP}` (TestChecksFixes).

## Script handles, freed memory and leaks (2026-12-22)
- `port/compat/OC3ScriptMem`: GetMem, ReallocMem and FreeMem of the scripts keep the contents of a freed block until
  the memory is used again, as the original's memory manager does. The computer player's scripts read an army after
  they freed it (`_ai_ArmyJoin`, `_ai_CreateMinimalArmy`) and found a heap address as the count of its squads. Log
  lines "TPtrList.GetPointer : index" in 8 minutes of battle: original 0, port before 167; port with the fix 0 in its
  run of 4.5 minutes (TestScriptMem).
- `Clear` and `Clean` of `TPersistentObjectList` (VMT +48 forgets the items, +4C frees them) were exchanged or missing
  in 24 routines. Most lost memory: nearly all of the 220,000 extra blocks at the exit were the state machine
  library, and `TXDynamicUniforms` lost its items with every destroyed game object that had some. One freed twice:
  0x707FD4, the global script variables, types and constants, at the exit and at a reload of the global scripts. All
  497 routines with such a call on either side were compared by address with the machine code: no difference left
  (TestListItems).
- Heap at the exit (10^6 bytes, blocks), main menu only: original 97.9 in 23,784; port 111.2 in 243,440 before, 98.3
  in 25,739 after the first part of the fixes. After one game: original 101.4 in 37,815, port 101.7 in 40,468.
- Memory in use (MB of 2^20, the free memory of the heap not counted) in the menu after games 1 to 4 of 40 s, each on
  a new random map: original 304.8, 309.5, 312.2, 314.9; port 327.4, 330.2, 333.0, 349.9. After games 1 to 6 of 10 s:
  port 329.3, 332.1, 334.9, 349.9, 352.6, 355.4. The growth of about 3 MB a game is the topology zones, which the
  original loses too. The step of about 12 MB is one streamed sound of the game that stays loaded in the menu after
  some 5 minutes. The original has the same sound objects there; its count does not show their bytes, because Delphi's
  TMemoryStream takes its memory from Windows (GlobalAlloc), not from the memory manager. That is also a part of the
  difference between the two columns. In a peaceful game of 400 s: original 410.7 to 415.2, port 454.5 to 460.0.
- `port/diag/OC3Handles`: `Diagnostics.HandleCheck = true` counts every use of a handle whose game object was
  destroyed, with the script line, in the session log. A battle of 4.5 minutes: 41.3 million handles, 1,393 objects
  destroyed, no stale handle. `Compatibility.HandleGuard = true` keeps the memory of the last 65,536 destroyed objects
  back, so that a stale handle always gives nil. Both are off by default (TestHandles).
- Test commands (`logs/diagtest.txt`): `handles` writes the counts of the check, `heap` the bytes in use.

## Freed objects read by the original (2026-12-21)
- The original keeps some references past a frame or a tick and reads them after the object was destroyed (the
  highlight lists, the group data viewer, behaviour, effect, camera and track point targets). The original's heap
  keeps the old contents, FPC's writes into them: the highlight case broke the editor's OpenGL context for good.
  Destroyed scene objects and groups are now forgotten through `OSWScene.PortSceneObjectDestroyed`,
  `OSWScene.PortAddSceneObjectDestroyedHook` and `XGroup.PortGroupDestroyed` (TestEditorGLFailure,
  TestStaleReferences, TestStaleReferences2; DIFFERENCES.md).
- To find more: `build.py --program Cossacks.lpr --target win32 --heaptrc` (heaptrc, freed memory filled with $F0,
  exe in `.local/port/bin-gh-win32`) run with `run.py --segv-log --exe ...`
  (under gdb, every access violation with its stack in `runs/<time>/gdb.txt`).

## The editor on the screen, frame counter, bench (2026-12-22)
- The editor stood still on the screen while the game ran: within the LCL's paint (its own BeginPaint, the
  viewer's private DC) the viewer called BeginPaint again and drew into an empty clip region. Within the LCL's
  paint it now only draws (TestOwnDCPaint). `tools/port/stand.py` counts the frames that reach the screen.
- Development builds paint a line with frames per second, frame times, processor time and memory at the top left
  (`Diagnostics.ShowFPS`; `port/diag/OC3FrameMarker`, TestFrameMarker).
- Script threads (EvaluateFileThread, EvaluateCodeThread) stopped on an access violation: the debugger hooks,
  compiled in for the script trace, called the editor's script debugger window from the thread. The debugger is
  called on the main thread only (TestScriptThreadDebugger).
- `tools/port/bench.py`: the same scenario on the original and on the port; the base of the original and the port's
  series in `tools/port/bench-baseline` and `tools/port/bench-results`, the comparison in `tools/port/BENCH.md`.
