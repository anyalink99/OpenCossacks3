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

Publication to `main` still goes through the guarded checkpoint in CONTRIBUTING.md. Pack one round per
checkpoint where possible (`pack.py a.json,b.json ...`; rows with a proof profile, such as `try`/`except`,
need their own round) and prepare the HEAD with `tools/checkpoint_prepare.py` first
([checkpoint-speed-20261124](../../decomp/experiments/checkpoint-speed-20261124/README.md)).

## Files

| File | Role |
| --- | --- |
| `pool.py` | Pool builder. It takes single-chunk game routines of the frozen index that no one has accepted or claimed, and records their IDR names, instructions and bytes. Library units are skipped. |
| `pool_ext.py` | Pool of working-index rows outside the fixed index whose entry is named (VMT slot or IDR) but whose decoder CFG never closed, mostly because of an SEH frame (`fs:`). Its own recursive decode follows branches and the handler address a `try` pushes, and must close contiguously before any other known entry or owned range. Discovery only: the proved body fixes the extent. |
| `gen_meth.py` | Straight-line lifter and the shared Pascal emitter. It builds symbolic values (Self, parameters, field chains, globals, call results), class views and typed declarations. |
| `gen_br.py` | Branch-aware lifter: `if`/`else`, `and`, `Exit`, local variables kept in callee-saved registers, and compiler temporaries (`TEMPS=1`). |
| `gen_try.py` | Routines with string locals finalized by an implicit `try`/`finally`. An entry that ends at the finally block's `ret` is extended over its handler tail (`jmp @HandleFinally; jmp …; pops; ret`) decoded from the image (`TRYTAIL=1`), and the zeroing loop that parks the ecx parameter (`push ecx; mov ecx, N; …; xchg [ebp - 4], ecx`) is a prologue. |
| `gen_ctor2.py` | Constructors with branchy bodies. |
| `gen_frame.py` | Routines with a stack frame and no `try`: stack locals (`add esp, -N`, `push ecx`), parameters homed into slots, `Result` in a slot, stack parameters. An address-taken slot is a byte array reaching up to the next slot used. Variant bit 0 is a function; variant // 2 picks method, plain routine or stdcall. |
| `fpu.py` | x87 floating point for every lifter built on `gen_br.Lifter`: a symbolic FPU stack (`fld`, arithmetic, `fchs`, `fsqrt`, `fmul st(0)` as `Sqr`, `fstp`), Single arguments pushed with `add esp, -4; fstp [esp]`, comparisons `fcomp; fnstsw ax; sahf; jcc`, and Single function results. Constants are written as exact decimals; `probe.py` binds a compiled constant to the native one only when both are in a code section and hold the same bytes. |
| `cells.py` | Imported-data cells (`{$G+}`). It folds `mov r, [C]; op [r]` into an access to the variable that the cell `C` points to, and marks the variable imported. The emitter then declares it in a companion unit `GC<key>`. |
| `class_resolver.py` | Class resolver. It combines the VMT metadata (`decomp/reference/delphi_metadata.json`) with the class-layout oracle. `routine_class` gives a routine's class (from its IDR name, or the class whose VMT slot, published method or property accessor introduces its address). `field_type` gives a field's type, `slot_target` the address in a virtual slot, `class_size` the instance size. |
| `callee.py` | Callee register arity and stack bytes (`stack_bytes`, from `ret N`). `regargs(va)` walks a native routine's paths and returns how many of eax, edx, ecx it can read before writing them; a call passes only that many register arguments, so values left over in registers are not taken for arguments. |
| `image.py` | Native image helpers: operand kinds (literal, class, code, global) and AnsiString literals. |
| `accepted.py` | VAs to skip: accepted experiments, earlier template selections, active claims. |
| `probe.py` | Discovery prover. It compiles all units into one probe library and runs the strict `prove_body` on each. `DBG=KEY,...` dumps compiled and native disassembly, and `PRECHECK_ONLY=1` only compiles. |
| `classify.py` | Groups `DBG` dumps by their first differing instruction. |
| `drive.py`, `pack.py`, `finalize.sh` | Batch driver, round packager and the claim/build/ledger/commit sequence. |
| `pack_v2.py` | `pack.py` (v1, SHA-pinned, unchanged) whose `DCU_RETIRE=1` round may retire the last rows of a stock DCU layer (owner decision 2026-12-03). The emptied layer keeps its manifest slot without rows; the generated `verify.py` checks that. Otherwise it packs exactly as v1. Tests: `test_pack_v2.py`. |

