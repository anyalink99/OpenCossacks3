# Source revision: a script setter assigning CustomDirectory through its import cell

No byte credit. The accepted row 0x6C858C (round 162, 20 B, `GB006C858C.sub_006C858C`, IDR `_Unit397.sub_006C858C`)
moves into the revision layer
[pascal-game-template-bodies-CustomDirectoryCell-20261207](../../recovered/pascal-game-template-bodies-CustomDirectoryCell-20261207/README.md).
The round's companion declared `dep_008FA520: string`; the revision names it CustomDirectory with its initial value
'\customs\' (the owned object 0x8FA520, initialized-globals-14-20261204), so the compiled import cell points to a
public DATA object of that name and the native cell 0x8FBF50 can be paired by the IG25 owned-pointee rule.
The builder and verifier are the SignIndices revision's (round 315's builder with d7-declared-global-spans-v1;
cell_bindings binds the GC<key> variable named in targets.json) with COUNT/BYTES 1/20. Wave 14 DATA14W.
Behavior and source-edit tests: pending.
