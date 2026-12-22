# Where the port is slower than the original, and why

Phase 1: measurements and a plan. Phase 2: items 1 to 4 of the plan are done, see "Items 1 to 4: what is done". The
scenario is the one of `BENCH.md`: that document says how much slower the port is, this one says where the time goes.
All numbers outside that section are from phase 1, before any change.
The condition for every change below: the simulation gives the same bits as before (rounding, order of lists and
events, unique ids, random numbers, NaN), and so the network game does not change.

Marks: **proven** (measured or compared), *inferred*, open.

## In short

1. **The debugger hooks of the script trace are the main cause** (proven: the same exe with
   `Diagnostics.ScriptTrace = false`). The port compiles a call of the debugger hook into every statement of every
   script; the original does so only for a script that is being debugged. Each call makes an object, takes and
   releases an interface and looks for breakpoints, for the editor's script debugger window that nobody opened. The
   trace itself (`OC3Diag.DiagScriptPoint`) is cheap, the call of the window is not.
2. **The script compiler's instruction list grows by 512 entries at a time** (proven). FPC's heap copies the whole
   list each time and gives the old block back to Windows; the memory manager of the original (FastMM4) does not show
   this cost. 2 s of the program start, 3 s of a game start.
3. **At -O1 every local variable lives in memory** (proven by the samples); Delphi 7 keeps them in registers. With a
   few small float routines that the original has in assembler this is nearly all of the rest.
4. Both programs spend about 5 s of a game start reading the pattern files in pieces of 1 to 24 bytes, and most of
   the program start on testing video modes. The port can be faster than the original there.

FPC's heap in general, exceptions, try frames, range checks, virtual calls, the LCL's messages and the frame counter
are **not** causes: together a few percent.

## Items 1 to 4: what is done

Processor time of the main thread (median, in brackets (max - min) / median) and the frame rate. 4 runs of each build in
turn, no other copy of the game running, the script trace on as in every normal game. "Before" is fc9be9e83, so it has
the HUD; "after" has items 1 to 4 and the later opening of the error message (it runs only after an error).

| | Original | Before | After | Frames a second or seconds on the clock: original / before / after |
|---|---:|---:|---:|---:|
| Start, s | 11.73 (4%) | 18.36 (2%) | **13.09** (1%) | 12.7 / 19.3 / 14.0 s |
| Menu, ms | 1.12 (9%) | 1.42 (7%) | 1.43 (7%) | 875 / 700 / 684 |
| Empty editor, ms | 0.84 (1%) | 1.05 (1%) | 1.04 (1%) | 1171 / 933 / 949 |
| 1000 hussars, ms | 6.96 (1%) | 10.01 (2%) | **9.22** (1%) | 142 / 99 / 107 |
| 5000 hussars, ms | 34.3 (3%) | 80.5 (4%) | **47.7** (1%) | 28.9 / 12.3 / 20.8 |
| Leaving (hussars), s | 0.97 (69%) | 4.17 (4%) | **1.09** (69%) | 0.7 / 3.1 / 0.9 s |
| 1000 houses, ms | 6.78 (0%) | 22.2 (7%) | **9.44** (0%) | 147 / 45 / 105 |
| Leaving (houses), s | 0.59 (32%) | 2.80 (18%) | **0.84** (54%) | 0.7 / 2.6 / 0.8 s |
| Game start, s | 13.62 (1%) | 35.8 (3%) | **11.89** (1%) | 17.8 / 39.8 / 16.0 s |
| Game, ms | 2.15 (7%) | 3.10 (7%) | 2.92 (10%) | 462 / 321 / 340 |

A game starts faster than in the original. What is left: 5000 hussars take 39 % more time than in the original, houses
39 %, 1000 hussars 32 %, the running game about 36 %, the start 12 %. Menu, empty editor and running game did not change
beyond the spread. The highest memory use of a run is 1087-1134 MB, before 1086-1119 MB, original 1034-1062 MB.

The items one after another, each build with the items before it; another series of 4 undisturbed runs each, only the
two starts, processor time in s:

| | Before (series above) | Item 1 | + item 2 | + item 3 | + item 4 |
|---|---:|---:|---:|---:|---:|
| Start | 18.36 (2%) | 15.91 (1%) | 13.40 (3%) | 12.96 (2%) | 13.01 (2%) |
| Game start | 35.8 (3%) | 19.52 (1%) | 17.22 (1%) | 16.67 (1%) | 11.95 (0%) |

"Before" is from the other series, where a game start comes after the editor steps: the gain of item 1 there is a
direction, not an exact number. The gain of item 3 at the start of the program is inside the spread. Items 2 to 4
work at the compilation of scripts and the loading of maps, so the gain with hussars and houses is *inferred* to be
item 1 alone.

| # | What was changed | Different from the plan |
|---|---|---|
| 1 | The hooks that only the script trace asked for call `PortTracePoint`, `PortTraceEnter` and `PortTraceLeave`, which do not call the debugger window. | The mark is kept in a threadvar during a compilation, not in a plain variable: scripts are compiled on several threads. With a plain variable 85 of 300 scripts got the wrong hooks in the test. |
| 2 | The instruction list grows by 512 entries and a quarter of its size. | A quarter, not a half: less unused memory. The longest script has 821,756 instructions. |
| 3 | `D7SameText` (0x40BE30, the length first) in `dsBase`, `XPattern` and `X64_Library`. | - |
| 4 | A pattern file is read in one piece; the pieces are taken from memory in the old order. If the one read is not complete, the file is read in pieces as before. | The "in memory" option of the archives is not used: it raises an exception on a cut archive. |

One result differs on purpose: a pattern file cut before its first 5-byte tile gave tiles from a variable that was
never set, in the original too. They are 0 now (`DIFFERENCES.md`, undefined values).

Proven after each item: all unit tests, `--diff` 0 of 434 under both control words, the code of all 344 compiled scripts
(menu, start, all state files) equal to the original's; item 1 changes only the three hook addresses, items 2 to 4
nothing. Item 4 also: all pattern files of the game give the same grids with the old and the new code, and `saves.py
check` passes for two games (one saved by the port, one by the original; save and replay of each).
Error reports of a script fault before and after differ only in time, addresses and the list of Windows modules.

## The method

`tools/port/perf.py` runs the scenario of `bench.py` (its scripts, cameras and settings) with a light copy of the game
on the hidden desktop.

- **Processor time of the main thread:** `QueryThreadCycleTime`, divided by the frames of the engine's own counter,
  which is read from the memory of the game. `--plain` measures only this; use it to compare builds.
- **The sampler** stops the main thread about 700-850 times a second, reads its registers and the words of its stack
  that are return addresses, and lets it go on. Each sample is weighted with the cycles used since the last one, so
  waiting is not counted as work. The sampler makes the game about 3 % slower, 8 % with 5000 hussars.
- **Names:** the original's routines from `cossacks_idr.map`, the port's from the symbols and the DWARF data of its
  `.dbg`. The names and comments of the port carry the original's addresses, so both stand side by side by address.
- The callers are worked out from the stack without frame pointers: a return address counts when the call in front of
  it goes to the routine reached so far. Behind virtual calls a wrong caller can appear, and in the original more
  often; the time inside a routine itself does not depend on this.

    python tools/port/perf.py run original o1          # about 2 minutes, port 2.5
    python tools/port/perf.py run <exe> p1 --ini Diagnostics.ScriptTrace=false
    python tools/port/perf.py own o1 p1 h5000          # the routines with the largest differences
    python tools/port/perf.py pair o1 p1 h5000         # with everything they call
    python tools/port/perf.py median A-orig A-rel      # runs A-orig-1.., A-rel-1.. of --plain

### Is the hidden desktop the same as a visible window?