`gen_br.Lifter` also handles, for every lifter built on it:
- **esp locals** (`ESPLOC=1`): frameless routines that reserve locals with `push ecx` or
  `add esp, -N` and address them as `[esp + N]`. A register parameter stored into an untouched
  slot before the body is that parameter's stack home (`HOME_SLOTS=1`). A slot loaded into eax
  just before the epilogue is `Result`.
- **inline epilogues** (`INLINE_EPI=1`): a path that ends in its own copy of `pop …; ret` is
  `Exit` (after `Result := eax` in a function).
- **record views** (`RECVIEW=1`): a view read at offsets 0..3 with no methods is a pointer to a
  record, not an object (whose first dword is the VMT).
- **jump threading** (`THREAD=1`): the optimizer retargets a jump to the end of an inner block
  straight to the enclosing join; such a jump (and a last `jmp` to the join) ends the inner block.
  A `jmp` to the epilogue of a procedure is `Exit`.
- **short-circuit chains** (`ANDLOADS=1`): calls and register loads may sit between the tests of
  an `and`/`or` chain (`if (I < 0) or (I >= List.Count)`).
- **call results used twice** (`RETTEMPS=1`) are a local, never a second call; calls to one target
  share one result view (`UNIFY=1`); a byte-field result makes the function return `Byte`
  (`BYTERES=1`); `CALLEE=1` trims register arguments to the callee's arity (`callee.py`).
- **bare-ret exits and Boolean results**: with no registers to restore, an inline epilogue is a
  bare `ret` (`Exit`); results that are all 0/1 with one written as `al` make a Boolean function
  (`BOOLRES=1`). A test jumping to a loop's exit is `if ... then Break` (`LOOPBRK=1`).
- **`is`** (`ISOP=1`): `call @IsClass` with a class slot becomes `X is TC<slot>`, where
  `TC<slot> = class(<view of X>) end` stands for the native class. The probe library and the
  round's dpr keep that class's VMT (`keep_classes`), and the prover binds the compiled
  `vmtSelfPtr` slot to the native one only when both hold their own address + 76 in a code
  section and the compiled class's name is `TC<native slot>`.
- **one signature per routine** (`USIG=1`): calls of one plain routine share one parameter list
  (ordinal/object columns become Integer with casts), and a function declaration serves calls
  that drop its result. Stored Single/Boolean values type the field they go into (`STORETYPE=1`).
- **search shapes for register allocation**, off by default and run as variants by the driver:
  `SELFALIAS=1` reads Self through a local, `COPYMERGE=1` (with `TEMPS=1`) merges `T := X; S := T`
  into one variable.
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

## Threading, chains and callee arity (round 33)

A full diagnostic pass on 2026-11-23 (all lifters, `KEEP_DIAG=1` keeps each variant's lifter
reasons, compile errors and proof results) showed that the frame lifter lifted 1,170 routines and
none proved: a third did not compile, the rest mismatched. Compile errors came mostly from call
results re-emitted as second calls, one target declared with several signatures (`overload`,
"declaration differs") and wrong argument counts. Branch lifts stopped on jumps the optimizer had
threaded to an outer join (199 in the branch lifter) and on chains with a call between tests.

After the fixes, branch-past-block fell from 199 to under 70, branch lifts rose from 992 to
1,048 and frame lifts from 318 to 335 (variant 0), and one discovery pass proved 70 new bodies
(6,001 bytes). One of them lay in another contributor's active claim, so 69 (5,979 bytes) were
credited as [round 33](../../decomp/experiments/game-template-bodies-33-20261123/README.md).
`drive.py` now skips ranges under active shared claims (`NOSYNC=1` to work offline), and
`finalize.sh` stops when the claim is refused.

### What the remaining mismatches are

`classify_mm`-style comparison of 224 compiled/native pairs that lifted and compiled but did not
prove: 103 differ in how many callee-saved registers are pushed (55 native saves one more, 37 one
fewer), 70 differ in length by a few instructions, 27 have the same length with other
differences. Typical causes, all visible in the dumps:
- the native keeps Self or a parameter in ebx/esi because the original source used it again
  (a `with`, `Include`, or a repeated expression) where the lift has one local;
