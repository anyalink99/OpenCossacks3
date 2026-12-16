# SynEdit Visual Row Length Check

`TSynWordWrapPlugin.GetRowLength` checks row bounds and invokes
`TList.Error` with the `SListIndexError` resource on out-of-range access. The full body
occupies 114 bytes, all 114 outside the historical index.

Fresh MAP, two neighboring reproduced bodies, and alignment bytes establish
the boundaries. Verification matches the resource and its owner against Delphi 7 source,
checks the CFG, and replays the body byte-for-byte. The length array, error handler, and
resource remain on existing native boundaries.

From the repository root, run `python decomp/experiments/synedit-wordwrap-length-20261121/verify.py`.
[Proof](proof.json) stores the range, both sides of the CFG, and resource verification.
Source-edit and in-game behavior stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
