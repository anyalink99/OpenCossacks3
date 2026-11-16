# Game script array operations

`ScriptArrays.pas` installs seven script callbacks for integer and affine
vector arrays. `TScriptRootView`, `TIntArrayView` and `TVectorArrayView` are
borrowed views into native-owned storage. Their compiled sizes and field
offsets are proved; no allocation, owning copy or destruction is performed.

These callbacks own index checking and count dispatch. The underlying array
methods and memory ownership remain native boundaries. Replacing those
dependencies requires source-owned collections and tests for growth,
shrinkage, invalid indices and vector element lifetime.

Edit the Pascal source, reproduce this stage verifier, run
`python decomp/decomp.py mixed build --project recovered`, then use an owned
asset/runtime test for behavior changes. Full EXE and edited behavior have
not yet been executed for this increment.
