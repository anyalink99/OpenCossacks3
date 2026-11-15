# Pattern height writes across terrain boundaries

SetHeight replaces503 indexed bytes. Integer X/Y coordinates are compared against
half central grid dimensions, then routed through the correct one of eight neighbor
tiles or the central height grid. Negative-side coordinates include the rounded
border size; central coordinates preserve the native Y/X order and X reversal.
Single height values remain stack arguments in the original Delphi register ABI.
The explicit low/inside/high branch ordering matches the original full body.

Actual ScriptMapNative81 grid and98l neighbor/dimension types are reused. Pattern
Owner+4 and World+10 views are borrowed; the world holds grid+C8 and neighbors+E8.
These views are not owning allocation/copy/free types. Source dispatch performs
no allocation and leaves storage changes/notifications in the cell setters.
Central grid SetValue0082EE04 is explicitly linked to the existing accepted source
at its installed address with zero repeated credit. Per-tile0059B934 likewise
resolves the accepted save-replay-14 source setter. Rounding004A6A5C and the native
storage/notification/lifetime boundaries of those setters remain external; owning
terrain data and notifications are the next dependency step. The7553A0 read
dispatcher is deferred.

Edit TerrainHeightDispatch98.pas and run
`python decomp/experiments/fast-script-98q/verify.py` through shared claim/run for
complete baseline Pascal/MAP/CFG/replay proof. No edited full-image behavior,
real terrain painting or natural rendering scenario was tested in this increment.
The parent owns aggregate integration and publication; the subsystem stays mixed.
