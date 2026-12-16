# Delphi Custom Variant Types

`CastToOle` queries the type for an available OLE representation, invokes the virtual
conversion, or raises an error. `Destroy` replaces the type slot with an
unavailable sentinel under the original critical section.

The two full bodies occupy 195 bytes, all 195 outside the old
index. Each body is verified against its VMT slot, Delphi MAP, CFG, and
byte-exact binding. Initialization and finalization confirm the addresses of the
central type table and critical section. That data and the memory of created
Variant values remain on native boundaries. `LeftPromotion`,
`RightPromotion`, and `OlePromotion` are installed through the existing DCU layer.

From the repository root, run `python decomp/experiments/variants-custom-type-20261121/verify.py`.
[Proof](proof.json) stores boundaries and calling rules. Source-edit and
in-game behavior stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).
