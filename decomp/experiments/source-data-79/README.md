# Source-owned math data

Product route: [SOURCE_DATA.md](../../recovered/SOURCE_DATA.md).

This increment removes the original four-byte initializer dependency of shared
`TransformMath.EPSILON2` in the new full mixed build route. It earns zero source
coverage. Existing compiler/linker/checkers and frozen Pascal sources/proofs stay
unchanged.

`verify.py` freshly checks the typed Single contract, poisoned opaque input,
negative cases, exact whole baseline, bounded edited whole EXE and real mapped
CPU behavior. Evidence stays in a unique owned temporary directory (override its
parent with local `C3_SOURCE_DATA_STORAGE`); the printed report locates it.
`fixture.py` reuses the old bounds-checked PE relocation loader, without game
entry, boundary models or patched function bodies. Only the nil-output ray/plane
threshold branch and its real dot-product helper are exercised.

Selection audit: pure CoverageGeometry helpers were already source-only bodies;
camera/contact graphs retain ownership/lifecycle boundaries; transform helpers
still require x87/ABI closure. Epsilon already had a named Pascal DATA binding
and historical provenance, making it a bounded first replacement with a poisoned
input test and observable source edit. This is not an exhaustive inventory.
