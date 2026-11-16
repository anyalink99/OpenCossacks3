# Script array vectors and ordering

`ArrayVectors.pas` installs four script callbacks for affine-vector
lookup/pop and integer-array flip/sort. `TScriptRootView`, `TIntArrayView`
and `TVectorArrayView` are borrowed native-owned views. Their compiled field
offsets and class sizes are proved. The `TIntData` type enables indexed reads
and writes but does not represent storage ownership or capacity.

The two vector callbacks own bounds and output assignments; the underlying
vector methods remain native dependencies. The integer flip and sort bodies
operate directly on the borrowed native array. Replacing remaining storage
dependencies requires a source-owned collection and behavior tests for
growth, invalid indices, vector lifetime and sorting under real script use.

Edit the Pascal source, reproduce this stage verifier, run
`python decomp/decomp.py mixed build --project recovered`, then use an owned
asset/runtime test for behavior changes. Full EXE and edited behavior have
not yet been executed for this increment.
