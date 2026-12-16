# SynEdit Word-Wrap Updates

`DisplayChanged` recalculates wrapping after editor width changes.
`LinesDeleted` adjusts offsets and visible row lengths on deletion.
`LinesPutted` recomputes wrapping for modified lines. Three bodies totaling
210 bytes are accepted, all 210 outside the historical index.

Ownership is verified on fresh Delphi MAP as the unique body between two
independently reproduced neighbors. Verification matches boundaries, alignment
bytes, the IDR archive entry, and source lines. Full CFG and address operands
reproduce for both images. Native `ReWrapLine` is confirmed by an exact call
from the previously accepted `LinesInserted` and remains a separate boundary.
Working arrays belong to the existing `TSynWordWrapPlugin` instance.

From the repository root, run `python decomp/experiments/synedit-wordwrap-updates-20261121/verify.py`.
Verification writes [proof](proof.json) for the installed methods and checks
it against the fresh compilation result. Source-edit and in-game behavior
verification stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