| | BENCH.md, visible | here, hidden |
|---|---|---|
| | original / port, port at | original / port, port at |
| Menu, fps | 819 / 602, 74 % | 836 / 603, 72 % |
| Empty editor, fps | 1063 / 800, 75 % | 1124 / 878, 78 % |
| 1000 hussars, fps | 136 / 86.2, 63 % | 137 / 92.1, 67 % |
| 5000 hussars, fps | 28.7 / 11.8, 41 % | 26.3 / 10.5, 40 % |
| 1000 houses, fps | 140 / 45.6, 33 % | 140 / 50.4, 36 % |
| Game, fps | 427 / 305, 71 % | 423 / 296, 70 % |
| Leaving the editor (hussars), s | 0.52 / 3.30, x 6.3 | 0.66 / 3.31, x 5.0 |
| Leaving the editor (houses), s | 0.49 / 2.75, x 5.6 | 0.65 / 2.72, x 4.2 |
| Start button to a running game, s | 13.6 / 38.1, + 24.5 | 18.6 / 42.3, + 23.7 |
| Start to the menu, s | 8.9 / 16.2, + 7.4 | 13.5 / 21.8, + 8.4 |

The **frame rates have the same ratio** within a few percent. The starts take 4-5 s longer on the hidden desktop, for
both programs, so there the difference in seconds is comparable and the ratio is not. For the game start the processor
time (14.3 / 38.1 s) is close to the seconds of the visible runs; the extra 4 s are waiting (*inferred*: Windows does
not keep a fine timer for a process without a visible window, so each `Sleep(1)` of the game lasts up to 16 ms). For
the program start it is processor time inside the tests of the video modes, see below.

**Spread** of the processor time per frame, (max - min) / median, 3 runs of the original and 4 of the port: 3-13 % for
most steps, up to 29 % for the port with 5000 hussars and with houses, 20-70 % for leaving the editor (under a second
for the original). Other test copies of the game ran at times; the whole PC was at 5-18 %. A difference below about 10
% needs more runs than these.

## Which class of cause, per step

Processor time of the main thread, sampled: milliseconds a frame; seconds for the starts and for leaving the editor.
"No trace" is the same release exe with `Diagnostics.ScriptTrace = false`.

| Step | Original | Port | under the hooks | Port, no trace |
|---|---:|---:|---:|---:|
| Start, s | 12.8 | 20.2 | 2.6 | 16.5 |
| Menu | 1.22 | 1.68 | 0.03 | 1.62 |
| Empty editor | 0.93 | 1.13 | 0.02 | 1.14 |
| 1000 hussars | 7.5 | 10.6 | 0.9 | 9.8 |
| 5000 hussars | 40.4 | 98.7 | **36.9** | 53.0 |
| Leaving the editor (hussars), s | 1.6 | 4.0 | **2.7** | 1.7 |
| 1000 houses | 7.3 | 19.3 | **10.4** | 8.5 |
| Leaving the editor (houses), s | 0.5 | 3.1 | **2.3** | 0.9 |
| Game start, s | 14.1 | 37.2 | **17.8** | 19.2 |
| Game | 2.40 | 3.66 | 0.24 | 3.01 |

What is left without the trace, port minus original:

| Class | 5000 hussars, ms | 1000 houses, ms | Game, ms | Menu, ms | Game start, s | Start, s |
|---|---:|---:|---:|---:|---:|---:|
| Game code | **+11.1** | **+1.12** | **+0.61** | **+0.21** | +0.85 | +0.16 |
| Move of large blocks (the list of point 2) | 0 | 0 | 0 | 0 | **+2.28** | **+1.66** |
| Windows (memory given back, files, messages) | +1.0 | +0.09 | +0.02 | +0.38 | +0.82 | +0.59 |
| Driver and OpenGL | -0.4 | -0.02 | -0.05 | -0.20 | -0.06 | 0 |
| CompareText, SameText | 0 | +0.02 | +0.01 | 0 | **+0.93** | **+0.63** |
| Other RTL and LCL (reference counts, pictures) | +0.8 | -0.03 | +0.02 | +0.01 | +0.77 | +1.02 |
| Strings, dynamic arrays | 0 | 0 | 0 | 0 | -0.63 | -0.55 |
| Heap and threadvars | 0 | 0 | 0 | 0 | -0.06 | -0.08 |
| Script code | 0 | 0 | 0 | 0 | +0.07 | 0 |

