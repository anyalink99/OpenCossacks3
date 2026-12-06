# XProject unit finalization (source revision, no byte credit)

`XProject.pas` holds only the AnsiString globals of the native unit XProject whose finalization the compiler emits
(round 94's GB007182BC): BuildVersion = '0.0' (0x8FA504; descriptive identifier from the ini key the script loader
0x7111E4 reads into it, owner decision Q-DATA9-1) and two unidentified globals (0x905140, 0x8FA510). TXProject is
declared as a type stub by the XDMScript and XProgressBar revisions. Eliminated dependencies: the `dep_00405400`
(`@LStrClr`) stub and the `dep_008FA504` data stand-in. Remaining: `dep_00905140`, `dep_008FA510` (unidentified).
Behavior and source-edit tests: pending.
