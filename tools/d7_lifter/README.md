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
| `class_resolver.py` | Class resolver. It combines the VMT metadata (`decomp/reference/delphi_metadata.json`) with the class-layout oracle. `routine_class` gives a routine's class (from its IDR name, or the class whose VMT slot, published method or property accessor introduces its address). `field_type` gives a field's type, `slot_target` the address in a virtual slot, `class_size` the instance size. |
| `image.py` | Native image helpers: operand kinds (literal, class, code, global) and AnsiString literals. |
| `accepted.py` | VAs to skip: accepted experiments, earlier template selections, active claims. |
| `probe.py` | Discovery prover. It compiles all units into one probe library and runs the strict `prove_body` on each. `DBG=KEY,...` dumps compiled and native disassembly, and `PRECHECK_ONLY=1` only compiles. |
| `classify.py` | Groups `DBG` dumps by their first differing instruction. |
| `drive.py`, `pack.py`, `finalize.sh` | Batch driver, round packager and the claim/build/ledger/commit sequence. |

Variants are chosen by argument and environment variables. `ORC=1` (the default) types fields of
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

## Known gaps, largest first

- **Imported-data cells.** These are `mov r, [C]; mov r, [r]`, including the OpenAL
  `call eax` calls: up to 1,005 index routines. The variable must live in another unit and the
  body's unit be compiled `{$G+}`; the prover must bind the compiled cell to the native cell. See
  [imported-data-cells-20261123](../../decomp/experiments/imported-data-cells-20261123/README.md).
  Not implemented.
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