- **Heap:** FPC's heap is no slower than FastMM4 here, but for growing large blocks. A heap with FastMM4's rules would
  bring nothing in a frame and about 2 s at the start and 3 s at a game start, which a change in one line brings too.
- **OpenGL:** the time in the driver is the same as the original's in every scene. That the port makes the same calls
  is *inferred* from this; the calls were not counted.
- **Menu:** in the first seconds after the start the driver of the test PC works with a second thread and makes
  the main thread wait at every query (0.33 ms a frame). It stops this by itself, after 5 s in one run and later in
  another; the original was past it when the menu was measured. After it the port needs 1.52 ms against 1.22.

### The game code by the kind of instruction

Time inside the exe, by the instruction the thread stood at (5000 hussars, without the trace):

| Instruction | Original, ms | Port, ms |
|---|---:|---:|
| `mov` from or to a local variable | 0.3 | **10.9** |
| other integer code | 7.4 | 11.3 |
| x87 with 32 and 64 bit numbers | 5.7 | 3.8 |
| x87 with 80 bit numbers in memory | 0.1 | 0.8 |
| call, push, ret | 4.5 | 3.2 |

With 1000 houses 80 bit numbers in memory take 1.25 ms (original 0.09), 1.05 of it in one routine of ten lines,
0x50DFE0.

## The slow cases by routine

Time inside the routine itself, original / port without the trace.

**5000 hussars**, ms a frame:

| Routine | Original | Port | What it is | Kind |
|---|---:|---:|---|---|
| 0x4A2C34 `OSWGeometry` | 3.4 | 7.3 | blend of two matrices, straight assembler in the original, two loops in the port | drawing |
| 0x81F8C4 `OriginalRectangle` | in 0x81F8A4 | 1.7 | the rectangle of an object, a record as result | **simulation** |
| 0x4F83CC, 0x4F8404, 0x4F7CC8 | 0.5 | 2.0 | bone matrices of a frame, one more copy of the matrix | drawing |
| 0x820058, 0x50FF30, 0x4A2414 | 1.2 | 2.0 | contacts of the space partition | **simulation** |
| 0x7C4798, 0x7C46B8, 0x7C4BD4 | 1.2 | 1.3 | game object | both |
| 0x866B88 `XStateMachine` | 0.02 | 0.4 | arguments of a state | **simulation** |

With everything called: drawing 32.6 / 40.6 ms, the simulation step 6.9 / 11.1 ms.

**1000 houses** (7.3 / 8.5): 0x50DFE0 `XMath` 0.11 / **1.12** (a determinant: four 80 bit numbers written and read
again), 0x43A2AC `Sign` 0.08 / 0.27. All called by the view frustum test 0x828FC0.

**Game** (2.40 / 3.01): 0x50DFE0 0.02 / 0.21, fog of war (0x763080, 0x7628E4, 0x762A14) 0.21 / 0.39, small vector
routines of `OSWGeometry` 0.05 / 0.15.

**Leaving the editor:** with the trace 2.3-2.7 s are under the hooks; without it the port is as fast as the original.

**Start of a game**, s of processor time:

| What | Original | Port, no trace |
|---|---:|---:|
| pattern files read in pieces of 1-24 bytes (0x75CA34, twice) | 5.1 | 5.1 |
| pixels of a bitmap read one by one with GDI (0x610750) | 1.6 | 1.6 |
| the instruction list copied (0x52914C) | 0 | 2.2 |
| its old blocks given back to Windows | 0.1 | 0.6 |
| names compared (0x51FD84 script names, 0x75D11C patterns, 0x52258C instructions) | 0.8 | 1.7 |

`SameText` of Delphi 7 (0x40BE30) compares the lengths first; FPC's compares the letters.

**Start of the program:**

| What | Original | Port, no trace |
|---|---:|---:|
| `ChangeDisplaySettings(CDS_TEST)` for every video mode (0x57A5A4) | 8.8 | 8.7 |
| the instruction list copied, its blocks given back | 0 | 2.1 |
| names compared | 0.5 | 1.1 |
| BMP files through the LCL's reader (pixel by pixel) | 0.1 | 0.5 |

