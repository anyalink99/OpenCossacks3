# Application Events, Grid, and OLE Dispatcher

22 functions totaling 497 unique bytes are included in the Pascal build. The groups cover `TCustomApplicationEvents` callbacks, ListView updates, `TCustomGrid` row and column notifications, and OLE call forwarding. [Selection](forecast.json) · [Proof](proof.json)

Candidates were selected by exact match of the entire indexed body in the archive and unique MAP and IDR names. Fresh compilation confirmed the original bodies. Replay on the same carrier confirmed additional required callee bounds, including shared `TCustomGrid.UpdateEdit`. Event slots, borrowed message parameters, COM references, and window state retain their original ownership. Empty COM stubs and ASM are excluded.

A fresh `verify.py` via guarded run checks full CFGs, ABI, and replay for the entire group. To verify an edit, build the [full image](../../recovered/README.md) from the working copy and test event delegation, grid size updates, and OLE reference release in your own process. These scenarios remain open.
