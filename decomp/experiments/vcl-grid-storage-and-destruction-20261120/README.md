# Sparse Grid Storage and TStringGrid Destruction

Two bodies totaling 204 bytes from `Grids.pas`. [Bounds](forecast.json) · [Proof](proof.json)

`TStringSparseList.WriteData` counts items, writes the item count as a
Longint, and stores index–string pairs via `StoreItem`. The `TStringGrid`
destructor frees items and the grid-owned row, column, and data lists.
The base destructor is called through the existing binding.

Pointers `CountItem`, `StoreItem`, and `FreeItem` are matched against
previously verified Pascal bodies. The writer check uses the full code of
the `TWriter.WriteInteger(Longint)` overload.

After editing, build the [full EXE](../../recovered/README.md) and verify in an
isolated launch saving an empty and partially populated grid, loading sparse
data, and freeing a grid with populated lists.
Edit and runtime checks are pending.
