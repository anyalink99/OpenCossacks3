# Source revision: the OSWMeshUtils finalization in its real unit OSWMeshUtils

No byte credit. The accepted row 0x4F50E8 (round 140, 64 B, `GB004F50E8a.Finalization`) moves into one revision layer
whose unit is the real OSWMeshUtils with its implementation global `v0to255reciproquals` and GLScene's reader of it
(see [the unit README](../../recovered/pascal-game-template-bodies-OSWMeshUtils-20261204/README.md)). The builder is
round 315's (as in the XPatternMask revision) with the names changed; verify.py is the XPatternMask revision's
verifier with COUNT/BYTES 1/64.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x4F4F94, `array of Single`,
unit OSWMeshUtils) with the native name and unit; the finalization's `_DynArrayClear` call references it. A
compiled-typeinfo-tails batch then owns it.

Bindings: the global 0x902EDC by name (targets.json); the unit counter 0x902ED8 by the builder's finalization
counter binding.

Owner decisions used: B3 (GLScene names in the OSW fork: the global, its reader and the array pointer types of the
companion OSWGeometry). Behavior and source-edit tests: pending.
