# Deferred program prologue/epilogue preparation

**Zero installed bodies/bytes.** Native `0052EA54` owns705 indexed bytes.
The first byte probe produced705 bytes but differed in Count instruction
boundaries and local-frame operands. One correction captured Count once and
removed the draft's forced frame directive; it produced706 bytes with remaining
frame/register differences. No third probe or register-order search was made.
`deferred.json` records the final complete compiled bytes/CFG/assembly and
reasons. `drafts/` is research only, outside the recovered project and manifest.

`native_ownership.py` pins native bounds, complete CFG, accepted caller,
actual callee operand sites and prefixes, existing debug-cell addresses and
five literal names. The normal bounds helper refused exact A4 `movsb` in a
25-byte record copy; the unchanged existing save-replay-13 copy-bounds checker
was reused. The common prove_body/replay/checkers were not weakened or edited.
An unrelated borrowed-class `is/as` compile error was resolved through TObject
before the first byte comparison. All unsuccessful work is in the measurement
journal. Initial source/assembly/report are in `probe01/`; an independent
initial DLL/MAP archive was not retained. Final source/DLL/MAP/logs are archived
under `.local/tx64-program-prepare-20261117/deferred-final`.

Static native findings: the pass handles actual TDSProgram instances, ensures
a return marker, optionally emits debug markers through the existing two
native flags, and constructs `push EBP`, `mov EBP,ESP`, `i.sub ESP,frame-size`.
For each kind1 return pseudo-command it constructs `mov ESP,EBP`, `pop EBP`
and `ret argument-size`. Fixup8 denotes the frame size and fixup9 the argument
size in this consumer. Other commands are appended in order. It reuses the
already recovered57-byte command/25-byte argument initializers; no duplicate
source credit is available for those. These are static findings, not a
recovered or behavior-tested implementation.

Native dependencies remain: full pass, mnemonic library/lookup,
return/debug/program marker helpers, runtime checked class casts, borrowed
objects, debug flag storage and literal storage. The next useful independent
slice was command-buffer growth, insertion, validated append and full record
copy; that dependency is now recovered in [the command-buffer increment](../tx64-command-buffer-20261117/README.md). Source-edit/runtime and an editable prologue path are pending.