- a lifted copy chain `T := X; S := T` where the source had one variable (the native spills it to
  `[esp]` instead of taking ebp);
- a value kept in eax across a branch in the native (no local in the source) against a local in
  a callee-saved register in the lift, and the reverse.

These are not wrong code but different source shapes, so the next step is a variant search: emit
several shapes per routine (copy chains merged, Self alias, temp on/off per value, `Include` for
`or byte ptr [..], 1`) as separate units and keep the one that proves.

## Typing, structures, register search, try tails and `is` (round 34)

A matrix pass on 2026-11-23 (`.local`-driven, 16 lifter/variant/switch combinations, 37 minutes)
proved 81 bodies. Most came from the branch lifter's function variant (Boolean results, bare-ret
exits, `is`), 14 from `try` tails, 3 from the Self-alias shape and 8 only with register-argument
trimming off (`CALLEE=0`: a few callees read a register on a path the walk treats as dead). 69
(3,042 bytes, 13 with `is`) were credited as
[round 34](../../decomp/experiments/game-template-bodies-34-20261123/README.md), whose `build.py`
adds the checked `vmt_bindings`. Package later winners from base round 34. Twelve `try` routines
proved with a handler tail outside their fixed-index entry. They were credited separately as
[round 35](../../decomp/experiments/game-template-bodies-35-20261123/README.md) (1,153 bytes, 167 of
them outside the index): its `build.py` adds `handler_tail`, which accepts a row past its index
entry only over an exactly decoded handler tail that no other entry overlaps, and `finalize.sh`
claims such a tail as an explicit range next to the entry's VA.

The copy-merge shape found nothing; most remaining register mismatches need source shapes the
lifter does not yet produce (`with`, `Include`, repeated expressions instead of locals).

## Night run of 2026-11-23: loops, try shapes, multi-chunk and outside-index pools

- **Register allocation.** Two more probes ruled out simple source causes: a `P := Self` local is
  copy-propagated away by dcc32 (the compiled code is identical), and a compiled-out `Assert`
  does not hold a register either. The native keeps parameters in ebx/esi with no visible later
  use; the cause is still open.
- **Callee arity** (`callee.py`). The walk was right, but a method whose Self is unused still gets
  Self loaded by its caller, so eax is dropped only when the caller did not load it. Pushes count
  as stack arguments only when the callee pops them (`stack_bytes`, from its `ret N`).
- **Compile errors.** A call that drops a method's result no longer turns its function declaration
  into a procedure; a local assigned a class cast takes that class.
- **Loops.** `for I := X - 1 downto 0` (the index is its own counter, `DOWNTO=1`).
- **`try` shapes.** `add eax, N` before a string assign is the address of an AnsiString field
  (`STRADDR=1`); by-value AnsiString stack parameters (AddRef at entry, cleared in the finally,
  `SPSTR=1`); `lea r, [ebp + N]`; `TObject.Free` (`FREE=1`); Word immediates (`mov dx, imm`,
  `WORDARG=1`); an `Exit` before the try that jumps to the epilogue after the handler tail.
- **`try`/`except`** (`TRYEXC=1`): `try ... except ... end` in the branch lifter; the frame lifter
  takes routines whose only frames are except frames. `probe.py` proves them with the accepted
  `d7_except_link` profiles when the ordinary bounding refuses an exception handler.
- **Multi-chunk routines.** `pool.py --multi` takes index entries with several chunks whose gaps
  (exception handlers the index left out) belong to no other entry, spanning first to last chunk.
  Round 36's `build.py` accepts a finally gap only when it decodes to exactly
  `jmp @HandleFinally; jmp <inside>`, and proves `try`/`except` rows with `d7_except_link`, whose
  receipt is the row's link proof (replayed by `d7_except_install`). `finalize.sh` claims every
  byte of a row that its index entry leaves out as an explicit range.
- **Outside the index.** A pool of the working index's VMT-slot candidates
  (`conditional_vmt_cfg_candidate`, `proposed_vmt_cfg_owner`): validated VMT entry and a closed
  CFG; a proved body establishes the extent up to its terminal `ret`.
