# TX64 packed operand normalization

`NormalizeOperand(var Operand: TOperand)` replaces one complete native body at
`0052D9FC`: 74 indexed code bytes, no new data. It handles kind2 operands:
if index is present, scale is1 and base is absent, it copies index to base,
clears index through the already accepted register-clear operation and sets
scale to0. If index is present with scale0, it clears index and scale. Other
states are left as the original implementation leaves them.

`TRegisterRef` is a packed two-byte presence/code record. `TOperand` is25 bytes;
base/index are at4/6, scale8, displacement9, immediate13, symbol20 and fixup24.
Nine fresh real-type compiler queries verify sizes and offsets. Native selector
calls on the first operand and at command+25 independently establish the stride.
The reserved three bytes at17 have no asserted meaning. Scalar storage reuses
the accepted `Tx64State.TScalar32` declaration. No managed storage is copied,
allocated or freed; operand and referenced symbol lifetime remain native.

The source helper is installed by its explicit MAP binding and is reached by
the existing native selector. `ClearRegisterNative` binds to the eight-byte
already accepted operation at `0051B298`; its compiler carrier is not installed
or counted. The complete selection algorithm, mnemonic descriptors/tables and
command construction remain native. The attempted selector is archived outside
the installed source and receives zero credit.

[Proof and deferred selector](../../experiments/tx64-operands-20261117/README.md).
Use the configured interpreter and current claims:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/tx64-operands-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

For an intentional normalization edit, use a separate experimental project,
build a complete EXE and exercise base/index/scale combinations and instruction
output in owned fixtures/processes. The baseline path rejects changed bytes.
Source-edit demonstration, CPU execution and game runtime are **pending**.
