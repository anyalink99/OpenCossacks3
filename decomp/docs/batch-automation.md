# Batch Pipeline and Modifiable Build

Current portable snapshot — [../recovered/](../recovered/README.md).
Roles of build inputs, the partial workbench, and reference Ghidra pseudocode:
[project layout](../../PROJECT_LAYOUT.md). `decompiled/` does not participate in
building this snapshot.

The goal is a fully buildable game and tooling for modifying it. Replays are outside
this task. Original names for thousands of functions are not required to build:
automatically recovered bodies receive technical names `sub_XXXXXXXX`.

## Verified Result

As of 2026-10-04, the current project contains 796 Pascal bodies / 17,572 native bytes.
Of those, 161 bodies were integrated from the earlier workbench and 635 new ones were
produced by batch Pascal generation. Separately: 94 bodies / 4,115 bytes from stock
DCUs. DCUs are not counted as recovered RTL source.

Full baseline EXE: 5,768,048 bytes, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
The rest of the implementation is assembled from ASM and explicitly marked opaque
blocks. **This is not yet the full high-level source code of the game.** Candidate
ratios and byte-exact rebuilding do not indicate the same percentage of Delphi
reconstruction completeness.

## Portable Build

`mixed/` is the previous checkpoint. `recovered/` is the current portable project:
Pascal, ASM, opaque, compiler/DCU/NASM, EXE, and reports. Snapshots include licensed
material only by owner permission in a private repository; this is not permission to
publicly distribute the game or Delphi.

From the repository root:

```powershell
python decomp/decomp.py mixed build --project recovered
```

The builder does not read the original game EXE and does not copy its bodies back.
Fresh Pascal compilation is relocated using pinned address proofs. Any unverified
change stops the build.

## Reproducing the Research