- **Result.** Two passes (27.5 and 6 minutes) proved 362 bodies (29,225 bytes): 45 branch, 27 `try`,
  14 frame, 54 multi-chunk (39 finally, 15 except) and 225 out-of-index VMT routines (17,274 bytes
  outside the index). 347 were credited as
  [round 36](../../decomp/experiments/game-template-bodies-36-20261123/README.md) and the 15
  `try`/`except` rows as [round 38](../../decomp/experiments/game-template-bodies-38-20261123/README.md):
  the production builder replays exception receipts (`d7_except_install`) only from a layer of
  exception rows alone, so `finalize` such rows as their own round. Package later winners from
  base round 36.
- **Deferred out-of-index routines.** A third pass over the working index's deferred candidates
  that IDR names as game routines (1,229 routines, 107,538 bytes) proved 159 bodies (6,697 bytes),
  credited as [round 37](../../decomp/experiments/game-template-bodies-37-20261123/README.md). Its
  `build.py` skips declared targets that the linker eliminated (an overload no call resolves to)
  and lists them as `eliminated_declarations`; every native target used by a patch must still be
  bound. Package later winners from base round 37.
- **Library units** are not lifted: about 30 KB of unaccepted indexed Pascal RTL/VCL routines have
  real Delphi 7 sources (`decomp/reference/delphi7`), which the scan route should use instead.

## Out-of-index entries without an extent, and typing by object path (2026-11-24)

- **No unnamed call-site candidates remain.** Every direct `call` target in fixed-index code and in
  candidate ranges is already an entry of the working index; the unresolved CODE regions
  (1.23 MB) are not reached by direct calls. The remaining out-of-index pool is the deferred rows
  with a named entry and no extent: 545 game rows, 244 of which close under `pool_ext.py`
  (58 KB; 125 constructors, whose `@ClassCreate` exception frame stopped the index decoder).
- **Objectness by path** (`PATHOBJ=1`). Views were already one per object path; whether a value is an
  object was still decided per occurrence, so one call result compared with `0` and another use
  of the same function's result as an object gave two declarations. Now a path (field chain,
  results of one call target, a parameter, an aliased local) is an object when any occurrence is
  dereferenced or receives a method call. The eax argument of a plain routine is no evidence. A
  local without an alias is a register reused for unrelated values and is not a path; a local that
  receives an object path's value becomes an object.
- **Further compile fixes.** `USIGBYTE`: a shared-signature column of Byte and Integer arguments is
  `Byte` (Delphi passes `xor edx, edx` for a Byte 0). `CTORVIEW`: a local holding a constructed
  object whose fields are used takes the path's view, with the constructor result cast to it.
  `BOOLFIX`: a truth test of a field or global not declared Boolean is a comparison with 0 or nil,
  a Boolean compared with a Byte reads the Byte side as Boolean, and an AnsiString compared with 0
  is `''`.
- On the 7,122 routines of the main, deferred and VMT pools these took compiling lifts from 1,191 to
  1,302 (branch), 308 to 349 (`try`) and 273 to 298 (frame), with no unit newly failing.

## Compiler-generated families, the mismatch tools and variant searches (rounds 39–45)

Rounds 39–45 (2026-11-24) credited 991 bodies, 63.3 KB. Most came from compiler-generated families
found by grouping what failed, not from general lifter work:

| Round | Bodies | Bytes | What |
| --- | ---: | ---: | --- |
| 39 | 172 | 14,219 | typing by object path; named out-of-index entries (`pool_ext.py`) |
| 40 | 361 | 20,184 | destructors (`gen_dtor.py`) |
| 41 | 225 | 12,421 | unit finalizations (`gen_fin.py`), TypeInfo(AnsiString) cell binding |
| 42 | 95 | 5,285 | unit sections with user code (`gen_init.py`), class-method calls, edx passed through |
| 43 | 37 | 2,106 | arrays, branch locals, declaration order |
| 44 | 72 | 5,086 | locals the original did not have (`permute.py --mode inline`) |
| 45 | 29 | 3,493 | Result in the frame (`TRYRES`), record copies, constructors |

**Tools.**
- `probe.py` caches each unit's result under an explicit prover version (`probe-cache-v2`; bump it
  when what the prover accepts changes) and records the first difference and both prologues of every
  unit that compiles and does not prove. It parses the MAP once per batch: a pass over ~1,100 units
  took over an hour before and about a minute after.
- `mismatch.py` groups those records: frame layout (ebp frame, reserved bytes, saved registers),
  register choice, or the first differing instruction pair.
