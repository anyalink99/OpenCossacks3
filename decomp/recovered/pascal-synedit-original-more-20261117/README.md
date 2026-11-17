# SynEdit source increment

Five unchanged SynEdit 2.0.6 Pascal methods enter the main mixed EXE:
`TSynWordWrapPlugin.LinesInserted`, `Reset`, and
`TCustomSynEdit.SetWordWrap`, `Notification`, `SetHighlighter`.
They account for 735 unique indexed code bytes. The exact inventory, source
ownership, MAP lines, full CFG and replay proof are in
`../../experiments/synedit-wordwrap-more-20261117/proof.json`.

The installed methods replace opaque code in the fixed native slots. `Reset`
uses a proved 32-byte typed set operand, which receives no separate code credit.
`Notification` and `SetHighlighter` use the original editor API. The native
word-wrap constructor, `WrapLines`, `ReWrapLine`, cursor visibility,
`RemoveLinesPointer`, `HighlighterAttrChanged`, editor VMT/storage and VCL
services remain retained boundaries. The retained VCL method
`TComponent.RemoveFreeNotification` was previously accepted; it receives no
additional credit. The proof identifies each boundary without claiming its
implementation. Object lifetime and native behavior still need separate work.

To reproduce the proof, run the experiment verifier under an owned claim.
Then build the full mixed EXE from `decomp/recovered` and compare it to the
pinned baseline using the repository checkpoint procedure in CONTRIBUTING.md.
Fixed-slot source edits require a separate owned experiment with
`decomp/decomp.py mixed build --allow-changes`. No source-edit demonstration or
natural editor runtime test was performed for this increment; both remain pending.
