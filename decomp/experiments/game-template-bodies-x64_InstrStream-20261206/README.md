# Source revision: the instruction stream's fixup and code-symbol recorders in their real unit x64_InstrStream

No byte credit. Two accepted rows move into one revision layer whose unit is the real x64_InstrStream (the RTTI unit
name of the stream's InitTable records) with the complete TX64_InstrStream layout (instance size $50), see
[the unit README](../../recovered/pascal-game-template-bodies-x64_InstrStream-20261206/README.md):

| VA | Bytes | Revised layer (rows kept) | Old symbol | New symbol |
| --- | ---: | --- | --- | --- |
| 0x52E378 | 108 | tx64-linker-20261117 (its other 7 rows kept) | Tx64Linker.TInstructionStreamView.RecordFixup | x64_InstrStream.TX64_InstrStream.RecordFixup |
| 0x52E3E4 | 110 | script-diagnostics-20261116 (its other 23 rows kept) | DsCodegen.TInstructionStreamView.RecordSymbol | x64_InstrStream.TX64_InstrStream.RecordSymbol |

IDR names `_Unit373.sub_0052E378` / `_Unit373.sub_0052E3E4`; the method names are the accepted views'. The builder is
the XCollisionMask revision's (XCliff v2 / round 315's) with the names changed; verify.py is that revision's with
COUNT/BYTES 2/218. Both earlier layers keep their other rows (partial revisions); their own verify.py, like the
verifiers of every revised round, describes the layer as first installed.

Purpose: the two bodies grow the stream's dynamic arrays (`SetLength`), so their compile emits the arrays' TypeInfo.
The native names them `.4` (fixups, element size 16, cell 0x52D8B8) and `.5` (code symbols, element size 12, cell
0x52D8E0); TX64_InstrStream's InitTable (0x52D958) lists them at +1C and +24. With the code buffer (+10..+1B) and the
fixup element as inline records (each takes one anonymous number, the class takes `.1`), the compile names them `.4`
and `.5` (DCC32 7.0 numbering oracle; coordinator decision 2026-12-06: an inline record consuming an anonymous ordinal
is an extension of Q-ANONM-1). A compiled-typeinfo-tails batch then owns the two records through the bodies' patches.

Bindings (targets.json): the two symbol predicates of the script compiler's base unit, dsBase.sub_0051F238 and
dsBase.sub_0051F3AC (IDR names), as the boundaries `dsBase.dep_0051F238` / `dep_0051F3AC` (names not evidenced);
the RTL calls (`DynArrayHigh`, `DynArraySetLength`) by their IDR names; the two TypeInfo cells by the TypeInfo
binder. Dry build: 2 fn / 218 B matched.

Owner/coordinator decisions used: Q-ANONM-1 extension (inline records), B2 (symbols are objects of undeclared
classes: TObject), invented names of records and fields without TypeInfo (2026-12-01), V1 (the parent command list
and the encoder state copied from the accepted script-diagnostics / tx64-encoding views). Behavior and source-edit
tests: pending.
