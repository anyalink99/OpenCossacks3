# SynEdit Shift+Tab and Selection Deletion

`DoShiftTabKey` unindents lines and records coordinates for undo.
The nested `SetSelectedTextEmpty` saves the selected text and records
the corresponding deletion change type. The two full bodies occupy 742 bytes, of which
26 lie outside the historical index, containing verified
Delphi `finally` tails.

Ownership of both bodies is confirmed by calls from `ExecuteCommand` via
VMT slot 78 of `TCustomSynEdit`. Fresh MAP links the bodies to implementations in
`pascal-synedit78/upstream/SynEdit.pas`. Full CFG, address fields, and bytes
reproduce after compilation. Accounting for `BufferCoord`, `UndoList.AddChange`,
VMT, and caller code remains separate. Argument types and call boundaries
are verified in [proof](proof.json).

From the repository root, run `python decomp/experiments/synedit-shift-tab-and-delete-20261121/verify.py`.
Source-edit and in-game behavior verification stages remain pending. The path to the EXE
is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
