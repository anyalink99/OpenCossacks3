# VCL Graphic Property Write Decision

Nested `Graphics.DoWrite` determines whether a graphic should be written to a stream.
When an ancestor is present, it compares the graphic objects. Without an ancestor,
it checks whether the current object is empty. The full body occupies 87 bytes, of
which 0 are outside the historical index.

The `TGraphic.DefineProperties` VMT slot and a direct call referencing the parent
frame confirm a single owner. Proof links it to fresh MAP lines, verifies the
`TGraphic` class, CFG, and exact bytes after linking. `TFiler` and graphic objects
remain on their original boundaries.

From the repo root, run `python decomp/experiments/vcl-graphic-stream-filter-20261121/verify.py`.
[Proof](proof.json) stores the proof artifacts. Edit and in-game behavior stages
remain pending. The EXE path is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
