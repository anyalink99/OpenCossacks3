# Local Delphi 7 VCL and RTL Batch

This batch wires Pascal from existing `VCLProbe142` and `RTLProbe123` harnesses.
It covers image and metafile operations, child window constraints,
panel and list layout, control creation, painting,
grid value storage, and a `TypInfo.GetPropInfo` overload.

Verification matches full signatures and lexical parents against lines of a
fresh MAP, checking bounds, ABI, CFG, relocations, and byte-exact replay of
both images. Archived bindings are reused only after checking machine bytes on
both sides and repeating replay. Installation checks manifest and ledger
intervals. Local claim reconciliation is recorded in `cases.json`.
Bodies from earlier layers are excluded from new credit.

From the repository root, run
`python decomp/experiments/delphi-local-batch-20261121/verify.py`.
Edit verification workflow is described in the [build guide](../../recovered/README.md).
Algorithmic and behavioral edits remain for test-edit and in-game verification.
Window objects, screen context, resources, and shared RTL data remain with
their existing owners.
