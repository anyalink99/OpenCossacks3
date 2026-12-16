# SynEdit Internal Image Cache

`CreateBitmapFromInternalList` looks up an image by name and loads the resource
into a `TBitmap` when no entry exists yet. On subsequent calls, the method reuses
the existing entry and increments its reference count. The full body occupies
260 bytes, of which 16 belong to the tail outside the index.

Fresh Delphi MAP, CFG, and byte-exact replay link the source
to the original image. The receiving list, `TInternalResource` record,
and standard `TBitmap.LoadFromResourceName` boundary are verified. The shared list,
virtual tables, and reference-counted release remain on their existing boundaries.

From the repository root, run `python decomp/experiments/synedit-internal-bitmap-20261121/verify.py`.
[Proof](proof.json) holds the ranges and cache-owner verification. Source-edit
and in-game behavior stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
