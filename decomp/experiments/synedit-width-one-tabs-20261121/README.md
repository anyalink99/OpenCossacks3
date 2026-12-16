# SynEdit Single-Column Tab Expansion

`ConvertTabs1Ex` uses `GetHasTabs` to avoid allocating a string
when it contains no tabs. When tabs are present, the procedure replaces them
with spaces. The body occupies 79 bytes, all 79 outside the index.

Ownership is established from fresh MAP and two verified neighboring bodies.
Immediately to the left, the previously accepted tab scanner `GetHasTabs`
reproduces completely; its interval is accounted for separately. For `ConvertTabs1Ex`,
detailed source lines, both sides of the CFG, and byte-exact replay are verified.

From the repository root, run `python decomp/experiments/synedit-width-one-tabs-20261121/verify.py`.
[Proof](proof.json) stores addresses and evidence. Source-edit and
in-game behavior stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