Recovering new bodies requires the reference `decomp/game/cossacks.exe`, the index, and
a fresh workbench matching session. These are separate research inputs and are not
required for a regular rebuild of an existing snapshot.

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-batch
python decomp/decomp.py match
cmd /c decomp\toolchain\c3\build_behavior_worker.bat
python decomp/decomp.py pipeline --project .local/my-batch
```

Re-running the command resumes the same queue when inputs are unchanged. State:
`build/pipeline-state.json`; event log: `build/pipeline-events.jsonl`. Completed steps
do not need to be repeated. A compilation error is never reported as a fresh success.
In a single run, a failing step is tried once, with no infinite loop. Created
candidates are never overwritten: the next attempt gets a new directory. User-edited
sources are preserved.

Individual commands:

```powershell
python decomp/decomp.py batch run --project .local/my-batch
python decomp/decomp.py primitives --project .local/my-batch --layer another-batch --limit 1000
python decomp/decomp.py library-batch --project .local/my-batch --retry
python decomp/decomp.py behavior --project .local/my-batch --layer primitives-fields
```

The generator currently supports constants, simple arithmetic, field reads/writes,
object field chains, and constant assignments. It uses the complete independently
indexed body; an arbitrary convenient first `RET` is not treated as the original
function boundary. Generated Pascal is not disguised ASM.

## Address Proofs

`address_link.py` checks instruction boundaries, CFG, relocations, calls, declared
storage ranges, read-only constants, managed `AnsiString`s, and `resourcestring`s
across all languages. Only proved address fields are patched, never arbitrary
"inconvenient" mismatching bytes. `finally` is accepted under a narrow pattern and
established `System.@HandleFinally` identity.

A called function's symbol does not prove its implementation: the call may still target
native code. Unverified jump tables and addresses remain rejected.

## CPU Verification

A separate 32-bit helper compares execution results on a real x86 CPU: `EAX`/`EDX`/`ECX`,
condition flags, all allocated memory, and access faults. Object chains receive owned
pointer graphs rather than arbitrary pointers from game memory. Checks are not injected
into the game.

Accepted field implementations passed 153 × 64 cases; composite ones passed 219 × 64.
In the older group of failed pointer-arithmetic templates, 150 real divergences were
caught; in the new composite group, 6 more. They are not installed. Tests do not prove
equivalence over all inputs. FPU, SEH, and external calls are not yet handled by the
CPU helper; full game logic is not verified by this alone. For the 635 newly accepted
Pascal bodies, 40,640 passing CPU cases were executed.

## Function Size Changes

Normal `mixed build --allow-changes` preserves address slots. For grown functions, an
experimental `out-of-line` path exists: an RX section `.c3text`, a relative jump from
the original entry, while preserving original RVAs of all game sections. Practical
example: a Pascal body grew from 7 to 15 bytes and the EXE built cleanly. Windows
`SEC_IMAGE` loaded that image without running game initializers; calling through the
real entry JMP matched the compiled modified body across 64 cases. This verifies
placement, not original semantics or the full game. Source, EXE, report:
[../experiments/grown-leaf/README.md](../experiments/grown-leaf/README.md).

```powershell
python decomp/decomp.py out-of-line --project .local/edited-copy --layer primitives-fields --function sub_00553934 --output .local/edited-copy/build/cossacks.edited.exe --allow-source-edits
```

The `out-of-line` command permits only generated call-free primitives: interface and
exports must stay identical, and new image-address/SEH/FPU/call references are
forbidden. It checks an entry slot of at least 5 bytes, relocation pointers, and known
branches into the body across the full index. Unknown indirect entries are not assumed
absent. The new file does not overwrite the baseline and does not automatically gain
equivalent or in-game verified status.

## Relocating a Modified Pascal Graph

`graph-link` extends placement to multiple pinned game entries, transitive private
Pascal helpers, direct calls, branches/loops, and standard stack usage. Independent
boundaries of a fresh compilation come from MAP contributions/publics and CFG
traversal; the first encountered `RET` or the original length is never used as a
function boundary. Unresolved dependencies are never guessed.

Practical example: two procedures 7 → 22 bytes, a shared helper with a loop, and entry
adapters preserving registers/flags of the original MOV setters. 128 cases comparing
against the relocated code plus 128 against the original on real x86. Source, command,
and test boundaries: [../experiments/graph-mod/README.md](../experiments/graph-mod/README.md).
This is new modification tooling, not an increase in recovered body count.
Image-data/imports/SEH/x87 and indirect control flow remain rejected. CPU execution
requires explicit trusted `--cpu-fixtures` and is not a security sandbox. Preserving a
generated interface does not prove the original prototype. Native adapter contracts and
comparison results against the original are noted separately; other ABI shapes cannot
be assumed compatible automatically.

`census` builds a comprehensive map of remaining bodies, calls, and blockers; indexed
boundaries/CFGs are not presented as recovered source. Summary and data for all 22,368
entries: [../experiments/mass-census/README.md](../experiments/mass-census/README.md).

## Runtime

The isolated directory uses junctions to installed data; the installed EXE is never
modified. Menu, map loading, and brief simulation advancement were natively confirmed.
The owner later withdrew focus; a full stable long run is not yet confirmed.
Screenshots, keyboard input, and automatic focus stealing are not used. Never
recursively delete test directories through junctions.

Runtime preparation also supports an edited image given `--evidence` and a pinned
baseline: it reconstructs the section/entry JMPs and compares the entire EXE. For the
earlier grown-leaf EXE, menu and map were confirmed; a long unfocused run did not pass.
After loading a map, simulation tracking must be re-enabled because map load recreates
the cadencer. A frozen clock is not counted as success; correctness of the modified
game logic itself is not separately proved.

## Next Limitations, Not Manual Naming

1. Full CFG synthesis: branches, loops, jump tables, register/stack ABIs.
2. Expanded relocation of grown bodies: calls/data/relocations/SEH and entry thunks.
3. Dynamic tests for FPU, exceptions, and full game states.
4. Expanding library probes and sources of global data identity.
5. Classifying unknown code among non-indexed executable bytes.

The current pipeline automates supported families and exposes systemic failures. It
does not promise automatic translation of arbitrary binary code into fully maintainable
Pascal without further backends.
