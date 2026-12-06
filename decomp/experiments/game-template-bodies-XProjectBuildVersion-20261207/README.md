# Source revision: the XProject finalization with the build version as an initialized AnsiString

No byte credit. The accepted row 0x7182BC (round 94, 78 B, `GB007182BC.Finalization`, IDR `XProject.Finalization`)
moves into the revision layer
[pascal-game-template-bodies-XProjectBuildVersion-20261207](../../recovered/pascal-game-template-bodies-XProjectBuildVersion-20261207/README.md)
whose unit is XProject (the IDR unit; TXProject is declared as a type stub by the XDMScript and XProgressBar revisions).
The round declared `dep_008FA510, dep_00905140, dep_008FA504: Pointer` and called a `dep_00405400` stub; the revision
declares the three AnsiString globals and lets the compiler emit the unit finalization (`@LStrClr` in reverse
declaration order, as natively: 0x8FA510, 0x905140, 0x8FA504). The global 0x8FA504 is `BuildVersion: AnsiString =
'0.0'`: the script loader 0x7111E4 (round 73) assigns the ini key BuildVersion to it when it still holds '0.0'
(descriptive identifier, owner decision Q-DATA9-1). The builder is round 315's with the names changed (as in the
XPatternPaths revision); verify.py is that revision's verifier with COUNT/BYTES 1/78. Dry build: 1 function, 78 B
matched.

Purpose: the AnsiString pair route (owner decision DATA7 Q2): an initialized-globals batch owns the DATA cell
0x8FA504 through this body's pinned patch (`literal` binding), a compiled-literal-pools batch the literal object
0x70EF6C..0x70EF78 ('0.0'). Behavior and source-edit tests: pending.
