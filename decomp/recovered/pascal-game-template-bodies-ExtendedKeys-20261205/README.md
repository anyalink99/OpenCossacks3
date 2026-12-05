# XDScriptEditor key senders 0x5F9BE0/0x5F9CC0 (source revision, no byte credit)

`XDScriptEditor.pas` joins round 133's unit GB005F9BE0 and round 175's GB005F9CC0 into one unit XDScriptEditor (IDR
unit of both routines): both are nested routines of one method (each receives the same parent frame and calls the
sibling nested routine 0x5F9B94, a declared boundary here), so the revision declares them nested in one method of
the borrowed view TX. The 32-byte set both test is the typed constant ExtendedKeys = [$21..$28, $2D, $2E]
(VK_PRIOR..VK_DOWN, VK_INSERT, VK_DELETE: the keys sent with the extended-key flag; identifier not evidenced, owner
decision Q-DATA9-1); in one unit the routines address it directly, as natively (from two units the compile reads it
through an import cell). Eliminated dependencies: both `dep_008FA298` data stand-ins.
Behavior and source-edit tests: pending.
