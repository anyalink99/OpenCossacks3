# VCL Image List Drawing

`TCustomImageList.DoDraw` draws a normal image via COMCTL32, and for a disabled
image builds a monochrome mask and performs two GDI passes. The full body
occupies 468 bytes, of which 0 are outside the historical index.

Ownership is established by VMT slot 48, and a fresh MAP binds it to
`ImgList.pas`. Both CFG branches, the `TBitmap` class, full bounds of called
Pascal methods, and identity of the `ImageList_DrawEx` import are verified.
The cached mask remains owned by the existing `TCustomImageList` instance.

From the repository root, run `python decomp/experiments/vcl-imagelist-draw-20261121/verify.py`.
[Proof](proof.json) stores source MAP lines, CFG, and exact address fields.
Edit and in-game behavior stages remain pending. The EXE path is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
