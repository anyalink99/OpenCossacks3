# SynEdit Highlighter Registration

`RegisterPlaceableHighlighter` appends a highlighter class to the list after
checking for duplicates. The Pascal body occupies 39 bytes, of which
0 lie outside the historical index.

A call from the Pascal highlighter initializer establishes the procedure's owner.
The `SynEditHighlighter` initialization and finalization pair identifies
the global pointer, its initial zero state, constructor, destruction,
and zeroing. `TList` and this global slot remain on their existing native
boundaries, and their bytes are accounted for separately.

From the repository root, run `python decomp/experiments/synedit-highlighter-registration-20261121/verify.py`.
[Proof](proof.json) stores the MAP lines, full CFG, placement, and byte-exact
verification. Source-edit and in-game behavior stages remain pending. The path
to the EXE is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
