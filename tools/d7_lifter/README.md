# Delphi 7 template lifter

These scripts lifted template rounds 7–29 (2,117 bodies) on 2026-11-23. They read a native
routine's instructions and write a small Pascal unit that should compile back to the same bytes. A
discovery prover keeps the units that do. Everything here is discovery: source credit comes only
from the packaged experiment's own `build.py`/`verify.py`, a shared claim and the ledger.

Run it with the checkpoint Python (`.local/recovery310`, which has `pefile` and `capstone`). The
prover runs under the recovery venv (`.local/recovery-venv`, or `PROBE_PY`).

    python tools/recovery_class_oracle.py .local/class-oracle.json          # once
    python tools/d7_lifter/pool.py .local/d7-lift/pool.json --max-size 4096
    python tools/d7_lifter/drive.py gen_br.py .local/d7-lift/pool.json .local/d7-lift 0,3,6
    python tools/d7_lifter/drive.py gen_br.py .local/d7-lift/pool.json .local/d7-lift 0,3,6 TEMPS=1
    python tools/d7_lifter/drive.py gen_try.py .local/d7-lift/pool.json .local/d7-lift 0,8
    python tools/d7_lifter/drive.py gen_frame.py .local/d7-lift/pool.json .local/d7-lift 0,1,2,3,4,5

`.local/d7-lift/winners.json` then holds every body that proved. To credit them, write a list of
winners and package it as a round from an earlier one. `finalize.sh` then claims, builds,
freezes, verifies, updates the ledger, runs preflight and commits locally:

    python tools/d7_lifter/pack.py final.json 30 29 readme.md tools/d7_lifter/gen_br.py tools/d7_lifter/gen_meth.py
    ACTOR=<claim actor> tools/d7_lifter/finalize.sh 30 final.json "Template round 30" "Recover ..."

Publication to `main` still goes through the guarded checkpoint in CONTRIBUTING.md.

## Files

| File | Role |
| --- | --- |
| `pool.py` | Pool builder. It takes single-chunk game routines of the frozen index that no one has accepted or claimed, and records their IDR names, instructions and bytes. Library units are skipped. |
| `gen_meth.py` | Straight-line lifter and the shared Pascal emitter. It builds symbolic values (Self, parameters, field chains, globals, call results), class views and typed declarations. |
| `gen_br.py` | Branch-aware lifter: `if`/`else`, `and`, `Exit`, local variables kept in callee-saved registers, and compiler temporaries (`TEMPS=1`). |
| `gen_try.py` | Routines with string locals finalized by an implicit `try`/`finally`. |
| `gen_ctor2.py` | Constructors with branchy bodies. |
| `gen_frame.py` | Routines with a stack frame and no `try`: stack locals (`add esp, -N`, `push ecx`), parameters homed into slots, `Result` in a slot, stack parameters. An address-taken slot is a byte array reaching up to the next slot used. Variant bit 0 is a function; variant // 2 picks method, plain routine or stdcall. |
| `fpu.py` | x87 floating point for every lifter built on `gen_br.Lifter`: a symbolic FPU stack (`fld`, arithmetic, `fchs`, `fsqrt`, `fmul st(0)` as `Sqr`, `fstp`), Single arguments pushed with `add esp, -4; fstp [esp]`, comparisons `fcomp; fnstsw ax; sahf; jcc`, and Single function results. Constants are written as exact decimals; `probe.py` binds a compiled constant to the native one only when both are in a code section and hold the same bytes. |
| `cells.py` | Imported-data cells (`{$G+}`). It folds `mov r, [C]; op [r]` into an access to the variable that the cell `C` points to, and marks the variable imported. The emitter then declares it in a companion unit `GC<key>`. |
| `class_resolver.py` | Class resolver. It combines the VMT metadata (`decomp/reference/delphi_metadata.json`) with the class-layout oracle. `routine_class` gives a routine's class (from its IDR name, or the class whose VMT slot, published method or property accessor introduces its address). `field_type` gives a field's type, `slot_target` the address in a virtual slot, `class_size` the instance size. |
| `image.py` | Native image helpers: operand kinds (literal, class, code, global) and AnsiString literals. |
| `accepted.py` | VAs to skip: accepted experiments, earlier template selections, active claims. |
| `probe.py` | Discovery prover. It compiles all units into one probe library and runs the strict `prove_body` on each. `DBG=KEY,...` dumps compiled and native disassembly, and `PRECHECK_ONLY=1` only compiles. |
| `classify.py` | Groups `DBG` dumps by their first differing instruction. |
| `drive.py`, `pack.py`, `finalize.sh` | Batch driver, round packager and the claim/build/ledger/commit sequence. |

`gen_br.Lifter` also handles, for every lifter built on it:
- **esp locals** (`ESPLOC=1`): frameless routines that reserve locals with `push ecx` or
  `add esp, -N` and address them as `[esp + N]`. A register parameter stored into an untouched
  slot before the body is that parameter's stack home (`HOME_SLOTS=1`). A slot loaded into eax
  just before the epilogue is `Result`.
