# Source revision: the script manager's serial types in the real unit XDMScript

No byte credit. The accepted row 0x70AE50 (save-replay-05, pascal-map-state, 52 B,
`C3ScriptGlobals.TScriptContext.GetTypes`) moves into the revision layer
[pascal-game-template-bodies-XDMScriptTypes-20261207](../../recovered/pascal-game-template-bodies-XDMScriptTypes-20261207/README.md)
as `XDMScript.TXDMScript.GetSerialTypes` (save-replay-05 keeps its other rows; partial revision as in the XDMScript
revision, which revised six save-replay-05 rows with this builder). The constructor's flags are the set literal `[]`
(natively the routine's pool 0x70AE84, 4 zero bytes). The builder is round 315's with the names changed; verify.py is
the SetResultConstants revision's verifier with COUNT/BYTES 1/52. Dry build: 1 function, 52 B matched; the compiled
bytes after the body equal native 0x70AE84..0x70AE88.

Purpose: a compiled-body-trailers batch owns the 4-byte trailer 0x70AE84..0x70AE88. Behavior and source-edit tests:
pending.