- `permute.py` searches source shapes of locals for the units that compile and differ:
  `--mode order` (declaration order, which Delphi 7 uses to assign callee-saved registers) and
  `--mode inline` (a local assigned once from a pure expression read again instead). Measured on the
  same mismatches: order fixed 17 of 316 routines, inline 71 of 284.

**Families.**
- Destructors: `@BeforeDestruction`, body, the parent's `Destroy` with `and dl, 0FCh`, then
  `@ClassDestroy` when the flag is set; 361 of 366 proved.
- Unit finalizations: `inc [InitCount]` in an implicit try/finally, then AnsiString globals cleared
  in reverse declaration order (`@LStrClr`, or `@FinalizeArray` with TypeInfo(AnsiString) for arrays).
  Unit initializations: `sub [InitCount], 1 ; jae @done ; <body>`.
- Functions with an implicit try/finally keep `Result` in a frame slot loaded into eax after the
  finally: the slot is `Result`, not a local (`TRYRES`).

**Tried and dropped** (measured, no or little yield): per-value temporaries (`TEMPSEL`, 0 of ~550),
`{$O-}` on all 1,201 mismatches (0; the ~10 frame-spilling routines are parents of nested procedures),
constructors whose allocation flag lives in `[ebp - 1]` (1 of 45: the native spills the flag where the
compile keeps it in a register), record copies by default (an `Assign` copying fields one by one
compiles to the same instruction pairs; kept as the variant `RECCOPY=1`), `with Self`/`with F`/`Exit`
shapes for the "Self saved in esi" cluster (0), jump tables (only 2 indexed routines have one).

**Rounds 46–50** (same day, 186 bodies, 18.4 KB):
- `with TX(Source) do` (`permute.py --mode with`, round 47: 66 bodies). The commonest cause of
  "the native saves one register more": an `Assign`-style body reading another object's members
  through a `with` on a *typecast*. The cast is an expression the compiler evaluates into a register
  of its own; `with Source do` on the variable itself does not reproduce it, and neither does
  `with TX(Self) do`.
- `var` AnsiString parameters (`VARSTR`): a string assignment whose target address is a parameter.
  It added about 100 branch lifts (round 49).
- A register set in both arms of an `if/else` but not live before it is one local (`BRMERGE`); a
  field or call value assigned inside a branch to a register live before it is a branch local.
- The esp local at offset 0 (`fstp dword ptr [esp]`, `mov r, esp`; round 50); `for` loops whose count
  lives in a frame slot (`MEMLOOP`, mostly in routines that fail elsewhere).
- Exception rows get the same checked literal, cell and float binders as ordinary rows (round 48's
  `build.py`); `pool_ext.py` continues after `jmp @HandleFinally` (the runtime returns into the next
  tail instruction), which closed 291 more named out-of-index rows (round 46).
- Measured without yield: parameter reuse (`--mode param`), unused leading locals, per-value
  temporaries, `{$O-}`, enum or Boolean setter parameters for the "Self kept in a register" setters.
  Nested procedures (frame routines with a plain `ret` that read the parent frame through `[ebp+8]`,
  about 74) need their parent routine and are not lifted.

**Rounds 51–54** (same day, 82 bodies, 7.7 KB):
- Method pointers (`MPTR`): `mov eax, [obj + N + 4] ; call [obj + N]` calls an `of object` field;
  `cmp word ptr [obj + N + 2], 0` is `Assigned(F<N>)` (round 51, 38 bodies).
- Single arguments that are the previous call's x87 result; record copies with `movsd` between
  fields (round 52); loops with ebp registers and without an index register (round 53).
- Typed constants kept in the code section (`TCONST`, round 54): read as a typed constant with the
  native value and bound by a checked rule (`tconst_bindings` in the prover and round 54's build:
  same instruction, native address in a code section, equal bytes).
- Also added, so far without proved bodies of their own: `case` statements compiled as linear
  `test/dec/sub + je` chains (`CASE`), by-value record parameters whose frame copy is the parameter
  (`VALREC`; the copy now compiles exactly, the bodies differ elsewhere), Boolean field results,
  casts between view types (`VIEWCAST`), path objectness for arguments.
