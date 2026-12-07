# Source revision: round 142's program-block routine factory with real class layouts and its set literal

No byte credit. The accepted row 0x51CF08 (round 142, 122 B, `GB0051CF08.TX.sub_0051CF08`) moves into the revision
layer [pascal-game-template-bodies-DSProgramBlock-20261207](../../recovered/pascal-game-template-bodies-DSProgramBlock-20261207/README.md)
as `GB0051CF08.TDSProgramBlock.NewProgram`: the class layouts of the accepted dsBase (XDMScript revision) and
DsBlockScope replace the round's `Pad0` view, and the routine flags are the set literal `[7]` (natively the pool
0x51CF84 = 80 00 00 00 after two alignment zeros from 0x51CF82). The builder is round 315's with the names changed;
verify.py is the SetResultConstants revision's verifier with COUNT/BYTES 1/122. Dry build: 1 function, 122 B matched;
the compiled bytes after the body equal native 0x51CF82..0x51CF88.

Purpose: a compiled-body-trailers batch owns the 6-byte trailer 0x51CF82..0x51CF88. Behavior and source-edit tests:
pending.
