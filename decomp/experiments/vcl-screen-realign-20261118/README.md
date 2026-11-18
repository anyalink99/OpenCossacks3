# Delphi default screen realignment

This layer installs the eight-byte `TScreen.Realign` body from editable
`Forms.pas`. It passes `AForm=nil` to the already installed
`TScreen.AlignForm`. The native range lies outside the historical index.

The proof checks the `TScreen` class width, the named native and MAP
boundaries, the `EDX` argument, and the relocation to the accepted
screen alignment body. The complete body replays exactly. This closes
the previously retained wrapper in the
[screen alignment dispatch proof](../vcl-screen-alignment-dispatch-20261118/README.md).

Run `python decomp/experiments/vcl-screen-realign-20261118/verify.py` to
recompile the carrier and verify the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests of the screen realignment cycle
remain pending.