On a visible desktop the video modes must take less (the whole start of the original is 8.9 s there); how much is open.

## Why the debug build looked faster than the release

- `build.py` compiles **both with -O1**. "Debug" only keeps the line data inside the exe and defines `OC3DEVBUILD`.
  The note "no optimization" in `BENCH.md` is wrong. Proven: outside the units of `port/diag` every routine has the same
  size in both, only its place differs (the game code by 1216 bytes, the RTL by 16).
- Here both are equally fast: 5000 hussars 94.9 / 93.5 ms, houses 19.7 / 19.3, leaving the editor 3.31 / 3.11 s, game
  start 38.1 / 38.4 s (4 runs each, inside the spread); without the trace too.
- So the difference in `BENCH.md` did **not** come back here, and its cause is **open**. *Inferred:* the three cases
  where debug won there are the ones that run mostly under the hooks (54 %, 68-75 % and 48 % of the time), a path of
  many small routines that may depend on where they lie in memory. Three release builds shifted by 16, 32 and 48 bytes
  were made to test this, but not run. After plan item 1 this path is gone and the question with it.

## Experiments

Median and, in brackets, the spread (max - min) / median. Processor time of the main thread in ms a frame or in s;
for leaving the editor the seconds on the clock.

| | Original | Release | Release, no trace | Debug | Debug, no trace | -O2, no trace |
|---|---:|---:|---:|---:|---:|---:|
| Start, s | 12.63 (3%) | 20.90 (19%) | 17.10 (16%) | 20.73 (5%) | 16.78 (7%) | 16.14 (6%) |
| Menu | 1.18 (12%) | 1.60 (13%) | 1.55 (9%) | 1.52 (12%) | 1.51 (9%) | 1.47 (7%) |
| Empty editor | 0.87 (4%) | 1.11 (6%) | 1.09 (10%) | 1.09 (3%) | 1.09 (5%) | 1.06 (10%) |
| 1000 hussars | 7.21 (4%) | 10.75 (7%) | 9.74 (8%) | 10.50 (8%) | 9.52 (4%) | 8.95 (13%) |
| 5000 hussars | 37.60 (5%) | 94.93 (11%) | 53.69 (24%) | 93.48 (23%) | 50.29 (7%) | 45.58 (28%) |
| Leaving (hussars), s | 0.66 (26%) | 3.31 (9%) | 0.73 (19%) | 3.11 (7%) | 0.69 (30%) | 0.74 (38%) |
| 1000 houses | 7.09 (3%) | 19.71 (29%) | 8.52 (8%) | 19.26 (7%) | 8.58 (5%) | 7.81 (9%) |
| Leaving (houses), s | 0.65 (32%) | 2.72 (18%) | 0.77 (16%) | 2.74 (5%) | 0.75 (7%) | 0.63 (31%) |
| Game start, s | 14.33 (4%) | 38.10 (11%) | 19.40 (4%) | 38.35 (6%) | 19.71 (4%) | 18.79 (15%) |
| Game | 2.34 (5%) | 3.36 (5%) | 3.07 (11%) | 3.38 (13%) | 3.01 (18%) | 2.93 (10%) |
| Runs | 3 | 4 | 4 | 4 | 4 | 4 |

