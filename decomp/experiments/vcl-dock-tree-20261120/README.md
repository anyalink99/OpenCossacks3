# VCL Docking Zone Insertion, Positioning, and Serialization

InsertControl, PositionDockRect, and nested DoSaveZone totaling 1,087 unique bytes are installed, of which 899 are outside the historical index. Fresh Delphi MAP, virtual slots, full CFGs, and relocation replay confirm the intervals. [Bounds](forecast.json) · [Proof](proof.json)

InsertControl uses matching TAlign tables and calls the TDockZone constructor with a verified class. PositionDockRect computes the rectangle for a free dock site or current child window. DoSaveZone is reached from virtual SaveToStream and saves position, orientation, and child zones in the original order.

The zone constructor, tree VMT, stream calls, and the rest of SaveToStream remain in the base image. After editing, build the [full EXE](../../recovered/README.md) and verify the first and subsequent dock clients, placement on different sides, and re-reading a saved tree. Edit and runtime verification are pending.
