# Timer, Button Glyphs, and ListView Nearest-Item Search

`Graphics.OutOfResources`, `TTimer.UpdateTimer`, `TButtonGlyph.Invalidate`, and `TCustomListView.GetNearestItem` are installed into the build, totaling 393 unique bytes. Fresh MAP, CFG, ABI, and byte-exact replay are verified. [Bounds](forecast.json) · [Proofs](proof.json)

Two error strings are checked against the native resource. The five-direction lookup table and verified lazy `TGlyphCache` constructor confirm the data addresses. Existing Windows handles, shared cache, and VCL objects retain their owners.

After editing, build the [full EXE](../../recovered/README.md) and test timer updates, button glyph invalidation, and directional search in a ListView. These scenarios remain pending.