| | msvcrt heap | msvcrt heap, no trace | hook | fast | fast, -O2 | fast, no trace | no trace, frame counter on |
|---|---:|---:|---:|---:|---:|---:|---:|
| Start, s | 27.25 (2%) | 20.77 (12%) | 18.08 (2%) | 14.70 (1%) | 14.25 (0%) | 14.71 (4%) | 16.53 (0%) |
| Menu | 1.56 (10%) | 1.65 (13%) | 1.59 (18%) | 1.52 (6%) | 1.38 (0%) | 1.55 (13%) | 1.53 (7%) |
| Empty editor | 1.15 (10%) | 1.11 (6%) | 1.09 (0%) | 1.10 (4%) | 1.03 (0%) | 1.06 (1%) | 1.13 (3%) |
| 1000 hussars | 10.85 (17%) | 9.74 (3%) | 10.09 (5%) | 9.04 (4%) | 8.21 (1%) | 8.80 (0%) | 9.95 (3%) |
| 5000 hussars | 114 (31%) | 52.57 (14%) | 59.95 (12%) | 48.19 (1%) | 45.49 (7%) | 49.08 (2%) | 54.87 (1%) |
| Leaving (hussars), s | 3.75 (10%) | 0.72 (30%) | 0.91 (24%) | 0.95 (12%) | 0.81 (14%) | 0.75 (24%) | 0.74 (23%) |
| 1000 houses | 25.52 (15%) | 8.60 (17%) | 9.02 (2%) | 7.87 (2%) | 6.98 (2%) | 7.44 (4%) | 8.67 (1%) |
| Leaving (houses), s | 3.28 (10%) | 0.85 (20%) | 0.79 (10%) | 0.77 (1%) | 0.82 (19%) | 0.60 (5%) | 0.67 (35%) |
| Game start, s | 47.79 (7%) | 25.75 (8%) | 21.05 (1%) | 12.58 (1%) | 11.77 (4%) | 11.20 (2%) | 19.49 (1%) |
| Game | 3.43 (11%) | 3.18 (14%) | 3.17 (2%) | 2.92 (1%) | 2.79 (5%) | 2.91 (10%) | 3.02 (9%) |
| Runs | 4 | 4 | 2 | 2 | 2 | 2 | 2 |

- **hook:** the trace on, the call of the debugger window off (plan item 1). **fast:** this and trial versions of the
  items 2, 3, 4 and of the first two routines of item 5.
- **Dropped runs.** The third and fourth round of the last five columns ran beside three copies of the network test.
  Both rounds were left out for every build, so **only two runs are left there; take it as a direction, not as an exact
  number.** They would have changed the picture: with them "fast, -O2" needs 53 ms with 5000 hussars, not 45. One run
  of the original was left out because its hussars were never made (917 fps with "1000 hussars"). The repeats were
  not made: the PC was needed for the network tests.
- The last five columns were measured after all the others. Compare builds of one series first.

What they say:

- Trace off: 5000 hussars 95 to 54 ms, houses 19.7 to 8.5, game start 38 to 19 s, leaving the editor 3 to 0.8 s.
- "hook" brings most of that with the trace still on: 60 ms, 9.0 ms, 21 s, 0.9 s.
- "fast" against "hook": game start 21 to 12.6 s (the original 14.3), start 18.1 to 14.7 s, 5000 hussars 60 to 48 ms.
  How much each of its changes brings was not measured apart; the plan takes that from the profile.
- -O2 against -O1 without the trace: 1000 hussars -8 %, houses -8 %, 5000 hussars -15 % but with a spread of 28 %;
  menu, editor and game are inside the spread.
- The C runtime's heap: never faster beyond the spread, and slower at the start (+6 s, without the trace
  +4 s) and at a game start (+10 s, +6 s).
- The frame counter costs nothing that these runs can show.

## What proves that a change is safe

- `build.py --diff`: 434 routines of the original exe against the port, bit for bit, under both control words.
  **At -O2 and at -O3 433 of 434 stay identical** (3.5 million inputs); the one is 0x510718, which never sets its
  result: the original returns what lies on the stack there, the port False.
- The unit tests: 328 of 328 pass at -O1 and at -O2.
- `scriptcode.py`: the code of every script stays the same.
- `saves.py`, `net.py run` with `objects`: the simulation, compared by unique id. Not run for the experiments here.
- Why -O2 keeps the x87 results: FPC never keeps x87 numbers in registers across statements (*inferred* from its rules
  for register variables, in line with the comparison above); under the game's control word (53 bits) an 80 bit store
  is exact, and stores to Single and Double stay where the source has them.
- What -O2 can change: a routine that reads a variable it never set gets another value. The compiler names 30 such
  places in the game code today; each must be looked at before.

