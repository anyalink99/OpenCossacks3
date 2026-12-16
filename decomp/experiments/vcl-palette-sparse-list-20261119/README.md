# VCL System Palette and Sparse List

`Graphics.SystemPaletteOverride`, `TSparseList.Insert`, and `TSparseList.Put` are included in the build, totaling 428 unique bytes. Body ownership is confirmed by calls in previously accepted CFGs. Fresh MAP, full CFGs, ABI, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

The system palette address is confirmed by writing the factory result and all 16 values of the original table. The string overload of `TList.Error` is confirmed by return address, type `EListError`, and RTL call. The palette and exceptions retain existing ownership.

After editing, build the [full EXE](../../recovered/README.md). Test the palette scenario on your own device and insertion, replacement, and out-of-bounds access on a sparse list. These edit checks remain pending.
