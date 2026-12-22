# Knowledge base: facts and pitfalls of the port

Things that were found once and must not be found again. Add a line when something costs more than a few minutes
to find out. Short entries; the details live in the commit, the test or `STATUS.md`.

## Building

- **FPC "Internal error 200611031" in `XCover.pas`** (or "Compilation raised exception internally", seen in
  `XSpacePartition.pas`). FPC 3.2.2 stops so after an interface change of a unit used there (stale `.ppu` files). Cure: empty the unit folder (`.local/port/<out>-win32`, `tests-win32`) and
  build again. `build.py` does this by itself once and says so ("note: FPC internal error 200611031").
- Builds: `python tools/port/build.py --program OpenCossacks3.lpr --target win32` (release: the debug information
  goes to `OpenCossacks3.dbg`, kept in `.local/port/symbols` by its CRC-32); `--out dbg --debug` (development
  build, line info inside the exe, defines `OC3DEVBUILD`); `--checks` (run-time checks); `--heaptrc` (freed memory
  filled with $F0, for reads of freed objects). Tests: `build.py --tests`, then `OC3Tests.exe --all --format=plain`
  (exit code 0; 217 meant a crash at the exit). Differential harness: `build.py --diff` (needs `cossacks_gog.exe` in
  the game folder).
- An incremental build after a `--out rel` build overwrites `.local/port/bin-win32/OpenCossacks3.exe`: build the
  debug one again when the tools need it (`logs\diagtest.txt` is read by development builds only).
- Unexplained so far: the debug build (no optimization) is faster than the release on houses, on leaving the
  editor and on the start of a game (`tools/port/BENCH.md`).

## Starting the game

- The exe reads the ini named after itself (`OpenCossacks3.exe` -> `OpenCossacks3.ini`, a test copy
  `CossacksTest.exe` -> `CossacksTest.ini`); a missing `OpenCossacks3.ini` is written with the defaults.
  `cossacks.ini` is not read by the port.