## The plan

Order: gain against risk. "Simulation" marks the items that touch code the simulation runs; each of them is a change of
its own, with `--diff`, `saves.py` and `net.py run` with `objects` before and after. Gains are for one player's PC.

| # | Change | Gain | Work | Simulation? | Proof |
|---|---|---|---|---|---|
| 1, done | Hooks 0x51D010, 0x51D0C4, 0x51D174 call the debugger window only for a program that was compiled with the original's own debug option; the trace of the error reports stays. See "Item 1 in detail". | 5000 hussars 95 to 60 ms, houses 19.7 to 9.0, game start 38 to 21 s, leaving the editor 3 to 0.9 s (build "hook", 2 runs) | small | no: same script code, only the window's bookkeeping falls away | unit test for both kinds of program, `scriptcode.py run --trace`, `net.py`, `saves.py` |
| 2, done | `X64_Command` 0x52914C grows by a part of its size, not by 512 entries. | about 2 s at the start, 2.5-3 s at a game start (profile) | one line | no: the compiler of the scripts | `scriptcode.py`: every script the same code |
| 3, done | `SameText` of Delphi 7 with the length first, in `dsBase`, `XPattern`, `X64_Library`. | 0.6 s and 0.9 s (profile) | small | the result is the same Boolean for every input, names only | unit test against FPC's for all bytes, `scriptcode.py` |
| 4, done | Pattern files 0x75CA34 read into memory once, then in the same pieces. | up to 5 s at a game start, faster than the original (profile) | small | loads map data: the same bytes in the same order | compare the loaded grids; `saves.py` |
| 5 | 0x50DFE0 (determinant), 0x4A2C34 (matrix blend) and `Sign` written as the original's x87 instructions. | houses 1 ms, 5000 hussars 4 ms a frame (profile) | small | **yes**, geometry is shared | `--diff` under both control words: the trial versions of the first two were identical |
| 6 | -O2 for the units that only draw (`OSWVectorFileObjects`, `XFOWRender`, `XViewFrustum`, GUI). | a part of item 7, not measured apart | medium: look at each warning "not initialized" first | no, if the unit list is right | `--diff`, unit tests, a rendered frame compared |
| 7 | -O2 for everything. | about 8 % with many units or houses, else inside the spread | small, the proof is the work | **yes** | all of the above, and long `net.py` runs port against original |
| 8 | Contacts of `XSpacePartition` (0x81F8C4, 0x820058) without copies of the rectangle record. | up to 2-4 ms a frame with 5000 hussars (profile) | medium | **yes**, order of contacts | `--diff`, `net.py`, `saves.py` |
| 9 | Pixels of the height bitmap (0x610750) through `ScanLine`; the LCL's BMP reader for the start. | 1.6 s at a game start, 0.4 s at the start (profile) | medium | 0x610750: **yes**, it makes the map | the heights compared one by one |
| 10 | Video modes tested when the options need them. | open: 8.7 s here, less on a visible desktop | medium | no | the list of modes compared |

Not worth it: another heap (the "msvcrt heap" columns are not faster anywhere and much slower at the starts), the frame
counter, the LCL's messages. Never: `-OoFASTMATH`, SSE floats; both change results.

**After item 1 the script trace can stay on by default.** If the numbers must improve today without a new build,
`Diagnostics.ScriptTrace = false` in the ini does it, at the price of error reports without the script line.

## Item 1 in detail: the superfluous call

**What the original does.** With option bit 6 ($40) the script compiler writes calls into the script's code:
0x52AEE4 a call of 0x51D0C4 at the entry of a routine, 0x52AD2C a call of 0x51D010 in front of each statement, 0x52B00C
a call of 0x51D174 at the exit. The compiler tests the bit, for the statements at 0x534996. Without the bit nothing is
written. The bit comes only from the debug flag of a state (0x8649F8 asks 0x864A80, the constant is at 0x864A30) or of
the library script (0x706508); 0x70653C hands the options on unchanged.
So in a normal game **no script has a hook**. The samples agree: of 66,042 of the original none is inside or under a
hook, of 83,782 of the port 19,745 are.

