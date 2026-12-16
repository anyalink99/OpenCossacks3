# `TBitmap` DIB Scanlines and Resource Loading

Two methods totaling 197 indexed bytes are installed. Fresh Delphi MAP confirms the bodies in `Graphics.pas`. Full CFGs, ABI, relocation, and replay are verified for `GetScanLine` and `LoadFromResourceName`. [Bounds](forecast.json) · [Proofs](proof.json)

The scanline pointer borrows DIB memory. The verifier checks the `SScanLine` text and its resource table, as well as the stream class that `LoadFromResourceName` frees after reading. `DIBNeeded`, the resource exception, stream constructor, and called `ReadDIB` retain their existing boundaries.

After editing, build the [full EXE](../../recovered/README.md) and test the first and last DIB scanlines, an out-of-range index, an existing resource, and a missing resource. These checks remain pending.
