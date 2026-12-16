# Castle Graph Wall Block Assignment

`TXWallBlockItem.Assign` checks the source type, copies the name and template name,
and then delegates the child collection to its virtual `Assign`. Total body size
is 63 bytes, of which 63 lie outside the historical index.

Verification obtains exact boundaries from a fresh MAP, neighboring previously accepted
methods, and the `TXWallBlockItem` VMT. The `TXWallBlockCollection` `Assign` slot, object
sizes, and `Children` field offset are checked separately. The collection remains
owned by the instance. VMT, string manager, and class-checking helper
retain native boundaries and are tracked separately.

From the repository root, run `python decomp/experiments/castle-wall-block-assign-20261121/verify.py`.
[Proof](proof.json) stores both sides of the CFG, address fields, and ownership
evidence. Edit and in-game behavior checks remain pending. The path
to building the EXE is documented in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
