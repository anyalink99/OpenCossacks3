# Source revision: System's exception handlers with JITEnable as its initialized variable

No byte credit. The accepted rows 0x404A68 (298 B) and 0x404B94 (390 B) of round 340 move into the revision layer
[pascal-game-template-bodies-SystemJITEnable-20261207](../../recovered/pascal-game-template-bodies-SystemJITEnable-20261207/README.md).
Only change: JITEnable (native 0x8F2030) is `JITEnable: Byte platform = 0` (as in System.pas) in GB00404A68_IDX1, used
by both units, instead of two uninitialized dep_008F2030 stand-ins. build.py is round 340's (Delphi 7.1 compiler set,
RTL exception dispatcher profile) with the names changed; verify.py is round 290's revision verifier (Delphi 7.1) with
COUNT/BYTES 2/688. targets.json: round 340's, with `GB00404A68_IDX1.JITEnable` -> 0x8F2030 instead of the two stand-in
bindings. Dry build: 2 functions, 688 B matched; both bodies bind the compiled DATA variable to 0x8F2030.

Purpose: initialized-globals-28 owns the native cell 0x8F2030 from this layer's compiled value. Behavior and
source-edit tests: pending.
