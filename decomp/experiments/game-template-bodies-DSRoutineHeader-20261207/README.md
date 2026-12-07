# Source revision: round 190's routine-declaration parser with real classes and its set literal

No byte credit. The accepted row 0x537844 (round 190, 870 B, `GB00537844.TX.sub_00537844`) moves into the revision
layer [pascal-game-template-bodies-DSRoutineHeader-20261207](../../recovered/pascal-game-template-bodies-DSRoutineHeader-20261207/README.md)
as `GB00537844.TDSManager.ParseRoutine`: the classes of the accepted round 345 replace the round's `Pad0` field views,
and the empty end-token set is the set literal `[]` (natively the routine's pool 0x537BAC, 8 zero bytes after two
alignment zeros from 0x537BAA). The builder is round 315's with the names changed (as in the SetResultConstants
revision); verify.py is that revision's verifier with COUNT/BYTES 1/870. Dry build: 1 function, 870 B matched; the
compiled bytes after the body equal native 0x537BAA..0x537BB4.

Purpose: a compiled-body-trailers batch owns the 10-byte trailer 0x537BAA..0x537BB4 from this layer's compile.
Behavior and source-edit tests: pending.
