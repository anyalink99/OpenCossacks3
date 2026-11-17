# TX64 x86 encoding-state output

Five installed full Pascal bodies / **785 indexed code bytes**; zero data and
outside-index source credit. This implements the complete 653-byte `EmitState`
pass, 92-byte state reset and three scalar/ModRM/SIB clearers. It is one backend
stage, not the whole instruction selector or compiler.

`EmitState` writes prepared instruction fields in native order: operand/address
prefixes, optional prefix byte, opcode, native-packed ModRM/SIB, displacement,
then immediate. Each scalar chooses 32, 16, then 8 bits in that priority.
Nonzero fixup kinds call the already recovered `RecordFixup` with encoded width
3, 2 or 1; bytes use the already recovered `EmitByte`. Neither gets duplicate
credit. The initial `$66`/`$67` writes preserve ignored Boolean results; other
writes exit on failure. The original inert remaining-prefix comparison is
preserved. Unknown flags receive no new validation.

`Tx64State.pas` defines 3-byte ModRM/SIB views, a 4-byte scalar/byte union and
the real 36-byte encoding state. The borrowed stream is 80 bytes, with state
at `+2C`; 16 fresh Delphi size/offset probes check the actual types. Symbol and
target pointers are borrowed. Do not allocate, destroy, copy or replace VMTs
through a borrowed stream view.

Delphi 7 passes small `const` records by value. Native pack/read kernels require
an address in EAX, so declarations use `var` for that ABI. The two `Pack*Native`
source probes still differ at 19 versus native 21 bytes. They remain compiler
carriers, are not installed or credited, and installed calls bind to native
kernels. Editing a carrier does not edit installed ModRM/SIB packing.

Readonly empty-set words remain at `0052E2BC` and `0052D87C`; these four bytes
are not installed from source or credited. The local admission function first
requires exact cell bindings, zero values, readonly sections and matching
operands, then always invokes unchanged full `prove_body`. Its wrong-binding
negative uses the same complete admission path. The general linker permits
equal readonly literals; this extra cell requirement is stronger. Shared
checkers and historical frozen evidence are unchanged.

Removed code dependencies: prepared-state byte output, reset and three clearers.
Existing `Finish` now reaches source reset; native instruction selection reaches
source `EmitState`, which reaches source byte/fixup writers. Remaining: command
selection, opcode/register tables, native packing, argument resolver/relocator,
stream construction/destruction, metadata and the two readonly cells.
The [stream-growth increment](../pascal-ds-stream-growth/README.md) now connects
the source byte writer to source ResizeCode, including its full exception tail.
[Full evidence](../../experiments/tx64-encoding-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-encoding-20261117/verify.py
python tools/recovery.py ledger --check
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter if Python is absent from PATH. The last command
checks the final aggregate committed tree/full EXE without publishing. For a
future encoding change, edit `EmitState` or reset policy in a separate project,
build that full EXE and compile/execute owned scripts covering prefix, width,
fixup and failure cases. The baseline build rejects changed bytes. Source-edit,
CPU fixtures and engine runtime remain **pending**.
