# The code of the script compiler, compared

The game compiles its scripts to x86 code in memory; nothing of it is saved on disk. `tools/port/scriptcode.py` takes
that code out of the original and of the port and compares it.

    python tools/port/scriptcode.py run            # both programs, every state machine file, about 3 minutes
    python tools/port/scriptcode.py run --trace    # the port with its script trace on (its default for players)
    python tools/port/scriptcode.py dump port OUT.gz --steps menu,game --seconds 60
    python tools/port/scriptcode.py compare A.gz B.gz       # under a second
    python tools/port/scriptcode.py show A.gz "part of the source"
    python tools/port/scriptcode.py selftest

It needs the original `cossacks_gog.exe` and a debug build of the port (its symbols name the routines). The copy of the
game has its own folder (`.local/port/run`), ini and save folder and runs on the hidden desktop. Steps: `menu` (the
start), `all` (every `.aix` file of the data, compiled but not run), `editor`, `game` (a map and three computer
players of other nations).

## How scripts are compiled

| Step | Original | Port |
| --- | --- | --- |
| compile a source text | `TDSManager` 0x534F30 | `DSManager` |
| expressions and statements to instructions | `TDSCompiler` 0x52F200..0x534D2B | `dsCompiler` |
| instruction lists | `TX64_Commands` 0x528F94..0x52D7B0 | `X64_Command` |
| link: frames, parameters, encoding, fixups | 0x52E7BC, 0x52E2F0, 0x52DE34 | `X64_Linker`, `X64_InstrStream` |
| install the code in the program object | 0x51F8A8 | `dsBase` |

The global code (`dmscript.source` with the files of `scripts/lib`) is one program of 2.6 MB with 2000 routines. A
state of a state machine is compiled when it first runs (0x864C6C), a file or text of `EvaluateFile` / `EvaluateCode`
each time it runs. There is no line table; with compile option $40 calls of the debugger hooks stand in the code.

## What is compared

- Breakpoints in the five routines above give each compilation: source, options, errors, code, fixups, instruction
  records, labels, routines with their frame and parameter sizes, constants, types with the offsets of their fields.
- An address is replaced only when it is known what it points to: the encoder's own record names the variable,
  routine, type or label; a constant or a string is read from memory. Both sides must name the same thing at the same
  place. Every other byte must be equal, and an address without a name counts as a difference.
- With the script trace the calls of the hooks are taken out, and jumps are compared by the instruction they lead to.
  Of two dumps with hooks the hooks are compared by place and arguments; the first lines of the report count those of
  the trace (`PortTrace...`) and those of the debugger.
- The declarations registered with the script host: names, parameters, types, flags, values and order.
- `abi`: `ret n` of every native routine against the bytes the script code pushes for it.
- The x87 control word of the main thread, sampled while the game runs.

## Result (2026-12-22)

327 scripts (all 46 state machine files), 2744 routines, 11.3 MB, 2.6 million references: no difference, with the
script trace as well. One state does not compile in either program ("Unknown Name"). 6063 routines (4856 native),
1832 constants, 2290 lines of types and 503 variables are the same, in the same order. What was fixed on the way:
`port/STATUS.md`, "The code of the scripts".

Not covered: scripts of mods, and what the native routines do when they are called (`build.py --diff` tests a part).
