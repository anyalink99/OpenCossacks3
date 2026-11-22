# GLScene mesh connectivity constructors and counts

The [GLBaseMeshSilhouette Pascal unit](../../recovered/pascal-fast-script-98ac/GLBaseMeshSilhouette.pas) supplies four installed routines covering 241 unique bytes. The frozen index covers 160 of those bytes. The VMT and complete CFG establish ownership for the other 81.

Both constructors take `PrecomputeFaceNormal` and pass it through the inherited Delphi constructor ABI. A mesh connectivity object owns its list of face groups. Each count getter reads the existing list and its face group objects through borrowed references. Class-reference cells, allocation helpers, and the accepted inherited constructors and list helpers remain at their established image addresses.

The [proof](proof.json) records the compiled declaration and MAP range, the native VMT entry, the complete CFG and relocation bindings, and exact replay. The dependency evidence includes full replay of the two inherited constructors and the private face-group getter against already accepted bodies. Face-group clearing has a [separate proof](../glscene-face-group-clear-20261122/README.md).

Run `verify.py` under the active batch claim to rebuild the Delphi carrier. To check a source edit, change an admitted Pascal body in a separate working clone, update its layer source pin and proof for the applicable build mode, follow the [mixed EXE build](../../recovered/README.md), then exercise face-group construction and edge or face counts with an owned asset snapshot and owned process. The build-and-run test of a source edit and runtime verification are pending.
