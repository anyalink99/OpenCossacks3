# starting_resources/ — Phase 2 mod (PARTIAL)

First attempt at a native mod: multiply player starting resources by 10x.
**Does not work for random maps** — explanation below. The hooking mechanism
is fully validated (DLL loads, bytes are patched, jump to our function is
constructed), but the chosen target function is not on the right codepath for
random maps.

## What is hooked

`ParserGetIntValueByKeyByHandle(parser: Integer, akey: String): Integer`
@ `0x006eabd4` (see [decompiled/parser/get.c](../../decompiled/parser/get.c)).

A 5-byte relative jump over the first 5 bytes of the prologue plus 2 NOPs to
cleanly cover the `mov ebx, [ebp+8]` instruction. The trampoline is allocated
in RWX memory and contains the copied 7-byte prologue plus a jump back to
`target+7`.

Hook logic: if `akey` is in `{food, wood, stone, gold, iron, coal}`, return
`orig * 10`; otherwise pass through.

## Why it does NOT work on random maps

Random maps initialize via `data/scripts/common.inc/initmapgen.inc`, which
grants resources using **bytecode literals** in a case statement:

```pascal
case gMap.settings.gen.resourcestart of
   0: _res_SetResToPlayerByIndex(i, j, 1000);
   1: _res_SetResToPlayerByIndex(i, j, 4000);
   2: _res_SetResToPlayerByIndex(i, j, 5000);   // default "Thousands"
   ...
```

`_res_SetResToPlayerByIndex` is a **Pascal script procedure** (not native),
and `5000` is a literal in DWS bytecode. No native function with keys
`'food'`/`'wood'`/etc. is called along this path.

`ParserGetIntValueByKeyByHandle` with `'food'`/`'wood'` keys is called ONLY
from `dogenerate.inc` for **scenarios** with an explicit `addresources` block
in the starting settings. Random maps never reach that branch.

Empirically: after 5 minutes of an active random map match, `g_call_count = 0`
in the hook (the heartbeat thread checked every second until hanging — see
below regarding the file-lock issue).

## Lessons learned

### Steam mutex blocks `inject.py` for an already running game

Cossacks under Steam holds a single-instance mutex. If `CreateProcess(cossacks.exe)`
is launched while the game is already running, the spawned stub process dies
immediately (mutex check) and Windows switches focus to the existing window.
Our DLL loads into the dying stub and installs its hook in that process's
memory, but the stub exits and the live game remains untouched. Visible side
effect: to the user it looks like nothing happened (just alt-tabbing to the
existing window).

Solution: [hello_inject/attach.py](../hello_inject/attach.py) — finds the PID
of the running `cossacks.exe` via Toolhelp32 and injects directly via
`OpenProcess` + `WriteProcessMemory` + `CreateRemoteThread(LoadLibraryA)`.
Used when the game is already running.

### `CreateThread` breaks CRT in a `/MT` statically linked DLL

A heartbeat thread created with `CreateThread` cannot safely call CRT functions
(`fopen_s`, etc.) when linked with `/MT` — per-thread CRT state is not
initialized. Switching to `_beginthreadex` fixes this; however, `log_line`
still hung after 2-3 calls, root cause not fully investigated (possibly a
file-lock interaction with `tail -F` or DLL lifecycle in the attached process).

### Native RE map (Ghidra `named_functions.json`) is accurate

The pass-2 Ghidra script correctly locates the registered native pointer via
the pattern `MOV ECX, <code_addr>; MOV EDX, <signature>; CALL [ESI+0x30]`.
So when DWS calls a named function, it really jumps to that address — the hook
would fire if the function were actually invoked.

### `_player_*`, `_res_*`, etc. are script procedures, not native

Despite underscore-prefixed names (resembling Delphi RTL), functions such as
`_res_AddResToPlayerByIndex` and `_player_GetOrCreateGamePlayerByIndex` are
**Pascal procedures in scripts** (`data/scripts/lib/*.script`), compiled into
DWS bytecode. They are NOT native functions and cannot be hooked via a JMP
patch in `cossacks.exe`. Native hooks are only available for functions
registered through the DWS API (4,856 of them, listed in
`derived/named_functions.json`).

## Next steps (plan for the following session)

To actually modify random map starting resources, one of three approaches is
needed:

1. **Patch the bytecode literal `5000` in the DWS constants pool in memory.**
   After compiling the script (`initmapgen.inc`), the literals 1000/4000/5000/
   10000/... sit in a memory buffer. Locate them via scan and replace. Requires
   understanding the DWS bytecode layout (see `bitbucket.org/egrange/dwscript`).

2. **Call the DWS Eval API from our DLL.** A native function evaluating an
   arbitrary Pascal script in the active context. It should exist in
   `cossacks.exe` (provided by DWS). Find it, hook the game-start event, and
   call Eval afterwards with `gPlayer[0].setres[gc_resource_type_gold] := not 999999;`.

3. **Hook a native function on the critical path of random map setup.**
   `initmapgen.inc` calls `GetPlayerHandleByIndex`,
   `ClearPlayerGameObjectsByHandle`, `AddPlayerEnemyPlayerByHandle`, etc. If a
   native is found that can affect resources (e.g., an unidentified resource
   setter), hook it there.

Option 2 is the cleanest and most general (allowing future mods to be written
as Pascal snippets inside the DLL).

## Files

| File | Purpose |
|---|---|
| `start_resources.cpp` | Hook DLL (built with `build.bat`) |
| `build.bat` | MSVC 2022 `vcvars32` + `cl /LD /MT /O2` -> 32-bit DLL |

## Running

```sh
# 1. Launch cossacks.exe through Steam as usual
# 2. Once the game is in the main menu:
python runtime-patches/dev/attach.py \
    --dll runtime-patches/archive/starting_resources/start_resources.dll
# 3. Check C:\Temp\cossacks_inject.log - should contain:
#    "[hook] Installed target=0x006EABD4 ..."
```

For scenarios with an `addresources` block, the hook *should* trigger and log
`[hook] RESOURCE key='food' orig=N -> N*10`. Not empirically verified.
