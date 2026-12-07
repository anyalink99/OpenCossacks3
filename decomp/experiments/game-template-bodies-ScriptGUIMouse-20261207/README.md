# Source revision: two ScriptGUI mouse handlers with their empty shift-state set literal

No byte credit. The accepted rows 0x67CA44 (92 B) and 0x67CAA4 (80 B) of script-values-61 (pascal-script-values,
generated unit ScriptGUI) move into the revision layer
[pascal-game-template-bodies-ScriptGUIMouse-20261207](../../recovered/pascal-game-template-bodies-ScriptGUIMouse-20261207/README.md)
(script-values-61 keeps its other rows). The shift state is the set literal `[]` (natively each routine's pool, 4 zero
bytes at 0x67CAA0 and 0x67CAF4). The builder is round 315's with the names changed (coordinator decision: template
builder, not a new family builder); verify.py is the SetResultConstants revision's verifier with COUNT/BYTES 2/172.
The four ValueNative boundaries bind by name in targets.json. Dry build: 2 functions, 172 B matched; the compiled bytes
after each body equal native.

Purpose: a compiled-body-trailers batch owns 0x67CAA0..0x67CAA4 and 0x67CAF4..0x67CAF8. Behavior and source-edit
tests: pending.
