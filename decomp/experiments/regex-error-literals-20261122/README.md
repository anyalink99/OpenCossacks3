# TRegExpr Message Strings

37 `AnsiString` objects totaling 1,846 bytes are now built in the standard mixed
build from [Delphi string literals](../../recovered/pascal-regex-error-dispatch/RegExpr.pas).
Data includes length, static reference count, and terminator.
The full verified CFG of `TRegExpr.ErrorMsg` binds each operand to one record.
A branch sharing text across two error codes counts the object once.

`python decomp/experiments/regex-error-literals-20261122/verify.py` recompiles
Pascal and re-compares MAP, CFG, and operands. In a private copy of
`opaque.bin`, verification inverts all 1,846 bytes; the standard builder replaces
them with complete objects and restores the pinned contents. An additional test
mutates one character and confirms rejection on hash mismatch.

For a supported same-length text edit, modify Pascal in a working copy,
re-confirm bindings, and update `source_strings` from the new compilation, then
run `python decomp/decomp.py mixed build` after updating verified inputs.
Changing string length requires relocating strings and rebinding consumers.
End-to-end edit verification and in-game execution remain pending.