A hook that is there takes the installed debugger (0x51B6E8, variable 0x902F64), makes a watcher object (0x51B6FC),
calls the debugger's method (for the statement `call [ecx+$10]` at 0x51D074) and frees the watcher (0x51D087).

**What the port adds.** `TXDMScript.Sub_0070653C` sets bit 6 for every script while the script trace is on. Each hook
then does two things: `DiagScriptPoint` / `DiagScriptEnter` / `DiagScriptLeave` (needed for the reports, cheap), and
`DebuggerSourcePoint` / `DebuggerEnter` / `DebuggerLeave` in `DSProgram.pas`, which run the original's debugger part.
**This second call is the superfluous one**, whenever only the port asked for bit 6. It must stay when the original's
own option asked for it: then the editor's debugger is really in use.

**The change.** The address of the hook is a constant in the script's code, so the choice is made once, while compiling:

1. `Sub_0070653C`: if the caller did not set bit 6, set it and also a mark of the port (bit 31 of the options; the units
   `ds*`, `DS*` and `X64*` test no bit above 16).
2. `TDSManager.Sub_00534F30`, after `F40.Acquire`: take the mark out of the options and keep it in a threadvar for this
   compilation, so that no script object ever carries it; put the old value back in the `finally`.
3. The three emitters in `X64_Command` write the address of a new routine that only calls the `Diag...` part when the
   mark is set, else the old address. The arguments and the number of instructions stay the same.

The three old routines stay as they are, so `TTestScriptThreadDebugger` must still pass unchanged.

**What else falls away, and why this is nearer to the original:** `Close` of the debugger window after every outermost
script, and the stop at a breakpoint in a script without the debug flag. The watcher objects are no longer made, so
later objects get other addresses in memory. The scripts see addresses as handles; code that orders by them would
already differ between two runs of the original, but this is the one path by which the change could be felt, so the
proof covers it.

**The proof, in this order:**

1. *Script code:* `scriptcode.py run --trace` before and after. Its list `HOOKS` names the three hooks and needs the
   three new names. Wanted: no difference to the original once the hooks are taken out, and between old and new port
   only the three addresses.
2. *Reports:* unit tests. New ones: a script compiled without bit 6 calls a counting debugger 0 times and still gives
   the same `DiagScriptTraceText` (routine, line, column, depth) as before, for nested calls, for an exception that
   leaves two routines, and in a second thread; a script compiled with bit 6 calls the debugger as often as before.
3. *Simulation:* `saves.py` and `net.py run` with `objects`: the same unique ids, order, positions and random state,
   old port against new port and port against original.
4. *Time:* `perf.py run ... --plain` for h5000, houses, game_start; expected are the numbers of the build "hook".

The build "hook" had the call off for every script. It passed 327 of 328 unit tests; the one that failed asks for the
debugger call and is the reason why the call must stay for debugged scripts. Steps 1 and 3 were **not** run for it.

## Found on the way: classes that were not registered

The original registers `TXGroupHUDCollection` (0x5F43E8) and `TXButton` (0x57F0A8) with the GUI's class list, the port
measured here did not. So it never made the elements `hud` and `envhud` (proven with a scratch build). Both, and a third
missing registration (`TTGAImage` for tga files, 0x543224), have been fixed since.

**Every number of the port in this document is from before that fix.** The original spends about 0.5 ms a frame on the
HUD with 1000 houses, the port spent nothing: expect the port's houses to be about 0.5 ms slower than written here, also
in the builds "hook" and "fast". That "fast, -O2" reaches the original with houses is due to this. What the fix
changes in the other steps was not measured. The numbers of "Items 1 to 4: what is done" are from after the fix.

## What the hidden desktop cannot show

- The start and the game start in seconds as a player sees them (timer, video modes). Use processor time here and
  `bench.py run --visible` for the final numbers.
- Whether the driver's second thread in the menu behaves the same in a visible window.
- Frames that reach the screen, full screen, vertical sync, sound (off here).