- **inline epilogues** (`INLINE_EPI=1`): a path that ends in its own copy of `pop …; ret` is
  `Exit` (after `Result := eax` in a function).
- **record views** (`RECVIEW=1`): a view read at offsets 0..3 with no methods is a pointer to a
  record, not an object (whose first dword is the VMT).
- **class references as values** (`CLSVAL=1`): `mov r, [VMT - 76]` passed as an argument is a
  `TClass` variable `dep_<VA>`, bound to the native slot like constructor class references.

Variants are chosen by argument and environment variables. `CELLS=1` (the default) folds imported-data cells. `ORC=1` (the default) types fields of
Self from the class oracle when their use only says "integer". `TEMPS=1` introduces locals for
values read more than once. `ALIAS`, `TWOPASS` and `CMPFIX` default to on; they control aliased
locals, the two-pass render and object comparisons without casts. The Delphi 7 code-generation
rules behind these choices are in `recovery/knowledge.json` (search "template").

## What the class resolver changed

The resolver was measured on the remaining pools (branchy, straight, frames, relocation and three
`try` pools). With `ORC=1`, 14 unaccepted routines got different field types, and 1 more body
proved (41 bytes). Typing from use was already right almost everywhere. Three quarters of the
remaining failures are unnamed `sub_` routines that the metadata cannot place in a class: only
virtual methods, published methods and property accessors have a known owner. Virtual calls
already lift from the slot offset alone (`mov r, [obj]; call [r + N]`, and `Destroy` through slot
−4), so slot targets serve naming, not code generation.

## Imported-data cells

Under `{$G+}`, the Delphi 7 default, a unit reads *another* unit's variable through a DATA cell
holding its address: `mov r, [C]; mov r, [r]`, or `call r` for a procedure variable. See
[imported-data-cells-20261123](../../decomp/experiments/imported-data-cells-20261123/README.md).
The route has three parts:
- `cells.py` folds the pair when `C` is a relocated DATA dword pointing into DATA or BSS, the next
  instruction uses `r` only as `[r]`, and no branch lands between them.
- The emitter declares the variable in the companion unit `GC<key>` and compiles the body's unit
  `{$G+}`. A class-typed view stays in the body unit as `dep_V: TW... absolute GC<key>.dep_V`,
  which still compiles through the cell. A procedure variable gets its type from the call:
  pushed arguments with `add esp, 4n` or `pop ecx` after the call are `cdecl`; otherwise
  `stdcall`. A nil test of it is `Integer(@dep_V)`.
- `probe.py` binds a compiled cell operand to the native one at the same offset, only when both
  are relocated DATA dwords whose relocated values are a variable pair already bound from the MAP.

On 2026-11-23, 549 unaccepted routines (222,713 bytes) had foldable cells. 36 of them proved
(1,684 bytes), and comparing against the previous lifter showed no change for routines without
cells. Global reads and stores now also keep their byte width, which proved 5 more bodies
(150 bytes). All 41 were credited as [round 30](../../decomp/experiments/game-template-bodies-30-20261123/README.md).
Its `build.py` adds the strict cell binding, so package later cell winners from base round 30
(`pack.py final.json 31 30 ...`). Most of the remaining cell routines
stop on the same gaps as the rest (below): `add` forms (164) and frames (101).

## Frames, x87, esp locals and the rest (round 31)

On 2026-11-23 the lifters gained `gen_frame.py`, `fpu.py`, esp locals, parameter homes, inline
epilogues, record views, class references as values, `if A or B`, and Single call results. Three
discovery passes over the 5,633 unaccepted single-chunk routines then proved 194 bodies; 193
(11,986 bytes) were credited as
[round 31](../../decomp/experiments/game-template-bodies-31-20261123/README.md), which adds a strict
float-constant binding to round 30's build. Branchy lifts went from 604 to 986 routines on the same
pool. Package later winners from base round 31.

A later pass added loads inside `and` chains (`ANDLOADS=1`) and found 2 more bodies (113 bytes,
[round 32](../../decomp/experiments/game-template-bodies-32-20261123/README.md)). A trial that made a copy
between callee-saved registers a separate local (`REGCOPY`, off by default) proved nothing new.

## Known gaps, largest first

- **Unstructured branches.** Jumps past the current block (nested `if` joins, 227) and stray
  `jmp` (102).
- **`is` and other RTL helpers** (`runtime call`, 80). Written as a call to a `dep_0040470C`
  stub, `is` loads its operands in the other order. A real `is` against a class declared in the
  unit reads the class through a DATA cell that is zero in the file, while the native code reads
  the VMT self-pointer in CODE; binding the two needs a new, checked proof rule.
- **Register allocation.** The commonest mismatch among bodies that lift: Delphi keeps a value in
  a callee-saved register (`push esi` or not), so the source had a different number of locals.
- **Unsupported shapes.**
  - frames without stack parameters;
  - `add` forms the lifter does not model;
  - branches past the block;
  - `try` handler tails outside the index entry;
  - `for` loops and `ebp` as a register variable.
- **Unknown class.** Unnamed static methods have no class from metadata. Their fields are typed
  from use only.

Source edits and runtime behavior of lifted bodies are pending, as recorded for each round.
