# VCL Inherited Component Resource Loading

Nested `Classes.InitComponent` walks the ancestor class chain up to `TComponent`
or the given root class. It passes the class name and module to
`InternalReadComponentRes`. The full body occupies 165 bytes, of which 15 lie in
a `finally` tail outside the historical index.

Ownership is confirmed by the call from `InitInheritedComponent`, which passes a
static link to the parent frame. Verification establishes the `TComponent` class,
the ABI type of the two module lookups, the native loader boundary, detailed MAP,
full CFG, and byte-for-byte replay of the body.

From the repo root, run `python decomp/experiments/vcl-inherited-component-init-20261121/verify.py`.
[Proof](proof.json) stores addresses and bounds. The resource loader and component
state remain on their existing native boundaries. Edit and in-game behavior stages
remain pending. The EXE path is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
