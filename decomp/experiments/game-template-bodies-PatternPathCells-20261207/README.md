# Source revision: a resource constructor reading the pattern paths through their import cells

No byte credit. The accepted row 0x74E67C (round 75, 1,580 B, `GB0074E67C.TXResource.Create`, IDR
`_Unit308.TXResource.Create`) moves into the revision layer
[pascal-game-template-bodies-PatternPathCells-20261207](../../recovered/pascal-game-template-bodies-PatternPathCells-20261207/README.md).
The round's companion declared `dep_008FA524, dep_008FA528: AnsiString`; the revision names them PatternDirectory
and PatternFileExt with their initial values (the owned objects 0x8FA524/0x8FA528), so the compiled import cells
point to public DATA objects of those names and the native cells 0x8FC5D4/0x8FC028 can be paired by the IG25
owned-pointee rule. Builder and verifier: the SignIndices revision's with COUNT/BYTES 1/1580. Wave 14 DATA14W.
Behavior and source-edit tests: pending.
