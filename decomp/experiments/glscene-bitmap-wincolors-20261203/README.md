# glscene-bitmap-wincolors-20261203: InitWinColors source revision (no credit)

Revises the accepted row 0x8919C4 (`C3WinColors.InitWinColors`, 811 B) of glscene-bitmap-44 with the layer
[pascal-bitmap-wincolors](../../recovered/pascal-bitmap-wincolors/README.md): the 25 colour vectors are GLScene's
`{$J+}` typed constants `(0,0,0,1)` instead of uninitialised variables. Same compiler route as glscene-bitmap-44
(carrier profile, library catalog, bindings.json = the C3WinColors subset of glscene-bitmap-44's bindings).

`verify.py --freeze` (first install, under the claim) / `verify.py` (check) prove:
* the body: fresh compile, MAP, CFG, byte-exact link proof and replay (811/811), identical interval to the retired row;
* the colour constants: each of the 25 compiled indirection cells (relocated, type 3) holds the MAP address of its
  typed constant `C3ColorSlots.clr*` in compiled DATA, whose 16 bytes equal the native vector at the native cell's
  value (DATA, writable, pairwise disjoint);
* negatives: truncation, opcode, binding, corrupted compiled/native cell, corrupted compiled constant/native vector.

No source credit (source revision v1). The data bytes are owned by initialized-globals-11-20261203, not here.
Pending: source-edit and runtime stages.
