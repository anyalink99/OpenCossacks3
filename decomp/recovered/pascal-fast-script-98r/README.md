# Pattern terrain cell reads across boundaries

Cell replaces615 indexed bytes. Integer X/Y select the central grid or one of
eight neighboring tiles relative to half dimensions. Border tile coordinates
preserve the native reversed X convention and minus-one cell offset. Reads outside
the central rectangle rotate the four tile-corner bytes after obtaining the full
24-byte TMapTerrainCell. Its variant/color/reserved bytes remain unchanged.

Real81 grid and cell types,98l neighbor types and98q owner/world views are reused.
Views are borrowed and not owning allocation/free/copy types. The24-byte result
is caller-owned unmanaged storage; all leaf calls use the original hidden-result
stack ABI. Central Cell0082EC5C resolves the accepted save-replay-37 source at its
installed address with zero repeated credit. Per-tile Cell0059B854 remains native,
along with owning tile/grid storage and lifetime. Recovering that cell reader and
its data ownership is the next dependency step outside this bounded task.

Edit TerrainCellDispatch98.pas and reproduce complete baseline source/MAP/CFG/replay
through shared claim/run with `python decomp/experiments/fast-script-98r/verify.py`.
No edited full-image behavior, real painting or natural rendering was tested.
The adjacent755010 pattern setter is deferred. The parent owns aggregate main
integration/publication; this source method does not complete the subsystem.