- **"Can not be run twice"**: the start-up mutex `UnicornStartup` (the original's; the port and the original block
  each other). `-restart` as the FIRST parameter gets past it (meant for the game's own restart). The port also
  accepts `-secondcopy` anywhere on the command line or `AllowSecondCopy = true` in its ini.
- Without `steam_api.dll` / `steamwrap.dll` next to the exe the game runs without Steam (no mods attached by Steam).
  Never run tests in the Steam folder.
- The game's working folder is the exe's folder (the program sets it at the start).

## Test runs and measurements

- `run.py --quiet` runs a copy (`CossacksTest.exe`, profile `Documents\oc3test`) on a hidden desktop of its own; it
  is driven by `--steps` through `logs\diagtest.txt` (development builds). Shots there come from the game itself.
- **Quiet runs and the game's own shots do not prove that frames reach the screen.** After changes to the viewer
  window, its DC, the OpenGL context or the render loop measure with `tools/port/stand.py fps` on the visible
  desktop (the editor once drew hundreds of frames a second and showed none: a second `BeginPaint` inside the
  LCL's paint emptied the clip region of the `CS_OWNDC` DC).
- Bench (`tools/port/bench.py`): the commands go through `bot.script`, which the game data runs every 20 GUI ticks
  (latency up to about 2 s). Never delete `bot.script` while the game runs (the game keeps believing it exists and
  fails every tick): replace it with an idle script. Script threads (`EvaluateFileThread`) must not call
  game-object functions; time transitions with a watching thread. Measure the window and its drawing area
  together after the restore of a maximized window (else the window became 136 x 39 and nothing was drawn).
- Destroying thousands of objects in the editor makes the ORIGINAL show "Context deactivation failed" (a modal box
  that holds its main thread); the port does not. The bench destroys nothing.
- The port's frame counter (`Diagnostics.ShowFPS`, on in development builds) costs about 0.05 ms a frame: about 4%
  at 500 frames per second and more.

## Free Pascal / LCL against Delphi 7 / VCL

- `TComponent` is 52 bytes in FPC, 48 in Delphi 7: native field offsets of its descendants are off by 4; fields are
  reached by name.
- The LCL's `Application.ProcessMessages` leaves a waiting `WM_PAINT` behind tick messages (one frame per tick needs
  the VCL's loop: `OSWCadencer.ProcessQueuedMessages`).
- The LCL does not pass an unhandled mouse wheel turn up to the form; it delivers `OnActivate`/`OnDeactivate` late.
- The LCL paints from inside a `BeginPaint` of its own and passes its DC (for a `CS_OWNDC` window: the window's own).
- The original does not use Delphi 7's memory manager but FastMM4 (installed at 0x40AAED; get 0x409A38, free 0x409D48,
  realloc 0x409EFC). The free of a small block (up to 2,604 bytes) writes only the header in front of it: the whole
  contents, the class pointer included, stay until the block is given out again, the last freed one first. The free of
  a medium block normally writes two pointers over its first 8 bytes. FPC's heap writes two pointers over the first 8
  bytes of every freed block, over the class pointer of an object. Reads of destroyed objects that are harmless in the
  original crash in the port (`DIFFERENCES.md`); find them with the `--heaptrc` build under gdb (`run.py --segv-log`).
- `TPersistentObjectList`: VMT +48 is `Clear` (0x89DE2C, forgets the items), +4C is `Clean` (0x89E1A0, frees them),
  0x89E1B4 frees the items and the list. The destructor of a list does not free the items.
- `Cardinal - Cardinal` is evaluated in 64 bits by FPC (32 bits in Delphi 7): cast where the wrap matters
  (`Integer(N - 1)` as a loop bound). `TList.Count` is an Integer: no issue there.
- NaN: FPC compiles `not (A > B)` as `A <= B`, which is False for NaN although `not` of False has to be True (3.2.2,
  -O1 and -O2; the same for `<`, `>=`, `<=`; a `not` around `and` / `or` is right). In the original a NaN jumps out of
  such a test. Never negate a float comparison with `not`; write `if A > B then ... else Exit`, or `NotTrue(A > B)`
  (`port/compat/D7Compare.pas`), and do not turn it back. `tools/port/nancheck.py` finds new ones.
- NaN: after `fcomp`, `sahf` the original's `jbe`, `jb` and `je` are taken for NaN, `ja`, `jae` and `jne` are not. So its
  `if A < B then` (a `jae` around the branch) runs the branch for NaN, FPC's does not. Where a NaN can arrive the port
  writes `if NotTrue(A >= B) then` with the address of the jump (movement and collisions, `TestNaN`).
- FPC's `Format` and `FloatToStr` differ from Delphi 7 for floats (the digits, the rounding of ties, the exponent):
  texts of the original use `D7FloatStr` (`D7FloatToStr`, `D7FormatG`, `D7Format`), checked by `build.py --diff`.
- The VCL re-reads the locale on `WM_WININICHANGE` (`D7IniChange`); the LCL does not.

- The game does not run under Delphi's x87 control word: the main thread of the original has `$127F` (53 bits, every
  exception masked) in a game, the port has it too; `build.py --diff` runs both sides under it and under `$1372`.
- NaN in a comparison: Delphi 7 (`fcomp`, `sahf`, `jb` / `jbe` / `je`) takes it for below and for equal, FPC answers
  False to everything but `<>`. FPC also turns `not (a >= b)` into `a < b`. So `if a < b then X else Y` of the
  original is written `if a >= b then Y else X`, and `a = b` as neither below nor above. Look at the operand order
  of the original's `fcomp`: for `c < x` compiled with the constant first the branch is the other one.
- The LCL ends the program with `Halt`, without a message, at an exception that reaches `TApplication.HandleException`
  while it still handles another one. A modal box opened from an exception handler runs the timers of the game, so the
  next error under it ended the game without a report. Open such a box from the message loop
  (`Application.QueueAsyncCall`, `OC3DiagLCL`).

## Script engine

- The port compiles hooks into every script (script trace of the error reports). A script the caller did not compile for
  the debugger gets hooks that only feed the trace (`DSManager.cPortTraceOnly`): the original has no hooks there, and
  the call of the debugger window took a third to a half of the time of large scenes. The debugger's own hooks call
  the window on the main thread only: from a script thread they read the main thread's freed watcher.
- The compile lock (`TDSManager.F40`) lets its own thread in again and belongs to one manager: a value that holds for
  one compilation is a threadvar and is put back at the end.
- `scriptcode.py` names a number that is also the address of an object or a string; a float constant can be one by
  chance. Such a guess on one side only is no difference when the numbers are equal.
- A list that grows by a fixed step costs little in the original (FastMM4 leaves room behind a grown block) and much in
  the port: FPC's heap copies a large block at every step and gives the old one back to Windows. The instruction list of
  the longest script has 800,000 entries (`X64_Command` 0x52914C).
