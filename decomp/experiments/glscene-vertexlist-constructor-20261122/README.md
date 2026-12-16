# TVertexList Constructor

75 indexed bytes of `GLMesh.TVertexList.Create(AOwner: TPersistent)` have been integrated into the main project. Fresh Delphi compilation confirms MAP source lines, the native VMT slot, full CFG, constructor ABI, and exact byte-for-byte replay of all address operands.

The constructor passes `AOwner` by reference to base `TGLUpdateAbleObject.Create`, starts with an empty buffer, and sets list growth to 256 elements. Buffer allocation and the remaining list methods follow existing GLScene boundaries. The already installed base constructor is re-verified in a fresh DLL carrier as a dependency.

`python decomp/experiments/glscene-vertexlist-constructor-20261122/verify.py` reproduces verification. For edits, open [GLMesh.pas](../../recovered/pascal-fast-script-98ac/GLMesh.pas), refresh the proof, and build the EXE via `python decomp/decomp.py mixed build`, then test creating an empty list and adding the first vertices. Trial edits and in-game execution remain pending.
