# VCL Jump Tables and RTTI Overload

`VCLProbe142` compiles jump tables for `Grids` keyboard input and
scrolling, `TListItem` state handling, and `ListView` next-item selection.
Instructions, tables, CFG edges, external targets, and replay of both
images are verified. For the second `GetPropInfo`, `RTLProbe123` re-proves the binding
to the already accepted neighboring overload. `TypInfo` retains ownership of RTTI data.

From the repository root, run
`python decomp/experiments/delphi-dense-and-nested-20261121/verify.py`.
The test-edit workflow is described in the [build guide](../../recovered/README.md).
Test edits and in-game behavior await verification.
