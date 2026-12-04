# Source revision: TXPatternMask.SetSize in its real unit XPatternMask

No byte credit. The accepted row 0x7650B0 (round 140, 61 B, `GB007650B0.TX.sub_007650B0`) moves into one revision
layer whose unit is the real XPatternMask with TXPatternMask (see
[the unit README](../../recovered/pascal-game-template-bodies-XPatternMask-20261204/README.md)). The builder is round
315's (as in the XCliff revision) with the names changed; verify.py is the XCliff revision's verifier with COUNT/BYTES
1/61. Dry build (2026-12-04): 1 function, 61 B proved.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x764B28, `array of Boolean`)
and `.3` (0x764B50, `array of .2`) with the native names and unit; the body's two-level SetLength references `.3`.
A compiled-typeinfo-tails batch then owns them (`.3` by the patch, `.2` as its element).

Bindings: the clear routine 0x764D9C is the round's dep_<VA> method (targets.json).

Owner decisions used: V1 (companion units of the XCliff revision), B2 (terrain and frustum typed with their nearest
declarable ancestors), V5 (layout-only FLift), invented names of fields without RTTI. Behavior and source-edit tests:
pending.
