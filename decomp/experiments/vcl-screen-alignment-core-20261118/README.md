# Delphi screen alignment core

This layer installs `TScreen.DisableAlign`, `TScreen.AlignForms`, and the
nested `DoAlign` helper from editable `Forms.pas`. All 472 bytes lie outside
the historical index.

The proof checks the complete native roots and MAP ranges for the counter,
form ordering, and cleanup. The temporary `TList` has a verified constructor
ABI and class self-cell. The recovered nested helper binds to the accepted
form accessors, `InsertBefore`, and `DoPosition`. Cleanup uses the verified
Delphi finally path, and all three bodies replay exactly.

Run `python decomp/experiments/vcl-screen-alignment-core-20261118/verify.py`
to recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests of screen-level alignment remain
pending.
