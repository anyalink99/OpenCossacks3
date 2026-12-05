# Source revision: SplitIndex in its real unit OSWUtils

No byte credit. The accepted row 0x89B208 (object-graph-07, 738 B, `C3OSWIndices.SplitIndex`) moves into one
revision layer whose unit is the real OSWUtils (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWUtils-20261204/README.md)). The builder is round
315's (as in the XPatternMask revision) with the names changed; verify.py is the XPatternMask revision's verifier with
COUNT/BYTES 1/738. TokenCount and TokenAt stay in object-graph-07.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x89B1E8, `array of Integer`,
unit OSWUtils) with the native name and unit; the body's SetLength calls reference it. A compiled-typeinfo-tails
batch then owns it.

Bindings: the helpers 0x89AF80, 0x89AFC0 and 0x89B0B8 as dep_<VA> routines (targets.json); stock SysUtils routines
by name, the two overloaded ones by their native identity (targets.json, resolved by body like round 323):
Trim(AnsiString) 0x40C138 and IntToStr(Integer) 0x40C758.

Owner decisions used: B1 (IDR unit segment as unit evidence). Behavior and source-edit tests: pending.
