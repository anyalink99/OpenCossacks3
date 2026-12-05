# Source revision: two script-editor key senders with their extended-key set as a typed constant

No byte credit. The accepted rows 0x5F9BE0 (round 133, 224 B, `GB005F9BE0.sub_005F9BE0`) and 0x5F9CC0 (round 175, 78 B,
`GB005F9CC0.sub_005F9CC0`), IDR `XDScriptEditor.sub_005F9BE0`/`XDScriptEditor.sub_005F9CC0`, move into the revision
layer [pascal-game-template-bodies-ExtendedKeys-20261205](../../recovered/pascal-game-template-bodies-ExtendedKeys-20261205/README.md).
Both rounds declared `dep_008FA298: set of Byte`; the revision declares the typed constant ExtendedKeys: set of Byte =
[$21..$28, $2D, $2E] (VK_PRIOR..VK_DOWN, VK_INSERT, VK_DELETE - the keys sent with KEYEVENTF_EXTENDEDKEY; owner decision
Q-DATA9-1: identifier not evidenced - value, type and placement proved by the compile) in one unit XDScriptEditor (the
IDR unit of both routines), where both routines are nested in one method as natively (shared parent frame, sibling
call 0x5F9B94); from two units the compile reads the set through an import cell (body_size_differs). The builder is round 315's with the names changed; verify.py is the
FastcodeVendor revision's verifier with COUNT/BYTES 2/302. Purpose: the set (32 B) through an initialized-globals-13
copy; the 3 fill bytes 0x8FA295 before it for the DATA fill rule. Behavior and source-edit tests: pending.
