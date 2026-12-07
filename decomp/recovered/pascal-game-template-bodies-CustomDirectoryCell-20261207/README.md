# Script setter 0x6C858C (source revision, no byte credit)

Round 162's `GB006C858C.pas` with the companion stand-in `GC006C858C.dep_008FA520` replaced by the real identifier
CustomDirectory (`var CustomDirectory: string = '\customs\'`, the value of the owned object 0x8FA520,
initialized-globals-14-20261204). The routine reads the variable of another unit through the linker's import cell
0x8FBF50; with the real name the compiled cell points to a public DATA object named like the owner record, so the
cell can be paired (IG25 rule, COORDINATOR Q-MAP2-1). Eliminated dependency: `dep_008FA520` (in this unit).
Behavior and source-edit tests: pending.