- Next: dynamic arrays (`SetLength` in 82 remaining routines, `@DynArrayClear` 60, `High` 46) need the
  runtime operations and a checked binding of the type-info cells of game types (tkDynArray 288 uses,
  tkRecord 44, tkVariant 23) by matching RTTI records; code after a try/finally that the index entry
  leaves out (about 41 routines) needs an ownership decision first.

**Rounds 55–57 and after** (same day):
- Routine addresses as arguments and method pointers assigned by halves (`PROCADDR`, round 56).
- Comparisons stored with `setCC` are Boolean expressions, and functions returning them Boolean
  functions (`SETCC`); a `movzx` of a call result makes a Word function (`WORDRES`); round 57.
- Stack arguments pushed before a call that pops nothing (plain `ret`, read from the callee) belong to
  the later call whose register argument that call computes (`KEEPPUSH`, round 57: +25 compiling,
  +17 proved in one sweep).
- Byte values stored into Boolean fields, byte globals and call results compared with Booleans, and
  truth values stored into byte variables are cast (`BYTEBOOL`); 8-byte fields read by the FPU are
  Double, globals assigned to strings AnsiString (`DBLFIELD`); byte fields and small constants
  returned on every path make a Byte function (`BYTERES2`).
- Parameters read and written only as a dword at offset 0 are `var` parameters (`VARINT`).
- `ASSIGNED=1` (variant, with `TEMPS=1` in the matrix) writes nil tests of fields as `Assigned()`;
  it compiles to the same code as `<> nil`, so it helps only through the temporaries it comes with.
- Dead ends measured: the "mov/cmp" class (native `cmp [reg+N], 0` where the compiled code caches
  the path in a register) is a local or `with` the native keeps for the object, not a compare form.

**Rounds 60–61** (2026-11-24, afternoon; 54 bodies, 4.0 KB):
- Code after a try/finally that the index entry leaves out (`TRYCONT`, `gen_try.extend_cont`):
  the entry pushes the address right after the handler stub as its continuation, the tail decodes
  contiguously to the routine's `ret`, every jump stays inside, no index row or ledger range starts
  inside. Round 60's `build.py` checks the same rule (`.local` patch kept in the round README).
  47 of the 50 refused routines extend; 2 prove so far (an x87 `Result` read from the frame after
  the finally). The rest are nested try/finally (18) and constructors with a try (8).
- Plain routines without `Self` (`gen_br.py 11` and `12`: `eax`, `edx`, `ecx` are parameters 0–2):
  28 bodies in round 60. A parameter used at offset 0 points to a record view.
- Objects returned as function results are cast (`OBJRES`); addresses inside objects (`RECADDR`,
  `OBJPLUS`); a field used only by address is as long as the gap to the next field (`ADDRSIZE`,
  `Stream.Read(F, 1)`), round 61.
- Measured and dropped: dynamic arrays (with the type-info cells allowed, 7 lifts / 224 B: the
  routines fail elsewhere); type-info cells in general (dynamic arrays, string arrays already
  bound since round 41, a few records).

**Rounds 62–63** (2026-11-24, evening; 13 bodies, 3.8 KB):
- `NOPAD`: a framed method declares padding register parameters only before stack parameters. An
  unused `B: Integer` occupies `ecx`, so the compiler clears string locals with `push 0` instead
  of `xor ecx, ecx; push ecx` and assigns callee-saved registers differently (+15 in one sweep).
- `FORINL`: `for I := Obj.Count - 1 downto 0` has no bound local when the bound register becomes
  the index (+1).
- `TRYFIN`/`TRYFIN2`: an inner try/finally inside a block, and the outer finally of nested tries
  chosen by the handler stub the outer try registered (try lifts +8, 4 proved).
- `CELLREC`/`RECGLOB`: fields of an imported record variable read through one load of its cell
  (`mov edx, [cell]; mov ecx, [edx + 4]`) are `dep_V.F4` of a record view aliased (`absolute`)
  over the companion unit's variable. Before, the fold misread `[edx + 4]` as a field of the
  parameter that had been in `edx`. 132 pool routines contain the shape; 14 now lift, none prove
  yet (frame layout, record copies).
- Measured and left: 218 import thunks (`jmp [IAT]`, library DLL imports, 1.3 KB); framed
  constructors (131, 36 KB) and constructors with a try (26) remain the recorded dead end; 7
  out-of-index try rows (one 166-byte template) whose thunk layout the shared bound helper does
  not accept.

