# Delphi screen work-area alignment dispatch

This layer installs `TScreen.EnableAlign`, `TScreen.AlignForm`, and
`TCustomForm.RequestAlign` from editable `Forms.pas`. All 190 bytes lie
outside the historical index.

The proof checks the form's DMT selector -48, the `Forms.Screen` storage
through the constructor and teardown paths, and the
`SystemParametersInfoA` work-area call. Screen update cleanup uses the same
verified Delphi finally convention as the screen alignment core. The
`Realign` wrapper is checked as an eight-byte typed boundary that passes
`AForm=nil`. All three installed bodies in this layer have complete CFGs
and exact replay. The wrapper is installed by the
[default screen realignment proof](../vcl-screen-realign-20261118/README.md).

Run `python decomp/experiments/vcl-screen-alignment-dispatch-20261118/verify.py`
to recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests of nested screen alignment
requests and work-area changes remain pending.
