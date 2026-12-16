# Delphi Docking Stream, Input Layouts, and List Owners

`VCLProbe142` compiles `TDockTree.SaveToStream`, `TScreen.GetImes`, and `TMultiCaster` creation. `TntProbe112` compiles Unicode list creation. The native stream preserves the format, end-of-tree marker, and object ownership. Two `PChar` literals are confirmed by source, bytes in both builds, and read accesses. The `TObjectList` overload and list setter are confirmed against the accepted body and current MAP. The same stream marker is verified in the reader.

From the repository root, run `python decomp/experiments/delphi-typed-stream-and-controls-20261121/verify.py`.
The edit and isolated verification workflow is described in the [build guide](../../recovered/README.md).
In-game behavior and trial edits remain pending.