**Rounds 64–68** (2026-11-24, evening; 90 bodies, 7.4 KB):
- `FRAMEDR`: framed constructors whose allocation flag stays in `bl` (the frame is only for stack
  parameters such as `Single`); `BYTESET`: `F := F or <typed byte constant>` is a set union,
  `Byte(TS8(F) + TS8(Const))`. A byte `or` loads the constant first, a set operation the left
  operand (+22 in one sweep, mostly constructors); `ASOP`: `System.@AsClass` is `(X as TC<VMT>)`,
  bound like `is` (+5).
- `ZERO8`: two adjacent dwords stored from one zeroed register are a `Double := 0` (+19, 11
  constructors); `ZERO8I`: two immediate zero dwords are an `Int64 := 0` (+3).
- `ZEROPOS`/`RESLOC`: a branch local's zero initialisation stays where the register was zeroed, and
  a branch local only assigned and returned is `Result` (+6); `RESFIRST`: `Result := X; if Result
  <> nil then Exit` (+1); `RESEXIT`: a jump to the epilogue with a value in `eax` is
  `Result := X; Exit`, and such a then-branch is no else unless the else ends at the same
  epilogue (function lifts +40, +11 proved).
- `BYTERES3`: byte globals and byte array elements returned as Byte (+11); `SAVEDEAX`: a call that
  reads no register takes nothing from a value saved by `push ... pop` for a later call;
  `FBOOLRES`: Boolean results in the frame lifter (+5).
- `ESPMEM` (variant, in the matrix): native stack-slot locals declared `array[0..0] of T`, never
  register-allocated, so the other variables get the native registers (+4).
- Parked after measurement: imported global records copied whole; the `0x844258` family (both
  parameters saved without a call in between; `with`, `Exit` and local variants probed); byte
  parameters kept in `ebx` (registers match once typed `Byte`, not inferable in general).

**Process notes.**
- Never edit a file a frozen round pins (README, `build.py`, sources): the publication checkpoint
  refuses with `Proof pin mismatch` after its setup. Corrections go into a later README.
  `check_frozen.py` (run by `finalize.sh` before the claim and after the freeze) refuses an edited
  pin and pinned files with CRLF line ends: Git commits LF, so a pin of a CRLF working copy never
  matches a checkout. Write patched round files with LF.
- Before the first validate of a publication, expect the runner to ask for the regenerated
  coverage map and daily history; copy them, update the README metric and PROGRESS, then validate.

**What remains.** Of 6,129 pool routines left after round 44, 4,804 (1.22 MB) are lifted by no
lifter, 210 lift but do not compile and 1,115 compile and differ. The largest mismatch classes are
register choice (228) and one saved register more in the native (225), where the source kept a
value the lift does not see in a local; for frame routines, locals the native keeps in memory
(address taken later, or not register-allocatable). The rejections are a long tail of instruction
forms (`movzx`, `test mem, imm`, `cdq`/`idiv`, `rep movsd`) and stack-argument shapes. Literal
records used only by owned code (~13 KB) need the shared `operand_storage_fields` route extended.

## Delphi 7.1 Update compiler (2026-11-30)

The game's RTL is Delphi 7.1 Update code ([tools/Delphi71](../../decomp/recovered/tools/Delphi71/README.md)):
FmtStr, BeginRead/BeginWrite, SysGetMem and other System/SysUtils routines are reproduced by the stock source only
when it is compiled by the 7.1 compiler (7.0.8.1). `TOOLCHAIN=delphi71` switches `probe.py` and `pack.py` to that
compiler set (`toolchain71.py` moves every `tools/Delphi7/` input to `tools/Delphi71/` with the manifest hashes); the
round's layer then records the 7.1 compiler and libraries and the whole-image installer replays it unchanged. The
probe cache keys 7.1 results apart from 7.0. Choose the toolchain per routine: the 7.1 compiler gives different code
for about 3% of the bodies accepted with 7.0.

## Known gaps, largest first

- **Field typing.** Most remaining compile errors are incompatible types between a field's uses
  (Integer/class 147, TObject/class 103, Integer/Single 64): each use types the field anew.
- **Unstructured branches.** Loops left by `jcc` past the loop tail (`Result := True; Exit` inside
  a loop), `jns`, and boolean results built from jumps to `xor eax, eax` / `mov al, 1` tails.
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
