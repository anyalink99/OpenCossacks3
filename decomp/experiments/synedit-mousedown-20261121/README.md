# SynEdit Mouse-Down Handling

`ExecuteMouseDown` invokes handlers from the end of the list and clears the
re-entrancy flag in `finally`. The full interval occupies 150 bytes, of
which 7 lie between fragments of the historical index.

Fresh Delphi MAP and byte-exact verification of neighbors confirm the boundaries.
`ExecuteMouseUp` confirms the calls to `TMethodList.GetCount` and `GetItem`.
The list and handlers belong to the existing SynEdit instance.

From the repository root, run `python decomp/experiments/synedit-mousedown-20261121/verify.py`.
[Proof](proof.json) stores Pascal line info, CFG, and address mapping. Source-edit
and in-game behavior verification stages remain pending. The path to the EXE is described
in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
