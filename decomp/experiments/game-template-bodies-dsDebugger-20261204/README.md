# Source revision: SetDebugger/GetDebugger in their real unit dsDebugger

No byte credit. The accepted rows 0x51B69C (74 B) and 0x51B6E8 (18 B) of script-diagnostics-20261116 move into one
revision layer whose unit is the real dsDebugger (see
[the unit README](../../recovered/pascal-game-template-bodies-dsDebugger-20261204/README.md)). The builder is round
315's (as in the OSWSerializer revision) with the names changed; verify.py is that revision's verifier with
COUNT/BYTES 2/92. The other 24 rows of script-diagnostics-20261116 stay in pascal-script-diagnostics.

Purpose: the revision's compile emits the interface TypeInfo of IDSDebugger with the native unit name `dsDebugger`
(native 0x51B664; the accepted unit header `DsDebugger` emits `DsDebugger`). A compiled-typeinfo-tails batch then
pairs IDSDebugger by its declared name and owns its unowned unit-name field (11 B).

Bindings: the global Debugger 0x902F64 by name (targets.json, as GB0040D9E8_V1q.CurrencyDecimals in round 265);
the interface helpers are stock System bindings. Owner decisions used: B1 (unit from the segment's TypeInfo), V1.
Behavior and source-edit tests: pending.
